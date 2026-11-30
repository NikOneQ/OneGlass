package dev.flexy.searchpill;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.Intent;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import java.lang.reflect.Method;
import java.util.Locale;

final class PillView extends FrameLayout {
    private static final long DOTS_HOLD_MS = 900;
    static final int LABEL_WEIGHT = 700;
    static final float MAGNIFIER = 1.08f;
    static final String REFERENCE = "Search";
    static final float TEXT_OF_SETTING = 0.871f;
    private ValueAnimator dotsAnimator;
    private final Runnable dotsOff;
    private boolean dotsWanted;
    private int labelWidth;
    private final GradientDrawable shape;

    PillView(Context context) {
        super(context);
        this.shape = new GradientDrawable();
        this.labelWidth = -1;
        this.dotsOff = PillView$$Lambda$1.lambdaFactory$(this);
        this.shape.setColor(1081111158);
        this.shape.setCornerRadius(10000.0f);
        setBackground(this.shape);
        Content content = new Content(context, this);
        addView(content, new FrameLayout.LayoutParams(-1, -1));
        setClickable(true);
        setContentDescription(content.label);
        setOnClickListener(PillView$$Lambda$2.lambdaFactory$(this));
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        this.shape.setCornerRadius(i2 / 2.0f);
    }

    private Content content() {
        return (Content) getChildAt(0);
    }

    void setText(String str) {
        Content content = content();
        if (str != null && !str.equals(content.label)) {
            content.label = str;
            setContentDescription(str);
            content.invalidate();
        }
    }

    void setSize(int i, int i2) {
        this.labelWidth = i;
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (layoutParams != null) {
            if (layoutParams.height != i2) {
                layoutParams.height = i2;
                layoutParams.width = targetWidth(i2);
                setLayoutParams(layoutParams);
                return;
            }
            applyWidth();
        }
    }

    private int targetWidth(int i) {
        Content content = content();
        float max = content.pages > 1 ? Math.max(0.0f, Math.min(1.0f, content.dots)) : 0.0f;
        if (this.labelWidth <= 0 || max <= 0.0f) {
            return this.labelWidth;
        }
        return Math.round((max * (dotsWidth(content.pages, i) - this.labelWidth)) + this.labelWidth);
    }

    private float dotsWidth(int i, int i2) {
        float f = i2 * 0.2f;
        float min = (0.9f * i2) + f + ((Math.min(i, 5) - 1) * f * 2.3f);
        int i3 = getResources().getDisplayMetrics().widthPixels;
        return Math.max(i2, Math.min(min, i3 > 0 ? i3 * 0.8f : min));
    }

    private void applyWidth() {
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (layoutParams != null && this.labelWidth > 0) {
            int targetWidth = targetWidth(getHeight() > 0 ? getHeight() : layoutParams.height);
            if (targetWidth > 0) {
                if (layoutParams.width != targetWidth || getWidth() != targetWidth) {
                    layoutParams.width = targetWidth;
                    if (getWidth() > 0 && !isLayoutRequested()) {
                        setRight(getLeft() + targetWidth);
                        View childAt = getChildAt(0);
                        if (childAt != null) {
                            childAt.setRight(targetWidth + childAt.getLeft());
                        }
                        invalidate();
                        Object parent = getParent();
                        if (parent instanceof View) {
                            ((View) parent).invalidate();
                            return;
                        }
                        return;
                    }
                    requestLayout();
                }
            }
        }
    }

    void setLabel(Typeface typeface, float f) {
        Content content = content();
        Paint paint = content.ink;
        if (typeface == null) {
            typeface = Typeface.create(Typeface.DEFAULT, LABEL_WEIGHT, false);
        }
        paint.setTypeface(typeface);
        content.textSize = TEXT_OF_SETTING * f;
        content.invalidate();
    }

    void setPages(int i, float f) {
        Content content = content();
        if (content.pages != i || Math.abs(content.page - f) >= 0.002f) {
            boolean z = content.pages != i;
            content.pages = i;
            content.page = f;
            if (content.dots > 0.0f) {
                content.invalidate();
                if (z) {
                    applyWidth();
                }
            }
        }
    }

    void pagesMoved() {
        if (content().pages > 1) {
            removeCallbacks(this.dotsOff);
            postDelayed(this.dotsOff, DOTS_HOLD_MS);
            showDots(true);
        }
    }

    public void showDots(boolean z) {
        if (this.dotsWanted != z) {
            this.dotsWanted = z;
            Content content = content();
            if (this.dotsAnimator != null) {
                this.dotsAnimator.cancel();
            }
            float[] fArr = new float[2];
            fArr[0] = content.dots;
            fArr[1] = z ? 1.0f : 0.0f;
            ValueAnimator ofFloat = ValueAnimator.ofFloat(fArr);
            ofFloat.setDuration(z ? 260L : 320L);
            ofFloat.setInterpolator(new DecelerateInterpolator(1.5f));
            ofFloat.addUpdateListener(PillView$$Lambda$3.lambdaFactory$(this, content));
            this.dotsAnimator = ofFloat;
            ofFloat.start();
        }
    }

    static /* synthetic */ void lam$showDots$2(PillView pillView, Content content, ValueAnimator valueAnimator) {
        content.dots = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        content.invalidate();
        pillView.applyWidth();
    }

    boolean liquidGlass() {
        Drawable background = getBackground();
        return background != null && background.getClass().getName().contains("SearchGlass");
    }

    int widthFor(int i, int i2) {
        Content content = content();
        return Math.max(Math.round(i2 * 1.6f), Math.round(content.contentWidth(content.label, i2) + (i - content.contentWidth(REFERENCE, i2))));
    }

    static String label(Locale locale) {
        String country;
        String language = locale.getLanguage();
        country = locale.getCountry();
        switch (language) {
            case "ru":
                return "Поиск";
            case "uk":
                return "Пошук";
            case "be":
                return "Пошук";
            case "kk":
                return "Іздеу";
            case "fr":
                return "Rechercher";
            case "de":
                return "Suchen";
            case "es":
                return "Buscar";
            case "pt":
                return "PT".equals(country) ? "Pesquisar" : "Buscar";
            case "it":
                return "Cerca";
            case "nl":
                return "Zoek";
            case "pl":
                return "Szukaj";
            case "cs":
                return "Hledat";
            case "tr":
                return "Ara";
            case "in":
            case "id":
                return "Cari";
            case "ms":
                return "Cari";
            case "vi":
                return "Tìm kiếm";
            case "ar":
                return "بحث";
            case "iw":
            case "he":
                return "חיפוש";
            case "ja":
                return "検索";
            case "ko":
                return "검색";
            case "zh":
                return ("TW".equals(country) || "HK".equals(country) || "MO".equals(country) || "Hant".equals(locale.getScript())) ? "搜尋" : "搜索";
            default:
                return REFERENCE;
        }
    }

    static int[] size(int i) {
        return new int[]{Math.round(i * 0.2105f), Math.round(i * 0.0714f)};
    }

    static final class Content extends View {
        static final float DOT = 0.2f;
        private static final int DOT_OFF = 1308622847;
        private static final int DOT_ON = -637534209;
        static final float DOT_PITCH = 2.3f;
        static final float EDGE_SHRINK = 0.45f;
        static final int FILL = 1081111158;
        private static final int INK = -1006632961;
        static final int MAX_DOTS = 5;
        private static final int RIM = 1090519039;
        private static boolean reported;
        private Drawable blur;
        private boolean blurTried;
        private final Rect capBounds;
        private final Paint dot;
        float dots;
        private final Paint glass;
        final Paint ink;
        String label;
        float page;
        int pages;
        private final PillView pill;
        private final RectF rect;
        private final Paint rim;
        float textSize;

        Content(Context context, PillView pillView) {
            super(context);
            this.rim = new Paint(1);
            this.ink = new Paint(129);
            this.glass = new Paint(1);
            this.rect = new RectF();
            this.capBounds = new Rect();
            this.textSize = 0.4f;
            this.dot = new Paint(1);
            this.pill = pillView;
            this.rim.setStyle(Paint.Style.STROKE);
            this.rim.setColor(RIM);
            this.ink.setColor(INK);
            this.ink.setTypeface(Typeface.create(Typeface.DEFAULT, PillView.LABEL_WEIGHT, false));
            this.glass.setStyle(Paint.Style.STROKE);
            this.glass.setStrokeCap(Paint.Cap.ROUND);
            this.glass.setColor(INK);
            this.label = PillView.label(Locale.getDefault());
        }

        @Override // android.view.View
        protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            if (!this.blurTried) {
                this.blurTried = true;
                this.blur = backgroundBlur();
            }
        }

        private Drawable backgroundBlur() {
            try {
                Method declaredMethod = View.class.getDeclaredMethod("getViewRootImpl", new Class[0]);
                declaredMethod.setAccessible(true);
                Object invoke = declaredMethod.invoke(this, new Object[0]);
                if (invoke == null) {
                    return null;
                }
                Method declaredMethod2 = invoke.getClass().getDeclaredMethod("createBackgroundBlurDrawable", new Class[0]);
                declaredMethod2.setAccessible(true);
                Drawable drawable = (Drawable) declaredMethod2.invoke(invoke, new Object[0]);
                Class<?> cls = drawable.getClass();
                cls.getDeclaredMethod("setBlurRadius", Integer.TYPE).invoke(drawable, 28);
                cls.getDeclaredMethod("setColor", Integer.TYPE).invoke(drawable, 0);
                cls.getDeclaredMethod("setPorterDuffMode", PorterDuff.Mode.class).invoke(drawable, PorterDuff.Mode.SRC_OVER);
                drawable.setCallback(this);
                return drawable;
            } catch (Throwable th) {
                Log.e("background blur", th);
                return null;
            }
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            float width = getWidth();
            float height = getHeight();
            if (width > 0.0f && height > 0.0f) {
                float f2 = height / 2.0f;
                boolean liquidGlass = this.pill.liquidGlass();
                if (!reported) {
                    reported = true;
                    Log.i(liquidGlass ? "drawn as Blur Icons' liquid glass" : "drawn over the plain blur: Blur Icons does not draw this pill (" + this.pill.getBackground() + ")");
                }
                Drawable drawable = liquidGlass ? null : this.blur;
                if (drawable != null) {
                    try {
                        drawable.getClass().getDeclaredMethod("setCornerRadius", Float.TYPE).invoke(drawable, Float.valueOf(f2));
                    } catch (Throwable th) {
                    }
                    drawable.setBounds(0, 0, Math.round(width), Math.round(height));
                    drawable.setAlpha(Math.round(255.0f * Math.min(1.0f, this.pill.getAlpha())));
                    drawable.draw(canvas);
                }
                if (!liquidGlass) {
                    float max = Math.max(1.0f, 0.015f * height);
                    this.rect.set(max / 2.0f, max / 2.0f, width - (max / 2.0f), height - (max / 2.0f));
                    this.rim.setStrokeWidth(max);
                    float height2 = this.rect.height() / 2.0f;
                    canvas.drawRoundRect(this.rect, height2, height2, this.rim);
                }
                float max2 = this.pages > 1 ? Math.max(0.0f, Math.min(1.0f, this.dots)) : 0.0f;
                if (max2 > 0.004f) {
                    drawDots(canvas, width, height, max2);
                }
                if (max2 < 0.996f) {
                    int round = Math.round(195.0f * (1.0f - max2));
                    this.ink.setAlpha(round);
                    this.glass.setAlpha(round);
                    int i = -1;
                    if (max2 > 0.0f) {
                        i = canvas.save();
                        float f3 = 1.0f - (max2 * 0.12f);
                        canvas.scale(f3, f3, width / 2.0f, height / 2.0f);
                    }
                    int i2 = i;
                    this.ink.setTextSize(this.textSize * height);
                    String capOf = capOf(this.label);
                    this.ink.getTextBounds(capOf, 0, 1, this.capBounds);
                    float max3 = Math.max(1.0f, this.capBounds.height());
                    float f4 = (height / 2.0f) - ((this.capBounds.top + this.capBounds.bottom) / 2.0f);
                    float f5 = f4 + this.capBounds.top;
                    float measureText = this.ink.measureText(this.label);
                    float f6 = max3 * PillView.MAGNIFIER;
                    float f7 = (f6 - max3) / 2.0f;
                    float f8 = max3 * 0.38f;
                    float f9 = (width - ((f6 + f8) + measureText)) / 2.0f;
                    boolean rtl = rtl(this.label);
                    float f10 = rtl ? measureText + f9 + f8 : f9;
                    if (rtl) {
                        f = f9;
                    } else {
                        f = ((f9 + f6) + f8) - (capOf == this.label ? this.capBounds.left : 0);
                    }
                    float f11 = 0.16f * f6;
                    this.glass.setStrokeWidth(f11);
                    float f12 = ((0.74f * f6) - f11) / 2.0f;
                    float f13 = (f11 / 2.0f) + f10 + f12;
                    float f14 = (f5 - f7) + (f11 / 2.0f) + f12;
                    canvas.drawCircle(f13, f14, f12, this.glass);
                    float f15 = 0.7071f * f12;
                    canvas.drawLine(f13 + f15, f14 + f15, (f10 + f6) - (f11 / 2.0f), (f4 + f7) - (f11 / 2.0f), this.glass);
                    canvas.drawText(this.label, f, f4, this.ink);
                    if (i2 >= 0) {
                        canvas.restoreToCount(i2);
                    }
                }
            }
        }

        private String capOf(String str) {
            return (str.length() <= 0 || !Character.isUpperCase(str.charAt(0))) ? "H" : str;
        }

        float contentWidth(String str, float f) {
            this.ink.setTextSize(this.textSize * f);
            this.ink.getTextBounds(capOf(str), 0, 1, this.capBounds);
            float max = Math.max(1.0f, this.capBounds.height());
            return (max * 0.38f) + (PillView.MAGNIFIER * max) + this.ink.measureText(str);
        }

        private static boolean rtl(String str) {
            if (str.isEmpty()) {
                return false;
            }
            byte directionality = Character.getDirectionality(str.charAt(0));
            return directionality == 1 || directionality == 2;
        }

        private void drawDots(Canvas canvas, float f, float f2, float f3) {
            int i = this.pages;
            int min = Math.min(i, 5);
            float f4 = f2 * DOT;
            float f5 = DOT_PITCH * f4;
            float f6 = f - (0.56f * f2);
            float f7 = ((min - 1) * f5) + f4;
            if (f7 > f6 && min > 1) {
                float f8 = f6 / f7;
                f5 *= f8;
                f4 = Math.max(0.07f * f2, f4 * f8);
            }
            float f9 = (f - ((min - 1) * f5)) / 2.0f;
            float f10 = f2 / 2.0f;
            float f11 = this.page;
            float max = i > min ? Math.max(0.0f, Math.min(i - min, f11 - ((min - 1) / 2.0f))) : 0.0f;
            float max2 = Math.max(0.0f, Math.min(1.0f, max));
            float max3 = Math.max(0.0f, Math.min(1.0f, (i - min) - max));
            float f12 = 0.8f + (DOT * f3);
            int save = canvas.save();
            canvas.scale(f12, f12, f / 2.0f, f10);
            for (int i2 = 0; i2 < i; i2++) {
                float f13 = i2 - max;
                if (f13 > -1.0f && f13 < min) {
                    float min2 = Math.min(Math.min(1.0f, 1.0f + f13), Math.min(1.0f, min - f13));
                    float max4 = (1.0f - ((i > min ? Math.max(Math.max(0.0f, Math.min(1.0f, 1.0f - f13)) * max2, Math.max(0.0f, Math.min(1.0f, f13 - (min - 2))) * max3) : 0.0f) * EDGE_SHRINK)) * (f4 / 2.0f);
                    float max5 = Math.max(Math.max(Math.max(0.0f, 1.0f - Math.abs(i2 - f11)), Math.max(0.0f, 1.0f - Math.abs((i2 - f11) + i))), Math.max(0.0f, 1.0f - Math.abs((i2 - f11) - i)));
                    this.dot.setColor(16777215);
                    this.dot.setAlpha(Math.round(min2 * ((max5 * 140) + 77) * f3));
                    canvas.drawCircle((f13 * f5) + f9, f10, max4, this.dot);
                }
            }
            canvas.restoreToCount(save);
        }
    }

    public static void openSearch(Context context) {
        for (Intent intent : new Intent[]{new Intent().setClassName("com.samsung.android.app.galaxyfinder", "com.samsung.android.app.galaxyfinder.GalaxyFinderActivity"), context.getPackageManager().getLaunchIntentForPackage("com.samsung.android.app.galaxyfinder"), new Intent("android.search.action.GLOBAL_SEARCH"), new Intent("android.intent.action.WEB_SEARCH")}) {
            if (intent != null) {
                try {
                    context.startActivity(intent.addFlags(268435456));
                    Log.i("search opened with " + intent);
                    return;
                } catch (Throwable th) {
                }
            }
        }
        Log.i("no search to open");
    }
}
