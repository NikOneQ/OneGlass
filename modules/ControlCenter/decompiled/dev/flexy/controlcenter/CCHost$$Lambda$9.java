package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.CCHost;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class CCHost$$Lambda$9 implements SafeHook.Body {
    private final CCHost.CtorBody arg$1;

    private CCHost$$Lambda$9(CCHost.CtorBody ctorBody) {
        this.arg$1 = ctorBody;
    }

    public static SafeHook.Body lambdaFactory$(CCHost.CtorBody ctorBody) {
        return new CCHost$$Lambda$9(ctorBody);
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        this.arg$1.run(methodHookParam);
    }
}
