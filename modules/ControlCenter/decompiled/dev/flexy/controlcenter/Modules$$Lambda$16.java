package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final /* synthetic */ class Modules$$Lambda$16 implements Fn.Factory {
    private static final Modules$$Lambda$16 instance = new Modules$$Lambda$16();

    private Modules$$Lambda$16() {
    }

    @Override // dev.flexy.controlcenter.Fn.Factory
    public Module create(Modules.Info info) {
        return Modules.lambda$registerBuiltIns$24(info);
    }
}
