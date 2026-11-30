package dev.flexy.controlcenter;

import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ServiceInfo;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.Icon;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.LocaleList;
import android.os.Process;
import android.os.SystemClock;
import android.os.UserHandle;
import android.service.quicksettings.Tile;
import android.util.Pair;
import android.util.SizeF;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.AdapterView;
import android.widget.Checkable;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.RemoteViews;
import android.widget.TextView;
import dev.flexy.controlcenter.FocusModes;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.lang.reflect.Proxy;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Optional;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicBoolean;

/* loaded from: classes.dex */
final class FocusRoutines {
    private static final String CALLBACK = "com.android.systemui.plugins.qs.QSTile$Callback";
    private static final InvocationHandler CAPTURE;
    private static final long CHECK_EVERY_MS = 60000;
    private static final String DETAIL_META = "android.service.quicksettings.SEM_SUPPORT_DETAIL_VIEW";
    private static final long EXPECT_MS = 5000;
    private static final Runnable EXPIRED;
    private static final Runnable FETCH;
    static final String G_BOOK = "routine.book";
    static final String G_CAR = "routine.car";
    static final String G_GAME = "routine.game";
    static final String G_LEAF = "routine.leaf";
    static final String G_MODE = "routine.mode";
    static final String G_RUN = "routine.run";
    static final String G_THEATER = "routine.theater";
    static final String ID_PREFIX = "routine:";
    private static final int[] KEY_KINDS;
    private static final String[][] KEY_WORDS;
    private static final int MASK_PX = 72;
    private static final int MAX_ITEMS = 24;
    private static final int MAX_LOOKS = 48;
    static final String SPEC = "custom(com.samsung.android.app.routines/.LifestyleModeTile)";
    private static final String SYNTHETIC = "routine.tile:";
    private static final InvocationHandler TILE_CALLBACK;
    private static volatile String announced;
    private static boolean applyHasSize;
    private static Method applyMethod;
    private static Object callback;
    private static Capture capturing;
    private static volatile long checkedAt;
    private static volatile boolean detail;
    private static int emptyReads;
    private static volatile String expectId;
    private static volatile boolean expectOn;
    private static volatile long expectUntil;
    private static volatile boolean fetched;
    private static Class<?> handlerClass;
    private static Object handlerProxy;
    private static Field imageResource;
    private static boolean imageResourceTried;
    private static String lastLogged;
    private static String lastLooks;
    private static Context panelCtx;
    private static String panelFor;
    private static Method piGetIntent;
    private static boolean piIntentFailed;
    private static volatile boolean present;
    private static int retries;
    private static volatile boolean shown;
    static final String PKG = "com.samsung.android.app.routines";
    private static final ComponentName TILE = new ComponentName(PKG, "com.samsung.android.app.routines.LifestyleModeTile");
    private static final int[] CUSTOM_COLORS = {-27392, -13318311, -16726082, -13455898, -16745729, -10987818, -5287202, -53931, -6126498};
    private static final AtomicBoolean CHECKING = new AtomicBoolean();
    private static volatile WeakReference<Object> tileRef = new WeakReference<>(null);
    private static volatile TileState tileState = new TileState(-1, null, null, null);
    private static final ConcurrentHashMap<String, Long> LAST_USED = new ConcurrentHashMap<>();
    private static volatile Entry[] entries = new Entry[0];
    private static ArrayList<Item> items = new ArrayList<>();
    private static final HashMap<String, Look> LOOKS = new HashMap<>();
    private static final HashMap<Class<?>, Field[]> FIELDS = new HashMap<>();
    private static final HashMap<PendingIntent, String> PI_WORDS = new HashMap<>();
    private static final AtomicBoolean QUEUED = new AtomicBoolean();
    private static final HashSet<String> LOGGED = new HashSet<>();

    static {
        InvocationHandler invocationHandler;
        Runnable runnable;
        InvocationHandler invocationHandler2;
        invocationHandler = FocusRoutines$$Lambda$12.instance;
        TILE_CALLBACK = invocationHandler;
        runnable = FocusRoutines$$Lambda$13.instance;
        EXPIRED = runnable;
        FETCH = new Runnable() { // from class: dev.flexy.controlcenter.FocusRoutines.1
            @Override // java.lang.Runnable
            public void run() {
                FocusRoutines.QUEUED.set(false);
                try {
                    FocusRoutines.fetch(this);
                } catch (Throwable th) {
                    FocusRoutines.logOnce("routines fetch", th);
                }
            }
        };
        KEY_KINDS = new int[]{1, 4, 5, 2, 6, 7, 8, 9, 3};
        KEY_WORDS = new String[][]{new String[]{"sleep", "sleeping", "bedtime", "bed", "night", "nighttime"}, new String[]{"driving", "drive", "car"}, new String[]{"exercise", "exercising", "workout", "fitness", "sport", "sports", "running", "gym"}, new String[]{"work", "working", "office"}, new String[]{"relax", "relaxing", "relaxation", "mindful", "mindfulness", "meditation", "calm"}, new String[]{"game", "games", "gaming"}, new String[]{"reading", "book", "books"}, new String[]{"theater", "theatre", "movie", "movies", "cinema"}, new String[]{"personal"}};
        invocationHandler2 = FocusRoutines$$Lambda$14.instance;
        CAPTURE = invocationHandler2;
    }

    static final class Entry {
        final int iconColor;
        final String id;
        final int kind;
        final Bitmap mask;
        final String name;
        final int nameKind;
        final Boolean state;
        final boolean synthetic;

        Entry(String str, String str2, Boolean bool, Bitmap bitmap, int i, boolean z, int i2) {
            this.id = str;
            this.name = str2;
            this.state = bool;
            this.mask = bitmap;
            this.iconColor = i;
            this.synthetic = z;
            this.kind = i2;
            this.nameKind = FocusModes.kindOf(str2, -1);
        }

        boolean same(Entry entry) {
            return entry != null && this.id.equals(entry.id) && this.name.equals(entry.name) && (this.state != null ? this.state.equals(entry.state) : entry.state == null) && this.mask == entry.mask && this.iconColor == entry.iconColor && this.synthetic == entry.synthetic && this.kind == entry.kind;
        }
    }

    private static final class Look {
        final int color;
        final int kind;
        final Bitmap mask;
        final Object src;

        Look(int i, Bitmap bitmap, int i2, Object obj) {
            this.kind = i;
            this.mask = bitmap;
            this.color = i2;
            this.src = obj;
        }
    }

    private static final class Node {
        boolean container;
        final Node parent;
        final ArrayList<String> texts = new ArrayList<>(4);
        final ArrayList<String> textRes = new ArrayList<>(4);
        final StringBuilder icons = new StringBuilder();
        final StringBuilder other = new StringBuilder();

        Node(Node node) {
            this.parent = node;
        }
    }

    private static final class TileState {
        final String defaultLabel;
        final String label;
        final int state;
        final String subtitle;

        TileState(int i, String str, String str2, String str3) {
            this.state = i;
            this.label = str;
            this.subtitle = str2;
            this.defaultLabel = str3;
        }

        boolean same(TileState tileState) {
            return tileState != null && this.state == tileState.state && FocusRoutines.eq(this.label, tileState.label) && FocusRoutines.eq(this.subtitle, tileState.subtitle) && FocusRoutines.eq(this.defaultLabel, tileState.defaultLabel);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Item {
        boolean activity;
        final ArrayList<View> iconViews;
        final ArrayList<Drawable> icons;
        String id;
        final StringBuilder keyA;
        final StringBuilder keyB;
        int kind;
        String name;
        String nameRes;
        PendingIntent pi;
        Object response;
        View root;
        Boolean state;
        boolean toggle;
        String via;
        View view;

        private Item() {
            this.icons = new ArrayList<>(2);
            this.iconViews = new ArrayList<>(2);
            this.keyA = new StringBuilder();
            this.keyB = new StringBuilder();
            this.kind = -1;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Capture {
        PendingIntent pi;
        Object response;
        View view;

        private Capture() {
        }
    }

    private static final class Mask {
        final Bitmap bitmap;
        final int color;

        Mask(Bitmap bitmap, int i) {
            this.bitmap = bitmap;
            this.color = i;
        }
    }

    private FocusRoutines() {
    }

    static void install() {
        try {
            glyphs();
        } catch (Throwable th) {
            logOnce("routines glyphs", th);
        }
        check(false);
    }

    private static void glyphs() {
        GlyphData.alias(G_CAR, "car");
        GlyphData.alias(G_RUN, "focus.run");
        GlyphData.alias(G_LEAF, "focus.mindfulness");
        GlyphData.alias(G_THEATER, "focus.theater");
        GlyphData.alias(G_GAME, "focus.gamecontroller");
        GlyphData.alias(G_BOOK, "focus.book");
        GlyphData.alias(G_MODE, "focus.other");
        Symbols.add(G_CAR, "car.fill", 1050201);
        Symbols.add(G_RUN, "figure.run", 1049651);
        Symbols.add(G_LEAF, "leaf.fill", 1050995);
        Symbols.add(G_THEATER, "theatermasks.fill", 1052328);
        Symbols.add(G_GAME, "gamecontroller.fill", 1050361);
        Symbols.add(G_BOOK, "book.fill", 1049179);
        Symbols.add(G_MODE, "sparkles", 1049023);
    }

    private static void check(boolean z) {
        Handler background;
        long uptimeMillis = SystemClock.uptimeMillis();
        if ((z || checkedAt == 0 || uptimeMillis - checkedAt >= CHECK_EVERY_MS) && (background = Controls.background()) != null && CHECKING.compareAndSet(false, true)) {
            background.post(FocusRoutines$$Lambda$1.instance);
        }
    }

    static /* synthetic */ void lambda$check$0() {
        try {
            checkNow();
        } catch (Throwable th) {
            logOnce("routines check", th);
        } finally {
            checkedAt = SystemClock.uptimeMillis();
            CHECKING.set(false);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0025  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0046  */
    /* JADX WARN: Removed duplicated region for block: B:18:0x004d  */
    /* JADX WARN: Removed duplicated region for block: B:25:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00af  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x009e  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x00a4  */
    /* JADX WARN: Unreachable blocks removed: 1, instructions: 1 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static void checkNow() {
        boolean z;
        String str;
        String str2;
        Runnable runnable;
        ServiceInfo serviceInfo;
        boolean z2 = true;
        Context context = Controls.context();
        if (context != null) {
            boolean z3 = present;
            PackageManager packageManager = context.getPackageManager();
            try {
                if (!packageManager.getApplicationInfo(PKG, 0).enabled) {
                    str = "disabled";
                    z = false;
                    z2 = false;
                } else {
                    try {
                        serviceInfo = packageManager.getServiceInfo(TILE, 128);
                    } catch (PackageManager.NameNotFoundException e) {
                        serviceInfo = null;
                    }
                    if (serviceInfo != null) {
                        if (serviceInfo.enabled) {
                            try {
                                if (serviceInfo.metaData != null) {
                                    if (serviceInfo.metaData.getBoolean(DETAIL_META, false)) {
                                        z = true;
                                        str = !z ? "detail view" : "no detail view: the running mode only";
                                    }
                                }
                                z = false;
                                if (!z) {
                                }
                            } catch (PackageManager.NameNotFoundException e2) {
                                z = false;
                                str = "not installed";
                                detail = z;
                                present = z2;
                                if (!z2) {
                                }
                                if (!str2.equals(announced)) {
                                }
                                if (z2 == z3) {
                                }
                            }
                        }
                    }
                    str = "no LifestyleModeTile";
                    z = false;
                    z2 = false;
                }
            } catch (PackageManager.NameNotFoundException e3) {
                z = false;
                z2 = false;
            }
            detail = z;
            present = z2;
            str2 = !z2 ? "focus: Modes and Routines found (LifestyleModeTile, " + str + ")" : "focus: Modes and Routines not available (" + str + "): Focus list as before";
            if (!str2.equals(announced)) {
                announced = str2;
                XLog.i(str2);
            }
            if (z2 == z3) {
                if (!z2) {
                    entries = new Entry[0];
                    items = new ArrayList<>();
                    LOOKS.clear();
                    PI_WORDS.clear();
                    panelCtx = null;
                    panelFor = null;
                }
                Handler handler = Controls.handler();
                if (handler != null) {
                    runnable = FocusRoutines$$Lambda$2.instance;
                    handler.post(runnable);
                }
            }
        }
    }

    static /* synthetic */ void lambda$checkNow$1() {
        try {
            if (present && shown) {
                attachTile();
                refresh(450L);
            }
            FocusModes.changed();
        } catch (Throwable th) {
            logOnce("routines present", th);
        }
    }

    static void onShown(boolean z) {
        shown = z;
        if (z) {
            check(false);
            if (present) {
                attachTile();
                if (!fetched) {
                    refresh(450L);
                }
            }
        }
    }

    static void prepare() {
        if (!present) {
            check(true);
        } else {
            attachTile();
            refresh(0L);
        }
    }

    static boolean holds(String str) {
        return present && SPEC.equals(str);
    }

    static boolean present() {
        return present;
    }

    private static void attachTile() {
        Object request = CtlTiles.request(SPEC);
        Object obj = tileRef.get();
        if (request == null) {
            if (obj != null) {
                detach(obj);
            }
            tileRef = new WeakReference<>(null);
            return;
        }
        if (request != obj) {
            if (obj != null) {
                detach(obj);
            }
            tileRef = new WeakReference<>(request);
            try {
                ClassLoader classLoader = Sys.classLoader();
                if (classLoader == null) {
                    classLoader = request.getClass().getClassLoader();
                }
                Class<?> cls = Class.forName(CALLBACK, false, classLoader);
                callback = Proxy.newProxyInstance(cls.getClassLoader(), new Class[]{cls}, TILE_CALLBACK);
                Sys.call(request, "addCallback", callback);
            } catch (Throwable th) {
                callback = null;
                logOnce("routines tile callback", th);
            }
        }
        readTile();
    }

    private static void detach(Object obj) {
        Object obj2 = callback;
        callback = null;
        if (obj2 != null) {
            try {
                Sys.call(obj, "removeCallback", obj2);
            } catch (Throwable th) {
                logOnce("routines tile callback off", th);
            }
        }
    }

    static /* synthetic */ Object lambda$static$3(Object obj, Method method, Object[] objArr) throws Throwable {
        Runnable runnable;
        String name = method.getName();
        if ("onStateChanged".equals(name)) {
            Handler handler = Controls.handler();
            if (handler != null) {
                runnable = FocusRoutines$$Lambda$11.instance;
                handler.post(runnable);
            }
            return null;
        }
        if ("equals".equals(name)) {
            return Boolean.valueOf(objArr != null && objArr.length == 1 && obj == objArr[0]);
        }
        if ("hashCode".equals(name)) {
            return Integer.valueOf(System.identityHashCode(obj));
        }
        if ("toString".equals(name)) {
            return "ControlCenterRoutines";
        }
        Class<?> returnType = method.getReturnType();
        if (returnType == Boolean.TYPE) {
            return Boolean.FALSE;
        }
        if (returnType == Integer.TYPE) {
            return 0;
        }
        if (returnType == Long.TYPE) {
            return 0L;
        }
        if (returnType == Float.TYPE) {
            return Float.valueOf(0.0f);
        }
        return null;
    }

    static /* synthetic */ void lambda$static$2() {
        try {
            readTile();
        } catch (Throwable th) {
            logOnce("routines tile state", th);
        }
    }

    private static void readTile() {
        Object obj = tileRef.get();
        if (obj != null) {
            Object call = Sys.call(obj, "getQsTile", new Object[0]);
            if (call instanceof Tile) {
                Tile tile = (Tile) call;
                CharSequence charSequence = null;
                try {
                    charSequence = tile.getSubtitle();
                } catch (Throwable th) {
                }
                TileState tileState2 = new TileState(tile.getState(), str(tile.getLabel()), str(charSequence), str(Sys.get(obj, "mDefaultLabel")));
                if (!tileState2.same(tileState)) {
                    tileState = tileState2;
                    FocusModes.changed();
                    refresh(300L);
                }
            }
        }
    }

    static void expect(String str, boolean z) {
        expectId = str;
        expectOn = z;
        expectUntil = SystemClock.uptimeMillis() + EXPECT_MS;
        if (z) {
            LAST_USED.put(str, Long.valueOf(System.currentTimeMillis()));
        }
        Handler handler = Controls.handler();
        if (handler != null) {
            handler.removeCallbacks(EXPIRED);
            handler.postDelayed(EXPIRED, 5050L);
        }
    }

    static /* synthetic */ void lambda$static$4() {
        try {
            FocusModes.changed();
        } catch (Throwable th) {
            logOnce("routines expired", th);
        }
    }

    static void openApp() {
        Object obj = tileRef.get();
        Object request = (obj == null && present) ? CtlTiles.request(SPEC) : obj;
        Object obj2 = request != null ? Sys.get(request, "mSettingsIntent") : null;
        if (!(obj2 instanceof Intent) || !Launch.start(new Intent((Intent) obj2))) {
            Object call = request != null ? Sys.call(request, "getLongClickIntent", new Object[0]) : null;
            if (!(call instanceof Intent) || !Launch.start(new Intent((Intent) call))) {
                Launch.open(PKG);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void refresh(long j) {
        Handler background;
        if (present && (background = Controls.background()) != null && QUEUED.compareAndSet(false, true)) {
            retries = 0;
            background.postDelayed(FETCH, j);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void fetch(Runnable runnable) {
        boolean z;
        RemoteViews remoteViews;
        if (present) {
            Context context = Controls.context();
            Object obj = tileRef.get();
            if (context != null && obj != null) {
                if (detail) {
                    Object obj2 = Sys.get(obj, "mService");
                    Object obj3 = Sys.get(obj2, "mOptionalWrapper");
                    if ((obj3 instanceof Optional) && ((Optional) obj3).isPresent()) {
                        Object call = Sys.call(obj2, "semGetDetailView", new Object[0]);
                        remoteViews = call instanceof RemoteViews ? (RemoteViews) call : null;
                        z = remoteViews != null;
                    } else {
                        Object obj4 = Sys.get(obj, "mDetailView");
                        RemoteViews remoteViews2 = obj4 instanceof RemoteViews ? (RemoteViews) obj4 : null;
                        Handler background = Controls.background();
                        if (retries < 4 && background != null && shown) {
                            retries++;
                            if (QUEUED.compareAndSet(false, true)) {
                                background.postDelayed(runnable, 600L);
                            }
                        }
                        z = false;
                        remoteViews = remoteViews2;
                    }
                } else {
                    z = false;
                    remoteViews = null;
                }
                ArrayList<Item> parse = remoteViews != null ? parse(context, panelContext(context, remoteViews), remoteViews) : null;
                if (parse != null) {
                    if (parse.isEmpty() && entries.length > 0) {
                        if (!z) {
                            return;
                        }
                        int i = emptyReads + 1;
                        emptyReads = i;
                        if (i < 2) {
                            return;
                        }
                    }
                    if (z || !fewer(parse)) {
                        emptyReads = 0;
                        fetched = true;
                        items = parse;
                        Entry[] entryArr = new Entry[parse.size()];
                        for (int i2 = 0; i2 < entryArr.length; i2++) {
                            Item item = parse.get(i2);
                            Look look = look(item);
                            entryArr[i2] = new Entry(item.id, item.name, item.state, look.mask, look.color, false, look.kind);
                        }
                        publish(entryArr);
                    }
                }
            }
        }
    }

    private static Look look(Item item) {
        int i;
        Object obj;
        Bitmap bitmap;
        int i2;
        Bitmap bitmap2;
        Object obj2;
        int i3 = 0;
        String lowerCase = item.name.toLowerCase(Locale.ROOT);
        Look look = LOOKS.get(lowerCase);
        if (item.kind >= 0) {
            i = item.kind;
        } else {
            i = look != null ? look.kind : -1;
        }
        if (item.icons.isEmpty()) {
            obj = null;
            bitmap = null;
        } else {
            if (look != null && look.mask != null && look.src != null) {
                Iterator<Drawable> it = item.icons.iterator();
                while (it.hasNext()) {
                    if (it.next().getConstantState() == look.src) {
                        bitmap2 = look.mask;
                        i2 = look.color;
                        obj = look.src;
                        break;
                    }
                }
            }
            obj = null;
            i2 = 0;
            bitmap2 = null;
            if (bitmap2 == null) {
                int i4 = 0;
                Object obj3 = obj;
                while (i4 < item.icons.size() && bitmap2 == null) {
                    Mask render = render(item.iconViews.get(i4), item.icons.get(i4));
                    if (render != null) {
                        bitmap2 = render.bitmap;
                        i2 = render.color;
                        obj2 = item.icons.get(i4).getConstantState();
                    } else {
                        obj2 = obj3;
                    }
                    i4++;
                    obj3 = obj2;
                }
                if (bitmap2 == null || look == null || look.mask == null || look.color != i2 || !sameMask(look.mask, bitmap2)) {
                    obj = obj3;
                    i3 = i2;
                    bitmap = bitmap2;
                } else {
                    bitmap2.recycle();
                    obj = obj3;
                    i3 = i2;
                    bitmap = look.mask;
                }
            } else {
                i3 = i2;
                bitmap = bitmap2;
            }
        }
        if (bitmap == null && look != null) {
            bitmap = look.mask;
            i3 = look.color;
            obj = look.src;
        }
        Look look2 = new Look(i, bitmap, i3, obj);
        if (look == null || look.kind != i || look.mask != bitmap || look.src != obj) {
            if (look == null && LOOKS.size() >= MAX_LOOKS) {
                LOOKS.clear();
            }
            LOOKS.put(lowerCase, look2);
        }
        return look2;
    }

    private static boolean fewer(ArrayList<Item> arrayList) {
        boolean z;
        Entry[] entryArr = entries;
        int i = 0;
        for (Entry entry : entryArr) {
            if (!entry.synthetic) {
                i++;
            }
        }
        if (arrayList.size() >= i) {
            return false;
        }
        Iterator<Item> it = arrayList.iterator();
        while (it.hasNext()) {
            Item next = it.next();
            int length = entryArr.length;
            int i2 = 0;
            while (true) {
                if (i2 >= length) {
                    z = false;
                    break;
                }
                if (entryArr[i2].id.equals(next.id)) {
                    z = true;
                    break;
                }
                i2++;
            }
            if (!z) {
                return false;
            }
        }
        return true;
    }

    private static boolean sameMask(Bitmap bitmap, Bitmap bitmap2) {
        try {
            return bitmap.sameAs(bitmap2);
        } catch (Throwable th) {
            return false;
        }
    }

    private static Context panelContext(Context context, RemoteViews remoteViews) {
        Context context2;
        Object obj = Sys.get(remoteViews, "mApplication");
        ApplicationInfo applicationInfo = obj instanceof ApplicationInfo ? (ApplicationInfo) obj : null;
        String str = (applicationInfo == null || applicationInfo.packageName == null) ? PKG : applicationInfo.packageName;
        int myUid = Process.myUid() / 100000;
        int i = applicationInfo != null ? applicationInfo.uid / 100000 : myUid;
        Locale phoneLocale = phoneLocale();
        String str2 = str + '|' + i + '|' + (applicationInfo != null ? applicationInfo.sourceDir : "") + '|' + phoneLocale.toLanguageTag();
        if (str2.equals(panelFor)) {
            return panelCtx != null ? panelCtx : context;
        }
        panelFor = str2;
        panelCtx = null;
        try {
            if (i == myUid) {
                context2 = context.createPackageContext(str, 4);
            } else {
                context2 = (Context) Context.class.getMethod("createPackageContextAsUser", String.class, Integer.TYPE, UserHandle.class).invoke(context, str, 4, UserHandle.getUserHandleForUid(applicationInfo.uid));
            }
            Configuration configuration = new Configuration();
            configuration.setLocales(new LocaleList(phoneLocale));
            panelCtx = context2.createConfigurationContext(configuration);
        } catch (Throwable th) {
            logOnce("routines panel context", th);
        }
        return panelCtx != null ? panelCtx : context;
    }

    private static Locale phoneLocale() {
        try {
            LocaleList locales = Resources.getSystem().getConfiguration().getLocales();
            if (locales != null && !locales.isEmpty() && locales.get(0) != null) {
                return locales.get(0);
            }
        } catch (Throwable th) {
        }
        Locale locale = Locale.getDefault();
        return locale == null ? Locale.ENGLISH : locale;
    }

    private static void publish(Entry[] entryArr) {
        Entry[] entryArr2 = entries;
        boolean z = entryArr2.length == entryArr.length;
        for (int i = 0; z && i < entryArr.length; i++) {
            z = entryArr[i].same(entryArr2[i]);
        }
        if (!z) {
            entries = entryArr;
            FocusModes.changed();
        }
    }

    private static ArrayList<Item> parse(Context context, Context context2, RemoteViews remoteViews) {
        View apply;
        CharSequence contentDescription;
        Item item;
        try {
            apply = apply(context2, remoteViews, new FrameLayout(context));
        } catch (Throwable th) {
            logOnce("routines apply", th);
            if (context2 == context) {
                return null;
            }
            try {
                apply = apply(context, remoteViews, new FrameLayout(context));
            } catch (Throwable th2) {
                logOnce("routines apply (System UI's context)", th2);
                return null;
            }
        }
        if (apply == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        walk(apply, 0, arrayList);
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            Item item2 = (Item) it.next();
            item2.name = text(item2.root);
            images(item2.root, item2);
            item2.state = state(item2.root);
        }
        ArrayList arrayList2 = new ArrayList();
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            Item item3 = (Item) it2.next();
            Iterator it3 = arrayList.iterator();
            while (true) {
                if (!it3.hasNext()) {
                    item = null;
                    break;
                }
                item = (Item) it3.next();
                if (item != item3 && isInside(item3.root, item.root)) {
                    break;
                }
            }
            if (item != null && (item3.name == null || item3.name.equals(item.name))) {
                if (item3.toggle) {
                    item.view = item3.view;
                    item.pi = item3.pi;
                    item.response = item3.response;
                    item.toggle = true;
                    if (item3.state != null) {
                        item.state = item3.state;
                    }
                }
            } else {
                arrayList2.add(item3);
            }
        }
        Iterator it4 = arrayList2.iterator();
        while (it4.hasNext()) {
            Item item4 = (Item) it4.next();
            if (item4.name == null || item4.icons.isEmpty()) {
                ViewParent parent = item4.root.getParent();
                for (int i = 0; i < 2 && (parent instanceof View) && !holdsOther((View) parent, item4, arrayList2); i++) {
                    if (item4.name == null) {
                        item4.name = text((View) parent);
                    }
                    if (item4.icons.isEmpty()) {
                        images((View) parent, item4);
                    }
                    if (item4.name != null && !item4.icons.isEmpty()) {
                        break;
                    }
                    parent = parent.getParent();
                }
                if (item4.name == null && (contentDescription = item4.root.getContentDescription()) != null && contentDescription.toString().trim().length() > 0) {
                    item4.name = contentDescription.toString().trim();
                }
            }
        }
        Iterator it5 = arrayList2.iterator();
        int i2 = 0;
        while (it5.hasNext()) {
            i2 = !((Item) it5.next()).icons.isEmpty() ? i2 + 1 : i2;
        }
        ArrayList<Item> arrayList3 = new ArrayList<>();
        HashSet hashSet = new HashSet();
        Iterator it6 = arrayList2.iterator();
        boolean z = false;
        while (it6.hasNext()) {
            Item item5 = (Item) it6.next();
            if (item5.name != null && item5.pi != null && (i2 < 2 || !item5.icons.isEmpty())) {
                if (hashSet.add(item5.name.toLowerCase(Locale.ROOT))) {
                    item5.id = ID_PREFIX + item5.name;
                    try {
                        item5.activity = item5.pi.isActivity();
                    } catch (Throwable th3) {
                        item5.activity = false;
                    }
                    z |= item5.state != null;
                    arrayList3.add(item5);
                    if (arrayList3.size() >= MAX_ITEMS) {
                        break;
                    }
                } else {
                    continue;
                }
            }
        }
        if (z) {
            Iterator<Item> it7 = arrayList3.iterator();
            while (it7.hasNext()) {
                Item next = it7.next();
                if (next.state == null) {
                    next.state = Boolean.FALSE;
                }
            }
        }
        try {
            keys(remoteViews, apply, arrayList3);
        } catch (Throwable th4) {
            logOnce("routines keys", th4);
        }
        return arrayList3;
    }

    private static void logItems(int i, ArrayList<Item> arrayList) {
        String str;
        StringBuilder append = new StringBuilder("focus routines: ").append(i).append(" clickables, modes:");
        Iterator<Item> it = arrayList.iterator();
        while (it.hasNext()) {
            Item next = it.next();
            StringBuilder append2 = append.append(" [").append(next.name).append(next.activity ? " activity" : " intent").append(next.toggle ? " toggle" : "");
            if (next.state == null) {
                str = "";
            } else {
                str = next.state.booleanValue() ? " on" : " off";
            }
            append2.append(str).append(next.icons.isEmpty() ? "" : " icons=" + next.icons.size()).append(next.nameRes != null ? " name@" + next.nameRes : " literal name").append(next.kind >= 0 ? " kind=" + next.kind + " by " + next.via : "").append(" keys={").append((CharSequence) next.keyA).append('|').append((CharSequence) next.keyB).append("}]");
        }
        String sb = append.toString();
        if (!sb.equals(lastLogged)) {
            lastLogged = sb;
            XLog.debug(sb);
        }
    }

    private static void logItems(Entry[] entryArr) {
        String str;
        StringBuilder sb = new StringBuilder("focus routines: looks:");
        for (Entry entry : entryArr) {
            StringBuilder append = sb.append(" [").append(entry.name);
            if (entry.kind >= 0) {
                str = " key kind=" + entry.kind;
            } else {
                str = entry.mask != null ? " own icon" : " name kind=" + entry.nameKind;
            }
            append.append(str).append(']');
        }
        String sb2 = sb.toString();
        if (!sb2.equals(lastLooks)) {
            lastLooks = sb2;
            XLog.debug(sb2);
        }
    }

    static int keyKind(CharSequence charSequence) {
        if (charSequence == null || charSequence.length() == 0) {
            return -1;
        }
        ArrayList arrayList = new ArrayList();
        keyWords(charSequence, arrayList);
        int i = 0;
        int i2 = -1;
        for (int i3 = 0; i3 < KEY_WORDS.length; i3++) {
            Iterator it = arrayList.iterator();
            int i4 = 0;
            while (it.hasNext()) {
                String str = (String) it.next();
                for (String str2 : KEY_WORDS[i3]) {
                    if (str2.equals(str)) {
                        i4++;
                    }
                }
            }
            if (i4 > i) {
                i2 = KEY_KINDS[i3];
                i = i4;
            }
        }
        return i2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v3 */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r1v6 */
    private static void keyWords(CharSequence charSequence, ArrayList<String> arrayList) {
        ?? r1;
        int length = charSequence.length();
        boolean z = false;
        int i = 0;
        for (int i2 = 0; i2 < length; i2++) {
            char charAt = charSequence.charAt(i2);
            if (Character.isLetter(charAt)) {
                r1 = 1;
            } else {
                r1 = Character.isDigit(charAt) ? 2 : 0;
            }
            boolean z2 = r1 == 1 && z && Character.isUpperCase(charAt) && Character.isLowerCase(charSequence.charAt(i2 + (-1)));
            if (r1 != z || z2) {
                if (z && i2 > i) {
                    arrayList.add(charSequence.subSequence(i, i2).toString().toLowerCase(Locale.ROOT));
                }
                z = r1;
                i = i2;
            }
        }
        if (z && length > i) {
            arrayList.add(charSequence.subSequence(i, length).toString().toLowerCase(Locale.ROOT));
        }
    }

    private static void keys(RemoteViews remoteViews, View view, ArrayList<Item> arrayList) {
        if (!arrayList.isEmpty()) {
            Resources resources = view.getResources();
            ArrayList arrayList2 = new ArrayList();
            try {
                scan(remoteViews, null, resources, arrayList2, Collections.newSetFromMap(new IdentityHashMap()), 0);
            } catch (Throwable th) {
                logOnce("routines scan", th);
            }
            int[] iArr = new int[arrayList2.size()];
            int i = 0;
            while (true) {
                int i2 = i;
                if (i2 >= iArr.length) {
                    break;
                }
                Node node = (Node) arrayList2.get(i2);
                int i3 = -1;
                int i4 = 0;
                while (i4 < node.texts.size()) {
                    String str = node.texts.get(i4);
                    int i5 = 0;
                    int i6 = i3;
                    while (i5 < arrayList.size()) {
                        Item item = arrayList.get(i5);
                        if (str.equalsIgnoreCase(item.name)) {
                            int i7 = (i6 == -1 || i6 == i5) ? i5 : -2;
                            String str2 = node.textRes.get(i4);
                            if (str2 != null && item.nameRes == null) {
                                item.nameRes = str2;
                            }
                            i6 = i7;
                        }
                        i5++;
                    }
                    i4++;
                    i3 = i6;
                }
                iArr[i2] = i3;
                if (i3 != -1) {
                    for (Node node2 = node.parent; node2 != null; node2 = node2.parent) {
                        node2.container = true;
                    }
                }
                i = i2 + 1;
            }
            int i8 = 0;
            while (true) {
                int i9 = i8;
                if (i9 >= iArr.length) {
                    break;
                }
                Node node3 = (Node) arrayList2.get(i9);
                if (iArr[i9] >= 0 && !node3.container) {
                    Item item2 = arrayList.get(iArr[i9]);
                    item2.keyA.append((CharSequence) node3.icons);
                    item2.keyB.append((CharSequence) node3.other);
                }
                i8 = i9 + 1;
            }
            Iterator<Item> it = arrayList.iterator();
            while (it.hasNext()) {
                Item next = it.next();
                Iterator<View> it2 = next.iconViews.iterator();
                while (it2.hasNext()) {
                    add(next.keyA, entry(resources, imageRes(it2.next())));
                }
                add(next.keyB, entry(resources, next.root.getId()));
                if (next.view != null && next.view != next.root) {
                    add(next.keyB, entry(resources, next.view.getId()));
                }
                Iterator<View> it3 = next.iconViews.iterator();
                while (it3.hasNext()) {
                    add(next.keyB, entry(resources, it3.next().getId()));
                }
                ViewParent parent = next.root.getParent();
                int i10 = 0;
                while (true) {
                    int i11 = i10;
                    if (i11 >= 2 || !(parent instanceof View) || holdsOther((View) parent, next, arrayList)) {
                        break;
                    }
                    add(next.keyB, entry(resources, ((View) parent).getId()));
                    i10 = i11 + 1;
                    parent = parent.getParent();
                }
                Object obj = next.response != null ? Sys.get(next.response, "mFillIntent") : null;
                if (obj instanceof Intent) {
                    words((Intent) obj, next.keyB);
                }
            }
            int[] iArr2 = new int[arrayList.size()];
            int i12 = 0;
            while (true) {
                int i13 = i12;
                if (i13 >= arrayList.size()) {
                    break;
                }
                Item item3 = arrayList.get(i13);
                iArr2[i13] = -1;
                item3.kind = keyKind(item3.nameRes != null ? item3.nameRes + ' ' + ((Object) item3.keyA) : item3.keyA);
                if (item3.kind >= 0) {
                    item3.via = (item3.nameRes == null || keyKind(item3.nameRes) != item3.kind) ? "icon resource" : "name resource";
                } else {
                    iArr2[i13] = keyKind(item3.keyB);
                    if (iArr2[i13] < 0) {
                        String piWords = piWords(item3.pi);
                        if (!piWords.isEmpty()) {
                            item3.keyB.append(piWords);
                            iArr2[i13] = keyKind(item3.keyB);
                        }
                    }
                }
                i12 = i13 + 1;
            }
            int i14 = 0;
            while (true) {
                int i15 = i14;
                if (i15 < arrayList.size()) {
                    if (iArr2[i15] >= 0) {
                        int i16 = 0;
                        for (int i17 : iArr2) {
                            if (i17 == iArr2[i15]) {
                                i16++;
                            }
                        }
                        if (i16 <= 1) {
                            arrayList.get(i15).kind = iArr2[i15];
                            arrayList.get(i15).via = "ids / intents";
                        }
                    }
                    i14 = i15 + 1;
                } else {
                    return;
                }
            }
        }
    }

    private static void scan(Object obj, Node node, Resources resources, ArrayList<Node> arrayList, Set<Object> set, int i) {
        if ((obj instanceof RemoteViews) && i <= 8 && arrayList.size() < 128 && set.add(obj)) {
            Node node2 = new Node(node);
            arrayList.add(node2);
            Object obj2 = Sys.get(obj, "mActions");
            if (obj2 instanceof List) {
                List list = (List) obj2;
                int min = Math.min(list.size(), 512);
                for (int i2 = 0; i2 < min; i2++) {
                    action(list.get(i2), node2, resources, arrayList, set, i);
                }
            }
            scan(Sys.get(obj, "mLandscape"), node2, resources, arrayList, set, i + 1);
            scan(Sys.get(obj, "mPortrait"), node2, resources, arrayList, set, i + 1);
            Object obj3 = Sys.get(obj, "mSizedRemoteViews");
            if (obj3 instanceof List) {
                Iterator it = ((List) obj3).iterator();
                while (it.hasNext()) {
                    scan(it.next(), node2, resources, arrayList, set, i + 1);
                }
            }
        }
    }

    private static void action(Object obj, Node node, Resources resources, ArrayList<Node> arrayList, Set<Object> set, int i) {
        String str;
        if (obj != null) {
            Field[] fields = fields(obj.getClass());
            String str2 = null;
            int length = fields.length;
            int i2 = 0;
            while (i2 < length) {
                Field field = fields[i2];
                if ("mMethodName".equals(field.getName())) {
                    Object value = value(field, obj);
                    str = value instanceof String ? (String) value : str2;
                } else {
                    str = str2;
                }
                i2++;
                str2 = str;
            }
            for (Field field2 : fields) {
                Object value2 = value(field2, obj);
                if (value2 != null) {
                    String name = field2.getName();
                    if (value2 instanceof RemoteViews) {
                        scan(value2, node, resources, arrayList, set, i + 1);
                    } else if (value2 instanceof Object[]) {
                        Object[] objArr = (Object[]) value2;
                        int min = Math.min(objArr.length, 64);
                        for (int i3 = 0; i3 < min; i3++) {
                            scan(objArr[i3], node, resources, arrayList, set, i + 1);
                        }
                    } else if (value2 instanceof List) {
                        List list = (List) value2;
                        int min2 = Math.min(list.size(), 64);
                        for (int i4 = 0; i4 < min2; i4++) {
                            scan(list.get(i4), node, resources, arrayList, set, i + 1);
                        }
                    } else if (value2 instanceof CharSequence) {
                        if (!"mMethodName".equals(name)) {
                            text(node, value2.toString(), null);
                        }
                    } else if (value2 instanceof Icon) {
                        iconWords((Icon) value2, resources, node.icons);
                    } else if (value2 instanceof Intent) {
                        words((Intent) value2, node.other);
                    } else if (value2 instanceof Integer) {
                        int intValue = ((Integer) value2).intValue();
                        if ("mResId".equals(name) || ("mValue".equals(name) && str2 != null && (str2.endsWith("Resource") || "setText".equals(str2)))) {
                            resource(node, resources, intValue, str2);
                        }
                    } else {
                        String name2 = value2.getClass().getName();
                        if (name2.endsWith("RemoteCollectionItems")) {
                            Object obj2 = Sys.get(value2, "mViews");
                            if (obj2 instanceof Object[]) {
                                for (Object obj3 : (Object[]) obj2) {
                                    scan(obj3, node, resources, arrayList, set, i + 1);
                                }
                            }
                        } else if (name2.endsWith("RemoteResponse")) {
                            Object obj4 = Sys.get(value2, "mFillIntent");
                            if (obj4 instanceof Intent) {
                                words((Intent) obj4, node.other);
                            }
                        }
                    }
                }
            }
        }
    }

    private static void resource(Node node, Resources resources, int i, String str) {
        if (resources != null && (i >>> MAX_ITEMS) != 0) {
            try {
                String resourceTypeName = resources.getResourceTypeName(i);
                String resourceEntryName = resources.getResourceEntryName(i);
                if ("string".equals(resourceTypeName)) {
                    CharSequence text = resources.getText(i);
                    text(node, text != null ? text.toString() : null, resourceEntryName);
                } else if (("drawable".equals(resourceTypeName) || "mipmap".equals(resourceTypeName)) && (str == null || !str.contains("Background"))) {
                    add(node.icons, resourceEntryName);
                } else {
                    add(node.other, resourceEntryName);
                }
            } catch (Throwable th) {
            }
        }
    }

    private static void text(Node node, String str, String str2) {
        if (str != null) {
            String trim = str.trim();
            if (!trim.isEmpty() && trim.length() <= 100) {
                node.texts.add(trim);
                node.textRes.add(str2);
            }
        }
    }

    private static void iconWords(Icon icon, Resources resources, StringBuilder sb) {
        Uri uri;
        try {
            int type = icon.getType();
            if (type == 2) {
                String resPackage = icon.getResPackage();
                if (resPackage == null || resPackage.isEmpty() || PKG.equals(resPackage) || "android".equals(resPackage)) {
                    add(sb, entry(resources, icon.getResId()));
                }
            } else if ((type == 4 || type == 6) && (uri = icon.getUri()) != null) {
                add(sb, uri.getPath());
            }
        } catch (Throwable th) {
        }
    }

    private static void words(Intent intent, StringBuilder sb) {
        try {
            add(sb, intent.getAction());
            ComponentName component = intent.getComponent();
            if (component != null) {
                add(sb, component.getShortClassName());
            }
            Uri data = intent.getData();
            if (data != null) {
                add(sb, data.getPath());
                add(sb, data.getQuery());
            }
            Bundle extras = intent.getExtras();
            if (extras != null) {
                int i = 0;
                for (String str : extras.keySet()) {
                    i++;
                    if (i <= 32) {
                        add(sb, str);
                        try {
                            Object obj = extras.get(str);
                            if (obj instanceof String) {
                                String str2 = (String) obj;
                                if (str2.length() <= 64 && str2.indexOf(32) < 0) {
                                    add(sb, str2);
                                }
                            } else if (obj instanceof Enum) {
                                add(sb, ((Enum) obj).name());
                            }
                        } catch (Throwable th) {
                        }
                    } else {
                        return;
                    }
                }
            }
        } catch (Throwable th2) {
        }
    }

    private static String piWords(PendingIntent pendingIntent) {
        if (pendingIntent == null || piIntentFailed) {
            return "";
        }
        String str = PI_WORDS.get(pendingIntent);
        if (str == null) {
            StringBuilder sb = new StringBuilder();
            try {
                if (piGetIntent == null) {
                    piGetIntent = PendingIntent.class.getMethod("getIntent", new Class[0]);
                }
                Object invoke = piGetIntent.invoke(pendingIntent, new Object[0]);
                if (invoke instanceof Intent) {
                    words((Intent) invoke, sb);
                }
            } catch (Throwable th) {
                piIntentFailed = true;
                logOnce("routines intent words", th);
            }
            String sb2 = sb.toString();
            if (PI_WORDS.size() >= 64) {
                PI_WORDS.clear();
            }
            PI_WORDS.put(pendingIntent, sb2);
            return sb2;
        }
        return str;
    }

    private static int imageRes(View view) {
        if (!(view instanceof ImageView)) {
            return 0;
        }
        try {
            if (!imageResourceTried) {
                imageResourceTried = true;
                Field declaredField = ImageView.class.getDeclaredField("mResource");
                declaredField.setAccessible(true);
                imageResource = declaredField;
            }
            Object obj = imageResource != null ? imageResource.get(view) : null;
            return obj instanceof Integer ? ((Integer) obj).intValue() : 0;
        } catch (Throwable th) {
            return 0;
        }
    }

    private static String entry(Resources resources, int i) {
        if (resources == null || i == 0 || i == -1 || (i >>> MAX_ITEMS) == 0) {
            return null;
        }
        try {
            return resources.getResourceEntryName(i);
        } catch (Throwable th) {
            return null;
        }
    }

    private static void add(StringBuilder sb, String str) {
        if (str != null && !str.isEmpty()) {
            sb.append(str).append(' ');
        }
    }

    private static Field[] fields(Class<?> cls) {
        Field[] fieldArr = FIELDS.get(cls);
        if (fieldArr == null) {
            ArrayList arrayList = new ArrayList();
            for (Class<?> cls2 = cls; cls2 != null && cls2 != Object.class; cls2 = cls2.getSuperclass()) {
                try {
                    for (Field field : cls2.getDeclaredFields()) {
                        if (!Modifier.isStatic(field.getModifiers()) && !field.isSynthetic()) {
                            Class<?> type = field.getType();
                            if (!type.isPrimitive() || (type == Integer.TYPE && "mResId".equals(field.getName()))) {
                                try {
                                    field.setAccessible(true);
                                    arrayList.add(field);
                                } catch (Throwable th) {
                                }
                            }
                        }
                    }
                } catch (Throwable th2) {
                }
            }
            fieldArr = (Field[]) arrayList.toArray(new Field[0]);
            if (FIELDS.size() >= 96) {
                FIELDS.clear();
            }
            FIELDS.put(cls, fieldArr);
        }
        return fieldArr;
    }

    private static Object value(Field field, Object obj) {
        try {
            return field.get(obj);
        } catch (Throwable th) {
            return null;
        }
    }

    private static View apply(Context context, RemoteViews remoteViews, ViewGroup viewGroup) throws Exception {
        if (applyMethod == null) {
            handlerClass = Class.forName("android.widget.RemoteViews$InteractionHandler");
            handlerProxy = Proxy.newProxyInstance(handlerClass.getClassLoader(), new Class[]{handlerClass}, CAPTURE);
            try {
                applyMethod = RemoteViews.class.getMethod("apply", Context.class, ViewGroup.class, handlerClass, SizeF.class);
                applyHasSize = true;
            } catch (NoSuchMethodException e) {
                applyMethod = RemoteViews.class.getMethod("apply", Context.class, ViewGroup.class, handlerClass);
                applyHasSize = false;
            }
        }
        Object invoke = applyHasSize ? applyMethod.invoke(remoteViews, context, viewGroup, handlerProxy, null) : applyMethod.invoke(remoteViews, context, viewGroup, handlerProxy);
        if (invoke instanceof View) {
            return (View) invoke;
        }
        return null;
    }

    static /* synthetic */ Object lambda$static$5(Object obj, Method method, Object[] objArr) throws Throwable {
        boolean z = false;
        String name = method.getName();
        if ("onInteraction".equals(name)) {
            Capture capture = capturing;
            if (capture != null && capture.pi == null && objArr != null && objArr.length >= 2 && (objArr[1] instanceof PendingIntent)) {
                capture.view = objArr[0] instanceof View ? (View) objArr[0] : null;
                capture.pi = (PendingIntent) objArr[1];
                capture.response = objArr.length > 2 ? objArr[2] : null;
            }
            return Boolean.TRUE;
        }
        if ("equals".equals(name)) {
            if (objArr != null && objArr.length == 1 && obj == objArr[0]) {
                z = true;
            }
            return Boolean.valueOf(z);
        }
        if ("hashCode".equals(name)) {
            return Integer.valueOf(System.identityHashCode(obj));
        }
        if ("toString".equals(name)) {
            return "ControlCenterCapture";
        }
        if (method.getReturnType() == Boolean.TYPE) {
            return Boolean.FALSE;
        }
        return null;
    }

    private static void walk(View view, int i, ArrayList<Item> arrayList) {
        Item click;
        if (view != null && i <= 40 && arrayList.size() < 64 && view.getVisibility() != 8) {
            if (view instanceof AdapterView) {
                adapter((AdapterView) view, i, arrayList);
                return;
            }
            if (view.isEnabled() && ((view.hasOnClickListeners() || (view instanceof Checkable)) && (click = click(view)) != null)) {
                arrayList.add(click);
            }
            if (view instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view;
                for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
                    walk(viewGroup.getChildAt(i2), i + 1, arrayList);
                }
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0, types: [android.widget.Adapter] */
    private static void adapter(AdapterView<?> adapterView, int i, ArrayList<Item> arrayList) {
        Capture capture = null;
        Object[] objArr = 0;
        Object[] objArr2 = 0;
        Object[] objArr3 = 0;
        ?? adapter = adapterView.getAdapter();
        if (adapter != 0) {
            int min = Math.min(adapter.getCount(), 32);
            for (int i2 = 0; i2 < min; i2++) {
                try {
                    View view = adapter.getView(i2, null, adapterView);
                    if (view != null) {
                        int size = arrayList.size();
                        walk(view, i + 1, arrayList);
                        if (arrayList.size() <= size) {
                            Capture capture2 = new Capture();
                            capturing = capture2;
                            try {
                                adapterView.performItemClick(view, i2, adapter.getItemId(i2));
                            } catch (Throwable th) {
                                logOnce("routines item click", th);
                            } finally {
                                capturing = null;
                            }
                            if (capture2.pi != null) {
                                Item item = new Item();
                                item.root = view;
                                if (capture2.view != null) {
                                    view = capture2.view;
                                }
                                item.view = view;
                                item.pi = capture2.pi;
                                item.response = capture2.response;
                                arrayList.add(item);
                            }
                        }
                    }
                } catch (Throwable th2) {
                    logOnce("routines item view", th2);
                }
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private static Item click(View view) {
        Capture capture = null;
        Object[] objArr = 0;
        Object[] objArr2 = 0;
        Object[] objArr3 = 0;
        Boolean valueOf = view instanceof Checkable ? Boolean.valueOf(((Checkable) view).isChecked()) : null;
        Capture capture2 = new Capture();
        capturing = capture2;
        try {
            view.performClick();
        } catch (Throwable th) {
            logOnce("routines click", th);
        } finally {
            capturing = null;
        }
        if (valueOf != null) {
            try {
                if (((Checkable) view).isChecked() != valueOf.booleanValue()) {
                    ((Checkable) view).setChecked(valueOf.booleanValue());
                }
            } catch (Throwable th2) {
            }
        }
        if (capture2.pi == null) {
            return null;
        }
        Item item = new Item();
        item.root = view;
        item.view = capture2.view != null ? capture2.view : view;
        item.pi = capture2.pi;
        item.response = capture2.response;
        item.toggle = view instanceof Checkable;
        return item;
    }

    private static boolean isInside(View view, View view2) {
        for (ViewParent parent = view.getParent(); parent instanceof View; parent = parent.getParent()) {
            if (parent == view2) {
                return true;
            }
        }
        return false;
    }

    private static boolean holdsOther(View view, Item item, ArrayList<Item> arrayList) {
        Iterator<Item> it = arrayList.iterator();
        while (it.hasNext()) {
            Item next = it.next();
            if (next != item && (next.root == view || isInside(next.root, view))) {
                return true;
            }
        }
        return false;
    }

    private static String text(View view) {
        if (view == null || view.getVisibility() != 0) {
            return null;
        }
        if (view instanceof TextView) {
            CharSequence text = ((TextView) view).getText();
            String trim = text != null ? text.toString().trim() : "";
            if (trim.isEmpty()) {
                trim = null;
            }
            return trim;
        }
        if (!(view instanceof ViewGroup)) {
            return null;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            String text2 = text(viewGroup.getChildAt(i));
            if (text2 != null) {
                return text2;
            }
        }
        return null;
    }

    private static void images(View view, Item item) {
        if (view != null && item.icons.size() < 4 && view.getVisibility() == 0) {
            if (view instanceof ImageView) {
                addIcon(item, view, ((ImageView) view).getDrawable());
                return;
            }
            if (view instanceof TextView) {
                TextView textView = (TextView) view;
                for (Drawable drawable : textView.getCompoundDrawablesRelative()) {
                    addIcon(item, view, drawable);
                }
                for (Drawable drawable2 : textView.getCompoundDrawables()) {
                    addIcon(item, view, drawable2);
                }
                return;
            }
            if (view instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view;
                for (int i = 0; i < viewGroup.getChildCount(); i++) {
                    images(viewGroup.getChildAt(i), item);
                }
            }
        }
    }

    private static void addIcon(Item item, View view, Drawable drawable) {
        if (drawable != null && item.icons.size() < 4) {
            Iterator<Drawable> it = item.icons.iterator();
            while (it.hasNext()) {
                if (it.next() == drawable) {
                    return;
                }
            }
            item.icons.add(drawable);
            item.iconViews.add(view);
        }
    }

    private static Boolean state(View view) {
        Boolean checked = checked(view);
        if (checked != null) {
            return checked;
        }
        if (marked(view)) {
            return Boolean.TRUE;
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private static Boolean checked(View view) {
        if (view == 0 || view.getVisibility() == 8) {
            return null;
        }
        if (view instanceof Checkable) {
            return Boolean.valueOf(((Checkable) view).isChecked());
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i = 0; i < viewGroup.getChildCount(); i++) {
                Boolean checked = checked(viewGroup.getChildAt(i));
                if (checked != null) {
                    return checked;
                }
            }
        }
        return null;
    }

    private static boolean marked(View view) {
        if (view == null || view.getVisibility() == 8) {
            return false;
        }
        if (view.isSelected() || view.isActivated()) {
            return true;
        }
        if (!(view instanceof ViewGroup)) {
            return false;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            if (marked(viewGroup.getChildAt(i))) {
                return true;
            }
        }
        return false;
    }

    private static Mask render(View view, Drawable drawable) {
        Drawable untinted = untinted(view, drawable);
        Mask draw = untinted != null ? draw(untinted) : null;
        return draw != null ? draw : draw(drawable);
    }

    private static Drawable untinted(View view, Drawable drawable) {
        Drawable drawable2 = null;
        try {
            Drawable.ConstantState constantState = drawable.getConstantState();
            if (constantState == null) {
                return null;
            }
            Resources resources = view != null ? view.getResources() : null;
            Drawable mutate = (resources != null ? constantState.newDrawable(resources, view.getContext().getTheme()) : constantState.newDrawable()).mutate();
            mutate.setTintList(null);
            mutate.setColorFilter(null);
            mutate.setAlpha(255);
            mutate.setState(drawable.getState());
            mutate.setLevel(drawable.getLevel());
            drawable2 = mutate;
            return drawable2;
        } catch (Throwable th) {
            return drawable2;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:120:0x01b7  */
    /* JADX WARN: Removed duplicated region for block: B:74:0x0189  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static Mask draw(Drawable drawable) {
        Throwable th;
        Throwable th2;
        int max;
        int max2;
        Bitmap createBitmap;
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        Bitmap bitmap = null;
        try {
            try {
                int intrinsicWidth = drawable.getIntrinsicWidth();
                int intrinsicHeight = drawable.getIntrinsicHeight();
                if (intrinsicWidth <= 0 || intrinsicHeight <= 0) {
                    intrinsicHeight = MASK_PX;
                    intrinsicWidth = MASK_PX;
                }
                float min = Math.min(MASK_PX / intrinsicWidth, MASK_PX / intrinsicHeight);
                max = Math.max(1, Math.round(intrinsicWidth * min));
                max2 = Math.max(1, Math.round(intrinsicHeight * min));
                createBitmap = Bitmap.createBitmap(MASK_PX, MASK_PX, Bitmap.Config.ARGB_8888);
            } catch (Throwable th3) {
                th2 = th3;
            }
        } catch (Throwable th4) {
            th = th4;
        }
        try {
            Canvas canvas = new Canvas(createBitmap);
            Rect copyBounds = drawable.copyBounds();
            drawable.setBounds((MASK_PX - max) / 2, (MASK_PX - max2) / 2, max + ((MASK_PX - max) / 2), max2 + ((MASK_PX - max2) / 2));
            try {
                drawable.draw(canvas);
                drawable.setBounds(copyBounds);
                int[] iArr = new int[5184];
                createBitmap.getPixels(iArr, 0, MASK_PX, 0, 0, MASK_PX, MASK_PX);
                int length = iArr.length;
                int i7 = 0;
                int i8 = 0;
                while (i7 < length) {
                    int max3 = Math.max(i8, iArr[i7] >>> MAX_ITEMS);
                    i7++;
                    i8 = max3;
                }
                if (i8 < MAX_ITEMS) {
                    if (createBitmap != null) {
                        createBitmap.recycle();
                    }
                    return null;
                }
                int i9 = (i8 + 1) / 2;
                int i10 = 0;
                int i11 = 0;
                for (int i12 : iArr) {
                    if ((i12 >>> MAX_ITEMS) >= i9) {
                        i10++;
                        if (isLight(i12)) {
                            i11++;
                        }
                    }
                }
                if (i10 == 0) {
                    if (createBitmap != null) {
                        createBitmap.recycle();
                    }
                    return null;
                }
                boolean z = ((float) i10) > ((float) 5184) * 0.42f && ((float) i11) > ((float) i10) * 0.03f && ((float) i11) < ((float) i10) * 0.7f;
                long j = 0;
                long j2 = 0;
                long j3 = 0;
                int i13 = 0;
                for (int i14 = 0; i14 < iArr.length; i14++) {
                    int i15 = iArr[i14];
                    int i16 = i15 >>> MAX_ITEMS;
                    boolean isLight = isLight(i15);
                    if (i16 >= i9 && !isLight) {
                        j += (i15 >> 16) & 255;
                        j2 += (i15 >> 8) & 255;
                        j3 += i15 & 255;
                        i13++;
                    }
                    if (z && (i16 < i9 || !isLight)) {
                        i16 = 0;
                    }
                    iArr[i14] = (Math.min(255, (i16 * 255) / i8) << MAX_ITEMS) | 16777215;
                }
                if (i13 > 0) {
                    int i17 = (int) (j / i13);
                    int i18 = (int) (j2 / i13);
                    int i19 = (int) (j3 / i13);
                    if (Math.max(i17, Math.max(i18, i19)) - Math.min(i17, Math.min(i18, i19)) > 60) {
                        i = (-16777216) | (i17 << 16) | (i18 << 8) | i19;
                        i2 = -1;
                        int i20 = -1;
                        i3 = 0;
                        int i21 = MASK_PX;
                        i4 = MASK_PX;
                        while (i3 < MASK_PX) {
                            int i22 = 0;
                            int i23 = i21;
                            int i24 = i4;
                            while (i22 < MASK_PX) {
                                if ((iArr[(i3 * MASK_PX) + i22] >>> MAX_ITEMS) > 16) {
                                    if (i22 < i24) {
                                        i24 = i22;
                                    }
                                    i6 = i22 > i2 ? i22 : i2;
                                    int i25 = i3 < i23 ? i3 : i23;
                                    if (i3 > i20) {
                                        i5 = i3;
                                        i23 = i25;
                                    } else {
                                        i5 = i20;
                                        i23 = i25;
                                    }
                                } else {
                                    i5 = i20;
                                    i6 = i2;
                                }
                                i22++;
                                i20 = i5;
                                i2 = i6;
                            }
                            i3++;
                            i21 = i23;
                            i4 = i24;
                        }
                        if (i2 >= i4 || i20 < i21) {
                            if (createBitmap != null) {
                                createBitmap.recycle();
                            }
                            return null;
                        }
                        if (!z && plain(iArr, MASK_PX, i4, i21, i2, i20)) {
                            if (createBitmap != null) {
                                createBitmap.recycle();
                            }
                            return null;
                        }
                        createBitmap.setPixels(iArr, 0, MASK_PX, 0, 0, MASK_PX, MASK_PX);
                        Bitmap createBitmap2 = Bitmap.createBitmap(createBitmap, i4, i21, (i2 - i4) + 1, (i20 - i21) + 1);
                        Bitmap extractAlpha = createBitmap2.extractAlpha();
                        if (createBitmap2 != createBitmap) {
                            createBitmap2.recycle();
                        }
                        Mask mask = new Mask(extractAlpha, i);
                        if (createBitmap != null) {
                            createBitmap.recycle();
                        }
                        return mask;
                    }
                }
                i = 0;
                i2 = -1;
                int i202 = -1;
                i3 = 0;
                int i212 = MASK_PX;
                i4 = MASK_PX;
                while (i3 < MASK_PX) {
                }
                if (i2 >= i4) {
                }
                if (createBitmap != null) {
                }
                return null;
            } catch (Throwable th5) {
                drawable.setBounds(copyBounds);
                throw th5;
            }
        } catch (Throwable th6) {
            th2 = th6;
            bitmap = createBitmap;
            logOnce("routines icon", th2);
            if (bitmap == null) {
                return null;
            }
            bitmap.recycle();
            return null;
        }
    }

    private static boolean plain(int[] iArr, int i, int i2, int i3, int i4, int i5) {
        int i6 = (i4 - i2) + 1;
        int i7 = (i5 - i3) + 1;
        if (i6 < 8 || i7 < 8 || i6 > i7 * 1.2f || i7 > i6 * 1.2f) {
            return false;
        }
        float f = (i2 + i4) / 2.0f;
        float f2 = (i3 + i5) / 2.0f;
        float min = Math.min(i6, i7) * 0.45f;
        int i8 = 0;
        int i9 = 0;
        while (i3 <= i5) {
            for (int i10 = i2; i10 <= i4; i10++) {
                float f3 = i10 - f;
                float f4 = i3 - f2;
                if ((f3 * f3) + (f4 * f4) <= min * min) {
                    i9++;
                    if ((iArr[(i3 * i) + i10] >>> MAX_ITEMS) >= 128) {
                        i8++;
                    }
                }
            }
            i3++;
        }
        return i9 > 0 && ((float) i8) >= ((float) i9) * 0.97f;
    }

    private static boolean isLight(int i) {
        int i2 = (i >> 16) & 255;
        int i3 = (i >> 8) & 255;
        int i4 = i & 255;
        int max = Math.max(i2, Math.max(i3, i4));
        int min = Math.min(i2, Math.min(i3, i4));
        return min > 200 && max - min < 40;
    }

    static void merge(ArrayList<FocusModes.Mode> arrayList) {
        int i;
        boolean equals;
        boolean z = true;
        if (present) {
            Entry[] entryArr = entries;
            TileState tileState2 = tileState;
            boolean z2 = tileState2.state == 2 || tileState2.state == 1;
            boolean z3 = tileState2.state == 2;
            if (z3) {
                i = -1;
                for (int i2 = 0; i2 < entryArr.length && i < 0; i2++) {
                    if (names(entryArr[i2].name, tileState2.label) || names(entryArr[i2].name, tileState2.subtitle)) {
                        i = i2;
                    }
                }
            } else {
                i = -1;
            }
            ArrayList arrayList2 = new ArrayList();
            int i3 = 0;
            boolean z4 = false;
            while (i3 < entryArr.length) {
                Entry entry = entryArr[i3];
                if (z2 && !z3) {
                    equals = false;
                } else if (i >= 0) {
                    equals = i3 == i;
                } else {
                    equals = Boolean.TRUE.equals(entry.state);
                }
                z4 |= equals;
                arrayList2.add(mode(entry, equals));
                i3++;
            }
            if (z3 && !z4) {
                String str = tileState2.label;
                if (str == null || str.isEmpty() || str.equals(tileState2.defaultLabel)) {
                    str = tileState2.subtitle;
                }
                if (str != null && !str.isEmpty() && !str.equals(tileState2.defaultLabel)) {
                    arrayList2.add(mode(new Entry(SYNTHETIC + str, str, Boolean.TRUE, null, 0, true, -1), true));
                }
            }
            String str2 = expectId;
            if (str2 != null) {
                if (SystemClock.uptimeMillis() > expectUntil) {
                    expectId = null;
                } else {
                    boolean z5 = expectOn;
                    Iterator it = arrayList2.iterator();
                    while (it.hasNext()) {
                        FocusModes.Mode mode = (FocusModes.Mode) it.next();
                        if (mode.id.equals(str2)) {
                            if (mode.active != z5) {
                                mode.active = z5;
                                z = false;
                            }
                        } else if (z5 && mode.active) {
                            mode.active = false;
                            z = false;
                        }
                    }
                    if (z) {
                        expectId = null;
                    }
                }
            }
            if (!arrayList2.isEmpty()) {
                Iterator it2 = arrayList2.iterator();
                while (it2.hasNext()) {
                    FocusModes.Mode mode2 = (FocusModes.Mode) it2.next();
                    for (int size = arrayList.size() - 1; size >= 0; size--) {
                        FocusModes.Mode mode3 = arrayList.get(size);
                        if (!mode3.dnd && !mode3.routine && names(mode3.name, mode2.name) && (PKG.equals(mode3.owner) || !mode3.active)) {
                            arrayList.remove(size);
                        }
                    }
                }
                arrayList.addAll(arrayList2);
            }
        }
    }

    private static FocusModes.Mode mode(Entry entry, boolean z) {
        FocusModes.Mode mode = new FocusModes.Mode();
        mode.id = entry.id;
        mode.name = entry.name;
        mode.routine = true;
        mode.active = z;
        mode.manual = true;
        mode.filters = false;
        mode.kind = entry.kind >= 0 ? entry.kind : entry.nameKind;
        String aboutOf = FocusModes.aboutOf(mode.kind);
        if (aboutOf == null) {
            aboutOf = "";
        }
        mode.about = aboutOf;
        mode.activeText = FocusModes.on();
        String glyphOf = entry.kind >= 0 ? glyphOf(entry.kind) : null;
        String glyphOf2 = glyphOf(entry.nameKind);
        if (glyphOf != null) {
            mode.glyph = glyphOf;
            mode.color = FocusModes.colorOf(entry.kind);
        } else if (entry.mask != null || glyphOf2 == null) {
            mode.glyph = G_MODE;
            mode.mask = entry.mask;
            mode.color = entry.iconColor != 0 ? entry.iconColor : CUSTOM_COLORS[(entry.name.hashCode() & Integer.MAX_VALUE) % CUSTOM_COLORS.length];
        } else {
            mode.glyph = glyphOf2;
            mode.color = FocusModes.colorOf(entry.nameKind);
        }
        Long l = LAST_USED.get(entry.id);
        mode.lastUsed = l != null ? l.longValue() : 0L;
        return mode;
    }

    private static String glyphOf(int i) {
        switch (i) {
            case 1:
                return "bed";
            case 2:
                return "focus.work";
            case 3:
                return "person";
            case 4:
                return G_CAR;
            case 5:
                return G_RUN;
            case 6:
                return G_LEAF;
            case 7:
                return G_GAME;
            case 8:
                return G_BOOK;
            case 9:
                return G_THEATER;
            default:
                return null;
        }
    }

    static void write(FocusModes.Mode mode, boolean z) {
        Item item;
        Runnable runnable;
        Runnable runnable2;
        Iterator<Item> it = items.iterator();
        while (true) {
            if (!it.hasNext()) {
                item = null;
                break;
            }
            item = it.next();
            if (item.id != null && item.id.equals(mode.id)) {
                break;
            }
        }
        Handler handler = Controls.handler();
        if (item == null) {
            if (handler != null) {
                handler.post(FocusRoutines$$Lambda$3.lambdaFactory$(mode));
            }
        } else if (unlockFirst(z) && handler != null) {
            handler.post(FocusRoutines$$Lambda$4.lambdaFactory$(item));
        } else {
            send(item);
        }
        Handler background = Controls.background();
        if (background != null) {
            runnable = FocusRoutines$$Lambda$5.instance;
            background.postDelayed(runnable, 700L);
            runnable2 = FocusRoutines$$Lambda$6.instance;
            background.postDelayed(runnable2, 2000L);
        }
    }

    static /* synthetic */ void lambda$write$6(FocusModes.Mode mode) {
        try {
            if (!mode.id.startsWith(SYNTHETIC) || !CtlTiles.click(SPEC)) {
                openApp();
            }
        } catch (Throwable th) {
            logOnce("routines tile click", th);
        }
    }

    static /* synthetic */ void lambda$write$9(Item item) {
        Launch.secured(FocusRoutines$$Lambda$9.lambdaFactory$(item));
    }

    static /* synthetic */ void lambda$write$8(Item item) {
        Handler background = Controls.background();
        if (background != null) {
            background.post(FocusRoutines$$Lambda$10.lambdaFactory$(item));
        }
    }

    static /* synthetic */ void lambda$write$7(Item item) {
        try {
            send(item);
        } catch (Throwable th) {
            logOnce("routines send", th);
        }
    }

    private static boolean unlockFirst(boolean z) {
        Object obj = Sys.get(tileRef.get(), "mUnlockPolicy");
        return "ALL".equals(obj) || (z && "ON".equals(obj)) || (!z && "OFF".equals(obj));
    }

    private static void send(Item item) {
        Object obj;
        if (item.activity) {
            Handler handler = Controls.handler();
            if (handler != null) {
                handler.post(FocusRoutines$$Lambda$7.lambdaFactory$(item));
                return;
            }
            return;
        }
        try {
            obj = item.response != null ? item.response.getClass().getMethod("getLaunchOptions", View.class).invoke(item.response, item.view) : null;
        } catch (Throwable th) {
            logOnce("routines launch options", th);
            obj = null;
        }
        try {
            Method declaredMethod = RemoteViews.class.getDeclaredMethod("startPendingIntent", View.class, PendingIntent.class, Pair.class);
            declaredMethod.setAccessible(true);
            if (Boolean.TRUE.equals(declaredMethod.invoke(null, item.view, item.pi, obj))) {
                return;
            }
        } catch (Throwable th2) {
            logOnce("routines startPendingIntent", th2);
        }
        try {
            item.pi.send(Controls.context(), 0, ((obj instanceof Pair) && (((Pair) obj).first instanceof Intent)) ? (Intent) ((Pair) obj).first : null);
        } catch (Throwable th3) {
            logOnce("routines send", th3);
        }
    }

    static /* synthetic */ void lambda$send$13(Item item) {
        try {
            Object obj = Launch.starter;
            if (obj != null) {
                obj.getClass().getMethod("postStartActivityDismissingKeyguard", PendingIntent.class).invoke(obj, item.pi);
                return;
            }
        } catch (Throwable th) {
            logOnce("routines activity", th);
        }
        Handler background = Controls.background();
        if (background != null) {
            background.post(FocusRoutines$$Lambda$8.lambdaFactory$(item));
        }
        Launch.collapse();
    }

    static /* synthetic */ void lambda$send$12(Item item) {
        try {
            item.pi.send();
        } catch (Throwable th) {
            logOnce("routines send activity", th);
        }
    }

    private static boolean names(String str, String str2) {
        return (str == null || str2 == null || !str.trim().equalsIgnoreCase(str2.trim())) ? false : true;
    }

    private static String str(Object obj) {
        if (obj != null) {
            return obj.toString();
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean eq(Object obj, Object obj2) {
        return obj == null ? obj2 == null : obj.equals(obj2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void logOnce(String str, Throwable th) {
        synchronized (LOGGED) {
            if (LOGGED.add(str)) {
                XLog.e(str, th);
            }
        }
    }
}
