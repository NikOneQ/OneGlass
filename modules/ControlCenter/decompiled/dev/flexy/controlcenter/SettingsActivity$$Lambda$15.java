package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class SettingsActivity$$Lambda$15 implements Runnable {
    private final SettingsActivity arg$1;
    private final String arg$2;

    private SettingsActivity$$Lambda$15(SettingsActivity settingsActivity, String str) {
        this.arg$1 = settingsActivity;
        this.arg$2 = str;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity, String str) {
        return new SettingsActivity$$Lambda$15(settingsActivity, str);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lambda$buildApps$14(this.arg$1, this.arg$2);
    }
}
