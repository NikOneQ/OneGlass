package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class SettingsActivity$$Lambda$19 implements Runnable {
    private final SettingsActivity arg$1;

    private SettingsActivity$$Lambda$19(SettingsActivity settingsActivity) {
        this.arg$1 = settingsActivity;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity) {
        return new SettingsActivity$$Lambda$19(settingsActivity);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lambda$choose$19(this.arg$1);
    }
}
