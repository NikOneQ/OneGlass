package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final /* synthetic */ class Modules$$Lambda$26 implements Fn.Factory {
    private static final Modules$$Lambda$26 instance = new Modules$$Lambda$26();

    private Modules$$Lambda$26() {
    }

    @Override // dev.flexy.controlcenter.Fn.Factory
    public Module create(Modules.Info info) {
        return Modules.lambda$registerBuiltIns$34(info);
    }
}
