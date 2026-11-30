package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Layout;
import java.util.List;

/* loaded from: classes.dex */
final /* synthetic */ class EditMode$$Lambda$5 implements Runnable {
    private final List arg$1;
    private final Layout.Placement arg$2;
    private final Layout arg$3;
    private final int arg$4;

    private EditMode$$Lambda$5(List list, Layout.Placement placement, Layout layout, int i) {
        this.arg$1 = list;
        this.arg$2 = placement;
        this.arg$3 = layout;
        this.arg$4 = i;
    }

    public static Runnable lambdaFactory$(List list, Layout.Placement placement, Layout layout, int i) {
        return new EditMode$$Lambda$5(list, placement, layout, i);
    }

    @Override // java.lang.Runnable
    public void run() {
        EditMode.lambda$removeNow$7(this.arg$1, this.arg$2, this.arg$3, this.arg$4);
    }
}
