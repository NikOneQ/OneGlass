package com.monotonnoe.oneglass.engine;

import android.net.Uri;

final /* synthetic */ class SettingsActivity$$Lambda$37 implements Runnable {
    private final SettingsActivity arg$1;
    private final Uri arg$2;

    private SettingsActivity$$Lambda$37(SettingsActivity settingsActivity, Uri uri) {
        this.arg$1 = settingsActivity;
        this.arg$2 = uri;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity, Uri uri) {
        return new SettingsActivity$$Lambda$37(settingsActivity, uri);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lam$onActivityResult$40(this.arg$1, this.arg$2);
    }
}
