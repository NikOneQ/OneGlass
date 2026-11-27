package com.monotonnoe.oneglass.engine;

import android.app.AlertDialog;
import android.view.View;
import android.widget.AdapterView;
import java.util.List;

final /* synthetic */ class SettingsActivity$$Lambda$45 implements AdapterView.OnItemClickListener {
    private final SettingsActivity arg$1;
    private final String arg$2;
    private final List arg$3;
    private final AlertDialog arg$4;

    private SettingsActivity$$Lambda$45(SettingsActivity settingsActivity, String str, List list, AlertDialog alertDialog) {
        this.arg$1 = settingsActivity;
        this.arg$2 = str;
        this.arg$3 = list;
        this.arg$4 = alertDialog;
    }

    public static AdapterView.OnItemClickListener lambdaFactory$(SettingsActivity settingsActivity, String str, List list, AlertDialog alertDialog) {
        return new SettingsActivity$$Lambda$45(settingsActivity, str, list, alertDialog);
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public void onItemClick(AdapterView adapterView, View view, int i, long j) {
        SettingsActivity.lam$pickPackIcon$48(this.arg$1, this.arg$2, this.arg$3, this.arg$4, adapterView, view, i, j);
    }
}
