package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$19 implements Fn.Str {
    private final String[] arg$1;

    private CtlControls$$Lambda$19(String[] strArr) {
        this.arg$1 = strArr;
    }

    public static Fn.Str lambdaFactory$(String[] strArr) {
        return new CtlControls$$Lambda$19(strArr);
    }

    @Override // dev.flexy.controlcenter.Fn.Str
    public String get() {
        return CtlText.t(this.arg$1);
    }
}
