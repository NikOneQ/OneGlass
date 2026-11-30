package dev.flexy.controlcenter;

import android.graphics.Canvas;
import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final class DSTorchModule extends ToggleModule {
    /* JADX WARN: Illegal instructions before constructor call */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    DSTorchModule(Modules.Info info) {
        super(info, r2, r3, -16742145, "flashlight", "flashlight.on");
        Fn.ModuleAction moduleAction;
        Fn.ModuleAction moduleAction2;
        Fn.Bool bool = DSTorchModule$$Lambda$1.instance;
        moduleAction = DSTorchModule$$Lambda$2.instance;
        moduleAction2 = DSTorchModule$$Lambda$3.instance;
        onHold(moduleAction2);
    }

    @Override // dev.flexy.controlcenter.ToggleModule, dev.flexy.controlcenter.Module
    void drawContent(Canvas canvas, CCView cCView, float f) {
        if (!(DSState.torchUsable() || Controls.torch())) {
            f *= 0.4f;
        }
        super.drawContent(canvas, cCView, f);
    }
}
