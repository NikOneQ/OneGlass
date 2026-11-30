package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Layout;

/* loaded from: classes.dex */
final /* synthetic */ class EditMode$$Lambda$7 implements Runnable {
    private final int arg$1;
    private final Layout arg$2;
    private final int[] arg$3;
    private final Layout.Placement arg$4;

    private EditMode$$Lambda$7(int i, Layout layout, int[] iArr, Layout.Placement placement) {
        this.arg$1 = i;
        this.arg$2 = layout;
        this.arg$3 = iArr;
        this.arg$4 = placement;
    }

    public static Runnable lambdaFactory$(int i, Layout layout, int[] iArr, Layout.Placement placement) {
        return new EditMode$$Lambda$7(i, layout, iArr, placement);
    }

    @Override // java.lang.Runnable
    public void run() {
        EditMode.lambda$add$9(this.arg$1, this.arg$2, this.arg$3, this.arg$4);
    }
}
