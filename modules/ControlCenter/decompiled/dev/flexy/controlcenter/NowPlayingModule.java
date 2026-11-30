package dev.flexy.controlcenter;

import android.graphics.Bitmap;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import dev.flexy.controlcenter.Module;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
class NowPlayingModule extends Module {
    static final int ARTIST = 1811939327;
    static final int ART_SHADOW = 637534208;
    static final float ART_SHADOW_DY = 4.0f;
    static final float ART_SHADOW_SIGMA = 6.5f;
    static final int BAR = 3;
    static final int LARGE = 2;
    static final String MINUS = "−";
    static final float OUT_D = 41.0f;
    static final int OUT_FILL = 452984831;
    static final float OUT_GLYPH = 18.82f;
    static final float OUT_GLYPH_DY = 0.45f;
    static final float OUT_IN = 34.8f;
    static final float PAUSE_INK_H = 0.8229f;
    static final float PAUSE_INK_W = 0.6443f;
    static final float PLAY_INK_H = 0.8737f;
    static final float PLAY_INK_W = 0.7816f;
    static final float SKIP_INK_H = 0.7979f;
    static final float SKIP_INK_W = 1.4168f;
    static final int SMALL = 0;
    static final float SMALL_ART_R = 14.0f;
    static final float SMALL_IDLE_ALPHA = 0.35f;
    static final float S_ART = 52.0f;
    static final float S_ART_IN = 14.3f;
    static final float S_SIDE = 155.33f;
    private static final float S_TEXT_MIN = 13.3f;
    private static final float S_TEXT_PT = 14.0f;
    static final int WIDE = 1;
    final RectF art;
    float artR;
    private final RectF bar;
    private final RectF capsule;
    private float k;
    float laidH;
    float laidW;
    private float loneBase;
    private final Marquee mqArtist;
    private final Marquee mqTitle;
    private float nx;
    private float playX;
    private long posSec;
    private String posText;
    private float px;
    private long remSec;
    private String remText;
    private float scrubL;
    private float scrubR;
    private float scrubY;
    private final Paint shadow;
    private float shadowFor;
    private float subBase;
    private final Runnable tick;
    private boolean tickPosted;
    private CCView tickView;
    private float titleBase;
    private float titleBase2;
    private float titleMax;
    private float titleX;
    private float transportY;

    static /* synthetic */ void lambda$new$0(NowPlayingModule nowPlayingModule) {
        nowPlayingModule.tickPosted = false;
        CCView cCView = nowPlayingModule.tickView;
        if (cCView != null) {
            cCView.invalidate();
        }
    }

    NowPlayingModule(Modules.Info info) {
        super(info);
        this.mqTitle = new Marquee();
        this.mqArtist = new Marquee();
        this.art = new RectF();
        this.shadow = new Paint(WIDE);
        this.shadowFor = -1.0f;
        this.bar = new RectF();
        this.capsule = new RectF();
        this.k = 1.0f;
        this.tick = NowPlayingModule$$Lambda$1.lambdaFactory$(this);
        this.posSec = -1L;
        this.remSec = -1L;
        this.laidW = -1.0f;
        this.laidH = -1.0f;
    }

    int mode() {
        return (this.h != WIDE || this.w < BAR) ? (this.w > LARGE || this.h > LARGE) ? this.h <= LARGE ? WIDE : LARGE : SMALL : BAR;
    }

    @Override // dev.flexy.controlcenter.Module
    void layout(CCView cCView) {
        if (Math.abs(this.bounds.width() - this.laidW) > 0.5f || Math.abs(this.bounds.height() - this.laidH) > 0.5f) {
            this.parts.clear();
            this.laidW = this.bounds.width();
            this.laidH = this.bounds.height();
        }
        float pt = cCView.pt();
        float f = this.bounds.left;
        float f2 = this.bounds.top;
        switch (mode()) {
            case SMALL /* 0 */:
                this.k = Math.min(this.bounds.width(), this.bounds.height()) / (S_SIDE * pt);
                float f3 = pt * this.k;
                float f4 = S_ART_IN * f3;
                this.art.set(f + f4, f2 + f4, f + f4 + (S_ART * f3), f4 + f2 + (S_ART * f3));
                this.artR = 14.0f * f3;
                circlePart("output", this.bounds.right - (OUT_IN * f3), (OUT_IN * f3) + f2, OUT_D * f3);
                this.titleX = (16.0f * f3) + f;
                this.titleBase2 = (86.33f * f3) + f2;
                this.subBase = (105.63f * f3) + f2;
                this.loneBase = (97.0f * f3) + f2;
                this.titleBase = this.loneBase;
                this.titleMax = (this.bounds.right - (20.0f * f3)) - this.titleX;
                this.transportY = (129.8f * f3) + f2;
                this.playX = this.bounds.centerX();
                this.px = this.playX - (42.2f * f3);
                this.nx = this.playX + (42.2f * f3);
                rectPart("artwork", this.art.left, this.art.top, this.art.right, this.art.bottom);
                rectPart("title", f, this.art.bottom + (3.0f * f3), this.bounds.right, f2 + (107.5f * f3));
                float f5 = ART_SHADOW_SIGMA * f3;
                if (f5 != this.shadowFor) {
                    this.shadowFor = f5;
                    this.shadow.setMaskFilter(new BlurMaskFilter(Math.max(0.1f, (f5 - 0.5f) / 0.57735f), BlurMaskFilter.Blur.NORMAL));
                    break;
                }
                break;
            case WIDE /* 1 */:
                this.k = this.bounds.height() / (151.0f * pt);
                float f6 = pt * this.k;
                this.art.set((13.0f * f6) + f, (13.0f * f6) + f2, (138.0f * f6) + f, (138.0f * f6) + f2);
                this.artR = 10.0f * f6;
                circlePart("output", this.bounds.right - (34.0f * f6), (33.5f * f6) + f2, 40.0f * f6);
                this.titleX = (150.0f * f6) + f;
                this.titleBase = (38.0f * f6) + f2;
                this.subBase = (57.0f * f6) + f2;
                this.titleMax = (this.bounds.right - (58.0f * f6)) - this.titleX;
                this.transportY = (87.0f * f6) + f2;
                float f7 = ((this.titleX + this.bounds.right) - (15.0f * f6)) / 2.0f;
                this.px = f7 - (50.0f * f6);
                this.playX = f7;
                this.nx = f7 + (50.0f * f6);
                this.scrubY = (115.0f * f6) + f2;
                this.scrubL = this.titleX;
                this.scrubR = this.bounds.right - (15.0f * f6);
                rectPart("artwork", this.art.left, this.art.top, this.art.right, this.art.bottom);
                rectPart("title", this.titleX, f2 + (14.0f * f6), this.titleMax + this.titleX, f2 + (64.0f * f6));
                break;
            case LARGE /* 2 */:
            default:
                this.k = Math.min(1.2f, this.bounds.width() / (318.0f * pt));
                float f8 = pt * this.k;
                float f9 = 25.0f * f8;
                if (this.bounds.height() >= 400.0f * f8) {
                    this.capsule.set(f + f9, (this.bounds.bottom - f9) - (44.0f * f8), this.bounds.right - f9, this.bounds.bottom - f9);
                } else {
                    this.capsule.setEmpty();
                }
                this.transportY = this.capsule.isEmpty() ? (this.bounds.bottom - f9) - (28.0f * f8) : this.capsule.top - (40.0f * f8);
                this.scrubY = this.transportY - (S_ART * f8);
                this.subBase = this.scrubY - (26.0f * f8);
                this.titleBase = this.subBase - (23.0f * f8);
                float min = Math.min(this.bounds.width() - (2.0f * f9), (this.titleBase - (36.0f * f8)) - (f2 + f9));
                if (min < 40.0f * f8) {
                    min = 0.0f;
                }
                this.art.set(this.bounds.centerX() - (min / 2.0f), f2 + f9, this.bounds.centerX() + (min / 2.0f), min + f2 + f9);
                this.artR = 12.0f * f8;
                this.titleX = f + f9;
                this.titleMax = this.bounds.width() - (2.0f * f9);
                this.scrubL = f + f9;
                this.scrubR = this.bounds.right - f9;
                this.px = this.bounds.left + (this.bounds.width() * 0.25f);
                this.playX = this.bounds.centerX();
                this.nx = this.bounds.left + (this.bounds.width() * 0.75f);
                if (!this.art.isEmpty()) {
                    rectPart("artwork", this.art.left, this.art.top, this.art.right, this.art.bottom);
                }
                rectPart("title", f, this.titleBase - (24.0f * f8), this.bounds.right, this.subBase + (8.0f * f8));
                if (!this.capsule.isEmpty()) {
                    rectPart("output", this.capsule.left, this.capsule.top, this.capsule.right, this.capsule.bottom);
                    break;
                }
                break;
            case BAR /* 3 */:
                this.k = this.bounds.height() / (67.5f * pt);
                float f10 = this.k * pt;
                this.art.set((12.0f * f10) + f, (12.0f * f10) + f2, (56.0f * f10) + f, (56.0f * f10) + f2);
                this.artR = 10.0f * f10;
                circlePart("output", this.bounds.right - (33.75f * f10), this.bounds.centerY(), 40.0f * f10);
                this.titleX = (66.0f * f10) + f;
                this.titleBase = this.bounds.centerY() - (2.0f * f10);
                this.subBase = this.bounds.centerY() + (15.0f * f10);
                this.playX = this.bounds.right - (120.0f * f10);
                this.nx = this.bounds.right - (80.0f * f10);
                this.px = -1000.0f;
                this.titleMax = (this.playX - (f10 * 24.0f)) - this.titleX;
                this.transportY = this.bounds.centerY();
                rectPart("artwork", this.art.left, this.art.top, this.titleMax + this.titleX, this.art.bottom);
                break;
        }
        if (mode() != 0) {
            this.titleBase2 = this.titleBase;
        }
        float f11 = pt * this.k;
        float f12 = mode() == LARGE ? 56.0f : 44.0f;
        if (this.px > -1000.0f) {
            circlePart("previous", this.px, this.transportY, 40.0f * f11);
        }
        circlePart("playpause", this.playX, this.transportY, f12 * f11);
        circlePart("next", this.nx, this.transportY, f11 * 40.0f);
    }

    @Override // dev.flexy.controlcenter.Module
    void drawContent(Canvas canvas, CCView cCView, float f) {
        int mode = mode();
        if (mode == 0) {
            drawSmall(canvas, cCView, f);
            return;
        }
        float pt = cCView.pt();
        float f2 = pt * this.k;
        int alpha = Style.alpha(-1, f);
        boolean has = Media.has();
        if (!this.art.isEmpty()) {
            cCView.drawArtwork(canvas, has ? Media.art() : null, this.art, this.artR, f);
        }
        Module.Part part = part("output");
        if (part != null && mode != LARGE) {
            cCView.fillCircle(canvas, part.r.centerX(), part.r.centerY(), 20.0f * f2 * part.scale(), Style.alpha(OUT_FILL, f));
            String outputGlyph = outputGlyph();
            Glyphs.drawFit(canvas, outputGlyph, part.r.centerX(), part.r.centerY(), Glyphs.boxPt(outputGlyph, 18.4f) * pt, alpha);
        } else if (part != null) {
            float scale = part.scale();
            this.bar.set(this.capsule);
            this.bar.inset(((-this.capsule.width()) * (scale - 1.0f)) / 2.0f, ((scale - 1.0f) * (-this.capsule.height())) / 2.0f);
            cCView.fillRoundRect(canvas, this.bar, this.bar.height() / 2.0f, Style.alpha(536870911, f), false);
            cCView.glyphFitPt(canvas, outputGlyph(), this.bar.left + (26.0f * f2), this.bar.centerY(), 18.4f, alpha);
            String outputName = outputName();
            if (outputName != null) {
                cCView.drawText(canvas, outputName, this.bar.left + (46.0f * f2), this.bar.centerY() + (5.5f * f2), 15.0f, 500, alpha, this.bar.width() - (60.0f * f2), true);
            }
        }
        String title = Media.title();
        boolean z = mode == LARGE ? WIDE : SMALL;
        float f3 = z ? 17.0f : 15.0f;
        if (!has || title == null) {
            float f4 = f3;
            while (f4 > 13.0f && cCView.text(f4, 600, -1).measureText(Text.NOT_PLAYING) > this.titleMax) {
                f4 -= 0.5f;
            }
            cCView.drawText(canvas, Text.NOT_PLAYING, this.titleX, this.titleBase, f4, 600, Style.alpha(-1711276033, f), this.titleMax, true);
        } else {
            String artist = Media.artist();
            boolean z2 = (artist == null || artist.isEmpty()) ? false : true;
            this.mqTitle.draw(canvas, cCView, title, this.titleX, z2 ? this.titleBase2 : this.titleBase, f3, 600, alpha, this.titleMax);
            if (z2) {
                this.mqArtist.draw(canvas, cCView, artist, this.titleX, this.subBase, f3, 400, Style.alpha(-1711276033, f), this.titleMax);
            }
        }
        if ((mode == WIDE || z) && this.scrubR > this.scrubL) {
            long duration = Media.duration();
            float position = duration > 0 ? Media.position() / duration : SMALL;
            float f5 = ART_SHADOW_DY * f2;
            this.bar.set(this.scrubL, this.scrubY - (f5 / 2.0f), this.scrubR, this.scrubY + (f5 / 2.0f));
            cCView.fillRoundRect(canvas, this.bar, f5 / 2.0f, Style.alpha(1308622847, f), false);
            this.bar.right = this.scrubL + ((this.scrubR - this.scrubL) * Style.clamp01(position));
            if (this.bar.width() > 0.0f) {
                cCView.fillRoundRect(canvas, this.bar, f5 / 2.0f, Style.alpha(-1, f), false);
            }
            if (duration > 0) {
                long position2 = Media.position();
                int alpha2 = Style.alpha(-1711276033, f);
                long j = position2 / 1000;
                if (j != this.posSec || this.posText == null) {
                    this.posSec = j;
                    this.posText = time(position2);
                }
                long max = Math.max(0L, duration - position2) / 1000;
                if (max != this.remSec || this.remText == null) {
                    this.remSec = max;
                    this.remText = MINUS + time(Math.max(0L, duration - position2));
                }
                cCView.drawText(canvas, this.posText, this.scrubL, this.scrubY + (18.0f * f2), 12.0f, 500, alpha2, 0.0f, false);
                cCView.drawText(canvas, this.remText, this.scrubR - cCView.text(12.0f, 500, alpha2).measureText(this.remText), this.scrubY + (18.0f * f2), 12.0f, 500, alpha2, 0.0f, false);
                if (Media.playing() && !this.tickPosted) {
                    this.tickPosted = true;
                    this.tickView = cCView;
                    cCView.postDelayed(this.tick, Math.max(50L, (1000 - (position2 % 1000)) + 10));
                }
            }
        }
        float f6 = has ? 1.0f : 0.45f;
        float f7 = OUT_GLYPH_DY;
        Module.Part part2 = part("previous");
        if (part2 != null) {
            Glyphs.drawFit(canvas, "backward", this.px, this.transportY, part2.scale() * 25.6f * f2 * (z ? 1.3f : 1.0f), Style.alpha(-1, f * (Media.canPrevious() ? 1.0f : 0.45f)));
        }
        Module.Part part3 = part("playpause");
        if (part3 != null) {
            String str = Media.playing() ? "pause" : "play";
            float boxPt = Glyphs.boxPt(str, 40.6f) * f2 * part3.scale() * (z ? 1.35f : 1.0f);
            if (mode == BAR) {
                boxPt *= 0.7f;
            }
            Glyphs.drawFit(canvas, str, this.playX, this.transportY, boxPt, Style.alpha(-1, f));
        }
        Module.Part part4 = part("next");
        if (part4 != null) {
            if (Media.canNext()) {
                f7 = 1.0f;
            }
            float f8 = f * f7;
            if (mode != BAR) {
                f6 = 1.0f;
            }
            Glyphs.drawFit(canvas, "forward", this.nx, this.transportY, 25.6f * f2 * part4.scale() * (z ? 1.3f : 1.0f), Style.alpha(-1, f8 * f6));
        }
    }

    private void drawSmall(Canvas canvas, CCView cCView, float f) {
        float pt = cCView.pt() * this.k;
        int alpha = Style.alpha(-1, f);
        boolean has = Media.has();
        Bitmap art = has ? Media.art() : null;
        if (art != null && !art.isRecycled() && f > 0.001f) {
            this.shadow.setColor(Style.alpha(ART_SHADOW, f));
            float f2 = ART_SHADOW_DY * pt;
            canvas.drawRoundRect(this.art.left, this.art.top + f2, this.art.right, this.art.bottom + f2, this.artR, this.artR, this.shadow);
        }
        cCView.drawArtwork(canvas, art, this.art, this.artR, f);
        Module.Part part = part("output");
        if (part != null) {
            float scale = part.scale();
            float centerX = part.r.centerX();
            float centerY = part.r.centerY();
            cCView.fillCircle(canvas, centerX, centerY, 20.5f * pt * scale, Style.alpha(OUT_FILL, f));
            Glyphs.drawFit(canvas, outputGlyph(), centerX, centerY + (OUT_GLYPH_DY * pt * scale), OUT_GLYPH * pt * scale, alpha);
        }
        String title = has ? Media.title() : null;
        String artist = has ? Media.artist() : null;
        boolean z = (title == null || title.isEmpty()) ? SMALL : WIDE;
        boolean z2 = (artist == null || artist.isEmpty()) ? false : true;
        float f3 = 14.0f * this.k;
        int alpha2 = Style.alpha(ARTIST, f);
        if (z && z2) {
            this.mqTitle.draw(canvas, cCView, title, this.titleX, this.titleBase2, f3, 600, alpha, this.titleMax);
            this.mqArtist.draw(canvas, cCView, artist, this.titleX, this.subBase, f3, 500, alpha2, this.titleMax);
        } else if (z || z2) {
            Marquee marquee = z ? this.mqTitle : this.mqArtist;
            if (z) {
                artist = title;
            }
            float f4 = this.titleX;
            float f5 = this.loneBase;
            int i = z ? 600 : 500;
            if (z) {
                alpha2 = alpha;
            }
            marquee.draw(canvas, cCView, artist, f4, f5, f3, i, alpha2, this.titleMax);
        } else {
            float f6 = S_TEXT_MIN * this.k;
            while (f3 > f6 && cCView.text(f3, 600, -1).measureText(Text.NOT_PLAYING) > this.titleMax) {
                f3 = Math.max(f6, f3 - (0.25f * this.k));
            }
            cCView.drawText(canvas, Text.NOT_PLAYING, this.titleX, this.loneBase, f3, 600, alpha, this.titleMax, true);
        }
        Module.Part part2 = part("previous");
        if (part2 != null) {
            float scale2 = 16.0f * pt * part2.scale();
            Glyphs.drawInkFit(canvas, "backward", this.px, this.transportY, SKIP_INK_W * scale2, scale2 * SKIP_INK_H, Style.alpha(-1, (Media.canPrevious() ? 1.0f : SMALL_IDLE_ALPHA) * f));
        }
        Module.Part part3 = part("playpause");
        if (part3 != null) {
            boolean playing = Media.playing();
            float scale3 = 25.0f * pt * part3.scale();
            Glyphs.drawInkFit(canvas, playing ? "pause" : "play", this.playX, this.transportY, (playing ? PAUSE_INK_W : PLAY_INK_W) * scale3, (playing ? PAUSE_INK_H : PLAY_INK_H) * scale3, alpha);
        }
        Module.Part part4 = part("next");
        if (part4 != null) {
            float scale4 = 16.0f * pt * part4.scale();
            Glyphs.drawInkFit(canvas, "forward", this.nx, this.transportY, SKIP_INK_W * scale4, scale4 * SKIP_INK_H, Style.alpha(-1, (Media.canNext() ? 1.0f : SMALL_IDLE_ALPHA) * f));
        }
    }

    private static String time(long j) {
        long j2 = j / 1000;
        return (j2 / 60) + ":" + (j2 % 60 < 10 ? "0" : "") + (j2 % 60);
    }

    @Override // dev.flexy.controlcenter.Module
    void onTap(CCView cCView, String str) {
        if ("playpause".equals(str)) {
            Media.playPause();
        } else if ("next".equals(str)) {
            Media.next();
        } else if ("previous".equals(str)) {
            Media.previous();
        } else {
            try {
                FeatureMedia.onTap(cCView, this, str);
            } catch (Throwable th) {
                Features.failed("media tap", th);
            }
        }
        cCView.invalidate();
    }

    @Override // dev.flexy.controlcenter.Module
    void onLongPress(CCView cCView, String str) {
        try {
            FeatureMedia.onLongPress(cCView, this, str);
        } catch (Throwable th) {
            Features.failed("media hold", th);
        }
    }

    static String outputGlyph() {
        try {
            String outputGlyph = FeatureMedia.outputGlyph();
            if (outputGlyph != null) {
                return buttonGlyph(outputGlyph);
            }
        } catch (Throwable th) {
            Features.failed("media outputGlyph", th);
        }
        return "airplay.audio";
    }

    static String buttonGlyph(String str) {
        if (str == null) {
            return "airplay.audio";
        }
        switch (str) {
            case "headphones":
                return "route.headphones";
            case "speaker.device":
                return "route.speaker";
            case "car":
                return "route.car";
            case "tv":
                return "route.tv";
            default:
                return str;
        }
    }

    static String outputName() {
        try {
            return FeatureMedia.outputName();
        } catch (Throwable th) {
            Features.failed("media outputName", th);
            return null;
        }
    }
}
