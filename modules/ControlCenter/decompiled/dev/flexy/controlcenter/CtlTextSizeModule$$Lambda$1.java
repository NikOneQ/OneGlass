package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class CtlTextSizeModule$$Lambda$1 implements Runnable {
    private final String arg$1;

    private CtlTextSizeModule$$Lambda$1(String str) {
        this.arg$1 = str;
    }

    public static Runnable lambdaFactory$(String str) {
        return new CtlTextSizeModule$$Lambda$1(str);
    }

    @Override // java.lang.Runnable
    public void run() {
        CtlTextSizeModule.lambda$write$0(this.arg$1);
    }
}
