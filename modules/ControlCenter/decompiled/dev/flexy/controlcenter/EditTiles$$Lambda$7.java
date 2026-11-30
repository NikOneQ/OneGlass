package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final /* synthetic */ class EditTiles$$Lambda$7 implements Fn.Factory {
    private final String arg$1;

    private EditTiles$$Lambda$7(String str) {
        this.arg$1 = str;
    }

    public static Fn.Factory lambdaFactory$(String str) {
        return new EditTiles$$Lambda$7(str);
    }

    @Override // dev.flexy.controlcenter.Fn.Factory
    public Module create(Modules.Info info) {
        return EditTiles.lambda$ensureKind$6(this.arg$1, info);
    }
}
