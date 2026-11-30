package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Layout;

/* loaded from: classes.dex */
final /* synthetic */ class EditMode$$Lambda$3 implements Runnable {
    private final Layout arg$1;
    private final int arg$2;
    private final Layout.Placement arg$3;
    private final int[] arg$4;
    private final int arg$5;

    private EditMode$$Lambda$3(Layout layout, int i, Layout.Placement placement, int[] iArr, int i2) {
        this.arg$1 = layout;
        this.arg$2 = i;
        this.arg$3 = placement;
        this.arg$4 = iArr;
        this.arg$5 = i2;
    }

    public static Runnable lambdaFactory$(Layout layout, int i, Layout.Placement placement, int[] iArr, int i2) {
        return new EditMode$$Lambda$3(layout, i, placement, iArr, i2);
    }

    @Override // java.lang.Runnable
    public void run() {
        EditMode.lambda$movePage$5(this.arg$1, this.arg$2, this.arg$3, this.arg$4, this.arg$5);
    }
}
