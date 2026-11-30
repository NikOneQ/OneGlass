package dev.flexy.controlcenter;

import java.util.List;

/* loaded from: classes.dex */
final /* synthetic */ class SettingsActivity$$Lambda$22 implements Runnable {
    private final SettingsActivity arg$1;
    private final List arg$2;

    private SettingsActivity$$Lambda$22(SettingsActivity settingsActivity, List list) {
        this.arg$1 = settingsActivity;
        this.arg$2 = list;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity, List list) {
        return new SettingsActivity$$Lambda$22(settingsActivity, list);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lambda$withApps$21(this.arg$1, this.arg$2);
    }
}
