package dev.flexy.controlcenter;

import android.view.View;
import android.view.ViewGroup;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/* loaded from: classes.dex */
final class QsQuiet {
    private static final String ADAPTER = "com.android.systemui.samsung.quicksetting.SecQSPanelComposeAdapter";
    private static final String ANIMATOR = "com.android.systemui.qs.animator.PanelSplitOpenAnimator";
    private static final String COMPOSE_VIEW = "androidx.compose.ui.platform.ComposeView";
    private static final String RUNE = "com.android.systemui.QpRune";
    private static boolean broken;
    private static int composeBuild;
    private static int held;
    private static boolean installed;
    private static boolean loggedHeld;
    private static boolean loggedPassed;
    private static Field runeField;
    private static final Float ZERO = Float.valueOf(0.0f);
    private static volatile WeakReference<View> compose = new WeakReference<>(null);

    private QsQuiet() {
    }

    static void installHooks(ClassLoader classLoader) {
        if (ControlCenter.legacy || !composeRune(classLoader)) {
            XLog.i("qs quiet: not needed (One UI 8.0: legacy quick settings, no Compose grid)");
            return;
        }
        try {
            Class<?> cls = Class.forName(ANIMATOR, false, classLoader);
            Method declaredMethod = cls.getDeclaredMethod("setOverScrollAmount", Float.TYPE);
            if (declaredMethod.getReturnType() != Void.TYPE) {
                throw new NoSuchMethodException("setOverScrollAmount returns " + declaredMethod.getReturnType());
            }
            only(cls, "setOverScrollAmount");
            if (cls.getDeclaredField("overExpansionAmount").getType() != Float.TYPE) {
                throw new NoSuchFieldException("overExpansionAmount is not a float");
            }
            cls.getDeclaredField("overExpansionBarAnimators");
            Class<?> cls2 = Class.forName(ADAPTER, false, classLoader);
            if (cls.getDeclaredField("composeAdapter").getType() != cls2) {
                throw new NoSuchFieldException("composeAdapter is not the compose adapter");
            }
            cls2.getDeclaredField("_overscrollFraction");
            Field declaredField = Class.forName(RUNE, false, classLoader).getDeclaredField("QUICK_PANEL_COMPOSE");
            if (declaredField.getType() != Boolean.TYPE) {
                throw new NoSuchFieldException("QUICK_PANEL_COMPOSE is not a boolean");
            }
            declaredField.setAccessible(true);
            runeField = declaredField;
            Class<?> cls3 = Class.forName("com.android.systemui.samsung.quicksetting.SecQSPanelCompose", false, classLoader);
            only(cls3, "attachComposeView");
            XposedBridge.hookAllMethods(cls3, "attachComposeView", SafeHook.after("qs quiet attach", QsQuiet$$Lambda$1.instance));
            XposedBridge.hookAllMethods(cls, "setOverScrollAmount", SafeHook.before("qs quiet overscroll", QsQuiet$$Lambda$2.instance));
            installed = true;
            XLog.i("qs quiet: installed (One UI's overscroll held at 0 while its quick settings are hidden)");
        } catch (Throwable th) {
            XLog.e("qs quiet: off, One UI's quick settings as they are", th);
        }
    }

    private static boolean composeRune(ClassLoader classLoader) {
        try {
            Class.forName(RUNE, false, classLoader).getDeclaredField("QUICK_PANEL_COMPOSE");
            return true;
        } catch (NoSuchFieldException e) {
            return false;
        } catch (Throwable th) {
            return true;
        }
    }

    private static void only(Class<?> cls, String str) throws NoSuchMethodException {
        int i = 0;
        for (Method method : cls.getDeclaredMethods()) {
            if (method.getName().equals(str)) {
                i++;
            }
        }
        if (i != 1) {
            throw new NoSuchMethodException(cls.getName() + "." + str + " x" + i);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void onAttach(Object obj) {
        View view = null;
        View rootOf = rootOf(obj);
        if (rootOf instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) rootOf;
            int childCount = viewGroup.getChildCount() - 1;
            while (childCount >= 0 && view == null) {
                View childAt = viewGroup.getChildAt(childCount);
                if (!COMPOSE_VIEW.equals(childAt.getClass().getName())) {
                    childAt = view;
                }
                childCount--;
                view = childAt;
            }
        }
        compose = new WeakReference<>(view);
    }

    private static View rootOf(Object obj) {
        if (obj == null) {
            return null;
        }
        for (Class<?> cls = obj.getClass(); cls != null; cls = cls.getSuperclass()) {
            try {
                Field declaredField = cls.getDeclaredField("mView");
                declaredField.setAccessible(true);
                Object obj2 = declaredField.get(obj);
                return obj2 instanceof View ? (View) obj2 : null;
            } catch (NoSuchFieldException e) {
            } catch (Throwable th) {
                return null;
            }
        }
        return null;
    }

    private static boolean hidden() {
        if (ControlCenter.splitState == 3) {
            return false;
        }
        View view = compose.get();
        return (view == null || view.getVisibility() == 0 || !view.isAttachedToWindow()) ? false : true;
    }

    private static boolean composeBuild() {
        boolean z;
        if (composeBuild == 0) {
            try {
                z = runeField.getBoolean(null);
            } catch (Throwable th) {
                XLog.e("qs quiet: no QUICK_PANEL_COMPOSE, off", th);
                z = false;
            }
            composeBuild = z ? 1 : -1;
            if (!z) {
                XLog.i("qs quiet: not a Compose quick panel, off");
            }
        }
        return composeBuild > 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void onOverScroll(XC_MethodHook.MethodHookParam methodHookParam) {
        if (installed && !broken) {
            try {
                Object[] objArr = methodHookParam.args;
                if (objArr != null && objArr.length == 1 && (objArr[0] instanceof Float) && ((Float) objArr[0]).floatValue() != 0.0f && hidden() && composeBuild()) {
                    objArr[0] = ZERO;
                }
            } catch (Throwable th) {
                broken = true;
                XLog.e("qs quiet: off", th);
            }
        }
    }
}
