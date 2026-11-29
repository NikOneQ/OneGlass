package com.monotonnoe.oneglass.engine;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.Application;
import android.app.Instrumentation;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Region;
import android.view.Surface;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.WindowManager;
import android.view.animation.PathInterpolator;

import java.lang.ref.WeakReference;
import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;

import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;

/**
 * The status bar on the Home screen at the iPhone's distances, and back to One UI's as an app
 * opens, both moving smoothly. Measured on an iPhone 15's Home screen (393 pt wide): the time
 * centred 58.2 pt from the left and 35.4 pt from the top (the Dynamic Island's middle); as
 * shares of the screen's width here. The right group (8.86) ends as far from its edge as the
 * time begins from its own, nearer the middle than One UI's.
 *
 * <p>One UI Home says when the Home screen is up ({@link HomeLink}). One UI 8.5's status bar
 * (PhoneStatusBarView, laid out by Samsung's Indicator Garden) is 98 px tall on a Galaxy S23
 * and its contents sit in its middle, 49 px down; the iPhone's are 98 px down. So on the Home
 * screen the status bar window grows by the difference while the insets it gives apps stay as
 * they are (StatusBarWindowControllerImpl sizes them apart from the window: it does the same
 * for its launch animations), its contents move down and the left group (the time and its
 * chips) moves in. Touches on the band the window grew by go through to the window under it
 * (8.87), so it takes nothing from the app or the Home screen below.
 *
 * <p>With "always" (8.87) One UI Home keeps saying "shown", and the status bar stays at the
 * iPhone's place in apps too. Turned sideways it is at One UI's place; upright again, back at
 * the iPhone's: the moves are measured again whenever the bar is laid out (a turn, a wider time).
 */
final class HomeStatusBar {
    static final float CLOCK_CENTER_X = 58.2f / 393f;
    static final float CENTER_Y = 35.4f / 393f;
    private static final long DURATION = 450;
    /** ViewTreeObserver.InternalInsetsInfo's TOUCHABLE_INSETS_REGION. */
    private static final int TOUCHABLE_INSETS_REGION = 3;
    /** iOS's ease, as the settings' page pushes. */
    private static final PathInterpolator CURVE = new PathInterpolator(0.2f, 0.85f, 0.15f, 1f);

    private static final String BAR = "com.android.systemui.statusbar.phone.PhoneStatusBarView";
    private static final String WINDOW =
            "com.android.systemui.statusbar.window.StatusBarWindowControllerImpl";

    private static Application app;
    private static WeakReference<View> barRef = new WeakReference<>(null);
    /** StatusBarWindowControllerImpl, seen in its apply(), and set while inside it. */
    private static Object window;
    private static Object applying;
    /** The status bar window's root, whose touchable area leaves out the band it grew by. */
    private static View touchRoot;
    private static final Map<String, Integer> IDS = new HashMap<>();

    /** One UI Home says the Home screen is up. */
    private static boolean home;
    /** How much taller the status bar window is (px), while the contents are moved down. */
    private static volatile int extra;
    /** 0: One UI's place; 1: the iPhone's. */
    private static float progress;
    private static ValueAnimator animator;
    /** The moves at 1: the left group across, the right group across, the contents down. */
    private static int dx;
    private static int dxEnd;
    private static int dy;

    private HomeStatusBar() {
    }

    static void install(ClassLoader cl) throws Throwable {
        XposedBridge.hookAllMethods(Instrumentation.class, "callApplicationOnCreate",
                SafeHook.after("home status bar app", p -> {
                    if (app == null && p.args.length > 0 && p.args[0] instanceof Application) {
                        app = (Application) p.args[0];
                        listen();
                    }
                }));
        Class<?> bar = Class.forName(BAR, false, cl);
        XposedBridge.hookAllMethods(bar, "onFinishInflate",
                SafeHook.after("home status bar view", p -> {
                    View v = (View) p.thisObject;
                    barRef = new WeakReference<>(v);
                    IDS.clear();
                    v.addOnLayoutChangeListener(RELAID);
                }));
        Class<?> win = Class.forName(WINDOW, false, cl);
        XposedBridge.hookAllMethods(win, "apply", new SafeHook("home status bar window") {
            @Override
            protected void before(XC_MethodHook.MethodHookParam p) {
                window = p.thisObject;
                applying = p.thisObject;
                if (touchRoot == null) {
                    passTouchesBelow((View) XposedHelpers.getObjectField(p.thisObject,
                            "mStatusBarWindowView"));
                }
            }

            @Override
            protected void after(XC_MethodHook.MethodHookParam p) {
                applying = null;
            }
        });
        // apply() hands its LayoutParams to the window manager: taller there, insets untouched.
        Class<?> global = Class.forName("android.view.WindowManagerGlobal");
        XposedBridge.hookAllMethods(global, "updateViewLayout",
                SafeHook.before("home status bar height", p -> {
                    int by = extra;
                    if (applying != null && by > 0 && p.args.length > 1
                            && p.args[1] instanceof WindowManager.LayoutParams) {
                        taller((WindowManager.LayoutParams) p.args[1], by);
                    }
                }));
        XLog.i("home status bar installed");
    }

    private static void listen() {
        app.registerReceiver(new BroadcastReceiver() {
            @Override
            public void onReceive(Context c, Intent intent) {
                try {
                    setHome(intent.getBooleanExtra(HomeLink.EXTRA_SHOWN, false));
                } catch (Throwable t) {
                    XLog.e("home status bar", t);
                }
            }
        }, new IntentFilter(HomeLink.ACTION_HOME), Context.RECEIVER_EXPORTED);
        // System UI has just started: where is One UI Home?
        app.sendBroadcast(new Intent(HomeLink.ACTION_HOME_REQUEST).setPackage(Settings.LAUNCHER));
    }

    private static void setHome(boolean shown) {
        if (shown == home) return;
        home = shown;
        View bar = barRef.get();
        if (shown) {
            // Not measurable yet (not laid out, or sideways): its next layout places it.
            if (bar == null || !measure(bar)) return;
            extra = dy;
            relayoutWindow();
            animateTo(1f, null);
        } else {
            animateTo(0f, () -> {
                extra = 0;
                relayoutWindow();
            });
        }
    }

    private static final View.OnLayoutChangeListener RELAID =
            (v, l, t, r, b, ol, ot, or, ob) -> {
                try {
                    relaid(v);
                } catch (Throwable e) {
                    XLog.e("home status bar layout", e);
                }
            };

    /**
     * The bar was laid out again (a new bar, a turn, a wider time): while shown, the moves are
     * measured again; sideways, One UI's place.
     */
    private static void relaid(View bar) {
        if (!home || bar != barRef.get()) return;
        if (!measure(bar)) {
            if (progress != 0f || extra != 0) {
                cancelAnimator();
                place(bar, 0f);
                if (extra != 0) {
                    extra = 0;
                    relayoutWindow();
                }
            }
            return;
        }
        // While moving in, the animation places it; settled, the new moves apply at once.
        if (animator == null) place(bar, 1f);
        if (extra != dy) {
            extra = dy;
            relayoutWindow();
        }
    }

    /**
     * The moves to the iPhone's places, from the layout as it is (translations aside): false
     * when there is nothing to measure yet, or the phone is not upright.
     */
    private static boolean measure(View bar) {
        if (bar.getWidth() <= 0 || bar.getHeight() <= 0 || !bar.isAttachedToWindow()) {
            return false;
        }
        if (bar.getDisplay() == null || bar.getDisplay().getRotation() != Surface.ROTATION_0) {
            return false;
        }
        View clock = find(bar, "clock");
        View start = find(bar, "status_bar_start_side_content");
        View end = find(bar, "system_icon_area");
        View contents = find(bar, "status_bar_contents");
        if (clock == null || start == null || end == null || contents == null) return false;
        int w = bar.getWidth();
        boolean rtl = bar.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL;
        float clockCenter = leftIn(bar, clock) + clock.getWidth() / 2f;
        float clockTarget = (rtl ? 1f - CLOCK_CENTER_X : CLOCK_CENTER_X) * w;
        // The time's outer edge at its new place, from its side of the screen; the right group
        // ends as far from the other side.
        float margin = rtl ? w - (clockTarget + clock.getWidth() / 2f)
                : clockTarget - clock.getWidth() / 2f;
        float endEdge = rtl ? leftIn(bar, end) : leftIn(bar, end) + end.getWidth();
        float endTarget = rtl ? margin : w - margin;
        int limit = w / 6;
        dx = clamp(Math.round(clockTarget - clockCenter), limit);
        dxEnd = clamp(Math.round(endTarget - endEdge), limit);
        dy = Math.max(0, Math.min(bar.getHeight(), Math.round(CENTER_Y * w - bar.getHeight() / 2f)));
        XLog.i("home status bar: " + w + " x " + bar.getHeight() + " px, time centre "
                + Math.round(clockCenter) + ", right end " + Math.round(endEdge) + " -> across "
                + dx + " / " + dxEnd + ", down " + dy);
        return true;
    }

    private static int clamp(int v, int limit) {
        return Math.max(-limit, Math.min(limit, v));
    }

    private static float leftIn(View ancestor, View v) {
        float x = 0f;
        View c = v;
        while (c != null && c != ancestor) {
            x += c.getLeft();
            ViewParent p = c.getParent();
            c = p instanceof View ? (View) p : null;
        }
        return x;
    }

    private static View find(View bar, String name) {
        Integer id = IDS.get(name);
        if (id == null) {
            id = bar.getResources().getIdentifier(name, "id", LockScreenDiag.SYSTEMUI);
            IDS.put(name, id);
        }
        return id != 0 ? bar.findViewById(id) : null;
    }

    private static void place(View bar, float t) {
        progress = t;
        View contents = find(bar, "status_bar_contents");
        if (contents == null) return;
        // The contents go below the bar's own bottom, into the taller window: nothing on the
        // way up may clip them.
        if (t > 0f) unclip(bar);
        contents.setTranslationY(dy * t);
        View start = find(bar, "status_bar_start_side_content");
        if (start != null) start.setTranslationX(dx * t);
        View end = find(bar, "system_icon_area");
        if (end != null) end.setTranslationX(dxEnd * t);
    }

    private static void unclip(View bar) {
        if (bar instanceof ViewGroup) ((ViewGroup) bar).setClipChildren(false);
        ViewParent p = bar.getParent();
        while (p instanceof ViewGroup) {
            ((ViewGroup) p).setClipChildren(false);
            p = p.getParent();
        }
    }

    private static void animateTo(float target, Runnable end) {
        cancelAnimator();
        View bar = barRef.get();
        if (bar == null) {
            progress = target;
            if (end != null) end.run();
            return;
        }
        float from = progress;
        ValueAnimator a = ValueAnimator.ofFloat(from, target);
        a.setDuration(Math.max(150L, Math.round(DURATION * Math.abs(target - from))));
        a.setInterpolator(CURVE);
        a.addUpdateListener(v -> {
            View b = barRef.get();
            if (b != null) place(b, (Float) v.getAnimatedValue());
        });
        a.addListener(new AnimatorListenerAdapter() {
            private boolean cancelled;

            @Override
            public void onAnimationCancel(Animator x) {
                cancelled = true;
            }

            @Override
            public void onAnimationEnd(Animator x) {
                if (animator == x) animator = null;
                if (!cancelled && end != null) end.run();
            }
        });
        animator = a;
        a.start();
    }

    private static void cancelAnimator() {
        ValueAnimator a = animator;
        animator = null;
        if (a != null) a.cancel();
    }

    /** The window manager's LayoutParams of the status bar window, taller by {@code by}. */
    private static void taller(WindowManager.LayoutParams lp, int by) {
        // Not while it fills the screen for a launch (-1), nor on the always-on display (1).
        if (lp.height > 1) lp.height += by;
        try {
            Object rotations = XposedHelpers.getObjectField(lp, "paramsForRotation");
            if (rotations instanceof WindowManager.LayoutParams[]) {
                WindowManager.LayoutParams[] r = (WindowManager.LayoutParams[]) rotations;
                if (r.length > Surface.ROTATION_0 && r[Surface.ROTATION_0] != null
                        && r[Surface.ROTATION_0].height > 1) {
                    r[Surface.ROTATION_0].height += by;
                }
            }
        } catch (Throwable ignored) {
            // No per-rotation params: the height above is the window's.
        }
    }

    /**
     * The status bar window takes touches on its old height only: the band it grew by passes
     * them to the window below (the app, the Home screen), as an InternalInsetsInfo region.
     */
    private static void passTouchesBelow(View root) {
        if (root == null) return;
        touchRoot = root;
        try {
            Class<?> type = Class.forName(
                    "android.view.ViewTreeObserver$OnComputeInternalInsetsListener");
            Object listener = Proxy.newProxyInstance(HomeStatusBar.class.getClassLoader(),
                    new Class<?>[]{type}, (proxy, method, args) -> {
                        switch (method.getName()) {
                            case "onComputeInternalInsets":
                                touchable(root, args[0]);
                                return null;
                            case "equals":
                                return proxy == args[0];
                            case "hashCode":
                                return System.identityHashCode(proxy);
                            case "toString":
                                return "OneGlass status bar touches";
                            default:
                                return null;
                        }
                    });
            XposedHelpers.callMethod(root.getViewTreeObserver(),
                    "addOnComputeInternalInsetsListener", listener);
        } catch (Throwable t) {
            XLog.e("home status bar touches", t);
        }
    }

    private static void touchable(View root, Object info) {
        int by = extra;
        if (by <= 0) return;
        try {
            Region region = (Region) XposedHelpers.getObjectField(info, "touchableRegion");
            int bottom = Math.max(0, root.getHeight() - by);
            // Another listener's region stays, cut to the old height.
            if (XposedHelpers.getIntField(info, "mTouchableInsets") == TOUCHABLE_INSETS_REGION) {
                region.op(0, 0, root.getWidth(), bottom, Region.Op.INTERSECT);
            } else {
                region.set(0, 0, root.getWidth(), bottom);
            }
            XposedHelpers.callMethod(info, "setTouchableInsets", TOUCHABLE_INSETS_REGION);
        } catch (Throwable t) {
            XLog.e("home status bar touch region", t);
        }
    }

    /** The status bar window laid out again, as its controller does when its height changes. */
    private static void relayoutWindow() {
        Object w = window;
        if (w == null) return;
        try {
            XposedHelpers.setObjectField(w, "mLp", new WindowManager.LayoutParams());
            XposedHelpers.callMethod(w, "apply", XposedHelpers.getObjectField(w, "mCurrentState"));
        } catch (Throwable t) {
            XLog.e("home status bar window", t);
        }
    }
}
