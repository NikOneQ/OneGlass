package dev.flexy.searchpill;

final /* synthetic */ class SettingsActivity$$Lambda$4 implements Runnable {
    private final SettingsActivity arg$1;

    private SettingsActivity$$Lambda$4(SettingsActivity settingsActivity) {
        this.arg$1 = settingsActivity;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity) {
        return new SettingsActivity$$Lambda$4(settingsActivity);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lam$build$1(this.arg$1);
    }
}
