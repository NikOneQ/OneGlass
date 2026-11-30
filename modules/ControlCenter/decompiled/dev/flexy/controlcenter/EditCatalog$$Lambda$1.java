package dev.flexy.controlcenter;

import dev.flexy.controlcenter.EditCatalog;
import java.text.Collator;
import java.util.Comparator;

/* loaded from: classes.dex */
final /* synthetic */ class EditCatalog$$Lambda$1 implements Comparator {
    private final Collator arg$1;

    private EditCatalog$$Lambda$1(Collator collator) {
        this.arg$1 = collator;
    }

    public static Comparator lambdaFactory$(Collator collator) {
        return new EditCatalog$$Lambda$1(collator);
    }

    @Override // java.util.Comparator
    public int compare(Object obj, Object obj2) {
        int compare;
        compare = this.arg$1.compare(((EditCatalog.Section) obj).title, ((EditCatalog.Section) obj2).title);
        return compare;
    }
}
