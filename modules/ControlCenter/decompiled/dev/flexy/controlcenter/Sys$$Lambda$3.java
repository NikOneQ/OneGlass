package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class Sys$$Lambda$3 implements SafeHook.Body {
    private final String arg$1;

    private Sys$$Lambda$3(String str) {
        this.arg$1 = str;
    }

    public static SafeHook.Body lambdaFactory$(String str) {
        return new Sys$$Lambda$3(str);
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        Sys.lambda$catchInstances$2(this.arg$1, methodHookParam);
    }
}
