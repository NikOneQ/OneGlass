package dev.flexy.controlcenter;

import android.graphics.Canvas;
import dev.flexy.controlcenter.GlassPaint;

/* loaded from: classes.dex */
final /* synthetic */ class GlassSegmented$$Lambda$1 implements GlassPaint.Backdrop {
    private final GlassSegmented arg$1;

    private GlassSegmented$$Lambda$1(GlassSegmented glassSegmented) {
        this.arg$1 = glassSegmented;
    }

    public static GlassPaint.Backdrop lambdaFactory$(GlassSegmented glassSegmented) {
        return new GlassSegmented$$Lambda$1(glassSegmented);
    }

    @Override // dev.flexy.controlcenter.GlassPaint.Backdrop
    public void draw(Canvas canvas) {
        this.arg$1.drawBase(canvas, true);
    }
}
