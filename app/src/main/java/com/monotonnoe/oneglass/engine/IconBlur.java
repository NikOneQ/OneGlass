package com.monotonnoe.oneglass.engine;

import android.content.res.Configuration;
import android.graphics.PixelFormat;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BlendMode;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.os.Trace;
import android.util.LruCache;
import android.view.View;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.widget.TextView;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import com.monotonnoe.oneglass.engine.LiquidGlass;
import com.monotonnoe.oneglass.engine.SafeHook;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import java.util.WeakHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;

final class IconBlur {
    private static final Comparator<Holder> BY_PAGE;
    private static final Paint COLOR;
    static final float GLYPH_BOTTOM_L = 0.81f;
    static final float GLYPH_TINT_MIN_SAT = 0.12f;
    static final float GLYPH_TOP_L = 0.93f;
    private static final Paint HUE;
    static final float ICON_ZOOM = 1.0f;
    static final float IOS_GLYPH_GAIN = 1.55f;
    private static final Handler MAIN;
    private static final Object NONE;
    private static final Map<View, Boolean> NO_PICTURE_DRAW;
    private static final LruCache<String, Object> PEELS;
    private static final ExecutorService PEEL_WORKER;
    private static final Map<Class<?>, Boolean> PICTURE_HOOKS;
    private static final Runnable REDRAW_TINTS;
    private static final Set<String> SCOPES;
    private static final ViewTreeObserver.OnPreDrawListener SYNC;
    private static final ArrayList<Holder> SYNC_LIST;
    private static final Paint TINT;
    private static int backLines;
    private static int bareLines;
    private static boolean bareStackLogged;
    private static boolean coloured;
    private static int colouredFor;
    private static Method createBlur;
    private static boolean folderLogged;
    private static Method getViewRootImpl;
    static int holdersGen;
    private static String lastBare;
    private static int listedGen;
    private static int listedSize;
    private static TextView pendingFolder;
    private static Drawable pendingPicture;
    private static boolean reflectionFailed;
    private static Method setBlurColor;
    private static Method setBlurRadius;
    private static Method setCornerRadius;
    private static Method setPorterDuffMode;
    private static boolean syncing;
    private static volatile boolean tintBroken;
    private static final Map<View, Holder> HOLDERS = new WeakHashMap();
    private static final Map<ViewTreeObserver, Boolean> OBSERVERS = new WeakHashMap();

    static {
        ViewTreeObserver.OnPreDrawListener onPreDrawListener;
        Comparator<Holder> comparator;
        ThreadFactory threadFactory;
        Runnable runnable;
        onPreDrawListener = IconBlur$$Lambda$7.instance;
        SYNC = onPreDrawListener;
        PICTURE_HOOKS = new HashMap();
        NO_PICTURE_DRAW = new WeakHashMap();
        TINT = new Paint(1);
        COLOR = new Paint(1);
        HUE = new Paint(1);
        COLOR.setBlendMode(BlendMode.COLOR);
        HUE.setBlendMode(BlendMode.HUE);
        colouredFor = -1;
        SYNC_LIST = new ArrayList<>();
        bareLines = 8;
        lastBare = "";
        backLines = 4;
        comparator = IconBlur$$Lambda$8.instance;
        BY_PAGE = comparator;
        listedSize = -1;
        listedGen = -1;
        threadFactory = IconBlur$$Lambda$9.instance;
        PEEL_WORKER = Executors.newSingleThreadExecutor(threadFactory);
        MAIN = new Handler(Looper.getMainLooper());
        NONE = new Object();
        SCOPES = Collections.synchronizedSet(new HashSet());
        PEELS = new LruCache<>(64);
        runnable = IconBlur$$Lambda$10.instance;
        REDRAW_TINTS = runnable;
    }

    static /* synthetic */ boolean lam$static$0() {
        syncAll();
        return true;
    }

    private IconBlur() {
    }

    static Drawable wrap(TextView view, Drawable icon) {
        if (icon == null) return icon;
        if (icon instanceof Wrapper) {
            // The launcher puts back the wrapper it read from the view: the icon shows again.
            ((Wrapper) icon).holder.placeholder = false;
            return icon;
        }
        if (icon instanceof android.graphics.drawable.ColorDrawable) {
            // Transparent placeholder used while the icon is hidden (drag, app launch).
            Holder hidden = HOLDERS.get(view);
            if (hidden != null) hidden.placeholder = true;
            return icon;
        }
        Holder h = HOLDERS.get(view);
        if (h == null) {
            h = new Holder(view);
            HOLDERS.put(view, h);
            holdersGen++;
            view.addOnAttachStateChangeListener(h);
            if (view.isAttachedToWindow()) h.onViewAttachedToWindow(view);
        }
        h.placeholder = false;
        Wrapper current = h.current;
        if (current != null && current.inner == icon) {
            // TextView lays out the icon and label from the compound drawable's bounds, and the
            // launcher resizes the inner icon directly (item size changes, view recycling).
            current.setBounds(icon.getBounds());
            return current;
        }
        Wrapper w = new Wrapper(h, icon);
        h.current = w;
        // Another icon in this view (recycled for another app): nothing to fade in.
        h.hiddenAt = 0;
        return w;
    }

    static void drawFolderIconGlass(TextView textView, Canvas canvas) {
        if (Config.glassFolders) {
            Drawable[] compoundDrawables = textView.getCompoundDrawables();
            Drawable drawable = compoundDrawables.length > 1 ? compoundDrawables[1] : null;
            if (!folderLogged) {
                folderLogged = true;
                XLog.i("folder icon " + textView.getClass().getName() + " " + textView.getWidth() + "x" + textView.getHeight() + ": top " + (drawable == null ? "none" : drawable.getClass().getName() + " " + drawable.getBounds()) + ", background " + (textView.getBackground() == null ? "none" : textView.getBackground().getClass().getName()) + "; its glass drawn under its picture's own draw");
            }
            Holder holder = HOLDERS.get(textView);
            if (drawable == null || drawable.getBounds().isEmpty() || standIn(drawable)) {
                if (holder != null && holder.glass != null) {
                    holder.glass.markBare();
                }
                pendingFolder = null;
                pendingPicture = null;
                return;
            }
            if (holder == null) {
                holder = new Holder(textView);
                HOLDERS.put(textView, holder);
                holdersGen++;
                textView.addOnAttachStateChangeListener(holder);
                if (textView.isAttachedToWindow()) {
                    holder.onViewAttachedToWindow(textView);
                }
            }
            holder.folderIcon = true;
            if (!NO_PICTURE_DRAW.containsKey(textView) && hookPictureDraw(drawable.getClass())) {
                pendingFolder = textView;
                pendingPicture = drawable;
                return;
            }
            Rect bounds = drawable.getBounds();
            float width = ((((textView.getWidth() - textView.getCompoundPaddingLeft()) - textView.getCompoundPaddingRight()) - bounds.width()) / 2.0f) + textView.getScrollX() + textView.getCompoundPaddingLeft();
            float scrollY = textView.getScrollY() + textView.getPaddingTop();
            int save = canvas.save();
            try {
                float[] pendingPlace = DockLayout.pendingPlace(textView);
                if (pendingPlace != null) {
                    canvas.translate(pendingPlace[0], pendingPlace[1]);
                    canvas.scale(pendingPlace[2], pendingPlace[2], pendingPlace[3], pendingPlace[4]);
                }
                canvas.translate(width, scrollY);
                holder.drawBlur(canvas, bounds, IconOutline.typical(textView.getContext()));
            } finally {
                canvas.restoreToCount(save);
            }
        }
    }

    private static boolean hookPictureDraw(Class<?> cls) {
        boolean z;
        SafeHook.Body body;
        Boolean bool = PICTURE_HOOKS.get(cls);
        if (bool != null) {
            return bool.booleanValue();
        }
        for (Class<?> cls2 = cls; cls2 != null && cls2 != Drawable.class; cls2 = cls2.getSuperclass()) {
            try {
                if (Modifier.isAbstract(cls2.getDeclaredMethod("draw", Canvas.class).getModifiers())) {
                    z = false;
                } else if (PICTURE_HOOKS.containsKey(cls2) && PICTURE_HOOKS.get(cls2).booleanValue()) {
                    z = true;
                } else {
                    try {
                        body = IconBlur$$Lambda$1.instance;
                        XposedBridge.hookAllMethods(cls2, "draw", SafeHook.before("folder picture draw", body));
                        PICTURE_HOOKS.put(cls2, Boolean.TRUE);
                        XLog.i("folder glass: drawn under " + cls2.getName() + "#draw (" + cls.getName() + ")");
                        z = true;
                    } catch (Throwable th) {
                        XLog.e("folder picture draw hook", th);
                        z = false;
                    }
                }
                PICTURE_HOOKS.put(cls, Boolean.valueOf(z));
                return z;
            } catch (NoSuchMethodException e) {
            }
        }
        z = false;
        PICTURE_HOOKS.put(cls, Boolean.valueOf(z));
        return z;
    }

    public static void beforePictureDraw(XC_MethodHook.MethodHookParam methodHookParam) {
        TextView textView = pendingFolder;
        if (textView != null && methodHookParam.thisObject == pendingPicture && methodHookParam.args.length == 1 && (methodHookParam.args[0] instanceof Canvas)) {
            pendingFolder = null;
            pendingPicture = null;
            Holder holder = HOLDERS.get(textView);
            if (holder != null) {
                holder.drawBlur((Canvas) methodHookParam.args[0], ((Drawable) methodHookParam.thisObject).getBounds(), IconOutline.typical(textView.getContext()));
            }
        }
    }

    public static void folderDrawn(Object obj) {
        if (obj == pendingFolder) {
            pendingFolder = null;
            pendingPicture = null;
            if (obj instanceof View) {
                NO_PICTURE_DRAW.put((View) obj, Boolean.TRUE);
                XLog.i("folder glass: the folder's picture is not drawn in its onDraw, placed as before");
                ((View) obj).postInvalidateOnAnimation();
            }
        }
    }

    private static boolean standIn(Drawable drawable) {
        return (drawable instanceof ColorDrawable) && (((ColorDrawable) drawable).getColor() >>> 24) == 0;
    }

    static void onSettingsChanged() {
        ArrayList<Holder> list;
        synchronized (HOLDERS) {
            list = new ArrayList<>(HOLDERS.values());
        }
        for (Holder h : list) {
            // The Apps screen switch changes which icons are in scope.
            h.inScope = null;
            TextView v = h.viewRef.get();
            if (v != null) v.invalidate();
        }
    }

    static void redrawAll() {
        ArrayList<Holder> list;
        synchronized (HOLDERS) {
            list = new ArrayList<>(HOLDERS.values());
        }
        for (Holder h : list) {
            TextView v = h.viewRef.get();
            if (v != null) v.invalidate();
        }
    }

    static void onPeelOff() {
        PEELS.evictAll();
        ArrayList<Holder> list;
        synchronized (HOLDERS) {
            list = new ArrayList<>(HOLDERS.values());
        }
        for (Holder h : list) {
            if (h.current != null) h.current.dropPeel();
        }
    }

    static void onWallpaperMoved() {
        TextView textView;
        Runnable runnable;
        if (Looper.myLooper() != Looper.getMainLooper()) {
            Handler handler = MAIN;
            runnable = IconBlur$$Lambda$2.instance;
            handler.post(runnable);
            return;
        }
        synchronized (HOLDERS) {
            Iterator<Holder> it = HOLDERS.values().iterator();
            while (true) {
                if (!it.hasNext()) {
                    textView = null;
                    break;
                }
                textView = it.next().viewRef.get();
                if (textView != null && textView.isAttachedToWindow()) {
                    break;
                }
            }
        }
        if (textView != null) {
            LiquidGlass.scheduleFrame(textView);
        }
    }

    static boolean isWhiteVeil(int i) {
        return i != 0 && (i & 16777215) == 16777215;
    }

    static boolean iosUncoloured() {
        int i = Settings.tintColor;
        return i == 0 || !isColoured(i);
    }

    static boolean iosClear(View view) {
        int i = Settings.tintColor;
        return (i == 0 || !isColoured(i)) && (view.getResources().getConfiguration().uiMode & 48) != 32;
    }

    static int autoTint(View v, int alpha) {
        if (alpha <= 0 || Settings.tintColor != 0) return 0;
        boolean night = (v.getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        return (Math.min(255, alpha) << 24) | (night ? 0x101010 : 0xFFFFFF);
    }

    static int colorAlpha(int i) {
        return Math.min(255, i * 3);
    }

    static boolean isColoured(int i) {
        int i2 = 16777215 & i;
        if (i2 == colouredFor) {
            return coloured;
        }
        int i3 = (i2 >> 16) & 255;
        int i4 = (i2 >> 8) & 255;
        int i5 = i2 & 255;
        int max = Math.max(i3, Math.max(i4, i5));
        int min = Math.min(i3, Math.min(i4, i5));
        float f = (max + min) / 510.0f;
        float f2 = (max - min) / 255.0f;
        coloured = (f2 > 0.0f ? f2 / (ICON_ZOOM - Math.abs((2.0f * f) - ICON_ZOOM)) : 0.0f) >= GLYPH_TINT_MIN_SAT;
        colouredFor = i2;
        return coloured;
    }

    static void drawTint(Canvas canvas, View view, RectF rectF, float f) {
        drawTint(canvas, view, rectF, f, Settings.backgroundAlpha);
    }

    static void drawTint(Canvas canvas, View view, RectF rectF, float f, int i) {
        int i2 = 16777215;
        if (i > 0) {
            int i3 = Settings.tintColor;
            if (i3 != 0 && isColoured(i3)) {
                COLOR.setColor((16777215 & i3) | (colorAlpha(i) << 24));
                canvas.drawRoundRect(rectF, f, f, COLOR);
                return;
            }
            int i4 = i3 & 16777215;
            if (i3 == 0) {
                if ((view.getResources().getConfiguration().uiMode & 48) == 32) {
                    i2 = 1052688;
                }
            } else {
                HUE.setColor((Math.min(255, i * 2) << 24) | i4);
                canvas.drawRoundRect(rectF, f, f, HUE);
                i2 = i4;
            }
            TINT.setColor(i2 | (i << 24));
            canvas.drawRoundRect(rectF, f, f, TINT);
        }
    }

    static void drawTint(Canvas canvas, View view, Path path, int i) {
        int i2 = 16777215;
        if (i > 0) {
            int i3 = Settings.tintColor;
            if (i3 != 0 && isColoured(i3)) {
                COLOR.setColor((16777215 & i3) | (colorAlpha(i) << 24));
                canvas.drawPath(path, COLOR);
                return;
            }
            int i4 = i3 & 16777215;
            if (i3 == 0) {
                if ((view.getResources().getConfiguration().uiMode & 48) == 32) {
                    i2 = 1052688;
                }
            } else {
                HUE.setColor((Math.min(255, i * 2) << 24) | i4);
                canvas.drawPath(path, HUE);
                i2 = i4;
            }
            TINT.setColor(i2 | (i << 24));
            canvas.drawPath(path, TINT);
        }
    }

    static void noteBare(View v, Canvas canvas, String why) {
        if (!Config.DEBUG || bareLines <= 0 || why.equals(lastBare)) return;
        lastBare = why;
        bareLines--;
        StringBuilder b = new StringBuilder("icon drawn without glass: ").append(why);
        long since = SystemClock.uptimeMillis() - LiquidGlass.resumedAt;
        if (LiquidGlass.resumedAt > 0) b.append("; ").append(since).append(" ms after the Home screen resumed");
        if (!canvas.isHardwareAccelerated()) {
            for (ViewParent p = v.getParent(); p instanceof View; p = p.getParent()) {
                if (((View) p).getLayerType() == View.LAYER_TYPE_SOFTWARE) {
                    b.append("; software layer on ").append(p.getClass().getName());
                    break;
                }
            }
            if (!bareStackLogged) {
                bareStackLogged = true;
                b.append("; drawn by");
                int n = 0;
                for (StackTraceElement e : new Throwable().getStackTrace()) {
                    String c = e.getClassName();
                    if (c.startsWith("android.") || c.startsWith("java.") || c.startsWith("dalvik.")
                            || c.startsWith("com.android.internal.") || c.startsWith("de.robv.")
                            || c.startsWith("dev.flexy.") || c.startsWith("LSP")
                            || c.startsWith("org.lsposed.") || c.startsWith("J.")) {
                        continue;
                    }
                    b.append(' ').append(c).append('#').append(e.getMethodName());
                    if (++n >= 6) break;
                }
                if (n == 0) b.append(" the framework only");
            }
        }
        XLog.debug(b.toString());
    }

    static void noteGlassBack(View v, long bareMs) {
        if (!Config.DEBUG || backLines <= 0) return;
        backLines--;
        long since = SystemClock.uptimeMillis() - LiquidGlass.resumedAt;
        XLog.debug("glass back after " + bareMs + " ms without it, fading in"
                + (LiquidGlass.resumedAt > 0 ? "; " + since + " ms after the Home screen resumed" : "")
                + " (" + v.getClass().getSimpleName() + ")");
    }

    static void onPagerScrolled() {
        if (syncing || android.os.Looper.myLooper() != android.os.Looper.getMainLooper()) return;
        syncing = true;
        try {
            LiquidGlass.scrollSyncs++;
            syncAll();
        } finally {
            syncing = false;
        }
    }

    private static void syncAll() {
        long t0 = System.nanoTime();
        android.os.Trace.beginSection("BlurIcons sync");
        LiquidGlass.syncStarting();
        try {
            syncAllTimed();
        } finally {
            android.os.Trace.endSection();
            long nanos = System.nanoTime() - t0;
            LiquidGlass.syncDone(nanos);
            LiquidGlass.onSync(nanos);
            GlassLight.afterSync(LiquidGlass.lightTakenPass + LiquidGlass.deferredPass);
        }
    }

    static /* synthetic */ int lam$static$2(Holder holder, Holder holder2) {
        return Integer.compare(System.identityHashCode(holder.anchor != null ? holder.anchor.get() : null), System.identityHashCode(holder2.anchor != null ? holder2.anchor.get() : null));
    }

    private static void syncAllTimed() {
        LiquidGlass.nextFrame();
        ArrayList<Holder> list = SYNC_LIST;
        synchronized (HOLDERS) {
            int n = HOLDERS.size();
            if (n != listedSize || holdersGen != listedGen) {
                list.clear();
                list.addAll(HOLDERS.values());
                if (list.size() > 1) list.sort(BY_PAGE);
                listedSize = n;
                listedGen = holdersGen;
            }
        }
        for (Holder h : list) {
            try {
                h.sync();
            } catch (Throwable t) {
                XLog.e("blur sync", t);
            }
        }
        try {
            CellGlass.sync();
            SearchGlass.sync();
        } catch (Throwable t) {
            XLog.e("cell glass sync", t);
        }
    }

    /**
     * The glass of an icon or of a widget, on the Home screen and (8.81) in the Apps screen
     * alike: iOS's look, with its superellipse corners, and the Home screen's lens. The Apps
     * screen used to have a plain look of its own (round corners, its own lens and saturation).
     */
    static void homeLens(LiquidGlass.Glass glass, boolean widget) {
        glass.iosLook = true;
        glass.lensK = widget ? 1.73f : 0.0f;
        float height = widget ? 0.098f : 0.166f;
        float amount = widget ? 0.309f : 0.714f;
        glass.lensHeight = Math.min(0.5f, (height * Config.lensHeight) / 0.09f);
        glass.lensAmount = (Config.lensAmount * amount) / 0.46f;
        glass.saturation = (widget ? 1.3f : 1.37f) * Config.glassSaturation;
        glass.zoom = ICON_ZOOM;
    }

    private static boolean resolveReflection() {
        if (createBlur != null) return true;
        if (reflectionFailed) return false;
        try {
            getViewRootImpl = View.class.getDeclaredMethod("getViewRootImpl");
            getViewRootImpl.setAccessible(true);
            Class<?> vri = Class.forName("android.view.ViewRootImpl");
            createBlur = vri.getDeclaredMethod("createBackgroundBlurDrawable");
            createBlur.setAccessible(true);
            Class<?> bbd = Class.forName(
                    "com.android.internal.graphics.drawable.BackgroundBlurDrawable");
            setBlurRadius = bbd.getDeclaredMethod("setBlurRadius", int.class);
            setCornerRadius = bbd.getDeclaredMethod("setCornerRadius", float.class);
            setBlurColor = bbd.getDeclaredMethod("setColor", int.class);
            setPorterDuffMode = bbd.getDeclaredMethod("setPorterDuffMode", PorterDuff.Mode.class);
            XLog.i("BackgroundBlurDrawable API resolved");
            return true;
        } catch (Throwable t) {
            reflectionFailed = true;
            XLog.e("BackgroundBlurDrawable API unavailable, live blur disabled", t);
            return false;
        }
    }

    static final class Holder implements View.OnAttachStateChangeListener {
        WeakReference<View> anchor;
        Drawable blur;
        IconOutline blurOutline;
        Object blurRoot;
        boolean clearGlass;
        Wrapper current;
        boolean folderIcon;
        LiquidGlass.Glass glass;
        long hiddenAt;
        boolean inDock;
        boolean inDrawer;
        boolean inFolder;
        Boolean inScope;
        boolean placeholder;
        float regionCorner;
        final WeakReference<TextView> viewRef;
        int blurAlpha = -1;
        final Rect blurBounds = new Rect();
        final RectF region = new RectF();

        Holder(TextView textView) {
            this.viewRef = new WeakReference<>(textView);
        }

        void findFolderPanel() {
            TextView v = viewRef.get();
            if (v == null || !Config.blur || !Config.glassFolderPanel || !v.isAttachedToWindow()) {
                return;
            }
            inScope(v);
            if (inFolder) FolderGlass.onIcon(v);
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewAttachedToWindow(View v) {
            inScope = null;
            ViewTreeObserver vto = v.getViewTreeObserver();
            synchronized (HOLDERS) {
                if (!OBSERVERS.containsKey(vto)) {
                    OBSERVERS.put(vto, Boolean.TRUE);
                    vto.addOnPreDrawListener(SYNC);
                }
            }
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewDetachedFromWindow(View v) {
            inScope = null;
            releaseBlur();
            releaseGlass();
        }

        private void releaseGlass() {
            if (glass != null) glass.release();
        }

        private void releaseBlur() {
            Drawable b = blur;
            blur = null;
            blurRoot = null;
            blurAlpha = -1;
            if (b != null) {
                // Drops the region from the window's blur aggregator.
                b.setVisible(false, false);
                b.setCallback(null);
            }
        }

        boolean inScope(View v) {
            Boolean s = inScope;
            if (s != null) return s;
            if (!v.isAttachedToWindow()) return false;
            boolean result = false;
            inDrawer = false;
            inFolder = false;
            inDock = false;
            anchor = null;
            for (ViewParent p = v.getParent(); p != null; p = p.getParent()) {
                String name = p.getClass().getName();
                if (name.endsWith(".WorkspaceCellLayout") || name.endsWith(".HotseatCellLayout")) {
                    result = true;
                    inDock = name.endsWith(".HotseatCellLayout");
                    if (p instanceof View) anchor = new WeakReference<>((View) p);
                    if (name.endsWith(".WorkspaceCellLayout")) PagerScroll.watch((View) p);
                    break;
                }
                if (name.contains(".folder.") || name.contains("Folder")) {
                    // 8.71: the container of a folder icon on a page is passed by; the page
                    // above it decides.
                    if (!(p instanceof TextView) && name.contains("FolderIconContainer")) continue;
                    // The small icons inside a folder icon stay as they are; an open folder
                    // gets glass like the Home screen.
                    if (!(p instanceof TextView) && !name.contains("FolderIcon")) {
                        result = Config.glassOpenFolder;
                        inFolder = true;
                        if (p instanceof View) {
                            anchor = new WeakReference<>((View) p);
                            if (result) PagerScroll.watch((View) p);
                        }
                    }
                    break;
                }
                if (name.contains(".verticalapplist.") || name.contains(".appscreen.")
                        || name.contains(".applist.")) {
                    result = Config.drawer;
                    inDrawer = true;
                    if (p instanceof View) {
                        anchor = new WeakReference<>((View) p);
                        if (result) PagerScroll.watch((View) p);
                    }
                    break;
                }
            }
            inScope = result;
            // The page found (or lost): the holders are listed by page again.
            holdersGen++;
            logScopeOnce(v, result);
            return result;
        }

        private void logScopeOnce(View v, boolean result) {
            StringBuilder chain = new StringBuilder();
            int n = 0;
            for (ViewParent p = v.getParent(); p != null && n < 6; p = p.getParent(), n++) {
                chain.append(n == 0 ? "" : " < ").append(p.getClass().getName());
            }
            String key = result + "|" + inDrawer + "|" + inFolder + "|" + chain;
            if (SCOPES.size() >= 16 || !SCOPES.add(key)) return;
            XLog.i("icon scope: " + v.getClass().getSimpleName() + " glass " + result
                    + (inDrawer ? ", apps screen" : "") + (inFolder ? ", open folder" : "")
                    + "; in " + chain);
        }

        void sync() {
            LiquidGlass.Glass g = glass;
            if (g != null) {
                TextView gv = viewRef.get();
                boolean attached = gv != null && gv.isAttachedToWindow();
                // The launch animation hides the icon and shows a plain copy in its place; when
                // the app has closed the copy goes and the icon is shown again. Its glass then
                // fades in rather than appearing at once. An icon that is hidden for a frame
                // or more and comes back counts; new icons, and pages scrolling in, do not.
                // A detached view does not count: its glass is released, and a recycled page
                // scrolling back in draws it anew, at once.
                if (!attached) {
                    hiddenAt = 0;
                } else {
                    float va = gv.getAlpha();
                    int da = current != null ? current.inner.getAlpha() : 255;
                    // One UI 8.5 hides the icon for an app's launch and close
                    // (InvisibleState.APP_CLOSING) by emptying its drawable's bounds, not with
                    // a placeholder: the wrapper then draws nothing, glass included.
                    boolean gone = current != null && current.inner.getBounds().isEmpty();
                    boolean hidden = placeholder || gone || gv.getVisibility() != View.VISIBLE
                            || va < 0.02f || da == 0;
                    if (hidden) {
                        if (hiddenAt == 0) hiddenAt = SystemClock.uptimeMillis();
                    } else if (hiddenAt != 0) {
                        long hiddenFor = SystemClock.uptimeMillis() - hiddenAt;
                        hiddenAt = 0;
                        // Shown at once after a while away (an app was open; a drag or a
                        // flicker of a frame or two is shorter) and on a page that is on
                        // screen: the glass fades in. Shown through the launcher's own alpha
                        // ramp: the node is inside the view's alpha and ramps with it.
                        if (hiddenFor >= 250 && va >= 0.98f && da >= 250 && gv.isShown()) {
                            g.fadeIn();
                        }
                    }
                    g.hidden = hidden;
                    // Nothing of the icon is drawn while its bounds are empty: its node is
                    // not recorded either, and the fade's clock starts when it shows again.
                    if (!gone) g.update(gv);
                }
            }
            Drawable b = blur;
            if (b == null) return;
            TextView v = viewRef.get();
            float a = 0f;
            if (v != null && current != null && v.isAttachedToWindow() && isInstalled(v)) {
                a = current.inner.getAlpha() / 255f;
                View node = v;
                while (node != null && a > 0f) {
                    if (node.getVisibility() != View.VISIBLE) {
                        a = 0f;
                        break;
                    }
                    a *= node.getAlpha();
                    ViewParent p = node.getParent();
                    node = p instanceof View ? (View) p : null;
                }
            }
            int alpha = Math.round(Math.max(0f, Math.min(1f, a)) * 255f);
            boolean reappears = blurAlpha == 0 && alpha > 0;
            setBlurAlpha(b, alpha);
            if (reappears && v != null) {
                // At alpha 0 the blur drawable drops its path and stops recording its RenderNode,
                // so the region keeps an empty rect until the icon view is drawn again.
                v.invalidate();
            }
        }

        private boolean isInstalled(TextView v) {
            Drawable[] d = v.getCompoundDrawables();
            for (Drawable x : d) if (x == current) return true;
            Drawable[] r = v.getCompoundDrawablesRelative();
            for (Drawable x : r) if (x == current) return true;
            return false;
        }

        private void setBlurAlpha(Drawable b, int alpha) {
            if (alpha != blurAlpha) {
                blurAlpha = alpha;
                b.setAlpha(alpha);
            }
        }

        private void drawBackground(Canvas canvas, View v) {
            drawTint(canvas, v, region, regionCorner, tintAlpha());
        }

        private int tintAlpha() {
            return inDrawer && Config.drawerTint > 0 ? Config.drawerTint
                    : Settings.backgroundAlpha;
        }

        private void computeRegion(Rect icon, IconOutline outline) {
            float corner;
            if (outline != null) {
                region.set(icon.left + outline.left * icon.width(),
                        icon.top + outline.top * icon.height(),
                        icon.left + outline.right * icon.width(),
                        icon.top + outline.bottom * icon.height());
                float inset = Math.max(1f, icon.width() * Config.outlineInset);
                region.inset(inset, inset);
                corner = Math.max(0f, outline.corner * icon.width() - inset);
            } else {
                region.set(icon);
                float inset = icon.width() * Config.blurInset;
                region.inset(inset, inset);
                corner = Config.corner * region.width();
            }
            corner = Math.min(corner, Math.min(region.width(), region.height()) / 2f);
            regionCorner = corner;
        }

        private void applyShape(Drawable b) throws Exception {
            b.setBounds(Math.round(region.left), Math.round(region.top),
                    Math.round(region.right), Math.round(region.bottom));
            setCornerRadius.invoke(b, regionCorner);
        }

        boolean drawBlur(Canvas canvas, Rect rect, IconOutline iconOutline) {
            float f;
            int i;
            int i2;
            float f2;
            boolean z;
            TextView textView = this.viewRef.get();
            if (textView == null || !Config.blur) {
                return false;
            }
            if (!canvas.isHardwareAccelerated()) {
                if (this.glass != null && inScope(textView)) {
                    this.glass.markBare();
                    IconBlur.noteBare(textView, canvas, "software canvas " + canvas.getClass().getName());
                }
                return false;
            }
            if (!inScope(textView)) {
                return false;
            }
            boolean z2 = (this.blurBounds.equals(rect) && this.blurOutline == iconOutline) ? false : true;
            if (z2) {
                this.blurBounds.set(rect);
                this.blurOutline = iconOutline;
                computeRegion(rect, iconOutline);
            }
            if (Settings.style != 0) {
                LiquidGlass.onDrawFailed(textView.getContext(), "the Home screen has the Blur effect selected (style " + Settings.style + ")");
            } else if (!LiquidGlass.available()) {
                LiquidGlass.onDrawFailed(textView.getContext(), "no picture loaded yet");
            } else {
                if (this.blur != null) {
                    releaseBlur();
                }
                if (this.glass == null) {
                    this.glass = new LiquidGlass.Glass();
                }
                this.glass.anchor = this.anchor;
                IconBlur.homeLens(this.glass, false);
                float[] of = (this.inDrawer || this.inFolder) ? null : DockLayout.of(textView);
                this.glass.lookPx = LiquidGlass.lookPxOf(of != null ? of[2] : IconBlur.ICON_ZOOM);
                if (this.inDrawer) {
                    f = Config.drawerBlur;
                } else {
                    f = this.inFolder ? Config.folderBlur : Config.glassBlur;
                }
                int tintAlpha = tintAlpha();
                int autoTint = IconBlur.autoTint(textView, tintAlpha);
                this.glass.faceOffset = 0.0f;
                this.glass.faceGain = IconBlur.ICON_ZOOM;
                boolean z3 = this.glass.iosLook && !this.inFolder && IconBlur.iosClear(textView);
                this.clearGlass = z3;
                this.glass.adaptive = (this.inDock || z3) ? false : true;
                if (z3) {
                    float iosVeil = LiquidGlass.iosVeil(0.122f, tintAlpha);
                    this.glass.faceGain = IconBlur.ICON_ZOOM - iosVeil;
                    this.glass.faceOffset = iosVeil;
                    f2 = LiquidGlass.iosBlur(0.022f, Math.min(this.region.width(), this.region.height()), this.glass.lookPx);
                    i = 0;
                    i2 = 0;
                } else if (this.glass.iosLook && IconBlur.isWhiteVeil(autoTint)) {
                    this.glass.faceOffset = (0.5f * tintAlpha) / 255.0f;
                    i = 0;
                    i2 = 0;
                    f2 = f;
                } else {
                    i = autoTint;
                    i2 = tintAlpha;
                    f2 = f;
                }
                this.glass.tint = i;
                try {
                    if (!this.inDrawer && !this.inFolder) {
                        LiquidGlass.iconMin = Math.min(this.region.width(), this.region.height());
                        LiquidGlass.iconCorner = this.regionCorner;
                    }
                    float f3 = this.regionCorner;
                    boolean z4 = this.folderIcon || (Config.packPeel && this.current != null && this.current.hasGlyph());
                    if (this.glass.iosLook && !this.inFolder && z4) {
                        f3 = 0.256f * Math.min(this.region.width(), this.region.height());
                        this.glass.cornerN = 2.61f;
                        this.glass.cornerK = 1.238f;
                    } else {
                        this.glass.cornerN = 0.0f;
                        this.glass.cornerK = IconBlur.ICON_ZOOM;
                    }
                    if (this.glass.draw(canvas, textView, this.region, f3, IconBlur.ICON_ZOOM, f2)) {
                        LiquidGlass.watchFrames(textView);
                        LiquidGlass.onDrawn(textView.getContext());
                        if (this.inFolder) {
                            FolderGlass.onIcon(textView);
                        }
                        if (i == 0 || !this.glass.tintDrawn) {
                            IconBlur.drawTint(canvas, textView, this.region, f3, Math.round(i2 * this.glass.fadeAlpha()));
                        }
                        if (this.glass.fading()) {
                            textView.invalidate();
                        }
                        return true;
                    }
                    LiquidGlass.onDrawFailed(textView.getContext(), this.glass.failure);
                } catch (Throwable th) {
                    XLog.e("liquid glass draw", th);
                    Settings.style = 1;
                    StringBuilder sb = new StringBuilder(th.toString());
                    StackTraceElement[] stackTrace = th.getStackTrace();
                    for (int i3 = 0; i3 < Math.min(3, stackTrace.length); i3++) {
                        sb.append(" at ").append(stackTrace[i3]);
                    }
                    LiquidGlass.onDrawFailed(textView.getContext(), sb.toString());
                }
            }
            if (this.glass != null && Settings.style == 0) {
                IconBlur.noteBare(textView, canvas, "glass failed: " + this.glass.failure);
                releaseGlass();
                this.glass.markBare();
            } else {
                releaseGlass();
            }
            if (!IconBlur.resolveReflection()) {
                return false;
            }
            try {
                Object invoke = IconBlur.getViewRootImpl.invoke(textView, new Object[0]);
                if (invoke == null) {
                    return false;
                }
                if (this.blur == null || this.blurRoot != invoke) {
                    releaseBlur();
                    Drawable drawable = (Drawable) IconBlur.createBlur.invoke(invoke, new Object[0]);
                    if (drawable == null) {
                        return false;
                    }
                    drawable.setCallback(textView);
                    IconBlur.setPorterDuffMode.invoke(drawable, PorterDuff.Mode.SRC_OVER);
                    IconBlur.setBlurRadius.invoke(drawable, Integer.valueOf(Config.blurRadius));
                    IconBlur.setBlurColor.invoke(drawable, Integer.valueOf(Config.blurColor));
                    this.blur = drawable;
                    this.blurRoot = invoke;
                    this.blurAlpha = 255;
                    z = true;
                } else {
                    z = z2;
                }
                Drawable drawable2 = this.blur;
                if (z) {
                    applyShape(drawable2);
                }
                drawable2.draw(canvas);
                drawBackground(canvas, textView);
                return true;
            } catch (Throwable th2) {
                XLog.e("blur draw", th2);
                boolean unused = IconBlur.reflectionFailed = true;
                Method unused2 = IconBlur.createBlur = null;
                releaseBlur();
                return false;
            }
        }
    }

    static /* synthetic */ Thread lam$static$3(Runnable runnable) {
        Thread thread = new Thread(runnable, "BlurIconsPeel");
        thread.setPriority(1);
        return thread;
    }

    static final class Peel {
        final Bitmap bmp;
        final int dx;
        final int dy;
        final float heightFrac;
        Bitmap ios;
        boolean iosPending;
        int pendingFor = -1;
        Tinted tint;
        final float topFrac;
        final boolean white;

        Peel(Bitmap bitmap, int i, int i2, boolean z, float f, float f2) {
            this.bmp = bitmap;
            this.dx = i;
            this.dy = i2;
            this.white = z;
            this.topFrac = f;
            this.heightFrac = f2;
        }
    }

    static final class Tinted {
        final Bitmap bmp;
        final int rgb;

        Tinted(int i, Bitmap bitmap) {
            this.rgb = i;
            this.bmp = bitmap;
        }
    }

    static int glyphTintColor() {
        int i;
        if (!Config.glyphTint || tintBroken || (i = Settings.tintColor) == 0) {
            return 0;
        }
        return (16777215 & i) | (-16777216);
    }

    static Tinted bake(Peel peel, int i) {
        Bitmap bitmap = null;
        int[] glyphColors = glyphColors(i & 16777215);
        if (glyphColors != null && !peel.bmp.isRecycled()) {
            try {
                bitmap = tint(peel.bmp, glyphColors[0], glyphColors[1], peel.topFrac, peel.heightFrac);
            } catch (Throwable th) {
                tintBroken = true;
                XLog.e("glyph tint, white glyphs from now on", th);
            }
        }
        return new Tinted(i, bitmap);
    }

    static Bitmap glyphFor(Peel peel) {
        int glyphTintColor;
        if (peel.white && (glyphTintColor = glyphTintColor()) != 0) {
            Tinted tinted = peel.tint;
            if (tinted != null && tinted.rgb == glyphTintColor) {
                return tinted.bmp != null ? tinted.bmp : peel.bmp;
            }
            if (peel.pendingFor != glyphTintColor) {
                peel.pendingFor = glyphTintColor;
                PEEL_WORKER.execute(IconBlur$$Lambda$3.lambdaFactory$(peel, glyphTintColor));
            }
            return (tinted == null || tinted.bmp == null) ? peel.bmp : tinted.bmp;
        }
        return peel.bmp;
    }

    static /* synthetic */ void lam$glyphFor$5(Peel peel, int rgb) {
        Tinted tinted = bake(peel, rgb);
        MAIN.post(IconBlur$$Lambda$6.lambdaFactory$(peel, rgb, tinted));
    }

    static /* synthetic */ void lam$glyphFor$4(Peel peel, int i, Tinted tinted) {
        if (peel.pendingFor == i) {
            peel.pendingFor = -1;
        }
        peel.tint = tinted;
        MAIN.removeCallbacks(REDRAW_TINTS);
        MAIN.post(REDRAW_TINTS);
    }

    static Bitmap iosGlyph(Peel peel) {
        if (!peel.white) {
            return peel.bmp;
        }
        if (peel.ios != null) {
            return peel.ios;
        }
        if (!peel.iosPending && !tintBroken) {
            peel.iosPending = true;
            PEEL_WORKER.execute(IconBlur$$Lambda$4.lambdaFactory$(peel));
        }
        return peel.bmp;
    }

    static /* synthetic */ void lam$iosGlyph$7(Peel peel) {
        Bitmap bitmap = null;
        try {
            if (!peel.bmp.isRecycled()) {
                bitmap = whiten(peel.bmp);
            }
        } catch (Throwable th) {
            XLog.e("ios glyph", th);
        }
        if (bitmap == null) {
            bitmap = peel.bmp;
        }
        MAIN.post(IconBlur$$Lambda$5.lambdaFactory$(peel, bitmap));
    }

    static /* synthetic */ void lam$iosGlyph$6(Peel peel, Bitmap bitmap) {
        peel.ios = bitmap;
        MAIN.removeCallbacks(REDRAW_TINTS);
        MAIN.post(REDRAW_TINTS);
    }

    static Bitmap whiten(Bitmap src) {
        int w = src.getWidth();
        int h = src.getHeight();
        int[] px = new int[w * h];
        src.getPixels(px, 0, w, 0, 0, w, h);
        for (int i = 0; i < px.length; i++) {
            int c = px[i];
            int a = c >>> 24;
            if (a == 0) continue;
            int v = Math.max((c >> 16) & 255, Math.max((c >> 8) & 255, c & 255));
            px[i] = (Math.min(255, Math.round((v * a) / 255f * IOS_GLYPH_GAIN)) << 24) | 0xFFFFFF;
        }
        return Bitmap.createBitmap(px, w, h, Bitmap.Config.ARGB_8888);
    }

    static Bitmap tint(Bitmap bitmap, int i, int i2, float f, float f2) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[width * height];
        bitmap.getPixels(iArr, 0, width, 0, 0, width, height);
        int i3 = (i >> 16) & 255;
        int i4 = (i >> 8) & 255;
        int i5 = i & 255;
        int i6 = (i2 >> 16) & 255;
        int i7 = (i2 >> 8) & 255;
        int i8 = i2 & 255;
        for (int i9 = 0; i9 < height; i9++) {
            float max = Math.max(0.0f, Math.min(ICON_ZOOM, (((i9 + 0.5f) / height) * f2) + f));
            int round = Math.round(i3 + ((i6 - i3) * max));
            int round2 = Math.round(i4 + ((i7 - i4) * max));
            int round3 = Math.round((max * (i8 - i5)) + i5);
            int i10 = i9 * width;
            for (int i11 = 0; i11 < width; i11++) {
                int i12 = iArr[i10 + i11];
                int i13 = i12 >>> 24;
                if (i13 != 0) {
                    int i14 = (((i12 & 255) * 19) + ((((i12 >> 16) & 255) * 54) + (((i12 >> 8) & 255) * 183))) >> 8;
                    iArr[i10 + i11] = ((i14 * round3) / 255) | (i13 << 24) | (((round * i14) / 255) << 16) | (((round2 * i14) / 255) << 8);
                }
            }
        }
        return Bitmap.createBitmap(iArr, width, height, Bitmap.Config.ARGB_8888);
    }

    static int[] glyphColors(int i) {
        float f;
        float f2 = ((i >> 16) & 255) / 255.0f;
        float f3 = ((i >> 8) & 255) / 255.0f;
        float f4 = (i & 255) / 255.0f;
        float max = Math.max(f2, Math.max(f3, f4));
        float min = Math.min(f2, Math.min(f3, f4));
        float f5 = (max + min) / 2.0f;
        float f6 = max - min;
        if (f6 < 1.0E-4f) {
            return null;
        }
        float abs = f6 / (ICON_ZOOM - Math.abs((f5 * 2.0f) - ICON_ZOOM));
        if (abs < GLYPH_TINT_MIN_SAT) {
            return null;
        }
        if (max == f2) {
            f = ((f3 - f4) / f6) % 6.0f;
        } else if (max == f3) {
            f = ((f4 - f2) / f6) + 2.0f;
        } else {
            f = ((f2 - f3) / f6) + 4.0f;
        }
        float f7 = f * 60.0f;
        if (f7 < 0.0f) {
            f7 += 360.0f;
        }
        float max2 = Math.max(0.55f, Math.min(ICON_ZOOM, 1.1f * abs));
        return new int[]{hsl(f7, max2, GLYPH_TOP_L), hsl(f7, max2, GLYPH_BOTTOM_L)};
    }

    static int hsl(float f, float f2, float f3) {
        float f4;
        float f5;
        float f6;
        float abs = (ICON_ZOOM - Math.abs((2.0f * f3) - ICON_ZOOM)) * f2;
        float abs2 = abs * (ICON_ZOOM - Math.abs(((f / 60.0f) % 2.0f) - ICON_ZOOM));
        float f7 = f3 - (abs / 2.0f);
        if (f < 60.0f) {
            f4 = 0.0f;
            f5 = abs2;
            f6 = abs;
        } else if (f < 120.0f) {
            f4 = 0.0f;
            f5 = abs;
            f6 = abs2;
        } else if (f < 180.0f) {
            f4 = abs2;
            f5 = abs;
            f6 = 0.0f;
        } else if (f < 240.0f) {
            f4 = abs;
            f5 = abs2;
            f6 = 0.0f;
        } else if (f < 300.0f) {
            f4 = abs;
            f5 = 0.0f;
            f6 = abs2;
        } else {
            f4 = abs2;
            f5 = 0.0f;
            f6 = abs;
        }
        return Math.round((f4 + f7) * 255.0f) | (-16777216) | (Math.round((f6 + f7) * 255.0f) << 16) | (Math.round((f5 + f7) * 255.0f) << 8);
    }

    static boolean isWhite(int[] px) {
        long weight = 0;
        long chroma = 0;
        long value = 0;
        for (int c : px) {
            int a = c >>> 24;
            if (a < 32) continue;
            int r = (c >> 16) & 255;
            int g = (c >> 8) & 255;
            int b = c & 255;
            int max = Math.max(r, Math.max(g, b));
            int min = Math.min(r, Math.min(g, b));
            weight += a;
            chroma += (long) a * (max - min);
            value += (long) a * max;
        }
        if (weight == 0) return false;
        return chroma < 255L * weight * 12 / 100 && value > 255L * weight * 70 / 100;
    }

    static Peel crop(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[width * height];
        bitmap.getPixels(iArr, 0, width, 0, 0, width, height);
        boolean isWhite = isWhite(iArr);
        int i = -1;
        int i2 = -1;
        int i3 = height;
        int i4 = width;
        for (int i5 = 0; i5 < height; i5++) {
            int i6 = i5 * width;
            for (int i7 = 0; i7 < width; i7++) {
                if ((iArr[i6 + i7] >>> 24) != 0) {
                    if (i7 < i4) {
                        i4 = i7;
                    }
                    if (i7 > i) {
                        i = i7;
                    }
                    if (i5 < i3) {
                        i3 = i5;
                    }
                    if (i5 > i2) {
                        i2 = i5;
                    }
                }
            }
        }
        if (i < 0) {
            return new Peel(bitmap, 0, 0, isWhite, 0.0f, ICON_ZOOM);
        }
        int max = Math.max(0, i4 - 2);
        int max2 = Math.max(0, i3 - 2);
        int min = (Math.min(width - 1, i + 2) - max) + 1;
        int min2 = (Math.min(height - 1, i2 + 2) - max2) + 1;
        if ((long) min * min2 > (long) width * height * 85 / 100) {
            return new Peel(bitmap, 0, 0, isWhite, 0.0f, ICON_ZOOM);
        }
        Bitmap createBitmap = Bitmap.createBitmap(bitmap, max, max2, min, min2);
        if (createBitmap != bitmap) {
            bitmap.recycle();
        }
        return new Peel(createBitmap, max, max2, isWhite, max2 / (float) height, min2 / (float) height);
    }

    static final class Wrapper extends Drawable implements Drawable.Callback {
        final Holder holder;
        final Drawable inner;
        private boolean measured;
        private Bitmap measuredFrom;
        private IconOutline outline;
        private int peelH;
        private final Paint peelPaint = new Paint(3);
        private boolean peelTried;
        private int peelW;
        private Peel peeled;
        private long peeledAt;

        boolean hasGlyph() {
            return this.peeled != null;
        }

        Wrapper(Holder holder, Drawable drawable) {
            this.holder = holder;
            this.inner = drawable;
            setBounds(drawable.getBounds());
            drawable.setCallback(this);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = this.inner.getBounds();
            if (!bounds.isEmpty()) {
                Bitmap bitmap = this.inner instanceof BitmapDrawable ? ((BitmapDrawable) this.inner).getBitmap() : null;
                if (!this.measured || bitmap != this.measuredFrom) {
                    this.measured = true;
                    this.measuredFrom = bitmap;
                    this.outline = IconOutline.of(this.inner);
                }
                boolean drawBlur = this.holder.drawBlur(canvas, bounds, this.outline);
                if (!drawBlur) {
                    this.holder.findFolderPanel();
                }
                if (Config.packPeel && drawBlur) {
                    boolean z = (this.peelW == bounds.width() && this.peelH == bounds.height()) ? false : true;
                    if (z || (!this.peelTried && this.peeled != null && SystemClock.uptimeMillis() - this.peeledAt > 1000)) {
                        this.peelTried = true;
                        this.peeledAt = SystemClock.uptimeMillis();
                        this.peelW = bounds.width();
                        this.peelH = bounds.height();
                        String peelKey = peelKey(bounds);
                        Object obj = (!z || peelKey == null) ? null : IconBlur.PEELS.get(peelKey);
                        if (obj != null) {
                            this.peeled = obj != IconBlur.NONE ? (Peel) obj : null;
                        } else {
                            startPeel(bounds, peelKey);
                        }
                    }
                    if (this.peeled != null) {
                        int alpha = this.inner.getAlpha();
                        LiquidGlass.Glass glass = this.holder.glass;
                        float fadeAlpha = (glass == null || !glass.fading()) ? 1.0f : glass.fadeAlpha();
                        if (fadeAlpha < IconBlur.ICON_ZOOM) {
                            this.inner.setAlpha(Math.round((IconBlur.ICON_ZOOM - fadeAlpha) * alpha));
                            this.inner.draw(canvas);
                            this.inner.setAlpha(alpha);
                        }
                        this.peelPaint.setAlpha(Math.round(fadeAlpha * alpha));
                        // The parallax: the glyph floats a little over its glass (9.02).
                        float px = floats() ? Parallax.glyphDx : 0f;
                        float py = floats() ? Parallax.glyphDy : 0f;
                        canvas.drawBitmap(this.holder.clearGlass ? IconBlur.iosGlyph(this.peeled) : IconBlur.glyphFor(this.peeled), bounds.left + this.peeled.dx + px, bounds.top + this.peeled.dy + py, this.peelPaint);
                        return;
                    }
                }
                if (drawBlur && this.holder.clearGlass && floats()) {
                    // A clear glass icon is its glyph alone: it floats over the glass.
                    int save = canvas.save();
                    canvas.translate(Parallax.glyphDx, Parallax.glyphDy);
                    this.inner.draw(canvas);
                    canvas.restoreToCount(save);
                    return;
                }
                this.inner.draw(canvas);
            }
        }

        /** An icon of the Home screen's pages while the parallax moves its glyph. */
        private boolean floats() {
            return Parallax.glyphMoves() && !holder.inDock && !holder.inDrawer
                    && !holder.inFolder;
        }

        private String peelKey(Rect b) {
            TextView v = holder.viewRef.get();
            CharSequence text = v != null ? v.getText() : null;
            if (text == null || text.length() == 0) return null;
            return text + "|" + source() + "|" + b.width() + "x" + b.height();
        }

        private String source() {
            if (inner instanceof android.graphics.drawable.BitmapDrawable) {
                Bitmap bm = ((android.graphics.drawable.BitmapDrawable) inner).getBitmap();
                if (bm != null) {
                    return Integer.toHexString(System.identityHashCode(bm)) + "."
                            + bm.getGenerationId();
                }
            }
            return "d" + Integer.toHexString(System.identityHashCode(inner));
        }

        private void startPeel(Rect b, final String key) {
            final Bitmap src;
            try {
                src = GlassIconDrawable.snapshot(inner, b);
            } catch (Throwable t) {
                XLog.e("peel snapshot", t);
                return;
            }
            if (src == null) return;
            final int w = b.width();
            final int h = b.height();
            PEEL_WORKER.execute(() -> {
                Peel result = null;
                try {
                    Bitmap full = PackGlass.peel(src);
                    if (full != null) result = crop(full);
                } catch (Throwable t) {
                    XLog.e("peel", t);
                } finally {
                    src.recycle();
                }
                final Peel out = result;
                MAIN.post(() -> {
                    if (key != null) PEELS.put(key, out == null ? NONE : out);
                    // Resized meanwhile: this result is stale here (kept for its size).
                    if (w != peelW || h != peelH) return;
                    peeled = out;
                    invalidateSelf();
                });
            });
        }

        void dropPeel() {
            peeled = null;
            peelTried = false;
            peelW = 0;
            peelH = 0;
        }

        @Override // android.graphics.drawable.Drawable
        protected void onBoundsChange(Rect bounds) {
            inner.setBounds(bounds);
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicWidth() {
            return inner.getIntrinsicWidth();
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicHeight() {
            return inner.getIntrinsicHeight();
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int alpha) {
            inner.setAlpha(alpha);
        }

        @Override // android.graphics.drawable.Drawable
        public int getAlpha() {
            return inner.getAlpha();
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
            inner.setColorFilter(colorFilter);
        }

        @Override // android.graphics.drawable.Drawable
        public ColorFilter getColorFilter() {
            return inner.getColorFilter();
        }

        @Override // android.graphics.drawable.Drawable
        public void setTintList(android.content.res.ColorStateList tint) {
            inner.setTintList(tint);
        }

        @Override // android.graphics.drawable.Drawable
        public void setTintBlendMode(BlendMode blendMode) {
            inner.setTintBlendMode(blendMode);
        }

        @Override // android.graphics.drawable.Drawable
        public boolean isStateful() {
            return inner.isStateful();
        }

        @Override // android.graphics.drawable.Drawable
        protected boolean onStateChange(int[] state) {
            return inner.setState(state);
        }

        @Override // android.graphics.drawable.Drawable
        public void jumpToCurrentState() {
            inner.jumpToCurrentState();
        }

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }

        @Override // android.graphics.drawable.Drawable
        public boolean setVisible(boolean visible, boolean restart) {
            inner.setVisible(visible, restart);
            return super.setVisible(visible, restart);
        }

        @Override // android.graphics.drawable.Drawable.Callback
        public void invalidateDrawable(Drawable who) {
            peelTried = false;
            invalidateSelf();
        }

        @Override // android.graphics.drawable.Drawable.Callback
        public void scheduleDrawable(Drawable who, Runnable what, long when) {
            scheduleSelf(what, when);
        }

        @Override // android.graphics.drawable.Drawable.Callback
        public void unscheduleDrawable(Drawable who, Runnable what) {
            unscheduleSelf(what);
        }
    }
}
