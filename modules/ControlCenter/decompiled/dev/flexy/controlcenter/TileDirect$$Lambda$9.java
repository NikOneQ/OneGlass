package dev.flexy.controlcenter;

import dev.flexy.controlcenter.TileDirect;

/* loaded from: classes.dex */
final /* synthetic */ class TileDirect$$Lambda$9 implements Runnable {
    private final TileDirect.Task arg$1;
    private final String arg$2;

    private TileDirect$$Lambda$9(TileDirect.Task task, String str) {
        this.arg$1 = task;
        this.arg$2 = str;
    }

    public static Runnable lambdaFactory$(TileDirect.Task task, String str) {
        return new TileDirect$$Lambda$9(task, str);
    }

    @Override // java.lang.Runnable
    public void run() {
        TileDirect.lambda$background$11(this.arg$1, this.arg$2);
    }
}
