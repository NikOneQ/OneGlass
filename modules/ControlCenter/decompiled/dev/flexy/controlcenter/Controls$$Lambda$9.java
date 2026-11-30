package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class Controls$$Lambda$9 implements Runnable {
    private final int arg$1;

    private Controls$$Lambda$9(int i) {
        this.arg$1 = i;
    }

    public static Runnable lambdaFactory$(int i) {
        return new Controls$$Lambda$9(i);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.lambda$setRingerMode$10(this.arg$1);
    }
}
