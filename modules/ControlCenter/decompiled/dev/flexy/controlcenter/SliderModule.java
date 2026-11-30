package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.RectF;
import android.graphics.Typeface;
import dev.flexy.controlcenter.Glass;
import dev.flexy.controlcenter.Modules;
import java.util.ArrayList;

/* loaded from: classes.dex */
class SliderModule extends Module {
    private static final RectF BOUNDS;
    private static final Paint BUILD;
    private static final Layers[] LAYERS;
    private static final int ONE = 0;
    private static final float REF = 100.0f;
    private static final float SECONDARY = 0.5f;
    private static final float SPEAKER_TEXT = 0.7070423f;
    private static final float SUN_UNIT = 0.03466709f;
    static final float SYMBOL_PT = 25.1f;
    private static final int TIPS = 2;
    private static boolean routeFailed;
    private final Glass.Spring band;
    final boolean brightness;
    float drag;
    private int end;
    private boolean pastTop;
    private float start;
    private static final int WAVES = 1;
    private static final Paint GLYPH = new Paint(WAVES);

    SliderModule(Modules.Info info, boolean z) {
        super(info);
        this.drag = -1.0f;
        this.end = -1;
        this.band = new Glass.Spring(0.65f, Style.stiffness(0.3f), 5.0E-4f);
        this.pastTop = true;
        this.brightness = z;
    }

    float value() {
        return this.drag >= 0.0f ? this.drag : this.brightness ? Controls.now.brightness : Controls.now.volume;
    }

    @Override // dev.flexy.controlcenter.Module
    boolean draggable() {
        return true;
    }

    String glyph(float f) {
        return this.brightness ? f < 0.34f ? "sun.min" : f < 0.67f ? "sun.mid" : "sun.max" : f <= 0.001f ? "speaker.slash" : f < 0.33333334f ? "speaker.wave.1" : f < 0.6666667f ? "speaker.wave.2" : "speaker.wave.3";
    }

    @Override // dev.flexy.controlcenter.Module
    void drawContent(Canvas canvas, CCView cCView, float f) {
        float pt = cCView.pt();
        float clamp01 = Style.clamp01(value());
        cCView.sliderFill(canvas, this.bounds, clamp01, radius(cCView, this.bounds), continuous(), Style.alpha(-395272, f));
        float min = Math.min(this.bounds.width(), this.bounds.height());
        float centerX = this.bounds.centerX();
        float f2 = this.bounds.bottom - (min / 2.0f);
        if (this.w >= TIPS && this.h >= TIPS) {
            float u = cCView.u() / 2.0f;
            centerX = this.bounds.left + u;
            f2 = this.bounds.bottom - u;
        }
        float height = this.bounds.bottom - (this.bounds.height() * clamp01);
        int alpha = Style.alpha(-1, f);
        String routeGlyph = this.brightness ? null : routeGlyph();
        if (routeGlyph != null) {
            drawDevice(canvas, routeGlyph, centerX, f2, pt, Style.alpha(-16727833, f), alpha, height);
        } else {
            String glyph = glyph(clamp01);
            drawGlyph(canvas, glyph, centerX, f2, Glyphs.boxPt(glyph, this.brightness ? 28.2f : 35.5f) * pt, clamp01, Style.alpha(this.brightness ? -13312 : -16727833, f), alpha, height);
        }
    }

    static String routeGlyph() {
        if (routeFailed) {
            return null;
        }
        try {
            return MediaRoute.sliderGlyph();
        } catch (Throwable th) {
            routeFailed = true;
            XLog.e("volume: route glyph", th);
            return null;
        }
    }

    static {
        GLYPH.setStyle(Paint.Style.FILL);
        LAYERS = new Layers[]{new Layers("speaker.slash", "speaker.wave.2", "speaker.slash.fill", 1049251, ONE), new Layers("speaker.wave.1", "speaker.wave.2", "speaker.wave.1.fill", 1049253, WAVES), new Layers("speaker.wave.2", "speaker.wave.2", "speaker.wave.2.fill", 1049255, WAVES), new Layers("speaker", "speaker.wave.2", "speaker.wave.2.fill", 1049255, WAVES), new Layers("speaker.wave.3", "speaker.wave.2", "speaker.wave.3.fill", 1049257, WAVES), new Layers("media.airpodspro", "media.airpodspro", "airpodspro", ONE, TIPS)};
        BUILD = new Paint(WAVES);
        BOUNDS = new RectF();
    }

    static void drawGlyph(Canvas canvas, String str, float f, float f2, float f3, float f4, int i, int i2, float f5) {
        if (str != null && f3 > 0.0f) {
            if (str.startsWith("sun")) {
                drawSun(canvas, f, f2, f3, Style.clamp01(f4), i, i2, f5);
                return;
            }
            Layers layers = layers(str);
            if (layers != null) {
                drawLayers(canvas, layers, f, f2, f3 * SPEAKER_TEXT, i, i2, f5);
            } else {
                Glyphs.drawSplit(canvas, str, f, f2, f3, i, i2, f5);
            }
        }
    }

    static void drawDevice(Canvas canvas, String str, float f, float f2, float f3, int i, int i2, float f4) {
        if (str != null && f3 > 0.0f) {
            Layers layers = layers(str);
            if (layers != null) {
                drawLayers(canvas, layers, f, f2, f3 * SYMBOL_PT, i, i2, f4);
            } else {
                Glyphs.drawSplitControl(canvas, str, f, f2, f3, i, i2, f4);
            }
        }
    }

    private static void drawSun(Canvas canvas, float f, float f2, float f3, float f4, int i, int i2, float f5) {
        float f6 = SUN_UNIT * f3;
        float f7 = (6.35f + (0.52f * f4)) * f6;
        float f8 = 3.0f * f6;
        float f9 = (9.4f - (0.3f * f4)) * f6;
        float max = Math.max(f9 + f8, f6 * (10.75f + (4.7f * f4)));
        float f10 = max + 2.0f;
        if (f5 >= f2 + f10) {
            sun(canvas, f, f2, f7, f8, f9, max, i2);
            return;
        }
        if (f5 <= f2 - f10) {
            sun(canvas, f, f2, f7, f8, f9, max, i);
            return;
        }
        int save = canvas.save();
        canvas.clipRect(f - f10, f5, f + f10, f2 + f10);
        sun(canvas, f, f2, f7, f8, f9, max, i);
        canvas.restoreToCount(save);
        int save2 = canvas.save();
        canvas.clipRect(f - f10, f2 - f10, f + f10, f5);
        sun(canvas, f, f2, f7, f8, f9, max, i2);
        canvas.restoreToCount(save2);
    }

    private static void sun(Canvas canvas, float f, float f2, float f3, float f4, float f5, float f6, int i) {
        float f7 = f4 / 2.0f;
        GLYPH.setColor(Style.alpha(i, SECONDARY));
        int i2 = ONE;
        while (true) {
            int i3 = i2;
            if (i3 < 8) {
                int save = canvas.save();
                canvas.rotate(45.0f * i3, f, f2);
                canvas.drawRoundRect(f - f7, f2 - f6, f + f7, f2 - f5, f7, f7, GLYPH);
                canvas.restoreToCount(save);
                i2 = i3 + WAVES;
            } else {
                GLYPH.setColor(i);
                canvas.drawCircle(f, f2, f3, GLYPH);
                return;
            }
        }
    }

    private static final class Layers {
        float advance;
        final int code;
        boolean failed;
        Typeface font;
        float inkMid;
        final String name;
        final String probe;
        final int rule;
        final String sf;
        final Path primary = new Path();
        final Path secondary = new Path();

        Layers(String str, String str2, String str3, int i, int i2) {
            this.name = str;
            this.probe = str2;
            this.sf = str3;
            this.code = i;
            this.rule = i2;
        }
    }

    private static Layers layers(String str) {
        Layers layers;
        Typeface text;
        int i = ONE;
        while (true) {
            if (i >= LAYERS.length) {
                layers = null;
                break;
            }
            if (!LAYERS[i].name.equals(str)) {
                i += WAVES;
            } else {
                layers = LAYERS[i];
                break;
            }
        }
        if (layers == null || !Symbols.has(layers.probe) || (text = Symbols.text()) == null) {
            return null;
        }
        if (layers.font != text) {
            layers.font = text;
            try {
                layers.failed = build(layers, text) ? false : WAVES;
            } catch (Throwable th) {
                layers.failed = true;
                XLog.e("slider glyph " + layers.name, th);
            }
        }
        if (layers.failed) {
            layers = null;
        }
        return layers;
    }

    private static boolean build(Layers layers, Typeface typeface) {
        float f;
        boolean z;
        float f2 = Float.MAX_VALUE;
        layers.primary.rewind();
        layers.secondary.rewind();
        int code = layers.code != 0 ? layers.code : Symbols.code(layers.sf);
        if (code == 0) {
            return false;
        }
        String str = new String(Character.toChars(code));
        BUILD.setTypeface(typeface);
        BUILD.setTextSize(REF);
        if (!BUILD.hasGlyph(str)) {
            return false;
        }
        Path path = new Path();
        BUILD.getTextPath(str, ONE, str.length(), 0.0f, 0.0f, path);
        path.computeBounds(BOUNDS, true);
        if (BOUNDS.width() < 1.0f || BOUNDS.height() < 1.0f) {
            return false;
        }
        float centerX = BOUNDS.centerX();
        float width = BOUNDS.width();
        layers.inkMid = BOUNDS.centerY();
        layers.advance = BUILD.measureText(str);
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        PathMeasure pathMeasure = new PathMeasure(path, false);
        do {
            float length = pathMeasure.getLength();
            if (length > 0.0f) {
                Path path2 = new Path();
                if (pathMeasure.getSegment(0.0f, length, path2, true)) {
                    path2.close();
                    RectF rectF = new RectF();
                    path2.computeBounds(rectF, true);
                    arrayList.add(path2);
                    arrayList2.add(rectF);
                }
            }
        } while (pathMeasure.nextContour());
        if (arrayList.isEmpty()) {
            return false;
        }
        int i = ONE;
        float f3 = Float.MAX_VALUE;
        while (true) {
            f = f2;
            if (i >= arrayList2.size()) {
                break;
            }
            if (((RectF) arrayList2.get(i)).left < f3) {
                f3 = ((RectF) arrayList2.get(i)).left;
                f2 = ((RectF) arrayList2.get(i)).right;
            } else {
                f2 = f;
            }
            i += WAVES;
        }
        for (int i2 = ONE; i2 < arrayList.size(); i2 += WAVES) {
            RectF rectF2 = (RectF) arrayList2.get(i2);
            switch (layers.rule) {
                case WAVES /* 1 */:
                    if (rectF2.left >= f - (0.02f * width)) {
                        z = WAVES;
                        break;
                    } else {
                        z = ONE;
                        break;
                    }
                case TIPS /* 2 */:
                    if (Math.abs(rectF2.centerX() - centerX) > 0.3f * width) {
                        z = WAVES;
                        break;
                    } else {
                        z = ONE;
                        break;
                    }
                default:
                    z = ONE;
                    break;
            }
            (z ? layers.secondary : layers.primary).addPath((Path) arrayList.get(i2));
        }
        if (layers.primary.isEmpty()) {
            layers.primary.addPath(layers.secondary);
            layers.secondary.rewind();
        }
        layers.primary.setFillType(path.getFillType());
        layers.secondary.setFillType(path.getFillType());
        return true;
    }

    private static void drawLayers(Canvas canvas, Layers layers, float f, float f2, float f3, int i, int i2, float f4) {
        float f5 = 1.2f * f3;
        if (f4 >= f2 + f5) {
            layer(canvas, layers, f, f2, f3, i2);
            return;
        }
        if (f4 <= f2 - f5) {
            layer(canvas, layers, f, f2, f3, i);
            return;
        }
        int save = canvas.save();
        canvas.clipRect(f - (2.0f * f5), f4, (2.0f * f5) + f, f2 + f5);
        layer(canvas, layers, f, f2, f3, i);
        canvas.restoreToCount(save);
        int save2 = canvas.save();
        canvas.clipRect(f - (2.0f * f5), f2 - f5, (f5 * 2.0f) + f, f4);
        layer(canvas, layers, f, f2, f3, i2);
        canvas.restoreToCount(save2);
    }

    private static void layer(Canvas canvas, Layers layers, float f, float f2, float f3, int i) {
        float f4 = f3 / REF;
        int save = canvas.save();
        canvas.translate(f - ((layers.advance * f4) / 2.0f), f2 - (layers.inkMid * f4));
        canvas.scale(f4, f4);
        if (!layers.secondary.isEmpty()) {
            GLYPH.setColor(Style.alpha(i, SECONDARY));
            canvas.drawPath(layers.secondary, GLYPH);
        }
        GLYPH.setColor(i);
        canvas.drawPath(layers.primary, GLYPH);
        canvas.restoreToCount(save);
    }

    @Override // dev.flexy.controlcenter.Module
    void onDragStart(CCView cCView) {
        this.start = value();
        this.end = this.start <= 0.0f ? ONE : this.start >= 1.0f ? WAVES : -1;
    }

    @Override // dev.flexy.controlcenter.Module
    void onDrag(CCView cCView, float f, float f2) {
        int i = WAVES;
        float max = Math.max(1.0f, this.bounds.height());
        float f3 = this.start - (f2 / max);
        float clamp01 = Style.clamp01(f3);
        if (f3 > 1.0f) {
            f3 -= 1.0f;
        } else if (f3 >= 0.0f) {
            f3 = ONE;
        }
        float f4 = f3 * max;
        if (f4 != 0.0f) {
            this.pastTop = f4 > 0.0f ? WAVES : ONE;
        }
        this.band.snap(Math.abs(Glass.rubberBand(f4, max * SECONDARY)) / (max * SECONDARY));
        this.drag = clamp01;
        if (clamp01 <= 0.0f) {
            i = ONE;
        } else if (clamp01 < 1.0f) {
            i = -1;
        }
        if (i != this.end && i >= 0) {
            cCView.haptic(26);
        }
        this.end = i;
        if (!this.brightness) {
            Controls.setVolume(clamp01);
        } else {
            Controls.setBrightness(clamp01, false);
        }
    }

    @Override // dev.flexy.controlcenter.Module
    boolean step(float f, long j) {
        boolean step = super.step(f, j) | this.band.step(f);
        float f2 = this.band.value;
        this.stretchY = (0.08f * f2) + 1.0f;
        this.stretchX = 1.0f - (f2 * 0.03f);
        this.stretchAnchorBottom = this.pastTop;
        return step;
    }

    @Override // dev.flexy.controlcenter.Module
    void onDragEnd(CCView cCView, boolean z) {
        this.band.animateTo(0.0f, 0.3f, 0.65f);
        if (this.brightness && this.drag >= 0.0f) {
            Controls.setBrightness(this.drag, true);
        }
        this.drag = -1.0f;
        Controls.changed();
    }

    @Override // dev.flexy.controlcenter.Module
    void onLongPress(CCView cCView, String str) {
        try {
            FeatureDisplaySound.onLongPress(cCView, this, str);
        } catch (Throwable th) {
            Features.failed("slider hold", th);
        }
    }
}
