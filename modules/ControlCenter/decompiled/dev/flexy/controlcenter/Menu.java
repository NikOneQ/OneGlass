package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RectF;
import android.graphics.Shader;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import dev.flexy.controlcenter.Fn;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
class Menu extends Panel {
    static final float FADE = 12.0f;
    static final float HEADER = 48.0f;
    static final float ICON_BOX = 21.5f;
    static final float ICON_X = 38.7f;
    static final float PAD = 10.5f;
    static final float ROW = 41.0f;
    static final float TEXT_X = 62.7f;
    static final float WIDTH = 243.0f;
    private float fadeH;
    private boolean hasChecks;
    private final RectF hl;
    final List<Item> items;
    private float maxScroll;
    private Runnable onDismiss;
    private Item pressed;
    private float scroll;
    private boolean scrolling;
    private int slop;
    private Item swDown;
    private boolean touchInside;
    private float touchScroll;
    private float touchY;
    private float widthPt;
    private static final RectF AREA = new RectF();
    private static final Matrix FADE_MATRIX = new Matrix();
    private static final LinearGradient FADE_SHADER = new LinearGradient(0.0f, 0.0f, 0.0f, 1.0f, -16777216, 0, Shader.TileMode.CLAMP);
    private static final Paint FADE_PAINT = fadePaint();

    static float iconBoxPt(String str) {
        switch (str) {
            case "f.circle":
            case "portrait":
            case "video":
            case "selfie":
                return Glyphs.boxPt(str, ICON_BOX);
            default:
                return ICON_BOX;
        }
    }

    static final class Item {
        Runnable action;
        Fn.Bool checked;
        String glyph;
        boolean header;
        boolean separator;
        Fn.Str subtitle;
        LiquidToggle sw;
        Fn.Bool switchOn;
        String title;
        boolean enabled = true;
        int glyphColor = -1;
        final RectF r = new RectF();

        Item() {
        }

        float heightPt() {
            if (this.separator) {
                return 9.0f;
            }
            if (this.header) {
                return Menu.HEADER;
            }
            if (this.subtitle != null) {
                return 52.0f;
            }
            return Menu.ROW;
        }
    }

    private static Paint fadePaint() {
        Paint paint = new Paint();
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
        return paint;
    }

    Menu() {
        super(0);
        this.items = new ArrayList();
        this.widthPt = WIDTH;
        this.hl = new RectF();
        this.slop = -1;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // dev.flexy.controlcenter.Panel
    public Menu from(CCView cCView, Module module) {
        super.from(cCView, module);
        return this;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // dev.flexy.controlcenter.Panel
    public Menu fromPart(CCView cCView, Module module, String str) {
        super.fromPart(cCView, module, str);
        return this;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // dev.flexy.controlcenter.Panel
    public Menu from(RectF rectF, float f) {
        super.from(rectF, f);
        return this;
    }

    Menu header(String str, String str2) {
        Item item = new Item();
        item.glyph = str;
        item.title = str2;
        item.header = true;
        item.enabled = false;
        this.items.add(item);
        return this;
    }

    Menu item(String str, String str2, Runnable runnable) {
        Item item = new Item();
        item.glyph = str;
        item.title = str2;
        item.action = runnable;
        this.items.add(item);
        return this;
    }

    Menu item(String str, String str2, Fn.Str str3, Runnable runnable) {
        item(str, str2, runnable);
        last().subtitle = str3;
        return this;
    }

    static /* synthetic */ boolean lambda$check$0(boolean z) {
        return z;
    }

    Menu check(String str, boolean z, Runnable runnable) {
        return check(null, str, Menu$$Lambda$1.lambdaFactory$(z), runnable);
    }

    Menu check(String str, String str2, Fn.Bool bool, Runnable runnable) {
        item(str, str2, runnable);
        last().checked = bool;
        this.hasChecks = true;
        return this;
    }

    Menu toggle(String str, String str2, Fn.Bool bool, Runnable runnable) {
        item(str, str2, runnable);
        last().switchOn = bool;
        last().sw = new LiquidToggle();
        return this;
    }

    Menu separator() {
        Item item = new Item();
        item.separator = true;
        item.enabled = false;
        this.items.add(item);
        return this;
    }

    Menu disabled() {
        last().enabled = false;
        return this;
    }

    Menu tint(int i) {
        last().glyphColor = i;
        return this;
    }

    Menu width(float f) {
        this.widthPt = f;
        return this;
    }

    Menu onDismiss(Runnable runnable) {
        this.onDismiss = runnable;
        return this;
    }

    Menu show(CCView cCView) {
        cCView.open(this);
        return this;
    }

    private Item last() {
        return this.items.get(this.items.size() - 1);
    }

    float heightPt() {
        float f = 21.0f;
        Iterator<Item> it = this.items.iterator();
        while (true) {
            float f2 = f;
            if (!it.hasNext()) {
                return f2;
            }
            f = it.next().heightPt() + f2;
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    void layout(CCView cCView) {
        float f;
        float f2;
        float pt = cCView.pt();
        RectF contentArea = cCView.contentArea(AREA);
        boolean landscape = cCView.landscape();
        float f3 = this.widthPt * pt;
        float heightPt = heightPt() * pt;
        float min = Math.min(heightPt, Math.max(ROW * pt, contentArea.height()));
        this.maxScroll = Math.max(0.0f, heightPt - min);
        this.scroll = Math.max(0.0f, Math.min(this.maxScroll, this.scroll));
        float sx = cCView.sx(0.0f);
        float sx2 = cCView.sx(cCView.screenWidth() / pt);
        float sy = cCView.sy(0.0f);
        float sy2 = cCView.sy(cCView.screenHeight() / pt);
        float f4 = (sx + sx2) / 2.0f;
        RectF rectF = this.from.isEmpty() ? null : this.from;
        if (rectF == null) {
            f2 = f4 - (f3 / 2.0f);
            f = landscape ? Math.max(contentArea.top, Math.min(contentArea.bottom - min, contentArea.centerY() - (min / 2.0f))) : ((sy + sy2) / 2.0f) - (min / 2.0f);
        } else {
            boolean z = rectF.centerX() > f4;
            float f5 = z ? (rectF.right + (8.0f * pt)) - f3 : rectF.left;
            float f6 = (rectF.bottom + (8.0f * pt)) - min;
            f = rectF.top - (6.0f * pt);
            float f7 = contentArea.top;
            float f8 = contentArea.bottom;
            if (landscape) {
                if (rectF.centerY() >= contentArea.centerY()) {
                    if (f6 < f7) {
                        f6 = f;
                    }
                    f = f6;
                } else if (f + min > f8) {
                    f = f6;
                }
            } else if (z) {
                if (f6 < f7) {
                    f6 = f;
                }
                f = f6;
            } else if (f + min > f8) {
                f = f6;
            }
            if (f + min > f8) {
                f = f8 - min;
            }
            if (f < f7) {
                f = f7;
                f2 = f5;
            } else {
                f2 = f5;
            }
        }
        float max = Math.max(contentArea.left, Math.min(contentArea.right - f3, f2));
        this.to.set(max, f, max + f3, f + min);
        this.toRadius = 30.0f * pt;
        this.fadeH = FADE * pt;
        float f9 = (PAD * pt) + f;
        Iterator<Item> it = this.items.iterator();
        while (true) {
            float f10 = f9;
            if (it.hasNext()) {
                Item next = it.next();
                float heightPt2 = next.heightPt() * pt;
                next.r.set(max, f10, max + f3, f10 + heightPt2);
                f9 = f10 + heightPt2;
            } else {
                return;
            }
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    void drawContent(Canvas canvas, CCView cCView, float f) {
        float pt = cCView.pt();
        float f2 = this.rect.left - this.to.left;
        float f3 = this.rect.top - this.to.top;
        int saveLayer = (this.maxScroll > 0.0f ? 1 : (this.maxScroll == 0.0f ? 0 : -1)) > 0 ? canvas.saveLayer(this.rect, null) : -1;
        int save = canvas.save();
        canvas.translate(f2, f3 - this.scroll);
        cCView.glassTranslate(f2, f3 - this.scroll);
        try {
            drawRows(canvas, cCView, f, pt);
            cCView.glassTranslateEnd();
            canvas.restoreToCount(save);
            if (saveLayer >= 0) {
                if (this.scroll > 0.5f) {
                    fadeEdge(canvas, this.rect.top, this.fadeH);
                }
                if (this.scroll < this.maxScroll - 0.5f) {
                    fadeEdge(canvas, this.rect.bottom, -this.fadeH);
                }
                canvas.restoreToCount(saveLayer);
            }
        } catch (Throwable th) {
            cCView.glassTranslateEnd();
            throw th;
        }
    }

    private void drawRows(Canvas canvas, CCView cCView, float f, float f2) {
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 < this.items.size()) {
                Item item = this.items.get(i2);
                RectF rectF = item.r;
                if (item.separator) {
                    canvas.drawRect((16.0f * f2) + rectF.left, rectF.centerY() - 0.5f, rectF.right - (16.0f * f2), 0.5f + rectF.centerY(), cCView.flat(Style.alpha(654311423, f)));
                } else {
                    if (item == this.pressed && item.enabled) {
                        float f3 = 6.0f * f2;
                        this.hl.set(rectF.left + f3, rectF.top + (1.0f * f2), rectF.right - f3, rectF.bottom - (1.0f * f2));
                        cCView.fillRoundRect(canvas, this.hl, 14.0f * f2, Style.alpha(536870911, f), true);
                    }
                    float f4 = f * ((item.enabled || item.header) ? 1.0f : 0.4f);
                    int alpha = Style.alpha(-1, f4);
                    float centerY = rectF.centerY();
                    boolean z = item.checked != null && item.checked.get();
                    String str = item.glyph;
                    if (this.hasChecks && str == null) {
                        str = z ? "checkmark" : null;
                    }
                    if (str != null) {
                        cCView.glyphPx(canvas, str, rectF.left + (ICON_X * f2), centerY, iconBoxPt(str) * f2, Style.alpha(item.glyphColor, f4));
                    }
                    float f5 = rectF.left + (TEXT_X * f2);
                    float f6 = rectF.right - (16.0f * f2);
                    if (item.sw != null) {
                        f6 -= (64.0f * f2) + (8.0f * f2);
                    }
                    if (this.hasChecks && item.glyph != null) {
                        f6 -= 24.0f * f2;
                    }
                    if (item.subtitle != null) {
                        cCView.drawText(canvas, item.title, f5, centerY - (2.0f * f2), 17.0f, 400, alpha, f6 - f5, true);
                        cCView.drawText(canvas, item.subtitle.get(), f5, centerY + (15.0f * f2), 13.0f, 400, Style.alpha(-1711276033, f4), f6 - f5, true);
                    } else {
                        cCView.drawText(canvas, item.title, f5, centerY + (6.0f * f2), 17.0f, item.header ? 600 : 400, alpha, f6 - f5, true);
                    }
                    if (this.hasChecks && item.glyph != null && z) {
                        cCView.glyph(canvas, "checkmark", rectF.right - (24.0f * f2), centerY, 16.0f, Style.alpha(-1, f4));
                    }
                    if (item.sw != null) {
                        item.sw.layout(rectF.right - (16.0f * f2), centerY, f2);
                        item.sw.draw(canvas, cCView, f4);
                    }
                    if (item.header) {
                        canvas.drawRect(rectF.left, rectF.bottom - 0.5f, rectF.right, 0.5f + rectF.bottom, cCView.flat(Style.alpha(654311423, f)));
                    }
                }
                i = i2 + 1;
            } else {
                return;
            }
        }
    }

    private void fadeEdge(Canvas canvas, float f, float f2) {
        FADE_MATRIX.setScale(1.0f, f2);
        FADE_MATRIX.postTranslate(0.0f, f);
        FADE_SHADER.setLocalMatrix(FADE_MATRIX);
        FADE_PAINT.setShader(FADE_SHADER);
        canvas.drawRect(this.rect.left, Math.min(f, f + f2), this.rect.right, Math.max(f, f + f2), FADE_PAINT);
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean step(CCView cCView, float f) {
        boolean z;
        boolean step = super.step(cCView, f);
        for (int i = 0; i < this.items.size(); i++) {
            Item item = this.items.get(i);
            if (item.sw != null) {
                try {
                    z = item.switchOn.get();
                } catch (Throwable th) {
                    z = false;
                }
                step |= item.sw.step(f, z);
            }
        }
        return step;
    }

    private static boolean isOn(Item item) {
        try {
            if (item.switchOn != null) {
                return item.switchOn.get();
            }
            return false;
        } catch (Throwable th) {
            return false;
        }
    }

    private Item itemAt(float f, float f2) {
        float f3 = this.rect.left - this.to.left;
        float f4 = this.rect.top - this.to.top;
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 < this.items.size()) {
                Item item = this.items.get(i2);
                if (!item.enabled || !item.r.contains(f - f3, (f2 - f4) + this.scroll)) {
                    i = i2 + 1;
                } else {
                    return item;
                }
            } else {
                return null;
            }
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    void onTouch(CCView cCView, MotionEvent motionEvent, float f, float f2) {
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
        if (!switchTouch(cCView, motionEvent, actionMasked, f, f2)) {
            if (actionMasked == 2 && this.touchInside && this.maxScroll > 0.0f) {
                if (!this.scrolling && Math.abs(f2 - this.touchY) > this.slop) {
                    this.scrolling = true;
                    this.pressed = null;
                }
                if (this.scrolling) {
                    this.scroll = Math.max(0.0f, Math.min(this.maxScroll, this.touchScroll - (f2 - this.touchY)));
                    cCView.invalidate();
                    return;
                }
            }
            if (actionMasked == 1 || actionMasked == 3) {
                boolean z = this.scrolling;
                this.touchInside = false;
                this.scrolling = false;
                if (z) {
                    this.pressed = null;
                    cCView.invalidate();
                    return;
                }
            }
            switch (actionMasked) {
                case 0:
                case 2:
                    Item itemAt = this.rect.contains(f, f2) ? itemAt(f, f2) : null;
                    if (itemAt != this.pressed) {
                        this.pressed = itemAt;
                        if (itemAt != null && motionEvent.getActionMasked() == 2) {
                            cCView.haptic(4);
                        }
                        cCView.invalidate();
                        break;
                    }
                    break;
                case 1:
                    Item item = this.pressed;
                    this.pressed = null;
                    if (item != null && item.action != null) {
                        run(cCView, item);
                    }
                    cCView.invalidate();
                    break;
                case 3:
                    this.pressed = null;
                    cCView.invalidate();
                    break;
            }
        }
    }

    private boolean switchTouch(CCView cCView, MotionEvent motionEvent, int i, float f, float f2) {
        float f3 = f - (this.rect.left - this.to.left);
        float f4 = this.scroll + (f2 - (this.rect.top - this.to.top));
        if (i == 0) {
            this.swDown = null;
            Item itemAt = this.rect.contains(f, f2) ? itemAt(f, f2) : null;
            if (itemAt == null || itemAt.sw == null || !itemAt.enabled || !itemAt.sw.hit(f3, f4)) {
                return false;
            }
            this.swDown = itemAt;
            this.pressed = null;
            itemAt.sw.down(f3);
            cCView.invalidate();
            return true;
        }
        Item item = this.swDown;
        if (item == null) {
            return false;
        }
        switch (i) {
            case 1:
                this.swDown = null;
                this.touchInside = false;
                int up = item.sw.up(isOn(item), item.sw.hit(f3, f4));
                if (up >= 0) {
                    if ((up == 1) != isOn(item) && item.action != null) {
                        try {
                            item.action.run();
                        } catch (Throwable th) {
                            XLog.e("menu " + item.title, th);
                        }
                        ControlCenter.refreshAll();
                        break;
                    }
                }
                break;
            case 2:
                item.sw.move(f3, this.slop > 0 ? this.slop : 8.0f * cCView.pt());
                break;
            case 3:
                this.swDown = null;
                this.touchInside = false;
                item.sw.cancel(isOn(item));
                break;
        }
        cCView.invalidate();
        return true;
    }

    private void run(CCView cCView, Item item) {
        if (!(item.switchOn != null)) {
            close(cCView);
        }
        if (item.sw != null) {
            item.sw.flip(isOn(item) ? false : true);
        }
        try {
            item.action.run();
        } catch (Throwable th) {
            XLog.e("menu " + item.title, th);
        }
        ControlCenter.refreshAll();
    }

    @Override // dev.flexy.controlcenter.Panel
    void onClosed(CCView cCView) {
        this.swDown = null;
        if (this.onDismiss != null) {
            try {
                this.onDismiss.run();
            } catch (Throwable th) {
                XLog.e("menu dismiss", th);
            }
        }
    }
}
