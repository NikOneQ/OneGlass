package dev.flexy.controlcenter;

import android.graphics.Typeface;
import android.text.TextPaint;

/* loaded from: classes.dex */
final class ConnFit {
    private Typeface face;
    String line1;
    String line2;
    private float maxPx = -1.0f;
    private float minPt;
    float size;
    private float sizePt;
    private String src;
    private boolean two;
    private int weight;

    ConnFit() {
    }

    boolean wrapped() {
        return this.line2 != null;
    }

    boolean fit(CCView cCView, String str, float f, float f2, int i, float f3, boolean z) {
        int i2 = -1;
        TextPaint text = cCView.text(f, i, -1);
        Typeface typeface = text.getTypeface();
        if (eq(str, this.src) && f3 == this.maxPx && f == this.sizePt && f2 == this.minPt && i == this.weight && z == this.two && typeface == this.face) {
            return false;
        }
        this.src = str;
        this.maxPx = f3;
        this.sizePt = f;
        this.minPt = f2;
        this.weight = i;
        this.two = z;
        this.face = typeface;
        this.line1 = str;
        this.line2 = null;
        this.size = f;
        if (str == null || str.isEmpty() || f3 <= 0.0f) {
            return true;
        }
        if (text.measureText(str) <= f3) {
            return true;
        }
        float f4 = f;
        while (f4 > f2) {
            f4 = Math.max(f2, f4 - 0.25f);
            if (cCView.text(f4, i, -1).measureText(str) <= f3) {
                this.size = f4;
                return true;
            }
        }
        if (z) {
            TextPaint text2 = cCView.text(f, i, -1);
            int indexOf = str.indexOf(32);
            while (indexOf > 0 && text2.measureText(str, 0, indexOf) <= f3) {
                i2 = indexOf;
                indexOf = str.indexOf(32, indexOf + 1);
            }
            int indexOf2 = i2 < 0 ? str.indexOf(32) : i2;
            String trim = indexOf2 > 0 ? str.substring(indexOf2 + 1).trim() : "";
            if (!trim.isEmpty()) {
                this.line1 = str.substring(0, indexOf2);
                this.line2 = trim;
                return true;
            }
        }
        this.size = f2;
        return true;
    }

    static float widestWord(CCView cCView, String str, float f, int i) {
        float f2 = 0.0f;
        if (str != null && !str.isEmpty()) {
            TextPaint text = cCView.text(f, i, -1);
            int i2 = 0;
            while (i2 < str.length()) {
                int indexOf = str.indexOf(32, i2);
                int length = indexOf < 0 ? str.length() : indexOf;
                if (length > i2) {
                    f2 = Math.max(f2, text.measureText(str, i2, length));
                }
                if (indexOf < 0) {
                    break;
                }
                i2 = indexOf + 1;
            }
        }
        return f2;
    }

    private static boolean eq(String str, String str2) {
        return str == null ? str2 == null : str.equals(str2);
    }
}
