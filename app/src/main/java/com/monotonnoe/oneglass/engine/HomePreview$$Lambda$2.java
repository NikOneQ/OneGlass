package com.monotonnoe.oneglass.engine;

import android.graphics.Canvas;
import com.monotonnoe.oneglass.engine.GlassPaint;

final /* synthetic */ class HomePreview$$Lambda$2 implements GlassPaint.Backdrop {
    private final HomePreview arg$1;

    private HomePreview$$Lambda$2(HomePreview homePreview) {
        this.arg$1 = homePreview;
    }

    public static GlassPaint.Backdrop lambdaFactory$(HomePreview homePreview) {
        return new HomePreview$$Lambda$2(homePreview);
    }

    @Override // com.monotonnoe.oneglass.engine.GlassPaint.Backdrop
    public void draw(Canvas canvas) {
        HomePreview.lam$new$1(this.arg$1, canvas);
    }
}
