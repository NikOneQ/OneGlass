package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureMedia$$Lambda$1 implements SafeHook.Body {
    private final boolean arg$1;
    private final String arg$2;

    private FeatureMedia$$Lambda$1(boolean z, String str) {
        this.arg$1 = z;
        this.arg$2 = str;
    }

    public static SafeHook.Body lambdaFactory$(boolean z, String str) {
        return new FeatureMedia$$Lambda$1(z, str);
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        FeatureMedia.lambda$catchOwner$0(this.arg$1, this.arg$2, methodHookParam);
    }
}
