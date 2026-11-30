package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.RectF;
import dev.flexy.controlcenter.DSSliderPanel;
import dev.flexy.controlcenter.FeatureDisplaySound;
import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final class DSBrightnessPanel extends DSSliderPanel {
    DSBrightnessPanel() {
        Fn.Bool bool;
        DSSliderPanel.Action action;
        Fn.Str str;
        Fn.Bool bool2;
        DSSliderPanel.Action action2;
        Fn.Str str2;
        Fn.Bool bool3;
        DSSliderPanel.Action action3;
        String str3 = FeatureDisplaySound.T.DARK_MODE;
        Fn.Str str4 = DSBrightnessPanel$$Lambda$1.instance;
        bool = DSBrightnessPanel$$Lambda$2.instance;
        action = DSBrightnessPanel$$Lambda$3.instance;
        button(str3, str4, null, bool, 0, -16777216, action, true);
        String str5 = FeatureDisplaySound.T.EYE_COMFORT;
        str = DSBrightnessPanel$$Lambda$4.instance;
        bool2 = DSBrightnessPanel$$Lambda$5.instance;
        action2 = DSBrightnessPanel$$Lambda$6.instance;
        button(str5, str, null, bool2, 1, -24822, action2, true);
        String str6 = FeatureDisplaySound.T.ADAPTIVE;
        str2 = DSBrightnessPanel$$Lambda$7.instance;
        bool3 = DSBrightnessPanel$$Lambda$8.instance;
        action3 = DSBrightnessPanel$$Lambda$9.instance;
        button(str6, str2, null, bool3, 0, -16777216, action3, true);
        DSState.refresh();
    }

    static /* synthetic */ String lambda$new$0() {
        return DSState.dark() ? "darkmode.on" : "darkmode";
    }

    static /* synthetic */ String lambda$new$3() {
        return "nightshift";
    }

    static /* synthetic */ String lambda$new$6() {
        return "brightness.auto";
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel
    float value() {
        return Controls.now.brightness;
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel
    void onValue(CCView cCView, float f, boolean z) {
        Controls.setBrightness(f, z);
        if (z) {
            Controls.changed();
        }
    }

    static String sun(float f) {
        return f < 0.34f ? "sun.min" : f < 0.67f ? "sun.mid" : "sun.max";
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel
    void drawTrack(Canvas canvas, CCView cCView, RectF rectF, float f, float f2) {
        float shown = shown();
        cCView.sliderFill(canvas, rectF, shown, f, false, Style.alpha(-395272, f2));
        float height = rectF.bottom - (rectF.height() * shown);
        String sun = sun(shown);
        drawSliderGlyph(canvas, cCView, rectF, sun, Glyphs.boxPt(sun, 28.2f), -13312, -1, height, f2, rectF.width() / 2.0f);
    }
}
