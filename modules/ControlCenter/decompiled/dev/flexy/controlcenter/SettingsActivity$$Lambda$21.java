package dev.flexy.controlcenter;

import dev.flexy.controlcenter.SettingsActivity;
import java.text.Collator;
import java.util.Comparator;

/* loaded from: classes.dex */
final /* synthetic */ class SettingsActivity$$Lambda$21 implements Comparator {
    private final Collator arg$1;

    private SettingsActivity$$Lambda$21(Collator collator) {
        this.arg$1 = collator;
    }

    public static Comparator lambdaFactory$(Collator collator) {
        return new SettingsActivity$$Lambda$21(collator);
    }

    @Override // java.util.Comparator
    public int compare(Object obj, Object obj2) {
        return SettingsActivity.lambda$withApps$20(this.arg$1, (SettingsActivity.App) obj, (SettingsActivity.App) obj2);
    }
}
