package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Rows;

/* loaded from: classes.dex */
final /* synthetic */ class SettingsActivity$$Lambda$13 implements Runnable {
    private final SettingsActivity arg$1;
    private final Rows.Row arg$2;
    private final Rows.Row arg$3;

    private SettingsActivity$$Lambda$13(SettingsActivity settingsActivity, Rows.Row row, Rows.Row row2) {
        this.arg$1 = settingsActivity;
        this.arg$2 = row;
        this.arg$3 = row2;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity, Rows.Row row, Rows.Row row2) {
        return new SettingsActivity$$Lambda$13(settingsActivity, row, row2);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.arg$1.setBackdrop(SettingsActivity.PICK_FONT, this.arg$2, this.arg$3);
    }
}
