package dev.flexy.controlcenter;

import android.graphics.Canvas;
import dev.flexy.controlcenter.GlassPaint;

/* loaded from: classes.dex */
final /* synthetic */ class GlassToggle$$Lambda$1 implements GlassPaint.Backdrop {
    private final GlassToggle arg$1;

    private GlassToggle$$Lambda$1(GlassToggle glassToggle) {
        this.arg$1 = glassToggle;
    }

    public static GlassPaint.Backdrop lambdaFactory$(GlassToggle glassToggle) {
        return new GlassToggle$$Lambda$1(glassToggle);
    }

    @Override // dev.flexy.controlcenter.GlassPaint.Backdrop
    public void draw(Canvas canvas) {
        this.arg$1.drawTrack(canvas);
    }
}
