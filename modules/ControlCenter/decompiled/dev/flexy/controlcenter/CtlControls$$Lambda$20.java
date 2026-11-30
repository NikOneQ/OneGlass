package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$20 implements Fn.Factory {
    private final String arg$1;
    private final Fn.ModuleAction arg$2;
    private final Fn.ModuleAction arg$3;
    private final String arg$4;

    private CtlControls$$Lambda$20(String str, Fn.ModuleAction moduleAction, Fn.ModuleAction moduleAction2, String str2) {
        this.arg$1 = str;
        this.arg$2 = moduleAction;
        this.arg$3 = moduleAction2;
        this.arg$4 = str2;
    }

    public static Fn.Factory lambdaFactory$(String str, Fn.ModuleAction moduleAction, Fn.ModuleAction moduleAction2, String str2) {
        return new CtlControls$$Lambda$20(str, moduleAction, moduleAction2, str2);
    }

    @Override // dev.flexy.controlcenter.Fn.Factory
    public Module create(Modules.Info info) {
        return CtlControls.lambda$launcher$30(this.arg$1, this.arg$2, this.arg$3, this.arg$4, info);
    }
}
