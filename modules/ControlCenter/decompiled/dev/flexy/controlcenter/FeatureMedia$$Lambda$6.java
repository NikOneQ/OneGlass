package dev.flexy.controlcenter;

import android.content.Intent;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureMedia$$Lambda$6 implements Runnable {
    private final Intent arg$1;
    private final String arg$2;

    private FeatureMedia$$Lambda$6(Intent intent, String str) {
        this.arg$1 = intent;
        this.arg$2 = str;
    }

    public static Runnable lambdaFactory$(Intent intent, String str) {
        return new FeatureMedia$$Lambda$6(intent, str);
    }

    @Override // java.lang.Runnable
    public void run() {
        FeatureMedia.lambda$openOutput$5(this.arg$1, this.arg$2);
    }
}
