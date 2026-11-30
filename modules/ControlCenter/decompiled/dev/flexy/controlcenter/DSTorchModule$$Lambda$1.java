package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class DSTorchModule$$Lambda$1 implements Fn.Bool {
    private static final DSTorchModule$$Lambda$1 instance = new DSTorchModule$$Lambda$1();

    private DSTorchModule$$Lambda$1() {
    }

    @Override // dev.flexy.controlcenter.Fn.Bool
    public boolean get() {
        boolean z;
        z = Controls.torch();
        return z;
    }
}
