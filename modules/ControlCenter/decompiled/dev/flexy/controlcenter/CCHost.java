package dev.flexy.controlcenter;

import android.app.KeyguardManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import dev.flexy.controlcenter.SafeHook;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.Map;

/* loaded from: classes.dex */
final class CCHost {
    private static final long AGE_MS = 30000;
    private static final Rect CLIP;
    private static final ViewTreeObserver.OnPreDrawListener GUARD;
    private static final Map<String, Integer> IDS;
    private static final long KEEP_MS = 600000;
    private static final float NOTIF_Z = -1.0f;
    private static final Runnable OPEN_REFRESH;
    private static final Runnable RECAPTURE;
    private static final Runnable ROTATED;
    private static Field barStateField;
    private static long closedAt;
    private static Method getState;
    private static Class<?> getStateFor;
    private static boolean guardLogged;
    private static Object keyguardMonitor;
    private static volatile boolean kgOccluded;
    private static volatile boolean kgShowing;
    private static boolean lockWasUp;
    private static boolean notif;
    private static Field occludedField;
    private static int openRefreshWaits;
    private static int shadeState;
    private static boolean shown;
    private static Object statusBarState;
    private static boolean watching;
    private static final Rect NOTHING = new Rect();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static WeakReference<ViewGroup> container = new WeakReference<>(null);
    private static WeakReference<View> cc = new WeakReference<>(null);
    private static WeakReference<View> shadeHeader = new WeakReference<>(null);
    private static float zShown = 13.0f;
    private static volatile int barState = -1;
    private static final Runnable FORGET = CCHost$$Lambda$10.instance;

    /* JADX INFO: Access modifiers changed from: private */
    interface CtorBody {
        void run(XC_MethodHook.MethodHookParam methodHookParam);
    }

    static {
        Runnable runnable;
        Runnable runnable2;
        Runnable runnable3;
        ViewTreeObserver.OnPreDrawListener onPreDrawListener;
        runnable = CCHost$$Lambda$11.instance;
        OPEN_REFRESH = runnable;
        runnable2 = CCHost$$Lambda$12.instance;
        RECAPTURE = runnable2;
        runnable3 = CCHost$$Lambda$13.instance;
        ROTATED = runnable3;
        onPreDrawListener = CCHost$$Lambda$14.instance;
        GUARD = onPreDrawListener;
        CLIP = new Rect();
        IDS = new HashMap();
    }

    static /* synthetic */ void lambda$static$0() {
        try {
            long uptimeMillis = SystemClock.uptimeMillis() - closedAt;
            if (uptimeMillis >= 599000) {
                Backdrop.forget("closed for 10 min");
            } else {
                Backdrop.age("closed for 30 s");
                MAIN.postDelayed(FORGET, KEEP_MS - uptimeMillis);
            }
        } catch (Throwable th) {
            XLog.e("backdrop: forget", th);
        }
    }

    static /* synthetic */ void lambda$static$1() {
        try {
            View view = cc.get();
            if (view != null && view.isAttachedToWindow() && shadeState != 0 && !SystemBlur.live()) {
                if (CCView.inMotion()) {
                    int i = openRefreshWaits;
                    openRefreshWaits = i + 1;
                    if (i < 20) {
                        MAIN.postDelayed(OPEN_REFRESH, 100L);
                    }
                }
                Backdrop.request(view, keyguardBackdrop(view.getContext()), true, "open");
            }
        } catch (Throwable th) {
            XLog.e("backdrop: open refresh", th);
        }
    }

    static /* synthetic */ void lambda$static$2() {
        try {
            if (!shown || ControlCenter.splitState == 3) {
                return;
            }
            requestBackdrop(true, "config");
        } catch (Throwable th) {
            XLog.e("backdrop recapture", th);
        }
    }

    static /* synthetic */ void lambda$static$3() {
        try {
            if (!shown || ControlCenter.splitState == 3) {
                return;
            }
            requestBackdrop(true, "rotation");
        } catch (Throwable th) {
            XLog.e("backdrop rotation refresh", th);
        }
    }

    private CCHost() {
    }

    static void rotated() {
        try {
            MAIN.removeCallbacks(ROTATED);
            if (!shown || SystemBlur.live()) {
                return;
            }
            MAIN.postDelayed(ROTATED, 1000L);
        } catch (Throwable th) {
            XLog.e("backdrop rotation", th);
        }
    }

    static ViewGroup containerOf(View view) {
        for (ViewParent parent = view.getParent(); parent instanceof ViewGroup; parent = parent.getParent()) {
            ViewGroup viewGroup = (ViewGroup) parent;
            if (viewGroup.getClass().getName().endsWith(".NotificationsQuickSettingsContainer") || "notification_container_parent".equals(idName(viewGroup))) {
                return viewGroup;
            }
        }
        return null;
    }

    static void attach(ViewGroup viewGroup, View view) {
        if (view.getParent() != viewGroup) {
            if (view.getParent() instanceof ViewGroup) {
                ((ViewGroup) view.getParent()).removeView(view);
            }
            viewGroup.addView(view, new ViewGroup.MarginLayoutParams(-1, -1));
            constrainToParent(view);
            viewGroup.getViewTreeObserver().removeOnPreDrawListener(GUARD);
            viewGroup.getViewTreeObserver().addOnPreDrawListener(GUARD);
        }
        View child = child(viewGroup, "qs_frame");
        float f = 12.0f;
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt != view) {
                f = Math.max(f, childAt.getZ());
            }
        }
        zShown = 1.0f + f;
        view.setTranslationZ(notif ? NOTIF_Z : zShown);
        view.setOutlineProvider(null);
        container = new WeakReference<>(viewGroup);
        cc = new WeakReference<>(view);
        if (child == null) {
            XLog.i("host: no qs_frame in " + viewGroup.getClass().getName());
        }
        apply();
    }

    private static void constrainToParent(View view) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams != null && layoutParams.getClass().getName().endsWith("ConstraintLayout$LayoutParams")) {
            int i = 0;
            for (String str : new String[]{"leftToLeft", "topToTop", "rightToRight", "bottomToBottom", "startToStart", "endToEnd"}) {
                try {
                    layoutParams.getClass().getField(str).setInt(layoutParams, 0);
                    i++;
                } catch (Throwable th) {
                }
            }
            if (i > 0) {
                view.setLayoutParams(layoutParams);
            }
        }
    }

    static boolean shown() {
        return shown;
    }

    static boolean covering() {
        return shown || notif;
    }

    static View view() {
        return cc.get();
    }

    static void notifCheck() {
        if (PopNotif.wanted() != notif) {
            apply();
        }
    }

    static void forgetLater() {
        Backdrop.endCycle();
        closedAt = SystemClock.uptimeMillis();
        MAIN.removeCallbacks(FORGET);
        if (!SystemBlur.live()) {
            MAIN.postDelayed(FORGET, AGE_MS);
        }
    }

    static void requestBackdrop(boolean z, String str) {
        View view;
        if (!SystemBlur.live() && (view = cc.get()) != null && view.isAttachedToWindow()) {
            MAIN.removeCallbacks(FORGET);
            Backdrop.request(view, keyguardBackdrop(view.getContext()), z, str);
        }
    }

    static ViewGroup container() {
        return container.get();
    }

    static int statusBarState() {
        try {
            Object obj = statusBarState;
            if (obj != null) {
                Method method = getState;
                if (method == null || getStateFor != obj.getClass()) {
                    method = obj.getClass().getMethod("getState", new Class[0]);
                    getState = method;
                    getStateFor = obj.getClass();
                }
                return ((Integer) method.invoke(obj, new Object[0])).intValue();
            }
        } catch (Throwable th) {
        }
        return -1;
    }

    static void setShown(boolean z) {
        if (z != shown) {
            shown = z;
            if (z) {
                SystemBlur.refresh();
            }
            if (z) {
                PopOver.refresh();
            }
            apply();
            Controls.setVisible(z);
            if (z) {
                Symbols.retry();
            }
        }
    }

    private static void apply() {
        boolean z = false;
        View view = cc.get();
        boolean z2 = !shown && (view instanceof CCView) && PopNotif.wanted();
        if (view instanceof CCView) {
            ((CCView) view).setNotifMode(z2);
        }
        if (z2 != notif) {
            notif = z2;
            PopNotif.setActive(z2);
        }
        if (view != null) {
            int i = (shown || notif) ? 0 : 4;
            if (view.getVisibility() != i) {
                view.setVisibility(i);
            }
            float f = notif ? NOTIF_Z : zShown;
            if (view.getTranslationZ() != f) {
                view.setTranslationZ(f);
            }
        }
        ViewGroup viewGroup = container.get();
        if (viewGroup != null) {
            hide(shadeHeader(viewGroup), shown);
            hide(child(viewGroup, "keyguard_header"), shown);
            hide(child(viewGroup, "qs_gradation_view"), shown);
            View child = child(viewGroup, "qs_frame");
            if (child instanceof ViewGroup) {
                hide(qsHeader((ViewGroup) child), shown);
            }
            hide(child, shown);
            hide(child(viewGroup, "qs_detail"), shown);
            hide(child(viewGroup, "qs_detail_compose"), shown);
            hide(child(viewGroup, "qs_customizer_main"), shown);
            if (shown || notif || (PopNotif.possible() && ControlCenter.expansion > 0.0f && ControlCenter.splitState != 1)) {
                z = true;
            }
            PopOver.apply(z);
        }
    }

    static void unhost() {
        try {
            boolean z = shown;
            shown = false;
            if (notif) {
                notif = false;
                View view = cc.get();
                if (view instanceof CCView) {
                    ((CCView) view).setNotifMode(false);
                }
                PopNotif.setActive(false);
            }
            ViewGroup viewGroup = container.get();
            if (viewGroup != null) {
                viewGroup.getViewTreeObserver().removeOnPreDrawListener(GUARD);
                cc = new WeakReference<>(null);
                apply();
            }
            cc = new WeakReference<>(null);
            container = new WeakReference<>(null);
            if (z) {
                Controls.setVisible(false);
            }
        } catch (Throwable th) {
            XLog.e("host: unhost", th);
        }
    }

    static /* synthetic */ boolean lambda$static$4() {
        try {
            if (shown || notif) {
                apply();
            }
        } catch (Throwable th) {
            if (!guardLogged) {
                guardLogged = true;
                XLog.e("host guard", th);
            }
        }
        return true;
    }

    static boolean clipped(View view) {
        return view.getClipBounds(CLIP) && CLIP.isEmpty();
    }

    static void hide(View view, boolean z) {
        if (view != null) {
            boolean clipped = clipped(view);
            if (z && !clipped) {
                view.setClipBounds(NOTHING);
                view.setImportantForAccessibility(4);
            } else if (!z && clipped) {
                view.setClipBounds(null);
                view.setImportantForAccessibility(0);
            }
        }
    }

    private static View shadeHeader(ViewGroup viewGroup) {
        View view = shadeHeader.get();
        if (view == null || view.getParent() != viewGroup) {
            for (int i = 0; i < viewGroup.getChildCount(); i++) {
                View childAt = viewGroup.getChildAt(i);
                for (Class<?> cls = childAt.getClass(); cls != null; cls = cls.getSuperclass()) {
                    if (cls.getName().endsWith(".MotionLayout")) {
                        shadeHeader = new WeakReference<>(childAt);
                        return childAt;
                    }
                }
            }
            return null;
        }
        return view;
    }

    private static View qsHeader(ViewGroup viewGroup) {
        View qsHeader;
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 < viewGroup.getChildCount()) {
                View childAt = viewGroup.getChildAt(i2);
                if (!childAt.getClass().getName().endsWith(".SecQuickStatusBarHeader")) {
                    if (!(childAt instanceof ViewGroup) || !childAt.getClass().getName().endsWith(".QSContainerImpl") || (qsHeader = qsHeader((ViewGroup) childAt)) == null) {
                        i = i2 + 1;
                    } else {
                        return qsHeader;
                    }
                } else {
                    return childAt;
                }
            } else {
                return null;
            }
        }
    }

    private static View child(ViewGroup viewGroup, String str) {
        int i;
        Integer num = IDS.get(str);
        if (num != null) {
            i = num.intValue();
        } else {
            int identifier = viewGroup.getResources().getIdentifier(str, "id", viewGroup.getContext().getPackageName());
            IDS.put(str, Integer.valueOf(identifier));
            i = identifier;
        }
        if (i == 0) {
            return null;
        }
        for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
            if (viewGroup.getChildAt(i2).getId() == i) {
                return viewGroup.getChildAt(i2);
            }
        }
        return null;
    }

    private static String idName(View view) {
        try {
            if (view.getId() == -1) {
                return null;
            }
            return view.getResources().getResourceEntryName(view.getId());
        } catch (Throwable th) {
            return null;
        }
    }

    static boolean lockScreenUp() {
        int i = barState;
        return (i == 1 || i == 2 || kgShowing) && !kgOccluded;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void keyguardChanged() {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            MAIN.post(CCHost$$Lambda$1.instance);
            return;
        }
        try {
            boolean lockScreenUp = lockScreenUp();
            boolean z = lockWasUp;
            lockWasUp = lockScreenUp;
            if (lockScreenUp != z) {
                SystemBlur.refresh();
            }
            if (lockScreenUp && !z) {
                if (!SystemBlur.live()) {
                    Backdrop.forgetScreen("lock screen");
                    if (shown) {
                        requestBackdrop(false, "lock screen");
                    }
                }
                ControlCenter.refreshAll();
            }
        } catch (Throwable th) {
            XLog.e("keyguard changed", th);
        }
    }

    private static boolean qsTarget() {
        int i = ControlCenter.splitState;
        return i != 3 && (shown || i == 0 || i == 2);
    }

    static boolean keyguardBackdrop(Context context) {
        boolean z;
        if (lockScreenUp()) {
            return true;
        }
        int statusBarState2 = statusBarState();
        if (statusBarState2 < 0) {
            KeyguardManager keyguardManager = (KeyguardManager) context.getSystemService(KeyguardManager.class);
            statusBarState2 = (keyguardManager == null || !keyguardManager.isKeyguardLocked()) ? 0 : 1;
        }
        try {
            Object obj = keyguardMonitor;
            if (obj != null) {
                Field field = occludedField;
                if (field == null || !field.getDeclaringClass().isInstance(obj)) {
                    field = null;
                    for (Class<?> cls = obj.getClass(); cls != null && field == null; cls = cls.getSuperclass()) {
                        try {
                            field = cls.getDeclaredField("mKeyguardOccluded");
                        } catch (NoSuchFieldException e) {
                        }
                    }
                    if (field == null) {
                        throw new NoSuchFieldException("mKeyguardOccluded");
                    }
                    field.setAccessible(true);
                    occludedField = field;
                }
                z = field.getBoolean(obj);
            } else {
                z = false;
            }
        } catch (Throwable th) {
            z = false;
        }
        return (statusBarState2 == 0 || z) ? false : true;
    }

    static void installHooks(ClassLoader classLoader) {
        CtorBody ctorBody;
        CtorBody ctorBody2;
        CtorBody ctorBody3;
        SafeHook.Body body;
        SafeHook.Body body2;
        SafeHook.Body body3;
        SafeHook.Body body4;
        ctorBody = CCHost$$Lambda$2.instance;
        hookCtor(classLoader, "com.android.systemui.statusbar.StatusBarStateControllerImpl", ctorBody);
        try {
            Class<?> cls = Class.forName("com.android.systemui.statusbar.StatusBarStateControllerImpl", false, classLoader);
            body4 = CCHost$$Lambda$3.instance;
            XposedBridge.hookAllMethods(cls, "setState", SafeHook.after("bar state", body4));
        } catch (Throwable th) {
            XLog.e("hook bar state", th);
        }
        try {
            Class<?> cls2 = Class.forName("com.android.systemui.statusbar.policy.KeyguardStateControllerImpl", false, classLoader);
            body3 = CCHost$$Lambda$4.instance;
            XposedBridge.hookAllMethods(cls2, "notifyKeyguardState", SafeHook.after("keyguard", body3));
        } catch (Throwable th2) {
            XLog.e("hook keyguard state", th2);
        }
        ctorBody2 = CCHost$$Lambda$5.instance;
        hookCtor(classLoader, "com.android.keyguard.KeyguardUpdateMonitor", ctorBody2);
        ctorBody3 = CCHost$$Lambda$6.instance;
        hookCtor(classLoader, "com.android.systemui.shade.ShadeHeaderController", ctorBody3);
        try {
            Class<?> cls3 = Class.forName("com.android.systemui.statusbar.phone.PhoneStatusBarView", false, classLoader);
            body2 = CCHost$$Lambda$7.instance;
            XposedBridge.hookAllMethods(cls3, "onTouchEvent", SafeHook.before("backdrop touch", body2));
        } catch (Throwable th3) {
            XLog.e("backdrop: status bar hook", th3);
        }
        try {
            Class<?> cls4 = Class.forName("com.android.systemui.shade.ShadeExpansionStateManager", false, classLoader);
            body = CCHost$$Lambda$8.instance;
            XposedBridge.hookAllMethods(cls4, "updateStateInternal", SafeHook.after("shade state", body));
        } catch (Throwable th4) {
            XLog.e("backdrop: shade state hook", th4);
        }
        try {
            PopOver.installHooks(classLoader);
        } catch (Throwable th5) {
            XLog.e("pop-over hooks", th5);
        }
        try {
            PopNotif.installHooks(classLoader);
        } catch (Throwable th6) {
            XLog.e("pop-over notification hooks", th6);
        }
    }

    static /* synthetic */ void lambda$installHooks$6(XC_MethodHook.MethodHookParam methodHookParam) {
        statusBarState = methodHookParam.thisObject;
    }

    static /* synthetic */ void lambda$installHooks$7(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        barState(methodHookParam);
    }

    static /* synthetic */ void lambda$installHooks$8(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        if (methodHookParam.args.length >= 2 && (methodHookParam.args[0] instanceof Boolean) && (methodHookParam.args[1] instanceof Boolean)) {
            kgShowing = ((Boolean) methodHookParam.args[0]).booleanValue();
            kgOccluded = ((Boolean) methodHookParam.args[1]).booleanValue();
            keyguardChanged();
        }
    }

    static /* synthetic */ void lambda$installHooks$9(XC_MethodHook.MethodHookParam methodHookParam) {
        keyguardMonitor = methodHookParam.thisObject;
    }

    static /* synthetic */ void lambda$installHooks$10(XC_MethodHook.MethodHookParam methodHookParam) {
        if (methodHookParam.args.length > 0 && (methodHookParam.args[0] instanceof View)) {
            shadeHeader = new WeakReference<>((View) methodHookParam.args[0]);
        }
    }

    static /* synthetic */ void lambda$installHooks$11(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        MotionEvent motionEvent = (MotionEvent) methodHookParam.args[0];
        if (motionEvent.getActionMasked() == 0) {
            statusBarDown((View) methodHookParam.thisObject, motionEvent);
        }
    }

    static /* synthetic */ void lambda$installHooks$12(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        if (methodHookParam.args.length != 0 && (methodHookParam.args[0] instanceof Integer)) {
            shadeState(((Integer) methodHookParam.args[0]).intValue());
        }
    }

    private static void barState(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        Field field = barStateField;
        if (field == null) {
            for (Class<?> cls = methodHookParam.thisObject.getClass(); cls != null && field == null; cls = cls.getSuperclass()) {
                try {
                    field = cls.getDeclaredField("mState");
                } catch (NoSuchFieldException e) {
                }
            }
            if (field != null) {
                field.setAccessible(true);
                barStateField = field;
            } else {
                return;
            }
        }
        barState = field.getInt(methodHookParam.thisObject);
        keyguardChanged();
    }

    private static void statusBarDown(View view, MotionEvent motionEvent) {
        if (ControlCenter.splitState != 3) {
            Controls.warm();
            SystemBlur.refresh();
            if (!SystemBlur.live()) {
                Backdrop.request(view, keyguardBackdrop(view.getContext()), false, "status bar touch");
            }
            if (PanelSwitch.qsSide(motionEvent.getX(), view.getContext()) >= 0) {
                View view2 = cc.get();
                if (!(view2 instanceof CCView) || shown) {
                    return;
                }
                ((CCView) view2).prepareOpen();
            }
        }
    }

    private static void shadeState(int i) {
        int i2 = shadeState;
        shadeState = i;
        if (i == 0) {
            MAIN.removeCallbacks(OPEN_REFRESH);
            forgetLater();
            return;
        }
        View view = cc.get();
        if (view != null && view.isAttachedToWindow() && ControlCenter.splitState != 3) {
            if (i2 == 0) {
                MAIN.removeCallbacks(FORGET);
                Controls.warm();
                if (!SystemBlur.live()) {
                    Backdrop.request(view, keyguardBackdrop(view.getContext()), false, "opening");
                    return;
                }
                return;
            }
            if (i == 2 && i2 != 2 && qsTarget() && !SystemBlur.live() && !Backdrop.refreshTooSoon()) {
                MAIN.removeCallbacks(OPEN_REFRESH);
                openRefreshWaits = 0;
                if (!CCView.inMotion()) {
                    OPEN_REFRESH.run();
                } else {
                    MAIN.postDelayed(OPEN_REFRESH, 100L);
                }
            }
        }
    }

    static void watch(Context context) {
        if (!watching) {
            watching = true;
            IntentFilter intentFilter = new IntentFilter("android.intent.action.SCREEN_OFF");
            intentFilter.addAction("android.intent.action.CONFIGURATION_CHANGED");
            intentFilter.addAction("android.intent.action.USER_SWITCHED");
            if (context.getApplicationContext() != null) {
                context = context.getApplicationContext();
            }
            try {
                context.registerReceiver(new BroadcastReceiver() { // from class: dev.flexy.controlcenter.CCHost.1
                    @Override // android.content.BroadcastReceiver
                    public void onReceive(Context context2, Intent intent) {
                        try {
                            String action = intent.getAction();
                            if ("android.intent.action.CONFIGURATION_CHANGED".equals(action) && CCHost.shown && !SystemBlur.live()) {
                                View view = (View) CCHost.cc.get();
                                if (view == null || !Backdrop.fits(view)) {
                                    Backdrop.forget(action);
                                }
                                CCHost.MAIN.removeCallbacks(CCHost.RECAPTURE);
                                CCHost.MAIN.postDelayed(CCHost.RECAPTURE, 400L);
                                return;
                            }
                            if ("android.intent.action.SCREEN_OFF".equals(action)) {
                                Backdrop.forgetScreen(action);
                            } else {
                                Backdrop.forget(action);
                            }
                        } catch (Throwable th) {
                            XLog.e("backdrop forget", th);
                        }
                    }
                }, intentFilter, 4);
            } catch (Throwable th) {
                XLog.e("backdrop receiver", th);
            }
        }
    }

    private static void hookCtor(ClassLoader classLoader, String str, CtorBody ctorBody) {
        try {
            XposedBridge.hookAllConstructors(Class.forName(str, false, classLoader), SafeHook.after(str, CCHost$$Lambda$9.lambdaFactory$(ctorBody)));
        } catch (Throwable th) {
            XLog.e("hook " + str, th);
        }
    }
}
