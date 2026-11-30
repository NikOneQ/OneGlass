package dev.flexy.controlcenter;

import android.graphics.Canvas;
import dev.flexy.controlcenter.GlassPaint;

/* loaded from: classes.dex */
final /* synthetic */ class CcPreview$$Lambda$1 implements GlassPaint.Backdrop {
    private final CcPreview arg$1;

    private CcPreview$$Lambda$1(CcPreview ccPreview) {
        this.arg$1 = ccPreview;
    }

    public static GlassPaint.Backdrop lambdaFactory$(CcPreview ccPreview) {
        return new CcPreview$$Lambda$1(ccPreview);
    }

    @Override // dev.flexy.controlcenter.GlassPaint.Backdrop
    public void draw(Canvas canvas) {
        this.arg$1.drawBackdrop(canvas);
    }
}
