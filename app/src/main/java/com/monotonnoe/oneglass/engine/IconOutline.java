package com.monotonnoe.oneglass.engine;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import java.io.File;
import java.io.FileOutputStream;
import java.nio.file.Files;
import java.util.HashMap;
import java.util.Map;
import java.util.WeakHashMap;

final class IconOutline {
    private static final int VISIBLE = 20;
    static volatile IconOutline last;
    private static boolean loaded;
    private static File store;
    private static IconOutline typical;
    private static String typicalKey;
    final float bottom;
    final float corner;
    final float left;
    final float right;
    final float top;
    private static final Map<Bitmap, IconOutline> CACHE = new WeakHashMap();
    private static final Map<String, int[]> COUNTS = new HashMap();
    private static final Map<String, IconOutline> SAMPLES = new HashMap();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Runnable CHANGED = IconOutline$$Lambda$1.instance;

    private IconOutline(float left, float top, float right, float bottom, float corner) {
        this.left = left;
        this.top = top;
        this.right = right;
        this.bottom = bottom;
        this.corner = corner;
    }

    static IconOutline of(Drawable drawable) {
        IconOutline iconOutline;
        try {
            if (drawable instanceof BitmapDrawable) {
                Bitmap bitmap = ((BitmapDrawable) drawable).getBitmap();
                if (bitmap == null) {
                    iconOutline = null;
                } else if (CACHE.containsKey(bitmap)) {
                    iconOutline = CACHE.get(bitmap);
                } else {
                    iconOutline = measure(bitmap);
                    CACHE.put(bitmap, iconOutline);
                    if (iconOutline != null) {
                        last = iconOutline;
                        count(iconOutline);
                    }
                }
            } else {
                int intrinsicWidth = drawable.getIntrinsicWidth();
                int intrinsicHeight = drawable.getIntrinsicHeight();
                if (intrinsicWidth <= 0 || intrinsicHeight <= 0 || intrinsicWidth > 1024 || intrinsicHeight > 1024) {
                    iconOutline = null;
                } else {
                    Bitmap createBitmap = Bitmap.createBitmap(intrinsicWidth, intrinsicHeight, Bitmap.Config.ARGB_8888);
                    Rect rect = new Rect(drawable.getBounds());
                    drawable.setBounds(0, 0, intrinsicWidth, intrinsicHeight);
                    drawable.draw(new Canvas(createBitmap));
                    drawable.setBounds(rect);
                    iconOutline = measure(createBitmap);
                    createBitmap.recycle();
                }
            }
            return iconOutline;
        } catch (Throwable th) {
            XLog.e("icon outline", th);
            return null;
        }
    }

    private String key() {
        return Math.round(this.left * 100.0f) + "," + Math.round(this.top * 100.0f) + "," + Math.round(this.right * 100.0f) + "," + Math.round(this.bottom * 100.0f) + "," + Math.round(this.corner * 100.0f);
    }

    static IconOutline typical(Context context) {
        if (typical == null && !loaded && context != null) {
            loaded = true;
            load(context);
        }
        if (store == null && context != null) {
            store = new File(context.getFilesDir(), "oneglass.outline");
        }
        return typical;
    }

    private static void count(IconOutline iconOutline) {
        String key = iconOutline.key();
        int[] iArr = COUNTS.get(key);
        if (iArr == null) {
            iArr = new int[1];
            COUNTS.put(key, iArr);
            SAMPLES.put(key, iconOutline);
        }
        int[] iArr2 = iArr;
        iArr2[0] = iArr2[0] + 1;
        if (!key.equals(typicalKey)) {
            int[] iArr3 = typicalKey != null ? COUNTS.get(typicalKey) : null;
            if (iArr3 == null || iArr2[0] > iArr3[0]) {
                if (iArr3 != null || typical == null || iArr2[0] >= 2) {
                    typicalKey = key;
                    typical = iconOutline;
                    MAIN.removeCallbacks(CHANGED);
                    MAIN.post(CHANGED);
                }
            }
        }
    }

    static /* synthetic */ void lam$static$0() {
        save();
        CellGlass.invalidateAll();
    }

    private static void load(Context context) {
        try {
            File file = new File(context.getFilesDir(), "oneglass.outline");
            if (file.isFile()) {
                String[] split = new String(Files.readAllBytes(file.toPath()), "UTF-8").trim().split(",");
                if (split.length == 5) {
                    typical = new IconOutline(Float.parseFloat(split[0]), Float.parseFloat(split[1]), Float.parseFloat(split[2]), Float.parseFloat(split[3]), Float.parseFloat(split[4]));
                }
            }
        } catch (Throwable th) {
            XLog.e("icon outline: load", th);
        }
    }

    private static void save() {
        File file = store;
        IconOutline iconOutline = typical;
        if (file != null && iconOutline != null) {
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file);
                try {
                    fileOutputStream.write((iconOutline.left + "," + iconOutline.top + "," + iconOutline.right + "," + iconOutline.bottom + "," + iconOutline.corner).getBytes("UTF-8"));
                    fileOutputStream.close();
                } finally {
                }
            } catch (Throwable th) {
                XLog.e("icon outline: save", th);
            }
        }
    }

    private static IconOutline measure(Bitmap bmp) {
        Bitmap src = bmp;
        if (bmp.getConfig() == Bitmap.Config.HARDWARE) {
            src = bmp.copy(Bitmap.Config.ARGB_8888, false);
            if (src == null) return null;
        }
        try {
            int w = src.getWidth();
            int h = src.getHeight();
            int[] row = new int[w];
            int[] col = new int[h];
            src.getPixels(row, 0, w, 0, h / 2, w, 1);
            src.getPixels(col, 0, 1, w / 2, 0, 1, h);
            int left = first(row);
            int right = last(row);
            int top = first(col);
            int bottom = last(col);
            if (left < 0 || top < 0 || right - left < w / 3 || bottom - top < h / 3) return null;

            // Diagonal from the top-left corner of the box to the first visible pixel: for a
            // circular corner of radius r it is r * (1 - 1/sqrt 2) along each axis.
            int max = Math.min(right - left, bottom - top) / 2;
            int d = 0;
            while (d < max && (src.getPixel(left + d, top + d) >>> 24) < VISIBLE) d++;
            float radius = Math.min(max, d / (1f - (float) Math.sqrt(0.5)));
            return new IconOutline(left / (float) w, top / (float) h, (right + 1) / (float) w,
                    (bottom + 1) / (float) h, radius / w);
        } finally {
            if (src != bmp) src.recycle();
        }
    }

    private static int first(int[] px) {
        for (int i = 0; i < px.length; i++) if ((px[i] >>> 24) >= VISIBLE) return i;
        return -1;
    }

    private static int last(int[] px) {
        for (int i = px.length - 1; i >= 0; i--) if ((px[i] >>> 24) >= VISIBLE) return i;
        return -1;
    }
}
