package com.monotonnoe.oneglass.engine;

import android.view.View;

final /* synthetic */ class SettingsActivity$$Lambda$11 implements View.OnClickListener {
    private final SettingsActivity arg$1;
    private final int arg$2;

    private SettingsActivity$$Lambda$11(SettingsActivity settingsActivity, int i) {
        this.arg$1 = settingsActivity;
        this.arg$2 = i;
    }

    public static View.OnClickListener lambdaFactory$(SettingsActivity settingsActivity, int i) {
        return new SettingsActivity$$Lambda$11(settingsActivity, i);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.arg$1.pickTint(this.arg$2);
    }
}
