package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import java.util.HashSet;
import java.util.Set;

/* loaded from: classes.dex */
final class SafeHook {
    private static final Set<String> LOGGED = new HashSet();

    interface Body {
        void run(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable;
    }

    private SafeHook() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void failed(String str, Throwable th) {
        synchronized (LOGGED) {
            if (LOGGED.add(str)) {
                XLog.e(str, th);
            }
        }
    }

    static XC_MethodHook before(final String str, final Body body) {
        return new XC_MethodHook() { // from class: dev.flexy.controlcenter.SafeHook.1
            protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                try {
                    Body.this.run(methodHookParam);
                } catch (Throwable th) {
                    SafeHook.failed(str, th);
                }
            }
        };
    }

    static XC_MethodHook after(final String str, final Body body) {
        return new XC_MethodHook() { // from class: dev.flexy.controlcenter.SafeHook.2
            protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                try {
                    Body.this.run(methodHookParam);
                } catch (Throwable th) {
                    SafeHook.failed(str, th);
                }
            }
        };
    }
}
