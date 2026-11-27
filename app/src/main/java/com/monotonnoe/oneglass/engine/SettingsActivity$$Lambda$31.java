package com.monotonnoe.oneglass.engine;

import android.content.DialogInterface;

final /* synthetic */ class SettingsActivity$$Lambda$31 implements DialogInterface.OnClickListener {
    private final SettingsActivity arg$1;

    private SettingsActivity$$Lambda$31(SettingsActivity settingsActivity) {
        this.arg$1 = settingsActivity;
    }

    public static DialogInterface.OnClickListener lambdaFactory$(SettingsActivity settingsActivity) {
        return new SettingsActivity$$Lambda$31(settingsActivity);
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i) {
        this.arg$1.resetGlass();
    }
}
