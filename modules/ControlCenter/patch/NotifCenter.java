package dev.flexy.controlcenter;

import android.animation.ValueAnimator;
import android.app.ActivityOptions;
import android.app.Notification;
import android.app.PendingIntent;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.database.ContentObserver;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.media.session.MediaController;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.service.notification.NotificationListenerService;
import android.service.notification.StatusBarNotification;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.format.DateFormat;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.animation.PathInterpolator;
import android.widget.OverScroller;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/**
 * 2.47: an iOS 26 style Notification Center in place of One UI's notification panel (the
 * shade's left side): the time and date, a "Priority | Recent" switch and a button that clears
 * all, the playing media as a live activity, then the notifications as glass cards. Priority
 * puts them in iOS's order (live activities, calls, time sensitive, communication) with the
 * rest in a stack at the end; Recent lists them all, newest first.
 *
 * <p>The notifications are System UI's own: its {@code NotificationListener} (a system
 * notification listener) is caught when it connects and asked for them whenever the panel opens
 * or a notification comes or goes. A tap opens one (its content intent, through System UI's
 * activity starter), a swipe sideways dismisses it, the cross clears all that can be cleared.
 * One UI's own list and header stay where they are, clipped to nothing while this is shown.
 */
final class NotifCenter extends View {
    static final String COLUMN = "notif_center";
    private static final Uri SETTINGS = Uri.parse("content://dev.flexy.controlcenter.settings");
    private static final Uri VALUES =
            Uri.parse("content://dev.flexy.controlcenter.settings" + Haptics.PATH);
    private static final String LISTENER = "com.android.systemui.statusbar.NotificationListener";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Rect NOTHING = new Rect();
    private static final PathInterpolator EASE = new PathInterpolator(0.2f, 0f, 0f, 1f);

    /** SecPanelSplitHelper.currentState of the notification shade (PanelTransitionState). */
    private static final int SHADE_STATE = 1;
    private static final int G_LIVE = 0;
    private static final int G_CALL = 1;
    private static final int G_TIME = 2;
    private static final int G_TALK = 3;
    private static final int G_REST = 4;

    private static final int R_HEADER = 0;
    private static final int R_SEG = 1;
    private static final int R_MEDIA = 2;
    private static final int R_CARD = 3;
    private static final int R_STACK = 4;
    private static final int R_EMPTY = 5;

    private static volatile NotificationListenerService listener;
    private static WeakReference<NotifCenter> self = new WeakReference<>(null);
    private static WeakReference<ViewGroup> host = new WeakReference<>(null);
    private static WeakReference<View> stack = new WeakReference<>(null);
    private static WeakReference<View> header = new WeakReference<>(null);
    private static boolean enabled = true;
    private static boolean observing;
    private static boolean hooked;
    private static boolean loggedShow;
    private static int tab;
    private static final Runnable CHANGED = new Runnable() {
        @Override
        public void run() {
            NotifCenter v = self.get();
            if (v != null && v.shown) {
                v.reload();
                v.invalidate();
            } else if (v != null) {
                v.stale = true;
            }
        }
    };

    // ---- the data

    static final class Item {
        String key;
        String pkg;
        String title;
        String text;
        long when;
        int group;
        boolean clearable;
        boolean autoCancel;
        PendingIntent intent;
        Bitmap icon;
        // laid out
        String titleShown;
        StaticLayout body;
        float h;
    }

    static final class Row {
        int type;
        float y;
        float h;
        Item item;
        List<Item> stackItems;
    }

    private final List<Item> items = new ArrayList<>();
    private final List<Row> rows = new ArrayList<>();
    private final Map<String, Bitmap> icons = new HashMap<>();
    private final Map<String, Float> swipe = new HashMap<>();
    private final Set<String> gone = new HashSet<>();
    private boolean shown;
    private boolean stale = true;
    private boolean laidOut;
    private boolean stackOpen;
    private float progress;
    private float tabPos;
    private ValueAnimator tabAnim;
    private float scrollY;
    private float maxScroll;
    private float u = 2.75f;
    private float left;
    private float cw;
    private float contentTop;
    private float statusBar;

    private final OverScroller scroller;
    private VelocityTracker velocity;
    private final float slop;
    private final float flingMin;
    private float downX;
    private float downY;
    private float lastY;
    private int mode;
    private Row downRow;
    private String dragKey;

    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint sheen = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint rim = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint shadow = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint bmp = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final TextPaint title = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint body = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint small = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint big = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final Path path = new Path();
    private final Path clip = new Path();
    private final RectF rect = new RectF();
    private float shadowFor = -1f;
    private float rimFor = -1f;
    private float rimH = -1f;

    private final Runnable tick = new Runnable() {
        @Override
        public void run() {
            if (!shown) return;
            invalidate();
            MAIN.postDelayed(this, Media.has() && Media.playing() ? 500 : 15000);
        }
    };

    private NotifCenter(Context context) {
        super(context);
        scroller = new OverScroller(context);
        ViewConfiguration vc = ViewConfiguration.get(context);
        slop = vc.getScaledTouchSlop();
        flingMin = vc.getScaledMinimumFlingVelocity();
        setVisibility(GONE);
        setWillNotDraw(false);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        tabPos = tab;
    }

    // ---- System UI's hooks

    static void installHooks(ClassLoader cl) {
        if (hooked) return;
        hooked = true;
        try {
            Class<?> c = Class.forName(LISTENER, false, cl);
            XC_MethodHook catchIt = new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam p) {
                    try {
                        if (p.thisObject instanceof NotificationListenerService) {
                            listener = (NotificationListenerService) p.thisObject;
                        }
                        changed();
                    } catch (Throwable t) {
                        XLog.e("notification center: listener", t);
                    }
                }
            };
            int n = XposedBridge.hookAllConstructors(c, catchIt).size();
            for (String m : new String[]{"onListenerConnected", "onNotificationPosted",
                    "onNotificationRemoved", "onNotificationRankingUpdate"}) {
                n += XposedBridge.hookAllMethods(c, m, catchIt).size();
            }
            XLog.i("notification center: " + n + " listener hooks");
        } catch (Throwable t) {
            XLog.e("notification center: no " + LISTENER, t);
        }
    }

    private static void changed() {
        MAIN.removeCallbacks(CHANGED);
        MAIN.postDelayed(CHANGED, 60);
    }

    /** Called with the panel's container when Control Center is placed in it. */
    static void attach(ViewGroup container) {
        try {
            NotifCenter v = self.get();
            if (v == null || v.getContext() != container.getContext()) {
                v = new NotifCenter(container.getContext());
                self = new WeakReference<>(v);
            }
            if (v.getParent() != container) {
                if (v.getParent() instanceof ViewGroup) ((ViewGroup) v.getParent()).removeView(v);
                container.addView(v, new ViewGroup.MarginLayoutParams(-1, -1));
                constrain(v);
                container.getViewTreeObserver().addOnPreDrawListener(
                        new ViewTreeObserver.OnPreDrawListener() {
                            @Override
                            public boolean onPreDraw() {
                                guard();
                                return true;
                            }
                        });
            }
            host = new WeakReference<>(container);
            observe(container.getContext());
            update();
        } catch (Throwable t) {
            XLog.e("notification center: attach", t);
        }
    }

    private static void constrain(View view) {
        ViewGroup.LayoutParams lp = view.getLayoutParams();
        if (lp == null || !lp.getClass().getName().endsWith("ConstraintLayout$LayoutParams")) {
            return;
        }
        int n = 0;
        for (String f : new String[]{"leftToLeft", "topToTop", "rightToRight", "bottomToBottom",
                "startToStart", "endToEnd"}) {
            try {
                lp.getClass().getField(f).setInt(lp, 0);
                n++;
            } catch (Throwable ignored) {
                // Not in this version.
            }
        }
        if (n > 0) view.setLayoutParams(lp);
    }

    private static void observe(final Context c) {
        if (observing) return;
        observing = true;
        readSetting(c);
        try {
            c.getContentResolver().registerContentObserver(SETTINGS, true,
                    new ContentObserver(MAIN) {
                        @Override
                        public void onChange(boolean self) {
                            readSetting(c);
                            update();
                        }
                    });
        } catch (Throwable t) {
            XLog.e("notification center: settings", t);
        }
    }

    private static void readSetting(Context c) {
        try (Cursor cur = c.getContentResolver().query(VALUES, null, null, null, null)) {
            if (cur != null && cur.moveToFirst()) {
                int i = cur.getColumnIndex(COLUMN);
                if (i >= 0) enabled = cur.getInt(i) != 0;
            }
        } catch (Throwable t) {
            // The settings app is not there: on.
        }
    }

    /** The panel's side, expansion or the lock screen changed. */
    static void update() {
        try {
            NotifCenter v = self.get();
            if (v == null) return;
            // SecPanelSplitHelper's states: 0 quick settings, 1 the notification shade,
            // 2 sliding between them, 3 both in one panel (no split: left to One UI).
            boolean want = enabled && ControlCenter.splitState == SHADE_STATE
                    && ControlCenter.expansion > 0f && !CCHost.lockScreenUp()
                    && v.isAttachedToWindow();
            v.show(want, ControlCenter.expansion);
        } catch (Throwable t) {
            XLog.e("notification center: update", t);
        }
    }

    private static void guard() {
        NotifCenter v = self.get();
        if (v != null && v.shown) hideOneUi(true);
    }

    private static void hideOneUi(boolean hide) {
        ViewGroup c = host.get();
        if (c == null) return;
        View s = stack.get();
        if (s == null || !s.isAttachedToWindow()) {
            s = find(c.getRootView(), id(c, "notification_stack_scroller"));
            stack = new WeakReference<>(s);
        }
        View h = header.get();
        if (h == null || h.getParent() != c) {
            h = motionChild(c);
            header = new WeakReference<>(h);
        }
        clipped(s, hide);
        clipped(h, hide);
    }

    private static void clipped(View v, boolean hide) {
        if (v == null) return;
        Rect b = v.getClipBounds();
        boolean is = b != null && b.isEmpty();
        if (hide && !is) {
            v.setClipBounds(NOTHING);
        } else if (!hide && is) {
            v.setClipBounds(null);
        }
    }

    private static int id(View v, String name) {
        try {
            return v.getResources().getIdentifier(name, "id", v.getContext().getPackageName());
        } catch (Throwable t) {
            return 0;
        }
    }

    private static View find(View v, int id) {
        if (id == 0 || v == null) return null;
        if (v.getId() == id) return v;
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                View f = find(g.getChildAt(i), id);
                if (f != null) return f;
            }
        }
        return null;
    }

    private static View motionChild(ViewGroup g) {
        for (int i = 0; i < g.getChildCount(); i++) {
            View ch = g.getChildAt(i);
            for (Class<?> k = ch.getClass(); k != null; k = k.getSuperclass()) {
                if (k.getName().endsWith(".MotionLayout")) return ch;
            }
        }
        return null;
    }

    private void show(boolean want, float expansion) {
        progress = Math.max(0f, Math.min(1f, expansion));
        if (want && !shown) {
            shown = true;
            stackOpen = false;
            scrollY = 0f;
            scroller.forceFinished(true);
            swipe.clear();
            gone.clear();
            tabPos = tab;
            reload();
            float z = 0f;
            ViewParent p = getParent();
            if (p instanceof ViewGroup) {
                ViewGroup g = (ViewGroup) p;
                for (int i = 0; i < g.getChildCount(); i++) {
                    View ch = g.getChildAt(i);
                    if (ch != this) z = Math.max(z, ch.getZ());
                }
            }
            setTranslationZ(z + 2f);
            setVisibility(VISIBLE);
            hideOneUi(true);
            MAIN.removeCallbacks(tick);
            MAIN.post(tick);
            if (!loggedShow) {
                loggedShow = true;
                XLog.i("notification center shown: " + items.size() + " notifications, "
                        + (stack.get() != null ? "One UI's list hidden" : "no One UI list found")
                        + (listener == null ? ", no listener yet" : ""));
            }
        } else if (!want && shown) {
            shown = false;
            setVisibility(GONE);
            hideOneUi(false);
            MAIN.removeCallbacks(tick);
            if (velocity != null) {
                velocity.recycle();
                velocity = null;
            }
        }
        if (shown) invalidate();
    }

    // ---- reading the notifications

    private void reload() {
        stale = false;
        items.clear();
        NotificationListenerService l = listener;
        if (l == null) {
            laidOut = false;
            return;
        }
        StatusBarNotification[] all;
        NotificationListenerService.RankingMap ranks = null;
        try {
            all = l.getActiveNotifications();
            ranks = l.getCurrentRanking();
        } catch (Throwable t) {
            XLog.e("notification center: read", t);
            all = null;
        }
        if (all == null) all = new StatusBarNotification[0];
        Set<String> withChildren = new HashSet<>();
        for (StatusBarNotification s : all) {
            if ((s.getNotification().flags & Notification.FLAG_GROUP_SUMMARY) == 0) {
                withChildren.add(s.getGroupKey());
            }
        }
        NotificationListenerService.Ranking r = new NotificationListenerService.Ranking();
        long now = System.currentTimeMillis();
        for (StatusBarNotification s : all) {
            try {
                Notification n = s.getNotification();
                Bundle x = n.extras;
                if (x != null && x.containsKey(Notification.EXTRA_MEDIA_SESSION)) continue;
                if ((n.flags & Notification.FLAG_GROUP_SUMMARY) != 0
                        && withChildren.contains(s.getGroupKey())) {
                    continue;
                }
                boolean ranked = ranks != null && ranks.getRanking(s.getKey(), r);
                if (ranked && r.isSuspended()) continue;
                Item it = new Item();
                it.key = s.getKey();
                it.pkg = s.getPackageName();
                it.title = str(x, Notification.EXTRA_TITLE);
                it.text = str(x, Notification.EXTRA_TEXT);
                if (it.text == null) it.text = str(x, Notification.EXTRA_BIG_TEXT);
                if (it.text == null) it.text = str(x, Notification.EXTRA_SUB_TEXT);
                if (it.text == null && n.tickerText != null) it.text = n.tickerText.toString();
                if (it.title == null) it.title = label(it.pkg);
                if (it.title == null && it.text == null) continue;
                it.when = n.when > 0 && n.when <= now + 60000 ? n.when : s.getPostTime();
                it.clearable = s.isClearable();
                it.autoCancel = (n.flags & Notification.FLAG_AUTO_CANCEL) != 0;
                it.intent = n.contentIntent;
                it.group = group(s, n, ranked ? r : null);
                it.icon = icon(it.pkg);
                items.add(it);
            } catch (Throwable t) {
                XLog.e("notification center: item", t);
            }
        }
        Collections.sort(items, new Comparator<Item>() {
            @Override
            public int compare(Item a, Item b) {
                return Long.compare(b.when, a.when);
            }
        });
        laidOut = false;
    }

    private static String str(Bundle x, String key) {
        if (x == null) return null;
        CharSequence c = x.getCharSequence(key);
        if (c == null) return null;
        String s = c.toString().trim();
        return s.isEmpty() ? null : s;
    }

    private static int group(StatusBarNotification s, Notification n,
                             NotificationListenerService.Ranking r) {
        String cat = n.category;
        String pkg = s.getPackageName().toLowerCase(Locale.ROOT);
        if (Notification.CATEGORY_CALL.equals(cat) || "missed_call".equals(cat)
                || pkg.contains("dialer") || pkg.contains("incallui") || pkg.endsWith(".phone")) {
            return G_CALL;
        }
        if ((n.flags & Notification.FLAG_ONGOING_EVENT) != 0
                && (Notification.CATEGORY_PROGRESS.equals(cat)
                || Notification.CATEGORY_NAVIGATION.equals(cat)
                || Notification.CATEGORY_STOPWATCH.equals(cat)
                || Notification.CATEGORY_WORKOUT.equals(cat)
                || n.extras.getInt(Notification.EXTRA_PROGRESS_MAX, 0) > 0)) {
            return G_LIVE;
        }
        if (Notification.CATEGORY_ALARM.equals(cat) || Notification.CATEGORY_REMINDER.equals(cat)
                || Notification.CATEGORY_EVENT.equals(cat) || pkg.contains("calendar")
                || pkg.contains("reminder") || pkg.contains("clockpackage")
                || pkg.contains("deskclock")) {
            return G_TIME;
        }
        if (Notification.CATEGORY_MESSAGE.equals(cat) || Notification.CATEGORY_EMAIL.equals(cat)
                || (r != null && r.isConversation())
                || n.extras.containsKey(Notification.EXTRA_MESSAGES)
                || pkg.contains("messag") || pkg.contains("whatsapp") || pkg.contains("telegram")
                || pkg.contains("viber") || pkg.contains("mail") || pkg.contains(".mms")) {
            return G_TALK;
        }
        return G_REST;
    }

    private String label(String pkg) {
        try {
            PackageManager pm = getContext().getPackageManager();
            ApplicationInfo ai = pm.getApplicationInfo(pkg, 0);
            CharSequence l = pm.getApplicationLabel(ai);
            return l != null ? l.toString() : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private Bitmap icon(String pkg) {
        if (icons.containsKey(pkg)) return icons.get(pkg);
        Bitmap b = null;
        try {
            Drawable d = getContext().getPackageManager().getApplicationIcon(pkg);
            int s = Math.max(16, Math.round(38f * u * 1.5f));
            b = Bitmap.createBitmap(s, s, Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(b);
            Path p = new Path();
            p.addRoundRect(0, 0, s, s, s * 0.225f, s * 0.225f, Path.Direction.CW);
            c.clipPath(p);
            d.setBounds(0, 0, s, s);
            d.draw(c);
        } catch (Throwable t) {
            b = null;
        }
        icons.put(pkg, b);
        return b;
    }

    // ---- layout

    private void layoutRows() {
        laidOut = true;
        rows.clear();
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) return;
        float base = Math.min(w, h);
        u = base / 393f;
        cw = Math.min(w - 28f * u, 520f * u);
        left = (w - cw) / 2f;
        if (statusBar <= 0f) {
            try {
                int id = getResources().getIdentifier("status_bar_height", "dimen", "android");
                statusBar = id != 0 ? getResources().getDimensionPixelSize(id) : 24f * u;
            } catch (Throwable t) {
                statusBar = 24f * u;
            }
        }
        fonts();
        float y = statusBar + 6f * u;
        y = add(R_HEADER, y, 46f * u, null) + 21f * u;
        y = add(R_SEG, y, 30f * u, null) + 18f * u;
        contentTop = y;
        boolean any = false;
        if (Media.has()) {
            y = add(R_MEDIA, y, 156f * u, null);
            any = true;
        }
        List<Item> live = new ArrayList<>();
        for (Item it : items) if (!gone.contains(it.key)) live.add(it);
        for (Item it : live) measure(it);
        if (tab == 1) {
            for (int i = 0; i < live.size(); i++) {
                y += any ? (i == 0 ? 32f * u : 8.5f * u) : 0f;
                y = add(R_CARD, y, live.get(i).h, live.get(i));
                any = true;
            }
        } else {
            for (int g = G_LIVE; g <= G_REST; g++) {
                List<Item> in = new ArrayList<>();
                for (Item it : live) if (it.group == g) in.add(it);
                if (in.isEmpty()) continue;
                if (g == G_REST && in.size() > 1 && !stackOpen) {
                    y += any ? 32f * u : 0f;
                    Row r = new Row();
                    r.type = R_STACK;
                    r.y = y;
                    r.item = in.get(0);
                    r.stackItems = in;
                    r.h = in.get(0).h + Math.min(2, in.size() - 1) * 31f * u;
                    rows.add(r);
                    y += r.h;
                    any = true;
                    continue;
                }
                for (int i = 0; i < in.size(); i++) {
                    y += any ? (i == 0 ? 32f * u : 8.5f * u) : 0f;
                    y = add(R_CARD, y, in.get(i).h, in.get(i));
                    any = true;
                }
            }
        }
        if (!any) y = add(R_EMPTY, y + 40f * u, 40f * u, null);
        y += 48f * u;
        maxScroll = Math.max(0f, y - h);
        scrollY = Math.max(0f, Math.min(maxScroll, scrollY));
    }

    private float add(int type, float y, float h, Item it) {
        Row r = new Row();
        r.type = type;
        r.y = y;
        r.h = h;
        r.item = it;
        rows.add(r);
        return y + h;
    }

    private void fonts() {
        title.setTypeface(face(600, 15f));
        title.setTextSize(15f * u);
        body.setTypeface(face(400, 15f));
        body.setTextSize(15f * u);
        small.setTypeface(face(400, 14f));
        small.setTextSize(14f * u);
    }

    private static Typeface face(int weight, float size) {
        Typeface t = null;
        try {
            t = Symbols.text(weight, size);
        } catch (Throwable ignored) {
            // The system font.
        }
        return t != null ? t : Typeface.create(Typeface.DEFAULT, weight, false);
    }

    private void measure(Item it) {
        float textW = cw - 61f * u - 14f * u;
        String time = when(it.when);
        float timeW = small.measureText(time) + 8f * u;
        it.titleShown = TextUtils.ellipsize(it.title != null ? it.title : "", title,
                Math.max(10f, textW - timeW), TextUtils.TruncateAt.END).toString();
        it.body = null;
        int lines = 1;
        if (it.text != null) {
            it.body = StaticLayout.Builder.obtain(it.text, 0, it.text.length(), body,
                            Math.max(10, Math.round(textW)))
                    .setMaxLines(2)
                    .setEllipsize(TextUtils.TruncateAt.END)
                    .setIncludePad(false)
                    .setAlignment(Layout.Alignment.ALIGN_NORMAL)
                    .build();
            lines = Math.max(1, it.body.getLineCount());
        }
        it.h = 63f * u + (it.text != null ? (lines - 1) * 18f * u : 0f);
    }

    private String when(long t) {
        long d = System.currentTimeMillis() - t;
        if (d < 60000L) return Lang.t("сейчас", "now");
        if (d < 3600000L) {
            long m = d / 60000L;
            return Lang.t(m + " мин назад", m + "m ago");
        }
        return DateFormat.getTimeFormat(getContext()).format(new Date(t));
    }

    // ---- drawing

    @Override
    protected void onSizeChanged(int w, int h, int ow, int oh) {
        super.onSizeChanged(w, h, ow, oh);
        laidOut = false;
        icons.clear();
    }

    @Override
    protected void onDraw(Canvas c) {
        if (!shown) return;
        if (stale) reload();
        if (!laidOut) layoutRows();
        float e = progress;
        for (int i = 0; i < rows.size(); i++) {
            Row r = rows.get(i);
            float top = r.y - scrollY;
            if (top > getHeight() || top + r.h + 40f * u < 0) continue;
            float k = Math.max(0f, Math.min(1f, e * 1.3f - Math.min(i, 8) * 0.04f));
            float a = EASE.getInterpolation(k);
            if (a <= 0.003f) continue;
            int save = c.save();
            c.translate(0f, (1f - a) * 34f * u);
            switch (r.type) {
                case R_HEADER:
                    drawHeader(c, top, a);
                    break;
                case R_SEG:
                    drawSeg(c, top, a);
                    break;
                case R_MEDIA:
                    drawMedia(c, top, a);
                    break;
                case R_CARD:
                    drawCard(c, r.item, left + offset(r.item), top, cw, a, true);
                    break;
                case R_STACK:
                    drawStack(c, r, top, a);
                    break;
                default:
                    drawEmpty(c, top, a);
                    break;
            }
            c.restoreToCount(save);
        }
    }

    private float offset(Item it) {
        Float f = swipe.get(it.key);
        return f != null ? f : 0f;
    }

    private void drawHeader(Canvas c, float top, float a) {
        Date now = new Date();
        String time = new java.text.SimpleDateFormat(
                DateFormat.is24HourFormat(getContext()) ? "H:mm" : "h:mm", Locale.getDefault())
                .format(now);
        String date = new java.text.SimpleDateFormat(
                DateFormat.getBestDateTimePattern(Locale.getDefault(), "MMMdEEE"),
                Locale.getDefault()).format(now);
        float base = top + 40f * u;
        big.setTypeface(face(700, 34f));
        big.setTextSize(34f * u);
        big.setColor(white(a));
        float x = left + 14f * u;
        c.drawText(time, x, base, big);
        x += big.measureText(time) + 16f * u;
        big.setTypeface(face(600, 25f));
        big.setTextSize(25f * u);
        big.setColor(white(0.86f * a));
        c.drawText(date, x, base, big);
    }

    private void drawSeg(Canvas c, float top, float a) {
        float sw = cw - 46f * u;
        float h = 30f * u;
        rect.set(left, top, left + sw, top + h);
        glass(c, rect, h / 2f, a, 0.24f, false);
        float half = (sw - 4f * u) / 2f;
        float px = left + 2f * u + tabPos * half;
        rect.set(px, top + 2f * u, px + half, top + h - 2f * u);
        fill.setShader(null);
        fill.setColor(argb(0.95f * a, 255, 255, 255));
        c.drawRoundRect(rect, h / 2f, h / 2f, fill);
        big.setTypeface(face(600, 14f));
        big.setTextSize(14f * u);
        String[] labels = {Lang.t("Приоритет", "Priority"), Lang.t("Недавние", "Recent")};
        for (int i = 0; i < 2; i++) {
            float sel = 1f - Math.min(1f, Math.abs(tabPos - i));
            int dark = 0xFF000000;
            int light = 0xFFFFFFFF;
            big.setColor(withAlpha(blend(light, dark, sel), (sel > 0.5f ? 0.88f : 0.92f) * a));
            float cx = left + 2f * u + half * i + half / 2f;
            float tw = big.measureText(labels[i]);
            c.drawText(labels[i], cx - tw / 2f, top + h / 2f + 5f * u, big);
        }
        float cx = left + cw - 16f * u;
        float cy = top + h / 2f;
        float r = 16f * u;
        rect.set(cx - r, cy - r, cx + r, cy + r);
        glass(c, rect, r, a, 0.26f, false);
        try {
            Glyphs.drawFit(c, "xmark", cx, cy, 13f * u, white(0.92f * a));
        } catch (Throwable t) {
            rim.setShader(null);
        }
    }

    private void drawEmpty(Canvas c, float top, float a) {
        big.setTypeface(face(500, 17f));
        big.setTextSize(17f * u);
        big.setColor(white(0.62f * a));
        String s = Lang.t("Нет уведомлений", "No Notifications");
        c.drawText(s, getWidth() / 2f - big.measureText(s) / 2f, top + 24f * u, big);
    }

    /** The glass of a card: its shadow, a light frost, a sheen at the top, a lit rim. */
    private void glass(Canvas c, RectF r, float radius, float a, float frost, boolean shade) {
        path.reset();
        path.addRoundRect(r, radius, radius, Path.Direction.CW);
        if (shade) {
            if (shadowFor != u) {
                shadowFor = u;
                shadow.setMaskFilter(new BlurMaskFilter(14f * u, BlurMaskFilter.Blur.NORMAL));
            }
            int save = c.save();
            c.clipOutPath(path);
            shadow.setColor(argb(0.22f * a, 0, 0, 0));
            c.drawRoundRect(r.left, r.top + 5f * u, r.right, r.bottom + 5f * u, radius, radius,
                    shadow);
            c.restoreToCount(save);
        }
        fill.setShader(null);
        fill.setColor(argb(frost * a, 255, 255, 255));
        c.drawPath(path, fill);
        sheen.setShader(new LinearGradient(0, r.top, 0, r.top + Math.min(r.height(), 40f * u),
                argb(0.10f * a, 255, 255, 255), 0, Shader.TileMode.CLAMP));
        c.drawPath(path, sheen);
        rim.setStyle(Paint.Style.STROKE);
        rim.setStrokeWidth(Math.max(1f, 1.1f * u));
        rim.setShader(new LinearGradient(r.left, r.top, r.right, r.bottom,
                new int[]{argb(0.62f * a, 255, 255, 255), argb(0.10f * a, 255, 255, 255),
                        argb(0.06f * a, 255, 255, 255), argb(0.40f * a, 255, 255, 255)},
                new float[]{0f, 0.35f, 0.65f, 1f}, Shader.TileMode.CLAMP));
        float in = rim.getStrokeWidth() / 2f;
        c.drawRoundRect(r.left + in, r.top + in, r.right - in, r.bottom - in, radius - in,
                radius - in, rim);
    }

    private void drawCard(Canvas c, Item it, float x, float y, float w, float a, boolean shade) {
        float h = it.h;
        rect.set(x, y, x + w, y + h);
        glass(c, rect, 24f * u, a, 0.20f, shade);
        float is = 38f * u;
        float iy = h <= 64f * u ? y + (h - is) / 2f : y + 12.5f * u;
        if (it.icon != null) {
            rect.set(x + 13f * u, iy, x + 13f * u + is, iy + is);
            bmp.setAlpha(Math.round(255 * a));
            c.drawBitmap(it.icon, null, rect, bmp);
        }
        float tx = x + 61f * u;
        float base = y + 27.5f * u;
        title.setColor(white(a));
        c.drawText(it.titleShown != null ? it.titleShown : "", tx, base, title);
        String time = when(it.when);
        small.setColor(white(0.6f * a));
        c.drawText(time, x + w - 14f * u - small.measureText(time), base, small);
        if (it.body != null) {
            body.setColor(white(0.92f * a));
            int save = c.save();
            c.translate(tx, y + 45.5f * u - it.body.getLineBaseline(0));
            it.body.draw(c);
            c.restoreToCount(save);
        }
    }

    private void drawStack(Canvas c, Row r, float top, float a) {
        Item first = r.item;
        int behind = Math.min(2, r.stackItems.size() - 1);
        float x0 = left + offset(first);
        for (int k = behind; k >= 1; k--) {
            Item it = r.stackItems.get(k);
            int save = c.save();
            clip.reset();
            clip.addRoundRect(x0, top, x0 + cw, top + first.h, 24f * u, 24f * u,
                    Path.Direction.CW);
            if (k == 2) {
                float s1 = 1f - 0.05f;
                float w1 = cw * s1;
                clip.addRoundRect(left + (cw - w1) / 2f, top + 31f * u, left + (cw + w1) / 2f,
                        top + 31f * u + first.h, 24f * u, 24f * u, Path.Direction.CW);
            }
            c.clipOutPath(clip);
            float s = 1f - 0.05f * k;
            float w = cw * s;
            float yk = top + 31f * u * k + first.h - it.h;
            drawCard(c, it, left + (cw - w) / 2f, yk, w, a * (k == 1 ? 0.85f : 0.7f), false);
            c.restoreToCount(save);
        }
        drawCard(c, first, x0, top, cw, a, true);
    }

    private void drawMedia(Canvas c, float y, float a) {
        float x = left;
        float w = cw;
        rect.set(x, y, x + w, y + 156f * u);
        glass(c, rect, 24f * u, a, 0.20f, true);
        Bitmap art = Media.art();
        float as = 59f * u;
        rect.set(x + 12f * u, y + 12f * u, x + 12f * u + as, y + 12f * u + as);
        if (art != null && !art.isRecycled()) {
            BitmapShader sh = new BitmapShader(art, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            Matrix m = new Matrix();
            float sc = Math.max(as / art.getWidth(), as / art.getHeight());
            m.setScale(sc, sc);
            m.postTranslate(rect.left + (as - art.getWidth() * sc) / 2f,
                    rect.top + (as - art.getHeight() * sc) / 2f);
            sh.setLocalMatrix(m);
            fill.setShader(sh);
            fill.setColor(argb(a, 255, 255, 255));
            c.drawRoundRect(rect, 12f * u, 12f * u, fill);
            fill.setShader(null);
        } else {
            fill.setShader(null);
            fill.setColor(argb(0.18f * a, 255, 255, 255));
            c.drawRoundRect(rect, 12f * u, 12f * u, fill);
        }
        float tx = x + 79f * u;
        float tw = w - 79f * u - 46f * u;
        big.setTypeface(face(600, 16f));
        big.setTextSize(16f * u);
        big.setColor(white(a));
        String t = Media.title();
        c.drawText(ell(t, big, tw), tx, y + 37f * u, big);
        big.setTypeface(face(400, 16f));
        big.setColor(white(0.6f * a));
        String ar = Media.artist();
        c.drawText(ell(ar, big, tw), tx, y + 59f * u, big);
        if (Media.playing()) {
            try {
                Glyphs.drawFit(c, "waveform", x + w - 26f * u, y + 27f * u, 22f * u,
                        argb(a, 48, 209, 88));
            } catch (Throwable ignored) {
                // No symbol.
            }
        }
        long dur = Media.duration();
        long pos = Math.max(0L, Math.min(dur, Media.position()));
        float bx0 = x + 54f * u;
        float bx1 = x + w - 54f * u;
        float by = y + 86f * u;
        fill.setColor(argb(0.25f * a, 255, 255, 255));
        c.drawRoundRect(bx0, by - 3f * u, bx1, by + 3f * u, 3f * u, 3f * u, fill);
        if (dur > 0) {
            fill.setColor(argb(0.62f * a, 255, 255, 255));
            c.drawRoundRect(bx0, by - 3f * u, bx0 + (bx1 - bx0) * pos / (float) dur,
                    by + 3f * u, 3f * u, 3f * u, fill);
        }
        small.setTextSize(12f * u);
        small.setColor(white(0.6f * a));
        String l = dur > 0 ? clock(pos) : "";
        String rr = dur > 0 ? "-" + clock(dur - pos) : "";
        c.drawText(l, x + 16f * u, by + 4.5f * u, small);
        c.drawText(rr, x + w - 14f * u - small.measureText(rr), by + 4.5f * u, small);
        small.setTextSize(14f * u);
        float cy = y + 125f * u;
        float mid = x + w / 2f;
        int col = white(0.95f * a);
        star(c, x + 29f * u, cy, 11f * u, col);
        try {
            Glyphs.drawFit(c, "backward.fill", mid - 73f * u, cy, 30f * u, col);
            Glyphs.drawFit(c, Media.playing() ? "pause.fill" : "play.fill", mid, cy, 30f * u, col);
            Glyphs.drawFit(c, "forward.fill", mid + 73f * u, cy, 30f * u, col);
            Glyphs.drawFit(c, "airplay.audio", x + w - 26f * u, cy, 24f * u, col);
        } catch (Throwable ignored) {
            // No symbols.
        }
    }

    private void star(Canvas c, float cx, float cy, float r, int color) {
        clip.reset();
        for (int i = 0; i < 10; i++) {
            double t = -Math.PI / 2 + i * Math.PI / 5;
            float rr = i % 2 == 0 ? r : r * 0.45f;
            float px = cx + (float) Math.cos(t) * rr;
            float py = cy + (float) Math.sin(t) * rr;
            if (i == 0) clip.moveTo(px, py);
            else clip.lineTo(px, py);
        }
        clip.close();
        fill.setShader(null);
        fill.setColor(color);
        c.drawPath(clip, fill);
    }

    private static String clock(long ms) {
        long s = ms / 1000L;
        return (s / 60L) + ":" + (s % 60L < 10 ? "0" : "") + (s % 60L);
    }

    private static String ell(String s, TextPaint p, float w) {
        if (s == null) return "";
        return TextUtils.ellipsize(s, p, Math.max(10f, w), TextUtils.TruncateAt.END).toString();
    }

    private static int argb(float a, int r, int g, int b) {
        int al = Math.max(0, Math.min(255, Math.round(a * 255f)));
        return (al << 24) | (r << 16) | (g << 8) | b;
    }

    private static int white(float a) {
        return argb(a, 255, 255, 255);
    }

    private static int withAlpha(int c, float a) {
        return (c & 0xFFFFFF) | (Math.max(0, Math.min(255, Math.round(a * 255f))) << 24);
    }

    private static int blend(int a, int b, float t) {
        int out = 0;
        for (int s = 0; s <= 16; s += 8) {
            int x = (a >>> s) & 255;
            int y = (b >>> s) & 255;
            out |= Math.round(x + (y - x) * t) << s;
        }
        return out | 0xFF000000;
    }

    // ---- touch

    private static final int M_NONE = 0;
    private static final int M_SCROLL = 1;
    private static final int M_SWIPE = 2;
    private static final int M_IGNORE = 3;

    @Override
    public boolean onTouchEvent(MotionEvent ev) {
        if (!shown) return false;
        if (velocity == null) velocity = VelocityTracker.obtain();
        velocity.addMovement(ev);
        float x = ev.getX();
        float y = ev.getY();
        switch (ev.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                scroller.forceFinished(true);
                downX = x;
                downY = y;
                lastY = y;
                mode = M_NONE;
                downRow = rowAt(y + scrollY);
                dragKey = null;
                if (maxScroll > 0f) requestDisallow(true);
                return true;
            case MotionEvent.ACTION_MOVE: {
                float dx = x - downX;
                float dy = y - downY;
                if (mode == M_NONE) {
                    if (Math.abs(dx) > slop && Math.abs(dx) > Math.abs(dy) * 1.2f
                            && downRow != null && (downRow.type == R_CARD
                            || downRow.type == R_STACK)) {
                        mode = M_SWIPE;
                        dragKey = downRow.item.key;
                        requestDisallow(true);
                    } else if (Math.abs(dy) > slop) {
                        mode = maxScroll > 0f ? M_SCROLL : M_IGNORE;
                        lastY = y;
                    }
                }
                if (mode == M_SCROLL) {
                    scrollY = Math.max(0f, Math.min(maxScroll, scrollY - (y - lastY)));
                    lastY = y;
                    invalidate();
                } else if (mode == M_SWIPE && dragKey != null) {
                    Item it = downRow.item;
                    swipe.put(dragKey, it.clearable ? dx : dx * 0.3f);
                    invalidate();
                }
                return true;
            }
            case MotionEvent.ACTION_UP: {
                velocity.computeCurrentVelocity(1000);
                float vx = velocity.getXVelocity();
                float vy = velocity.getYVelocity();
                if (mode == M_SCROLL && Math.abs(vy) > flingMin) {
                    scroller.fling(0, Math.round(scrollY), 0, Math.round(-vy), 0, 0, 0,
                            Math.round(maxScroll));
                    postInvalidateOnAnimation();
                } else if (mode == M_SWIPE && dragKey != null) {
                    release(downRow.item, x - downX, vx);
                } else if (mode == M_NONE) {
                    tap(x, y);
                }
                endTouch();
                return true;
            }
            case MotionEvent.ACTION_CANCEL:
                if (mode == M_SWIPE && dragKey != null) settle(dragKey, 0f, false);
                endTouch();
                return true;
            default:
                return true;
        }
    }

    private void endTouch() {
        mode = M_NONE;
        if (velocity != null) {
            velocity.recycle();
            velocity = null;
        }
    }

    private void requestDisallow(boolean b) {
        ViewParent p = getParent();
        if (p != null) p.requestDisallowInterceptTouchEvent(b);
    }

    @Override
    public void computeScroll() {
        if (scroller.computeScrollOffset()) {
            scrollY = Math.max(0f, Math.min(maxScroll, scroller.getCurrY()));
            postInvalidateOnAnimation();
        }
    }

    private Row rowAt(float y) {
        for (Row r : rows) {
            if (y >= r.y && y <= r.y + r.h) return r;
        }
        return null;
    }

    private void release(Item it, float dx, float vx) {
        boolean out = it.clearable && (Math.abs(dx) > cw * 0.35f
                || (Math.abs(vx) > 900f * u && Math.signum(vx) == Math.signum(dx)));
        settle(it.key, out ? Math.signum(dx == 0 ? vx : dx) * (getWidth() + 40f * u) : 0f, out);
    }

    private void settle(final String key, final float to, final boolean dismiss) {
        Float f = swipe.get(key);
        final float from = f != null ? f : 0f;
        ValueAnimator an = ValueAnimator.ofFloat(0f, 1f);
        an.setDuration(dismiss ? 220 : 300);
        an.setInterpolator(EASE);
        an.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator v) {
                float t = (Float) v.getAnimatedValue();
                swipe.put(key, from + (to - from) * t);
                invalidate();
                if (t >= 1f) {
                    if (dismiss) {
                        gone.add(key);
                        swipe.remove(key);
                        laidOut = false;
                        cancel(key);
                    } else {
                        swipe.remove(key);
                    }
                    invalidate();
                }
            }
        });
        an.start();
    }

    private static void cancel(String key) {
        NotificationListenerService l = listener;
        if (l == null) return;
        try {
            l.cancelNotification(key);
        } catch (Throwable t) {
            XLog.e("notification center: dismiss", t);
        }
    }

    private void tap(float x, float y) {
        float cy = y + scrollY;
        Row r = rowAt(cy);
        if (r == null) {
            Launch.collapse();
            return;
        }
        float ry = cy - r.y;
        switch (r.type) {
            case R_SEG: {
                float sw = cw - 46f * u;
                if (x >= left + cw - 34f * u) {
                    clearAll();
                } else if (x >= left && x <= left + sw) {
                    setTab(x < left + sw / 2f ? 0 : 1);
                }
                return;
            }
            case R_MEDIA:
                mediaTap(x - left, ry);
                return;
            case R_CARD:
                open(r.item);
                return;
            case R_STACK:
                if (ry <= r.item.h) {
                    stackOpen = true;
                    laidOut = false;
                    invalidate();
                } else {
                    stackOpen = true;
                    laidOut = false;
                    invalidate();
                }
                return;
            case R_HEADER:
            case R_EMPTY:
            default:
                Launch.collapse();
        }
    }

    private void setTab(int t) {
        if (t == tab) return;
        tab = t;
        laidOut = false;
        scrollY = 0f;
        if (tabAnim != null) tabAnim.cancel();
        final float from = tabPos;
        final float to = t;
        tabAnim = ValueAnimator.ofFloat(0f, 1f);
        tabAnim.setDuration(320);
        tabAnim.setInterpolator(EASE);
        tabAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator v) {
                tabPos = from + (to - from) * (Float) v.getAnimatedValue();
                invalidate();
            }
        });
        tabAnim.start();
        invalidate();
    }

    private void clearAll() {
        NotificationListenerService l = listener;
        List<String> keys = new ArrayList<>();
        for (Item it : items) {
            if (it.clearable && !gone.contains(it.key)) {
                keys.add(it.key);
                gone.add(it.key);
            }
        }
        laidOut = false;
        invalidate();
        if (l == null || keys.isEmpty()) return;
        try {
            l.cancelNotifications(keys.toArray(new String[0]));
        } catch (Throwable t) {
            XLog.e("notification center: clear all", t);
        }
    }

    private void mediaTap(float x, float y) {
        float w = cw;
        float mid = w / 2f;
        if (y >= 100f * u) {
            if (Math.abs(x - (mid - 73f * u)) < 30f * u) {
                Media.previous();
            } else if (Math.abs(x - mid) < 30f * u) {
                Media.playPause();
            } else if (Math.abs(x - (mid + 73f * u)) < 30f * u) {
                Media.next();
            } else if (x > w - 56f * u) {
                try {
                    Launch.mediaOutput(Media.packageName());
                } catch (Throwable t) {
                    XLog.e("notification center: output", t);
                }
            }
            invalidate();
            return;
        }
        MediaController mc = Media.controller();
        PendingIntent pi = mc != null ? mc.getSessionActivity() : null;
        if (pi != null) {
            send(pi);
        }
    }

    private void open(Item it) {
        if (it.intent != null) send(it.intent);
        else Launch.collapse();
        if (it.autoCancel && it.clearable) cancel(it.key);
    }

    private void send(PendingIntent pi) {
        boolean done = false;
        Object st = Launch.starter;
        if (st != null) {
            try {
                Method m = st.getClass().getMethod("startPendingIntentDismissingKeyguard",
                        PendingIntent.class);
                m.invoke(st, pi);
                done = true;
            } catch (Throwable t) {
                XLog.e("notification center: starter", t);
            }
        }
        if (!done) {
            try {
                ActivityOptions o = ActivityOptions.makeBasic();
                o.setPendingIntentBackgroundActivityStartMode(
                        ActivityOptions.MODE_BACKGROUND_ACTIVITY_START_ALLOWED);
                pi.send(getContext(), 0, null, null, null, null, o.toBundle());
            } catch (Throwable t) {
                XLog.e("notification center: open", t);
            }
        }
        Launch.collapse();
    }
}
