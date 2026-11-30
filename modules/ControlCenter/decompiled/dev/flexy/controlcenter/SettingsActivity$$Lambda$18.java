package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Rows;
import java.util.List;

/* loaded from: classes.dex */
final /* synthetic */ class SettingsActivity$$Lambda$18 implements Runnable {
    private final SettingsActivity arg$1;
    private final Rows.Section arg$2;
    private final Rows.Row arg$3;
    private final String arg$4;
    private final String arg$5;
    private final List arg$6;
    private final List arg$7;
    private final Runnable arg$8;

    private SettingsActivity$$Lambda$18(SettingsActivity settingsActivity, Rows.Section section, Rows.Row row, String str, String str2, List list, List list2, Runnable runnable) {
        this.arg$1 = settingsActivity;
        this.arg$2 = section;
        this.arg$3 = row;
        this.arg$4 = str;
        this.arg$5 = str2;
        this.arg$6 = list;
        this.arg$7 = list2;
        this.arg$8 = runnable;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity, Rows.Section section, Rows.Row row, String str, String str2, List list, List list2, Runnable runnable) {
        return new SettingsActivity$$Lambda$18(settingsActivity, section, row, str, str2, list, list2, runnable);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lambda$buildPicker$18(this.arg$1, this.arg$2, this.arg$3, this.arg$4, this.arg$5, this.arg$6, this.arg$7, this.arg$8);
    }
}
