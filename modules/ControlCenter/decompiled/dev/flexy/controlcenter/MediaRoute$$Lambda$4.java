package dev.flexy.controlcenter;

import dev.flexy.controlcenter.MediaRoute;

/* loaded from: classes.dex */
final /* synthetic */ class MediaRoute$$Lambda$4 implements Runnable {
    private final MediaRoute.Result arg$1;

    private MediaRoute$$Lambda$4(MediaRoute.Result result) {
        this.arg$1 = result;
    }

    public static Runnable lambdaFactory$(MediaRoute.Result result) {
        return new MediaRoute$$Lambda$4(result);
    }

    @Override // java.lang.Runnable
    public void run() {
        MediaRoute.apply(this.arg$1);
    }
}
