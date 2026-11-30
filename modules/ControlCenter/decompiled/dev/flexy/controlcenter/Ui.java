package dev.flexy.controlcenter;

import android.content.Context;
import android.graphics.Typeface;
import android.util.TypedValue;

/* loaded from: classes.dex */
final class Ui {
    static final float BODY = 17.0f;
    static final float CAPTION = 12.0f;
    static final float FOOTNOTE = 13.0f;
    static final float LARGE_TITLE = 34.0f;
    static final float SUBHEAD = 15.0f;
    static final float TITLE = 17.0f;
    final int accent;
    final int background;
    final Typeface bold;
    final int card;
    final int cardPressed;
    final Context context;
    final float density;
    final int green;
    final int label;
    final Typeface medium;
    final boolean night;
    final int red;
    final Typeface regular;
    final int secondaryLabel;
    final int segmentThumb;
    final int segmentTrack;
    final Typeface semibold;
    final int separator;
    final int tertiaryLabel;
    final int track;

    Ui(Context context) {
        this.context = context;
        this.night = (context.getResources().getConfiguration().uiMode & 48) == 32;
        this.density = context.getResources().getDisplayMetrics().density;
        if (this.night) {
            this.background = -16777216;
            this.card = -14935010;
            this.cardPressed = -13882322;
            this.label = -1;
            this.secondaryLabel = -1712591883;
            this.tertiaryLabel = 1307306997;
            this.separator = -13092806;
            this.accent = -16739841;
            this.green = -13577896;
            this.red = -47814;
            this.track = 1551399040;
            this.segmentTrack = 1031173760;
            this.segmentThumb = -10263706;
        } else {
            this.background = -855305;
            this.card = -1;
            this.cardPressed = -1710614;
            this.label = -16777216;
            this.secondaryLabel = -1724105661;
            this.tertiaryLabel = 1295793219;
            this.separator = -3750200;
            this.accent = -16742145;
            this.green = -13318311;
            this.red = -50384;
            this.track = 863533176;
            this.segmentTrack = 527857280;
            this.segmentThumb = -1;
        }
        this.regular = Typeface.create(Typeface.SANS_SERIF, 400, false);
        this.medium = Typeface.create(Typeface.SANS_SERIF, 500, false);
        this.semibold = Typeface.create(Typeface.SANS_SERIF, 600, false);
        this.bold = Typeface.create(Typeface.SANS_SERIF, 700, false);
    }

    float dp(float f) {
        return this.density * f;
    }

    int px(float f) {
        return Math.round(this.density * f);
    }

    float sp(float f) {
        return TypedValue.applyDimension(2, f, this.context.getResources().getDisplayMetrics());
    }

    static int alpha(int i, float f) {
        return (Math.round(((i >>> 24) & 255) * Math.max(0.0f, Math.min(1.0f, f))) << 24) | (16777215 & i);
    }

    static int mix(int i, int i2, float f) {
        float max = Math.max(0.0f, Math.min(1.0f, f));
        return Math.round((max * ((i2 & 255) - r4)) + (i & 255)) | (Math.round(((((i2 >>> 24) & 255) - r1) * max) + ((i >>> 24) & 255)) << 24) | (Math.round(((((i2 >> 16) & 255) - r2) * max) + ((i >> 16) & 255)) << 16) | (Math.round(((i >> 8) & 255) + ((((i2 >> 8) & 255) - r3) * max)) << 8);
    }

    static final class Spring {
        float damping;
        float stiffness;
        float target;
        final float threshold;
        float value;
        float velocity;

        Spring(float f, float f2, float f3) {
            this.damping = f;
            this.stiffness = f2;
            this.threshold = f3;
        }

        void snap(float f) {
            this.value = f;
            this.target = f;
            this.velocity = 0.0f;
        }

        boolean settled() {
            return this.value == this.target && this.velocity == 0.0f;
        }

        boolean step(float f) {
            if (this.value == this.target && this.velocity == 0.0f) {
                return false;
            }
            float sqrt = ((float) Math.sqrt(this.stiffness)) * 2.0f * this.damping;
            float min = Math.min(f, 0.06666667f);
            int max = Math.max(1, (int) Math.ceil(480.0f * min));
            float f2 = min / max;
            for (int i = 0; i < max; i++) {
                this.velocity += (((-this.stiffness) * (this.value - this.target)) - (this.velocity * sqrt)) * f2;
                this.value += this.velocity * f2;
            }
            if (Math.abs(this.value - this.target) >= this.threshold || Math.abs(this.velocity) >= this.threshold * 10.0f) {
                return true;
            }
            this.value = this.target;
            this.velocity = 0.0f;
            return false;
        }
    }

    static final class Clock {
        private long last;

        Clock() {
        }

        float tick() {
            long nanoTime = System.nanoTime();
            float f = this.last == 0 ? 0.008333334f : (nanoTime - this.last) / 1.0E9f;
            this.last = nanoTime;
            return Math.max(0.004166667f, Math.min(0.06666667f, f));
        }

        void reset() {
            this.last = 0L;
        }
    }
}
