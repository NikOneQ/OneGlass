package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Rows;

/* loaded from: classes.dex */
final /* synthetic */ class SettingsActivity$$Lambda$9 implements Runnable {
    private final SettingsActivity arg$1;
    private final Rows.Row[] arg$2;
    private final int arg$3;

    private SettingsActivity$$Lambda$9(SettingsActivity settingsActivity, Rows.Row[] rowArr, int i) {
        this.arg$1 = settingsActivity;
        this.arg$2 = rowArr;
        this.arg$3 = i;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity, Rows.Row[] rowArr, int i) {
        return new SettingsActivity$$Lambda$9(settingsActivity, rowArr, i);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lambda$buildLanguage$8(this.arg$1, this.arg$2, this.arg$3);
    }
}
