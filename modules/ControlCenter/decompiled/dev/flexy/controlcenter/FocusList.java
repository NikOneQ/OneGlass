package dev.flexy.controlcenter;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import dev.flexy.controlcenter.FocusModes;
import dev.flexy.controlcenter.Glass;
import java.util.ArrayList;
import java.util.Calendar;

/* loaded from: classes.dex */
final class FocusList extends Panel {
    static final int BAND = 469762048;
    static final float BOTTOM_MAX = 721.0f;
    static final float CAPTION_BASE = 804.4f;
    static final float CAPTION_PT = 12.0f;
    static final float CARD_DOTS_D = 30.0f;
    static final float CARD_DOTS_X = 34.7f;
    static final float CARD_GLYPH_X = 35.7f;
    static final float CARD_R = 34.0f;
    static final float CARD_W = 306.0f;
    static final float CARD_X = 43.0f;
    static final float CLOSE_DAMPING = 1.0f;
    static final float CLOSE_GONE = 0.5f;
    static final float CLOSE_RESPONSE = 0.22f;
    static final int DOTS_FILL = 1308622847;
    static final int DOTS_ON = 1493172224;
    static final float DOTS_X = 36.7f;
    static final float DOT_D = 3.9f;
    static final float DOT_GAP = 7.6f;
    static final int EVENT_LINE = -1711276033;
    static final float EVENT_PT = 15.0f;
    static final float FOOTER = 48.0f;
    static String FOR_HOUR = null;
    static final float GLYPH_BOX = 22.0f;
    static final float GLYPH_X = 36.7f;
    static final float HEADER = 70.0f;
    static final float LAND_CAPTION_BELOW = 5.5f;
    static final float LAND_CAPTION_DY = 43.0f;
    static final float LAND_PLUS_GAP = 24.0f;
    static final float LAND_TAIL = 98.1f;
    private static final Glass.Look LOOK_ON = onLook();
    static final float MASK_PT = 19.0f;
    static String NEW_MODE = null;
    static final float ON_FROM = 0.7f;
    static final float ON_FROM_CLOSE = 0.5f;
    static final float OPEN_DAMPING = 0.82f;
    static final float OPEN_RESPONSE = 0.32f;
    static final float OPTION = 43.5f;
    static final float OPTION_PT = 17.0f;
    static final float OPTION_X = 24.7f;
    private static final int O_DAYPART = 1;
    private static final int O_EVENT = 2;
    private static final int O_HOUR = 0;
    static final float PITCH = 86.4f;
    static final float PLUS_BOX = 22.5f;
    static final float PLUS_CX = 196.5f;
    static final float PLUS_CY = 760.2f;
    static final float PLUS_D = 51.2f;
    static final float REST_GONE_AT = 0.6f;
    static final float ROW_DAMPING = 0.77f;
    static final float ROW_DELAY = 0.057f;
    static final float ROW_FADE_FROM = 0.45f;
    static final float ROW_H = 74.4f;
    static final int ROW_ON_FILL = -150994945;
    static final float ROW_RESPONSE = 0.57f;
    static final float ROW_STAGGER = 0.026f;
    static final float ROW_W = 308.4f;
    static final float ROW_X = 42.3f;
    static final float SETTINGS_PT = 15.0f;
    static final float SOURCE_OUT = 0.5f;
    static final float SOURCE_RETURN = 0.6f;
    static final float STACK_DY = 1.9f;
    static final float SUB1_BASE = 12.2f;
    static final float SUB_PT = 12.0f;
    static final int SUB_WHITE = -1275068417;
    static final float TEXT_SIDE = 56.0f;
    static final float TITLE_PT = 15.0f;
    static final float TOP_MIN = 52.0f;
    static final float TWO_SUB1_BASE = 7.3f;
    static final float TWO_SUB2_BASE = 18.6f;
    static final float TWO_TITLE_BASE = -6.7f;
    private static final int T_CARD_BODY = 8;
    private static final int T_CARD_DOTS = 5;
    private static final int T_DOTS = 2;
    private static final int T_HEADER = 4;
    private static final int T_NONE = 0;
    private static final int T_OPTION = 6;
    private static final int T_PLUS = 3;
    private static final int T_ROW = 1;
    private static final int T_SETTINGS = 7;
    static String UNTIL_EVENING;
    static String UNTIL_EVENT;
    static String UNTIL_MORNING;
    static String UNTIL_TOMORROW;
    private final RectF area;
    private int boundVersion;
    private int cardIndex;
    private boolean cardOpen;
    private final Glass.Spring cardT;
    private final Path clip;
    private final RectF clipOf;
    private float clipRad;
    private boolean collapsed;
    private int downKind;
    private float downX;
    private float downY;
    private long eventEnd;
    private int hitIndex;
    private Row hitRow;
    private final RectF hl;
    private boolean land;
    private float lastX;
    private float lastY;
    private float listScroll;
    private final Paint maskPaint;
    private final RectF maskRect;
    private float maxScroll;
    private float maxScrollCard;
    private float maxScrollList;
    private boolean moved;
    private float openClock;
    private int optCount;
    private final int[] optKind;
    private final String[] optLine;
    private final String[] optText;
    private boolean placedOnce;
    private final RectF plus;
    private float plusCX;
    private float plusCardY;
    private float plusListY;
    private float plusNowX;
    private float plusNowY;
    private final Glass.Press plusPress;
    private final Glass.Spring plusQ;
    private final RectF plusShape;
    private boolean plusStarted;
    private float plusVis;
    private int pressIndex;
    private int pressKind;
    private Row pressRow;
    private float regionBottom;
    private float regionTop;
    private final ArrayList<Row> rows;
    private final Glass.Spring scroll;
    private float scrollStart;
    private boolean scrolling;
    private boolean seenDown;
    private float slop;
    private boolean sourceFailed;
    private final RectF tmp;
    private final float[] xf;

    static {
        loadText();
    }

    private static Glass.Look onLook() {
        Glass.Look copy = CCView.LOOK_SELECTED.copy();
        copy.surface = ROW_ON_FILL;
        return copy;
    }

    static void loadText() {
        NEW_MODE = Lang.t("Новое фокусирование", "New Focus");
        FOR_HOUR = Lang.t("На 1 час", "For 1 hour");
        UNTIL_EVENING = Lang.t("До вечера", "Until this evening");
        UNTIL_MORNING = Lang.t("До утра", "Until this morning");
        UNTIL_TOMORROW = Lang.t("До завтрашнего утра", "Until tomorrow morning");
        UNTIL_EVENT = Lang.t("До окончания события", "Until the end of this event");
    }

    private static final class Row {
        final RectF card;
        float drawContent;
        float drawGlass;
        final RectF list;
        final Glass.Look look;
        FocusModes.Mode mode;
        final RectF now;
        float onT;
        final Glass.Press press;
        final Glass.Spring q;
        final RectF shape;
        final RectF slot;
        boolean started;
        String sub1;
        String sub2;
        String subOf;
        String title;
        String titleOf;
        float vis;

        private Row() {
            this.list = new RectF();
            this.card = new RectF();
            this.now = new RectF();
            this.shape = new RectF();
            this.press = new Glass.Press();
            this.look = new Glass.Look();
            this.onT = -1.0f;
            this.vis = FocusList.CLOSE_DAMPING;
            this.q = new Glass.Spring(FocusList.ROW_DAMPING, Style.stiffness(FocusList.ROW_RESPONSE), 0.001f);
            this.slot = new RectF();
            this.title = "";
            this.sub1 = "";
        }
    }

    FocusList() {
        super(1);
        this.rows = new ArrayList<>();
        this.boundVersion = Integer.MIN_VALUE;
        this.maskPaint = new Paint(T_PLUS);
        this.maskRect = new RectF();
        this.plus = new RectF();
        this.plusShape = new RectF();
        this.plusPress = new Glass.Press();
        this.plusQ = new Glass.Spring(ROW_DAMPING, Style.stiffness(ROW_RESPONSE), 0.001f);
        this.cardT = new Glass.Spring(OPEN_DAMPING, Style.stiffness(0.38f), 0.001f);
        this.cardIndex = -1;
        this.optText = new String[T_PLUS];
        this.optLine = new String[T_PLUS];
        this.optKind = new int[T_PLUS];
        this.scroll = new Glass.Spring(0.9f, Style.stiffness(ROW_FADE_FROM), 0.5f);
        this.plusVis = CLOSE_DAMPING;
        this.area = new RectF();
        this.clip = new Path();
        this.clipOf = new RectF();
        this.clipRad = -1.0f;
        this.slop = LAND_PLUS_GAP;
        this.pressIndex = -1;
        this.xf = new float[T_HEADER];
        this.tmp = new RectF();
        this.hl = new RectF();
        this.look = CCView.LOOK_MODULE;
        this.continuous = false;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // dev.flexy.controlcenter.Panel
    public FocusList from(CCView cCView, Module module) {
        super.from(cCView, module);
        return this;
    }

    FocusList show(CCView cCView) {
        cCView.open(this);
        return this;
    }

    @Override // dev.flexy.controlcenter.Panel
    void layout(CCView cCView) {
        try {
            this.slop = ViewConfiguration.get(cCView.getContext()).getScaledTouchSlop();
        } catch (Throwable th) {
        }
        bind(cCView);
        place(cCView);
    }

    private void bind(CCView cCView) {
        Row row;
        FocusModes.Snapshot now = FocusModes.now();
        this.boundVersion = FocusModes.version();
        String str = (this.cardIndex < 0 || this.cardIndex >= this.rows.size()) ? null : this.rows.get(this.cardIndex).mode.id;
        ArrayList arrayList = new ArrayList(this.rows);
        this.rows.clear();
        int i = -1;
        for (int i2 = 0; i2 < now.modes.length; i2++) {
            FocusModes.Mode mode = now.modes[i2];
            int i3 = 0;
            while (true) {
                if (i3 >= arrayList.size()) {
                    row = null;
                    break;
                }
                row = (Row) arrayList.get(i3);
                if (row.mode == null || !row.mode.id.equals(mode.id)) {
                    i3++;
                } else {
                    arrayList.remove(i3);
                    break;
                }
            }
            if (row == null) {
                row = new Row();
            }
            row.mode = mode;
            if (mode.id.equals(str)) {
                i = this.rows.size();
            }
            fit(cCView, row);
            this.rows.add(row);
        }
        if (str != null) {
            if (i < 0 || !this.rows.get(i).mode.hasOptions()) {
                this.cardIndex = -1;
                this.cardOpen = false;
                this.cardT.snap(0.0f);
            } else {
                this.cardIndex = i;
            }
        }
        if (this.pressRow != null && !this.rows.contains(this.pressRow)) {
            this.pressRow = null;
            this.pressKind = 0;
        }
    }

    private static void fit(CCView cCView, Row row) {
        int i = -1;
        float pt = 196.4f * cCView.pt();
        String str = row.mode.name != null ? row.mode.name : "";
        if (!str.equals(row.titleOf)) {
            row.titleOf = str;
            row.title = TextUtils.ellipsize(str, cCView.text(15.0f, 600, -1), pt, TextUtils.TruncateAt.END).toString();
        }
        String subtitle = row.mode.subtitle();
        if (subtitle == null) {
            subtitle = "";
        }
        if (!subtitle.equals(row.subOf)) {
            row.subOf = subtitle;
            TextPaint text = cCView.text(12.0f, 400, -1);
            row.sub2 = null;
            if (text.measureText(subtitle) <= pt) {
                row.sub1 = subtitle;
                return;
            }
            float f = Float.MAX_VALUE;
            int indexOf = subtitle.indexOf(32);
            while (indexOf > 0) {
                float measureText = text.measureText(subtitle, 0, indexOf);
                float measureText2 = text.measureText(subtitle, indexOf + 1, subtitle.length());
                if (measureText > pt) {
                    break;
                }
                float max = Math.max(measureText, measureText2);
                if (max < f) {
                    i = indexOf;
                } else {
                    max = f;
                }
                indexOf = subtitle.indexOf(32, indexOf + 1);
                f = max;
            }
            if (i < 0) {
                row.sub1 = TextUtils.ellipsize(subtitle, text, pt, TextUtils.TruncateAt.END).toString();
            } else {
                row.sub1 = subtitle.substring(0, i);
                row.sub2 = TextUtils.ellipsize(subtitle.substring(i + 1), text, pt, TextUtils.TruncateAt.END).toString();
            }
        }
    }

    private void place(CCView cCView) {
        float f;
        float f2;
        float pt = cCView.pt();
        int size = this.rows.size();
        this.land = cCView.landscape();
        if (!this.land) {
            this.plusVis = CLOSE_DAMPING;
        }
        if (size != 0) {
            if (this.land) {
                placeLand(cCView);
                return;
            }
            this.placedOnce = true;
            float screenHeight = cCView.screenHeight() / pt;
            float f3 = (size * PITCH) - 12.0f;
            if (f3 <= 669.0f) {
                f = Math.max(TOP_MIN, Math.min(((screenHeight - f3) / 2.0f) + STACK_DY, BOTTOM_MAX - f3));
            } else {
                f = 52.0f;
            }
            this.maxScrollList = Math.max(0.0f, f3 - 669.0f) * pt;
            this.maxScrollCard = 0.0f;
            for (int i = 0; i < size; i++) {
                float f4 = f + (PITCH * i);
                this.rows.get(i).list.set(cCView.sx(ROW_X), cCView.sy(f4), cCView.sx(350.69998f), cCView.sy(f4 + ROW_H));
            }
            if (this.cardIndex >= 0 && this.cardIndex < size) {
                float cardHeight = cardHeight();
                this.maxScrollCard = Math.max(0.0f, (((size - 1) * PITCH) + cardHeight) - 669.0f) * pt;
                float f5 = TOP_MIN;
                int i2 = 0;
                while (i2 < size) {
                    Row row = this.rows.get(i2);
                    if (i2 == this.cardIndex) {
                        row.card.set(cCView.sx(43.0f), cCView.sy(f5), cCView.sx(349.0f), cCView.sy(f5 + cardHeight));
                        f2 = 12.0f + cardHeight;
                    } else {
                        row.card.set(cCView.sx(ROW_X), cCView.sy(f5), cCView.sx(350.69998f), cCView.sy(ROW_H + f5));
                        f2 = PITCH;
                    }
                    i2++;
                    f5 = f2 + f5;
                }
            } else {
                for (int i3 = 0; i3 < size; i3++) {
                    this.rows.get(i3).card.set(this.rows.get(i3).list);
                }
            }
            this.maxScroll = (!this.cardOpen || this.cardIndex < 0) ? this.maxScrollList : this.maxScrollCard;
            this.plus.set(cCView.sx(PLUS_CX - 25.6f), cCView.sy(PLUS_CY - 25.6f), cCView.sx(PLUS_CX + 25.6f), cCView.sy(25.6f + PLUS_CY));
            this.to.set(this.rows.get(0).list.left, this.rows.get(0).list.top, this.rows.get(0).list.right, this.rows.get(size - 1).list.bottom);
            this.toRadius = 37.2f * pt;
            if (this.scroll.target > this.maxScroll || this.scroll.target < 0.0f) {
                this.scroll.animateTo(Math.max(0.0f, Math.min(this.maxScroll, this.scroll.target)), ROW_FADE_FROM, 0.9f);
            }
        }
    }

    private void placeLand(CCView cCView) {
        float f;
        float pt = cCView.pt();
        int size = this.rows.size();
        RectF contentArea = cCView.contentArea(this.area);
        this.regionTop = contentArea.top;
        this.regionBottom = contentArea.bottom;
        float max = Math.max(CLOSE_DAMPING, this.regionBottom - this.regionTop);
        float sx = cCView.sx((cCView.screenWidth() / pt) / 2.0f);
        float f2 = sx - (154.2f * pt);
        float f3 = sx + (154.2f * pt);
        float f4 = ROW_H * pt;
        float f5 = PITCH * pt;
        float f6 = 12.0f * pt;
        float f7 = LAND_TAIL * pt;
        float f8 = (size * f5) - f6;
        float f9 = f8 + f7;
        float f10 = f9 <= max ? this.regionTop + ((max - f9) / 2.0f) : this.regionTop;
        this.maxScrollList = Math.max(0.0f, f9 - max);
        this.maxScrollCard = 0.0f;
        for (int i = 0; i < size; i++) {
            float f11 = f10 + (i * f5);
            this.rows.get(i).list.set(f2, f11, f3, f11 + f4);
        }
        this.plusCX = sx;
        this.plusListY = f10 + f8 + (49.6f * pt);
        if (this.cardIndex >= 0 && this.cardIndex < size) {
            float cardHeight = cardHeight() * pt;
            float f12 = ((size - 1) * f5) + cardHeight + f7;
            this.maxScrollCard = Math.max(0.0f, f12 - max);
            float f13 = f12 <= max ? ((max - f12) / 2.0f) + this.regionTop : this.regionTop;
            float f14 = sx - (153.0f * pt);
            float f15 = sx + (153.0f * pt);
            int i2 = 0;
            float f16 = f13;
            while (i2 < size) {
                Row row = this.rows.get(i2);
                if (i2 == this.cardIndex) {
                    row.card.set(f14, f16, f15, f16 + cardHeight);
                    f = cardHeight + f6 + f16;
                } else {
                    row.card.set(f2, f16, f3, f16 + f4);
                    f = f16 + f5;
                }
                i2++;
                f16 = f;
            }
            this.plusCardY = (f16 - f6) + (49.6f * pt);
        } else {
            for (int i3 = 0; i3 < size; i3++) {
                this.rows.get(i3).card.set(this.rows.get(i3).list);
            }
            this.plusCardY = this.plusListY;
        }
        this.maxScroll = (!this.cardOpen || this.cardIndex < 0) ? this.maxScrollList : this.maxScrollCard;
        placePlus(cCView, this.cardT.value, this.scroll.value);
        this.to.set(this.rows.get(0).list.left, this.rows.get(0).list.top, this.rows.get(0).list.right, this.rows.get(size - 1).list.bottom);
        this.toRadius = 37.2f * pt;
        if (!this.placedOnce) {
            this.placedOnce = true;
            this.scroll.snap(activeScroll(cCView));
        } else if (this.scroll.target > this.maxScroll || this.scroll.target < 0.0f) {
            this.scroll.animateTo(Math.max(0.0f, Math.min(this.maxScroll, this.scroll.target)), ROW_FADE_FROM, 0.9f);
        }
    }

    private void placePlus(CCView cCView, float f, float f2) {
        float pt = cCView.pt();
        float mix = mix(this.plusListY, this.plusCardY, f) - f2;
        float f3 = 25.6f * pt;
        this.plus.set(this.plusCX - f3, mix - f3, this.plusCX + f3, mix + f3);
        float f4 = mix - f3;
        float f5 = (pt * 48.5f) + mix;
        this.plusVis = Style.clamp01(CLOSE_DAMPING - (Math.max(this.regionTop - f4, f5 - this.regionBottom) / Math.max(CLOSE_DAMPING, f5 - f4)));
    }

    private float activeScroll(CCView cCView) {
        if (this.maxScrollList <= 0.0f) {
            return 0.0f;
        }
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 >= this.rows.size()) {
                return 0.0f;
            }
            Row row = this.rows.get(i2);
            if (!row.mode.active) {
                i = i2 + 1;
            } else {
                return Math.max(0.0f, Math.min(this.maxScrollList, (row.list.bottom + (12.0f * cCView.pt())) - (this.land ? this.regionBottom : cCView.sy(BOTTOM_MAX))));
            }
        }
    }

    private float cardScroll(CCView cCView, int i) {
        float pt = cCView.pt();
        if (this.land) {
            RectF rectF = this.rows.get(i).card;
            return Math.max(0.0f, Math.min(Math.min(rectF.bottom - this.regionBottom, rectF.top - this.regionTop), this.maxScrollCard));
        }
        return Math.max(0.0f, Math.min(Math.min((((TOP_MIN + (i * PITCH)) + cardHeight()) - BOTTOM_MAX) * pt, pt * i * PITCH), this.maxScrollCard));
    }

    @Override // dev.flexy.controlcenter.Panel
    void onOrientationChanged(CCView cCView) {
        release();
        if (!this.rows.isEmpty()) {
            if (this.cardOpen && this.cardIndex >= 0 && this.cardIndex < this.rows.size()) {
                this.listScroll = activeScroll(cCView);
                this.maxScroll = this.maxScrollCard;
                this.scroll.snap(cardScroll(cCView, this.cardIndex));
            } else {
                this.maxScroll = this.maxScrollList;
                this.scroll.snap(activeScroll(cCView));
            }
            if (this.land) {
                placePlus(cCView, this.cardT.value, this.scroll.value);
            }
            cCView.invalidate();
        }
    }

    private float cardHeight() {
        return HEADER + (this.optCount * OPTION) + FOOTER;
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
    float closeResponse() {
        return CLOSE_RESPONSE;
    }

    @Override // dev.flexy.controlcenter.Panel
    float closeDamping() {
        return CLOSE_DAMPING;
    }

    @Override // dev.flexy.controlcenter.Panel
    float restGone() {
        float clamp01 = Style.clamp01(this.morph.value);
        return this.closing ? clamp01 : Style.clamp01(clamp01 / 0.6f);
    }

    @Override // dev.flexy.controlcenter.Panel
    float sourceReturn() {
        return 0.6f;
    }

    private static float rowDelay(int i) {
        return ROW_DELAY + (ROW_STAGGER * Math.max(0, i - 1));
    }

    private static float rowAlpha(float f) {
        return Style.clamp01((f - ROW_FADE_FROM) / 0.55f);
    }

    private boolean stepRows(float f) {
        if (this.closing) {
            return false;
        }
        this.openClock += f;
        int lead = lead();
        boolean z = false;
        for (int i = 0; i < this.rows.size(); i++) {
            Row row = this.rows.get(i);
            if (!row.started) {
                if (i == lead) {
                    row.started = true;
                    row.q.snap(CLOSE_DAMPING);
                } else if (this.openClock >= rowDelay(Math.abs(i - lead))) {
                    row.started = true;
                    row.q.animateTo(CLOSE_DAMPING, ROW_RESPONSE, ROW_DAMPING);
                } else {
                    z = true;
                }
            }
            z |= row.q.step(f);
        }
        if (!this.plusStarted) {
            if (this.openClock >= rowDelay(1)) {
                this.plusStarted = true;
                this.plusQ.animateTo(CLOSE_DAMPING, ROW_RESPONSE, ROW_DAMPING);
            } else {
                z = true;
            }
        }
        return this.plusQ.step(f) | z;
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean step(CCView cCView, float f) {
        if (FocusModes.version() != this.boundVersion) {
            bind(cCView);
            place(cCView);
        }
        boolean step = super.step(cCView, f) | stepRows(f) | this.cardT.step(f);
        if (!this.cardOpen && this.cardIndex >= 0 && this.cardT.settled()) {
            this.cardIndex = -1;
            place(cCView);
        }
        boolean step2 = step | this.scroll.step(f);
        long nanoTime = System.nanoTime();
        boolean step3 = step2 | this.plusPress.step(nanoTime);
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 < this.rows.size()) {
                Row row = this.rows.get(i2);
                boolean step4 = row.press.step(nanoTime) | step3;
                float f2 = row.mode.active ? CLOSE_DAMPING : 0.0f;
                if (row.onT < 0.0f) {
                    row.onT = f2;
                    step3 = step4;
                } else if (row.onT != f2) {
                    float f3 = f / 0.18f;
                    row.onT = row.onT < f2 ? Math.min(f2, f3 + row.onT) : Math.max(f2, row.onT - f3);
                    step3 = true;
                } else {
                    step3 = step4;
                }
                i = i2 + 1;
            } else {
                return step3;
            }
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean contains(float f, float f2) {
        return true;
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean onBack(CCView cCView) {
        if (!this.cardOpen) {
            return false;
        }
        closeCard();
        cCView.invalidate();
        return true;
    }

    @Override // dev.flexy.controlcenter.Panel
    void onClosed(CCView cCView) {
        release();
        this.cardOpen = false;
    }

    private void openCard(CCView cCView, int i) {
        if (i >= 0 && i < this.rows.size() && this.rows.get(i).mode.hasOptions()) {
            options();
            if (this.cardIndex < 0) {
                this.listScroll = this.scroll.target;
            }
            this.cardIndex = i;
            this.cardOpen = true;
            this.cardT.animateTo(CLOSE_DAMPING, 0.38f, OPEN_DAMPING);
            place(cCView);
            this.scroll.animateTo(cardScroll(cCView, i), 0.38f, OPEN_DAMPING);
            cCView.invalidate();
        }
    }

    private void closeCard() {
        if (this.cardOpen) {
            this.cardOpen = false;
            this.maxScroll = this.maxScrollList;
            this.scroll.animateTo(Math.max(0.0f, Math.min(this.maxScrollList, this.listScroll)), 0.3f, CLOSE_DAMPING);
            this.cardT.animateTo(0.0f, 0.3f, CLOSE_DAMPING);
        }
    }

    private void options() {
        String str;
        long currentTimeMillis = System.currentTimeMillis();
        this.optCount = 0;
        option(FOR_HOUR, null, 0);
        int i = Calendar.getInstance().get(11);
        if (i < T_CARD_BODY) {
            str = UNTIL_MORNING;
        } else {
            str = i < 19 ? UNTIL_EVENING : UNTIL_TOMORROW;
        }
        option(str, null, 1);
        FocusModes.Event event = FocusModes.event();
        if (event != null && event.end > currentTimeMillis + 60000) {
            this.eventEnd = event.end;
            String str2 = event.line;
            if (FocusModes.secure() && CCHost.lockScreenUp()) {
                str2 = null;
            }
            option(UNTIL_EVENT, str2, 2);
        }
    }

    private void option(String str, String str2, int i) {
        if (this.optCount < this.optText.length) {
            this.optText[this.optCount] = str;
            this.optLine[this.optCount] = str2;
            this.optKind[this.optCount] = i;
            this.optCount++;
        }
    }

    private long optionEnd(int i) {
        long currentTimeMillis = System.currentTimeMillis();
        switch (i) {
            case 0:
                return 3600000 + currentTimeMillis;
            case 1:
                Calendar calendar = Calendar.getInstance();
                calendar.setTimeInMillis(currentTimeMillis);
                int i2 = calendar.get(11);
                calendar.set(12, 0);
                calendar.set(13, 0);
                calendar.set(14, 0);
                if (i2 < T_CARD_BODY) {
                    calendar.set(11, T_CARD_BODY);
                } else if (i2 < 19) {
                    calendar.set(11, 19);
                } else {
                    calendar.add(T_OPTION, 1);
                    calendar.set(11, T_CARD_BODY);
                }
                return calendar.getTimeInMillis();
            case 2:
                if (this.eventEnd > currentTimeMillis + 60000) {
                    return this.eventEnd;
                }
                return 0L;
            default:
                return 0L;
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    void draw(Canvas canvas, CCView cCView, float f) {
        float rowAlpha;
        int size = this.rows.size();
        if (size != 0) {
            float f2 = this.morph.value;
            float clamp01 = Style.clamp01(f2);
            float contentAlpha = contentAlpha() * f;
            float f3 = this.cardT.value;
            float f4 = this.scroll.value;
            int lead = lead();
            float pt = cCView.pt();
            float sy = this.land ? this.regionTop : cCView.sy(TOP_MIN);
            float sy2 = this.land ? this.regionBottom : cCView.sy(BOTTOM_MAX);
            int i = lead >= size ? 0 : lead;
            for (int i2 = 0; i2 < size; i2++) {
                Row row = this.rows.get(i2);
                float mix = mix(row.list.top, row.card.top, f3) - f4;
                float mix2 = mix(row.list.bottom, row.card.bottom, f3) - f4;
                row.slot.set(mix(row.list.left, row.card.left, f3), mix, mix(row.list.right, row.card.right, f3), mix2);
                row.vis = Style.clamp01(CLOSE_DAMPING - (Math.max(sy - mix, mix2 - sy2) / Math.max(ROW_H * pt, mix2 - mix)));
            }
            Row row2 = this.rows.get(i);
            RectF rectF = row2.slot;
            row2.now.set(mix(this.from.left, rectF.left, f2), mix(this.from.top, rectF.top, f2), mix(this.from.right, rectF.right, f2), mix(this.from.bottom, rectF.bottom, f2));
            row2.drawGlass = (this.closing ? Style.clamp01(clamp01 / 0.6f) : CLOSE_DAMPING) * f * row2.vis;
            row2.drawContent = row2.vis * contentAlpha;
            float clamp012 = this.closing ? Style.clamp01((clamp01 - 0.5f) / 0.5f) : CLOSE_DAMPING;
            for (int i3 = 0; i3 < size; i3++) {
                if (i3 != i) {
                    Row row3 = this.rows.get(i3);
                    RectF rectF2 = row3.slot;
                    float f5 = row3.q.value;
                    float fromWidth = fromWidth(rectF2);
                    if (!this.closing) {
                        float mix3 = mix(rectF.top, rectF2.top, f5);
                        row3.now.set(rectF2.left, mix3, mix(fromWidth, rectF2.width(), Style.clamp01(f5)) + rectF2.left, rectF2.height() + mix3);
                        rowAlpha = rowAlpha(f5);
                    } else {
                        float clamp013 = Style.clamp01(f5) * clamp01;
                        float f6 = row2.now.top + ((rectF2.top - rectF.top) * f5 * clamp01);
                        row3.now.set(row2.now.left, f6, mix(fromWidth, rectF2.width(), clamp013) + row2.now.left, mix(this.from.height(), rectF2.height(), clamp01) + f6);
                        rowAlpha = rowAlpha(f5) * clamp012;
                    }
                    row3.drawGlass = row3.vis * f * rowAlpha;
                    row3.drawContent = rowAlpha * row3.vis * f;
                }
            }
            if (this.land) {
                placePlus(cCView, f3, f4);
            }
            drawPlus(canvas, cCView, f, row2, clamp012);
            for (int i4 = size - 1; i4 > i; i4--) {
                drawRowAt(canvas, cCView, i4, clamp01, false);
            }
            for (int i5 = 0; i5 < i; i5++) {
                drawRowAt(canvas, cCView, i5, clamp01, false);
            }
            drawRowAt(canvas, cCView, i, clamp01, true);
            drawSource(canvas, cCView, row2, f, clamp01);
        }
    }

    private void drawRowAt(Canvas canvas, CCView cCView, int i, float f, boolean z) {
        Row row = this.rows.get(i);
        if (row.now.width() < CLOSE_DAMPING || row.now.height() < CLOSE_DAMPING || row.vis <= 0.001f) {
            return;
        }
        if (row.drawGlass > 0.001f || row.drawContent > 0.001f) {
            drawRow(canvas, cCView, row, i == this.cardIndex ? Style.clamp01(this.cardT.value) : 0.0f, f, row.drawGlass, row.drawContent, z);
        }
    }

    private float fromWidth(RectF rectF) {
        return (this.source == null || this.from.width() <= 2.0f) ? rectF.width() / 2.0f : this.from.width();
    }

    private void drawSource(Canvas canvas, CCView cCView, Row row, float f, float f2) {
        float clamp01;
        Module module = this.source;
        if (module != null && this.hideSource && !module.offGrid) {
            if (this.closing) {
                clamp01 = Style.clamp01((CLOSE_DAMPING - f2) / 0.39999998f) * Style.clamp01(f2 / 0.6f);
            } else {
                clamp01 = CLOSE_DAMPING - Style.clamp01(f2 / 0.5f);
            }
            float f3 = row.vis * f * clamp01;
            if (f3 > 0.001f) {
                RectF rectF = module.bounds;
                RectF rectF2 = row.now;
                if (rectF2.width() >= CLOSE_DAMPING && rectF2.height() >= CLOSE_DAMPING && !rectF.isEmpty()) {
                    int save = canvas.save();
                    try {
                        canvas.clipRect(rectF2);
                        canvas.translate(rectF2.left - rectF.left, module.h >= 2 ? rectF2.top - rectF.top : rectF2.centerY() - rectF.centerY());
                        module.drawContent(canvas, cCView, f3);
                    } catch (Throwable th) {
                        if (!this.sourceFailed) {
                            this.sourceFailed = true;
                            XLog.e("focus list source", th);
                        }
                    } finally {
                        canvas.restoreToCount(save);
                    }
                }
            }
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    void drawContent(Canvas canvas, CCView cCView, float f) {
    }

    private int lead() {
        for (int i = 0; i < this.rows.size(); i++) {
            if (this.rows.get(i).mode.active) {
                return i;
            }
        }
        return 0;
    }

    private void drawRow(Canvas canvas, CCView cCView, Row row, float f, float f2, float f3, float f4, boolean z) {
        float pt = cCView.pt();
        FocusModes.Mode mode = row.mode;
        float max = Math.max(0.0f, row.onT) * (CLOSE_DAMPING - f) * (this.closing ? Style.clamp01((f2 - 0.5f) / 0.5f) : Style.clamp01((f2 - ON_FROM) / 0.3f));
        if (f > 0.0f) {
            row.shape.set(row.now);
            this.xf[0] = 1.0f;
            this.xf[1] = 1.0f;
            this.xf[2] = 0.0f;
            this.xf[T_PLUS] = 0.0f;
        } else {
            row.press.apply(row.now, row.shape, pt, this.xf);
        }
        float min = Math.min(row.shape.width(), row.shape.height());
        if (!z) {
            f2 = CLOSE_DAMPING;
        }
        float min2 = Math.min(min / 2.0f, mix(this.fromRadius, mix(37.2f, CARD_R, f) * pt, f2) * this.xf[1]);
        boolean z2 = f > 0.0f || (f2 < CLOSE_DAMPING && this.source != null && this.source.continuous());
        row.look.lerp(CCView.LOOK_MODULE, LOOK_ON, max);
        cCView.glass(canvas, row.look, row.shape, min2, z2, f3, f > 0.0f ? null : row.press);
        if (f4 > 0.001f) {
            int save = canvas.save();
            if (f <= 0.0f) {
                canvas.translate(this.xf[2], this.xf[T_PLUS]);
                canvas.scale(this.xf[0], this.xf[1], row.now.centerX(), row.now.centerY());
            }
            RectF rectF = row.now;
            float mix = rectF.top + (mix(37.2f, 35.0f, f) * pt);
            int alpha = Style.alpha(Style.mix(-1, mode.color, max), f4);
            int alpha2 = Style.alpha(Style.mix(-1, -16777216, max), f4);
            int alpha3 = Style.alpha(Style.mix(SUB_WHITE, -7697778, max), f4);
            float mix2 = rectF.left + (mix(36.7f, CARD_GLYPH_X, f) * pt);
            if (mode.mask != null) {
                drawMask(canvas, mode.mask, mix2, mix, pt, alpha);
            } else {
                cCView.glyphPx(canvas, mode.glyph, mix2, mix, glyphBox(mode.glyph) * pt, alpha);
            }
            float centerX = rectF.centerX();
            if (row.sub1 == null || row.sub1.isEmpty()) {
                centered(canvas, cCView, row.title, centerX, mix + (5.3f * pt), 15.0f, 600, alpha2);
            } else if (row.sub2 == null) {
                centered(canvas, cCView, row.title, centerX, mix - (1.7f * pt), 15.0f, 600, alpha2);
                centered(canvas, cCView, row.sub1, centerX, mix + (mix(SUB1_BASE, 12.3f, f) * pt), 12.0f, 400, alpha3);
            } else {
                centered(canvas, cCView, row.title, centerX, mix + (TWO_TITLE_BASE * pt), 15.0f, 600, alpha2);
                centered(canvas, cCView, row.sub1, centerX, mix + (TWO_SUB1_BASE * pt), 12.0f, 400, alpha3);
                centered(canvas, cCView, row.sub2, centerX, mix + (TWO_SUB2_BASE * pt), 12.0f, 400, alpha3);
            }
            if (mode.hasDots()) {
                float mix3 = mix(rectF.right - (36.7f * pt), rectF.right - (CARD_DOTS_X * pt), f);
                if (f > 0.0f) {
                    cCView.fillCircle(canvas, mix3, mix, 15.0f * pt * (this.pressKind == T_CARD_DOTS ? 1.08f : CLOSE_DAMPING), Style.alpha(DOTS_FILL, f4 * f));
                }
                int alpha4 = Style.alpha(Style.mix(-1, DOTS_ON, max), ((this.pressKind == 2 && this.pressRow == row) ? 0.5f : CLOSE_DAMPING) * f4);
                for (int i = -1; i <= 1; i++) {
                    cCView.fillCircle(canvas, mix3 + (i * DOT_GAP * pt), mix, 1.95f * pt, alpha4);
                }
            }
            canvas.restoreToCount(save);
            if (f > 0.0f) {
                drawOptions(canvas, cCView, row, f, min2, f4);
            }
        }
    }

    private void drawOptions(Canvas canvas, CCView cCView, Row row, float f, float f2, float f3) {
        float clamp01 = f3 * Style.clamp01((f - 0.4f) / ROW_FADE_FROM);
        if (clamp01 > 0.001f) {
            float pt = cCView.pt();
            RectF rectF = row.now;
            if (f2 != this.clipRad || !rectF.equals(this.clipOf)) {
                ContinuousCorners.path(this.clip, rectF, f2);
                this.clipOf.set(rectF);
                this.clipRad = f2;
            }
            int save = canvas.save();
            canvas.clipPath(this.clip);
            float f4 = rectF.top + (HEADER * pt);
            float f5 = OPTION * pt;
            float f6 = f4 + (this.optCount * f5);
            canvas.drawRect(rectF.left, f4, rectF.right, f6, cCView.flat(Style.alpha(BAND, clamp01)));
            int alpha = Style.alpha(-1, clamp01);
            float width = rectF.width() - (49.4f * pt);
            for (int i = 0; i < this.optCount; i++) {
                float f7 = (i * f5) + f4;
                if (i > 0) {
                    canvas.drawRect(rectF.left, f7 - 0.5f, rectF.right, f7 + 0.5f, cCView.flat(Style.alpha(654311423, clamp01)));
                }
                if (this.pressKind == T_OPTION && this.pressIndex == i) {
                    canvas.drawRect(rectF.left, f7, rectF.right, f7 + f5, cCView.flat(Style.alpha(536870911, clamp01)));
                }
                float f8 = rectF.left + (OPTION_X * pt);
                if (this.optLine[i] == null) {
                    cCView.drawText(canvas, this.optText[i], f8, f7 + (28.2f * pt), OPTION_PT, 400, alpha, width, true);
                } else {
                    cCView.drawText(canvas, this.optText[i], f8, f7 + (19.4f * pt), OPTION_PT, 400, alpha, width, true);
                    cCView.drawText(canvas, this.optLine[i], f8, f7 + (37.0f * pt), 15.0f, 600, Style.alpha(EVENT_LINE, clamp01), width, true);
                }
            }
            if (this.pressKind == T_SETTINGS) {
                float f9 = 6.0f * pt;
                this.hl.set(rectF.left + f9, (CLOSE_DAMPING * pt) + f6, rectF.right - f9, Math.min(rectF.bottom, (FOOTER * pt) + f6) - f9);
                cCView.fillRoundRect(canvas, this.hl, (CARD_R * pt) - f9, Style.alpha(536870911, clamp01), true);
            }
            cCView.drawTextCentered(canvas, Text.SETTINGS, rectF.centerX(), f6 + (CARD_DOTS_D * pt), 15.0f, 400, alpha);
            canvas.restoreToCount(save);
        }
    }

    private void drawMask(Canvas canvas, Bitmap bitmap, float f, float f2, float f3, int i) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        if (width > 0 && height > 0) {
            float max = (MASK_PT * f3) / Math.max(width, height);
            float f4 = (width * max) / 2.0f;
            float f5 = (height * max) / 2.0f;
            this.maskRect.set(f - f4, f2 - f5, f4 + f, f5 + f2);
            this.maskPaint.setColor(i);
            canvas.drawBitmap(bitmap, (Rect) null, this.maskRect, this.maskPaint);
        }
    }

    private void drawPlus(Canvas canvas, CCView cCView, float f, Row row, float f2) {
        float rowAlpha;
        float pt = cCView.pt();
        float f3 = this.plusQ.value;
        float clamp01 = Style.clamp01(f3);
        RectF rectF = row.slot;
        float fromWidth = fromWidth(rectF);
        float centerX = this.plus.centerX();
        float centerY = this.plus.centerY();
        if (!this.closing) {
            this.plusNowY = mix(rectF.centerY(), centerY, f3);
            this.plusNowX = mix(rectF.left + (fromWidth / 2.0f), centerX, clamp01);
            rowAlpha = rowAlpha(f3);
        } else {
            float clamp012 = Style.clamp01(this.morph.value);
            this.plusNowY = ((centerY - rectF.centerY()) * f3 * clamp012) + row.now.centerY();
            this.plusNowX = mix(row.now.left + (fromWidth / 2.0f), centerX, clamp01 * clamp012);
            rowAlpha = rowAlpha(f3) * f2;
        }
        if (this.land) {
            rowAlpha *= this.plusVis;
        }
        float f4 = rowAlpha * f;
        if (f4 > 0.001f) {
            float width = this.plus.width() / 2.0f;
            this.tmp.set(this.plusNowX - width, this.plusNowY - width, this.plusNowX + width, width + this.plusNowY);
            this.plusPress.apply(this.tmp, this.plusShape, pt, this.xf);
            cCView.glass(canvas, CCView.LOOK_MODULE, this.plusShape, this.plusShape.height() / 2.0f, false, f4, this.plusPress);
            int alpha = Style.alpha(-1, f4);
            cCView.glyphPx(canvas, "plus", this.plusShape.centerX(), this.plusShape.centerY(), PLUS_BOX * pt * this.xf[0], alpha);
            cCView.drawTextCentered(canvas, NEW_MODE, this.plusNowX, this.plusNowY + (this.land ? 43.0f * pt : cCView.sy(CAPTION_BASE) - centerY), 12.0f, 500, alpha);
        }
    }

    private static void centered(Canvas canvas, CCView cCView, String str, float f, float f2, float f3, int i, int i2) {
        if (str != null && !str.isEmpty()) {
            TextPaint text = cCView.text(f3, i, i2);
            canvas.drawText(str, f - (text.measureText(str) / 2.0f), f2, text);
        }
    }

    private static float glyphBox(String str) {
        switch (str) {
            case "bed":
                return 25.0f;
            case "person":
                return 21.5f;
            case "focus.gamecontroller":
            case "focus.book":
                return LAND_PLUS_GAP;
            default:
                return GLYPH_BOX;
        }
    }

    private static float mix(float f, float f2, float f3) {
        return ((f2 - f) * f3) + f;
    }

    private int hit(CCView cCView, float f, float f2) {
        int i = -1;
        float pt = cCView.pt();
        this.hitRow = null;
        this.hitIndex = -1;
        if (this.cardOpen && this.cardIndex >= 0 && this.cardIndex < this.rows.size()) {
            Row row = this.rows.get(this.cardIndex);
            RectF rectF = row.now;
            if (rectF.contains(f, f2)) {
                this.hitRow = row;
                float f3 = f2 - rectF.top;
                if (f3 < HEADER * pt) {
                    float f4 = f - (rectF.right - (CARD_DOTS_X * pt));
                    float f5 = f2 - (rectF.top + (35.0f * pt));
                    float f6 = LAND_PLUS_GAP * pt;
                    return (f4 * f4) + (f5 * f5) <= f6 * f6 ? T_CARD_DOTS : T_HEADER;
                }
                int i2 = (int) ((f3 - (HEADER * pt)) / (OPTION * pt));
                if (i2 >= this.optCount) {
                    return f3 < (((((float) this.optCount) * OPTION) + HEADER) + FOOTER) * pt ? T_SETTINGS : T_CARD_BODY;
                }
                this.hitIndex = i2;
                return T_OPTION;
            }
        }
        int lead = lead();
        while (i < this.rows.size()) {
            int i3 = i < 0 ? lead : i;
            if (i3 >= 0 && i3 < this.rows.size() && (i < 0 || i3 != lead)) {
                Row row2 = this.rows.get(i3);
                if ((i3 != this.cardIndex || !this.cardOpen) && row2.vis >= 0.5f && row2.now.contains(f, f2) && (i3 == lead || rowAlpha(row2.q.value) >= 0.5f)) {
                    this.hitRow = row2;
                    this.hitIndex = i3;
                    return (this.cardOpen || !row2.mode.hasDots() || f < row2.now.right - (64.0f * pt)) ? 1 : 2;
                }
            }
            i++;
        }
        float f7 = 10.0f * pt;
        float centerX = this.plusNowX - this.plus.centerX();
        float centerY = this.plusNowY - this.plus.centerY();
        if (this.plusVis >= 0.5f && rowAlpha(this.plusQ.value) >= 0.5f && f >= (this.plus.left + centerX) - f7 && f <= centerX + this.plus.right + f7 && f2 >= (this.plus.top + centerY) - f7 && f2 <= f7 + this.plus.bottom + centerY) {
            return T_PLUS;
        }
        return 0;
    }

    private void press(int i, Row row, int i2, float f, float f2) {
        this.pressKind = i;
        this.pressRow = row;
        this.pressIndex = i2;
        if (i != 1 || row == null) {
            if (i == T_PLUS) {
                this.plusPress.down(f, f2);
                return;
            }
            return;
        }
        row.press.down(f, f2);
    }

    private void release() {
        if (this.pressRow != null) {
            this.pressRow.press.up();
        }
        this.plusPress.up();
        this.pressKind = 0;
        this.pressRow = null;
        this.pressIndex = -1;
    }

    private boolean stillOn(CCView cCView, float f, float f2) {
        int hit = hit(cCView, f, f2);
        return hit == this.pressKind && this.hitRow == this.pressRow && (hit != T_OPTION || this.hitIndex == this.pressIndex);
    }

    @Override // dev.flexy.controlcenter.Panel
    void onTouch(CCView cCView, MotionEvent motionEvent, float f, float f2) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == T_OPTION) {
            this.downX += f - this.lastX;
            this.downY += f2 - this.lastY;
        }
        this.lastX = f;
        this.lastY = f2;
        switch (actionMasked) {
            case 0:
                this.seenDown = true;
                this.moved = false;
                this.scrolling = false;
                this.collapsed = false;
                this.downX = f;
                this.downY = f2;
                this.scrollStart = this.scroll.value;
                release();
                this.downKind = hit(cCView, f, f2);
                if (this.downKind != 0 && this.downKind != T_CARD_BODY) {
                    press(this.downKind, this.hitRow, this.hitIndex, f, f2);
                }
                cCView.invalidate();
                break;
            case 1:
                if (!this.seenDown) {
                    release();
                    int hit = hit(cCView, f, f2);
                    if (hit == 2) {
                        hit = 1;
                    }
                    if (hit == 1 || hit == T_PLUS) {
                        perform(cCView, hit, hit == 1 ? this.hitRow : null, -1);
                    }
                    cCView.invalidate();
                    break;
                } else {
                    this.seenDown = false;
                    if (this.scrolling) {
                        this.scrolling = false;
                        settleScroll();
                    } else if (this.pressKind != 0 && stillOn(cCView, f, f2)) {
                        int i = this.pressKind;
                        Row row = this.pressRow;
                        int i2 = this.pressIndex;
                        release();
                        perform(cCView, i, row, i2);
                    } else if (this.downKind == 0 && !this.moved) {
                        if (this.cardOpen) {
                            closeCard();
                        } else {
                            close(cCView);
                        }
                    }
                    release();
                    cCView.invalidate();
                    break;
                }
                break;
            case 2:
                if (!this.seenDown) {
                    slide(cCView, f, f2);
                    break;
                } else {
                    float f3 = f - this.downX;
                    float f4 = f2 - this.downY;
                    if (!this.moved && Math.hypot(f3, f4) > this.slop) {
                        this.moved = true;
                    }
                    if (this.moved) {
                        if (!this.scrolling && this.maxScroll > 0.0f && ((this.cardOpen || this.cardIndex < 0) && Math.abs(f4) > Math.abs(f3) && (this.land || this.downKind != T_PLUS))) {
                            this.scrolling = true;
                            release();
                        }
                        if (this.scrolling) {
                            float f5 = this.scrollStart - f4;
                            if (f5 < 0.0f) {
                                f5 = Glass.rubberBand(f5, cCView.getHeight() / 4.0f);
                            } else if (f5 > this.maxScroll) {
                                f5 = Glass.rubberBand(f5 - this.maxScroll, cCView.getHeight() / 4.0f) + this.maxScroll;
                            }
                            this.scroll.snap(f5);
                            cCView.invalidate();
                            break;
                        } else if (this.downKind == 0) {
                            if (!this.collapsed && f4 < (-6.0f) * this.slop && Math.abs(f4) > Math.abs(f3)) {
                                this.collapsed = true;
                                Launch.collapse();
                                break;
                            }
                        } else {
                            if (this.pressKind != 0) {
                                if (this.pressKind == 1 && this.pressRow != null) {
                                    this.pressRow.press.move(f, f2);
                                } else if (this.pressKind == T_PLUS) {
                                    this.plusPress.move(f, f2);
                                }
                                if (!stillOn(cCView, f, f2)) {
                                    release();
                                }
                            }
                            cCView.invalidate();
                            break;
                        }
                    }
                }
                break;
            case T_PLUS /* 3 */:
                release();
                this.seenDown = false;
                if (this.scrolling) {
                    this.scrolling = false;
                    settleScroll();
                }
                cCView.invalidate();
                break;
        }
    }

    private void slide(CCView cCView, float f, float f2) {
        int hit = hit(cCView, f, f2);
        if (hit == 2) {
            hit = 1;
        }
        if (hit != 1 && hit != T_PLUS) {
            hit = 0;
        }
        Row row = hit == 1 ? this.hitRow : null;
        if (hit != this.pressKind || row != this.pressRow) {
            release();
            if (hit != 0) {
                press(hit, row, -1, f, f2);
                cCView.haptic(T_HEADER);
            }
        } else if (row != null) {
            row.press.move(f, f2);
        }
        cCView.invalidate();
    }

    private void settleScroll() {
        this.scroll.animateTo(Math.max(0.0f, Math.min(this.maxScroll, this.scroll.value)), ROW_FADE_FROM, 0.9f);
    }

    private void perform(CCView cCView, int i, Row row, int i2) {
        FocusModes.Mode mode;
        if (row == null) {
            mode = null;
        } else {
            try {
                mode = row.mode;
            } catch (Throwable th) {
                XLog.e("focus list", th);
            }
        }
        switch (i) {
            case 1:
                if (mode != null) {
                    if (this.cardOpen) {
                        closeCard();
                        return;
                    } else if (!mode.manual && !mode.active) {
                        close(cCView);
                        FocusModes.openSettings(mode);
                        return;
                    } else {
                        FocusModes.toggle(mode);
                        break;
                    }
                } else {
                    return;
                }
                break;
            case 2:
                if (this.cardOpen) {
                    closeCard();
                    break;
                } else if (mode != null && mode.hasOptions()) {
                    openCard(cCView, this.rows.indexOf(row));
                    break;
                } else if (mode != null) {
                    close(cCView);
                    FocusModes.openSettings(mode);
                    return;
                }
                break;
            case T_PLUS /* 3 */:
                close(cCView);
                if (!FocusRoutines.present()) {
                    FocusModes.openModesSettings();
                    break;
                } else {
                    FocusRoutines.openApp();
                    break;
                }
            case T_HEADER /* 4 */:
                if (mode != null) {
                    FocusModes.toggle(mode);
                }
                closeCard();
                break;
            case T_CARD_DOTS /* 5 */:
                closeCard();
                break;
            case T_OPTION /* 6 */:
                if (mode != null && i2 >= 0 && i2 < this.optCount) {
                    long optionEnd = optionEnd(this.optKind[i2]);
                    if (optionEnd > 0) {
                        FocusModes.activate(mode, optionEnd);
                    }
                }
                closeCard();
                break;
            case T_SETTINGS /* 7 */:
                close(cCView);
                FocusModes.openSettings(mode);
                break;
        }
        cCView.invalidate();
    }
}
