package dev.flexy.controlcenter;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.text.TextPaint;
import dev.flexy.controlcenter.Controls;

/* loaded from: classes.dex */
final class StatusRow {
    static final String ALARM = "status.alarm";
    private static final float ALARM_DY = -0.72f;
    private static final float BADGE = 12.0f;
    private static final float BADGE_DIGIT = 7.9f;
    private static final float BADGE_DIGIT_DY = 2.77f;
    private static final float BADGE_R = 2.3f;
    private static final float BADGE_STROKE = 1.0f;
    private static final float BADGE_TEXT_GAP = 4.3f;
    private static final float BARS_BADGE_GAP = 3.9f;
    private static final float BARS_BOTTOM = 6.3f;
    private static final float BARS_INK_W = 20.179998f;
    private static final float BARS_TEXT_GAP = 4.5f;
    private static final float BAR_PITCH = 5.54f;
    private static final float BAR_W = 3.56f;
    private static final int BATTERY_EMPTY = 1593835519;
    private static final float BATTERY_H = 13.4f;
    private static final float BATTERY_NUB_GAP = 1.3f;
    private static final float BATTERY_NUB_H = 4.64f;
    private static final float BATTERY_NUB_W = 1.96f;
    private static final float BATTERY_R = 4.2f;
    private static final float BATTERY_W = 26.7f;
    private static final float CARRIER_MAX = 120.0f;
    private static final float CARRIER_MIN = 24.0f;
    private static final float DIM = 0.25f;
    private static final float EXTRA_GAP = 6.52f;
    private static final float EXTRA_INSET = 1.54f;
    private static final float HEADPHONES_DY = -0.24f;
    private static final float ICON_GAP = 5.5f;
    private static final float LEFT_RIGHT_GAP = 10.0f;
    private static final float NO_SIM_DOT = 3.3f;
    private static final float NO_SIM_PITCH = 5.5f;
    private static final float PCT_GAP = 5.1f;
    static final float PITCH = 21.5f;
    private static final float SIM_GROUP_GAP = 11.0f;
    private static final float STATUS_AIRPLANE = 16.0f;
    private static final float STATUS_BELL = 16.0f;
    private static final float STATUS_MOON = 15.0f;
    private static final float STATUS_ROTATION = 16.0f;
    static final float TEXT = 14.66f;
    private static final float TEXT_AFTER = 4.7f;
    private static final float TEXT_DY = 5.0f;
    private static final float TYPE_GAP = 4.3f;
    static final String VPN = "VPN";
    private static final float VPN_H = 13.0f;
    private static final float VPN_R = 3.4f;
    private static final float VPN_STROKE = 1.3f;
    private static final float VPN_TEXT = 9.0f;
    private static final float VPN_TEXT_DY = 3.2f;
    private static final float VPN_W = 28.2f;
    private static boolean registered;
    private Typeface inkFace;
    private String inkOf;
    private float inkSize;
    private String pctText;
    private boolean routeHeadphones;
    private String routeOf;
    private static final float[] BAR_H = {4.89f, 6.84f, 9.78f, 12.71f};
    private static final float[] INK_HEADPHONES = {11.73f, 12.08f};
    private static final float[] INK_ALARM = {10.85f, 11.9f};
    private static final String[] DIGITS = {"1", "2", "3", "4"};
    private static final float[] STATUS_INK_WIFI = {16.35f, 12.35f};
    private static final float[] STATUS_INK_ROTATION = {12.4f, 11.7f};
    private static final float[] STATUS_INK_AIRPLANE = {12.6f, 11.2f};
    private static final float[] STATUS_INK_BELL = {10.9f, 11.6f};
    private static final float[] STATUS_INK_FOCUS = {10.7f, 10.7f};
    private final RectF box = new RectF();
    private final RectF nub = new RectF();
    private final Paint stroke = new Paint(1);
    private int pctOf = Integer.MIN_VALUE;
    private final Path inkPath = new Path();
    private final RectF ink = new RectF();

    StatusRow() {
        this.stroke.setStyle(Paint.Style.STROKE);
        register();
    }

    static boolean twoLines(Controls.State state) {
        return state != null && state.hasSim && !state.airplane && state.dual();
    }

    private static void register() {
        if (!registered) {
            registered = true;
            try {
                GlyphData.add(ALARM, true, "M524.52-457.13v-138.35q0-18.69-12.91-31.61Q498.7-640 480-640t-31.61 12.91q-12.91 12.92-12.91 31.61v153.91q0 10.83 3.85 20.31 3.84 9.48 11.54 17.17l105.22 105.22q12.69 12.7 31.67 12.41 18.98-.28 31.67-12.97 12.7-12.7 12.7-31.68t-12.7-31.67l-94.91-94.35ZM480-60.78q-78.39 0-147.57-29.91-69.17-29.92-120.5-81.24-51.32-51.33-81.24-120.5-29.91-69.18-29.91-147.57 0-78.39 29.91-147.57 29.92-69.17 81.24-120.5 51.33-51.32 120.5-81.24 69.18-29.91 147.57-29.91 78.39 0 147.57 29.91 69.17 29.92 120.5 81.24 51.32 51.33 81.24 120.5 29.91 69.18 29.91 147.57 0 78.39-29.91 147.57-29.92 69.17-81.24 120.5-51.33 51.32-120.5 81.24Q558.39-60.78 480-60.78ZM61.09-673.09q-12.7-12.69-12.42-31.39.29-18.69 12.98-31.39L184.7-858.91q12.69-12.7 31.1-12.7 18.42 0 31.11 12.7 12.7 12.69 12.7 31.39 0 18.69-12.7 31.39L123.87-673.09q-12.7 12.7-31.39 12.7-18.7 0-31.39-12.7Zm837.82 0q-12.69 12.7-31.39 12.7-18.69 0-31.39-12.7L713.09-796.13q-12.7-12.7-12.7-31.39 0-18.7 12.7-31.39 12.69-12.7 31.39-12.42 18.69.29 31.39 12.98L898.91-735.3q12.7 12.69 12.7 31.1 0 18.42-12.7 31.11Z", null, 0.0f);
                Symbols.add(ALARM, "alarm.fill", 1049646);
            } catch (Throwable th) {
                XLog.e("status glyphs", th);
            }
        }
    }

    void languageChanged() {
        this.pctText = null;
    }

    void draw(Canvas canvas, CCView cCView, float f) {
        draw(canvas, canvas, cCView, f);
    }

    void draw(Canvas canvas, Canvas canvas2, CCView cCView, float f) {
        boolean z;
        Controls.State state = Controls.now;
        float pt = cCView.pt();
        boolean landscape = cCView.landscape();
        int alpha = Style.alpha(-1, f);
        boolean twoLines = twoLines(state);
        boolean headphones = headphones();
        boolean z2 = headphones || state.alarm;
        boolean z3 = twoLines && cCView.statusTwoLines();
        float statusRowY = cCView.statusRowY();
        float f2 = statusRowY + (PITCH * pt);
        float gridRight = landscape ? cCView.gridRight() - (4.6f * pt) : cCView.sx(351.14f);
        float drawRight = drawRight(canvas2, cCView, state, gridRight, statusRowY, f, alpha);
        if (z2) {
            if (z3) {
                gridRight = drawExtras(canvas2, cCView, gridRight - (EXTRA_INSET * pt), f2, headphones, state.alarm, alpha);
            } else {
                drawRight = drawExtras(canvas2, cCView, drawRight - (5.5f * pt), statusRowY, headphones, state.alarm, alpha);
            }
        }
        float f3 = drawRight - (LEFT_RIGHT_GAP * pt);
        float f4 = z3 ? gridRight - (LEFT_RIGHT_GAP * pt) : f3;
        float gridLeft = landscape ? cCView.gridLeft() + (5.8f * pt) : cCView.sx(42.87f);
        if (state.airplane) {
            Glyphs.drawInk(canvas, "airplane", gridLeft + ((STATUS_INK_AIRPLANE[0] * pt) / 2.0f), statusRowY, STATUS_INK_AIRPLANE[0] * pt, STATUS_INK_AIRPLANE[1] * pt, 16.0f * pt, alpha);
            drawTail(canvas, cCView, state, gridLeft + ((STATUS_INK_AIRPLANE[0] + TEXT_AFTER) * pt), statusRowY, alpha, f);
            return;
        }
        if (!state.hasSim) {
            float f5 = NO_SIM_DOT * pt;
            int alpha2 = Style.alpha(-1, 0.28f * f);
            for (int i = 0; i < 4; i++) {
                cCView.fillCircle(canvas, (f5 / 2.0f) + gridLeft + (i * 5.5f * pt), statusRowY + (3.5f * pt), f5 / 2.0f, alpha2);
            }
            float f6 = gridLeft + (25.5f * pt);
            drawTail(canvas, cCView, state, f6 + cCView.drawText(canvas, Text.NO_SIM_SHORT, f6, statusRowY + (TEXT_DY * pt), TEXT, 500, alpha, CARRIER_MAX * pt, true) + (TEXT_AFTER * pt), statusRowY, alpha, f);
            return;
        }
        if (!twoLines) {
            drawBars(canvas, cCView, gridLeft, statusRowY, state.inService ? Math.max(0, Math.min(4, state.cellLevel)) : 0, f);
            drawText(canvas, cCView, state, gridLeft + (24.679998f * pt), statusRowY, state.carrier, type(state, state.inService), true, f3, alpha, f);
            return;
        }
        boolean z4 = state.dataSub == state.subB;
        int i2 = state.slotA;
        int i3 = state.levelA;
        boolean z5 = state.serviceA;
        String str = state.carrierA;
        int i4 = state.subA;
        if (z3) {
            z = !z4;
        } else {
            z = false;
        }
        float drawSim = drawSim(canvas, cCView, state, gridLeft, statusRowY, i2, 0, i3, z5, str, i4, z, f3, alpha, f);
        if (z3) {
            drawSim(canvas, cCView, state, gridLeft, f2, state.slotB, 1, state.levelB, state.serviceB, state.carrierB, state.subB, z4, f4, alpha, f);
        } else {
            drawTail(canvas, cCView, state, drawSim(canvas, cCView, state, drawSim + (BARS_BOTTOM * pt), statusRowY, state.slotB, 1, state.levelB, state.serviceB, state.carrierB, state.subB, false, f3, alpha, f), statusRowY, alpha, f);
        }
    }

    private boolean headphones() {
        String str;
        try {
            str = MediaRoute.glyph();
        } catch (Throwable th) {
            str = null;
        }
        if (str != this.routeOf) {
            this.routeOf = str;
            this.routeHeadphones = str != null && ("headphones".equals(str) || str.equals("media.earbuds") || str.startsWith("media.airpods") || str.startsWith("media.beats"));
        }
        return this.routeHeadphones;
    }

    private static String type(Controls.State state, boolean z) {
        if (!state.data || state.airplane || state.wifiConnected || !z) {
            return null;
        }
        return ConnTelephony.label();
    }

    private void drawBars(Canvas canvas, CCView cCView, float f, float f2, int i, float f3) {
        float pt = cCView.pt();
        float f4 = BAR_W * pt;
        float f5 = f2 + (BARS_BOTTOM * pt);
        int i2 = 0;
        while (true) {
            int i3 = i2;
            if (i3 < 4) {
                float f6 = (i3 * BAR_PITCH * pt) + f;
                this.box.set(f6, f5 - (BAR_H[i3] * pt), f6 + f4, f5);
                canvas.drawRoundRect(this.box, f4 / 2.0f, f4 / 2.0f, cCView.flat(Style.alpha(-1, (i3 < i ? BADGE_STROKE : DIM) * f3)));
                i2 = i3 + 1;
            } else {
                return;
            }
        }
    }

    private float drawSim(Canvas canvas, CCView cCView, Controls.State state, float f, float f2, int i, int i2, int i3, boolean z, String str, int i4, boolean z2, float f3, int i5, float f4) {
        float pt = cCView.pt();
        drawBars(canvas, cCView, f, f2, z ? Math.max(0, Math.min(4, i3)) : 0, f4);
        float f5 = f + (24.079998f * pt);
        String[] strArr = DIGITS;
        if (i < 0 || i >= DIGITS.length) {
            i = i2;
        }
        return drawText(canvas, cCView, state, drawBadge(canvas, cCView, f5, f2, BADGE, BADGE, BADGE_STROKE, BADGE_R, strArr[i], BADGE_DIGIT, BADGE_DIGIT_DY, i5) + (4.3f * pt), f2, str, i4 == state.dataSub ? type(state, z) : null, z2, f3, i5, f4);
    }

    private float drawText(Canvas canvas, CCView cCView, Controls.State state, float f, float f2, String str, String str2, boolean z, float f3, int i, float f4) {
        float f5;
        float f6;
        boolean z2;
        float f7;
        float pt = cCView.pt();
        float f8 = f2 + (TEXT_DY * pt);
        if (str2 == null) {
            f5 = 0.0f;
        } else {
            f5 = cCView.text(TEXT, 500, i).measureText(str2);
        }
        float min = Math.min(CARRIER_MAX * pt, Math.max(CARRIER_MIN * pt, (f3 - f) - ((z ? tailWidth(state, pt) : 0.0f) + (str2 != null ? (4.3f * pt) + f5 : 0.0f))));
        boolean z3 = false;
        if (str == null || str.length() <= 0) {
            f6 = f;
        } else {
            float drawText = cCView.drawText(canvas, str, f, f8, TEXT, 500, i, min, true) + f;
            if (str2 != null) {
                drawText += 4.3f * pt;
            }
            z3 = true;
            f6 = drawText;
        }
        if (str2 != null) {
            canvas.drawText(str2, f6, f8, cCView.text(TEXT, 500, i));
            f7 = f6 + f5;
            z2 = true;
        } else {
            z2 = z3;
            f7 = f6;
        }
        if (z2) {
            f7 += TEXT_AFTER * pt;
        }
        return z ? drawTail(canvas, cCView, state, f7, f2, i, f4) : f7;
    }

    private static float tailWidth(Controls.State state, float f) {
        float f2 = 0.0f;
        if (state.wifi && state.wifiConnected) {
            f2 = 0.0f + ((STATUS_INK_WIFI[0] + TEXT_AFTER) * f);
        }
        return state.vpn ? f2 + (VPN_W * f) : f2;
    }

    private float drawTail(Canvas canvas, CCView cCView, Controls.State state, float f, float f2, int i, float f3) {
        float f4;
        float pt = cCView.pt();
        if (state.wifi && state.wifiConnected) {
            float f5 = f + ((STATUS_INK_WIFI[0] * pt) / 2.0f);
            if (state.wifiLevel >= 3) {
                Glyphs.drawInk(canvas, "wifi", f5, f2, STATUS_INK_WIFI[0] * pt, STATUS_INK_WIFI[1] * pt, 16.5f * pt, i);
            } else {
                Glyphs.drawInk(canvas, "wifi", f5, f2, STATUS_INK_WIFI[0] * pt, STATUS_INK_WIFI[1] * pt, 16.5f * pt, Style.alpha(-1, DIM * f3));
                cCView.glyphPx(canvas, state.wifiLevel == 2 ? "wifi.2" : "wifi.1", f5, f2, 16.5f * pt, i);
            }
            f4 = f + ((STATUS_INK_WIFI[0] + TEXT_AFTER) * pt);
        } else {
            f4 = f;
        }
        if (state.vpn) {
            return drawBadge(canvas, cCView, f4, f2, VPN_W, VPN_H, 1.3f, VPN_R, VPN, VPN_TEXT, VPN_TEXT_DY, i) + (TEXT_AFTER * pt);
        }
        return f4;
    }

    private float drawBadge(Canvas canvas, CCView cCView, float f, float f2, float f3, float f4, float f5, float f6, String str, float f7, float f8, int i) {
        float pt = cCView.pt();
        float f9 = f3 * pt;
        float f10 = f4 * pt;
        float f11 = f5 * pt;
        this.box.set((f11 / 2.0f) + f, (f2 - (f10 / 2.0f)) + (f11 / 2.0f), (f + f9) - (f11 / 2.0f), ((f10 / 2.0f) + f2) - (f11 / 2.0f));
        this.stroke.setStrokeWidth(f11);
        this.stroke.setColor(i);
        float max = Math.max(0.0f, (f6 * pt) - (f11 / 2.0f));
        canvas.drawRoundRect(this.box, max, max, this.stroke);
        cCView.drawTextCentered(canvas, str, f + (f9 / 2.0f), f2 + (pt * f8), f7, 700, i);
        return f + f9;
    }

    private float drawRight(Canvas canvas, CCView cCView, Controls.State state, float f, float f2, float f3, int i) {
        float f4;
        float pt = cCView.pt();
        float f5 = f - (3.26f * pt);
        float f6 = BATTERY_W * pt;
        float f7 = BATTERY_H * pt;
        this.box.set(f5 - f6, f2 - (f7 / 2.0f), f5, (f7 / 2.0f) + f2);
        drawBattery(canvas, cCView, this.box, state, f3);
        float f8 = this.box.left;
        float f9 = PCT_GAP * pt;
        if (state.battery >= 0) {
            if (state.battery != this.pctOf || this.pctText == null) {
                this.pctOf = state.battery;
                int lang = Lang.lang();
                this.pctText = (lang == 1 || lang == 3) ? state.battery + " %" : state.battery + "%";
            }
            String str = this.pctText;
            TextPaint text = cCView.text(TEXT, 500, i);
            measureInk(text, str);
            float f10 = (f8 - f9) - this.ink.right;
            canvas.drawText(str, f10, (TEXT_DY * pt) + f2, text);
            f4 = 5.5f * pt;
            f8 = f10 + this.ink.left;
        } else {
            f4 = f9;
        }
        if (FocusModule.focusActive()) {
            float f11 = STATUS_INK_FOCUS[0] * pt;
            float f12 = (f8 - f4) - (f11 / 2.0f);
            Bitmap pillMask = FocusModule.pillMask();
            if (pillMask != null) {
                FocusModule.drawMask(canvas, pillMask, f12, f2, f11, STATUS_INK_FOCUS[1] * pt, i);
            } else {
                Glyphs.drawInk(canvas, FocusModule.pillGlyph(), f12, f2, f11, STATUS_INK_FOCUS[1] * pt, STATUS_MOON * pt, i);
            }
            f8 = f12 - (f11 / 2.0f);
            f4 = 5.5f * pt;
        }
        if (state.rotationLocked) {
            float f13 = STATUS_INK_ROTATION[0] * pt;
            float f14 = (f8 - f4) - (f13 / 2.0f);
            Glyphs.drawInk(canvas, "rotation.locked", f14, f2, f13, STATUS_INK_ROTATION[1] * pt, 16.0f * pt, i);
            f8 = f14 - (f13 / 2.0f);
            f4 = 5.5f * pt;
        }
        if (state.silent) {
            float f15 = STATUS_INK_BELL[0] * pt;
            float f16 = (f8 - f4) - (f15 / 2.0f);
            Glyphs.drawInk(canvas, "bell.slash", f16, f2, f15, STATUS_INK_BELL[1] * pt, 16.0f * pt, i);
            return f16 - (f15 / 2.0f);
        }
        return f8;
    }

    private void measureInk(TextPaint textPaint, String str) {
        if (str != this.inkOf || textPaint.getTextSize() != this.inkSize || textPaint.getTypeface() != this.inkFace) {
            this.inkOf = str;
            this.inkSize = textPaint.getTextSize();
            this.inkFace = textPaint.getTypeface();
            try {
                textPaint.getTextPath(str, 0, str.length(), 0.0f, 0.0f, this.inkPath);
                this.inkPath.computeBounds(this.ink, true);
            } catch (Throwable th) {
                this.ink.setEmpty();
            }
            if (this.ink.isEmpty()) {
                this.ink.set(0.0f, 0.0f, textPaint.measureText(str), 0.0f);
            }
        }
    }

    private float drawExtras(Canvas canvas, CCView cCView, float f, float f2, boolean z, boolean z2, int i) {
        float f3;
        float f4;
        float pt = cCView.pt();
        if (z2) {
            float f5 = INK_ALARM[0] * pt;
            Glyphs.drawInkFit(canvas, ALARM, f - (f5 / 2.0f), f2 + (ALARM_DY * pt), f5, INK_ALARM[1] * pt, i);
            f3 = f - ((EXTRA_GAP * pt) + f5);
        } else {
            f3 = f;
        }
        if (z) {
            float f6 = INK_HEADPHONES[0] * pt;
            Glyphs.drawInkFit(canvas, "route.headphones", f3 - (f6 / 2.0f), f2 + (HEADPHONES_DY * pt), f6, INK_HEADPHONES[1] * pt, i);
            f4 = f3 - ((EXTRA_GAP * pt) + f6);
        } else {
            f4 = f3;
        }
        return f4 + (EXTRA_GAP * pt);
    }

    private void drawBattery(Canvas canvas, CCView cCView, RectF rectF, Controls.State state, float f) {
        int i;
        float pt = cCView.pt();
        float f2 = BATTERY_R * pt;
        int max = Math.max(0, Math.min(100, state.battery < 0 ? 100 : state.battery));
        if (state.charging) {
            i = -13318311;
        } else if (state.powerSave) {
            i = -13312;
        } else {
            i = max <= 20 ? -51140 : -1;
        }
        float width = rectF.left + ((rectF.width() * max) / 100.0f);
        if (width < rectF.right) {
            int save = canvas.save();
            canvas.clipRect(width, rectF.top, rectF.right, rectF.bottom);
            canvas.drawRoundRect(rectF, f2, f2, cCView.flat(Style.alpha(BATTERY_EMPTY, f)));
            canvas.restoreToCount(save);
        }
        if (width > rectF.left) {
            int save2 = canvas.save();
            canvas.clipRect(rectF.left, rectF.top, width, rectF.bottom);
            canvas.drawRoundRect(rectF, f2, f2, cCView.flat(Style.alpha(i, f)));
            canvas.restoreToCount(save2);
        }
        float f3 = BATTERY_NUB_W * pt;
        float f4 = (BATTERY_NUB_H * pt) / 2.0f;
        float f5 = (pt * 1.3f) + rectF.right;
        this.nub.set(f5 - f3, rectF.centerY() - f4, f3 + f5, rectF.centerY() + f4);
        canvas.drawArc(this.nub, -90.0f, 180.0f, true, cCView.flat(Style.alpha(BATTERY_EMPTY, f)));
        if (state.charging) {
            cCView.glyphPx(canvas, "bolt", rectF.centerX(), rectF.centerY(), rectF.height() * 1.15f, Style.alpha(max > 45 ? -16777216 : -1, f));
        }
    }
}
