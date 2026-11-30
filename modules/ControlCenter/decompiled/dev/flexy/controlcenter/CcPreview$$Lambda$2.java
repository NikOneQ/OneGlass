package dev.flexy.controlcenter;

import android.content.Context;

/* loaded from: classes.dex */
final /* synthetic */ class CcPreview$$Lambda$2 implements Runnable {
    private final CcPreview arg$1;
    private final boolean arg$2;
    private final Context arg$3;

    private CcPreview$$Lambda$2(CcPreview ccPreview, boolean z, Context context) {
        this.arg$1 = ccPreview;
        this.arg$2 = z;
        this.arg$3 = context;
    }

    public static Runnable lambdaFactory$(CcPreview ccPreview, boolean z, Context context) {
        return new CcPreview$$Lambda$2(ccPreview, z, context);
    }

    @Override // java.lang.Runnable
    public void run() {
        CcPreview.lambda$load$2(this.arg$1, this.arg$2, this.arg$3);
    }
}
