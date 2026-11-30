package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final /* synthetic */ class Modules$$Lambda$6 implements Fn.Factory {
    private static final Modules$$Lambda$6 instance = new Modules$$Lambda$6();

    private Modules$$Lambda$6() {
    }

    @Override // dev.flexy.controlcenter.Fn.Factory
    public Module create(Modules.Info info) {
        return Modules.lambda$registerBuiltIns$8(info);
    }
}
