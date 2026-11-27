package com.monotonnoe.oneglass.engine;

import android.content.DialogInterface;
import java.util.List;
import java.util.Map;

final /* synthetic */ class SettingsActivity$$Lambda$42 implements DialogInterface.OnClickListener {
    private final SettingsActivity arg$1;
    private final List arg$2;
    private final Map arg$3;

    private SettingsActivity$$Lambda$42(SettingsActivity settingsActivity, List list, Map map) {
        this.arg$1 = settingsActivity;
        this.arg$2 = list;
        this.arg$3 = map;
    }

    public static DialogInterface.OnClickListener lambdaFactory$(SettingsActivity settingsActivity, List list, Map map) {
        return new SettingsActivity$$Lambda$42(settingsActivity, list, map);
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i) {
        SettingsActivity.lam$pickAppForIcon$45(this.arg$1, this.arg$2, this.arg$3, dialogInterface, i);
    }
}
