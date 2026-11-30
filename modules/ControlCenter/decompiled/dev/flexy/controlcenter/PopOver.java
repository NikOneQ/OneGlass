package dev.flexy.controlcenter;

import android.view.View;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import dev.flexy.controlcenter.SafeHook;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/* loaded from: classes.dex */
final class PopOver {
    private static final String LISTENER = "com.android.systemui.shade.PanelPopOverManager$popOverInsetsListener$1";
    private static final String MANAGER = "com.android.systemui.shade.PanelPopOverManager";
    private static Method need;
    private static boolean on;
    private static Method setInsets;
    private static Class<?> setInsetsFor;
    private static boolean touchFailed;
    private static Field[] views;
    private static final String[] VIEWS = {"blurView", "blur", "background", "largeShadowView", "smallShadowView"};
    private static final Object[] FRAME = {0};
    private static final Object[] NO_ARGS = new Object[0];
    private static WeakReference<Object> manager = new WeakReference<>(null);
    private static final int[] LOC = new int[2];

    private PopOver() {
    }

    static void installHooks(ClassLoader classLoader) {
        int i;
        SafeHook.Body body;
        int i2 = 0;
        try {
            Class<?> cls = Class.forName(MANAGER, false, classLoader);
            try {
                need = cls.getDeclaredMethod("getNeedToPopOver", new Class[0]);
                need.setAccessible(true);
            } catch (Throwable th) {
                need = null;
            }
            Field[] fieldArr = new Field[VIEWS.length];
            int i3 = 0;
            for (int i4 = 0; i4 < VIEWS.length; i4++) {
                try {
                    fieldArr[i4] = cls.getDeclaredField(VIEWS[i4]);
                    fieldArr[i4].setAccessible(true);
                    i3++;
                } catch (Throwable th2) {
                    fieldArr[i4] = null;
                }
            }
            views = fieldArr;
            try {
                XposedBridge.hookAllConstructors(cls, SafeHook.after("pop-over manager", PopOver$$Lambda$1.instance));
                i2 = 1;
            } catch (Throwable th3) {
                XLog.e("pop-over: constructor", th3);
            }
            try {
                XposedBridge.hookAllMethods(cls, "setTouchableArea", SafeHook.before("pop-over area", PopOver$$Lambda$2.instance));
                i = i2 + 1;
            } catch (Throwable th4) {
                XLog.e("pop-over: touchable area", th4);
                i = i2;
            }
            try {
                Class<?> cls2 = Class.forName(LISTENER, false, classLoader);
                body = PopOver$$Lambda$3.instance;
                XposedBridge.hookAllMethods(cls2, "onComputeInternalInsets", SafeHook.after("pop-over insets", body));
                i++;
            } catch (Throwable th5) {
                XLog.e("pop-over: insets listener", th5);
            }
            XLog.i("pop-over: hooks " + i + ", card views " + i3 + "/" + VIEWS.length + (need != null ? "" : ", no getNeedToPopOver"));
        } catch (Throwable th6) {
            XLog.i("pop-over: no com.android.systemui.shade.PanelPopOverManager (nothing to do)");
        }
    }

    static /* synthetic */ void lambda$installHooks$1(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        if (methodHookParam.thisObject != null) {
            manager = new WeakReference<>(methodHookParam.thisObject);
        }
        on = true;
        if (!CCHost.covering() || methodHookParam.args.length == 0 || !wholeWindow(methodHookParam.args[0])) {
            return;
        }
        methodHookParam.setResult((Object) null);
    }

    static /* synthetic */ void lambda$installHooks$2(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        if (!CCHost.covering() || methodHookParam.args.length <= 0) {
            return;
        }
        wholeWindow(methodHookParam.args[0]);
    }

    private static boolean wholeWindow(Object obj) {
        if (obj == null || touchFailed) {
            return false;
        }
        try {
            Method method = setInsets;
            if (method == null || setInsetsFor != obj.getClass()) {
                method = obj.getClass().getMethod("setTouchableInsets", Integer.TYPE);
                method.setAccessible(true);
                setInsets = method;
                setInsetsFor = obj.getClass();
            }
            method.invoke(obj, FRAME);
            return true;
        } catch (Throwable th) {
            touchFailed = true;
            XLog.e("pop-over: the whole window touchable", th);
            return false;
        }
    }

    static boolean on() {
        return on;
    }

    static boolean card(float[] fArr) {
        Field[] fieldArr = views;
        Object obj = manager.get();
        if (fieldArr == null || obj == null || fieldArr[0] == null) {
            return false;
        }
        try {
            Object obj2 = fieldArr[0].get(obj);
            if (!(obj2 instanceof View)) {
                return false;
            }
            View view = (View) obj2;
            if (!view.isAttachedToWindow() || view.getWidth() <= 0) {
                return false;
            }
            view.getLocationOnScreen(LOC);
            fArr[0] = LOC[0] - view.getTranslationX();
            fArr[1] = LOC[1];
            fArr[2] = view.getWidth();
            fArr[3] = view.getHeight();
            return true;
        } catch (Throwable th) {
            return false;
        }
    }

    static void refresh() {
        Object obj = manager.get();
        Method method = need;
        if (obj == null || method == null) {
            on = false;
            return;
        }
        try {
            on = Boolean.TRUE.equals(method.invoke(obj, NO_ARGS));
        } catch (Throwable th) {
            on = false;
        }
    }

    static void apply(boolean z) {
        Field[] fieldArr = views;
        Object obj = manager.get();
        if (fieldArr != null && obj != null) {
            if (!z || on) {
                int i = 0;
                while (true) {
                    int i2 = i;
                    if (i2 < fieldArr.length) {
                        if (fieldArr[i2] != null) {
                            try {
                                Object obj2 = fieldArr[i2].get(obj);
                                if (obj2 instanceof View) {
                                    CCHost.hide((View) obj2, z);
                                }
                            } catch (Throwable th) {
                                fieldArr[i2] = null;
                            }
                        }
                        i = i2 + 1;
                    } else {
                        return;
                    }
                }
            }
        }
    }
}
