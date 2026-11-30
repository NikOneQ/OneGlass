package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Rows;
import java.util.List;

/* loaded from: classes.dex */
final /* synthetic */ class SettingsActivity$$Lambda$16 implements Runnable {
    private final SettingsActivity arg$1;
    private final String arg$2;
    private final Rows.Row arg$3;
    private final List arg$4;

    private SettingsActivity$$Lambda$16(SettingsActivity settingsActivity, String str, Rows.Row row, List list) {
        this.arg$1 = settingsActivity;
        this.arg$2 = str;
        this.arg$3 = row;
        this.arg$4 = list;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity, String str, Rows.Row row, List list) {
        return new SettingsActivity$$Lambda$16(settingsActivity, str, row, list);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.arg$1.choose(this.arg$2, "", this.arg$3, this.arg$4);
    }
}
