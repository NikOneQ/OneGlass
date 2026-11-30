package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnExpanded$$Lambda$1 implements Runnable {
    private final ConnExpanded arg$1;

    private ConnExpanded$$Lambda$1(ConnExpanded connExpanded) {
        this.arg$1 = connExpanded;
    }

    public static Runnable lambdaFactory$(ConnExpanded connExpanded) {
        return new ConnExpanded$$Lambda$1(connExpanded);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnExpanded.lambda$new$0(this.arg$1);
    }
}
