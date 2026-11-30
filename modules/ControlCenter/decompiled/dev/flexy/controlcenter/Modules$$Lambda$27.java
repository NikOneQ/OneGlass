package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class Modules$$Lambda$27 implements Fn.Bool {
    private static final Modules$$Lambda$27 instance = new Modules$$Lambda$27();

    private Modules$$Lambda$27() {
    }

    @Override // dev.flexy.controlcenter.Fn.Bool
    public boolean get() {
        return Controls.torch();
    }
}
