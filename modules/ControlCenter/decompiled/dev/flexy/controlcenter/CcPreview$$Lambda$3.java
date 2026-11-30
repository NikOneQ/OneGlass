package dev.flexy.controlcenter;

import android.graphics.Bitmap;
import android.graphics.Typeface;

/* loaded from: classes.dex */
final /* synthetic */ class CcPreview$$Lambda$3 implements Runnable {
    private final CcPreview arg$1;
    private final Bitmap arg$2;
    private final Typeface arg$3;
    private final Typeface arg$4;

    private CcPreview$$Lambda$3(CcPreview ccPreview, Bitmap bitmap, Typeface typeface, Typeface typeface2) {
        this.arg$1 = ccPreview;
        this.arg$2 = bitmap;
        this.arg$3 = typeface;
        this.arg$4 = typeface2;
    }

    public static Runnable lambdaFactory$(CcPreview ccPreview, Bitmap bitmap, Typeface typeface, Typeface typeface2) {
        return new CcPreview$$Lambda$3(ccPreview, bitmap, typeface, typeface2);
    }

    @Override // java.lang.Runnable
    public void run() {
        CcPreview.lambda$load$1(this.arg$1, this.arg$2, this.arg$3, this.arg$4);
    }
}
