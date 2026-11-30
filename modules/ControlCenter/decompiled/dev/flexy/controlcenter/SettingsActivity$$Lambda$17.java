package dev.flexy.controlcenter;

import android.widget.EditText;
import android.widget.TextView;
import dev.flexy.controlcenter.Rows;
import java.util.List;

/* loaded from: classes.dex */
final /* synthetic */ class SettingsActivity$$Lambda$17 implements Runnable {
    private final SettingsActivity arg$1;
    private final EditText arg$2;
    private final Rows.Section arg$3;
    private final List arg$4;
    private final Rows.Section arg$5;
    private final TextView arg$6;

    private SettingsActivity$$Lambda$17(SettingsActivity settingsActivity, EditText editText, Rows.Section section, List list, Rows.Section section2, TextView textView) {
        this.arg$1 = settingsActivity;
        this.arg$2 = editText;
        this.arg$3 = section;
        this.arg$4 = list;
        this.arg$5 = section2;
        this.arg$6 = textView;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity, EditText editText, Rows.Section section, List list, Rows.Section section2, TextView textView) {
        return new SettingsActivity$$Lambda$17(settingsActivity, editText, section, list, section2, textView);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lambda$buildPicker$16(this.arg$1, this.arg$2, this.arg$3, this.arg$4, this.arg$5, this.arg$6);
    }
}
