package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class NowPlayingModule$$Lambda$1 implements Runnable {
    private final NowPlayingModule arg$1;

    private NowPlayingModule$$Lambda$1(NowPlayingModule nowPlayingModule) {
        this.arg$1 = nowPlayingModule;
    }

    public static Runnable lambdaFactory$(NowPlayingModule nowPlayingModule) {
        return new NowPlayingModule$$Lambda$1(nowPlayingModule);
    }

    @Override // java.lang.Runnable
    public void run() {
        NowPlayingModule.lambda$new$0(this.arg$1);
    }
}
