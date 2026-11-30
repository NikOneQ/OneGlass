package dev.flexy.controlcenter;

import android.content.pm.ShortcutInfo;

/* loaded from: classes.dex */
final /* synthetic */ class LaunchActions$$Lambda$4 implements Runnable {
    private final ShortcutInfo arg$1;
    private final Runnable arg$2;

    private LaunchActions$$Lambda$4(ShortcutInfo shortcutInfo, Runnable runnable) {
        this.arg$1 = shortcutInfo;
        this.arg$2 = runnable;
    }

    public static Runnable lambdaFactory$(ShortcutInfo shortcutInfo, Runnable runnable) {
        return new LaunchActions$$Lambda$4(shortcutInfo, runnable);
    }

    @Override // java.lang.Runnable
    public void run() {
        LaunchActions.lambda$startShortcut$3(this.arg$1, this.arg$2);
    }
}
