package dev.flexy.controlcenter;

import android.view.View;
import android.view.ViewGroup;
import de.robv.android.xposed.IXposedHookLoadPackage;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.callbacks.XC_LoadPackage;
import dev.flexy.controlcenter.SafeHook;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.util.Set;

/* loaded from: classes.dex */
public final class Entry implements IXposedHookLoadPackage {
    static final String PANEL = "com.android.systemui.samsung.quicksetting.SecQSPanelCompose";
    static final String ROOT = "com.android.systemui.samsung.quicksetting.view.SecQSPanelComposeRoot";
    private static final CachedField COMPOSE_ROOT = new CachedField("composeRoot");
    private static final CachedField CURRENT_STATE = new CachedField("currentState");
    private static final CachedField FRACTION = new CachedField("fraction");
    private static final CachedField TRACKING = new CachedField("tracking");

    public void handleLoadPackage(XC_LoadPackage.LoadPackageParam loadPackageParam) {
        SafeHook.Body body;
        SafeHook.Body body2;
        SafeHook.Body body3;
        SafeHook.Body body4;
        SafeHook.Body body5;
        SafeHook.Body body6;
        SafeHook.Body body7;
        SafeHook.Body body8;
        int i = 0;
        if ("com.android.systemui".equals(loadPackageParam.packageName)) {
            if (loadPackageParam.processName == null || "com.android.systemui".equals(loadPackageParam.processName)) {
                ClassLoader classLoader = loadPackageParam.classLoader;
                XLog.i("Control Center 2.41 in System UI");
                StringBuilder sb = new StringBuilder();
                try {
                    Sys.installHooks(classLoader);
                } catch (Throwable th) {
                    XLog.e("sys hooks", th);
                }
                try {
                    CCHost.installHooks(classLoader);
                } catch (Throwable th2) {
                    XLog.e("host hooks", th2);
                }
                try {
                    SystemBlur.installHooks(classLoader);
                } catch (Throwable th3) {
                    XLog.e("blur hooks", th3);
                }
                try {
                    ShotGate.installHooks(classLoader);
                } catch (Throwable th4) {
                    XLog.e("shot hooks", th4);
                }
                try {
                    Features.installHooks(classLoader);
                } catch (Throwable th5) {
                    XLog.e("feature hooks", th5);
                }
                QsQuiet.installHooks(classLoader);
                try {
                    counted(sb, "back", count(XposedBridge.hookAllMethods(Class.forName("com.android.systemui.back.domain.interactor.BackActionInteractor", false, classLoader), "onBackRequested", SafeHook.before("back", Entry$$Lambda$1.instance))));
                } catch (Throwable th6) {
                    XLog.e("back hooks", th6);
                }
                ClassNotFoundException e = null;
                try {
                    Class<?> cls = Class.forName(PANEL, false, classLoader);
                    body8 = Entry$$Lambda$2.instance;
                    i = count(XposedBridge.hookAllMethods(cls, "attachComposeView", SafeHook.after("attach", body8)));
                    counted(sb, "panel", i);
                } catch (ClassNotFoundException e2) {
                    e = e2;
                } catch (Throwable th7) {
                    XLog.e("no quick settings panel (com.android.systemui.samsung.quicksetting.SecQSPanelCompose), nothing replaced", th7);
                    return;
                }
                if (i == 0) {
                    int installHooks = LegacyQs.installHooks(classLoader);
                    if (installHooks < 0) {
                        XLog.e("no quick settings panel (com.android.systemui.samsung.quicksetting.SecQSPanelCompose.attachComposeView, nor SecPanelSplitHelper.qsScrollView), nothing replaced", e);
                        return;
                    }
                    counted(sb, "legacy panel", installHooks);
                }
                try {
                    Class<?> cls2 = Class.forName(ROOT, false, classLoader);
                    body7 = Entry$$Lambda$3.instance;
                    counted(sb, "root", count(XposedBridge.hookAllMethods(cls2, "setVisibility", SafeHook.after("root visibility", body7))));
                } catch (Throwable th8) {
                    XLog.e("root hooks", th8);
                }
                try {
                    Class<?> cls3 = Class.forName("com.android.systemui.shade.SecPanelSplitHelper", false, classLoader);
                    body5 = Entry$$Lambda$4.instance;
                    XposedBridge.hookAllMethods(cls3, "updatePanelVisibility", SafeHook.after("split state", body5));
                    body6 = Entry$$Lambda$5.instance;
                    counted(sb, "expansion", count(XposedBridge.hookAllMethods(cls3, "onPanelExpansionChanged", SafeHook.after("expansion", body6))));
                } catch (Throwable th9) {
                    XLog.e("expansion hooks", th9);
                }
                try {
                    Class<?> cls4 = Class.forName("com.android.systemui.samsung.quicksetting.SecQSPanelComposeAdapter", false, classLoader);
                    body4 = Entry$$Lambda$6.instance;
                    int count = count(XposedBridge.hookAllMethods(cls4, "setSlideFraction", SafeHook.after("slide", body4)));
                    if (count == 0) {
                        count = LegacyQs.hookSlide(classLoader);
                    } else {
                        LegacyQs.hookSlideFallback(classLoader);
                    }
                    counted(sb, "slide", count);
                } catch (Throwable th10) {
                    int hookSlide = LegacyQs.hookSlide(classLoader);
                    if (hookSlide > 0) {
                        counted(sb, "slide", hookSlide);
                    } else {
                        XLog.e("slide hooks", th10);
                    }
                }
                try {
                    Class<?> cls5 = Class.forName("com.android.systemui.qs.SecQuickStatusBarHeader", false, classLoader);
                    body3 = Entry$$Lambda$7.instance;
                    counted(sb, "header", count(XposedBridge.hookAllMethods(cls5, "onInterceptTouchEvent", SafeHook.before("header touch", body3))));
                } catch (Throwable th11) {
                    XLog.e("header hooks", th11);
                }
                try {
                    Class<?> cls6 = Class.forName("com.android.systemui.qs.external.CustomTile", false, classLoader);
                    body2 = Entry$$Lambda$8.instance;
                    counted(sb, "tile", count(XposedBridge.hookAllConstructors(cls6, SafeHook.after("custom tile", body2))));
                } catch (Throwable th12) {
                    XLog.e("custom tiles", th12);
                }
                try {
                    Class<?> cls7 = Class.forName("com.android.systemui.statusbar.phone.ActivityStarterImpl", false, classLoader);
                    body = Entry$$Lambda$9.instance;
                    counted(sb, "starter", count(XposedBridge.hookAllConstructors(cls7, SafeHook.after("starter", body))));
                } catch (Throwable th13) {
                    XLog.e("no activity starter, apps open directly", th13);
                }
                XLog.i("shade hooks: " + ((Object) sb));
            }
        }
    }

    static /* synthetic */ void lambda$handleLoadPackage$0(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        Object obj = Sys.get(methodHookParam.thisObject, "statusBarKeyguardViewManager");
        if ((obj == null || !Boolean.TRUE.equals(Sys.call(obj, "canHandleBackPressed", new Object[0]))) && ControlCenter.onBack()) {
            methodHookParam.setResult(true);
        }
    }

    static /* synthetic */ void lambda$handleLoadPackage$1(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        View rootOf = rootOf(methodHookParam.thisObject);
        if (rootOf instanceof ViewGroup) {
            ControlCenter.install((ViewGroup) rootOf);
        }
    }

    static /* synthetic */ void lambda$handleLoadPackage$2(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        ControlCenter.onRootVisibility((View) methodHookParam.thisObject);
    }

    static /* synthetic */ void lambda$handleLoadPackage$3(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        PanelSwitch.setHelper(methodHookParam.thisObject);
        Object obj = COMPOSE_ROOT.get(methodHookParam.thisObject);
        if (obj == null && ControlCenter.legacy) {
            obj = LegacyQs.root(methodHookParam.thisObject);
        }
        ControlCenter.onSplitState(obj instanceof View ? (View) obj : null, CURRENT_STATE.getInt(methodHookParam.thisObject, 1));
    }

    static /* synthetic */ void lambda$handleLoadPackage$4(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        PanelSwitch.setHelper(methodHookParam.thisObject);
        Object obj = methodHookParam.args.length > 0 ? methodHookParam.args[0] : null;
        if (obj != null) {
            if (ControlCenter.legacy) {
                LegacyQs.sync(methodHookParam.thisObject);
            }
            ControlCenter.onExpansion(FRACTION.getFloat(obj, 1.0f), TRACKING.getBoolean(obj, true));
        }
    }

    static /* synthetic */ void lambda$handleLoadPackage$5(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        if (methodHookParam.args.length > 0 && (methodHookParam.args[0] instanceof Float)) {
            LegacyQs.adapterSlid = true;
            ControlCenter.onSlide(((Float) methodHookParam.args[0]).floatValue());
        }
    }

    static /* synthetic */ void lambda$handleLoadPackage$6(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        if (ControlCenter.headerHidden((View) methodHookParam.thisObject)) {
            methodHookParam.setResult(true);
        }
    }

    static /* synthetic */ void lambda$handleLoadPackage$7(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        Launch.TILES.add(new WeakReference<>(methodHookParam.thisObject));
    }

    static /* synthetic */ void lambda$handleLoadPackage$8(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        Launch.starter = methodHookParam.thisObject;
    }

    private static View rootOf(Object obj) {
        Object obj2;
        for (Class<?> cls = obj.getClass(); cls != null; cls = cls.getSuperclass()) {
            try {
                Field declaredField = cls.getDeclaredField("mView");
                declaredField.setAccessible(true);
                obj2 = declaredField.get(obj);
            } catch (NoSuchFieldException e) {
            } catch (Throwable th) {
                return null;
            }
            if (obj2 instanceof View) {
                return (View) obj2;
            }
            continue;
        }
        return null;
    }

    static final class CachedField {
        private Field field;
        private Class<?> forClass;
        private boolean missingLogged;
        private final String name;

        CachedField(String str) {
            this.name = str;
        }

        Object get(Object obj) {
            Field find = find(obj);
            if (find == null) {
                return null;
            }
            try {
                return find.get(obj);
            } catch (Throwable th) {
                return null;
            }
        }

        float getFloat(Object obj, float f) {
            Field find = find(obj);
            if (find != null) {
                try {
                    return find.getFloat(obj);
                } catch (Throwable th) {
                    return f;
                }
            }
            return f;
        }

        boolean getBoolean(Object obj, boolean z) {
            Field find = find(obj);
            if (find == null) {
                if (!this.missingLogged && obj != null) {
                    this.missingLogged = true;
                    XLog.i("no field " + this.name + " in " + obj.getClass().getName() + ": " + z);
                    return z;
                }
                return z;
            }
            try {
                return find.getBoolean(obj);
            } catch (Throwable th) {
                return z;
            }
        }

        int getInt(Object obj, int i) {
            Field find = find(obj);
            if (find != null) {
                try {
                    return find.getType() == Integer.TYPE ? find.getInt(obj) : Math.round(find.getFloat(obj));
                } catch (Throwable th) {
                    return i;
                }
            }
            return i;
        }

        private Field find(Object obj) {
            if (obj == null) {
                return null;
            }
            Class<?> cls = obj.getClass();
            if (cls != this.forClass) {
                this.forClass = cls;
                this.field = null;
                for (Class<?> cls2 = cls; cls2 != null && this.field == null; cls2 = cls2.getSuperclass()) {
                    try {
                        Field declaredField = cls2.getDeclaredField(this.name);
                        declaredField.setAccessible(true);
                        this.field = declaredField;
                    } catch (NoSuchFieldException e) {
                    } catch (Throwable th) {
                    }
                }
            }
            return this.field;
        }
    }

    private static int count(Set<?> set) {
        if (set == null) {
            return 0;
        }
        return set.size();
    }

    private static void counted(StringBuilder sb, String str, int i) {
        sb.append(sb.length() == 0 ? "" : ", ").append(str).append(' ').append(i);
    }
}
