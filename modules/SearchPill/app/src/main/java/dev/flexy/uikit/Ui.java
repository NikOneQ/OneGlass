package dev.flexy.uikit;

import android.content.Context;
import android.graphics.Typeface;
import android.util.TypedValue;

public final class Ui {
    public static final float BODY = 17.0f;
    public static final float CAPTION = 12.0f;
    public static final float CARD_RADIUS = 26.0f;
    public static final float FOOTNOTE = 13.0f;
    public static final float LARGE_TITLE = 34.0f;
    public static final float MARGIN = 16.0f;
    public static final float ROW_HEIGHT = 52.0f;
    public static final float SUBHEAD = 15.0f;
    static final String TAG = "UiKit";
    public static final float TITLE = 17.0f;
    public final int accent;
    public String backLabel = "Back";
    public final int background;
    public final Typeface bold;
    public final int card;
    public final int cardPressed;
    public final Context context;
    public final float density;
    public final int green;
    public final int label;
    public final Typeface medium;
    public final boolean night;
    public final int red;
    public final Typeface regular;
    public final int secondaryLabel;
    public final Typeface semibold;
    public final int separator;
    public final int tertiaryLabel;
    public final int toggleTrack;
    public final int track;

    public Ui(Context context) {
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
            this.separator = -13619149;
            this.accent = -16739841;
            this.green = -13577896;
            this.red = -47814;
            this.track = 1551399040;
            this.toggleTrack = -12961218;
        } else {
            this.background = -855305;
            this.card = -1;
            this.cardPressed = -1710614;
            this.label = -16777216;
            this.secondaryLabel = -1724105661;
            this.tertiaryLabel = 1295793219;
            this.separator = -1644823;
            this.accent = -16742145;
            this.green = Rows.GREEN;
            this.red = -50384;
            this.track = 863533176;
            this.toggleTrack = -3815990;
        }
        this.regular = Typeface.create(Typeface.SANS_SERIF, 400, false);
        this.medium = Typeface.create(Typeface.SANS_SERIF, 500, false);
        this.semibold = Typeface.create(Typeface.SANS_SERIF, 600, false);
        this.bold = Typeface.create(Typeface.SANS_SERIF, 700, false);
    }

    public float dp(float v) {
        return v * density;
    }

    public int px(float v) {
        return Math.round(v * density);
    }

    public float sp(float v) {
        return TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, v,
                context.getResources().getDisplayMetrics());
    }

    public static int alpha(int color, float a) {
        int al = Math.round(((color >>> 24) & 0xFF) * Math.max(0f, Math.min(1f, a)));
        return (al << 24) | (color & 0xFFFFFF);
    }

    public static int mix(int a, int b, float t) {
        t = Math.max(0f, Math.min(1f, t));
        int aa = (a >>> 24) & 0xFF;
        int ar = (a >> 16) & 0xFF;
        int ag = (a >> 8) & 0xFF;
        int ab = a & 0xFF;
        int ba = (b >>> 24) & 0xFF;
        int br = (b >> 16) & 0xFF;
        int bg = (b >> 8) & 0xFF;
        int bb = b & 0xFF;
        return (Math.round(aa + (ba - aa) * t) << 24) | (Math.round(ar + (br - ar) * t) << 16)
                | (Math.round(ag + (bg - ag) * t) << 8) | Math.round(ab + (bb - ab) * t);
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

        void snap(float v) {
            value = v;
            target = v;
            velocity = 0f;
        }

        boolean settled() {
            return value == target && velocity == 0f;
        }

        boolean step(float dt) {
            if (value == target && velocity == 0f) return false;
            float c = 2f * damping * (float) Math.sqrt(stiffness);
            float t = Math.min(dt, 1f / 15f);
            int n = Math.max(1, (int) Math.ceil(t * 480f));
            float h = t / n;
            for (int i = 0; i < n; i++) {
                velocity += (-stiffness * (value - target) - c * velocity) * h;
                value += velocity * h;
            }
            if (Math.abs(value - target) < threshold && Math.abs(velocity) < threshold * 10f) {
                value = target;
                velocity = 0f;
                return false;
            }
            return true;
        }
    }

    static final class Clock {
        private long last;

        Clock() {
        }

        float tick() {
            long now = System.nanoTime();
            float dt = last == 0 ? 1f / 120f : (now - last) / 1e9f;
            last = now;
            return Math.max(1f / 240f, Math.min(1f / 15f, dt));
        }

        void reset() {
            last = 0;
        }
    }
}
