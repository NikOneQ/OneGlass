package dev.flexy.controlcenter;

import dev.flexy.controlcenter.GlassToggle;

/* loaded from: classes.dex */
final /* synthetic */ class SettingsActivity$$Lambda$6 implements GlassToggle.Listener {
    private final SettingsActivity arg$1;

    private SettingsActivity$$Lambda$6(SettingsActivity settingsActivity) {
        this.arg$1 = settingsActivity;
    }

    public static GlassToggle.Listener lambdaFactory$(SettingsActivity settingsActivity) {
        return new SettingsActivity$$Lambda$6(settingsActivity);
    }

    @Override // dev.flexy.controlcenter.GlassToggle.Listener
    public void onChanged(boolean z) {
        this.arg$1.setMotion(z);
    }
}
