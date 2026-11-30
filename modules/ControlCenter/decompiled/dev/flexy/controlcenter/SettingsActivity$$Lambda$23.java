package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Rows;
import java.util.List;

/* loaded from: classes.dex */
final /* synthetic */ class SettingsActivity$$Lambda$23 implements Runnable {
    private final SettingsActivity arg$1;
    private final String arg$2;
    private final String arg$3;
    private final Rows.Row[] arg$4;
    private final List arg$5;

    private SettingsActivity$$Lambda$23(SettingsActivity settingsActivity, String str, String str2, Rows.Row[] rowArr, List list) {
        this.arg$1 = settingsActivity;
        this.arg$2 = str;
        this.arg$3 = str2;
        this.arg$4 = rowArr;
        this.arg$5 = list;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity, String str, String str2, Rows.Row[] rowArr, List list) {
        return new SettingsActivity$$Lambda$23(settingsActivity, str, str2, rowArr, list);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lambda$buildPicker$17(this.arg$1, this.arg$2, this.arg$3, this.arg$4, this.arg$5);
    }
}
