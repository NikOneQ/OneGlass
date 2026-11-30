package dev.flexy.controlcenter;

import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import dev.flexy.controlcenter.SafeHook;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Member;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/* loaded from: classes.dex */
final class ShotGate {
    static final String CAPTURE_PERMISSION = "com.samsung.permission.CAPTURE";
    static final long CONTROL_WAIT_MS = 1200;
    static final String EXECUTOR = "com.samsung.android.capture.ScreenshotExecutor";
    private static final Set<String> FAILED;
    static final long HOLD_MS = 900;
    static final int ORIGIN_QUICK_PANEL = 3;
    private static final Runnable SEND;
    static final long SETTLE_MS = 200;
    private static boolean controlPending;
    private static long heldAt;
    private static boolean hooked;
    private static boolean loggedCollapse;
    private static boolean loggedControl;
    private static boolean loggedHold;
    private static boolean loggedRelease;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final List<Held> HELD = new ArrayList();
    private static WeakReference<Object> shadeController = new WeakReference<>(null);
    private static final Runnable RELEASE = ShotGate$$Lambda$4.instance;

    static {
        Runnable runnable;
        runnable = ShotGate$$Lambda$5.instance;
        SEND = runnable;
        FAILED = new HashSet();
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Held {
        final Object callback;
        final Member method;
        final Message msg;

        Held(Member member, Object obj, Message message) {
            this.method = member;
            this.callback = obj;
            this.msg = message;
        }
    }

    private ShotGate() {
    }

    static void installHooks(ClassLoader classLoader) {
        SafeHook.Body body;
        SafeHook.Body body2;
        try {
            Class<?> cls = Class.forName("com.android.systemui.shade.ShadeControllerImpl", false, classLoader);
            body2 = ShotGate$$Lambda$1.instance;
            XposedBridge.hookAllConstructors(cls, SafeHook.after("shot: shade controller", body2));
        } catch (Throwable th) {
            XLog.e("shot: no ShadeControllerImpl", th);
        }
        try {
            Class<?> cls2 = Class.forName("com.android.systemui.screenshot.TakeScreenshotService", false, classLoader);
            body = ShotGate$$Lambda$2.instance;
            XposedBridge.hookAllConstructors(cls2, SafeHook.after("shot: service", body));
        } catch (Throwable th2) {
            XLog.e("shot: no TakeScreenshotService, screenshots are not held", th2);
        }
    }

    static /* synthetic */ void lambda$installHooks$0(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        shadeController = new WeakReference<>(methodHookParam.thisObject);
    }

    static /* synthetic */ void lambda$installHooks$1(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        hookHandler(methodHookParam.thisObject);
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x005f  */
    /* JADX WARN: Removed duplicated region for block: B:12:0x006f  */
    /* JADX WARN: Removed duplicated region for block: B:14:0x002c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static void hookHandler(Object obj) throws Throwable {
        Class<?> cls;
        if (!hooked) {
            Object obj2 = Sys.get(obj, "mHandler");
            if (obj2 instanceof Handler) {
                try {
                    Field declaredField = Handler.class.getDeclaredField("mCallback");
                    declaredField.setAccessible(true);
                    Object obj3 = declaredField.get(obj2);
                    cls = obj3 instanceof Handler.Callback ? obj3.getClass() : null;
                } catch (Throwable th) {
                    failed("shot: handler callback", th);
                }
                if (cls == null) {
                    try {
                        Class<?> cls2 = Class.forName(obj.getClass().getName() + "$$ExternalSyntheticLambda0", false, obj.getClass().getClassLoader());
                        if (!Handler.Callback.class.isAssignableFrom(cls2)) {
                            cls2 = cls;
                        }
                        cls = cls2;
                    } catch (Throwable th2) {
                    }
                }
                if (cls != null) {
                    hooked = true;
                    XLog.i("shot: TakeScreenshotService's handler not found, screenshots are not held");
                    return;
                } else {
                    hooked = true;
                    XLog.i("shot: screenshot requests watched (" + cls.getName() + ", " + XposedBridge.hookAllMethods(cls, "handleMessage", new XC_MethodHook() { // from class: dev.flexy.controlcenter.ShotGate.1
                        protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                            try {
                                ShotGate.hold(methodHookParam);
                            } catch (Throwable th3) {
                                ShotGate.failed("shot: hold", th3);
                            }
                        }
                    }).size() + ")");
                    return;
                }
            }
            cls = null;
            if (cls == null) {
            }
            if (cls != null) {
            }
        }
    }

    static boolean controlCenterShown() {
        CCView current;
        return (ControlCenter.splitState == ORIGIN_QUICK_PANEL || (current = ControlCenter.current()) == null || !current.shown()) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void hold(XC_MethodHook.MethodHookParam methodHookParam) {
        if (Looper.myLooper() == Looper.getMainLooper() && methodHookParam.args.length == 1 && (methodHookParam.args[0] instanceof Message)) {
            if (controlCenterShown() || !HELD.isEmpty()) {
                HELD.add(new Held(methodHookParam.method, methodHookParam.thisObject, Message.obtain((Message) methodHookParam.args[0])));
                methodHookParam.setResult(Boolean.TRUE);
                if (HELD.size() == 1) {
                    heldAt = SystemClock.uptimeMillis();
                    MAIN.removeCallbacks(RELEASE);
                    MAIN.postDelayed(RELEASE, HOLD_MS);
                }
                if (ControlCenter.expansion <= 0.0f) {
                    releaseSoon();
                } else {
                    collapseNow();
                }
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:5:0x001f  */
    /* JADX WARN: Removed duplicated region for block: B:8:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static void collapseNow() {
        boolean z;
        Object obj = shadeController.get();
        if (obj != null) {
            try {
                obj.getClass().getMethod("instantCollapseShade", new Class[0]).invoke(obj, new Object[0]);
                z = true;
            } catch (Throwable th) {
                failed("shot: instantCollapseShade", th);
            }
            if (z) {
                Launch.collapse();
                return;
            }
            return;
        }
        z = false;
        if (z) {
        }
    }

    private static void releaseSoon() {
        MAIN.removeCallbacks(RELEASE);
        MAIN.postDelayed(RELEASE, SETTLE_MS);
    }

    static /* synthetic */ void lambda$static$2() {
        try {
            if (!HELD.isEmpty()) {
                long uptimeMillis = SystemClock.uptimeMillis() - heldAt;
                Held[] heldArr = (Held[]) HELD.toArray(new Held[0]);
                HELD.clear();
                for (Held held : heldArr) {
                    try {
                        XposedBridge.invokeOriginalMethod(held.method, held.callback, new Object[]{held.msg});
                    } catch (Throwable th) {
                        failed("shot: release", th);
                    }
                }
            }
        } catch (Throwable th2) {
            failed("shot: release", th2);
        }
    }

    static void fromControl() {
        try {
            controlPending = true;
            MAIN.removeCallbacks(SEND);
            MAIN.postDelayed(SEND, CONTROL_WAIT_MS);
            if (ControlCenter.expansion <= 0.0f) {
                MAIN.removeCallbacks(SEND);
                MAIN.postDelayed(SEND, SETTLE_MS);
            } else {
                Launch.collapse();
            }
        } catch (Throwable th) {
            failed("shot: control", th);
        }
    }

    static /* synthetic */ void lambda$static$4() {
        try {
            if (controlPending) {
                controlPending = false;
                Context context = Controls.context();
                if (context != null) {
                    Runnable lambdaFactory$ = ShotGate$$Lambda$3.lambdaFactory$(context, new Intent(EXECUTOR).putExtra("capturedOrigin", ORIGIN_QUICK_PANEL));
                    Handler handler = Controls.handler();
                    if (handler != null) {
                        handler.post(lambdaFactory$);
                    } else {
                        lambdaFactory$.run();
                    }
                }
            }
        } catch (Throwable th) {
            failed("shot: send", th);
        }
    }

    static /* synthetic */ void lambda$static$3(Context context, Intent intent) {
        try {
            context.sendBroadcast(intent, CAPTURE_PERMISSION);
        } catch (Throwable th) {
            failed("shot: send", th);
        }
    }

    static void onExpansion(float f) {
        if (f <= 0.0f) {
            try {
                if (!HELD.isEmpty()) {
                    releaseSoon();
                }
                if (controlPending) {
                    MAIN.removeCallbacks(SEND);
                    MAIN.postDelayed(SEND, SETTLE_MS);
                }
            } catch (Throwable th) {
                failed("shot: closed", th);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void failed(String str, Throwable th) {
        if (FAILED.add(str)) {
            XLog.e(str, th);
        }
    }
}
