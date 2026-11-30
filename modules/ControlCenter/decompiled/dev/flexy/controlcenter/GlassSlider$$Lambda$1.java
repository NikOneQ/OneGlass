package dev.flexy.controlcenter;

import android.graphics.Canvas;
import dev.flexy.controlcenter.GlassPaint;

/* loaded from: classes.dex */
final /* synthetic */ class GlassSlider$$Lambda$1 implements GlassPaint.Backdrop {
    private final GlassSlider arg$1;

    private GlassSlider$$Lambda$1(GlassSlider glassSlider) {
        this.arg$1 = glassSlider;
    }

    public static GlassPaint.Backdrop lambdaFactory$(GlassSlider glassSlider) {
        return new GlassSlider$$Lambda$1(glassSlider);
    }

    @Override // dev.flexy.controlcenter.GlassPaint.Backdrop
    public void draw(Canvas canvas) {
        this.arg$1.drawTrack(canvas, true);
    }
}
