package dev.flexy.controlcenter;

import android.app.Fragment;
import android.view.View;
import android.view.ViewGroup;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import dev.flexy.controlcenter.Entry;
import dev.flexy.controlcenter.SafeHook;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.Set;

/* loaded from: classes.dex */
final class LegacyQs {
    private static final String FRAGMENT_LISTENER = "com.android.systemui.shade.QuickSettingsControllerImpl$QsFragmentListener";
    private static final String SCROLL_ID = "expanded_qs_scroll_view";
    private static final String SPLIT = "com.android.systemui.shade.SecPanelSplitHelper";
    private static final String TRANSITION = "com.android.systemui.qs.animator.PanelTransitionAnimator";
    static boolean adapterSlid;
    private static boolean fallbackLogged;
    private static final Entry.CachedField QS_SCROLL = new Entry.CachedField("qsScrollView");
    private static final Entry.CachedField STATE = new Entry.CachedField("currentState");
    private static final Entry.CachedField TRANSITION_STATE = new Entry.CachedField("panelTransitionState");
    private static WeakReference<View> refused = new WeakReference<>(null);
    private static final Entry.CachedField STATE_ON_DOWN = new Entry.CachedField("stateOnDown");

    private LegacyQs() {
    }

    static int installHooks(ClassLoader classLoader) {
        SafeHook.Body body;
        int i = -1;
        try {
            Class<?> cls = Class.forName(SPLIT, false, classLoader);
            if (View.class.isAssignableFrom(cls.getDeclaredField("qsScrollView").getType())) {
                ControlCenter.legacy = true;
                try {
                    i = count(XposedBridge.hookAllMethods(cls, "updateTransitionVisibility", SafeHook.after("legacy qs transition", LegacyQs$$Lambda$1.instance))) + 0;
                } catch (Throwable th) {
                    XLog.e("legacy qs: transition hook", th);
                    i = 0;
                }
                try {
                    Class<?> cls2 = Class.forName(FRAGMENT_LISTENER, false, classLoader);
                    body = LegacyQs$$Lambda$2.instance;
                    i += count(XposedBridge.hookAllMethods(cls2, "onFragmentViewCreated", SafeHook.after("legacy qs fragment", body)));
                } catch (Throwable th2) {
                    XLog.e("legacy qs: fragment hook", th2);
                }
                XLog.i("quick settings: One UI 8.0 path (no SecQSPanelCompose.attachComposeView): the Control Center goes on SecPanelSplitHelper.qsScrollView (#expanded_qs_scroll_view), One UI's legacy panel stays laid out under it, not drawn");
            }
        } catch (Throwable th3) {
        }
        return i;
    }

    static /* synthetic */ void lambda$installHooks$0(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        View root = root(methodHookParam.thisObject);
        if (root != null) {
            ControlCenter.onRootVisibility(root);
        }
    }

    static /* synthetic */ void lambda$installHooks$1(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        if (methodHookParam.args.length > 0) {
            fromFragment(methodHookParam.args[0]);
        }
    }

    private static void fromFragment(Object obj) {
        View view;
        int identifier;
        if ((obj instanceof Fragment) && (view = ((Fragment) obj).getView()) != null && (identifier = view.getResources().getIdentifier(SCROLL_ID, "id", view.getContext().getPackageName())) != 0) {
            View findViewById = view.findViewById(identifier);
            if (findViewById instanceof ViewGroup) {
                ensure((ViewGroup) findViewById);
            }
        }
    }

    static View root(Object obj) {
        Object obj2 = QS_SCROLL.get(obj);
        if (obj2 instanceof ViewGroup) {
            return ensure((ViewGroup) obj2) ? (View) obj2 : null;
        }
        return null;
    }

    private static boolean ensure(ViewGroup viewGroup) {
        if (ControlCenter.root() == viewGroup) {
            return true;
        }
        if (refused.get() == viewGroup) {
            return false;
        }
        ControlCenter.install(viewGroup);
        if (ControlCenter.root() == viewGroup) {
            return true;
        }
        refused = new WeakReference<>(viewGroup);
        return false;
    }

    static void sync(Object obj) {
        int i;
        View root = root(obj);
        if (root != null && (i = STATE.getInt(obj, ControlCenter.splitState)) != ControlCenter.splitState) {
            ControlCenter.onSplitState(root, i);
        }
    }

    static int hookSlide(ClassLoader classLoader) {
        SafeHook.Body body;
        try {
            Class<?> cls = Class.forName(TRANSITION, false, classLoader);
            Method method = null;
            for (Method method2 : cls.getDeclaredMethods()) {
                if ("slide".equals(method2.getName())) {
                    if (method != null) {
                        throw new NoSuchMethodException("slide x2");
                    }
                    method = method2;
                }
            }
            if (method == null) {
                throw new NoSuchMethodException("no slide");
            }
            Class<?>[] parameterTypes = method.getParameterTypes();
            if (parameterTypes.length != 4 || parameterTypes[0] != Float.TYPE || parameterTypes[1] != Float.TYPE || !parameterTypes[2].isEnum() || parameterTypes[3] != Integer.TYPE) {
                throw new NoSuchMethodException("slide" + Arrays.toString(parameterTypes));
            }
            body = LegacyQs$$Lambda$3.instance;
            int count = count(XposedBridge.hookAllMethods(cls, "slide", SafeHook.after("legacy slide", body)));
            if (count > 0) {
                XLog.i("slide: One UI 8.0 path (no SecQSPanelComposeAdapter.setSlideFraction): PanelTransitionAnimator.slide's fraction");
                return count;
            }
            return count;
        } catch (Throwable th) {
            XLog.e("slide: no PanelTransitionAnimator.slide either", th);
            return 0;
        }
    }

    static /* synthetic */ void lambda$hookSlide$2(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        onSlide(methodHookParam.thisObject, methodHookParam.args);
    }

    static int hookSlideFallback(ClassLoader classLoader) {
        try {
            Class<?> cls = Class.forName(SPLIT, false, classLoader);
            cls.getDeclaredMethod("setDraggedFraction", Float.TYPE);
            int count = count(XposedBridge.hookAllMethods(cls, "setDraggedFraction", new XC_MethodHook() { // from class: dev.flexy.controlcenter.LegacyQs.1
                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    LegacyQs.adapterSlid = false;
                }

                protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    try {
                        if (!LegacyQs.adapterSlid && methodHookParam.args.length >= 1 && (methodHookParam.args[0] instanceof Float)) {
                            LegacyQs.draggedSlide(methodHookParam.thisObject, ((Float) methodHookParam.args[0]).floatValue());
                        }
                    } catch (Throwable th) {
                        XLog.e("slide fallback", th);
                    }
                }
            }));
            if (count > 0) {
                XLog.i("slide: SecPanelSplitHelper.setDraggedFraction backs the adapter's fraction");
                return count;
            }
            return count;
        } catch (Throwable th) {
            XLog.e("slide: no SecPanelSplitHelper.setDraggedFraction (the adapter's only)", th);
            return 0;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void draggedSlide(Object obj, float f) {
        float max;
        int i = STATE.getInt(obj, -1);
        if (i == 1) {
            max = 1.0f;
        } else if (i == 0) {
            max = 0.0f;
        } else if (i == 2) {
            int i2 = STATE_ON_DOWN.getInt(obj, 0);
            max = Math.max(0.0f, Math.min(1.0f, f));
            if (i2 == 1) {
                max = 1.0f - max;
            }
        } else {
            return;
        }
        if (!fallbackLogged && max > 0.0f && max < 1.0f) {
            fallbackLogged = true;
            XLog.i("slide: One UI skipped setSlideFraction (a pinned heads-up notification?): the fraction from SecPanelSplitHelper's drag");
        }
        ControlCenter.onSlide(max, true);
    }

    private static void onSlide(Object obj, Object[] objArr) {
        float f;
        if (objArr != null && objArr.length >= 3 && (objArr[0] instanceof Float) && (objArr[1] instanceof Float) && ((Float) objArr[1]).floatValue() == 0.0f) {
            float floatValue = ((Float) objArr[0]).floatValue();
            int i = TRANSITION_STATE.getInt(obj, -1);
            if (i == 1) {
                f = 1.0f;
            } else if (i == 2) {
                boolean reversed = PanelSwitch.reversed();
                String name = objArr[2] instanceof Enum ? ((Enum) objArr[2]).name() : null;
                boolean equals = "LEFT".equals(name);
                boolean equals2 = "RIGHT".equals(name);
                if ((reversed || !equals) && !(reversed && equals2)) {
                    f = ((reversed || !equals2) && !(reversed && equals)) ? 0.0f : floatValue;
                } else {
                    f = 1.0f - floatValue;
                }
            } else {
                f = 0.0f;
            }
            ControlCenter.onSlide(f);
        }
    }

    private static int count(Set<?> set) {
        if (set == null) {
            return 0;
        }
        return set.size();
    }
}
