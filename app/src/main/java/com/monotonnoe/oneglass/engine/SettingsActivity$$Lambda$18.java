package com.monotonnoe.oneglass.engine;

import android.content.DialogInterface;
import android.widget.EditText;

final /* synthetic */ class SettingsActivity$$Lambda$18 implements DialogInterface.OnClickListener {
    private final SettingsActivity arg$1;
    private final EditText arg$2;

    private SettingsActivity$$Lambda$18(SettingsActivity settingsActivity, EditText editText) {
        this.arg$1 = settingsActivity;
        this.arg$2 = editText;
    }

    public static DialogInterface.OnClickListener lambdaFactory$(SettingsActivity settingsActivity, EditText editText) {
        return new SettingsActivity$$Lambda$18(settingsActivity, editText);
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i) {
        SettingsActivity.lam$customTint$18(this.arg$1, this.arg$2, dialogInterface, i);
    }
}
