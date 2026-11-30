package dev.flexy.searchpill;

import android.app.Activity;
import android.database.ContentObserver;
import android.database.Cursor;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.os.ParcelFileDescriptor;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import de.robv.android.xposed.IXposedHookLoadPackage;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.callbacks.XC_LoadPackage;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Locale;
import java.util.Map;
import java.util.WeakHashMap;

public final class Entry implements IXposedHookLoadPackage {
    private static final int DEFAULT_WIDTH = 88;
    private static final String HOME = "com.sec.android.app.launcher.Launcher";
    private static final float IOS_DROP = 0.0119f;
    private static final String LAUNCHER = "com.sec.android.app.launcher";
    private static final long SEARCH_EVERY_MS = 600;
    private static final Rect NOTHING = new Rect();
    private static final Map<Activity, Boolean> INSTALLED = new WeakHashMap();

    public void handleLoadPackage(XC_LoadPackage.LoadPackageParam loadPackageParam) {
        if (LAUNCHER.equals(loadPackageParam.packageName)) {
            XposedBridge.hookAllMethods(Activity.class, "onResume", new XC_MethodHook() { // from class: dev.flexy.searchpill.Entry.1
                protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    Activity activity = (Activity) methodHookParam.thisObject;
                    if (Entry.HOME.equals(activity.getClass().getName()) && !Entry.INSTALLED.containsKey(activity)) {
                        try {
                            Entry.install(activity);
                        } catch (Throwable th) {
                            Log.e("install", th);
                        }
                    }
                }
            });
            Log.i("installed in " + loadPackageParam.processName);
        }
    }

    public static void install(Activity activity) {
        if (activity.getWindow().getDecorView() instanceof FrameLayout) {
            INSTALLED.put(activity, Boolean.TRUE);
            FrameLayout frameLayout = (FrameLayout) activity.getWindow().getDecorView();
            int[] size = PillView.size(Math.min(activity.getResources().getDisplayMetrics().widthPixels, activity.getResources().getDisplayMetrics().heightPixels));
            PillView pillView = new PillView(activity);
            pillView.setVisibility(8);
            frameLayout.addView(pillView, new FrameLayout.LayoutParams(size[0], size[1]));
            final Follower follower = new Follower(frameLayout, pillView, size);
            frameLayout.getViewTreeObserver().addOnPreDrawListener(follower);
            follower.load();
            activity.getContentResolver().registerContentObserver(SettingsProvider.URI, false, new ContentObserver(new Handler(Looper.getMainLooper())) { // from class: dev.flexy.searchpill.Entry.2
                @Override // android.database.ContentObserver
                public void onChange(boolean z) {
                    follower.load();
                }
            });
            Log.i("pill added to " + activity.getClass().getName());
        }
    }

    private static final class Follower implements ViewTreeObserver.OnPreDrawListener {
        private Field currentIndex;
        private Method currentPage;
        private final WeakReference<ViewGroup> decor;
        private Class<?> dotsClass;
        private float dx;
        private float dy;
        private String fontKey;
        private boolean logged;
        private Field markerCount;
        private int misses;
        private Method pageCount;
        private Class<?> pagerClass;
        private long pagerSearchedAt;
        private boolean pagesFailed;
        private boolean pagesLogged;
        private final PillView pill;
        private Method scrollForPage;
        private long searchedAt;
        private final int[] size;
        private Typeface typeface;
        private WeakReference<View> dots = new WeakReference<>(null);
        private final Rect clip = new Rect();
        private final int[] at = new int[2];
        private WeakReference<View> pager = new WeakReference<>(null);
        private int lastScroll = Integer.MIN_VALUE;
        private int lastIndex = -1;

        Follower(ViewGroup viewGroup, PillView pillView, int[] iArr) {
            this.decor = new WeakReference<>(viewGroup);
            this.pill = pillView;
            this.size = iArr;
        }

        private Typeface fileFont(String axes) {
            try (ParcelFileDescriptor fd = pill.getContext().getContentResolver()
                    .openFileDescriptor(SettingsProvider.FONT_URI, "r")) {
                if (fd == null) return null;
                Typeface.Builder builder = new Typeface.Builder(fd.getFileDescriptor());
                if (axes != null && !axes.isEmpty()) builder.setFontVariationSettings(axes);
                return builder.build();
            } catch (Throwable t) {
                Log.e("font file", t);
                return null;
            }
        }

        /** Reads the pill's settings from the provider and applies them. */
        void load() {
            int lift = 0;
            int shift = 0;
            int scale = 100;
            int labelSize = 44;
            long fontStamp = 0;
            String axes = "";
            String language = "";
            try (Cursor q = pill.getContext().getContentResolver()
                    .query(SettingsProvider.URI, null, null, null, null)) {
                if (q != null && q.moveToFirst()) {
                    lift = q.getInt(0);
                    shift = q.getInt(1);
                    scale = q.getInt(2);
                    if (q.getColumnCount() > 5) {
                        labelSize = q.getInt(3);
                        fontStamp = q.getLong(4);
                        axes = q.getString(5);
                    }
                    if (q.getColumnCount() > 6) q.getInt(6);
                    if (q.getColumnCount() > 7) language = q.getString(7);
                }
            } catch (Throwable t) {
                Log.e("settings", t);
            }
            String key = fontStamp + "|" + axes;
            if (!key.equals(fontKey)) {
                fontKey = key;
                typeface = fontStamp != 0 ? fileFont(axes) : null;
            }
            pill.setLabel(typeface, labelSize / 100f);
            pill.setText(PillView.label(language == null || language.isEmpty()
                    ? Locale.getDefault() : Locale.forLanguageTag(language)));
            float density = pill.getResources().getDisplayMetrics().density;
            dx = shift * density;
            dy = -lift * density;
            int height = Math.round(size[1] * scale / 100f);
            pill.setSize(pill.widthFor(Math.round(size[0] * scale / 100f * 88f / 100f), height), height);
            ViewGroup root = decor.get();
            if (root != null) root.invalidate();
        }

        @Override // android.view.ViewTreeObserver.OnPreDrawListener
        public boolean onPreDraw() {
            try {
                follow();
                return true;
            } catch (Throwable th) {
                Log.e("follow", th);
                return true;
            }
        }

        private void follow() {
            View find;
            ViewGroup viewGroup = this.decor.get();
            if (viewGroup != null) {
                View view = this.dots.get();
                if (view == null || !view.isAttachedToWindow()) {
                    long uptimeMillis = SystemClock.uptimeMillis();
                    if (uptimeMillis - this.searchedAt >= Math.min(5000L, Entry.SEARCH_EVERY_MS * (this.misses + 1))) {
                        this.searchedAt = uptimeMillis;
                        find = find(viewGroup, 0);
                        this.misses = find == null ? this.misses + 1 : 0;
                        this.dots = new WeakReference<>(find);
                        if (find != null) {
                            find.setClipBounds(Entry.NOTHING);
                            if (!this.logged) {
                                this.logged = true;
                                Log.i("page dots: " + find.getClass().getName());
                            }
                        }
                    } else {
                        return;
                    }
                } else {
                    find = view;
                }
                if (find != null && (!find.getClipBounds(this.clip) || !this.clip.isEmpty())) {
                    find.setClipBounds(Entry.NOTHING);
                }
                try {
                    pages(viewGroup, find);
                } catch (Throwable th) {
                    if (!this.pagesFailed) {
                        this.pagesFailed = true;
                        Log.e("pages", th);
                    }
                }
                float shownAlpha = (find == null || !find.isShown()) ? 0.0f : shownAlpha(find);
                if (shownAlpha <= 0.01f) {
                    if (this.pill.getVisibility() != 8) {
                        this.pill.setVisibility(8);
                        return;
                    }
                    return;
                }
                find.getLocationInWindow(this.at);
                float width = this.at[0] + ((find.getWidth() * find.getScaleX()) / 2.0f);
                float scaleY = ((find.getScaleY() * find.getHeight()) / 2.0f) + this.at[1];
                float f = (width - (this.pill.getLayoutParams().width / 2.0f)) + this.dx;
                float height = (scaleY - (this.pill.getLayoutParams().height / 2.0f)) + this.dy + (Entry.IOS_DROP * viewGroup.getHeight());
                if (this.pill.getVisibility() != 0) {
                    this.pill.setVisibility(0);
                }
                if (this.pill.getTranslationX() != f) {
                    this.pill.setTranslationX(f);
                }
                if (this.pill.getTranslationY() != height) {
                    this.pill.setTranslationY(height);
                }
                if (this.pill.getAlpha() != shownAlpha) {
                    this.pill.setAlpha(shownAlpha);
                    this.pill.invalidate();
                }
                if (viewGroup.getChildAt(viewGroup.getChildCount() - 1) != this.pill) {
                    this.pill.bringToFront();
                }
            }
        }

        private void pages(ViewGroup viewGroup, View view) {
            boolean z;
            int i;
            float f;
            float f2;
            View view2 = this.pager.get();
            long uptimeMillis = SystemClock.uptimeMillis();
            if ((view2 == null || !view2.isAttachedToWindow()) && uptimeMillis - this.pagerSearchedAt > 1500) {
                this.pagerSearchedAt = uptimeMillis;
                view2 = findPager(viewGroup, 0);
                this.pager = new WeakReference<>(view2);
                this.lastScroll = Integer.MIN_VALUE;
            }
            View view3 = view2;
            int i2 = -1;
            int i3 = -1;
            float f3 = -1.0f;
            if (view3 == null || !view3.isAttachedToWindow()) {
                z = false;
            } else {
                if (this.pagerClass != view3.getClass()) {
                    this.pagerClass = view3.getClass();
                    this.pageCount = method(this.pagerClass, "getPageCount", new Class[0]);
                    this.currentPage = method(this.pagerClass, "getCurrentPage", new Class[0]);
                    this.scrollForPage = method(this.pagerClass, "getScrollForPage", Integer.TYPE);
                }
                i2 = number(this.pageCount, view3);
                int number = number(this.currentPage, view3);
                int scrollX = view3.getScrollX();
                z = (this.lastScroll == Integer.MIN_VALUE || scrollX == this.lastScroll) ? false : true;
                this.lastScroll = scrollX;
                if (i2 > 1) {
                    float f4 = 0.0f;
                    float f5 = 0.0f;
                    if (this.scrollForPage == null) {
                        f = 0.0f;
                    } else {
                        try {
                            f5 = ((Number) this.scrollForPage.invoke(view3, 0)).floatValue();
                            f4 = ((Number) this.scrollForPage.invoke(view3, 1)).floatValue() - f5;
                            f = f5;
                        } catch (Throwable th) {
                            f = f5;
                            f4 = 0.0f;
                        }
                    }
                    if (f4 == 0.0f) {
                        f2 = 0.0f;
                        f4 = (view3.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL) ? -view3.getWidth() : view3.getWidth();
                    } else {
                        f2 = f;
                    }
                    if (f4 != 0.0f) {
                        f3 = ((((scrollX - f2) / f4) % i2) + i2) % i2;
                        if (f3 > i2 - 0.5f) {
                            f3 -= i2;
                            i3 = number;
                        }
                    }
                }
                i3 = number;
            }
            if (i2 > 0 || view == null) {
                i = i3;
            } else {
                if (this.dotsClass != view.getClass()) {
                    this.dotsClass = view.getClass();
                    this.markerCount = field(this.dotsClass, "markerCount");
                    this.currentIndex = field(this.dotsClass, "currentIndex");
                }
                try {
                    if (this.markerCount != null) {
                        i2 = this.markerCount.getInt(view);
                    }
                    i = this.currentIndex != null ? this.currentIndex.getInt(view) : i3;
                } catch (Throwable th2) {
                    i = i3;
                    i2 = -1;
                }
            }
            float max = f3 < 0.0f ? Math.max(0, i) : f3;
            if (i >= 0 && this.lastIndex >= 0 && i != this.lastIndex) {
                z = true;
            }
            if (i >= 0) {
                this.lastIndex = i;
            }
            if (!this.pagesLogged && i2 > 0) {
                this.pagesLogged = true;
                Log.i("pages: " + i2 + ", at " + max + " (pager " + (view3 != null ? view3.getClass().getName() : "none") + ", count " + (this.pageCount != null) + ", scroll " + (this.scrollForPage != null) + ")");
            }
            this.pill.setPages(Math.max(0, i2), max);
            if (z) {
                this.pill.pagesMoved();
            }
        }

        private static int number(Method method, Object obj) {
            if (method == null) {
                return -1;
            }
            try {
                Object invoke = method.invoke(obj, new Object[0]);
                return invoke instanceof Number ? ((Number) invoke).intValue() : -1;
            } catch (Throwable th) {
                return -1;
            }
        }

        private static Method method(Class<?> cls, String str, Class<?>... clsArr) {
            while (cls != null && cls != View.class) {
                try {
                    Method declaredMethod = cls.getDeclaredMethod(str, clsArr);
                    declaredMethod.setAccessible(true);
                    return declaredMethod;
                } catch (NoSuchMethodException e) {
                    cls = cls.getSuperclass();
                } catch (Throwable th) {
                    return null;
                }
            }
            return null;
        }

        private static Field field(Class<?> cls, String str) {
            while (cls != null && cls != View.class) {
                try {
                    Field declaredField = cls.getDeclaredField(str);
                    if (declaredField.getType() != Integer.TYPE) {
                        return null;
                    }
                    declaredField.setAccessible(true);
                    return declaredField;
                } catch (NoSuchFieldException e) {
                    cls = cls.getSuperclass();
                } catch (Throwable th) {
                    return null;
                }
            }
            return null;
        }

        private static View findPager(View view, int i) {
            if (i > 40 || (view instanceof PillView)) {
                return null;
            }
            String lowerCase = view.getClass().getName().toLowerCase(Locale.ROOT);
            if (lowerCase.contains("applist") || lowerCase.contains("appscreen") || lowerCase.contains("folder") || lowerCase.contains("stackedwidget")) {
                return null;
            }
            if (!lowerCase.contains("workspace") || !lowerCase.contains("recyclerview") || view.getWidth() <= 0) {
                if (!(view instanceof ViewGroup)) {
                    return null;
                }
                ViewGroup viewGroup = (ViewGroup) view;
                for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
                    View findPager = findPager(viewGroup.getChildAt(i2), i + 1);
                    if (findPager != null) {
                        return findPager;
                    }
                }
                return null;
            }
            return view;
        }

        private static float shownAlpha(View view) {
            float f = 1.0f;
            while (view != null) {
                f *= view.getAlpha();
                Object parent = view.getParent();
                view = parent instanceof View ? (View) parent : null;
            }
            return f;
        }

        private static View find(View view, int i) {
            if (i > 40) {
                return null;
            }
            String lowerCase = view.getClass().getName().toLowerCase(Locale.ROOT);
            if (lowerCase.contains("applist") || lowerCase.contains("appscreen") || lowerCase.contains("folder") || (view instanceof PillView)) {
                return null;
            }
            if (!lowerCase.contains("pageindicator") || view.getWidth() <= 0) {
                if (!(view instanceof ViewGroup)) {
                    return null;
                }
                ViewGroup viewGroup = (ViewGroup) view;
                for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
                    View find = find(viewGroup.getChildAt(i2), i + 1);
                    if (find != null) {
                        return find;
                    }
                }
                return null;
            }
            return view;
        }
    }
}
