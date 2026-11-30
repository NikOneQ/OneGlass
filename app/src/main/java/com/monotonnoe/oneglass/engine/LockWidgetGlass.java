package com.monotonnoe.oneglass.engine;

import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.RecordingCanvas;
import android.graphics.RectF;
import android.graphics.RenderNode;
import android.os.Handler;
import android.os.Looper;
import android.util.DisplayMetrics;
import android.view.View;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.WeakHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * A lock screen notification card in the Home screen widgets' glass (8.98, the card style
 * "Widgets"): the very shader and look the widgets have ({@link LiquidGlass.Sample}, as the
 * settings' preview draws them), with the widgets' own lens, saturation, frost, rim, hairline,
 * milk and veil, from the launcher's settings ({@link LockGlass#EXTRA_HOME_GLASS}).
 *
 * <p>What it reads is the lock screen's picture blurred as the widgets' copy of the wallpaper
 * is (by a gaussian for iOS's clear look, else the frost's box), made off the main thread
 * once per picture, size and saturation. The glass is recorded into a node that follows the
 * card on screen, like the other cards' ({@link LockCard}).
 */
final class LockWidgetGlass {
    /** The widgets' lens and saturation (IconBlur.homeLens with widget = true). */
    private static final float WIDGET_LENS_K = 1.73f;
    private static final float WIDGET_LENS_HEIGHT = 0.098f;
    private static final float WIDGET_LENS_AMOUNT = 0.309f;
    private static final float WIDGET_SATURATION = 1.3f;
    /** The widgets' veil and frost in iOS's clear look (CellGlass's widget branch). */
    private static final float WIDGET_VEIL = 0.14f;
    private static final float WIDGET_IOS_BLUR = 0.016f;
    private static final float WHITE_VEIL_LIFT = 0.5f;

    private static final ExecutorService MAKE = Executors.newSingleThreadExecutor();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    /** Copies by kind, size and saturation; null while one is being made. */
    private static final Map<String, Bitmap> COPIES = new HashMap<>();
    /** Cards waiting for a copy: drawn again when it is there. */
    private static final Map<View, Boolean> WAITING = new WeakHashMap<>();
    /** The picture the copies are for (main thread), and the settings' generation. */
    private static Bitmap sourceOf;
    private static int generation;
    /** The lock picture as software pixels, the copies made from it (worker thread only). */
    private static Bitmap workerSource;
    private static Bitmap workerSourceOf;

    private final RenderNode node = new RenderNode("OneGlassLockWidgetGlass");
    private final LiquidGlass.Sample sample = new LiquidGlass.Sample();
    private final Matrix toScreen = new Matrix();
    private final Matrix fromScreen = new Matrix();
    private final Matrix map = new Matrix();
    private final Matrix pictureToScreen = new Matrix();
    private final float[] recorded = new float[9];
    private final float[] current = new float[9];
    private final RectF rect = new RectF();
    private int left;
    private int top;
    private int w;
    private int h;
    private float corner;
    private Bitmap copy;
    private float lensHeight;
    private float lensAmount;
    private int tint;
    private float density;
    private boolean night;
    private boolean recordedOnce;

    LockWidgetGlass() {
        // The glass's glow and rim reach a little past the card, as on the Home screen.
        node.setClipToBounds(false);
    }

    /** The launcher's glass settings changed: copies of other blurs may be wanted. */
    static void onSettings() {
        COPIES.clear();
        generation++;
        for (View v : new ArrayList<>(WAITING.keySet())) if (v != null) v.invalidate();
        WAITING.clear();
    }

    /**
     * Draws the card's glass; false while its copy of the picture is being made (the caller
     * draws the other glass meanwhile, and this card is drawn again once it is there).
     */
    boolean draw(Canvas canvas, View v, int left, int top, int width, int height, float corner) {
        if (!(canvas instanceof RecordingCanvas) || width <= 0 || height <= 0) return false;
        Bitmap picture = LockGlass.picture();
        if (picture == null) return false;
        DisplayMetrics dm = v.getResources().getDisplayMetrics();
        density = dm.density;
        night = (v.getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        float min = Math.min(width, height);
        // The widgets' look, as CellGlass sets it for a widget on the Home screen.
        sample.iosLook = true;
        sample.iosPill = false;
        sample.lensK = WIDGET_LENS_K;
        sample.cornerN = 0f;
        sample.cornerK = 1f;
        sample.px = LiquidGlass.iosPx(dm.widthPixels, dm.heightPixels, density);
        lensHeight = Math.min(0.5f, WIDGET_LENS_HEIGHT * Config.lensHeight / 0.09f);
        lensAmount = Config.lensAmount * WIDGET_LENS_AMOUNT / 0.46f;
        float saturation = WIDGET_SATURATION * Config.glassSaturation;
        int opacity = Settings.backgroundAlpha;
        int auto = IconBlur.autoTint(v, opacity);
        String key;
        float blur;
        boolean gauss;
        if (IconBlur.iosClear(v)) {
            float veil = LiquidGlass.iosVeil(WIDGET_VEIL, opacity);
            sample.gain = 1f - veil;
            sample.lift = veil;
            sample.adaptive = false;
            tint = 0;
            float f = LiquidGlass.iosBlur(WIDGET_IOS_BLUR, min, 1f);
            blur = f < 0f ? Math.round(-f * min * LiquidGlass.BLUR_STEP) / LiquidGlass.BLUR_STEP
                    : 0f;
            gauss = true;
        } else {
            sample.gain = 1f;
            sample.lift = IconBlur.isWhiteVeil(auto) ? opacity * WHITE_VEIL_LIFT / 255f : 0f;
            sample.adaptive = true;
            tint = IconBlur.isWhiteVeil(auto) ? 0 : auto;
            blur = Math.max(0f, Math.round(Config.glassBlur * min / LiquidGlass.BLUR_STEP))
                    * LiquidGlass.BLUR_STEP;
            gauss = false;
        }
        key = (gauss ? "g" : "b") + Math.round(blur * 4f) + "s" + Math.round(saturation * 100f);
        Bitmap c = copyFor(picture, key, gauss, blur, saturation, v);
        if (c == null) return false;
        boolean changed = c != copy || width != w || height != h || corner != this.corner;
        copy = c;
        this.left = left;
        this.top = top;
        if (width != w || height != h) {
            node.setPosition(0, 0, width, height);
        }
        w = width;
        h = height;
        this.corner = corner;
        if (changed || !recordedOnce || moved(v)) {
            if (!record(v)) return false;
        }
        canvas.save();
        canvas.translate(left, top);
        ((RecordingCanvas) canvas).drawRenderNode(node);
        canvas.restore();
        return true;
    }

    /** The card moved on screen (the stack, a swipe): its glass is recorded where it is now. */
    void follow(View v) {
        if (copy != null && moved(v)) record(v);
    }

    void release() {
        node.discardDisplayList();
        copy = null;
        recordedOnce = false;
    }

    private boolean moved(View v) {
        toScreen.reset();
        v.transformMatrixToGlobal(toScreen);
        toScreen.preTranslate(left, top);
        toScreen.getValues(current);
        for (int i = 0; i < 9; i++) {
            float limit = i == Matrix.MTRANS_X || i == Matrix.MTRANS_Y ? 0.5f : 0.002f;
            if (Math.abs(current[i] - recorded[i]) > limit) return true;
        }
        return false;
    }

    private boolean record(View v) {
        Bitmap picture = LockGlass.picture();
        Bitmap c = copy;
        if (picture == null || c == null) return false;
        toScreen.reset();
        v.transformMatrixToGlobal(toScreen);
        toScreen.preTranslate(left, top);
        toScreen.getValues(recorded);
        if (!toScreen.invert(fromScreen)) return false;
        // The copy to the card: copy to picture, picture to screen, screen to card.
        LockGlass.pictureToScreen(pictureToScreen);
        map.setScale(picture.getWidth() / (float) c.getWidth(),
                picture.getHeight() / (float) c.getHeight());
        map.postConcat(pictureToScreen);
        map.postConcat(fromScreen);
        rect.set(0f, 0f, w, h);
        RecordingCanvas rc = node.beginRecording(w, h);
        try {
            sample.draw(rc, c, map, rect, corner, lensHeight, lensAmount, tint, density, night);
        } finally {
            node.endRecording();
        }
        recordedOnce = true;
        return true;
    }

    /**
     * The copy for {@code key}, or null while it is made (off the main thread, from a software
     * copy of the lock picture made first): the card is drawn again when it is there.
     */
    private static Bitmap copyFor(Bitmap picture, String key, boolean gauss, float blur,
                                  float saturation, View v) {
        if (picture != sourceOf) {
            // Another picture: its copies are made anew.
            sourceOf = picture;
            COPIES.clear();
            generation++;
        }
        if (COPIES.containsKey(key)) {
            Bitmap c = COPIES.get(key);
            if (c != null) return c;
            WAITING.put(v, Boolean.TRUE);
            return null;
        }
        COPIES.put(key, null);
        WAITING.put(v, Boolean.TRUE);
        float scale;
        Matrix m = new Matrix();
        LockGlass.pictureToScreen(m);
        scale = Math.max(0.01f, m.mapRadius(1f));
        int gen = generation;
        MAKE.execute(() -> {
            Bitmap made = null;
            try {
                // The picture read back once (a HARDWARE bitmap has no pixels to blur here).
                if (workerSourceOf != picture) {
                    workerSource = picture.getConfig() == Bitmap.Config.HARDWARE
                            ? picture.copy(Bitmap.Config.ARGB_8888, false) : picture;
                    workerSourceOf = picture;
                }
                Bitmap s = workerSource;
                if (s != null) {
                    // In the picture's pixels: the widgets' blur is in the screen's.
                    made = gauss ? LiquidGlass.gaussCopy(s, blur / scale, saturation)
                            : LiquidGlass.previewCopy(s, blur / scale, saturation);
                }
            } catch (Throwable t) {
                XLog.e("lock widget glass copy", t);
            }
            Bitmap copyMade = made;
            MAIN.post(() -> {
                if (gen != generation || picture != sourceOf) return;
                if (copyMade == null) {
                    // Not to be made: given up until the picture or the settings change.
                    COPIES.remove(key);
                    return;
                }
                COPIES.put(key, copyMade);
                for (View x : new ArrayList<>(WAITING.keySet())) if (x != null) x.invalidate();
                WAITING.clear();
            });
        });
        return null;
    }
}
