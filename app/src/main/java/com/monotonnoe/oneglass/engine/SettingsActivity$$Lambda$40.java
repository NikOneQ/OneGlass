package com.monotonnoe.oneglass.engine;

import android.content.DialogInterface;
import java.util.List;

final /* synthetic */ class SettingsActivity$$Lambda$40 implements DialogInterface.OnClickListener {
    private final SettingsActivity arg$1;
    private final List arg$2;

    private SettingsActivity$$Lambda$40(SettingsActivity settingsActivity, List list) {
        this.arg$1 = settingsActivity;
        this.arg$2 = list;
    }

    public static DialogInterface.OnClickListener lambdaFactory$(SettingsActivity settingsActivity, List list) {
        return new SettingsActivity$$Lambda$40(settingsActivity, list);
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i) {
        SettingsActivity.lam$pickIconPack$43(this.arg$1, this.arg$2, dialogInterface, i);
    }
}
