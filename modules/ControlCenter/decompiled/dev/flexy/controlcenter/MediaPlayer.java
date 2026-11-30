package dev.flexy.controlcenter;

import android.graphics.Bitmap;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.media.session.PlaybackState;
import android.os.SystemClock;
import android.view.ViewConfiguration;
import dev.flexy.controlcenter.FeatureMedia;
import dev.flexy.controlcenter.Glass;

/* loaded from: classes.dex */
final class MediaPlayer {
    static final int ART = 0;
    static final int BAR = 2;
    static final int COUNT = 8;
    private static final int DOTS = 1946157055;
    private static final String IDLE_ELAPSED = "–:––";
    private static final String IDLE_REMAINING = "––:––";
    static final int LAND = 3;
    private static final float LAND_IDLE_ALPHA = 0.3f;
    private static final int LAND_OUT_FILL = 452984831;
    private static final int LAND_SPEAKERS = -1929379841;
    private static final int LAND_TRACK = 2030043135;
    private static final int LAND_TRACK_HELD = -2046820353;
    static final int LARGE = 0;
    static final int MORE = 2;
    static final int NONE = 0;
    static final int OUTPUT = 6;
    private static final int PLACEHOLDER_GLYPH = 1509949439;
    private static final int PRESSED = 872415231;
    static final int PREV = 3;
    private static final float REG_PAUSE_H = 0.7954f;
    private static final float REG_PAUSE_W = 0.5957f;
    private static final float REG_PLAY_H = 0.8267f;
    private static final float REG_PLAY_W = 0.7383f;
    private static final float REG_SKIP_H = 0.7671f;
    private static final float REG_SKIP_W = 1.3447f;
    private static final int R_BACK = 2;
    private static final int R_FWD = 3;
    private static final int R_PAUSE = 1;
    private static final int R_PLAY = 0;
    static final int SCRUB = 1;
    private static final int TIMES = 2063597567;
    static final int TITLE = 1;
    private static final int TRACK = 1728053247;
    private static final int TRACK_HELD = 1946157055;
    static final int VOLUME = 2;
    private static final float WAVE_D = 2.3f;
    private static final float WAVE_MAX = 12.0f;
    private static final float WAVE_MIN = 3.0f;
    private static final int WAVE_N = 6;
    private static final float WAVE_PITCH = 3.65f;
    private static final float WAVE_W = 20.55f;
    static final int WIDE = 1;
    private static final float W_ARTIST = 52.4f;
    private static final float W_ART_R = 13.4f;
    private static final float W_COL = 153.0f;
    private static final float W_H = 155.33f;
    private static final float W_IN = 14.3f;
    private static final float W_LONE = 46.2f;
    private static final float W_PLAY_EM = 29.55f;
    private static final float W_SCRUB_Y = 117.8f;
    private static final float W_SKIP_DX = 50.25f;
    private static final float W_SKIP_EM = 17.18f;
    private static final float W_TEXT_PT = 14.0f;
    private static final float W_TIMES_BASE = 136.0f;
    private static final float W_TIMES_PT = 11.35f;
    private static final float W_TIMES_R = 15.0f;
    private static final float W_TITLE = 33.4f;
    private static final float W_TRANS_Y = 86.4f;
    private static long seekAt;
    private static PlaybackState seekFrom;
    private static long seekTarget;
    float artRadius;
    private boolean dragMoved;
    private float dragStart;
    float dragValue;
    private boolean hasScrub;
    private boolean hasVolume;
    Runnable hostMoved;
    private float loneBase;
    private float moreX;
    private float moreY;
    private float nextX;
    private float outCY;
    private boolean outCircle;
    private boolean outMeasured;
    private String outName;
    private float pauseBox;
    private float pauseInkH;
    private float pauseInkW;
    private float playBox;
    private float playInkH;
    private float playInkW;
    private float playX;
    private String posText;
    private float prevBox;
    private float prevX;
    float q;
    private Typeface regFace;
    private String remText;
    private float scrubL;
    private float scrubR;
    private float scrubY;
    private float skipInkH;
    private float skipInkW;
    private float slop;
    private float subBase;
    private float subSize;
    private float thick;
    private float thin;
    private boolean tickPosted;
    private CCView tickView;
    private float timesBase;
    private float timesR;
    private float titleBase;
    private float titleMax;
    private float titleSize;
    private float titleX;
    private float transY;
    private float volHighX;
    private float volL;
    private float volLowX;
    private float volR;
    private float volY;
    static final String[] IDS = {"artwork", "title", "more", "previous", "playpause", "next", "output", "other"};
    private static final String[] REG_CHARS = {sfChar("play.fill"), sfChar("pause.fill"), sfChar("backward.fill"), sfChar("forward.fill")};
    private static final long[] WAVE_PERIOD = {780, 860, 720, 900, 810, 750};
    private static final float[] WAVE_PHASE = {0.0f, 0.37f, 0.71f, 0.18f, 0.55f, 0.86f};
    static final int OTHER = 7;
    static final int NEXT = 5;
    static final int PLAY = 4;
    private static final int[] ORDER = {0, 1, OTHER, 6, NEXT, 3, PLAY, 2};
    int kind = 0;
    final RectF plat = new RectF();
    final RectF art = new RectF();
    final RectF[] hit = new RectF[COUNT];
    final boolean[] has = new boolean[COUNT];
    final RectF out = new RectF();
    final RectF other = new RectF();
    private float timesSize = WAVE_MAX;
    private final Paint shadow = new Paint(1);
    private float shadowFor = -1.0f;
    private final Paint reg = new Paint(1);
    private final Rect regRect = new Rect();
    private final float[] regInk = new float[COUNT];
    final float[] press = new float[COUNT];
    int drag = 0;
    private int dragEnd = -1;
    private final Glass.Spring scrubGrow = new Glass.Spring(0.75f, Style.stiffness(LAND_IDLE_ALPHA), 0.002f);
    private final Glass.Spring volGrow = new Glass.Spring(0.75f, Style.stiffness(LAND_IDLE_ALPHA), 0.002f);
    private float playT = -1.0f;
    private long posSec = -1;
    private long remSec = -1;
    private final RectF tmp = new RectF();
    private final Path clip = new Path();
    private final Runnable tick = MediaPlayer$$Lambda$1.lambdaFactory$(this);
    private final Marquee mqTitle = new Marquee();
    private final Marquee mqArtist = new Marquee();
    private final Paint mono = new Paint(1);

    static /* synthetic */ void lambda$new$0(MediaPlayer mediaPlayer) {
        mediaPlayer.tickPosted = false;
        CCView cCView = mediaPlayer.tickView;
        if (cCView != null) {
            cCView.invalidate();
        }
    }

    MediaPlayer() {
        for (int i = 0; i < COUNT; i++) {
            this.hit[i] = new RectF();
        }
    }

    void layoutLarge(CCView cCView, RectF rectF, RectF rectF2) {
        this.kind = 0;
        this.plat.set(rectF);
        float width = rectF.width();
        float height = rectF.height();
        this.q = width / 318.0f;
        float f = 25.0f * this.q;
        float centerX = rectF.centerX();
        float min = Math.min(width - (2.0f * f), height - (298.0f * this.q));
        if (min >= 120.0f * this.q) {
            float max = Math.max(0.0f, (height - ((f + min) + (273.0f * this.q))) / 2.0f) + rectF.top;
            this.art.set(centerX - (min / 2.0f), max + f, (min / 2.0f) + centerX, min + max + f);
            float f2 = this.art.bottom;
            this.titleX = rectF.left + f;
            this.titleBase = (37.0f * this.q) + f2;
            this.subBase = (55.5f * this.q) + f2;
            this.moreY = (40.5f * this.q) + f2;
            this.scrubY = (80.7f * this.q) + f2;
            this.timesBase = (103.0f * this.q) + f2;
            this.transY = (139.0f * this.q) + f2;
            this.volY = (196.0f * this.q) + f2;
            this.outCY = f2 + (234.0f * this.q);
            this.artRadius = 10.0f * this.q;
        } else {
            float f3 = rectF.bottom;
            this.outCY = f3 - (39.0f * this.q);
            this.volY = f3 - (77.0f * this.q);
            this.transY = f3 - (134.0f * this.q);
            this.timesBase = f3 - (170.0f * this.q);
            this.scrubY = f3 - (192.3f * this.q);
            float max2 = Math.max(40.0f * this.q, Math.min(72.0f * this.q, (this.scrubY - (26.0f * this.q)) - (rectF.top + f)));
            this.art.set(rectF.left + f, rectF.top + f, rectF.left + f + max2, max2 + rectF.top + f);
            this.titleX = this.art.right + (W_TEXT_PT * this.q);
            this.titleBase = this.art.centerY() - (1.0f * this.q);
            this.subBase = this.art.centerY() + (18.0f * this.q);
            this.moreY = this.art.centerY();
            this.artRadius = 9.0f * this.q;
        }
        this.moreX = (rectF.right - f) - (W_TIMES_R * this.q);
        this.titleMax = (this.moreX - (25.0f * this.q)) - this.titleX;
        this.titleSize = 17.0f;
        this.subSize = 17.0f;
        this.hasScrub = true;
        this.hasVolume = true;
        this.scrubL = rectF.left + f;
        this.scrubR = rectF.right - f;
        this.timesR = this.scrubR;
        this.timesSize = WAVE_MAX;
        this.loneBase = (this.titleBase + this.subBase) / 2.0f;
        this.thin = 7.0f * this.q;
        this.thick = WAVE_MAX * this.q;
        this.volL = rectF.left + (50.0f * this.q);
        this.volR = rectF.right - (55.0f * this.q);
        this.volLowX = rectF.left + (30.5f * this.q);
        this.volHighX = rectF.right - (34.5f * this.q);
        this.playX = centerX;
        this.prevX = centerX - (57.0f * this.q);
        this.nextX = (57.0f * this.q) + centerX;
        this.prevBox = 41.6f * this.q;
        this.playBox = 58.0f * this.q;
        this.pauseBox = 48.0f * this.q;
        this.outCircle = false;
        if (rectF2 != null) {
            this.other.set(rectF2);
        } else {
            this.other.setEmpty();
        }
        for (int i = 0; i < COUNT; i++) {
            this.has[i] = true;
        }
        this.has[OTHER] = !this.other.isEmpty();
        this.hit[0].set(this.art);
        this.hit[1].set(this.titleX, this.titleBase - (22.0f * this.q), this.titleX + this.titleMax, this.subBase + (7.0f * this.q));
        circle(this.hit[2], this.moreX, this.moreY, 44.0f * this.q);
        circle(this.hit[3], this.prevX, this.transY, 58.0f * this.q);
        circle(this.hit[PLAY], this.playX, this.transY, 66.0f * this.q);
        circle(this.hit[NEXT], this.nextX, this.transY, 58.0f * this.q);
        this.hit[OTHER].set(this.other);
        this.outMeasured = false;
        measureOutput(cCView);
    }

    void layoutWide(CCView cCView, RectF rectF) {
        this.kind = 1;
        this.plat.set(rectF);
        this.q = rectF.height() / W_H;
        float f = rectF.left;
        float f2 = rectF.top;
        float f3 = W_IN * this.q;
        float max = Math.max(0.0f, rectF.height() - (2.0f * f3));
        this.art.set(f + f3, f2 + f3, f + f3 + max, max + f2 + f3);
        this.artRadius = W_ART_R * this.q;
        this.outCircle = true;
        circle(this.out, rectF.right - (34.8f * this.q), (34.8f * this.q) + f2, 41.0f * this.q);
        this.titleX = f + (W_COL * this.q);
        float max2 = Math.max(this.titleX, rectF.right - f3);
        this.titleBase = (W_TITLE * this.q) + f2;
        this.subBase = (W_ARTIST * this.q) + f2;
        this.loneBase = (W_LONE * this.q) + f2;
        this.titleMax = (this.out.left - (8.0f * this.q)) - this.titleX;
        this.titleSize = W_TEXT_PT;
        this.subSize = W_TEXT_PT;
        this.transY = (W_TRANS_Y * this.q) + f2;
        this.playX = (this.titleX + max2) / 2.0f;
        this.prevX = this.playX - (W_SKIP_DX * this.q);
        this.nextX = this.playX + (W_SKIP_DX * this.q);
        this.prevBox = 25.6f * this.q;
        this.playBox = Glyphs.boxPt("play", 40.6f) * this.q;
        this.pauseBox = Glyphs.boxPt("pause", 35.0f) * this.q;
        this.skipInkW = 23.101946f * this.q;
        this.skipInkH = 13.178778f * this.q;
        this.playInkW = 21.816765f * this.q;
        this.playInkH = 24.428984f * this.q;
        this.pauseInkW = 17.602936f * this.q;
        this.pauseInkH = 23.50407f * this.q;
        this.hasScrub = true;
        this.scrubL = this.titleX;
        this.scrubR = max2;
        this.scrubY = (W_SCRUB_Y * this.q) + f2;
        this.thin = 7.0f * this.q;
        this.thick = 11.0f * this.q;
        this.timesBase = (W_TIMES_BASE * this.q) + f2;
        this.timesR = rectF.right - (W_TIMES_R * this.q);
        this.timesSize = W_TIMES_PT;
        this.hasVolume = false;
        float f4 = 6.5f * this.q;
        if (f4 != this.shadowFor) {
            this.shadowFor = f4;
            this.shadow.setMaskFilter(new BlurMaskFilter(Math.max(0.1f, (f4 - 0.5f) / 0.57735f), BlurMaskFilter.Blur.NORMAL));
        }
        for (int i = 0; i < COUNT; i++) {
            this.has[i] = true;
        }
        this.has[2] = false;
        this.has[OTHER] = false;
        this.other.setEmpty();
        this.hit[0].set(this.art);
        this.hit[1].set(this.titleX, (W_TEXT_PT * this.q) + f2, this.titleX + this.titleMax, f2 + (62.0f * this.q));
        circle(this.hit[3], this.prevX, this.transY, 44.0f * this.q);
        circle(this.hit[PLAY], this.playX, this.transY, 48.0f * this.q);
        circle(this.hit[NEXT], this.nextX, this.transY, 44.0f * this.q);
        circle(this.hit[6], this.out.centerX(), this.out.centerY(), 44.0f * this.q);
        this.outMeasured = false;
    }

    void layoutBar(CCView cCView, RectF rectF) {
        this.kind = 2;
        this.plat.set(rectF);
        this.q = rectF.height() / 67.5f;
        float f = rectF.left;
        float centerY = rectF.centerY();
        this.art.set((this.q * WAVE_MAX) + f, centerY - (22.0f * this.q), (56.0f * this.q) + f, (22.0f * this.q) + centerY);
        this.artRadius = 9.0f * this.q;
        this.outCircle = true;
        circle(this.out, rectF.right - (33.75f * this.q), centerY, 40.0f * this.q);
        this.playX = rectF.right - (120.0f * this.q);
        this.nextX = rectF.right - (80.0f * this.q);
        this.prevX = -1.0f;
        this.transY = centerY;
        this.titleX = f + (66.0f * this.q);
        this.titleBase = centerY - (2.0f * this.q);
        this.subBase = (W_TIMES_R * this.q) + centerY;
        this.titleMax = (this.playX - (24.0f * this.q)) - this.titleX;
        this.titleSize = W_TIMES_R;
        this.subSize = 13.0f;
        this.loneBase = this.titleBase;
        this.timesR = 0.0f;
        this.timesSize = WAVE_MAX;
        this.prevBox = 25.6f * this.q;
        this.playBox = Glyphs.boxPt("play", 40.6f) * 0.7f * this.q;
        this.pauseBox = Glyphs.boxPt("pause", 35.0f) * 0.7f * this.q;
        this.hasScrub = false;
        this.hasVolume = false;
        for (int i = 0; i < COUNT; i++) {
            this.has[i] = true;
        }
        this.has[2] = false;
        this.has[OTHER] = false;
        this.has[3] = false;
        this.other.setEmpty();
        this.hit[0].set(this.art);
        this.hit[1].set(this.titleX, rectF.top, this.titleX + this.titleMax, rectF.bottom);
        circle(this.hit[PLAY], this.playX, centerY, this.q * 44.0f);
        circle(this.hit[NEXT], this.nextX, centerY, this.q * 44.0f);
        circle(this.hit[6], this.out.centerX(), this.out.centerY(), this.q * 44.0f);
        this.outMeasured = false;
    }

    void layoutLandscape(CCView cCView, RectF rectF) {
        this.kind = 3;
        this.plat.set(rectF);
        this.q = rectF.height() / 318.0f;
        float f = rectF.left;
        float f2 = rectF.top;
        float f3 = 24.5f * this.q;
        float max = Math.max(0.0f, rectF.height() - (2.0f * f3));
        this.art.set(f + f3, f2 + f3, f + f3 + max, max + f2 + f3);
        this.artRadius = 10.0f * this.q;
        float f4 = this.art.right + (24.0f * this.q);
        float max2 = Math.max(f4, rectF.right - f3);
        float f5 = (f4 + max2) / 2.0f;
        this.titleX = f4;
        this.titleBase = (48.9f * this.q) + f2;
        this.subBase = (67.9f * this.q) + f2;
        this.titleSize = W_TIMES_R;
        this.subSize = W_TIMES_R;
        this.moreX = max2 - (19.6f * this.q);
        this.moreY = (42.8f * this.q) + f2;
        this.titleMax = Math.max(0.0f, ((this.moreX - (10.275f * this.q)) - (10.0f * this.q)) - this.titleX);
        this.hasScrub = true;
        this.scrubL = f4;
        this.scrubR = max2;
        this.timesR = max2;
        this.timesSize = WAVE_MAX;
        this.loneBase = this.titleBase;
        this.scrubY = (83.5f * this.q) + f2;
        this.timesBase = (106.9f * this.q) + f2;
        this.thin = 7.0f * this.q;
        this.thick = WAVE_MAX * this.q;
        this.transY = (162.5f * this.q) + f2;
        this.playX = f5;
        this.prevX = f5 - (64.6f * this.q);
        this.nextX = f5 + (64.6f * this.q);
        this.prevBox = 41.6f * this.q;
        this.playBox = this.q * 58.0f;
        this.pauseBox = 48.0f * this.q;
        this.hasVolume = true;
        this.volY = f2 + (240.4f * this.q);
        this.volLowX = (5.9f * this.q) + f4;
        this.volL = f4 + (24.4f * this.q);
        this.volR = Math.max(this.volL, max2 - (32.9f * this.q));
        this.volHighX = max2 - (11.2f * this.q);
        this.outCircle = false;
        this.outCY = this.art.bottom - (16.0f * this.q);
        this.other.setEmpty();
        for (int i = 0; i < COUNT; i++) {
            this.has[i] = true;
        }
        this.has[OTHER] = false;
        this.hit[0].set(this.art);
        this.hit[1].set(this.titleX, this.titleBase - (22.0f * this.q), this.titleX + this.titleMax, Math.min(this.subBase + (7.0f * this.q), this.scrubY - (16.0f * this.q)));
        circle(this.hit[2], this.moreX, this.moreY, 44.0f * this.q);
        circle(this.hit[3], this.prevX, this.transY, this.q * 58.0f);
        circle(this.hit[PLAY], this.playX, this.transY, 66.0f * this.q);
        circle(this.hit[NEXT], this.nextX, this.transY, this.q * 58.0f);
        this.hit[OTHER].setEmpty();
        this.outMeasured = false;
        measureOutput(cCView);
    }

    float moreAnchor(RectF rectF) {
        float f = 30.0f * this.q;
        circle(rectF, this.moreX, this.moreY, f);
        return f / 2.0f;
    }

    private static void circle(RectF rectF, float f, float f2, float f3) {
        rectF.set(f - (f3 / 2.0f), f2 - (f3 / 2.0f), (f3 / 2.0f) + f, (f3 / 2.0f) + f2);
    }

    boolean measureOutput(CCView cCView) {
        String outputName = FeatureMedia.outputName();
        if (this.outMeasured && outputName == this.outName) {
            return false;
        }
        this.outMeasured = true;
        this.outName = outputName;
        if (this.kind == 3) {
            float min = Math.min((37.2f * this.q) + (outputName != null ? (5.7f * this.q) + (outputName != null ? cCView.text((this.q / cCView.pt()) * 13.0f, 400, -1).measureText(outputName) : 0.0f) : 0.0f), this.scrubR - this.scrubL);
            float f = (this.scrubL + this.scrubR) / 2.0f;
            this.out.set(f - (min / 2.0f), this.outCY - (this.q * 16.0f), (min / 2.0f) + f, this.outCY + (this.q * 16.0f));
            this.hit[6].set(this.out.left - (this.q * 4.0f), this.out.top - (this.q * 6.0f), this.out.right + (this.q * 4.0f), this.out.bottom + (this.q * 6.0f));
            return true;
        }
        if (this.kind != 0) {
            return false;
        }
        float min2 = Math.min((W_TEXT_PT * this.q) + (22.0f * this.q) + (outputName != null ? (8.0f * this.q) + (outputName != null ? cCView.text((this.q / cCView.pt()) * 13.0f, 400, -1).measureText(outputName) : 0.0f) : 0.0f) + (W_TEXT_PT * this.q), this.plat.width() - (50.0f * this.q));
        float centerX = this.plat.centerX();
        this.out.set(centerX - (min2 / 2.0f), this.outCY - (this.q * 16.0f), (min2 / 2.0f) + centerX, this.outCY + (this.q * 16.0f));
        this.hit[6].set(this.out.left - (this.q * 4.0f), this.out.top - (this.q * 6.0f), this.out.right + (this.q * 4.0f), this.out.bottom + (this.q * 6.0f));
        return true;
    }

    int buttonAt(float f, float f2) {
        for (int i = OTHER; i >= 0; i--) {
            int i2 = ORDER[i];
            if (this.has[i2] && this.hit[i2].contains(f, f2)) {
                return i2;
            }
        }
        return -1;
    }

    int sliderAt(float f, float f2) {
        if (this.hasScrub && canSeek() && f >= this.scrubL - (this.q * 8.0f) && f <= this.scrubR + (this.q * 8.0f) && f2 >= this.scrubY - (16.0f * this.q) && f2 <= this.scrubY + (this.q * W_TEXT_PT)) {
            return 1;
        }
        if (this.hasVolume && MediaRoute.volumeAdjustable() && f >= this.volLowX - (this.q * W_TEXT_PT) && f <= this.volHighX + (this.q * W_TEXT_PT) && f2 >= this.volY - (this.q * 18.0f) && f2 <= this.volY + (this.q * 18.0f)) {
            return 2;
        }
        return 0;
    }

    void beginDrag(CCView cCView, int i) {
        if (i != 0) {
            this.drag = i;
            this.dragMoved = false;
            if (this.slop <= 0.0f) {
                this.slop = ViewConfiguration.get(cCView.getContext()).getScaledTouchSlop();
            }
            if (i == 1) {
                long duration = Media.duration();
                this.dragStart = duration > 0 ? Style.clamp01(position() / duration) : 0.0f;
                this.scrubGrow.animateTo(1.0f, LAND_IDLE_ALPHA, 0.75f);
            } else {
                this.dragStart = Style.clamp01(MediaRoute.volume());
                this.volGrow.animateTo(1.0f, LAND_IDLE_ALPHA, 0.75f);
            }
            this.dragValue = this.dragStart;
            this.dragEnd = this.dragStart <= 0.0f ? 0 : this.dragStart >= 1.0f ? 1 : -1;
            cCView.invalidateSoon();
        }
    }

    void dragBy(CCView cCView, float f) {
        if (this.drag == 0) {
            return;
        }
        if (Math.abs(f) > this.slop) {
            this.dragMoved = true;
        }
        float clamp01 = Style.clamp01((f / Math.max(1.0f, this.drag == 1 ? this.scrubR - this.scrubL : this.volR - this.volL)) + this.dragStart);
        if (clamp01 != this.dragValue) {
            this.dragValue = clamp01;
            if (this.drag == 2) {
                MediaRoute.setVolume(clamp01);
                int i = clamp01 <= 0.0f ? 0 : clamp01 >= 1.0f ? 1 : -1;
                if (i != this.dragEnd && i >= 0) {
                    cCView.haptic(26);
                }
                this.dragEnd = i;
            }
            cCView.invalidate();
        }
    }

    void endDrag(CCView cCView, boolean z) {
        if (this.drag != 0) {
            if (this.drag == 1) {
                if (z && this.dragMoved && canSeek()) {
                    seek((long) (this.dragValue * Media.duration()));
                }
                this.scrubGrow.animateTo(0.0f, 0.35f, 0.8f);
            } else {
                this.volGrow.animateTo(0.0f, 0.35f, 0.8f);
                if (z && this.dragMoved) {
                    MediaRoute.setVolume(this.dragValue);
                }
            }
            this.drag = 0;
            cCView.invalidateSoon();
        }
    }

    static void transport(CCView cCView, int i) {
        switch (i) {
            case 3:
                if (Media.canPrevious()) {
                    Media.previous();
                    break;
                }
                break;
            case PLAY /* 4 */:
                Media.playPause();
                break;
            case NEXT /* 5 */:
                if (Media.canNext()) {
                    Media.next();
                    break;
                }
                break;
        }
        cCView.invalidate();
    }

    boolean step(float f) {
        boolean step = this.volGrow.step(f) | this.scrubGrow.step(f);
        float f2 = Media.playing() ? 1.0f : 0.0f;
        if (this.playT < 0.0f) {
            this.playT = f2;
            return step;
        }
        if (this.playT == f2) {
            return step;
        }
        float f3 = f / 0.18f;
        this.playT = this.playT < f2 ? Math.min(f2, f3 + this.playT) : Math.max(f2, this.playT - f3);
        return true;
    }

    static boolean canSeek() {
        PlaybackState playbackState;
        if (!Media.has() || Media.duration() <= 0 || (playbackState = Media.playbackState()) == null) {
            return false;
        }
        long actions = playbackState.getActions();
        return actions == 0 || (actions & 256) != 0;
    }

    private static void seek(long j) {
        seekTarget = Math.max(0L, j);
        seekAt = SystemClock.elapsedRealtime();
        seekFrom = Media.playbackState();
        Media.seekTo(seekTarget);
    }

    static long position() {
        if (seekAt != 0) {
            long elapsedRealtime = SystemClock.elapsedRealtime();
            if (Media.playbackState() != seekFrom || elapsedRealtime - seekAt > 2500) {
                seekAt = 0L;
            } else {
                long j = (Media.playing() ? elapsedRealtime - seekAt : 0L) + seekTarget;
                long duration = Media.duration();
                return duration > 0 ? Math.min(duration, j) : j;
            }
        }
        return Media.position();
    }

    static void drawArt(Canvas canvas, CCView cCView, RectF rectF, float f, float f2) {
        drawArt(canvas, cCView, rectF, f, f2, true);
    }

    static void drawArt(Canvas canvas, CCView cCView, RectF rectF, float f, float f2, boolean z) {
        Bitmap art = Media.has() ? Media.art() : null;
        cCView.drawArtwork(canvas, art, rectF, f, f2);
        if (z) {
            if (art == null || art.isRecycled()) {
                cCView.glyphPx(canvas, "music.note", rectF.centerX(), rectF.centerY(), rectF.width() * 0.42f, Style.alpha(PLACEHOLDER_GLYPH, f2));
            }
        }
    }

    boolean artNote() {
        return this.kind == 0 || Media.has();
    }

    void draw(Canvas canvas, CCView cCView, float f, boolean z) {
        float pt = this.q / cCView.pt();
        int alpha = Style.alpha(-1, f);
        boolean has = Media.has();
        if (z) {
            if (this.kind == 1) {
                drawShadow(canvas, f);
            }
            drawArt(canvas, cCView, this.art, this.artRadius, f, artNote());
        }
        String title = has ? Media.title() : null;
        if (this.kind == 1) {
            drawWideText(canvas, cCView, f, pt, title, has ? Media.artist() : null);
        } else if (title == null) {
            float f2 = this.titleSize;
            while (f2 > 13.0f && cCView.text(f2 * pt, 600, -1).measureText(Text.NOT_PLAYING) > this.titleMax) {
                f2 -= 0.5f;
            }
            cCView.drawText(canvas, Text.NOT_PLAYING, this.titleX, this.kind == 0 ? (this.titleBase + this.subBase) / 2.0f : this.titleBase, f2 * pt, 600, this.kind == 3 ? alpha : Style.alpha(-1711276033, f), this.titleMax, true);
        } else {
            this.mqTitle.draw(canvas, cCView, title, this.titleX, this.titleBase, this.titleSize * pt, 600, alpha, this.titleMax);
            String artist = Media.artist();
            if (artist != null) {
                this.mqArtist.draw(canvas, cCView, artist, this.titleX, this.subBase, this.subSize * pt, 400, Style.alpha(-1711276033, f), this.titleMax);
            }
        }
        if (this.has[2] && this.kind == 3) {
            drawWave(canvas, cCView, f);
        } else if (this.has[2]) {
            float f3 = this.press[2];
            if (f3 > 0.001f) {
                cCView.fillCircle(canvas, this.moreX, this.moreY, W_TIMES_R * this.q, Style.alpha(536870911, f * f3));
            }
            cCView.glyphPx(canvas, "ellipsis", this.moreX, this.moreY, 18.0f * this.q, Style.alpha(Style.mix(1946157055, -1, f3), f));
        }
        if (this.has[6]) {
            drawOutput(canvas, cCView, f, pt);
        }
        if (this.hasScrub) {
            drawScrubber(canvas, cCView, f, pt, has);
        }
        drawTransport(canvas, cCView, f);
        if (this.hasVolume) {
            drawVolume(canvas, cCView, f);
        }
    }

    private void drawShadow(Canvas canvas, float f) {
        Bitmap art = Media.has() ? Media.art() : null;
        if (art != null && !art.isRecycled() && f > 0.001f) {
            this.shadow.setColor(Style.alpha(637534208, f));
            float f2 = 4.0f * this.q;
            canvas.drawRoundRect(this.art.left, this.art.top + f2, this.art.right, this.art.bottom + f2, this.artRadius, this.artRadius, this.shadow);
        }
    }

    private void drawWideText(Canvas canvas, CCView cCView, float f, float f2, String str, String str2) {
        int alpha = Style.alpha(-1, f);
        int alpha2 = Style.alpha(1811939327, f);
        boolean z = (str == null || str.isEmpty()) ? false : true;
        boolean z2 = (str2 == null || str2.isEmpty()) ? false : true;
        if (z && z2) {
            this.mqTitle.draw(canvas, cCView, str, this.titleX, this.titleBase, this.titleSize * f2, 600, alpha, this.titleMax);
            this.mqArtist.draw(canvas, cCView, str2, this.titleX, this.subBase, this.subSize * f2, 400, alpha2, this.titleMax);
            return;
        }
        if (z || z2) {
            Marquee marquee = z ? this.mqTitle : this.mqArtist;
            String str3 = z ? str : str2;
            float f3 = this.titleX;
            float f4 = this.loneBase;
            float f5 = (z ? this.titleSize : this.subSize) * f2;
            int i = z ? 600 : 400;
            if (!z) {
                alpha = alpha2;
            }
            marquee.draw(canvas, cCView, str3, f3, f4, f5, i, alpha, this.titleMax);
            return;
        }
        float f6 = this.titleSize;
        while (f6 > 13.3f && cCView.text(f6 * f2, 600, -1).measureText(Text.NOT_PLAYING) > this.titleMax) {
            f6 = Math.max(13.3f, f6 - 0.25f);
        }
        cCView.drawText(canvas, Text.NOT_PLAYING, this.titleX, this.loneBase, f6 * f2, 600, alpha, this.titleMax, true);
    }

    private void drawWave(Canvas canvas, CCView cCView, float f) {
        float f2;
        float f3 = this.press[2];
        if (f3 > 0.001f) {
            cCView.fillCircle(canvas, this.moreX, this.moreY, this.q * W_TIMES_R, Style.alpha(536870911, f3 * f));
        }
        float clamp01 = Style.clamp01(this.playT);
        float f4 = WAVE_D * this.q;
        float f5 = this.moreX - (9.125f * this.q);
        float f6 = WAVE_PITCH * this.q;
        long uptimeMillis = clamp01 > 0.001f ? SystemClock.uptimeMillis() : 0L;
        Paint flat = cCView.flat(Style.alpha(-1, f));
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 >= 6) {
                break;
            }
            if (clamp01 > 0.001f) {
                long j = WAVE_PERIOD[i2];
                f2 = (((((((((float) Math.sin(((((uptimeMillis % j) / j) + WAVE_PHASE[i2]) * 2.0d) * 3.141592653589793d)) * 0.5f) + 0.5f) * 9.0f) + WAVE_MIN) * this.q) - f4) * clamp01) + f4;
            } else {
                f2 = f4;
            }
            this.tmp.set(f5 - (f4 / 2.0f), this.moreY - (f2 / 2.0f), (f4 / 2.0f) + f5, (f2 / 2.0f) + this.moreY);
            canvas.drawRoundRect(this.tmp, f4 / 2.0f, f4 / 2.0f, flat);
            f5 += f6;
            i = i2 + 1;
        }
        if (clamp01 <= 0.001f || !Media.playing() || f <= 0.001f || !cCView.shown()) {
            return;
        }
        cCView.invalidateSoon();
    }

    private void drawOutput(Canvas canvas, CCView cCView, float f, float f2) {
        if (measureOutput(cCView) && this.hostMoved != null) {
            this.hostMoved.run();
        }
        float f3 = this.press[6];
        String outputGlyph = NowPlayingModule.outputGlyph();
        int alpha = Style.alpha(-1, f);
        if (this.kind == 3) {
            this.tmp.set(this.out);
            float f4 = 2.0f * this.q * f3;
            this.tmp.inset(-f4, ((-f4) * this.tmp.height()) / Math.max(1.0f, this.tmp.width()));
            cCView.fillRoundRect(canvas, this.tmp, this.tmp.height() / 2.0f, Style.alpha(Style.mix(LAND_OUT_FILL, PRESSED, f3), f), false);
            Glyphs.drawInk(canvas, outputGlyph, this.out.left + (18.85f * this.q), this.out.centerY(), 12.7f * this.q, 12.7f * this.q, 14.6f * this.q, alpha);
            if (this.outName != null) {
                float f5 = this.out.left + (30.9f * this.q);
                cCView.drawText(canvas, this.outName, f5, this.out.centerY() + (4.6f * this.q), 13.0f * f2, 400, alpha, (this.out.right - (WAVE_MAX * this.q)) - f5, true);
                return;
            }
            return;
        }
        int alpha2 = Style.alpha(Style.mix(536870911, PRESSED, f3), f);
        if (this.outCircle) {
            cCView.fillCircle(canvas, this.out.centerX(), this.out.centerY(), (this.out.width() / 2.0f) * ((f3 * 0.06f) + 1.0f), Style.alpha(Style.mix(LAND_OUT_FILL, PRESSED, f3), f));
            cCView.glyphFit(canvas, outputGlyph, this.out.centerX(), this.out.centerY() + (0.45f * this.q), (this.kind == 1 ? 18.82f : 18.4f) * this.q, alpha);
            return;
        }
        this.tmp.set(this.out);
        float f6 = f3 * 2.0f * this.q;
        this.tmp.inset(-f6, ((-f6) * this.tmp.height()) / Math.max(1.0f, this.tmp.width()));
        cCView.fillRoundRect(canvas, this.tmp, this.tmp.height() / 2.0f, alpha2, false);
        float f7 = this.out.left + (W_TEXT_PT * this.q) + (11.0f * this.q);
        cCView.glyphFit(canvas, outputGlyph, f7, this.out.centerY(), 22.0f * this.q, alpha);
        if (this.outName != null) {
            float f8 = (11.0f * this.q) + f7 + (8.0f * this.q);
            cCView.drawText(canvas, this.outName, f8, this.out.centerY() + (4.6f * this.q), 13.0f * f2, 400, alpha, (this.out.right - (W_TEXT_PT * this.q)) - f8, true);
        }
    }

    private void drawScrubber(Canvas canvas, CCView cCView, float f, float f2, boolean z) {
        long j;
        int i;
        long duration = z ? Media.duration() : 0L;
        boolean z2 = this.drag == 1;
        if (duration > 0) {
            j = z2 ? (long) (this.dragValue * duration) : position();
        } else {
            j = 0;
        }
        drawTrack(canvas, cCView, this.scrubL, this.scrubR, this.scrubY, this.scrubGrow.value, z2 ? this.dragValue : duration > 0 ? j / duration : 0.0f, f);
        if (duration <= 0) {
            if (this.kind == 3) {
                int alpha = Style.alpha(-1711276033, f);
                float f3 = this.timesBase + ((this.scrubGrow.value * (this.thick - this.thin)) / 2.0f);
                cCView.drawText(canvas, IDLE_ELAPSED, this.scrubL, f3, this.timesSize * f2, 500, alpha, 0.0f, false);
                cCView.drawText(canvas, IDLE_REMAINING, this.timesR - cCView.text(this.timesSize * f2, 500, alpha).measureText(IDLE_REMAINING), f3, this.timesSize * f2, 500, alpha, 0.0f, false);
                return;
            }
            return;
        }
        long j2 = j / 1000;
        if (j2 != this.posSec || this.posText == null) {
            this.posSec = j2;
            this.posText = time(j);
        }
        long max = (Math.max(0L, duration - j) + 999) / 1000;
        if (max != this.remSec || this.remText == null) {
            this.remSec = max;
            this.remText = "−" + time(max * 1000);
        }
        if (z2) {
            i = -419430401;
        } else {
            i = this.kind == 1 ? TIMES : -1711276033;
        }
        int alpha2 = Style.alpha(i, f);
        float f4 = this.timesBase + ((this.scrubGrow.value * (this.thick - this.thin)) / 2.0f);
        float f5 = this.timesSize * f2;
        cCView.drawText(canvas, this.posText, this.scrubL, f4, f5, 500, alpha2, 0.0f, false);
        cCView.drawText(canvas, this.remText, this.timesR - cCView.text(f5, 500, alpha2).measureText(this.remText), f4, f5, 500, alpha2, 0.0f, false);
        if (Media.playing() && !z2 && !this.tickPosted) {
            this.tickPosted = true;
            this.tickView = cCView;
            cCView.postDelayed(this.tick, Math.max(50L, (1000 - (j % 1000)) + 10));
        }
    }

    private void drawTrack(Canvas canvas, CCView cCView, float f, float f2, float f3, float f4, float f5, float f6) {
        float f7 = this.thin + ((this.thick - this.thin) * f4);
        float f8 = 4.0f * this.q * f4;
        this.tmp.set(f - f8, f3 - (f7 / 2.0f), f8 + f2, (f7 / 2.0f) + f3);
        cCView.fillRoundRect(canvas, this.tmp, f7 / 2.0f, Style.alpha(this.kind == 3 ? Style.mix(LAND_TRACK, LAND_TRACK_HELD, f4) : Style.mix(TRACK, 1946157055, f4), f6), false);
        float width = this.tmp.left + (this.tmp.width() * Style.clamp01(f5));
        if (width > this.tmp.left) {
            int save = canvas.save();
            this.clip.rewind();
            this.clip.addRoundRect(this.tmp, f7 / 2.0f, f7 / 2.0f, Path.Direction.CW);
            canvas.clipPath(this.clip);
            canvas.drawRect(this.tmp.left, this.tmp.top, width, this.tmp.bottom, cCView.flat(Style.alpha(-1, f6)));
            canvas.restoreToCount(save);
        }
    }

    private void drawTransport(Canvas canvas, CCView cCView, float f) {
        float f2;
        if (this.kind == 3) {
            f2 = 0.3f;
        } else {
            f2 = this.kind == 1 ? 0.35f : 0.45f;
        }
        if (this.has[3]) {
            drawButton(canvas, cCView, 2, "backward", this.prevX, this.transY, this.prevBox, this.press[3], f * (Media.canPrevious() ? 1.0f : f2), this.prevBox * 0.62f);
        }
        if (this.has[PLAY]) {
            float max = Math.max(0.0f, this.playT);
            float f3 = this.press[PLAY];
            float f4 = ((this.kind == 0 || this.kind == 3) ? 33.0f : 22.0f) * this.q;
            if (f3 > 0.001f) {
                cCView.fillCircle(canvas, this.playX, this.transY, f4, Style.alpha(536870911, f * f3));
            }
            float f5 = 1.0f - (0.1f * f3);
            if (max < 0.999f) {
                glyph(canvas, cCView, 0, "play", this.playX, this.transY, this.playBox, this.playInkW, this.playInkH, f5 * (1.0f - (0.2f * max)), Style.alpha(-1, (1.0f - max) * f));
            }
            if (max > 0.001f) {
                glyph(canvas, cCView, 1, "pause", this.playX, this.transY, this.pauseBox, this.pauseInkW, this.pauseInkH, f5 * (0.8f + (0.2f * max)), Style.alpha(-1, f * max));
            }
        }
        if (this.has[NEXT]) {
            if (Media.canNext()) {
                f2 = 1.0f;
            }
            drawButton(canvas, cCView, 3, "forward", this.nextX, this.transY, this.prevBox, this.press[NEXT], f * f2, this.prevBox * 0.62f);
        }
    }

    private void drawButton(Canvas canvas, CCView cCView, int i, String str, float f, float f2, float f3, float f4, float f5, float f6) {
        if (f4 > 0.001f) {
            cCView.fillCircle(canvas, f, f2, f6, Style.alpha(536870911, f5 * f4));
        }
        glyph(canvas, cCView, i, str, f, f2, f3, this.skipInkW, this.skipInkH, 1.0f - (0.1f * f4), Style.alpha(-1, f5));
    }

    private void glyph(Canvas canvas, CCView cCView, int i, String str, float f, float f2, float f3, float f4, float f5, float f6, int i2) {
        if (this.kind != 1) {
            cCView.glyphFit(canvas, str, f, f2, f3 * f6, i2);
        } else {
            drawRegular(canvas, i, str, f, f2, f4 * f6, f5 * f6, i2);
        }
    }

    private void drawRegular(Canvas canvas, int i, String str, float f, float f2, float f3, float f4, int i2) {
        Typeface text = Symbols.has(str) ? Symbols.text(400) : null;
        String str2 = REG_CHARS[i];
        if (text != null && !str2.isEmpty() && text != this.regFace) {
            this.regFace = text;
            this.reg.setTypeface(text);
            this.reg.setTextSize(200.0f);
            for (int i3 = 0; i3 < REG_CHARS.length; i3++) {
                String str3 = REG_CHARS[i3];
                if (!str3.isEmpty()) {
                    this.reg.getTextBounds(str3, 0, str3.length(), this.regRect);
                    this.regInk[i3 * 2] = this.regRect.width() / 200.0f;
                    this.regInk[(i3 * 2) + 1] = this.regRect.height() / 200.0f;
                }
            }
        }
        float f5 = this.regInk[i * 2];
        float f6 = this.regInk[(i * 2) + 1];
        if (text == null || str2.isEmpty() || text != this.regFace || f5 < 0.01f || f6 < 0.01f) {
            Glyphs.drawInkFit(canvas, str, f, f2, f3, f4, i2);
            return;
        }
        this.reg.setColor(i2);
        this.reg.setTextSize(Math.min(f3 / f5, f4 / f6));
        this.reg.getTextBounds(str2, 0, str2.length(), this.regRect);
        canvas.drawText(str2, f - (this.reg.measureText(str2) / 2.0f), f2 - ((this.regRect.top + this.regRect.bottom) / 2.0f), this.reg);
    }

    private static String sfChar(String str) {
        int code = Symbols.code(str);
        return code == 0 ? "" : new String(Character.toChars(code));
    }

    private void drawVolume(Canvas canvas, CCView cCView, float f) {
        int i;
        float f2 = f * (MediaRoute.volumeAdjustable() ? 1.0f : 0.4f);
        boolean z = this.drag == 2;
        float volume = z ? this.dragValue : MediaRoute.volume();
        boolean z2 = this.kind == 3;
        if (z) {
            i = -1;
        } else {
            i = z2 ? LAND_SPEAKERS : -1711276033;
        }
        int alpha = Style.alpha(i, f2);
        float f3 = z2 ? 20.0f : 18.0f;
        Glyphs.drawInk(canvas, "media.speaker.min", this.volLowX, this.volY, ((8.0f * f3) / 20.0f) * this.q, ((11.7f * f3) / 20.0f) * this.q, this.q * f3, alpha);
        drawMono(canvas, "speaker.wave.3", this.volHighX, this.volY, 18.0f * this.q, alpha);
        drawTrack(canvas, cCView, this.volL, this.volR, this.volY, this.volGrow.value, volume, f2);
    }

    private void drawMono(Canvas canvas, String str, float f, float f2, float f3, int i) {
        Path full;
        if (!Symbols.drawInk(canvas, str, f, f2, (17.7f * f3) / 18.0f, (13.0f * f3) / 18.0f, i) && (full = GlyphData.full(str)) != null) {
            this.mono.setColor(i);
            int save = canvas.save();
            canvas.translate(f - (f3 / 2.0f), f2 - (f3 / 2.0f));
            canvas.scale(f3 / 24.0f, f3 / 24.0f);
            canvas.drawPath(full, this.mono);
            canvas.restoreToCount(save);
        }
    }

    void drawOther(Canvas canvas, CCView cCView, float f) {
        if (this.has[OTHER] && !this.other.isEmpty()) {
            float pt = this.q / cCView.pt();
            float f2 = this.press[OTHER];
            if (f2 > 0.001f) {
                cCView.fillRoundRect(canvas, this.other, this.other.height() / 2.0f, Style.alpha(LAND_OUT_FILL, f2 * f), false);
            }
            int alpha = Style.alpha(-1, f);
            float centerY = this.other.centerY();
            cCView.glyphPx(canvas, "media.speakers.tv", this.other.left + (21.0f * this.q), centerY, 22.0f * this.q, alpha);
            float f3 = (((this.other.left + (38.0f * this.q)) + this.other.right) - (W_TEXT_PT * this.q)) / 2.0f;
            cCView.drawTextCentered(canvas, FeatureMedia.T.OTHER_1, f3, centerY - (2.5f * this.q), WAVE_MAX * pt, 400, alpha);
            cCView.drawTextCentered(canvas, FeatureMedia.T.OTHER_2, f3, centerY + (10.2f * this.q), WAVE_MAX * pt, 400, alpha);
        }
    }

    private static String time(long j) {
        long j2 = j / 1000;
        long j3 = j2 / 60;
        long j4 = j2 % 60;
        if (j3 < 60) {
            return j3 + ":" + (j4 < 10 ? "0" : "") + j4;
        }
        long j5 = j3 / 60;
        long j6 = j3 % 60;
        return j5 + ":" + (j6 < 10 ? "0" : "") + j6 + ":" + (j4 < 10 ? "0" : "") + j4;
    }
}
