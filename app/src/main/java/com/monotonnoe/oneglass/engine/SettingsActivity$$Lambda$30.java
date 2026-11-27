package com.monotonnoe.oneglass.engine;

import com.monotonnoe.oneglass.engine.Rows;

final /* synthetic */ class SettingsActivity$$Lambda$30 implements Runnable {
    private final SettingsActivity arg$1;
    private final int arg$2;
    private final int arg$3;
    private final Rows.Row arg$4;

    private SettingsActivity$$Lambda$30(SettingsActivity settingsActivity, int i, int i2, Rows.Row row) {
        this.arg$1 = settingsActivity;
        this.arg$2 = i;
        this.arg$3 = i2;
        this.arg$4 = row;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity, int i, int i2, Rows.Row row) {
        return new SettingsActivity$$Lambda$30(settingsActivity, i, i2, row);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lam$colorRow$31(this.arg$1, this.arg$2, this.arg$3, this.arg$4);
    }
}
