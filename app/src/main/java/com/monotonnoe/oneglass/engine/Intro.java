package com.monotonnoe.oneglass.engine;

import com.monotonnoe.oneglass.R;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.WallpaperColors;
import android.app.WallpaperManager;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Insets;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.PathInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/**
 * The first start's introduction, after iOS 26's Setup Assistant: a white page (black at night)
 * with a picture, a bold title on the left and its text in grey, the choices on grey cards with
 * continuous corners, and a capsule of glass at the bottom. Each page comes in from the side over
 * the one before, which slides a third of the way out and dims, and has a glass back button.
 * Proportions from an iPhone screenshot (393 pt wide): 36 dp margins, a 26 sp title, 22 sp text
 * on 28 sp lines, 70 dp cards 18 dp apart with 25 dp corners.
 *
 * <p>Three steps: a photo for the Home screen wallpaper, the liquid glass Lock screen on or off,
 * and the restart of One UI Home and System UI with commands for Termux (root).
 *
 * <p>Shown once: on the first start after a fresh install. Never after an update (an older
 * OneGlass was installed before), and not again once seen; "Initial Setup" on the main page
 * opens it again.
 */
final class Intro extends FrameLayout {
    static final int STEP_WALLPAPER = 0;
    static final int STEP_LOCK = 1;
    static final int STEP_RESTART = 2;
    private static final int STEPS = 3;

    private static final String PREFS = "intro";
    private static final String KEY_SHOWN = "shown";

    static final String CMD_HOME = "su -c am force-stop com.sec.android.app.launcher";
    static final String CMD_SYSTEMUI = "su -c pkill -f com.android.systemui";
    private static final String TERMUX = "com.termux";

    /** The pages' push, as the settings' own (NavHost): quick out of the start, a long settle. */
    private static final long DURATION = 380;
    private static final PathInterpolator CURVE = new PathInterpolator(0.2f, 0.85f, 0.15f, 1f);

    /** The edge of the text and the cards: the bottom button's (24 dp and its 4 dp margin). */
    private static final float MARGIN = 28f;
    private static final float TITLE_SIZE = 26f;
    private static final float TEXT_SIZE = 22f;
    private static final float TEXT_LINE = 28f;
    private static final float CARD_HEIGHT = 70f;
    private static final float CARD_GAP = 18f;
    private static final float CARD_CORNER = 25f;
    private static final float CARD_TEXT_START = 56f;

    private static final int G_PHOTO = 1;
    private static final int G_PALETTE = 2;
    private static final int G_LOCK_GLASS = 3;
    private static final int G_LOCK = 4;
    private static final int G_CHEVRON = 6;
    private static final int G_CHECK = 7;
    private static final int G_COPY = 8;

    /** What the introduction asks of the settings screen it is shown over. */
    interface Host {
        void introPickWallpaper();

        void introWallpaperSettings();

        boolean introLockOn();

        void introSetLock(boolean on);

        void introFinished();
    }

    private final Ui ui;
    private final Host host;
    private final int background;
    private final int cardColor;
    private final int cardPressed;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Step[] steps = new Step[STEPS];
    private int step;
    private boolean moving;
    private float dim;
    private View coming;
    private Insets insets = Insets.NONE;

    /** The phones' wallpaper until a photo is chosen: a plain gradient. */
    private static final int[] GRADIENT = {0xFF1E3A8A, 0xFF7C3AED, 0xFFF97316};
    private static final float[] GRADIENT_STOPS = {0f, 0.55f, 1f};
    private int[] gradient = GRADIENT.clone();
    private Bitmap wallpaper;
    /** A photo was set as the wallpaper here: the pictures show it, not the colours read back. */
    private boolean photoSet;
    private Phones pairPicture;
    private Phones lockPicture;
    private Card photoCard;
    private Card lockOnCard;
    private Card lockOffCard;

    /**
     * True on the first start after a fresh install, when the introduction has not been shown.
     * After an update it never is: an older OneGlass was there (the install and update times
     * differ), and the update is remembered as seen.
     */
    static boolean wanted(Context c) {
        SharedPreferences p = c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        if (p.getBoolean(KEY_SHOWN, false)) return false;
        boolean fresh = false;
        try {
            PackageInfo info = c.getPackageManager().getPackageInfo(c.getPackageName(), 0);
            fresh = info.firstInstallTime == info.lastUpdateTime;
        } catch (Throwable ignored) {
            // Unknown: as an update.
        }
        if (!fresh) markShown(c);
        return fresh;
    }

    static void markShown(Context c) {
        c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putBoolean(KEY_SHOWN, true)
                .apply();
    }

    Intro(Ui ui, Host host, int first) {
        super(ui.context);
        this.ui = ui;
        this.host = host;
        background = ui.night ? 0xFF000000 : 0xFFFFFFFF;
        cardColor = ui.night ? 0xFF1C1C1E : 0xFFF2F2F7;
        cardPressed = ui.night ? 0xFF2C2C2E : 0xFFE5E5EA;
        setBackgroundColor(background);
        // The settings under it take no touches while it is shown.
        setClickable(true);
        steps[STEP_WALLPAPER] = buildWallpaper();
        steps[STEP_LOCK] = buildLock();
        steps[STEP_RESTART] = buildRestart();
        step = Math.max(0, Math.min(STEPS - 1, first));
        for (int i = 0; i < STEPS; i++) {
            addView(steps[i], new LayoutParams(LayoutParams.MATCH_PARENT,
                    LayoutParams.MATCH_PARENT));
            steps[i].setVisibility(i == step ? VISIBLE : INVISIBLE);
        }
        steps[step].bringToFront();
        loadWallpaper();
    }

    int step() {
        return step;
    }

    @Override
    public WindowInsets onApplyWindowInsets(WindowInsets in) {
        insets = in.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
        for (Step s : steps) s.applyInsets(insets);
        return in;
    }

    /** Back: the page before; false on the first one. */
    boolean back() {
        if (moving) return true;
        if (step == 0) return false;
        go(step - 1);
        return true;
    }

    /** Back from elsewhere (One UI's wallpapers): what the wallpaper's colours are now. */
    void onResume() {
        if (!photoSet) loadWallpaper();
    }

    // ---------------------------------------------------------------- the wallpaper

    /** The gradient the phones show until a photo is chosen: the wallpaper's own colours. */
    private void loadWallpaper() {
        Context app = ui.context.getApplicationContext();
        new Thread(() -> {
            int[] g = gradientOf(app);
            main.post(() -> {
                if (photoSet) return;
                gradient = g;
                invalidatePictures();
            });
        }, "OneGlassIntro").start();
    }

    /**
     * Top to bottom, the wallpaper's three main colours, vivid (its picture cannot be read here,
     * its colours can); without them blue, violet and orange.
     */
    private static int[] gradientOf(Context c) {
        try {
            WallpaperColors colors = WallpaperManager.getInstance(c)
                    .getWallpaperColors(WallpaperManager.FLAG_SYSTEM);
            if (colors != null) {
                int a = 0xFF000000 | colors.getPrimaryColor().toArgb();
                int b = colors.getSecondaryColor() != null
                        ? 0xFF000000 | colors.getSecondaryColor().toArgb() : GRADIENT[1];
                int d = colors.getTertiaryColor() != null
                        ? 0xFF000000 | colors.getTertiaryColor().toArgb() : GRADIENT[2];
                return new int[]{vivid(a, 0.42f), vivid(b, 0.6f), vivid(d, 0.78f)};
            }
        } catch (Throwable ignored) {
            // The colours below.
        }
        return GRADIENT.clone();
    }

    private static int vivid(int color, float value) {
        float[] hsv = new float[3];
        android.graphics.Color.colorToHSV(color, hsv);
        hsv[1] = Math.max(hsv[1], 0.55f);
        hsv[2] = value;
        return android.graphics.Color.HSVToColor(hsv);
    }

    /** A copy for the pictures: software, at most 1080 px on its long side. */
    static Bitmap small(Bitmap b) {
        float k = Math.min(1f, 1080f / Math.max(b.getWidth(), b.getHeight()));
        Bitmap s = b.getConfig() == Bitmap.Config.HARDWARE
                ? b.copy(Bitmap.Config.ARGB_8888, false) : b;
        if (k >= 1f) return s == b ? b.copy(Bitmap.Config.ARGB_8888, false) : s;
        return Bitmap.createScaledBitmap(s, Math.max(1, Math.round(s.getWidth() * k)),
                Math.max(1, Math.round(s.getHeight() * k)), true);
    }

    /** The photo is being set as the wallpaper. */
    void wallpaperSetting() {
        if (photoCard == null) return;
        photoCard.subtitle.setText(R.string.intro_wallpaper_setting);
        photoCard.setAccessory(0);
    }

    /** The photo is the wallpaper now ({@code shown}, a small copy), or null: it failed. */
    void wallpaperSet(Bitmap shown) {
        if (shown != null) {
            photoSet = true;
            wallpaper = shown;
            invalidatePictures();
        }
        if (photoCard != null) {
            photoCard.subtitle.setText(shown != null ? R.string.intro_wallpaper_set
                    : R.string.intro_wallpaper_failed);
            photoCard.subtitle.setTextColor(shown != null ? ui.secondaryLabel : ui.red);
            photoCard.setAccessory(shown != null ? G_CHECK : G_CHEVRON);
        }
    }

    private void invalidatePictures() {
        if (pairPicture != null) pairPicture.invalidate();
        if (lockPicture != null) lockPicture.invalidate();
    }

    // ---------------------------------------------------------------- the pages

    private Step buildWallpaper() {
        Step s = new Step(false);
        pairPicture = new Phones(true);
        s.picture(pairPicture);
        s.title(R.string.intro_wallpaper_title);
        s.text(R.string.intro_wallpaper_text);
        photoCard = s.card(G_PHOTO, ui.context.getString(R.string.intro_wallpaper_photo),
                ui.context.getString(R.string.intro_wallpaper_photo_sub), G_CHEVRON, false,
                () -> host.introPickWallpaper());
        s.card(G_PALETTE, ui.context.getString(R.string.intro_wallpaper_style),
                ui.context.getString(R.string.intro_wallpaper_style_sub), G_CHEVRON, false,
                () -> host.introWallpaperSettings());
        s.button(R.string.intro_continue, () -> go(STEP_LOCK));
        return s;
    }

    private Step buildLock() {
        Step s = new Step(true);
        lockPicture = new Phones(false);
        s.picture(lockPicture);
        s.title(R.string.intro_lock_title);
        s.text(R.string.intro_lock_text);
        lockOnCard = s.card(G_LOCK_GLASS, ui.context.getString(R.string.intro_lock_on),
                ui.context.getString(R.string.intro_lock_on_sub), G_CHEVRON, false,
                () -> chooseLock(true));
        lockOffCard = s.card(G_LOCK, ui.context.getString(R.string.intro_lock_off),
                ui.context.getString(R.string.intro_lock_off_sub), G_CHEVRON, false,
                () -> chooseLock(false));
        // What it is now is ticked (on, by default).
        boolean on = host.introLockOn();
        lockOnCard.setAccessory(on ? G_CHECK : G_CHEVRON);
        lockOffCard.setAccessory(on ? G_CHEVRON : G_CHECK);
        return s;
    }

    private void chooseLock(boolean on) {
        if (moving) return;
        host.introSetLock(on);
        // As iOS's lists: the choice is ticked, the page goes on.
        lockOnCard.setAccessory(on ? G_CHECK : G_CHEVRON);
        lockOffCard.setAccessory(on ? G_CHEVRON : G_CHECK);
        go(STEP_RESTART);
    }

    private Step buildRestart() {
        Step s = new Step(true);
        s.picture(new TerminalPicture());
        s.title(R.string.intro_restart_title);
        s.text(R.string.intro_restart_text);
        command(s, R.string.intro_restart_home, CMD_HOME);
        command(s, R.string.intro_restart_systemui, CMD_SYSTEMUI);
        s.footnote(R.string.intro_restart_hint);
        s.button(R.string.intro_done, () -> host.introFinished());
        Intent termux = termux();
        if (termux != null) {
            s.link(R.string.intro_open_termux, () -> {
                try {
                    ui.context.startActivity(termux);
                } catch (Throwable ignored) {
                    // Gone since: nothing to open.
                }
            });
        }
        return s;
    }

    private void command(Step s, int title, String command) {
        Card[] card = new Card[1];
        card[0] = s.card(0, ui.context.getString(title), command, G_COPY, true, () -> {
            ClipboardManager cm = ui.context.getSystemService(ClipboardManager.class);
            if (cm != null) cm.setPrimaryClip(ClipData.newPlainText("OneGlass", command));
            card[0].copied();
        });
    }

    private Intent termux() {
        try {
            return ui.context.getPackageManager().getLaunchIntentForPackage(TERMUX);
        } catch (Throwable t) {
            return null;
        }
    }

    // ---------------------------------------------------------------- moving between pages

    /** +1 left to right, -1 right to left: the side the next page comes from. */
    private float dir() {
        return getLayoutDirection() == View.LAYOUT_DIRECTION_RTL ? -1f : 1f;
    }

    private void go(int to) {
        if (moving || to == step || to < 0 || to >= STEPS) return;
        boolean forward = to > step;
        Step from = steps[step];
        Step next = steps[to];
        next.setVisibility(VISIBLE);
        next.scroll.scrollTo(0, 0);
        coming = forward ? next : from;
        coming.bringToFront();
        moving = true;
        float w = getWidth();
        float d = dir();
        ValueAnimator a = ValueAnimator.ofFloat(0f, 1f);
        a.setDuration(DURATION);
        a.setInterpolator(CURVE);
        a.addUpdateListener(an -> {
            float v = (Float) an.getAnimatedValue();
            if (forward) {
                next.setTranslationX(d * w * (1f - v));
                from.setTranslationX(-d * w * 0.3f * v);
                dim = v;
            } else {
                from.setTranslationX(d * w * v);
                next.setTranslationX(-d * w * 0.3f * (1f - v));
                dim = 1f - v;
            }
            invalidate();
        });
        a.addListener(new AnimatorListenerAdapter() {
            @Override
            public void onAnimationEnd(Animator an) {
                from.setVisibility(INVISIBLE);
                from.setTranslationX(0f);
                next.setTranslationX(0f);
                next.bringToFront();
                step = to;
                moving = false;
                coming = null;
                invalidate();
                if (next.titleView != null) {
                    next.titleView.sendAccessibilityEvent(
                            android.view.accessibility.AccessibilityEvent.TYPE_VIEW_FOCUSED);
                }
            }
        });
        a.start();
    }

    @Override
    protected boolean drawChild(Canvas canvas, View child, long drawingTime) {
        if (moving && child == coming) {
            // The page underneath dims as the other one comes over it.
            canvas.drawColor(Ui.alpha(0xFF000000, (ui.night ? 0.3f : 0.12f) * dim));
        }
        return super.drawChild(canvas, child, drawingTime);
    }

    // ---------------------------------------------------------------- a page

    private TextView text(CharSequence s, float size, Typeface face, int color) {
        TextView t = new TextView(ui.context);
        t.setText(s);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, size);
        t.setTypeface(face);
        t.setTextColor(color);
        t.setIncludeFontPadding(false);
        t.setTextAlignment(View.TEXT_ALIGNMENT_VIEW_START);
        return t;
    }

    private final class Step extends FrameLayout {
        final ScrollView scroll;
        final LinearLayout content;
        final LinearLayout bottom;
        final GlassButton back;
        TextView titleView;
        private boolean firstCard = true;

        Step(boolean withBack) {
            super(ui.context);
            setBackgroundColor(background);
            scroll = new ScrollView(ui.context);
            scroll.setVerticalScrollBarEnabled(false);
            scroll.setClipToPadding(false);
            scroll.setOverScrollMode(View.OVER_SCROLL_IF_CONTENT_SCROLLS);
            content = new LinearLayout(ui.context);
            content.setOrientation(LinearLayout.VERTICAL);
            content.setClipChildren(false);
            scroll.addView(content, new ScrollView.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            addView(scroll, new LayoutParams(LayoutParams.MATCH_PARENT,
                    LayoutParams.MATCH_PARENT));

            // The buttons stay at the bottom; what scrolls under them fades out.
            bottom = new LinearLayout(ui.context);
            bottom.setOrientation(LinearLayout.VERTICAL);
            bottom.setClipChildren(false);
            bottom.setClipToPadding(false);
            bottom.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM,
                    new int[]{background & 0x00FFFFFF, background, background}));
            addView(bottom, new LayoutParams(LayoutParams.MATCH_PARENT,
                    LayoutParams.WRAP_CONTENT, Gravity.BOTTOM));

            if (withBack) {
                back = new GlassButton(ui, null, GlassButton.GLYPH_BACK, true);
                back.setContentDescription(ui.context.getString(R.string.back));
                back.setBackdrop(c -> c.drawColor(background));
                back.setOnClickListener(v -> back());
                addView(back, new LayoutParams(LayoutParams.WRAP_CONTENT,
                        LayoutParams.WRAP_CONTENT, Gravity.TOP | Gravity.START));
            } else {
                back = null;
            }
            applyInsets(Insets.NONE);
        }

        /** The content scrolls clear of the buttons: room under it as tall as their bar. */
        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            bottom.measure(wSpec, MeasureSpec.makeMeasureSpec(MeasureSpec.getSize(hSpec),
                    MeasureSpec.AT_MOST));
            int room = bottom.getMeasuredHeight() + ui.px(8);
            if (content.getPaddingBottom() != room) {
                content.setPadding(content.getPaddingLeft(), content.getPaddingTop(),
                        content.getPaddingRight(), room);
            }
            super.onMeasure(wSpec, hSpec);
        }

        void applyInsets(Insets in) {
            content.setPadding(in.left, in.top + ui.px(56), in.right,
                    content.getPaddingBottom());
            bottom.setPadding(in.left + ui.px(24), ui.px(bottom.getChildCount() > 0 ? 28 : 0),
                    in.right + ui.px(24), in.bottom + ui.px(bottom.getChildCount() > 0 ? 10 : 0));
            if (back != null) {
                LayoutParams bp = (LayoutParams) back.getLayoutParams();
                bp.topMargin = in.top + ui.px(4);
                // GlassButton keeps 4 dp around its circle: 16 dp from the edge, as iOS's.
                bp.setMarginStart((getLayoutDirection() == LAYOUT_DIRECTION_RTL ? in.right
                        : in.left) + ui.px(12));
                back.setLayoutParams(bp);
            }
        }

        private LinearLayout.LayoutParams margins(int top) {
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.setMarginStart(ui.px(MARGIN));
            lp.setMarginEnd(ui.px(MARGIN));
            lp.topMargin = top;
            return lp;
        }

        void picture(View v) {
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.topMargin = ui.px(28);
            content.addView(v, lp);
        }

        void title(int res) {
            titleView = Intro.this.text(ui.context.getString(res), TITLE_SIZE, ui.bold,
                    ui.label);
            titleView.setAccessibilityHeading(true);
            content.addView(titleView, margins(ui.px(28)));
        }

        void text(int res) {
            boolean first = content.getChildAt(content.getChildCount() - 1) == titleView;
            TextView t = Intro.this.text(ui.context.getString(res), TEXT_SIZE, ui.regular,
                    ui.secondaryLabel);
            t.setLineHeight(Math.round(ui.sp(TEXT_LINE)));
            content.addView(t, margins(first ? ui.px(6) : ui.px(16)));
        }

        void footnote(int res) {
            TextView t = Intro.this.text(ui.context.getString(res), Ui.FOOTNOTE, ui.regular,
                    ui.secondaryLabel);
            t.setLineSpacing(0f, 1.1f);
            content.addView(t, margins(ui.px(14)));
        }

        Card card(int icon, String title, String subtitle, int accessory, boolean mono,
                  Runnable onClick) {
            Card c = new Card(icon, title, subtitle, accessory, mono);
            c.setOnClickListener(v -> {
                if (!moving) onClick.run();
            });
            content.addView(c, margins(ui.px(firstCard ? 22 : CARD_GAP)));
            firstCard = false;
            return c;
        }

        void button(int res, Runnable onClick) {
            GlassButton b = new GlassButton(ui, ui.context.getString(res),
                    GlassButton.GLYPH_NONE, false);
            b.setColors(ui.accent, 0xFFFFFFFF);
            b.setBackdrop(c -> c.drawColor(background));
            b.setOnClickListener(v -> {
                if (!moving) onClick.run();
            });
            bottom.addView(b, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
            applyInsets(insets);
        }

        void link(int res, Runnable onClick) {
            TextView t = Intro.this.text(ui.context.getString(res), Ui.BODY, ui.medium,
                    ui.accent);
            t.setGravity(Gravity.CENTER);
            t.setTextAlignment(View.TEXT_ALIGNMENT_CENTER);
            t.setPadding(0, ui.px(12), 0, ui.px(12));
            t.setClickable(true);
            t.setFocusable(true);
            t.setOnClickListener(v -> {
                if (!moving) onClick.run();
            });
            t.setOnTouchListener((v, e) -> {
                int a = e.getActionMasked();
                v.setAlpha(a == android.view.MotionEvent.ACTION_DOWN
                        || a == android.view.MotionEvent.ACTION_MOVE ? 0.4f : 1f);
                return false;
            });
            bottom.addView(t, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
            applyInsets(insets);
        }
    }

    // ---------------------------------------------------------------- a choice

    /**
     * A choice, as iOS's setup lists it: a grey card with continuous corners, a blue glyph, the
     * title (17 sp semibold) over its subtitle (15 sp, grey), and a chevron, a tick or a copy
     * glyph at the end. A command's card has no glyph and its command in monospace.
     */
    private final class Card extends LinearLayout {
        final TextView title;
        final TextView subtitle;
        private final View accessory;
        private final Glyph accessoryGlyph;
        private final int accessoryKind;
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        private final RectF rect = new RectF();
        private final Runnable uncopy = new Runnable() {
            @Override
            public void run() {
                setAccessory(accessoryKind);
            }
        };

        Card(int icon, String titleText, String subtitleText, int accessoryKind, boolean mono) {
            super(ui.context);
            this.accessoryKind = accessoryKind;
            setOrientation(HORIZONTAL);
            setGravity(Gravity.CENTER_VERTICAL);
            setWillNotDraw(false);
            setMinimumHeight(ui.px(CARD_HEIGHT));
            setPaddingRelative(icon != 0 ? 0 : ui.px(20), ui.px(12), ui.px(16), ui.px(12));
            setClickable(true);
            setFocusable(true);
            if (icon != 0) {
                View g = new View(ui.context);
                g.setBackground(new Glyph(icon, ui.accent));
                g.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
                // The glyph's box, centred 26.5 dp from the card's edge.
                LayoutParams gp = new LayoutParams(ui.px(30), ui.px(30));
                gp.setMarginStart(ui.px(11.5f));
                gp.setMarginEnd(ui.px(CARD_TEXT_START - 11.5f - 30f));
                addView(g, gp);
            }
            LinearLayout texts = new LinearLayout(ui.context);
            texts.setOrientation(VERTICAL);
            title = text(titleText, Ui.TITLE, ui.semibold, ui.label);
            texts.addView(title);
            subtitle = text(subtitleText, mono ? Ui.FOOTNOTE : Ui.SUBHEAD,
                    mono ? Typeface.MONOSPACE : ui.regular, ui.secondaryLabel);
            if (mono) {
                subtitle.setLineSpacing(0f, 1.15f);
                // A command reads left to right in every language.
                subtitle.setTextDirection(View.TEXT_DIRECTION_LTR);
            }
            LayoutParams sp = new LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            sp.topMargin = ui.px(mono ? 5 : 3);
            texts.addView(subtitle, sp);
            texts.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
            addView(texts, new LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            accessory = new View(ui.context);
            accessoryGlyph = new Glyph(accessoryKind, ui.accent);
            accessory.setBackground(accessoryGlyph);
            accessory.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
            LayoutParams ap = new LayoutParams(ui.px(22), ui.px(22));
            ap.setMarginStart(ui.px(10));
            addView(accessory, ap);
            setAccessory(accessoryKind);
            setContentDescription(titleText + ", " + subtitleText);
        }

        void setAccessory(int kind) {
            accessory.setVisibility(kind == 0 ? INVISIBLE : VISIBLE);
            if (kind != 0) {
                accessoryGlyph.kind = kind;
                accessoryGlyph.color = kind == G_CHEVRON ? ui.tertiaryLabel : ui.accent;
                accessoryGlyph.invalidateSelf();
            }
        }

        /** A command was copied: a tick for a moment, and said for TalkBack. */
        void copied() {
            removeCallbacks(uncopy);
            setAccessory(G_CHECK);
            announceForAccessibility(ui.context.getString(R.string.intro_copied));
            postDelayed(uncopy, 1600);
        }

        @Override
        protected void onDraw(Canvas c) {
            fill.setColor(isPressed() ? cardPressed : cardColor);
            rect.set(0, 0, getWidth(), getHeight());
            c.drawPath(ContinuousCorners.path(path, rect, ui.dp(CARD_CORNER)), fill);
        }

        @Override
        protected void drawableStateChanged() {
            super.drawableStateChanged();
            invalidate();
        }

        @Override
        public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
            super.onInitializeAccessibilityNodeInfo(info);
            info.setClassName("android.widget.Button");
        }
    }

    /** The SF Symbols the introduction uses, drawn as their outlines (1.9 dp strokes). */
    private final class Glyph extends Drawable {
        int kind;
        int color;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        private final RectF r = new RectF();

        Glyph(int kind, int color) {
            this.kind = kind;
            this.color = color;
            p.setStrokeCap(Paint.Cap.ROUND);
            p.setStrokeJoin(Paint.Join.ROUND);
        }

        @Override
        public void draw(Canvas c) {
            float w = getBounds().width();
            float h = getBounds().height();
            float s = Math.min(w, h);
            float cx = getBounds().exactCenterX();
            float cy = getBounds().exactCenterY();
            p.setColor(color);
            p.setStrokeWidth(ui.dp(1.9f));
            boolean rtl = getLayoutDirection() == View.LAYOUT_DIRECTION_RTL;
            c.save();
            if (rtl && (kind == G_CHEVRON)) c.scale(-1f, 1f, cx, cy);
            switch (kind) {
                case G_PHOTO: {
                    p.setStyle(Paint.Style.STROKE);
                    r.set(cx - s * 0.44f, cy - s * 0.34f, cx + s * 0.44f, cy + s * 0.34f);
                    c.drawRoundRect(r, s * 0.12f, s * 0.12f, p);
                    p.setStyle(Paint.Style.FILL);
                    path.reset();
                    path.moveTo(r.left + s * 0.06f, r.bottom - s * 0.06f);
                    path.lineTo(cx - s * 0.12f, cy - s * 0.02f);
                    path.lineTo(cx + s * 0.05f, cy + s * 0.15f);
                    path.lineTo(cx + s * 0.18f, cy + s * 0.05f);
                    path.lineTo(r.right - s * 0.06f, r.bottom - s * 0.06f);
                    path.close();
                    c.drawPath(path, p);
                    c.drawCircle(cx + s * 0.19f, cy - s * 0.14f, s * 0.075f, p);
                    break;
                }
                case G_PALETTE: {
                    // paintpalette: a disc with a thumb hole and paint wells (holes by the
                    // even-odd rule: each lies wholly inside the disc).
                    p.setStyle(Paint.Style.FILL);
                    path.reset();
                    path.setFillType(Path.FillType.EVEN_ODD);
                    path.addCircle(cx, cy, s * 0.44f, Path.Direction.CW);
                    path.addCircle(cx + s * 0.19f, cy + s * 0.19f, s * 0.11f, Path.Direction.CW);
                    float[][] wells = {{-0.2f, -0.17f}, {0.04f, -0.27f}, {0.25f, -0.1f},
                            {-0.24f, 0.08f}};
                    for (float[] wl : wells) {
                        path.addCircle(cx + s * wl[0], cy + s * wl[1], s * 0.072f,
                                Path.Direction.CW);
                    }
                    c.drawPath(path, p);
                    path.setFillType(Path.FillType.WINDING);
                    break;
                }
                case G_LOCK_GLASS:
                case G_LOCK: {
                    float bodyTop = cy - s * 0.04f;
                    p.setStyle(Paint.Style.STROKE);
                    p.setStrokeWidth(ui.dp(2.2f));
                    r.set(cx - s * 0.19f, cy - s * 0.42f, cx + s * 0.19f, bodyTop);
                    c.drawArc(r, 180f, 180f, false, p);
                    // The shackle's legs stop on the body's top edge, not inside it.
                    p.setStrokeCap(Paint.Cap.BUTT);
                    c.drawLine(r.left, cy - s * 0.23f, r.left, bodyTop, p);
                    c.drawLine(r.right, cy - s * 0.23f, r.right, bodyTop, p);
                    p.setStrokeCap(Paint.Cap.ROUND);
                    r.set(cx - s * 0.3f, bodyTop, cx + s * 0.3f, cy + s * 0.42f);
                    if (kind == G_LOCK_GLASS) {
                        p.setStyle(Paint.Style.FILL);
                        c.drawRoundRect(r, s * 0.09f, s * 0.09f, p);
                        star(c, cx + s * 0.36f, cy - s * 0.32f, s * 0.13f);
                    } else {
                        p.setStrokeWidth(ui.dp(1.9f));
                        c.drawRoundRect(r, s * 0.09f, s * 0.09f, p);
                    }
                    break;
                }
                case G_CHEVRON: {
                    p.setStyle(Paint.Style.STROKE);
                    p.setStrokeWidth(ui.dp(2f));
                    path.reset();
                    path.moveTo(cx - s * 0.12f, cy - s * 0.24f);
                    path.lineTo(cx + s * 0.12f, cy);
                    path.lineTo(cx - s * 0.12f, cy + s * 0.24f);
                    c.drawPath(path, p);
                    break;
                }
                case G_CHECK: {
                    p.setStyle(Paint.Style.STROKE);
                    p.setStrokeWidth(ui.dp(2.4f));
                    path.reset();
                    path.moveTo(cx - s * 0.3f, cy + s * 0.02f);
                    path.lineTo(cx - s * 0.08f, cy + s * 0.24f);
                    path.lineTo(cx + s * 0.32f, cy - s * 0.24f);
                    c.drawPath(path, p);
                    break;
                }
                case G_COPY: {
                    // doc.on.doc: the front page, and the one behind where it shows.
                    p.setStyle(Paint.Style.STROKE);
                    p.setStrokeWidth(ui.dp(1.7f));
                    r.set(cx - s * 0.34f, cy - s * 0.22f, cx + s * 0.18f, cy + s * 0.4f);
                    c.drawRoundRect(r, s * 0.08f, s * 0.08f, p);
                    c.save();
                    r.inset(-ui.dp(2.2f), -ui.dp(2.2f));
                    c.clipOutRect(r);
                    r.set(cx - s * 0.18f, cy - s * 0.4f, cx + s * 0.34f, cy + s * 0.22f);
                    c.drawRoundRect(r, s * 0.08f, s * 0.08f, p);
                    c.restore();
                    break;
                }
                default:
                    break;
            }
            c.restore();
            p.setStyle(Paint.Style.FILL);
        }

        @Override
        public void setAlpha(int alpha) {
        }

        @Override
        public void setColorFilter(ColorFilter cf) {
        }

        @Override
        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }

    /** A four-pointed sparkle, as SF Symbols' sparkle. */
    private void star(Canvas c, float x, float y, float rad) {
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setColor(ui.accent);
        Path s = new Path();
        float k = rad * 0.28f;
        s.moveTo(x, y - rad);
        s.quadTo(x + k * 0.35f, y - k * 0.35f, x + rad, y);
        s.quadTo(x + k * 0.35f, y + k * 0.35f, x, y + rad);
        s.quadTo(x - k * 0.35f, y + k * 0.35f, x - rad, y);
        s.quadTo(x - k * 0.35f, y - k * 0.35f, x, y - rad);
        s.close();
        c.drawPath(s, p);
    }

    // ---------------------------------------------------------------- the pictures

    /**
     * Phones with the wallpaper, as the pictures of iOS's Quick Start: the Lock screen and, in
     * front of it, the Home screen with clear glass icons (the wallpaper page); or one Lock
     * screen with a liquid glass clock and notifications (the Lock screen page).
     */
    private final class Phones extends View {
        private final boolean pair;
        private final Paint bitmap = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint stroke = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint type = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        private final RectF r = new RectF();
        private final RectF screen = new RectF();
        private final Matrix m = new Matrix();

        Phones(boolean pair) {
            super(ui.context);
            this.pair = pair;
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
            stroke.setStyle(Paint.Style.STROKE);
            type.setTextAlign(Paint.Align.CENTER);
        }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            setMeasuredDimension(MeasureSpec.getSize(wSpec), ui.px(pair ? 200 : 214));
        }

        @Override
        protected void onDraw(Canvas c) {
            float h = getHeight();
            float cx = getWidth() / 2f;
            if (pair) {
                float ph = h * 0.93f;
                float pw = ph / 2.08f;
                float shift = getLayoutDirection() == LAYOUT_DIRECTION_RTL ? -1f : 1f;
                // The Lock screen behind and up, the Home screen in front and down.
                float lx = cx - shift * pw * 0.38f;
                float hx = cx + shift * pw * 0.38f;
                phone(c, lx - pw / 2f, 0f, pw, ph, false, false);
                phone(c, hx - pw / 2f, h - ph, pw, ph, true, false);
            } else {
                float ph = h;
                float pw = ph / 2.08f;
                phone(c, cx - pw / 2f, 0f, pw, ph, false, true);
            }
        }

        private void phone(Canvas c, float x, float y, float w, float h, boolean home,
                           boolean glass) {
            r.set(x, y, x + w, y + h);
            float corner = w * 0.2f;
            // A soft shadow under the phone.
            fill.setColor(0xFF000000);
            fill.setShadowLayer(ui.dp(9f), 0f, ui.dp(3f), ui.night ? 0x80000000 : 0x33000000);
            c.drawRoundRect(r, corner, corner, fill);
            fill.clearShadowLayer();
            // The frame and the black border round the screen.
            fill.setColor(ui.night ? 0xFF48484A : 0xFF2C2C2E);
            c.drawRoundRect(r, corner, corner, fill);
            float frame = w * 0.018f;
            r.inset(frame, frame);
            fill.setColor(0xFF000000);
            c.drawRoundRect(r, corner - frame, corner - frame, fill);
            float border = w * 0.03f;
            screen.set(r);
            screen.inset(border, border);
            float sc = corner - frame - border;
            c.save();
            path.reset();
            path.addRoundRect(screen, sc, sc, Path.Direction.CW);
            c.clipPath(path);
            drawWallpaper(c, screen);
            if (home) {
                home(c, screen);
            } else {
                lock(c, screen, glass);
            }
            c.restore();
            // The Dynamic Island.
            fill.setColor(0xFF000000);
            float iw = screen.width() * 0.31f;
            float ih = screen.width() * 0.09f;
            float it = screen.top + screen.width() * 0.04f;
            c.drawRoundRect(screen.centerX() - iw / 2f, it, screen.centerX() + iw / 2f, it + ih,
                    ih / 2f, ih / 2f, fill);
        }

        private void drawWallpaper(Canvas c, RectF s) {
            Bitmap b = photoSet ? wallpaper : null;
            if (b == null || b.isRecycled()) {
                // No photo chosen: a plain gradient in the wallpaper's colours.
                fill.setShader(new LinearGradient(s.left, s.top, s.left + s.width() * 0.3f,
                        s.bottom, gradient, GRADIENT_STOPS, Shader.TileMode.CLAMP));
                c.drawRect(s, fill);
                fill.setShader(null);
                return;
            }
            float k = Math.max(s.width() / b.getWidth(), s.height() / b.getHeight());
            m.setScale(k, k);
            m.postTranslate(s.centerX() - b.getWidth() * k / 2f,
                    s.centerY() - b.getHeight() * k / 2f);
            c.drawBitmap(b, m, bitmap);
        }

        /** A clear glass squircle: a white veil, a lit rim and a light at its top. */
        private void glass(Canvas c, RectF g, float radius, float veil) {
            fill.setShader(new LinearGradient(0, g.top, 0, g.bottom,
                    Ui.alpha(0xFFFFFFFF, veil + 0.14f), Ui.alpha(0xFFFFFFFF, veil),
                    Shader.TileMode.CLAMP));
            ContinuousCorners.path(path, g, radius);
            c.drawPath(path, fill);
            fill.setShader(null);
            stroke.setStrokeWidth(Math.max(1f, g.width() * 0.035f));
            stroke.setColor(0x8CFFFFFF);
            c.drawPath(path, stroke);
        }

        private void home(Canvas c, RectF s) {
            float w = s.width();
            float icon = w * 0.158f;
            float gap = (w - 4f * icon) / 5f;
            float top = s.top + w * 0.3f;
            float row = icon + w * 0.105f;
            fill.setColor(0xB3FFFFFF);
            for (int i = 0; i < 5; i++) {
                for (int j = 0; j < 4; j++) {
                    float x = s.left + gap + j * (icon + gap);
                    float y = top + i * row;
                    r.set(x, y, x + icon, y + icon);
                    glass(c, r, icon * 0.225f, 0.2f);
                    fill.setShader(null);
                    fill.setColor(0x99FFFFFF);
                    float lw = icon * (0.45f + 0.25f * ((i * 4 + j) % 3) / 2f);
                    float ly = y + icon + w * 0.03f;
                    c.drawRoundRect(x + (icon - lw) / 2f, ly, x + (icon + lw) / 2f,
                            ly + w * 0.018f, w * 0.009f, w * 0.009f, fill);
                }
            }
            // The dock's platter and its icons.
            float dh = icon + gap * 1.1f;
            r.set(s.left + w * 0.035f, s.bottom - w * 0.035f - dh, s.right - w * 0.035f,
                    s.bottom - w * 0.035f);
            glass(c, r, dh * 0.42f, 0.1f);
            for (int j = 0; j < 4; j++) {
                float x = s.left + gap + j * (icon + gap);
                RectF d = new RectF(x, r.centerY() - icon / 2f, x + icon, r.centerY() + icon / 2f);
                glass(c, d, icon * 0.225f, 0.2f);
            }
        }

        private void lock(Canvas c, RectF s, boolean glass) {
            float w = s.width();
            // The time alone, where iOS's sits: its top a third of the width down.
            type.setTypeface(Typeface.create(Typeface.SANS_SERIF, 800, false));
            type.setTextSize(w * 0.36f);
            float base = s.top + w * 0.62f;
            if (glass) {
                // The liquid glass clock: a clear fill, a lit edge.
                type.setStyle(Paint.Style.FILL);
                type.setColor(0x59FFFFFF);
                c.drawText("9:41", s.centerX(), base, type);
                type.setStyle(Paint.Style.STROKE);
                type.setStrokeWidth(Math.max(1f, w * 0.01f));
                type.setColor(0xE6FFFFFF);
                c.drawText("9:41", s.centerX(), base, type);
                type.setStyle(Paint.Style.FILL);
            } else {
                type.setColor(0xF2FFFFFF);
                c.drawText("9:41", s.centerX(), base, type);
            }
            // Two notifications at the bottom, over the shortcuts.
            float nh = w * 0.19f;
            float side = w * 0.05f;
            float bottom = s.bottom - w * 0.3f;
            for (int i = 0; i < 2; i++) {
                float b = bottom - i * (nh + w * 0.03f);
                r.set(s.left + side, b - nh, s.right - side, b);
                if (glass) {
                    glass(c, r, nh * 0.3f, 0.16f);
                } else {
                    fill.setColor(0xD9F2F2F7);
                    c.drawRoundRect(r, nh * 0.3f, nh * 0.3f, fill);
                }
                // The app's icon and two lines of text.
                fill.setShader(null);
                fill.setColor(glass ? 0xCCFFFFFF : 0xFF8E8E93);
                float ic = nh * 0.5f;
                float ix = r.left + nh * 0.25f;
                c.drawRoundRect(ix, r.centerY() - ic / 2f, ix + ic, r.centerY() + ic / 2f,
                        ic * 0.25f, ic * 0.25f, fill);
                float tx = ix + ic + nh * 0.2f;
                fill.setColor(glass ? 0xB3FFFFFF : 0x993C3C43);
                c.drawRoundRect(tx, r.centerY() - nh * 0.17f, tx + r.width() * 0.42f,
                        r.centerY() - nh * 0.08f, nh * 0.05f, nh * 0.05f, fill);
                fill.setColor(glass ? 0x80FFFFFF : 0x663C3C43);
                c.drawRoundRect(tx, r.centerY() + nh * 0.06f, tx + r.width() * 0.58f,
                        r.centerY() + nh * 0.15f, nh * 0.05f, nh * 0.05f, fill);
            }
            // The flashlight and camera buttons.
            float bs = w * 0.13f;
            float by = s.bottom - w * 0.1f - bs / 2f;
            r.set(s.left + w * 0.1f, by - bs / 2f, s.left + w * 0.1f + bs, by + bs / 2f);
            glass(c, r, bs / 2f, 0.12f);
            r.set(s.right - w * 0.1f - bs, by - bs / 2f, s.right - w * 0.1f, by + bs / 2f);
            glass(c, r, bs / 2f, 0.12f);
        }
    }

    /** The restart page's picture: the terminal symbol in iOS's blue, large. */
    private final class TerminalPicture extends View {
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint stroke = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        private final RectF r = new RectF();

        TerminalPicture() {
            super(ui.context);
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
            stroke.setStyle(Paint.Style.STROKE);
            stroke.setStrokeCap(Paint.Cap.ROUND);
            stroke.setStrokeJoin(Paint.Join.ROUND);
            stroke.setColor(background);
        }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            setMeasuredDimension(MeasureSpec.getSize(wSpec), ui.px(66));
        }

        @Override
        protected void onDraw(Canvas c) {
            float cx = getWidth() / 2f;
            float h = getHeight();
            float w = h * 1.3f;
            r.set(cx - w / 2f, 0f, cx + w / 2f, h);
            // SF Symbols' hierarchical blue: lighter at the top.
            fill.setShader(new LinearGradient(0, 0, 0, h, ui.night ? 0xFF4DB0FF : 0xFF3FA2FF,
                    ui.accent, Shader.TileMode.CLAMP));
            c.drawPath(ContinuousCorners.path(path, r, h * 0.22f), fill);
            fill.setShader(null);
            stroke.setStrokeWidth(h * 0.085f);
            path.reset();
            path.moveTo(r.left + w * 0.2f, r.top + h * 0.3f);
            path.lineTo(r.left + w * 0.36f, r.top + h * 0.48f);
            path.lineTo(r.left + w * 0.2f, r.top + h * 0.66f);
            c.drawPath(path, stroke);
            c.drawLine(r.left + w * 0.45f, r.top + h * 0.68f, r.left + w * 0.72f,
                    r.top + h * 0.68f, stroke);
        }
    }
}
