package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.text.StaticLayout;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.ViewConfiguration;
import dev.flexy.controlcenter.EditCatalog;
import dev.flexy.controlcenter.EditSearch;
import dev.flexy.controlcenter.FeatureEdit;
import dev.flexy.controlcenter.Glass;

/* loaded from: classes.dex */
final class EditGallery extends Panel {
    static final float CLOSE_RESPONSE = 0.28f;
    static final int DIM = -1728053248;
    static final int FIELD = -13026505;
    static final int FIELD_RIM = 402653183;
    static final float GLASS_BLUR = 17.0f;
    static final int GLASS_GLOW = 486539263;
    static final float GLASS_GLOW_W = 1.7f;
    static final int GLASS_RIM = 989855743;
    static final float GLASS_RIM_W = 0.68f;
    static final int GLASS_SHADOW = 167772160;
    static final int GLASS_TINT = 1717657953;
    static final int GRABBER = 1224736767;
    static final float GRABBER_H = 4.5f;
    static final float GRABBER_W = 60.0f;
    static final float GRABBER_Y = 14.0f;
    static final float GRAB_ZONE = 30.0f;
    static final int HAIRLINE = 704643071;
    static final float HAIRLINE_W = 0.68f;
    static final float HEADER_ICON = 29.5f;
    static final float HEADER_ICON_LEFT = 32.0f;
    static final float HEADER_ICON_R = 6.7f;
    static final float HEADER_TITLE = 15.0f;
    static final float HEADER_TITLE_LEFT = 71.0f;
    static final int ITEM = -12038843;
    static final int LABEL = -1929379841;
    static final float MAGNIFIER = 19.0f;
    static final float MAGNIFIER_GAP = 12.3f;
    static final float OPEN_DAMPING = 1.0f;
    static final float OPEN_RESPONSE = 0.42f;
    static final int PLACEHOLDER = 1862270975;
    static final float PLACEHOLDER_SIZE = 20.0f;
    static final long PRESS_DELAY_MS = 100;
    static final float SEARCH_H = 45.1f;
    static final float SEARCH_LEFT = 25.899994f;
    static final float SEARCH_TOP = 33.7f;
    static final float SEARCH_W = 341.2f;
    static final int SHEET = -14539743;
    static final float SHEET_R = 38.0f;
    static final float SHEET_TOP = 59.1f;
    static final float SLIDER_LEVEL = 0.5f;
    static final int STEP_DARK = 687865856;
    static final int STEP_LIGHT = 704643071;
    static final float WIDE_TITLE = 12.0f;
    private static final int Z_ABOVE = 1;
    private static final int Z_CLEAR = 4;
    private static final int Z_CONTENT = 6;
    private static final int Z_GRAB = 2;
    private static final int Z_ITEM = 5;
    private static final int Z_NONE = 0;
    private static final int Z_SEARCH = 3;
    private static EditGallery current;
    private static EditGallery openNow;
    private static float savedScroll;
    private final EditCatalog cat;
    private boolean closingForAdd;
    private float downX;
    private float downY;
    private float dragStart;
    private boolean draggingSheet;
    private final RectF field;
    private float flingV;
    private boolean flinging;
    private final GalleryGlass glassNodes;
    private float lastX;
    private float lastY;
    private float maxScroll;
    private boolean moved;
    private boolean nodesFailed;
    private final Glass.Spring press;
    private long pressAt;
    private EditCatalog.Item pressed;
    private String query;
    private final Paint rim;
    private final Paint rimLit;
    private final Matrix rimMatrix;
    private float rimShaderH;
    private final Glass.Spring scroll;
    private float scrollStart;
    private boolean scrolling;
    private String section;
    private final int slop;
    private final RectF tmp;
    private boolean typing;
    private VelocityTracker velocity;
    private int zone;

    private EditGallery(CCView cCView) {
        super(Z_ABOVE);
        this.query = "";
        this.scroll = new Glass.Spring(OPEN_DAMPING, Style.stiffness(0.45f), SLIDER_LEVEL);
        this.press = new Glass.Spring(0.8f, Style.stiffness(0.2f), 0.002f);
        this.tmp = new RectF();
        this.field = new RectF();
        this.rim = new Paint(Z_ABOVE);
        this.rimLit = new Paint(Z_ABOVE);
        this.rimMatrix = new Matrix();
        this.rimShaderH = -1.0f;
        this.glassNodes = new GalleryGlass();
        this.continuous = true;
        this.slop = ViewConfiguration.get(cCView.getContext()).getScaledTouchSlop();
        this.rim.setStyle(Paint.Style.STROKE);
        this.rimLit.setStyle(Paint.Style.STROKE);
        this.cat = EditCatalog.build(cCView);
        this.scroll.snap(0.0f);
    }

    static void open(CCView cCView) {
        if (cCView != null) {
            try {
                if (!cCView.landscape() && current == null) {
                    EditGallery editGallery = new EditGallery(cCView);
                    cCView.open(editGallery);
                    if (cCView.topPanel() == editGallery) {
                        openNow = editGallery;
                        current = editGallery;
                        editGallery.scroll.snap(Math.max(0.0f, Math.min(editGallery.maxScroll, savedScroll)));
                    }
                }
            } catch (Throwable th) {
                XLog.e("gallery open", th);
            }
        }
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
        return OPEN_DAMPING;
    }

    @Override // dev.flexy.controlcenter.Panel
    float restGone() {
        return 0.0f;
    }

    static float sheetProgress() {
        EditGallery editGallery = current;
        if (editGallery != null) {
            return Style.clamp01(editGallery.morph.value);
        }
        return 0.0f;
    }

    static boolean sheetRising() {
        EditGallery editGallery = current;
        return (editGallery == null || editGallery.closing) ? false : true;
    }

    static void forgetScroll() {
        savedScroll = 0.0f;
    }

    @Override // dev.flexy.controlcenter.Panel
    void layout(CCView cCView) {
        float pt = cCView.pt();
        float sx = cCView.sx(0.0f);
        float sx2 = cCView.sx(cCView.screenWidth() / pt);
        float sy = cCView.sy(cCView.screenHeight() / pt);
        this.to.set(sx, cCView.sy(SHEET_TOP), sx2, (48.0f * pt) + sy);
        this.toRadius = pt * SHEET_R;
        this.from.set(this.to);
        this.from.offset(0.0f, sy - this.to.top);
        this.fromRadius = this.toRadius;
        relayoutContent(cCView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void relayoutContent(CCView cCView) {
        this.cat.layout(cCView, this.query, this.section);
        updateMax(cCView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateMax(CCView cCView) {
        this.maxScroll = Math.max(0.0f, this.cat.height - ((cCView.sy(cCView.screenHeight() / cCView.pt()) - this.to.top) - EditSearch.imeHeight()));
    }

    private RectF field(CCView cCView, RectF rectF) {
        float pt = cCView.pt();
        float sx = cCView.sx(SEARCH_LEFT);
        rectF.set(sx, SEARCH_TOP * pt, (SEARCH_W * pt) + sx, pt * 78.8f);
        return rectF;
    }

    private float contentTop() {
        return this.rect.top - this.scroll.value;
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean step(CCView cCView, float f) {
        boolean step;
        boolean z = true;
        boolean step2 = super.step(cCView, f);
        if (this.typing) {
            updateMax(cCView);
        }
        if (this.flinging) {
            float f2 = this.flingV;
            float f3 = this.scroll.value + (f2 * f);
            this.flingV = f2 * ((float) Math.pow(0.998d, 1000.0f * f));
            if (f3 < 0.0f || f3 > this.maxScroll) {
                this.flinging = false;
                this.scroll.value = f3;
                this.scroll.velocity = this.flingV;
                this.scroll.animateTo(f3 >= 0.0f ? this.maxScroll : 0.0f, 0.45f, OPEN_DAMPING);
            } else {
                this.scroll.snap(f3);
                if (Math.abs(this.flingV) < HEADER_TITLE * cCView.pt()) {
                    this.flinging = false;
                }
            }
            step = Z_ABOVE;
        } else {
            step = !this.scrolling ? this.scroll.step(f) | step2 : step2;
        }
        if (this.pressAt == 0) {
            z = step;
        } else if (this.pressed == null) {
            this.pressAt = 0L;
        } else if (SystemClock.uptimeMillis() >= this.pressAt) {
            this.pressAt = 0L;
            this.press.animateTo(OPEN_DAMPING, 0.15f, OPEN_DAMPING);
        }
        return this.press.step(f) | z;
    }

    @Override // dev.flexy.controlcenter.Panel
    void draw(Canvas canvas, CCView cCView, float f) {
        float pt = cCView.pt();
        float clamp01 = Style.clamp01(this.morph.value);
        if (f > 0.001f) {
            canvas.drawRect(0.0f, 0.0f, cCView.getWidth(), cCView.getHeight(), cCView.flat(Style.alpha(DIM, clamp01 * f)));
            cCView.fillRoundRect(canvas, this.rect, SHEET_R * pt, Style.alpha(SHEET, f), true);
            int save = canvas.save();
            canvas.clipRect(this.rect.left, Math.max(this.rect.top, 0.0f), this.rect.right, Math.max(this.rect.top, cCView.getHeight()));
            float contentTop = contentTop();
            boolean z = (this.nodesFailed || !canvas.isHardwareAccelerated()) ? Z_NONE : Z_ABOVE;
            if (z) {
                try {
                    Canvas begin = this.glassNodes.begin(cCView.getWidth(), cCView.getHeight());
                    begin.translate(0.0f, contentTop);
                    drawSections(begin, cCView, f, contentTop);
                    this.glassNodes.end(canvas);
                } catch (Throwable th) {
                    this.glassNodes.abandon();
                    this.nodesFailed = true;
                    XLog.e("gallery: no glass capsule from now on", th);
                    z = Z_NONE;
                }
            }
            if (!z) {
                int save2 = canvas.save();
                canvas.translate(0.0f, contentTop);
                drawSections(canvas, cCView, f, contentTop);
                canvas.restoreToCount(save2);
            }
            canvas.restoreToCount(save);
            drawSearch(canvas, cCView, f, z);
            float f2 = this.rect.top + (GRABBER_Y * pt);
            float f3 = GRABBER_W * pt;
            float f4 = GRABBER_H * pt;
            this.tmp.set(this.rect.centerX() - (f3 / 2.0f), f2 - (f4 / 2.0f), (f3 / 2.0f) + this.rect.centerX(), f2 + (f4 / 2.0f));
            cCView.fillRoundRect(canvas, this.tmp, f4 / 2.0f, Style.alpha(GRABBER, f), false);
        }
    }

    private void drawSections(Canvas canvas, CCView cCView, float f, float f2) {
        float pt = cCView.pt();
        float f3 = this.rect.top - f2;
        float height = cCView.getHeight() - f2;
        for (int i = Z_NONE; i < this.cat.sections.size(); i += Z_ABOVE) {
            EditCatalog.Section section = this.cat.sections.get(i);
            if (section.shown && section.bottom >= f3 - (GRABBER_W * pt) && section.headerY <= (40.0f * pt) + height) {
                drawSection(canvas, cCView, section, f);
                for (int i2 = Z_NONE; i2 < section.items.size(); i2 += Z_ABOVE) {
                    EditCatalog.Item item = section.items.get(i2);
                    if (item.shown && item.hit.bottom >= f3 && item.r.top <= height) {
                        drawItem(canvas, cCView, item, f);
                    }
                }
            }
        }
        if (this.cat.nothing) {
            cCView.drawTextCentered(canvas, FeatureEdit.T.NOTHING, this.rect.centerX(), this.cat.nothingY, GLASS_BLUR, 400, Style.alpha(PLACEHOLDER, f));
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    void drawContent(Canvas canvas, CCView cCView, float f) {
    }

    /* JADX WARN: Removed duplicated region for block: B:15:0x015d  */
    /* JADX WARN: Removed duplicated region for block: B:18:0x019b  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0193  */
    /* JADX WARN: Removed duplicated region for block: B:5:0x00d2  */
    /* JADX WARN: Removed duplicated region for block: B:8:0x0149  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void drawSearch(Canvas canvas, CCView cCView, float f, boolean z) {
        boolean z2;
        float pt = cCView.pt();
        RectF field = field(cCView, this.field);
        field.offset(0.0f, this.rect.top);
        float height = field.height() / 2.0f;
        if (z) {
            try {
                boolean z3 = (SystemBlur.mode() == 0 && cCView.glassLive()) ? Z_ABOVE : Z_NONE;
                if (!z3) {
                    this.rim.setStrokeWidth(Math.max(OPEN_DAMPING, 0.68f * pt));
                    this.rim.setColor(Style.alpha(GLASS_SHADOW, f));
                    this.tmp.set(field);
                    this.tmp.inset((-this.rim.getStrokeWidth()) / 2.0f, (-this.rim.getStrokeWidth()) / 2.0f);
                    canvas.drawRoundRect(this.tmp, (this.rim.getStrokeWidth() / 2.0f) + height, (this.rim.getStrokeWidth() / 2.0f) + height, this.rim);
                }
                this.glassNodes.capsule(canvas, field, height, GLASS_BLUR * pt, SHEET, GLASS_TINT, f, cCView.getWidth(), cCView.getHeight());
                if (z3) {
                    cCView.glass(canvas, CCView.LOOK_SEARCH, field, height, false, f, null);
                } else {
                    drawLitRim(canvas, field, height, pt, f);
                }
                z2 = true;
            } catch (Throwable th) {
                this.nodesFailed = true;
                XLog.e("gallery: no glass capsule from now on", th);
            }
            if (!z2) {
                cCView.fillRoundRect(canvas, field, height, Style.alpha(FIELD, f), false);
                this.rim.setStrokeWidth(Math.max(OPEN_DAMPING, 0.4f * pt));
                this.rim.setColor(Style.alpha(FIELD_RIM, f));
                this.tmp.set(field);
                this.tmp.inset(this.rim.getStrokeWidth() / 2.0f, this.rim.getStrokeWidth() / 2.0f);
                canvas.drawRoundRect(this.tmp, height, height, this.rim);
            }
            int alpha = Style.alpha(PLACEHOLDER, f);
            float f2 = 25.0f * pt;
            String str = this.section == null ? this.section : this.query;
            boolean z4 = str != null || str.isEmpty();
            if (!this.typing) {
                cCView.glyphPx(canvas, "search", field.left + (MAGNIFIER * pt), field.centerY(), f2, alpha);
                return;
            }
            if (z4) {
                float measureText = cCView.text(PLACEHOLDER_SIZE, 400, alpha).measureText(FeatureEdit.T.SEARCH);
                float f3 = MAGNIFIER * pt;
                float f4 = MAGNIFIER_GAP * pt;
                float centerX = field.centerX() - (Math.min(field.width() - (34.8f * pt), measureText + (f3 + f4)) / 2.0f);
                cCView.glyphPx(canvas, "search", centerX + (f3 / 2.0f), field.centerY(), f2, alpha);
                cCView.drawText(canvas, FeatureEdit.T.SEARCH, centerX + f3 + f4, field.centerY() + (0.355f * PLACEHOLDER_SIZE * pt), PLACEHOLDER_SIZE, 400, alpha, (field.right - ((centerX + f3) + f4)) - (WIDE_TITLE * pt), false);
                return;
            }
            cCView.glyphPx(canvas, "search", field.left + (MAGNIFIER * pt), field.centerY(), f2, alpha);
            float f5 = field.left + (36.0f * pt);
            cCView.drawText(canvas, str, f5, field.centerY() + (6.0f * pt), GLASS_BLUR, 400, Style.alpha(-1, f), (field.right - (40.0f * pt)) - f5, false);
            float f6 = field.right - (18.0f * pt);
            cCView.fillCircle(canvas, f6, field.centerY(), 8.5f * pt, Style.alpha(-1712591883, f));
            cCView.glyphPx(canvas, "xmark", f6, field.centerY(), 13.0f * pt, Style.alpha(FIELD, f));
            return;
        }
        z2 = Z_NONE;
        if (!z2) {
        }
        int alpha2 = Style.alpha(PLACEHOLDER, f);
        float f22 = 25.0f * pt;
        if (this.section == null) {
        }
        if (str != null) {
        }
        if (!this.typing) {
        }
    }

    private void drawSection(Canvas canvas, CCView cCView, EditCatalog.Section section, float f) {
        float pt = cCView.pt();
        float sx = cCView.sx(366.425f);
        if (section.hairline) {
            float max = Math.max(OPEN_DAMPING, 0.68f * pt);
            canvas.drawRect(cCView.sx(SEARCH_LEFT), section.hairY - (max / 2.0f), cCView.sx(367.1f), section.hairY + (max / 2.0f), cCView.flat(Style.alpha(704643071, f)));
        }
        if (!section.title.isEmpty()) {
            float sx2 = cCView.sx(HEADER_ICON_LEFT);
            float f2 = HEADER_ICON * pt;
            this.tmp.set(sx2, section.headerY - (f2 / 2.0f), sx2 + f2, (f2 / 2.0f) + section.headerY);
            cCView.fillRoundRect(canvas, this.tmp, HEADER_ICON_R * pt, Style.alpha(section.color, f), true);
            if (section.glyph != null) {
                cCView.glyphPx(canvas, section.glyph, this.tmp.centerX(), this.tmp.centerY(), 22.125f * pt, Style.alpha(-1, f));
            }
            float sx3 = cCView.sx(HEADER_TITLE_LEFT);
            cCView.drawText(canvas, section.title, sx3, section.headerY + (5.325f * pt), HEADER_TITLE, 600, Style.alpha(-1, f), sx - sx3, true);
        }
    }

    private void drawLitRim(Canvas canvas, RectF rectF, float f, float f2, float f3) {
        float height = rectF.height();
        if (height != this.rimShaderH || this.rimLit.getShader() == null) {
            this.rimShaderH = height;
            this.rimLit.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, new int[]{-1, -1, 16777215, 16777215, -1, -1}, new float[]{0.0f, 0.065f, 0.325f, 0.675f, 0.935f, OPEN_DAMPING}, Shader.TileMode.CLAMP));
        }
        this.rimMatrix.setTranslate(0.0f, rectF.top);
        this.rimLit.getShader().setLocalMatrix(this.rimMatrix);
        float clamp01 = Style.clamp01(f3);
        float max = Math.max(OPEN_DAMPING, 0.68f * f2);
        float max2 = Math.max(OPEN_DAMPING, GLASS_GLOW_W * f2);
        this.rimLit.setStrokeWidth(max2);
        this.rimLit.setAlpha(Math.round(28.0f * clamp01));
        this.tmp.set(rectF);
        this.tmp.inset((max2 / 2.0f) + max, (max2 / 2.0f) + max);
        float max3 = Math.max(0.0f, (f - max) - (max2 / 2.0f));
        canvas.drawRoundRect(this.tmp, max3, max3, this.rimLit);
        this.rimLit.setStrokeWidth(max);
        this.rimLit.setAlpha(Math.round(clamp01 * 58.0f));
        this.tmp.set(rectF);
        this.tmp.inset(max / 2.0f, max / 2.0f);
        float max4 = Math.max(0.0f, f - (max / 2.0f));
        canvas.drawRoundRect(this.tmp, max4, max4, this.rimLit);
    }

    private void drawItem(Canvas canvas, CCView cCView, EditCatalog.Item item, float f) {
        float pt = cCView.pt();
        int save = canvas.save();
        if (item == this.pressed && this.press.value > 0.001f) {
            float f2 = OPEN_DAMPING - (0.05f * this.press.value);
            canvas.scale(f2, f2, item.r.centerX(), item.r.centerY());
        }
        RectF rectF = item.r;
        int alpha = Style.alpha(-1, f);
        if (item.w == Z_ABOVE && item.h == Z_ABOVE) {
            cCView.fillCircle(canvas, rectF.centerX(), rectF.centerY(), rectF.width() / 2.0f, Style.alpha(ITEM, f));
            drawIcon(canvas, cCView, item, rectF.centerX(), rectF.centerY(), 0.86f, alpha, f);
        } else if (item.h == Z_ABOVE) {
            float height = rectF.height() / 2.0f;
            cCView.fillRoundRect(canvas, rectF, height, Style.alpha(ITEM, f), false);
            drawIcon(canvas, cCView, item, rectF.left + height, rectF.centerY(), 0.86f * 0.75f, alpha, f);
            float f3 = rectF.left + (52.8f * pt);
            cCView.drawTextFit(canvas, item.title, f3, rectF.centerY(), WIDE_TITLE, 11.0f, 600, alpha, (rectF.right - f3) - (WIDE_TITLE * pt));
        } else if (item.w == Z_ABOVE) {
            float width = rectF.width() / 2.0f;
            cCView.fillRoundRect(canvas, rectF, width, Style.alpha(ITEM, f), false);
            cCView.sliderFill(canvas, rectF, SLIDER_LEVEL, width, false, Style.alpha(-395272, f));
            if (item.steps > Z_ABOVE) {
                drawSteps(canvas, cCView, rectF, width, item.steps, f);
            }
            String str = item.fillGlyph != null ? item.fillGlyph : item.glyph;
            if (str != null) {
                cCView.glyphFit(canvas, str, rectF.centerX(), rectF.bottom - (25.0f * pt), Glyphs.boxPt(str, 36.0f) * pt * 0.86f * 0.8f, Style.alpha(item.fillColor != 0 ? item.fillColor : -16742145, f));
            }
        } else {
            cCView.fillRoundRect(canvas, rectF, 28.0f * pt, Style.alpha(ITEM, f), true);
            drawIcon(canvas, cCView, item, rectF.left + (28.0f * pt), rectF.top + (29.0f * pt), 0.86f * 0.85f, alpha, f);
            float f4 = rectF.left + (15.8f * pt);
            float width2 = rectF.width() - (28.0f * pt);
            if (item.innerSub != null) {
                cCView.drawText(canvas, item.inner != null ? item.inner : item.title, f4, rectF.bottom - (36.5f * pt), HEADER_TITLE, 600, alpha, width2, true);
                cCView.drawText(canvas, item.innerSub, f4, rectF.bottom - (19.5f * pt), HEADER_TITLE, 400, Style.alpha(-1711276033, f), width2, true);
            } else if (item.inner != null) {
                cCView.drawTextFit(canvas, item.inner, f4, rectF.bottom - (25.0f * pt), HEADER_TITLE, 13.0f, 600, alpha, width2);
            } else {
                cCView.drawText(canvas, item.title, f4, rectF.bottom - (19.5f * pt), HEADER_TITLE, 600, alpha, width2, true);
            }
        }
        canvas.restoreToCount(save);
        StaticLayout staticLayout = item.label;
        if (staticLayout != null) {
            int save2 = canvas.save();
            this.cat.labelPaint().setColor(Style.alpha(LABEL, f));
            canvas.translate(rectF.centerX() - (staticLayout.getWidth() / 2.0f), item.labelTop);
            staticLayout.draw(canvas);
            canvas.restoreToCount(save2);
        }
    }

    private void drawSteps(Canvas canvas, CCView cCView, RectF rectF, float f, int i, float f2) {
        float max = Math.max(OPEN_DAMPING, SLIDER_LEVEL * cCView.pt());
        float height = rectF.bottom - (SLIDER_LEVEL * rectF.height());
        float centerX = rectF.centerX();
        int i2 = Z_ABOVE;
        while (true) {
            int i3 = i2;
            if (i3 < i) {
                float height2 = rectF.top + ((rectF.height() * i3) / i);
                if (Math.abs(height2 - height) >= max) {
                    if ((height2 < rectF.top + f ? (rectF.top + f) - height2 : height2 > rectF.bottom - f ? height2 - (rectF.bottom - f) : 0.0f) < f) {
                        float sqrt = (float) Math.sqrt((f * f) - (r2 * r2));
                        if (sqrt >= OPEN_DAMPING) {
                            canvas.drawRect(centerX - sqrt, height2 - (max / 2.0f), sqrt + centerX, height2 + (max / 2.0f), cCView.flat(Style.alpha(height2 < height ? 704643071 : STEP_DARK, f2)));
                        }
                    }
                }
                i2 = i3 + Z_ABOVE;
            } else {
                return;
            }
        }
    }

    private void drawIcon(Canvas canvas, CCView cCView, EditCatalog.Item item, float f, float f2, float f3, int i, float f4) {
        float pt = cCView.pt();
        if (item.glyph != null) {
            Glyphs.drawControl(canvas, item.glyph, f, f2, pt * f3, i);
            return;
        }
        Drawable icon = item.icon();
        if (icon == null) {
            cCView.fillCircle(canvas, f, f2, 4.0f * pt, i);
        } else {
            EditTileModule.drawIcon(canvas, icon, EditTileModule.ink(item.tile), f, f2, pt * 33.0f * f3, f4);
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean contains(float f, float f2) {
        return true;
    }

    @Override // dev.flexy.controlcenter.Panel
    void onTouch(CCView cCView, MotionEvent motionEvent, float f, float f2) {
        try {
            touch(cCView, motionEvent, f, f2);
        } catch (Throwable th) {
            XLog.e("gallery touch", th);
            endTouch();
        }
    }

    private void touch(CCView cCView, MotionEvent motionEvent, float f, float f2) {
        float f3;
        float pt = cCView.pt();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == Z_CONTENT) {
            float f4 = f2 - this.lastY;
            this.downX += f - this.lastX;
            this.downY += f4;
            this.dragStart = f4 + this.dragStart;
        }
        this.lastX = f;
        this.lastY = f2;
        switch (actionMasked) {
            case Z_NONE /* 0 */:
                endTouch();
                this.velocity = VelocityTracker.obtain();
                this.velocity.addMovement(motionEvent);
                this.downX = f;
                this.downY = f2;
                this.moved = false;
                if (this.typing) {
                    EditSearch.hide();
                }
                boolean z = (this.flinging || Math.abs(this.scroll.velocity) > GRAB_ZONE * pt) ? Z_ABOVE : Z_NONE;
                if (this.flinging) {
                    this.flinging = false;
                    this.scroll.snap(this.scroll.value);
                } else if (this.scroll.value >= 0.0f && this.scroll.value <= this.maxScroll) {
                    this.scroll.snap(this.scroll.value);
                }
                if (f2 >= this.rect.top) {
                    if (f2 < this.rect.top + (GRAB_ZONE * pt)) {
                        this.zone = Z_GRAB;
                        break;
                    } else {
                        float contentTop = f2 - contentTop();
                        RectF field = field(cCView, this.field);
                        if (field.contains(f, f2 - this.rect.top)) {
                            this.zone = (!((this.section == null && this.query.isEmpty()) ? false : Z_ABOVE) || f <= field.right - (40.0f * pt)) ? Z_SEARCH : Z_CLEAR;
                            break;
                        } else {
                            EditCatalog.Item itemAt = itemAt(f, contentTop);
                            if (itemAt != null) {
                                this.zone = Z_ITEM;
                                this.pressed = itemAt;
                                this.pressAt = z ? 0L : SystemClock.uptimeMillis() + PRESS_DELAY_MS;
                                if (this.pressAt != 0) {
                                    cCView.invalidate();
                                    break;
                                }
                            } else {
                                this.zone = Z_CONTENT;
                                break;
                            }
                        }
                    }
                } else {
                    this.zone = Z_ABOVE;
                    break;
                }
                break;
            case Z_ABOVE /* 1 */:
                if (this.velocity != null) {
                    this.velocity.addMovement(motionEvent);
                }
                if (this.velocity != null) {
                    this.velocity.computeCurrentVelocity(1000);
                    f3 = this.velocity.getYVelocity();
                } else {
                    f3 = Z_NONE;
                }
                if (this.draggingSheet) {
                    float max = Math.max(OPEN_DAMPING, this.to.height() - (48.0f * pt));
                    if (this.morph.value < 0.75f || (f3 > pt * 800.0f && this.morph.value < OPEN_DAMPING)) {
                        r1 = Z_ABOVE;
                    }
                    this.morph.velocity = (-f3) / max;
                    if (r1 && this.morph.value < OPEN_DAMPING) {
                        cCView.close(this);
                    } else {
                        this.morph.animateTo(OPEN_DAMPING, OPEN_RESPONSE, OPEN_DAMPING);
                    }
                } else if (this.scrolling) {
                    settleScroll(-f3);
                } else if (!this.moved) {
                    tap(cCView, f, f2);
                }
                endTouch();
                cCView.invalidate();
                break;
            case Z_GRAB /* 2 */:
                if (this.velocity != null) {
                    this.velocity.addMovement(motionEvent);
                }
                float f5 = f - this.downX;
                float f6 = f2 - this.downY;
                if (!this.moved && Math.hypot(f5, f6) > this.slop) {
                    this.moved = true;
                    releasePress();
                    if (this.zone == Z_GRAB) {
                        startSheetDrag(f2);
                    } else if (this.zone != Z_ABOVE && Math.abs(f6) > Math.abs(f5)) {
                        if (f6 <= 0.0f || this.scroll.value > SLIDER_LEVEL) {
                            startScroll(f2);
                        } else {
                            startSheetDrag(f2);
                        }
                    }
                }
                if (this.draggingSheet) {
                    float max2 = Math.max(OPEN_DAMPING, this.to.height() - (48.0f * pt));
                    float f7 = f2 - this.dragStart;
                    this.morph.snap(f7 >= 0.0f ? OPEN_DAMPING - (f7 / max2) : (Glass.rubberBand(-f7, 0.08f * max2) / max2) + OPEN_DAMPING);
                    cCView.invalidate();
                    break;
                } else if (this.scrolling) {
                    float f8 = this.scrollStart - (f2 - this.dragStart);
                    float height = cCView.getHeight() * SLIDER_LEVEL;
                    if (f8 < 0.0f) {
                        f8 = Glass.rubberBand(f8, height);
                    } else if (f8 > this.maxScroll) {
                        f8 = Glass.rubberBand(f8 - this.maxScroll, height) + this.maxScroll;
                    }
                    this.scroll.snap(f8);
                    cCView.invalidate();
                    break;
                }
                break;
            case Z_SEARCH /* 3 */:
                if (this.draggingSheet) {
                    this.morph.animateTo(OPEN_DAMPING, OPEN_RESPONSE, OPEN_DAMPING);
                }
                if (this.scrolling) {
                    settleScroll(0.0f);
                }
                endTouch();
                cCView.invalidate();
                break;
        }
    }

    private void startSheetDrag(float f) {
        this.draggingSheet = true;
        this.dragStart = f;
    }

    private void startScroll(float f) {
        this.scrolling = true;
        this.dragStart = f;
        this.scrollStart = this.scroll.value;
    }

    private void settleScroll(float f) {
        this.scrolling = false;
        float f2 = this.scroll.value;
        if (f2 < 0.0f || f2 > this.maxScroll) {
            this.scroll.velocity = f;
            this.scroll.animateTo(f2 >= 0.0f ? this.maxScroll : 0.0f, 0.45f, OPEN_DAMPING);
        } else {
            this.scroll.snap(f2);
            this.flingV = f;
            this.flinging = Math.abs(f) > 50.0f ? true : Z_NONE;
        }
    }

    private void tap(CCView cCView, float f, float f2) {
        switch (this.zone) {
            case Z_ABOVE /* 1 */:
                cCView.close(this);
                break;
            case Z_SEARCH /* 3 */:
                startTyping(cCView);
                break;
            case Z_CLEAR /* 4 */:
                this.query = "";
                this.section = null;
                this.scroll.snap(0.0f);
                relayoutContent(cCView);
                break;
            case Z_ITEM /* 5 */:
                EditCatalog.Item itemAt = itemAt(f, f2 - contentTop());
                if (itemAt != null && itemAt == this.pressed) {
                    add(cCView, itemAt);
                    break;
                }
                break;
        }
    }

    private void add(CCView cCView, EditCatalog.Item item) {
        if (!this.closingForAdd) {
            this.closingForAdd = true;
            EditSearch.hide();
            cCView.close(this);
            EditMode.add(cCView, item.kind, item.addW, item.addH);
        }
    }

    private void releasePress() {
        this.pressAt = 0L;
        if (this.pressed != null) {
            this.press.animateTo(0.0f, 0.3f, OPEN_DAMPING);
        }
    }

    private void endTouch() {
        this.pressAt = 0L;
        if (this.velocity != null) {
            this.velocity.recycle();
            this.velocity = null;
        }
        if (this.pressed != null) {
            this.press.animateTo(0.0f, 0.3f, OPEN_DAMPING);
            this.pressed = this.zone == Z_ITEM ? this.pressed : null;
        }
        this.draggingSheet = false;
        this.scrolling = false;
        this.zone = Z_NONE;
    }

    private EditCatalog.Item itemAt(float f, float f2) {
        for (EditCatalog.Section section : this.cat.sections) {
            if (section.shown) {
                for (EditCatalog.Item item : section.items) {
                    if (item.shown && item.hit.contains(f, f2)) {
                        return item;
                    }
                }
            }
        }
        return null;
    }

    private void startTyping(final CCView cCView) {
        if (!EditSearch.available()) {
            sectionMenu(cCView);
            return;
        }
        float pt = cCView.pt();
        RectF field = field(cCView, this.field);
        this.flinging = false;
        this.scroll.snap(0.0f);
        float f = this.to.top;
        this.tmp.set(field.left + (36.0f * pt), field.top + f, field.right - (pt * 4.0f), field.bottom + f);
        this.typing = EditSearch.show(cCView, this.tmp, this.query, new EditSearch.Listener() { // from class: dev.flexy.controlcenter.EditGallery.1
            @Override // dev.flexy.controlcenter.EditSearch.Listener
            public void onText(String str) {
                EditGallery editGallery = EditGallery.this;
                if (str == null) {
                    str = "";
                }
                editGallery.query = str;
                EditGallery.this.section = null;
                EditGallery.this.scroll.snap(0.0f);
                EditGallery.this.relayoutContent(cCView);
                cCView.invalidate();
            }

            @Override // dev.flexy.controlcenter.EditSearch.Listener
            public void onDone() {
                EditGallery.this.typing = false;
                EditGallery.this.updateMax(cCView);
                cCView.invalidate();
            }

            @Override // dev.flexy.controlcenter.EditSearch.Listener
            public void onFailed() {
                EditGallery.this.typing = false;
                cCView.invalidate();
                EditGallery.this.sectionMenu(cCView);
            }
        });
        if (this.typing) {
            this.section = null;
            relayoutContent(cCView);
        } else {
            sectionMenu(cCView);
        }
        cCView.invalidate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sectionMenu(CCView cCView) {
        if (!this.closing) {
            RectF field = field(cCView, new RectF());
            field.offset(0.0f, this.rect.top);
            Menu header = new Menu().from(field, field.height() / 2.0f).header("search", FeatureEdit.T.SECTIONS);
            header.check(FeatureEdit.T.ALL, this.section == null && this.query.isEmpty(), EditGallery$$Lambda$1.lambdaFactory$(this, cCView));
            for (String str : this.cat.sectionTitles()) {
                header.check(str, str.equals(this.section), EditGallery$$Lambda$2.lambdaFactory$(this, str, cCView));
            }
            header.show(cCView);
        }
    }

    static /* synthetic */ void lambda$sectionMenu$0(EditGallery editGallery, CCView cCView) {
        editGallery.section = null;
        editGallery.query = "";
        editGallery.scroll.snap(0.0f);
        editGallery.relayoutContent(cCView);
    }

    static /* synthetic */ void lambda$sectionMenu$1(EditGallery editGallery, String str, CCView cCView) {
        editGallery.section = str;
        editGallery.query = "";
        editGallery.scroll.snap(0.0f);
        editGallery.relayoutContent(cCView);
    }

    static void dismiss(CCView cCView) {
        EditGallery editGallery = openNow;
        if (editGallery != null && cCView != null) {
            openNow = null;
            if (editGallery.typing || EditSearch.showing()) {
                EditSearch.hide();
            }
            if (!editGallery.closing) {
                cCView.close(editGallery);
            }
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean keepsOnRotation() {
        return false;
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean onBack(CCView cCView) {
        if (!this.typing && !EditSearch.showing()) {
            return false;
        }
        EditSearch.hide();
        return true;
    }

    @Override // dev.flexy.controlcenter.Panel
    void onClosed(CCView cCView) {
        float f = 0.0f;
        if (openNow == this) {
            openNow = null;
        }
        if (current == this) {
            current = null;
        }
        if (this.query.isEmpty() && this.section == null) {
            f = Math.max(0.0f, Math.min(this.maxScroll, this.scroll.value));
        }
        savedScroll = f;
        EditSearch.hide();
        this.typing = false;
        endTouch();
        this.pressed = null;
        try {
            EditTiles.prune(cCView.layout());
        } catch (Throwable th) {
            XLog.e("gallery tiles", th);
        }
    }
}
