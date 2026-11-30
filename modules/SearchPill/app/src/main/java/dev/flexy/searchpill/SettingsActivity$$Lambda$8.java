package dev.flexy.searchpill;

final /* synthetic */ class SettingsActivity$$Lambda$8 implements Runnable {
    private final SettingsActivity arg$1;
    private final String arg$2;

    private SettingsActivity$$Lambda$8(SettingsActivity settingsActivity, String str) {
        this.arg$1 = settingsActivity;
        this.arg$2 = str;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity, String str) {
        return new SettingsActivity$$Lambda$8(settingsActivity, str);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.arg$1.choose(this.arg$2);
    }
}
