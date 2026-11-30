package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Layout;

/* loaded from: classes.dex */
final /* synthetic */ class EditMode$$Lambda$2 implements Runnable {
    private final CCView arg$1;
    private final Layout.Placement arg$2;

    private EditMode$$Lambda$2(CCView cCView, Layout.Placement placement) {
        this.arg$1 = cCView;
        this.arg$2 = placement;
    }

    public static Runnable lambdaFactory$(CCView cCView, Layout.Placement placement) {
        return new EditMode$$Lambda$2(cCView, placement);
    }

    @Override // java.lang.Runnable
    public void run() {
        EditMode.lambda$frame$1(this.arg$1, this.arg$2);
    }
}
