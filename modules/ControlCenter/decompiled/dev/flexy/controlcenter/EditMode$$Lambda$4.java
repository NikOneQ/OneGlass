package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Layout;
import java.util.List;

/* loaded from: classes.dex */
final /* synthetic */ class EditMode$$Lambda$4 implements Runnable {
    private final List arg$1;
    private final Layout arg$2;
    private final Layout.Placement arg$3;
    private final boolean arg$4;
    private final int[] arg$5;
    private final int[] arg$6;
    private final int arg$7;
    private final int arg$8;
    private final CCView arg$9;

    private EditMode$$Lambda$4(List list, Layout layout, Layout.Placement placement, boolean z, int[] iArr, int[] iArr2, int i, int i2, CCView cCView) {
        this.arg$1 = list;
        this.arg$2 = layout;
        this.arg$3 = placement;
        this.arg$4 = z;
        this.arg$5 = iArr;
        this.arg$6 = iArr2;
        this.arg$7 = i;
        this.arg$8 = i2;
        this.arg$9 = cCView;
    }

    public static Runnable lambdaFactory$(List list, Layout layout, Layout.Placement placement, boolean z, int[] iArr, int[] iArr2, int i, int i2, CCView cCView) {
        return new EditMode$$Lambda$4(list, layout, placement, z, iArr, iArr2, i, i2, cCView);
    }

    @Override // java.lang.Runnable
    public void run() {
        EditMode.lambda$drop$6(this.arg$1, this.arg$2, this.arg$3, this.arg$4, this.arg$5, this.arg$6, this.arg$7, this.arg$8, this.arg$9);
    }
}
