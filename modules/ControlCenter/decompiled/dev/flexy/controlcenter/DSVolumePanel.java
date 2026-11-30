package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.RectF;
import dev.flexy.controlcenter.DSSliderPanel;
import dev.flexy.controlcenter.FeatureDisplaySound;
import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final class DSVolumePanel extends DSSliderPanel {
    private static final Fn.Str OUTPUT_GLYPH;
    private static final Fn.Str OUTPUT_NAME;

    static {
        Fn.Str str;
        Fn.Str str2;
        str = DSVolumePanel$$Lambda$8.instance;
        OUTPUT_GLYPH = str;
        str2 = DSVolumePanel$$Lambda$9.instance;
        OUTPUT_NAME = str2;
    }

    DSVolumePanel() {
        Fn.Str str;
        DSSliderPanel.Action action;
        Fn.Str str2;
        Fn.Str str3;
        Fn.Bool bool;
        DSSliderPanel.Action action2;
        String str4 = FeatureDisplaySound.T.OUTPUT;
        Fn.Str str5 = DSVolumePanel$$Lambda$1.instance;
        str = DSVolumePanel$$Lambda$2.instance;
        action = DSVolumePanel$$Lambda$3.instance;
        button(str4, str5, str, null, 0, -16742145, action, false);
        String str6 = FeatureDisplaySound.T.SOUND_MODE;
        str2 = DSVolumePanel$$Lambda$4.instance;
        str3 = DSVolumePanel$$Lambda$5.instance;
        bool = DSVolumePanel$$Lambda$6.instance;
        action2 = DSVolumePanel$$Lambda$7.instance;
        button(str6, str2, str3, bool, 0, -51140, action2, false);
    }

    static /* synthetic */ void lambda$new$4(CCView cCView, DSSliderPanel.Button button) {
        Launch.mediaOutput(Media.packageName());
    }

    static /* synthetic */ boolean lambda$new$7() {
        return Controls.now.ringer != 2;
    }

    static /* synthetic */ void lambda$new$8(CCView cCView, DSSliderPanel.Button button) {
        FeatureDisplaySound.soundModeMenu(new Menu().from(button.circle, button.circle.width() / 2.0f)).show(cCView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String outputGlyph() {
        return str(OUTPUT_GLYPH, "airplay.audio");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String outputName() {
        String str = str(OUTPUT_NAME, null);
        return (str == null || str.length() <= 0) ? FeatureDisplaySound.T.PHONE : str;
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel
    float value() {
        return Controls.now.volume;
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel
    void onValue(CCView cCView, float f, boolean z) {
        Controls.setVolume(f);
        if (z) {
            Controls.changed();
        }
    }

    static String speaker(float f) {
        return f <= 0.001f ? "speaker.slash" : f < 0.33333334f ? "speaker.wave.1" : f < 0.6666667f ? "speaker.wave.2" : "speaker.wave.3";
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel
    void drawTrack(Canvas canvas, CCView cCView, RectF rectF, float f, float f2) {
        float shown = shown();
        cCView.sliderFill(canvas, rectF, shown, f, false, Style.alpha(-395272, f2));
        float height = rectF.bottom - (rectF.height() * shown);
        String routeGlyph = SliderModule.routeGlyph();
        if (routeGlyph != null) {
            drawSliderControlGlyph(canvas, rectF, routeGlyph, -16727833, -1, height, f2, rectF.width() / 2.0f);
        } else {
            String speaker = speaker(shown);
            drawSliderGlyph(canvas, cCView, rectF, speaker, Glyphs.boxPt(speaker, 35.5f), -16727833, -1, height, f2, rectF.width() / 2.0f);
        }
    }
}
