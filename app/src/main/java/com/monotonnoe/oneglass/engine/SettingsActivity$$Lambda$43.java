package com.monotonnoe.oneglass.engine;

import android.content.DialogInterface;

final /* synthetic */ class SettingsActivity$$Lambda$43 implements DialogInterface.OnClickListener {
    private final SettingsActivity arg$1;
    private final String arg$2;
    private final String arg$3;
    private final String arg$4;

    private SettingsActivity$$Lambda$43(SettingsActivity settingsActivity, String str, String str2, String str3) {
        this.arg$1 = settingsActivity;
        this.arg$2 = str;
        this.arg$3 = str2;
        this.arg$4 = str3;
    }

    public static DialogInterface.OnClickListener lambdaFactory$(SettingsActivity settingsActivity, String str, String str2, String str3) {
        return new SettingsActivity$$Lambda$43(settingsActivity, str, str2, str3);
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i) {
        SettingsActivity.lam$chooseIconFor$46(this.arg$1, this.arg$2, this.arg$3, this.arg$4, dialogInterface, i);
    }
}
