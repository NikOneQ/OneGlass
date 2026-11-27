package com.monotonnoe.oneglass.engine;

import android.net.Uri;

final /* synthetic */ class SettingsActivity$$Lambda$36 implements Runnable {
    private final SettingsActivity arg$1;
    private final Uri arg$2;
    private final String arg$3;

    private SettingsActivity$$Lambda$36(SettingsActivity settingsActivity, Uri uri, String str) {
        this.arg$1 = settingsActivity;
        this.arg$2 = uri;
        this.arg$3 = str;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity, Uri uri, String str) {
        return new SettingsActivity$$Lambda$36(settingsActivity, uri, str);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lam$onActivityResult$38(this.arg$1, this.arg$2, this.arg$3);
    }
}
