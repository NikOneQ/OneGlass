package com.monotonnoe.oneglass.engine;

import com.monotonnoe.oneglass.R;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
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
 * and the restart of One UI Home and System UI with commands for Termux (root). The Lock screen
 * step is laid out as iOS 26's Appearance page: the title and its text at the top, a phone with
 * that page's own Lock screen picture, a row of two radio choices and Continue at the bottom.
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

    /**
     * The Lock screen step, from iOS's Appearance page (402 pt wide): the radio circles 20 dp
     * across, their names 7 dp under them; the phone 0.39 of the page high, as that page's
     * picture, but never taller than the page has room for.
     */
    private static final float RADIO = 20f;
    private static final float RADIO_NAME_GAP = 7f;
    private static final float LOCK_PHONE_SHARE = 0.39f;
    private static final float LOCK_PHONE_MIN = 214f;
    private static final float LOCK_PHONE_MAX = 340f;

    /** A phone's frame and the black border round its screen, of its width. */
    private static final float PHONE_FRAME = 0.018f;
    private static final float PHONE_BORDER = 0.03f;

    private static final int G_PHOTO = 1;
    private static final int G_PALETTE = 2;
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

    /**
     * The phones' wallpaper until a photo is chosen: a gradient made from a photo of a zebra
     * pattern the user chose (navy, a slate middle, a cream light on the right below the middle),
     * blurred until only its colours are left and sampled 6 by 12; drawn stretched with bilinear
     * filtering, which smooths it.
     */
    private static final int MESH_W = 6;
    private static final int MESH_H = 12;
    private static final int[] MESH = {
            0xFF111232, 0xFF0E0E2F, 0xFF111231, 0xFF171836, 0xFF1E1E3A, 0xFF25263D,
            0xFF191938, 0xFF111232, 0xFF171835, 0xFF21223C, 0xFF2C2C43, 0xFF3B3A4B,
            0xFF181837, 0xFF131433, 0xFF1A1B37, 0xFF272740, 0xFF333347, 0xFF454450,
            0xFF151635, 0xFF161735, 0xFF21213C, 0xFF303045, 0xFF3C3B4C, 0xFF4A4953,
            0xFF191937, 0xFF1D1E3A, 0xFF2B2B43, 0xFF3C3B4D, 0xFF4F4E58, 0xFF686566,
            0xFF171835, 0xFF1E203B, 0xFF2C2E45, 0xFF424150, 0xFF6D6A6B, 0xFF9C9888,
            0xFF141635, 0xFF1C1E3A, 0xFF2F3146, 0xFF504F59, 0xFF828079, 0xFFB9B59C,
            0xFF141736, 0xFF20233E, 0xFF404151, 0xFF696769, 0xFF8B887F, 0xFFB2AF97,
            0xFF1A1C39, 0xFF2F3046, 0xFF57565E, 0xFF787572, 0xFF8B877E, 0xFF9E9989,
            0xFF22243F, 0xFF36384C, 0xFF52525C, 0xFF676568, 0xFF777472, 0xFF827F77,
            0xFF20233E, 0xFF2B2D45, 0xFF393C4E, 0xFF434553, 0xFF50515B, 0xFF585A5F,
            0xFF1A1D38, 0xFF222640, 0xFF282D45, 0xFF2D3147, 0xFF34394B, 0xFF3A404E,
    };
    private final Bitmap mesh = Bitmap.createBitmap(MESH, MESH_W, MESH_H,
            Bitmap.Config.ARGB_8888);
    private Bitmap wallpaper;
    /** A photo was set as the wallpaper here: the pictures show it, not the colours read back. */
    private boolean photoSet;
    private Phones pairPicture;
    private Card photoCard;
    private Choice lockOn;
    private Choice lockOff;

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

    // ---------------------------------------------------------------- the wallpaper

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
    }

    // ---------------------------------------------------------------- the pages

    private Step buildWallpaper() {
        Step s = new Step(false);
        pairPicture = new Phones();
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

    /**
     * As iOS 26's Appearance page: the title and its text first, the phone with that page's
     * Lock screen picture, the two choices side by side under it and Continue at the bottom.
     */
    private Step buildLock() {
        Step s = new Step(true);
        s.title(R.string.intro_lock_title);
        s.text(R.string.intro_lock_text);
        s.flexiblePicture(new Miniature());
        LinearLayout row = new LinearLayout(ui.context);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setBaselineAligned(false);
        lockOn = new Choice(ui.context.getString(R.string.intro_lock_on),
                ui.context.getString(R.string.intro_lock_on_sub), () -> chooseLock(true));
        lockOff = new Choice(ui.context.getString(R.string.intro_lock_off),
                ui.context.getString(R.string.intro_lock_off_sub), () -> chooseLock(false));
        row.addView(lockOn, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        row.addView(lockOff, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        s.row(row);
        // What it is now is chosen (on, by default).
        boolean on = host.introLockOn();
        lockOn.setChosen(on);
        lockOff.setChosen(!on);
        s.button(R.string.intro_continue, () -> go(STEP_RESTART));
        return s;
    }

    /** As iOS's radio choices: the one tapped is chosen at once; Continue goes on. */
    private void chooseLock(boolean on) {
        if (moving) return;
        host.introSetLock(on);
        lockOn.setChosen(on);
        lockOff.setChosen(!on);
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
        /** A picture that gives up height when the page is too short for all of it. */
        private Miniature flexible;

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
            int page = MeasureSpec.getSize(hSpec);
            if (flexible == null || MeasureSpec.getMode(hSpec) == MeasureSpec.UNSPECIFIED) {
                super.onMeasure(wSpec, hSpec);
                return;
            }
            // The phone as tall as on iOS's page; shorter where the page would scroll.
            int want = Math.round(Math.max(ui.dp(LOCK_PHONE_MIN),
                    Math.min(ui.dp(LOCK_PHONE_MAX), page * LOCK_PHONE_SHARE)));
            flexible.height = want;
            super.onMeasure(wSpec, hSpec);
            int over = content.getMeasuredHeight() - page;
            if (over > 0 && want > ui.px(LOCK_PHONE_MIN)) {
                flexible.height = Math.max(ui.px(LOCK_PHONE_MIN), want - over);
                super.onMeasure(wSpec, hSpec);
            }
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

        /** The phone under the text, with iOS's room round it (36 dp here, 80 pt there). */
        void flexiblePicture(Miniature v) {
            flexible = v;
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.topMargin = ui.px(36);
            content.addView(v, lp);
        }

        /** A row of choices under the picture, across the text's width. */
        void row(View v) {
            content.addView(v, margins(ui.px(32)));
        }

        void title(int res) {
            titleView = Intro.this.text(ui.context.getString(res), TITLE_SIZE, ui.bold,
                    ui.label);
            titleView.setAccessibilityHeading(true);
            // First on the page (iOS's Appearance page): just under the back button.
            content.addView(titleView, margins(ui.px(content.getChildCount() == 0 ? 20 : 28)));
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

    // ---------------------------------------------------------------- the pictures

    /**
     * A phone as iOS's setup pictures draw one: a dark frame 0.018 of its width, a black border
     * 0.03 of it round the screen, corners 0.2 of it, a soft shadow and the Dynamic Island.
     */
    private abstract class PhoneView extends View {
        final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        final Path path = new Path();
        final RectF r = new RectF();
        final RectF screen = new RectF();

        PhoneView() {
            super(ui.context);
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        }

        /** What the screen shows, clipped to it. */
        abstract void drawScreen(Canvas c, RectF s, boolean home);

        /**
         * The width of a phone {@code h} high whose screen is {@code aspect} times as high as
         * it is wide.
         */
        float widthFor(float h, float aspect) {
            float edge = 2f * (PHONE_FRAME + PHONE_BORDER);
            return h / ((1f - edge) * aspect + edge);
        }

        void phone(Canvas c, float x, float y, float w, float h, boolean home) {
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
            float frame = w * PHONE_FRAME;
            r.inset(frame, frame);
            fill.setColor(0xFF000000);
            c.drawRoundRect(r, corner - frame, corner - frame, fill);
            float border = w * PHONE_BORDER;
            screen.set(r);
            screen.inset(border, border);
            float sc = corner - frame - border;
            c.save();
            path.reset();
            path.addRoundRect(screen, sc, sc, Path.Direction.CW);
            c.clipPath(path);
            drawScreen(c, screen, home);
            c.restore();
            // The Dynamic Island.
            fill.setColor(0xFF000000);
            float iw = screen.width() * 0.31f;
            float ih = screen.width() * 0.09f;
            float it = screen.top + screen.width() * 0.04f;
            c.drawRoundRect(screen.centerX() - iw / 2f, it, screen.centerX() + iw / 2f, it + ih,
                    ih / 2f, ih / 2f, fill);
        }
    }

    /**
     * The wallpaper page's picture, as iOS's Quick Start's: the Lock screen and, in front of it,
     * the Home screen with clear glass icons, both on the wallpaper.
     */
    private final class Phones extends PhoneView {
        private final Paint bitmap = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        private final Paint type = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Matrix m = new Matrix();

        Phones() {
            type.setTextAlign(Paint.Align.CENTER);
        }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            setMeasuredDimension(MeasureSpec.getSize(wSpec), ui.px(200));
        }

        @Override
        protected void onDraw(Canvas c) {
            float h = getHeight();
            float cx = getWidth() / 2f;
            float ph = h * 0.93f;
            float pw = ph / 2.08f;
            float shift = getLayoutDirection() == LAYOUT_DIRECTION_RTL ? -1f : 1f;
            // The Lock screen behind and up, the Home screen in front and down.
            float lx = cx - shift * pw * 0.38f;
            float hx = cx + shift * pw * 0.38f;
            phone(c, lx - pw / 2f, 0f, pw, ph, false);
            phone(c, hx - pw / 2f, h - ph, pw, ph, true);
        }

        @Override
        void drawScreen(Canvas c, RectF s, boolean home) {
            drawWallpaper(c, s);
            if (home) {
                home(c, s);
            } else {
                lock(c, s);
            }
        }

        private void drawWallpaper(Canvas c, RectF s) {
            Bitmap b = photoSet ? wallpaper : null;
            if (b == null || b.isRecycled()) {
                // No photo chosen: the gradient.
                c.drawBitmap(mesh, null, s, bitmap);
                return;
            }
            float k = Math.max(s.width() / b.getWidth(), s.height() / b.getHeight());
            m.setScale(k, k);
            m.postTranslate(s.centerX() - b.getWidth() * k / 2f,
                    s.centerY() - b.getHeight() * k / 2f);
            c.drawBitmap(b, m, bitmap);
        }

        /** A clear glass shape: a white veil, lighter at its top; no rim. */
        private void glass(Canvas c, RectF g, float radius, float veil) {
            fill.setShader(new LinearGradient(0, g.top, 0, g.bottom,
                    Ui.alpha(0xFFFFFFFF, veil + 0.14f), Ui.alpha(0xFFFFFFFF, veil),
                    Shader.TileMode.CLAMP));
            ContinuousCorners.path(path, g, radius);
            c.drawPath(path, fill);
            fill.setShader(null);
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

        /** The Lock screen behind: the time, two notifications and the shortcuts. */
        private void lock(Canvas c, RectF s) {
            float w = s.width();
            // The time alone, where iOS's sits: its top a third of the width down.
            type.setTypeface(Typeface.create(Typeface.SANS_SERIF, 800, false));
            type.setTextSize(w * 0.36f);
            type.setColor(0xF2FFFFFF);
            c.drawText("9:41", s.centerX(), s.top + w * 0.62f, type);
            // Two notifications at the bottom, over the shortcuts.
            float nh = w * 0.19f;
            float side = w * 0.05f;
            float bottom = s.bottom - w * 0.3f;
            for (int i = 0; i < 2; i++) {
                float b = bottom - i * (nh + w * 0.03f);
                r.set(s.left + side, b - nh, s.right - side, b);
                fill.setColor(0xD9F2F2F7);
                c.drawRoundRect(r, nh * 0.3f, nh * 0.3f, fill);
                // The app's icon and two lines of text.
                fill.setColor(0xFF8E8E93);
                float ic = nh * 0.5f;
                float ix = r.left + nh * 0.25f;
                c.drawRoundRect(ix, r.centerY() - ic / 2f, ix + ic, r.centerY() + ic / 2f,
                        ic * 0.25f, ic * 0.25f, fill);
                float tx = ix + ic + nh * 0.2f;
                fill.setColor(0x993C3C43);
                c.drawRoundRect(tx, r.centerY() - nh * 0.17f, tx + r.width() * 0.42f,
                        r.centerY() - nh * 0.08f, nh * 0.05f, nh * 0.05f, fill);
                fill.setColor(0x663C3C43);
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

    /**
     * The Lock screen page's picture: a phone with the Lock screen from iOS 26's Appearance page
     * in it, its wallpaper, liquid glass clock, notifications and buttons as that page shows
     * them. Cut from its screenshot inside the thin outline (236 by 492 px), drawn on a screen
     * of the same proportions; the phone is as tall as the page gives it ({@link #height}).
     */
    private final class Miniature extends PhoneView {
        int height = ui.px(LOCK_PHONE_MIN);
        private final Paint bitmap = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        private final Bitmap picture;

        Miniature() {
            Bitmap b;
            try {
                b = BitmapFactory.decodeResource(getResources(), R.drawable.intro_lock_screen);
            } catch (Throwable t) {
                b = null;
            }
            picture = b;
        }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            setMeasuredDimension(MeasureSpec.getSize(wSpec), height);
        }

        @Override
        protected void onDraw(Canvas c) {
            float h = getHeight();
            float aspect = picture != null
                    ? picture.getHeight() / (float) picture.getWidth() : 2.08f;
            float w = widthFor(h, aspect);
            phone(c, (getWidth() - w) / 2f, 0f, w, h, false);
        }

        @Override
        void drawScreen(Canvas c, RectF s, boolean home) {
            c.drawBitmap(picture != null ? picture : mesh, null, s, bitmap);
        }
    }

    // ---------------------------------------------------------------- the Lock screen's choices

    /**
     * One of the Lock screen page's two choices, as iOS's Appearance page draws its own: a radio
     * circle over its name in 17 sp, centred in its half of the row. The whole column takes the
     * tap and dims while pressed.
     */
    private final class Choice extends LinearLayout {
        private final Radio radio;

        Choice(String name, String detail, Runnable onClick) {
            super(ui.context);
            setOrientation(VERTICAL);
            setGravity(Gravity.CENTER_HORIZONTAL);
            setClickable(true);
            setFocusable(true);
            radio = new Radio();
            addView(radio, new LayoutParams(ui.px(RADIO), ui.px(RADIO)));
            TextView t = text(name, Ui.BODY, ui.regular, ui.label);
            t.setGravity(Gravity.CENTER_HORIZONTAL);
            t.setTextAlignment(View.TEXT_ALIGNMENT_CENTER);
            t.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
            LayoutParams lp = new LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.topMargin = ui.px(RADIO_NAME_GAP);
            addView(t, lp);
            setContentDescription(name + ", " + detail);
            setOnClickListener(v -> {
                if (!moving) onClick.run();
            });
        }

        void setChosen(boolean chosen) {
            if (radio.chosen == chosen) return;
            radio.chosen = chosen;
            radio.invalidate();
        }

        @Override
        protected void drawableStateChanged() {
            super.drawableStateChanged();
            setAlpha(isPressed() ? 0.5f : 1f);
        }

        @Override
        @SuppressWarnings("deprecation")
        public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
            super.onInitializeAccessibilityNodeInfo(info);
            info.setClassName("android.widget.RadioButton");
            info.setCheckable(true);
            info.setChecked(radio.chosen);
        }
    }

    /**
     * iOS's radio circle, from the Appearance page: a 1.5 dp ring in the tertiary label's grey,
     * or filled with the blue and a white tick.
     */
    private final class Radio extends View {
        boolean chosen;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path tick = new Path();

        Radio() {
            super(ui.context);
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
            p.setStrokeCap(Paint.Cap.ROUND);
            p.setStrokeJoin(Paint.Join.ROUND);
        }

        @Override
        protected void onDraw(Canvas c) {
            float cx = getWidth() / 2f;
            float cy = getHeight() / 2f;
            float r = Math.min(cx, cy);
            if (chosen) {
                p.setStyle(Paint.Style.FILL);
                p.setColor(ui.accent);
                c.drawCircle(cx, cy, r, p);
                // The tick as the screenshot's: in from the left, down, and up to the right.
                p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(ui.dp(1.6f));
                p.setColor(0xFFFFFFFF);
                tick.reset();
                tick.moveTo(cx - r * 0.37f, cy + r * 0.03f);
                tick.lineTo(cx - r * 0.12f, cy + r * 0.29f);
                tick.lineTo(cx + r * 0.37f, cy - r * 0.4f);
                c.drawPath(tick, p);
            } else {
                p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(ui.dp(1.5f));
                p.setColor(ui.tertiaryLabel);
                c.drawCircle(cx, cy, r - ui.dp(0.75f), p);
            }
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
