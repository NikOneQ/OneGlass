package com.monotonnoe.oneglass.engine;

import android.content.DialogInterface;
import com.monotonnoe.oneglass.engine.Rows;

final /* synthetic */ class SettingsActivity$$Lambda$48 implements DialogInterface.OnClickListener {
    private final SettingsActivity arg$1;
    private final int arg$2;
    private final Rows.Row arg$3;

    private SettingsActivity$$Lambda$48(SettingsActivity settingsActivity, int i, Rows.Row row) {
        this.arg$1 = settingsActivity;
        this.arg$2 = i;
        this.arg$3 = row;
    }

    public static DialogInterface.OnClickListener lambdaFactory$(SettingsActivity settingsActivity, int i, Rows.Row row) {
        return new SettingsActivity$$Lambda$48(settingsActivity, i, row);
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i) {
        SettingsActivity.lam$colorRow$30(this.arg$1, this.arg$2, this.arg$3, dialogInterface, i);
    }
}
