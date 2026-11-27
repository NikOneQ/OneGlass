package com.monotonnoe.oneglass.engine;

import android.widget.BaseAdapter;
import android.widget.EditText;
import java.util.List;

final /* synthetic */ class SettingsActivity$$Lambda$44 implements Runnable {
    private final EditText arg$1;
    private final List arg$2;
    private final List arg$3;
    private final BaseAdapter arg$4;

    private SettingsActivity$$Lambda$44(EditText editText, List list, List list2, BaseAdapter baseAdapter) {
        this.arg$1 = editText;
        this.arg$2 = list;
        this.arg$3 = list2;
        this.arg$4 = baseAdapter;
    }

    public static Runnable lambdaFactory$(EditText editText, List list, List list2, BaseAdapter baseAdapter) {
        return new SettingsActivity$$Lambda$44(editText, list, list2, baseAdapter);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lam$pickPackIcon$47(this.arg$1, this.arg$2, this.arg$3, this.arg$4);
    }
}
