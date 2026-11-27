package com.monotonnoe.oneglass.engine;

import android.view.View;

final /* synthetic */ class SettingsActivity$$Lambda$29 implements View.OnClickListener {
    private final SettingsActivity arg$1;

    private SettingsActivity$$Lambda$29(SettingsActivity settingsActivity) {
        this.arg$1 = settingsActivity;
    }

    public static View.OnClickListener lambdaFactory$(SettingsActivity settingsActivity) {
        return new SettingsActivity$$Lambda$29(settingsActivity);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.arg$1.confirmReset();
    }
}
