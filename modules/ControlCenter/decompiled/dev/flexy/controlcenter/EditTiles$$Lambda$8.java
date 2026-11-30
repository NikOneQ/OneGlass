package dev.flexy.controlcenter;

import dev.flexy.controlcenter.EditTiles;
import java.util.Comparator;

/* loaded from: classes.dex */
final /* synthetic */ class EditTiles$$Lambda$8 implements Comparator {
    private static final EditTiles$$Lambda$8 instance = new EditTiles$$Lambda$8();

    private EditTiles$$Lambda$8() {
    }

    @Override // java.util.Comparator
    public int compare(Object obj, Object obj2) {
        return EditTiles.lambda$offered$7((EditTiles.Mirror) obj, (EditTiles.Mirror) obj2);
    }
}
