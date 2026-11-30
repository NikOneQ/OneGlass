package dev.flexy.uikit;

import dev.flexy.uikit.GlassSlider;
import dev.flexy.uikit.Rows;

final /* synthetic */ class Rows$$Lambda$2 implements GlassSlider.Listener {
    private final Rows.SliderCell arg$1;
    private final Rows.Format arg$2;
    private final GlassSlider.Listener arg$3;

    private Rows$$Lambda$2(Rows.SliderCell sliderCell, Rows.Format format, GlassSlider.Listener listener) {
        this.arg$1 = sliderCell;
        this.arg$2 = format;
        this.arg$3 = listener;
    }

    public static GlassSlider.Listener lambdaFactory$(Rows.SliderCell sliderCell, Rows.Format format, GlassSlider.Listener listener) {
        return new Rows$$Lambda$2(sliderCell, format, listener);
    }

    @Override // dev.flexy.uikit.GlassSlider.Listener
    public void onChanged(int i, boolean z) {
        Rows.lam$sliderCell$1(this.arg$1, this.arg$2, this.arg$3, i, z);
    }
}
