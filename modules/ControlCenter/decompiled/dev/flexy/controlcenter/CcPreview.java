package dev.flexy.controlcenter;

import android.app.WallpaperColors;
import android.app.WallpaperManager;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewOutlineProvider;
import dev.flexy.controlcenter.GlassPaint;
import java.io.File;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* loaded from: classes.dex */
final class CcPreview extends View {
    private static final float GAP = 14.99f;
    private static final float GRID = 318.69f;
    private static final float PAD = 18.0f;
    private static final float PLATTER_R = 29.9f;
    private static final float U = 68.43f;
    private static Bitmap cachedBackdrop;
    private final GlassPaint.Backdrop backdrop;
    private final Paint bitmapPaint;
    private final Rect bounds;
    private final Paint fill;
    private final String focus;
    private final GlassPaint[] glass;
    private float gridLeft;
    private float gridTop;
    private float k;
    private final Handler main;
    private final String notPlaying;
    private final Path path;
    private Bitmap picture;
    private final RectF r;
    private boolean released;
    private final Paint sf;
    private final Map<String, Boolean> sfHas;
    private Typeface sfSymbols;
    private Typeface sfText;
    private final Paint text;
    private final RectF tmp;
    private final Matrix toView;
    private final Ui ui;
    private final ExecutorService worker;
    private static final String[] CONN = {"airplane", "share", "wifi", "cellular", "bluetooth", "hotspot", "vpn"};
    private static final String[] CONN_SF = {"airplane", null, "wifi", "cellularbars", null, "personalhotspot", "network"};
    private static final float[][] CONN_AT = {new float[]{41.47f, 41.47f, 54.86f}, new float[]{110.38f, 41.47f, 54.86f}, new float[]{41.47f, 110.38f, 54.86f}, new float[]{95.29f, 95.29f, 24.69f}, new float[]{125.47f, 95.29f, 24.69f}, new float[]{95.29f, 125.47f, 24.69f}, new float[]{125.47f, 125.47f, 24.69f}};
    private static final int[] CONN_ON = {0, -16742145, -16742145, -13318311, -16742145, 0, 0};
    private static final float[] CONN_BOX = {26.0f, 25.2f, 24.0f, 21.0f, 13.0f, 14.0f, 15.0f};

    CcPreview(final Ui ui, String str, String str2) {
        super(ui.context);
        this.worker = Executors.newSingleThreadExecutor();
        this.main = new Handler(Looper.getMainLooper());
        this.bitmapPaint = new Paint(3);
        this.fill = new Paint(1);
        this.text = new Paint(1);
        this.sf = new Paint(1);
        this.path = new Path();
        this.toView = new Matrix();
        this.r = new RectF();
        this.tmp = new RectF();
        this.bounds = new Rect();
        this.glass = new GlassPaint[7];
        this.backdrop = CcPreview$$Lambda$1.lambdaFactory$(this);
        this.sfHas = new HashMap();
        this.ui = ui;
        this.notPlaying = str;
        this.focus = str2;
        for (int i = 0; i < this.glass.length; i++) {
            this.glass[i] = new GlassPaint(ui.density);
        }
        this.text.setColor(-1);
        this.sf.setTextAlign(Paint.Align.LEFT);
        setOutlineProvider(new ViewOutlineProvider() { // from class: dev.flexy.controlcenter.CcPreview.1
            @Override // android.view.ViewOutlineProvider
            public void getOutline(View view, Outline outline) {
                outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), ui.dp(30.0f));
            }
        });
        setClipToOutline(true);
        setContentDescription(ui.context.getString(R.string.preview_description));
        this.picture = cachedBackdrop;
        load();
    }

    static void forgetBackdrop() {
        cachedBackdrop = null;
    }

    void release() {
        this.released = true;
        this.worker.shutdownNow();
    }

    private void load() {
        this.worker.execute(CcPreview$$Lambda$2.lambdaFactory$(this, this.picture == null, this.ui.context.getApplicationContext() != null ? this.ui.context.getApplicationContext() : this.ui.context));
    }

    static /* synthetic */ void lambda$load$2(CcPreview ccPreview, boolean z, Context context) {
        Typeface typeface;
        Typeface typeface2;
        Bitmap readBackdrop = z ? readBackdrop(context) : null;
        try {
            File fontFile = SettingsProvider.fontFile(context);
            if (!fontFile.isFile() || context.getSharedPreferences("controlcenter", 0).getString("font_name", null) == null) {
                typeface = null;
                typeface2 = null;
            } else {
                Typeface build = new Typeface.Builder(fontFile).build();
                try {
                    typeface = new Typeface.Builder(fontFile).setFontVariationSettings("'wght' 600").build();
                    typeface2 = build;
                } catch (Throwable th) {
                    typeface = build;
                    typeface2 = build;
                }
            }
        } catch (Throwable th2) {
            typeface = null;
            typeface2 = null;
        }
        ccPreview.main.post(CcPreview$$Lambda$3.lambdaFactory$(ccPreview, readBackdrop, typeface2, typeface));
    }

    static /* synthetic */ void lambda$load$1(CcPreview ccPreview, Bitmap bitmap, Typeface typeface, Typeface typeface2) {
        if (!ccPreview.released) {
            if (bitmap != null) {
                cachedBackdrop = bitmap;
                ccPreview.picture = bitmap;
            }
            ccPreview.sfSymbols = typeface;
            ccPreview.sfText = typeface2;
            ccPreview.sfHas.clear();
            ccPreview.mapPicture();
            ccPreview.invalidate();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:20:0x003e  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x005c  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static Bitmap readBackdrop(Context context) {
        WallpaperManager wallpaperManager;
        Bitmap bitmap;
        WallpaperManager wallpaperManager2;
        Bitmap bitmap2;
        Bitmap bitmap3;
        WallpaperColors wallpaperColors = null;
        try {
            wallpaperManager2 = WallpaperManager.getInstance(context);
        } catch (Throwable th) {
            wallpaperManager = null;
        }
        try {
            try {
            } catch (Throwable th2) {
                wallpaperManager = wallpaperManager2;
                bitmap = null;
                wallpaperManager2 = wallpaperManager;
                if (bitmap == null) {
                }
                return blur(bitmap2);
            }
            if (wallpaperManager2.getWallpaperInfo() == null) {
                Drawable drawable = wallpaperManager2.getDrawable();
                if ((drawable instanceof BitmapDrawable) && ((BitmapDrawable) drawable).getBitmap() != null) {
                    Bitmap bitmap4 = ((BitmapDrawable) drawable).getBitmap();
                    if (bitmap4.getConfig() == Bitmap.Config.HARDWARE) {
                        bitmap4 = bitmap4.copy(Bitmap.Config.ARGB_8888, false);
                    }
                    bitmap3 = small(bitmap4, 72);
                    try {
                        wallpaperManager2.forgetLoadedWallpaper();
                    } catch (Throwable th3) {
                    }
                    bitmap = bitmap3;
                    if (bitmap == null) {
                        if (wallpaperManager2 != null) {
                            try {
                                wallpaperColors = wallpaperManager2.getWallpaperColors(1);
                            } catch (Throwable th4) {
                            }
                        }
                        bitmap2 = generated(wallpaperColors);
                    } else {
                        bitmap2 = bitmap;
                    }
                    return blur(bitmap2);
                }
            }
            return blur(bitmap2);
        } catch (Throwable th5) {
            return bitmap2;
        }
        bitmap3 = null;
        bitmap = bitmap3;
        if (bitmap == null) {
        }
    }

    private static Bitmap small(Bitmap bitmap, int i) {
        float max = i / Math.max(1, Math.min(bitmap.getWidth(), bitmap.getHeight()));
        Bitmap createScaledBitmap = Bitmap.createScaledBitmap(bitmap, Math.max(1, Math.round(bitmap.getWidth() * max)), Math.max(1, Math.round(max * bitmap.getHeight())), true);
        return createScaledBitmap.getConfig() == Bitmap.Config.ARGB_8888 ? createScaledBitmap : createScaledBitmap.copy(Bitmap.Config.ARGB_8888, false);
    }

    private static Bitmap generated(WallpaperColors wallpaperColors) {
        int i;
        int i2;
        int i3;
        int i4 = -14796150;
        int i5 = -8635667;
        if (wallpaperColors != null) {
            i4 = (-16777216) | wallpaperColors.getPrimaryColor().toArgb();
            if (wallpaperColors.getSecondaryColor() != null) {
                i5 = (-16777216) | wallpaperColors.getSecondaryColor().toArgb();
            }
            if (wallpaperColors.getTertiaryColor() != null) {
                i = (-16777216) | wallpaperColors.getTertiaryColor().toArgb();
                i2 = i5;
                i3 = i4;
                Bitmap createBitmap = Bitmap.createBitmap(72, 144, Bitmap.Config.ARGB_8888);
                Canvas canvas = new Canvas(createBitmap);
                Paint paint = new Paint(1);
                paint.setShader(new LinearGradient(0.0f, 0.0f, 72, 144, Ui.mix(i3, -16777216, 0.35f), Ui.mix(i2, -16777216, 0.45f), Shader.TileMode.CLAMP));
                canvas.drawRect(0.0f, 0.0f, 72, 144, paint);
                paint.setShader(new RadialGradient(72 * 0.85f, 144 * 0.3f, 72 * 0.7f, i, i & 16777215, Shader.TileMode.CLAMP));
                canvas.drawRect(0.0f, 0.0f, 72, 144, paint);
                paint.setShader(new RadialGradient(72 * 0.15f, 144 * 0.75f, 72 * 0.8f, i3, i3 & 16777215, Shader.TileMode.CLAMP));
                canvas.drawRect(0.0f, 0.0f, 72, 144, paint);
                return createBitmap;
            }
        }
        i = -429290;
        i2 = i5;
        i3 = i4;
        Bitmap createBitmap2 = Bitmap.createBitmap(72, 144, Bitmap.Config.ARGB_8888);
        Canvas canvas2 = new Canvas(createBitmap2);
        Paint paint2 = new Paint(1);
        paint2.setShader(new LinearGradient(0.0f, 0.0f, 72, 144, Ui.mix(i3, -16777216, 0.35f), Ui.mix(i2, -16777216, 0.45f), Shader.TileMode.CLAMP));
        canvas2.drawRect(0.0f, 0.0f, 72, 144, paint2);
        paint2.setShader(new RadialGradient(72 * 0.85f, 144 * 0.3f, 72 * 0.7f, i, i & 16777215, Shader.TileMode.CLAMP));
        canvas2.drawRect(0.0f, 0.0f, 72, 144, paint2);
        paint2.setShader(new RadialGradient(72 * 0.15f, 144 * 0.75f, 72 * 0.8f, i3, i3 & 16777215, Shader.TileMode.CLAMP));
        canvas2.drawRect(0.0f, 0.0f, 72, 144, paint2);
        return createBitmap2;
    }

    private static Bitmap blur(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[width * height];
        bitmap.getPixels(iArr, 0, width, 0, 0, width, height);
        int[] iArr2 = new int[width * height];
        int max = Math.max(2, Math.min(width, height) / 14);
        for (int i = 0; i < 3; i++) {
            boxBlur(iArr, iArr2, width, height, max, true);
            boxBlur(iArr2, iArr, width, height, max, false);
        }
        Bitmap createBitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        createBitmap.setPixels(iArr, 0, width, 0, 0, width, height);
        return createBitmap;
    }

    private static void boxBlur(int[] iArr, int[] iArr2, int i, int i2, int i3, boolean z) {
        int i4 = z ? i : i2;
        if (!z) {
            i2 = i;
        }
        int i5 = (i3 * 2) + 1;
        for (int i6 = 0; i6 < i2; i6++) {
            int i7 = 0;
            int i8 = 0;
            int i9 = 0;
            for (int i10 = -i3; i10 <= i3; i10++) {
                int i11 = iArr[index(i6, Math.max(0, Math.min(i4 - 1, i10)), i, z)];
                i7 += (i11 >> 16) & 255;
                i8 += (i11 >> 8) & 255;
                i9 += i11 & 255;
            }
            for (int i12 = 0; i12 < i4; i12++) {
                iArr2[index(i6, i12, i, z)] = (-16777216) | ((i7 / i5) << 16) | ((i8 / i5) << 8) | (i9 / i5);
                int i13 = iArr[index(i6, Math.min(i4 - 1, i12 + i3 + 1), i, z)];
                int i14 = iArr[index(i6, Math.max(0, i12 - i3), i, z)];
                i7 += ((i13 >> 16) & 255) - ((i14 >> 16) & 255);
                i8 += ((i13 >> 8) & 255) - ((i14 >> 8) & 255);
                i9 += (i13 & 255) - (i14 & 255);
            }
        }
    }

    private static int index(int i, int i2, int i3, boolean z) {
        return z ? (i * i3) + i2 : (i2 * i3) + i;
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int size = View.MeasureSpec.getSize(i);
        setMeasuredDimension(size, size);
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        this.k = Math.min(i, i2) / 354.69f;
        this.gridLeft = (i - (this.k * GRID)) / 2.0f;
        this.gridTop = (i2 - (this.k * GRID)) / 2.0f;
        mapPicture();
    }

    private void mapPicture() {
        this.toView.reset();
        if (this.picture != null && getWidth() != 0) {
            float max = Math.max(getWidth() / r0.getWidth(), getHeight() / r0.getHeight());
            this.toView.setScale(max, max);
            this.toView.postTranslate((getWidth() - (r0.getWidth() * max)) / 2.0f, (getHeight() - (r0.getHeight() * max)) / 2.0f);
        }
    }

    private RectF cell(RectF rectF, int i, int i2, int i3, int i4) {
        float f = this.gridLeft + (i * 83.42f * this.k);
        float f2 = this.gridTop + (i2 * 83.42f * this.k);
        rectF.set(f, f2, (((i3 * U) + ((i3 - 1) * GAP)) * this.k) + f, (((i4 * U) + ((i4 - 1) * GAP)) * this.k) + f2);
        return rectF;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drawBackdrop(Canvas canvas) {
        Bitmap bitmap = this.picture;
        if (bitmap != null) {
            canvas.drawBitmap(bitmap, this.toView, this.bitmapPaint);
        } else {
            canvas.drawColor(-13882310);
        }
        canvas.drawColor(1375731712);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        if (this.k > 0.0f) {
            drawBackdrop(canvas);
            cell(this.r, 0, 0, 2, 2);
            drawGlass(canvas, 0, this.r, PLATTER_R * this.k);
            int i = 0;
            while (true) {
                int i2 = i;
                if (i2 < CONN.length) {
                    float f = this.r.left + (CONN_AT[i2][0] * this.k);
                    float f2 = this.r.top + (CONN_AT[i2][1] * this.k);
                    float f3 = this.k * CONN_AT[i2][2];
                    this.fill.setColor(CONN_ON[i2] != 0 ? CONN_ON[i2] : 536870911);
                    canvas.drawCircle(f, f2, f3 / 2.0f, this.fill);
                    glyphBox(canvas, CONN[i2], CONN_SF[i2], f, f2, CONN_BOX[i2], -1);
                    i = i2 + 1;
                } else {
                    cell(this.r, 2, 0, 2, 2);
                    drawGlass(canvas, 1, this.r, PLATTER_R * this.k);
                    this.tmp.set(this.r.left + (13.5f * this.k), this.r.top + (13.5f * this.k), this.r.left + (65.5f * this.k), this.r.top + (65.5f * this.k));
                    this.fill.setColor(536870911);
                    canvas.drawPath(ContinuousCorners.path(this.path, this.tmp, 14.5f * this.k), this.fill);
                    glyphBox(canvas, "music.notes", "music.note", this.tmp.centerX(), this.tmp.centerY(), 24.0f, -2130706433);
                    this.fill.setColor(536870911);
                    canvas.drawCircle(this.r.left + (115.7f * this.k), this.r.top + (33.6f * this.k), 20.0f * this.k, this.fill);
                    glyphBox(canvas, "airplay.audio", "airplayaudio", this.r.left + (115.7f * this.k), this.r.top + (33.6f * this.k), 18.4f, -1);
                    drawLine(canvas, this.notPlaying, this.r.left + (15.5f * this.k), this.r.top + (95.0f * this.k), this.r.width() - (29.0f * this.k), 15.0f, 13.0f, false);
                    float f4 = this.r.top + (126.0f * this.k);
                    glyphBox(canvas, "backward", "backward.fill", this.r.left + (32.8f * this.k), f4, 25.6f, 1308622847);
                    glyphBox(canvas, "play", "play.fill", this.r.left + (75.0f * this.k), f4, 40.6f, -1);
                    glyphBox(canvas, "forward", "forward.fill", this.r.left + (117.2f * this.k), f4, 25.6f, 1308622847);
                    cell(this.r, 0, 2, 1, 1);
                    this.fill.setColor(-1);
                    canvas.drawCircle(this.r.centerX(), this.r.centerY(), this.r.width() / 2.0f, this.fill);
                    glyphControl(canvas, "rotation.locked", "lock.rotation", this.r.centerX(), this.r.centerY(), -51140);
                    cell(this.r, 1, 2, 1, 1);
                    drawGlass(canvas, 2, this.r, this.r.width() / 2.0f);
                    glyphControl(canvas, "flashlight", "flashlight.off.fill", this.r.centerX(), this.r.centerY(), -1);
                    cell(this.r, 0, 3, 2, 1);
                    drawGlass(canvas, 3, this.r, this.r.height() / 2.0f);
                    float height = this.r.left + (this.r.height() / 2.0f);
                    float centerY = this.r.centerY();
                    this.fill.setColor(536870911);
                    canvas.drawCircle(height, centerY, 20.04f * this.k, this.fill);
                    glyphBox(canvas, "moon", "moon.fill", height, centerY, 20.0f, -1);
                    float f5 = this.r.left + (63.0f * this.k);
                    Glyphs.chevronUpDown(canvas, drawLine(canvas, this.focus, f5, centerY, (this.r.right - f5) - (23.7f * this.k), 13.69f, 10.0f, true) + f5 + (10.2f * this.k), centerY, this.k, -1845493761);
                    drawSlider(canvas, 4, cell(this.r, 2, 2, 1, 2), 0.58f, "sun.max", "sun.max.fill", 28.2f, -14335);
                    drawSlider(canvas, 5, cell(this.r, 3, 2, 1, 2), 0.42f, "speaker.wave.2", "speaker.wave.2.fill", 35.5f, -16727833);
                    return;
                }
            }
        }
    }

    private void drawGlass(Canvas canvas, int i, RectF rectF, float f) {
        GlassPaint glassPaint = this.glass[Math.min(i, this.glass.length - 1)];
        glassPaint.surface = 536870911;
        glassPaint.blur = 0.0f;
        glassPaint.saturation = 1.2f;
        glassPaint.lensHeight = Math.min(f, 14.0f * this.k);
        glassPaint.lensAmount = 22.0f * this.k;
        glassPaint.dispersion = false;
        glassPaint.rimAlpha = 1.0f;
        glassPaint.innerRadius = 0.0f;
        glassPaint.innerOffset = 0.0f;
        glassPaint.innerAlpha = 0.0f;
        glassPaint.shadowRadius = 0.0f;
        glassPaint.shadowAlpha = 0.0f;
        glassPaint.pressAlpha = 0.0f;
        if (GlassPaint.live() && canvas.isHardwareAccelerated()) {
            glassPaint.draw(canvas, rectF, f, this.backdrop);
            return;
        }
        this.fill.setColor(872415231);
        canvas.drawRoundRect(rectF, f, f, this.fill);
        this.fill.setStyle(Paint.Style.STROKE);
        this.fill.setStrokeWidth(Math.max(1.0f, this.ui.dp(0.6f)));
        this.fill.setColor(1509949439);
        this.tmp.set(rectF);
        this.tmp.inset(this.fill.getStrokeWidth() / 2.0f, this.fill.getStrokeWidth() / 2.0f);
        canvas.drawRoundRect(this.tmp, f, f, this.fill);
        this.fill.setStyle(Paint.Style.FILL);
    }

    private void drawSlider(Canvas canvas, int i, RectF rectF, float f, String str, String str2, float f2, int i2) {
        float width = rectF.width() / 2.0f;
        drawGlass(canvas, i, rectF, width);
        canvas.save();
        this.path.reset();
        this.path.addRoundRect(rectF, width, width, Path.Direction.CW);
        canvas.clipPath(this.path);
        this.fill.setColor(-395272);
        canvas.drawRect(rectF.left, rectF.bottom - (rectF.height() * f), rectF.right, rectF.bottom, this.fill);
        canvas.restore();
        glyphBox(canvas, str, str2, rectF.centerX(), rectF.bottom - (33.75f * this.k), f2, i2);
    }

    private float drawLine(Canvas canvas, String str, float f, float f2, float f3, float f4, float f5, boolean z) {
        if (str == null || str.isEmpty()) {
            return 0.0f;
        }
        this.text.setTypeface(this.sfText != null ? this.sfText : this.ui.semibold);
        this.text.setColor(-1);
        this.text.setTextSize(this.k * f4);
        while (this.text.measureText(str) > f3 && f4 > f5) {
            f4 -= 0.5f;
            this.text.setTextSize(this.k * f4);
        }
        float measureText = this.text.measureText(str);
        float f6 = (measureText <= f3 || measureText <= 0.0f) ? 1.0f : f3 / measureText;
        if (z) {
            Paint.FontMetrics fontMetrics = this.text.getFontMetrics();
            f2 -= (fontMetrics.descent + fontMetrics.ascent) / 2.0f;
        }
        canvas.save();
        canvas.scale(f6, 1.0f, f, f2);
        canvas.drawText(str, f, f2, this.text);
        canvas.restore();
        return f6 * measureText;
    }

    private boolean hasSf(String str) {
        if (this.sfSymbols == null || str == null) {
            return false;
        }
        Boolean bool = this.sfHas.get(str);
        if (bool == null) {
            int code = Symbols.code(str);
            bool = false;
            if (code != 0) {
                try {
                    this.sf.setTypeface(this.sfSymbols);
                    bool = Boolean.valueOf(this.sf.hasGlyph(new String(Character.toChars(code))));
                } catch (Throwable th) {
                    bool = false;
                }
            }
            this.sfHas.put(str, bool);
        }
        return bool.booleanValue();
    }

    private void drawSf(Canvas canvas, String str, float f, float f2, float f3, boolean z, int i) {
        String str2 = new String(Character.toChars(Symbols.code(str)));
        this.sf.setTypeface(this.sfSymbols);
        this.sf.setColor(i);
        this.sf.setTextSize(100.0f);
        this.sf.getTextBounds(str2, 0, str2.length(), this.bounds);
        float max = Math.max(1.0f, this.bounds.width());
        float max2 = Math.max(1.0f, this.bounds.height());
        this.sf.setTextSize(z ? Glyphs.controlScale(max, max2) * 100.0f * this.k : (100.0f * f3) / Math.max(max, max2));
        this.sf.getTextBounds(str2, 0, str2.length(), this.bounds);
        canvas.drawText(str2, f - ((this.bounds.left + this.bounds.right) / 2.0f), f2 - ((this.bounds.top + this.bounds.bottom) / 2.0f), this.sf);
    }

    private void glyphBox(Canvas canvas, String str, String str2, float f, float f2, float f3, int i) {
        try {
            if (hasSf(str2)) {
                drawSf(canvas, str2, f, f2, this.k * f3 * 0.8f, false, i);
            } else {
                Glyphs.drawPt(canvas, str, f, f2, this.k, f3, i);
            }
        } catch (Throwable th) {
        }
    }

    private void glyphControl(Canvas canvas, String str, String str2, float f, float f2, int i) {
        try {
            if (hasSf(str2)) {
                drawSf(canvas, str2, f, f2, 0.0f, true, i);
            } else {
                Glyphs.drawControl(canvas, str, f, f2, this.k, i);
            }
        } catch (Throwable th) {
        }
    }
}
