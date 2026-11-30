package dev.flexy.controlcenter;

import java.util.Comparator;
import java.util.List;

/* loaded from: classes.dex */
final /* synthetic */ class EditGrid$$Lambda$1 implements Comparator {
    private final List arg$1;

    private EditGrid$$Lambda$1(List list) {
        this.arg$1 = list;
    }

    public static Comparator lambdaFactory$(List list) {
        return new EditGrid$$Lambda$1(list);
    }

    @Override // java.util.Comparator
    public int compare(Object obj, Object obj2) {
        return EditGrid.lambda$arrange$0(this.arg$1, (Integer) obj, (Integer) obj2);
    }
}
