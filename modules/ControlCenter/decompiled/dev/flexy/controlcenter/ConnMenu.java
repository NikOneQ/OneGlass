package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RectF;
import android.graphics.Shader;
import android.text.TextPaint;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Glass;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
final class ConnMenu extends Panel {
    private static final int BAR = -5460820;
    private static final float BAR_FADE = 0.25f;
    private static final float BAR_IN = 3.7f;
    private static final float BAR_W = 2.4f;
    private static final float DEV_RADIUS = 32.0f;
    static final float DEV_ROW = 60.6f;
    private static final float DEV_SEP = 20.0f;
    private static final int DEV_SUB = -1879048193;
    private static final float DEV_SUB_DOWN = 15.5f;
    static final float DEV_TEXT_X = 29.7f;
    private static final float DEV_TITLE_UP = 3.5f;
    private static final float DROP_SQUEEZE = 0.23f;
    private static final float DROP_TIME = 0.05f;
    static final int INFO = 3;
    static final int ITEM = 1;
    private static final float LINE = 22.0f;
    static final float MAX_H = 525.0f;
    static final float MAX_WIDTH = 300.0f;
    static final float OPEN_DAMPING = 0.68f;
    static final float OPEN_RESPONSE = 0.28f;
    private static final float RIGHT = 16.0f;
    private static final float RIGHT_OVER = 1.5f;
    static final int SEPARATOR = 2;
    private final RectF bar;
    private float barT;
    private int built;
    private CCView cc;
    private float curWidthPt;
    private boolean devices;
    private boolean finger;
    private final ConnFit fitter;
    private float fullPt;
    private final RectF hl;
    private boolean laidOut;
    private float maxScroll;
    private final Model model;
    private Runnable onDismiss;
    private Runnable onGone;
    private Runnable onOpen;
    private float openT;
    private Row pressed;
    private final Glass.Spring resize;
    final List<Row> rows;
    private float scroll;
    private boolean scrollSet;
    private boolean scrolling;
    private int slop;
    private final RectF start;
    private Row swDown;
    private final RectF target;
    private boolean touchInside;
    private float touchScroll;
    private float touchY;
    private boolean upward;
    private boolean userScrolled;
    private float widthPt;
    private static final RectF AREA = new RectF();
    private static final Matrix FADE_MATRIX = new Matrix();
    private static final float BAR_TIME = 1.0f;
    static final int HEADER = 0;
    private static final LinearGradient FADE_SHADER = new LinearGradient(0.0f, 0.0f, 0.0f, BAR_TIME, -16777216, HEADER, Shader.TileMode.CLAMP);
    private static final Paint FADE_PAINT = fadePaint();

    interface Model {
        void build(ConnMenu connMenu);
    }

    static final class Row {
        Runnable action;
        boolean checkLeft;
        boolean checkRight;
        boolean checked;
        String glyph;
        float height;
        String line1;
        String line2;
        boolean lock;
        boolean oneLine;
        boolean stays;
        String subtitle;
        LiquidToggle sw;
        Fn.Bool switchOn;
        String title;
        float top;
        String trailText;
        int kind = ConnMenu.ITEM;
        int wifiLevel = -1;
        boolean enabled = true;

        Row() {
        }

        float heightPt(boolean z) {
            float f = this.line2 != null ? ConnMenu.LINE : 0.0f;
            switch (this.kind) {
                case ConnMenu.HEADER /* 0 */:
                    return f + 48.0f;
                case ConnMenu.ITEM /* 1 */:
                default:
                    if (this.subtitle == null) {
                        return f + 41.0f;
                    }
                    if (z) {
                        return ConnMenu.DEV_ROW;
                    }
                    return 52.0f;
                case ConnMenu.SEPARATOR /* 2 */:
                    if (z) {
                        return ConnMenu.DEV_SEP;
                    }
                    return 9.0f;
            }
        }
    }

    private static Paint fadePaint() {
        Paint paint = new Paint();
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
        return paint;
    }

    ConnMenu(Model model) {
        super(HEADER);
        this.rows = new ArrayList();
        this.widthPt = 243.0f;
        this.curWidthPt = 243.0f;
        this.fitter = new ConnFit();
        this.built = Integer.MIN_VALUE;
        this.target = new RectF();
        this.start = new RectF();
        this.resize = new Glass.Spring(0.86f, Style.stiffness(0.32f), 0.002f);
        this.hl = new RectF();
        this.slop = -1;
        this.barT = -1.0f;
        this.bar = new RectF();
        this.model = model;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // dev.flexy.controlcenter.Panel
    public ConnMenu from(CCView cCView, Module module) {
        super.from(cCView, module);
        return this;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // dev.flexy.controlcenter.Panel
    public ConnMenu fromPart(CCView cCView, Module module, String str) {
        super.fromPart(cCView, module, str);
        return this;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // dev.flexy.controlcenter.Panel
    public ConnMenu from(RectF rectF, float f) {
        super.from(rectF, f);
        return this;
    }

    ConnMenu width(float f) {
        this.widthPt = f;
        this.curWidthPt = f;
        return this;
    }

    ConnMenu onDismiss(Runnable runnable) {
        this.onDismiss = runnable;
        return this;
    }

    ConnMenu onGone(Runnable runnable) {
        this.onGone = runnable;
        return this;
    }

    ConnMenu devices() {
        this.devices = true;
        return this;
    }

    private float textX() {
        if (this.devices) {
            return DEV_TEXT_X;
        }
        return 62.7f;
    }

    @Override // dev.flexy.controlcenter.Panel
    float openResponse() {
        return OPEN_RESPONSE;
    }

    @Override // dev.flexy.controlcenter.Panel
    float openDamping() {
        return OPEN_DAMPING;
    }

    @Override // dev.flexy.controlcenter.Panel
    float contentAlpha() {
        float f = this.morph.value;
        return this.closing ? Style.clamp01((f - 0.75f) / BAR_FADE) : Style.clamp01((f - 0.35f) / 0.45f);
    }

    ConnMenu onOpen(Runnable runnable) {
        this.onOpen = runnable;
        return this;
    }

    void dismiss() {
        if (this.cc != null) {
            close(this.cc);
        }
    }

    ConnMenu show(CCView cCView) {
        this.cc = cCView;
        cCView.open(this);
        return this;
    }

    Row header(String str, String str2, Fn.Bool bool, Runnable runnable) {
        boolean z = false;
        Row add = add(ITEM);
        add.kind = HEADER;
        add.glyph = str;
        add.title = str2;
        add.switchOn = bool;
        if (bool != null) {
            add.sw = new LiquidToggle();
        }
        add.action = runnable;
        if (bool != null && runnable != null) {
            z = ITEM;
        }
        add.enabled = z;
        add.stays = true;
        return add;
    }

    Row item(String str, String str2, Runnable runnable) {
        Row add = add(ITEM);
        add.glyph = str;
        add.title = str2;
        add.action = runnable;
        return add;
    }

    Row info(String str, String str2) {
        Row add = add(INFO);
        add.glyph = str;
        add.title = str2;
        add.enabled = false;
        return add;
    }

    void separator() {
        add(SEPARATOR).enabled = false;
    }

    private Row add(int i) {
        Row row = new Row();
        row.kind = i;
        this.rows.add(row);
        return row;
    }

    int fitRows(float f) {
        if (this.cc == null) {
            return 8;
        }
        return Math.max(ITEM, (int) ((((this.cc.contentArea(AREA).height() / this.cc.pt()) - 21.0f) - f) / 41.0f));
    }

    private void rebuild() {
        this.built = ConnState.version;
        ArrayList arrayList = new ArrayList(this.rows);
        this.rows.clear();
        try {
            this.model.build(this);
        } catch (Throwable th) {
            XLog.e("conn menu", th);
        }
        for (Row row : this.rows) {
            if (row.sw != null) {
                Iterator it = arrayList.iterator();
                while (true) {
                    if (it.hasNext()) {
                        Row row2 = (Row) it.next();
                        if (row2.sw != null && row2.kind == row.kind && eq(row2.title, row.title)) {
                            row.sw.takeFrom(row2.sw);
                            break;
                        }
                    }
                }
            }
        }
        this.swDown = null;
        this.pressed = null;
        try {
            measure();
        } catch (Throwable th2) {
            ConnRefl.once("conn: menu measure", th2);
            this.curWidthPt = this.widthPt;
            for (Row row3 : this.rows) {
                row3.line1 = row3.title;
                row3.line2 = null;
            }
        }
        float f = 10.5f;
        for (Row row4 : this.rows) {
            row4.top = f;
            row4.height = row4.heightPt(this.devices);
            f = row4.height + f;
        }
        this.fullPt = f + 10.5f;
    }

    private static boolean sized(Row row) {
        return (row.kind == SEPARATOR || row.title == null || row.oneLine) ? false : true;
    }

    private static int weight(Row row) {
        return row.kind == 0 ? 600 : 400;
    }

    private float trailPt(CCView cCView, Row row) {
        float f = row.sw != null ? 0.0f + 74.0f : 0.0f;
        if (row.checkRight || (this.devices && row.checkLeft)) {
            f += 26.0f;
        }
        if (row.wifiLevel >= 0) {
            f += LINE;
        }
        if (row.lock) {
            f += 19.0f;
        }
        if (row.trailText != null) {
            return f + (cCView.text(15.0f, 400, -1).measureText(row.trailText) / cCView.pt()) + 8.0f;
        }
        return f;
    }

    private void measure() {
        float max;
        CCView cCView = this.cc;
        for (Row row : this.rows) {
            row.line1 = row.title;
            row.line2 = null;
        }
        this.curWidthPt = this.widthPt;
        if (cCView != null) {
            float pt = cCView.pt();
            float f = this.widthPt;
            float textX = textX();
            float f2 = f;
            for (Row row2 : this.rows) {
                if (sized(row2)) {
                    float trailPt = trailPt(cCView, row2);
                    float measureText = cCView.text(17.0f, weight(row2), -1).measureText(row2.title) / pt;
                    if (row2.subtitle != null) {
                        measureText = Math.max(measureText, cCView.text(13.0f, 400, -1).measureText(row2.subtitle) / pt);
                    }
                    float f3 = measureText + textX + RIGHT + trailPt;
                    if (f3 <= MAX_WIDTH) {
                        max = Math.max(f2, f3);
                    } else {
                        max = row2.subtitle == null ? Math.max(f2, Math.min(MAX_WIDTH, (ConnFit.widestWord(cCView, row2.title, 17.0f, weight(row2)) / pt) + textX + RIGHT + trailPt)) : f2;
                    }
                    f2 = max;
                }
            }
            this.curWidthPt = Math.min(f2, MAX_WIDTH);
            for (Row row3 : this.rows) {
                if (sized(row3) && row3.subtitle == null) {
                    this.fitter.fit(cCView, row3.title, 17.0f, 17.0f, weight(row3), (((this.curWidthPt - textX) - RIGHT) - trailPt(cCView, row3)) * pt, true);
                    row3.line1 = this.fitter.line1;
                    row3.line2 = this.fitter.line2;
                }
            }
        }
    }

    private static boolean eq(String str, String str2) {
        return str == null ? str2 == null : str.equals(str2);
    }

    private float heightPt() {
        if (this.fullPt > 0.0f) {
            return this.fullPt;
        }
        return 21.0f;
    }

    @Override // dev.flexy.controlcenter.Panel
    void layout(CCView cCView) {
        this.cc = cCView;
        if (this.built == Integer.MIN_VALUE) {
            if (this.onOpen != null) {
                try {
                    this.onOpen.run();
                } catch (Throwable th) {
                    XLog.e("conn menu open", th);
                }
            }
            rebuild();
        }
        place(cCView, this.target);
        this.to.set(this.target);
        this.toRadius = (this.devices ? DEV_RADIUS : 30.0f) * cCView.pt();
        this.resize.snap(BAR_TIME);
        this.laidOut = true;
    }

    private void place(CCView cCView, RectF rectF) {
        float centerY;
        boolean z;
        float f;
        float f2;
        float pt = cCView.pt();
        RectF contentArea = cCView.contentArea(AREA);
        boolean landscape = cCView.landscape();
        float f3 = this.curWidthPt * pt;
        float heightPt = heightPt() * pt;
        float min = Math.min(heightPt, Math.max(41.0f * pt, landscape ? contentArea.height() : Math.min(contentArea.height(), MAX_H * pt)));
        boolean z2 = this.scroll >= this.maxScroll - 0.5f;
        this.maxScroll = Math.max(0.0f, heightPt - min);
        float sx = cCView.sx(0.0f);
        float sx2 = cCView.sx(cCView.screenWidth() / pt);
        float sy = cCView.sy(0.0f);
        float sy2 = cCView.sy(cCView.screenHeight() / pt);
        float f4 = (sx + sx2) / 2.0f;
        RectF rectF2 = this.from.isEmpty() ? null : this.from;
        float f5 = contentArea.top;
        float f6 = contentArea.bottom;
        if (rectF2 == null || rectF2.width() <= 2.0f) {
            float f7 = f4 - (f3 / 2.0f);
            centerY = (landscape ? contentArea.centerY() : (sy + sy2) / 2.0f) - (min / 2.0f);
            z = HEADER;
            f = f7;
        } else {
            boolean z3 = rectF2.centerX() > BAR_TIME + f4 ? ITEM : HEADER;
            float f8 = z3 ? (rectF2.right + (RIGHT_OVER * pt)) - f3 : rectF2.left;
            float f9 = (rectF2.bottom + (8.0f * pt)) - min;
            float f10 = rectF2.top - (pt * 6.0f);
            if (landscape) {
                if (rectF2.centerY() < contentArea.centerY()) {
                    f2 = f10 + min <= f6 ? f10 : f9;
                } else {
                    if (f9 < f5) {
                        f9 = f10;
                    }
                    f2 = f9;
                }
            } else if (z3) {
                if (f9 < f5) {
                    f9 = f5;
                }
                f2 = f9;
            } else {
                if (f10 + min <= f6) {
                    f9 = f10;
                }
                f2 = f9;
            }
            z = f2 < f10 - 0.5f;
            centerY = f2;
            f = f8;
        }
        float f11 = centerY + min > f6 ? f6 - min : centerY;
        if (f11 >= f5) {
            f5 = f11;
        }
        float max = Math.max(contentArea.left, Math.min(contentArea.right - f3, f));
        rectF.set(max, f5, max + f3, f5 + min);
        this.upward = z;
        if (this.upward && !this.userScrolled && (!this.scrollSet || z2)) {
            this.scroll = this.maxScroll;
        }
        this.scrollSet = true;
        this.scroll = Math.max(0.0f, Math.min(this.maxScroll, this.scroll));
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean step(CCView cCView, float f) {
        boolean z;
        int i = HEADER;
        this.cc = cCView;
        if (this.laidOut && !this.closing && this.built != ConnState.version && !this.finger) {
            rebuild();
            this.start.set(this.to);
            place(cCView, this.target);
            if (!this.target.equals(this.start)) {
                this.resize.snap(0.0f);
                this.resize.animateTo(BAR_TIME, 0.32f, 0.86f);
            }
        }
        boolean z2 = this.resize.step(f) ? ITEM : HEADER;
        if (this.laidOut && this.resize.value != BAR_TIME) {
            float f2 = this.resize.value;
            this.to.set(this.start.left + ((this.target.left - this.start.left) * f2), this.start.top + ((this.target.top - this.start.top) * f2), this.start.right + ((this.target.right - this.start.right) * f2), (f2 * (this.target.bottom - this.start.bottom)) + this.start.bottom);
        } else if (this.laidOut) {
            this.to.set(this.target);
        }
        while (true) {
            z = z2;
            if (i >= this.rows.size()) {
                break;
            }
            Row row = this.rows.get(i);
            if (row.sw == null) {
                z2 = z;
            } else {
                z2 = row.sw.step(f, isOn(row)) ? ITEM : z;
            }
            i += ITEM;
        }
        float max = Math.max(0.0f, Math.min(f, 0.1f));
        if (!this.closing) {
            this.openT += max;
        }
        boolean step = super.step(cCView, f) | z;
        droplet();
        if (this.maxScroll > 0.5f && this.barT < 0.0f && !this.closing && this.morph.value >= 0.9f) {
            this.barT = 0.0f;
        }
        if (this.barT < 0.0f || this.barT >= BAR_TIME) {
            return step;
        }
        this.barT += max;
        return true;
    }

    private void droplet() {
        float max;
        float f;
        float f2;
        float f3 = this.morph.value;
        float width = this.from.width();
        float width2 = this.to.width();
        if (!this.closing) {
            float max2 = Math.max(0.0f, f3);
            f = max2 <= BAR_TIME ? max2 * ((float) Math.sqrt(max2)) : ((max2 - BAR_TIME) * 0.2f) + BAR_TIME;
            float clamp01 = BAR_TIME - ((DROP_SQUEEZE * Style.clamp01(this.openT / DROP_TIME)) * (BAR_TIME - Style.clamp01(f)));
            max = ((width2 - (width * clamp01)) * f) + (width * clamp01);
        } else {
            float clamp012 = BAR_TIME - Style.clamp01(f3);
            max = width + ((width2 - width) * Math.max(0.0f, f3));
            f = BAR_TIME - (clamp012 * clamp012);
        }
        float centerX = this.from.centerX() + (f * (this.to.centerX() - this.from.centerX()));
        float f4 = ((this.to.top - this.from.top) * f3) + this.from.top;
        float f5 = this.from.bottom + (f3 * (this.to.bottom - this.from.bottom));
        float f6 = max < BAR_TIME ? 1.0f : max;
        if (f5 - f4 < BAR_TIME) {
            float f7 = (f5 + f4) / 2.0f;
            f2 = f7 - 0.5f;
            f5 = f7 + 0.5f;
        } else {
            f2 = f4;
        }
        this.rect.set(centerX - (f6 / 2.0f), f2, (f6 / 2.0f) + centerX, f5);
    }

    @Override // dev.flexy.controlcenter.Panel
    void drawContent(Canvas canvas, CCView cCView, float f) {
        float pt = cCView.pt();
        float f2 = this.rect.left - this.to.left;
        float f3 = this.rect.top - this.to.top;
        float f4 = this.maxScroll;
        boolean z = f4 > 0.5f ? ITEM : HEADER;
        int saveLayer = z ? canvas.saveLayer(this.rect, null) : -1;
        int save = canvas.save();
        canvas.translate(f2, f3 - (z ? this.scroll : HEADER));
        cCView.glassTranslate(f2, f3 - (z ? this.scroll : 0.0f));
        try {
            drawRows(canvas, cCView, f, pt);
            cCView.glassTranslateEnd();
            canvas.restoreToCount(save);
            if (saveLayer >= 0) {
                float f5 = 12.0f * pt;
                if (this.scroll > 0.5f) {
                    fadeEdge(canvas, this.rect.top, f5);
                }
                if (this.scroll < f4 - 0.5f) {
                    fadeEdge(canvas, this.rect.bottom, -f5);
                }
                canvas.restoreToCount(saveLayer);
                drawBar(canvas, cCView, f, pt);
            }
        } catch (Throwable th) {
            cCView.glassTranslateEnd();
            throw th;
        }
    }

    private void drawBar(Canvas canvas, CCView cCView, float f, float f2) {
        if (this.barT >= 0.0f && this.barT < BAR_TIME && this.maxScroll > 0.5f) {
            float clamp01 = Style.clamp01(this.barT / 0.1f) * f * Style.clamp01((BAR_TIME - this.barT) / BAR_FADE);
            if (clamp01 > 0.002f) {
                float height = this.to.height();
                float f3 = this.maxScroll + height;
                float min = Math.min(height / 4.0f, this.toRadius * 0.5f);
                float f4 = height - (2.0f * min);
                if (f4 > 0.0f) {
                    float max = Math.max(18.0f * f2, (height * f4) / f3);
                    float f5 = this.rect.top + min + ((f4 - max) * (this.scroll / this.maxScroll));
                    float f6 = this.rect.right - (6.1000004f * f2);
                    this.bar.set(f6, f5, (BAR_W * f2) + f6, Math.min(max, f4) + f5);
                    cCView.fillRoundRect(canvas, this.bar, (BAR_W * f2) / 2.0f, Style.alpha(BAR, clamp01), false);
                }
            }
        }
    }

    private void drawRows(Canvas canvas, CCView cCView, float f, float f2) {
        float f3;
        float f4 = this.to.left;
        float f5 = this.to.right;
        int i = HEADER;
        while (true) {
            int i2 = i;
            if (i2 < this.rows.size()) {
                Row row = this.rows.get(i2);
                float f6 = this.to.top + (row.top * f2);
                float f7 = f6 + (row.height * f2);
                float f8 = (f6 + f7) / 2.0f;
                if (row.kind == SEPARATOR) {
                    canvas.drawRect(f4, f8 - 0.5f, f5, f8 + 0.5f, cCView.flat(Style.alpha(654311423, f)));
                } else {
                    if (row == this.pressed && row.enabled) {
                        float f9 = 6.0f * f2;
                        this.hl.set(f4 + f9, f6 + (BAR_TIME * f2), f5 - f9, f7 - (BAR_TIME * f2));
                        cCView.fillRoundRect(canvas, this.hl, 14.0f * f2, Style.alpha(536870911, f), true);
                    }
                    boolean z = row.kind == 0;
                    boolean z2 = row.kind == INFO;
                    float f10 = f * ((row.enabled || z || z2) ? BAR_TIME : 0.4f);
                    int alpha = Style.alpha(-1, f10);
                    int alpha2 = z2 ? Style.alpha(-1711276033, f10) : alpha;
                    String str = this.devices ? null : row.glyph;
                    String str2 = (!this.devices && str == null && row.checkLeft && row.checked) ? "checkmark" : str;
                    if (str2 != null) {
                        cCView.glyphPx(canvas, str2, f4 + (38.7f * f2), f8, Menu.iconBoxPt(str2) * f2, z2 ? alpha2 : alpha);
                    }
                    float f11 = f5 - (RIGHT * f2);
                    if (row.sw != null) {
                        float f12 = row.enabled ? BAR_TIME : 0.4f;
                        row.sw.layout(f11, f8, f2);
                        row.sw.draw(canvas, cCView, f12 * f);
                        f3 = f11 - ((64.0f * f2) + (10.0f * f2));
                    } else {
                        f3 = f11;
                    }
                    if (row.checkRight || (this.devices && row.checkLeft)) {
                        if (row.checked) {
                            cCView.glyph(canvas, "checkmark", f3 - (8.0f * f2), f8, RIGHT, alpha);
                        }
                        f3 -= 26.0f * f2;
                    }
                    if (row.wifiLevel >= 0) {
                        drawWifiLevel(canvas, cCView, f3 - (9.0f * f2), f8, row.wifiLevel, f10);
                        f3 -= LINE * f2;
                    }
                    if (row.lock) {
                        cCView.glyphPx(canvas, "conn.lock", f3 - (6.5f * f2), f8, 15.0f * f2, alpha);
                        f3 -= 19.0f * f2;
                    }
                    if (row.trailText != null) {
                        TextPaint text = cCView.text(15.0f, 400, Style.alpha(-1711276033, f10));
                        float measureText = text.measureText(row.trailText);
                        canvas.drawText(row.trailText, f3 - measureText, (5.5f * f2) + f8, text);
                        f3 -= (8.0f * f2) + measureText;
                    }
                    float textX = f4 + (textX() * f2);
                    float f13 = f3 - textX;
                    int i3 = z ? 600 : 400;
                    if (this.devices && row.subtitle != null) {
                        cCView.drawText(canvas, row.title, textX, f8 - (DEV_TITLE_UP * f2), 17.0f, 400, alpha2, f13, true);
                        cCView.drawText(canvas, row.subtitle, textX, f8 + (DEV_SUB_DOWN * f2), 13.0f, 400, Style.alpha(DEV_SUB, f10), f13, true);
                    } else if (row.subtitle != null) {
                        cCView.drawText(canvas, row.title, textX, f8 - (2.0f * f2), 17.0f, 400, alpha2, f13, true);
                        cCView.drawText(canvas, row.subtitle, textX, f8 + (15.0f * f2), 13.0f, 400, Style.alpha(-1711276033, f10), f13, true);
                    } else if (row.line2 != null) {
                        float f14 = 11.0f * f2;
                        cCView.drawText(canvas, row.line1, textX, ((6.0f * f2) + f8) - f14, 17.0f, i3, alpha2, f13, true);
                        cCView.drawText(canvas, row.line2, textX, (6.0f * f2) + f8 + f14, 17.0f, i3, alpha2, f13, true);
                    } else {
                        cCView.drawText(canvas, row.line1 != null ? row.line1 : row.title, textX, f8 + (6.0f * f2), 17.0f, i3, alpha2, f13, true);
                    }
                    if (z) {
                        canvas.drawRect(f4, f7 - 0.5f, f5, f7 + 0.5f, cCView.flat(Style.alpha(654311423, f)));
                    }
                }
                i = i2 + ITEM;
            } else {
                return;
            }
        }
    }

    private void fadeEdge(Canvas canvas, float f, float f2) {
        FADE_MATRIX.setScale(BAR_TIME, f2);
        FADE_MATRIX.postTranslate(0.0f, f);
        FADE_SHADER.setLocalMatrix(FADE_MATRIX);
        FADE_PAINT.setShader(FADE_SHADER);
        canvas.drawRect(this.rect.left, Math.min(f, f + f2), this.rect.right, Math.max(f, f + f2), FADE_PAINT);
    }

    private static boolean isOn(Row row) {
        try {
            if (row.switchOn != null) {
                return row.switchOn.get();
            }
            return false;
        } catch (Throwable th) {
            return false;
        }
    }

    static void drawWifiLevel(Canvas canvas, CCView cCView, float f, float f2, int i, float f3) {
        float pt = 19.0f * cCView.pt();
        if (i >= INFO) {
            cCView.glyphPx(canvas, "conn.wifi", f, f2, pt, Style.alpha(-1, f3));
        } else {
            cCView.glyphPx(canvas, "conn.wifi", f, f2, pt, Style.alpha(-1, 0.3f * f3));
            cCView.glyphPx(canvas, i >= SEPARATOR ? "wifi.2" : "wifi.1", f, f2, pt, Style.alpha(-1, f3));
        }
    }

    private Row rowAt(float f, float f2) {
        if (this.cc == null || !this.rect.contains(f, f2)) {
            return null;
        }
        float pt = this.cc.pt();
        float f3 = (f2 - this.rect.top) + (this.maxScroll > 0.5f ? this.scroll : 0.0f);
        int i = HEADER;
        while (true) {
            int i2 = i;
            if (i2 >= this.rows.size()) {
                return null;
            }
            Row row = this.rows.get(i2);
            if (row.enabled) {
                float f4 = row.top * pt;
                if (f3 >= f4 && f3 < f4 + (row.height * pt)) {
                    return row;
                }
            }
            i = i2 + ITEM;
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    void onTouch(CCView cCView, MotionEvent motionEvent, float f, float f2) {
        this.cc = cCView;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.touchInside = true;
            this.scrolling = false;
            this.touchY = f2;
            this.touchScroll = this.scroll;
            if (this.slop < 0) {
                try {
                    this.slop = ViewConfiguration.get(cCView.getContext()).getScaledTouchSlop();
                } catch (Throwable th) {
                    this.slop = Math.round(8.0f * cCView.pt());
                }
            }
        }
        if (!switchTouch(cCView, actionMasked, f, f2)) {
            if (actionMasked == SEPARATOR && this.touchInside) {
                float f3 = this.maxScroll;
                if (f3 > 0.5f) {
                    if (!this.scrolling && Math.abs(f2 - this.touchY) > this.slop) {
                        this.scrolling = true;
                        this.pressed = null;
                    }
                    if (this.scrolling) {
                        this.finger = true;
                        this.userScrolled = true;
                        this.scroll = Math.max(0.0f, Math.min(f3, this.touchScroll - (f2 - this.touchY)));
                        this.barT = 0.15f;
                        cCView.invalidate();
                        return;
                    }
                }
            }
            if (actionMasked == ITEM || actionMasked == INFO) {
                boolean z = this.scrolling;
                this.touchInside = false;
                this.scrolling = false;
                if (z) {
                    this.pressed = null;
                    this.finger = false;
                    cCView.invalidate();
                    return;
                }
            }
            switch (actionMasked) {
                case HEADER /* 0 */:
                case SEPARATOR /* 2 */:
                    this.finger = true;
                    Row rowAt = rowAt(f, f2);
                    if (rowAt != this.pressed) {
                        this.pressed = rowAt;
                        if (rowAt != null && motionEvent.getActionMasked() == SEPARATOR) {
                            cCView.haptic(4);
                        }
                        cCView.invalidate();
                        break;
                    }
                    break;
                case ITEM /* 1 */:
                    Row row = this.pressed;
                    this.pressed = null;
                    this.finger = false;
                    if (row != null && row.action != null && row.enabled) {
                        run(cCView, row);
                    }
                    cCView.invalidate();
                    break;
                case INFO /* 3 */:
                    this.pressed = null;
                    this.finger = false;
                    cCView.invalidate();
                    break;
            }
        }
    }

    private boolean switchTouch(CCView cCView, int i, float f, float f2) {
        float f3 = f - (this.rect.left - this.to.left);
        float f4 = (this.maxScroll > 0.5f ? this.scroll : 0.0f) + (f2 - (this.rect.top - this.to.top));
        if (i == 0) {
            this.swDown = null;
            Row rowAt = rowAt(f, f2);
            if (rowAt == null || rowAt.sw == null || !rowAt.enabled || !rowAt.sw.hit(f3, f4)) {
                return false;
            }
            this.swDown = rowAt;
            this.pressed = null;
            this.finger = true;
            rowAt.sw.down(f3);
            cCView.invalidate();
            return true;
        }
        Row row = this.swDown;
        if (row == null) {
            return false;
        }
        switch (i) {
            case ITEM /* 1 */:
                this.swDown = null;
                this.finger = false;
                this.touchInside = false;
                int up = row.sw.up(isOn(row), row.sw.hit(f3, f4));
                if (up >= 0) {
                    if ((up == ITEM ? ITEM : false) != isOn(row) && row.action != null) {
                        try {
                            row.action.run();
                        } catch (Throwable th) {
                            XLog.e("conn menu " + row.title, th);
                        }
                        ControlCenter.refreshAll();
                        break;
                    }
                }
                break;
            case SEPARATOR /* 2 */:
                row.sw.move(f3, this.slop > 0 ? this.slop : 8.0f * cCView.pt());
                break;
            case INFO /* 3 */:
                this.swDown = null;
                this.finger = false;
                this.touchInside = false;
                row.sw.cancel(isOn(row));
                break;
        }
        cCView.invalidate();
        return true;
    }

    private void run(CCView cCView, Row row) {
        if (!row.stays) {
            close(cCView);
        }
        if (row.sw != null) {
            row.sw.flip(!isOn(row));
        }
        try {
            row.action.run();
        } catch (Throwable th) {
            XLog.e("conn menu " + row.title, th);
        }
        ControlCenter.refreshAll();
    }

    @Override // dev.flexy.controlcenter.Panel
    void onClosed(CCView cCView) {
        this.finger = false;
        this.swDown = null;
        this.pressed = null;
        this.touchInside = false;
        this.scrolling = false;
        if (this.onDismiss != null) {
            try {
                this.onDismiss.run();
            } catch (Throwable th) {
                XLog.e("conn menu dismiss", th);
            }
        }
        if (this.onGone != null) {
            try {
                this.onGone.run();
            } catch (Throwable th2) {
                XLog.e("conn menu gone", th2);
            }
        }
    }
}
