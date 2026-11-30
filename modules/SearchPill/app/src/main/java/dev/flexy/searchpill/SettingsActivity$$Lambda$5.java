package dev.flexy.searchpill;

import dev.flexy.uikit.Rows;

final /* synthetic */ class SettingsActivity$$Lambda$5 implements Rows.Format {
    private final SettingsActivity arg$1;
    private final int arg$2;

    private SettingsActivity$$Lambda$5(SettingsActivity settingsActivity, int i) {
        this.arg$1 = settingsActivity;
        this.arg$2 = i;
    }

    public static Rows.Format lambdaFactory$(SettingsActivity settingsActivity, int i) {
        return new SettingsActivity$$Lambda$5(settingsActivity, i);
    }

    @Override // dev.flexy.uikit.Rows.Format
    public String of(int i) {
        return SettingsActivity.lam$slider$2(this.arg$1, this.arg$2, i);
    }
}
