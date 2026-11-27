package com.monotonnoe.oneglass.engine;

import android.content.SharedPreferences;

final /* synthetic */ class SettingsActivity$$Lambda$1 implements SharedPreferences.OnSharedPreferenceChangeListener {
    private final SettingsActivity arg$1;

    private SettingsActivity$$Lambda$1(SettingsActivity settingsActivity) {
        this.arg$1 = settingsActivity;
    }

    public static SharedPreferences.OnSharedPreferenceChangeListener lambdaFactory$(SettingsActivity settingsActivity) {
        return new SettingsActivity$$Lambda$1(settingsActivity);
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        SettingsActivity.lam$new$1(this.arg$1, sharedPreferences, str);
    }
}
