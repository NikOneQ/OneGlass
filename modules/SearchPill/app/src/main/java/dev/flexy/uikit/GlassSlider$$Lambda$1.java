package dev.flexy.uikit;

import android.graphics.Canvas;
import dev.flexy.uikit.GlassPaint;

final /* synthetic */ class GlassSlider$$Lambda$1 implements GlassPaint.Backdrop {
    private final GlassSlider arg$1;

    private GlassSlider$$Lambda$1(GlassSlider glassSlider) {
        this.arg$1 = glassSlider;
    }

    public static GlassPaint.Backdrop lambdaFactory$(GlassSlider glassSlider) {
        return new GlassSlider$$Lambda$1(glassSlider);
    }

    @Override // dev.flexy.uikit.GlassPaint.Backdrop
    public void draw(Canvas canvas) {
        this.arg$1.drawTrack(canvas, true);
    }
}
