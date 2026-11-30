package dev.flexy.controlcenter;

import android.content.pm.PackageManager;

/* loaded from: classes.dex */
final /* synthetic */ class SettingsActivity$$Lambda$20 implements Runnable {
    private final SettingsActivity arg$1;
    private final PackageManager arg$2;
    private final String arg$3;

    private SettingsActivity$$Lambda$20(SettingsActivity settingsActivity, PackageManager packageManager, String str) {
        this.arg$1 = settingsActivity;
        this.arg$2 = packageManager;
        this.arg$3 = str;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity, PackageManager packageManager, String str) {
        return new SettingsActivity$$Lambda$20(settingsActivity, packageManager, str);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lambda$withApps$22(this.arg$1, this.arg$2, this.arg$3);
    }
}
