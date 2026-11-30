package dev.flexy.controlcenter;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.database.ContentObserver;
import android.database.Cursor;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.ParcelFileDescriptor;
import android.os.SystemClock;
import dev.flexy.controlcenter.Glyphs;
import java.util.HashMap;
import java.util.Map;

/* loaded from: classes.dex */
final class Symbols {
    private static final Map<String, String> ALIAS;
    private static final Rect BOUNDS;
    private static final Map<String, String> CHARS;
    private static final Map<String, Integer> CODES = new HashMap();
    static final float DISPLAY_FROM = 20.0f;
    private static final Map<String, float[]> FIT;
    private static final Map<String, float[]> INK;
    private static final String KEEP = "controlcenter_settings";
    private static final String KEEP_APPS = "apps";
    private static final String KEEP_BACKDROP = "backdrop";
    private static final String KEEP_LANG = "lang";
    private static final String KEEP_MOTION = "ios_motion";
    private static final String KEEP_REFRACT = "glass_refract";
    private static final RectF LAST_INK;
    private static final int[] OPSZ;
    private static final Paint PAINT;
    private static final int[] WEIGHTS;
    private static Context app;
    private static volatile Typeface font;
    private static Typeface inkFont;
    private static String keptApps;
    private static int keptBackdrop;
    private static int keptLang;
    private static int keptMotion;
    private static int keptRefract;
    private static float lastSize;
    private static long loadedTime;
    private static boolean read;
    private static boolean restored;
    private static long retryAt;
    private static boolean retrying;
    private static volatile Typeface text;
    private static volatile Typeface[] texts;
    private static boolean watching;

    static {
        CODES.put("airplane", 1049683);
        CODES.put("wifi", 1050183);
        CODES.put("cellularbars", 1051495);
        CODES.put("personalhotspot", 1049188);
        CODES.put("network", 1050886);
        CODES.put("lock.rotation", 1049689);
        CODES.put("bell.fill", 1049306);
        CODES.put("bell.slash.fill", 1049310);
        CODES.put("moon.fill", 1049018);
        CODES.put("moon.stars.fill", 1049025);
        CODES.put("flashlight.on.fill", 1050507);
        CODES.put("flashlight.off.fill", 1050444);
        CODES.put("timer", 1049649);
        CODES.put("camera.fill", 1049375);
        CODES.put("video.fill", 1049418);
        CODES.put("f.cursive.circle", 1050471);
        CODES.put("person.crop.square", 1049209);
        CODES.put("person.crop.circle", 1049197);
        CODES.put("person.fill", 1049194);
        CODES.put("rectangle.on.rectangle", 1049575);
        CODES.put("qrcode.viewfinder", 1049531);
        CODES.put("sun.max.fill", 1049006);
        CODES.put("sun.min.fill", 1049004);
        CODES.put("speaker.wave.2.fill", 1049255);
        CODES.put("speaker.wave.3.fill", 1049257);
        CODES.put("play.fill", 1049220);
        CODES.put("pause.fill", 1049222);
        CODES.put("forward.fill", 1049228);
        CODES.put("backward.fill", 1049226);
        CODES.put("airplayaudio", 1049698);
        CODES.put("plus", 1048956);
        CODES.put("minus", 1048957);
        CODES.put("power", 1049000);
        CODES.put("heart.fill", 1049269);
        CODES.put("music.note", 1049706);
        CODES.put("antenna.radiowaves.left.and.right", 1049984);
        CODES.put("dot.radiowaves.left.and.right", 1049369);
        CODES.put("checkmark", 1048965);
        CODES.put("chevron.right", 1048970);
        CODES.put("chevron.up.chevron.down", 1048975);
        CODES.put("magnifyingglass", 1049259);
        CODES.put("circle.lefthalf.filled", 1048578);
        CODES.put("bed.double.fill", 1050218);
        CODES.put("briefcase.fill", 1049501);
        CODES.put("lock.open.rotation", 1049690);
        CODES.put("wifi.slash", 1050184);
        CODES.put("circle.righthalf.filled", 1048579);
        CODES.put("record.circle", 1050777);
        CODES.put("record.circle.fill", 1050778);
        CODES.put("location.fill", 1049298);
        CODES.put("location.slash.fill", 1050157);
        CODES.put("mic.fill", 1049265);
        CODES.put("mic.slash.fill", 1049267);
        CODES.put("airplayvideo", 1049697);
        CODES.put("hearingdevice.ear", 1051283);
        ALIAS = new HashMap();
        CHARS = new HashMap();
        ALIAS.put("airplane", "airplane");
        ALIAS.put("wifi", "wifi");
        ALIAS.put("cellular", "cellularbars");
        ALIAS.put("hotspot", "personalhotspot");
        ALIAS.put("vpn", "network");
        ALIAS.put("rotation", "lock.open.rotation");
        ALIAS.put("bell", "bell.fill");
        ALIAS.put("bell.slash", "bell.slash.fill");
        ALIAS.put("moon", "moon.fill");
        ALIAS.put("flashlight", "flashlight.off.fill");
        ALIAS.put("flashlight.on", "flashlight.on.fill");
        ALIAS.put("timer", "timer");
        ALIAS.put("camera", "camera.fill");
        ALIAS.put("mirroring", "rectangle.on.rectangle");
        ALIAS.put("scanner", "qrcode.viewfinder");
        ALIAS.put("sun", "sun.max.fill");
        ALIAS.put("speaker", "speaker.wave.2.fill");
        ALIAS.put("play", "play.fill");
        ALIAS.put("pause", "pause.fill");
        ALIAS.put("next", "forward.fill");
        ALIAS.put("previous", "backward.fill");
        ALIAS.put("airplay", "airplayaudio");
        ALIAS.put("plus", "plus");
        ALIAS.put("power", "power");
        ALIAS.put("heart", "heart.fill");
        ALIAS.put("music", "music.note");
        ALIAS.put("antenna", "antenna.radiowaves.left.and.right");
        ALIAS.put("rotation.locked", "lock.rotation");
        ALIAS.put("qrcode", "qrcode.viewfinder");
        ALIAS.put("backward", "backward.fill");
        ALIAS.put("forward", "forward.fill");
        ALIAS.put("speaker.wave.2", "speaker.wave.2.fill");
        ALIAS.put("speaker.wave.3", "speaker.wave.3.fill");
        ALIAS.put("sun.min", "sun.min.fill");
        ALIAS.put("sun.mid", "sun.max.fill");
        ALIAS.put("sun.max", "sun.max.fill");
        ALIAS.put("music.notes", "music.note");
        ALIAS.put("music.note", "music.note");
        ALIAS.put("airplay.audio", "airplayaudio");
        ALIAS.put("chevron.updown", "chevron.up.chevron.down");
        ALIAS.put("checkmark", "checkmark");
        ALIAS.put("chevron.right", "chevron.right");
        ALIAS.put("minus", "minus");
        ALIAS.put("selfie", "person.crop.square");
        ALIAS.put("f.circle", "f.cursive.circle");
        ALIAS.put("portrait", "f.cursive.circle");
        ALIAS.put("bed", "bed.double.fill");
        ALIAS.put("work", "briefcase.fill");
        ALIAS.put("person", "person.fill");
        ALIAS.put("search", "magnifyingglass");
        ALIAS.put("darkmode", "circle.righthalf.filled");
        ALIAS.put("camera.fill", "camera.fill");
        ALIAS.put("rotation.open", "lock.open.rotation");
        ALIAS.put("wifi.slash", "wifi.slash");
        ALIAS.put("record", "record.circle");
        ALIAS.put("record.on", "record.circle");
        ALIAS.put("location", "location.fill");
        ALIAS.put("location.slash", "location.slash.fill");
        ALIAS.put("mic", "mic.fill");
        ALIAS.put("mic.slash", "mic.slash.fill");
        ALIAS.put("cast", "airplayvideo");
        ALIAS.put("airplay.video", "airplayvideo");
        ALIAS.put("hearing", "hearingdevice.ear");
        ALIAS.put("focus", "moon.fill");
        FIT = new HashMap();
        fit("airplane", 26.0f, 23.0f, 20.6f);
        fit("wifi", 24.0f, 22.6f, 16.7f);
        fit("wifi.slash", 24.0f, 22.6f, 18.7f);
        fit("cellular", 21.0f, 14.6f, 9.6f);
        fit("hotspot", 14.0f, 14.3f, 9.6f);
        fit("vpn", 15.0f, 10.9f, 14.0f);
        fit("play", 40.6f, DISPLAY_FROM, 22.1f);
        fit("pause", 35.0f, 16.3f, 20.8f);
        fit("backward", 25.6f, 22.3f, 12.5f);
        fit("forward", 25.6f, 22.3f, 12.5f);
        fit("airplay.audio", 18.4f, 17.0f, 16.8f);
        fit("flashlight", 33.0f, 12.8f, 29.5f);
        fit("flashlight.on", 33.0f, 12.8f, 29.5f);
        fit("timer", 40.7f, 35.2f, 35.2f);
        fit("camera", 37.0f, 33.3f, 26.6f);
        fit("mirroring", 37.7f, 33.4f, 28.2f);
        fit("qrcode", 36.0f, 31.4f, 31.2f);
        fit("scanner", 36.0f, 31.4f, 31.2f);
        fit("rotation", 39.5f, 36.4f, 32.6f);
        fit("rotation.locked", 39.5f, 36.4f, 32.6f);
        fit("bell", 36.0f, 25.8f, 29.0f);
        fit("bell.slash", 36.0f, 26.7f, 28.6f);
        fit("darkmode", 36.0f, 32.6f, 32.6f);
        fit("rotation.open", 39.5f, 36.4f, 32.6f);
        fit("sun", 28.2f, 25.6f, 25.5f);
        fit("sun.max", 28.2f, 25.6f, 25.5f);
        fit("sun.mid", 28.2f, 25.6f, 25.5f);
        fit("sun.min", 28.2f, 23.2f, 23.1f);
        fit("speaker", 35.5f, 29.6f, 22.1f);
        fit("speaker.wave.2", 35.5f, 29.6f, 22.1f);
        fit("speaker.wave.3", 35.5f, 35.2f, 24.9f);
        fit("plus", 19.2f, 12.3f, 12.3f);
        fit("power", 19.1f, 15.0f, 15.7f);
        fit("heart", 17.8f, 15.7f, 14.6f);
        fit("music", 17.0f, 13.3f, 16.3f);
        fit("music.notes", 17.0f, 13.3f, 16.3f);
        fit("antenna", 17.0f, 17.1f, 14.3f);
        INK = new HashMap();
        WEIGHTS = new int[]{400, 510, 590, 700};
        OPSZ = new int[]{17, 28};
        loadedTime = -1L;
        PAINT = new Paint(1);
        BOUNDS = new Rect();
        LAST_INK = new RectF();
        keptBackdrop = -1;
        keptLang = -1;
        keptMotion = -1;
        keptRefract = -1;
    }

    private static void fit(String str, float f, float f2, float f3) {
        FIT.put(str, new float[]{f2 / f, f3 / f});
    }

    private Symbols() {
    }

    static void add(String str, String str2, int i) {
        if (str != null && str2 != null && i != 0) {
            CODES.put(str2, Integer.valueOf(i));
            ALIAS.put(str, str2);
            CHARS.remove(str);
        }
    }

    static int code(String str) {
        Integer num = CODES.get(str);
        if (num != null) {
            return num.intValue();
        }
        return 0;
    }

    static Typeface text() {
        return text;
    }

    static Typeface text(int i) {
        return text(i, 17.0f);
    }

    static Typeface text(int i, float f) {
        Typeface[] typefaceArr = texts;
        if (typefaceArr == null) {
            return null;
        }
        int i2 = 0;
        for (int i3 = 1; i3 < WEIGHTS.length; i3++) {
            if (Math.abs(WEIGHTS[i3] - i) < Math.abs(WEIGHTS[i2] - i)) {
                i2 = i3;
            }
        }
        int length = (OPSZ.length * i2) + (f >= DISPLAY_FROM ? OPSZ.length - 1 : 0);
        return (length >= typefaceArr.length || typefaceArr[length] == null) ? text : typefaceArr[length];
    }

    static void install(final Context context) {
        app = context.getApplicationContext() != null ? context.getApplicationContext() : context;
        restore(context);
        load(context);
        if (!watching) {
            watching = true;
            try {
                context.getContentResolver().registerContentObserver(SettingsProvider.URI, true, new ContentObserver(Controls.handler()) { // from class: dev.flexy.controlcenter.Symbols.1
                    @Override // android.database.ContentObserver
                    public void onChange(boolean z) {
                        try {
                            Symbols.load(context);
                            ControlCenter.refreshAll();
                        } catch (Throwable th) {
                            XLog.e("symbols reload", th);
                        }
                    }
                });
            } catch (Throwable th) {
                XLog.e("symbols observer", th);
            }
            try {
                app.registerReceiver(new BroadcastReceiver() { // from class: dev.flexy.controlcenter.Symbols.2
                    @Override // android.content.BroadcastReceiver
                    public void onReceive(Context context2, Intent intent) {
                        long unused = Symbols.retryAt = 0L;
                        Symbols.retry();
                    }
                }, new IntentFilter("android.intent.action.USER_UNLOCKED"), 4);
            } catch (Throwable th2) {
                XLog.e("symbols unlock receiver", th2);
            }
        }
    }

    private static SharedPreferences keep(Context context) {
        if (context.getApplicationContext() != null) {
            context = context.getApplicationContext();
        }
        return context.createDeviceProtectedStorageContext().getSharedPreferences(KEEP, 0);
    }

    private static void restore(Context context) {
        if (!restored) {
            restored = true;
            try {
                SharedPreferences keep = keep(context);
                keptBackdrop = keep.getInt(KEEP_BACKDROP, -1);
                keptLang = keep.getInt(KEEP_LANG, -1);
                keptApps = keep.getString(KEEP_APPS, null);
                keptMotion = keep.getInt(KEEP_MOTION, -1);
                keptRefract = keep.getInt(KEEP_REFRACT, -1);
                Row row = new Row();
                row.backdrop = keptBackdrop;
                row.lang = keptLang;
                row.apps = keptApps;
                row.motion = keptMotion;
                row.refract = keptRefract;
                settings(row);
            } catch (Throwable th) {
                XLog.e("settings kept", th);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Row {
        String apps;
        int backdrop;
        int lang;
        int motion;
        int refract;
        long time;

        private Row() {
            this.lang = -1;
            this.backdrop = -1;
            this.motion = -1;
            this.refract = -1;
        }
    }

    private static Row query(Context context) {
        try {
            Cursor query = context.getContentResolver().query(SettingsProvider.URI, null, null, null, null);
            if (query != null) {
                try {
                    if (query.moveToFirst()) {
                        Row row = new Row();
                        int columnIndex = query.getColumnIndex(KEEP_BACKDROP);
                        row.backdrop = columnIndex >= 0 ? query.getInt(columnIndex) : 0;
                        row.time = query.getLong(0);
                        int columnIndex2 = query.getColumnIndex(KEEP_LANG);
                        row.lang = columnIndex2 >= 0 ? query.getInt(columnIndex2) : 0;
                        int columnIndex3 = query.getColumnIndex(KEEP_APPS);
                        row.apps = (columnIndex3 < 0 || query.isNull(columnIndex3)) ? "" : query.getString(columnIndex3);
                        int columnIndex4 = query.getColumnIndex(KEEP_MOTION);
                        row.motion = columnIndex4 >= 0 ? query.getInt(columnIndex4) != 0 ? 1 : 0 : 1;
                        int columnIndex5 = query.getColumnIndex(KEEP_REFRACT);
                        row.refract = columnIndex5 >= 0 ? query.getInt(columnIndex5) != 0 ? 1 : 0 : 0;
                        if (query != null) {
                            query.close();
                            return row;
                        }
                        return row;
                    }
                } finally {
                }
            }
            if (query != null) {
                query.close();
            }
        } catch (Throwable th) {
            XLog.e("symbols query", th);
        }
        return null;
    }

    private static void settings(Row row) {
        if (row.lang >= 0) {
            try {
                Lang.setPref(row.lang);
            } catch (Throwable th) {
                XLog.e("language setting", th);
            }
        }
        if (row.apps != null) {
            try {
                CtlApps.set(row.apps);
            } catch (Throwable th2) {
                XLog.e("ctl apps setting", th2);
            }
        }
        if (row.backdrop >= 0) {
            try {
                SystemBlur.setUserLegacy(row.backdrop == 1);
            } catch (Throwable th3) {
                XLog.e("backdrop setting", th3);
            }
        }
        if (row.motion >= 0) {
            try {
                CCView.setIosMotion(row.motion != 0);
            } catch (Throwable th4) {
                XLog.e("motion setting", th4);
            }
        }
        if (row.refract >= 0) {
            try {
                CCView.setEdgeRefract(row.refract != 0);
            } catch (Throwable th5) {
                XLog.e("refraction setting", th5);
            }
        }
    }

    private static void keep(Context context, Row row) {
        if (!(row.backdrop == keptBackdrop && row.lang == keptLang && row.motion == keptMotion && row.refract == keptRefract && (row.apps != null ? row.apps.equals(keptApps) : keptApps == null))) {
            keptBackdrop = row.backdrop;
            keptLang = row.lang;
            keptApps = row.apps;
            keptMotion = row.motion;
            keptRefract = row.refract;
            try {
                keep(context).edit().putInt(KEEP_BACKDROP, row.backdrop).putInt(KEEP_LANG, row.lang).putString(KEEP_APPS, row.apps).putInt(KEEP_MOTION, row.motion).putInt(KEEP_REFRACT, row.refract).apply();
            } catch (Throwable th) {
                XLog.e("settings keep", th);
            }
        }
    }

    static void retry() {
        try {
            Context context = app;
            if (!read && !retrying && context != null) {
                long uptimeMillis = SystemClock.uptimeMillis();
                if (uptimeMillis >= retryAt) {
                    retryAt = uptimeMillis + 30000;
                    retrying = true;
                    Controls.background().post(Symbols$$Lambda$1.lambdaFactory$(context));
                }
            }
        } catch (Throwable th) {
            retrying = false;
            XLog.e("symbols retry", th);
        }
    }

    static /* synthetic */ void lambda$retry$0(Row row, Context context) {
        retrying = false;
        if (row != null && !read) {
            try {
                apply(context, row);
                ControlCenter.refreshAll();
            } catch (Throwable th) {
                XLog.e("symbols retry", th);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void load(Context context) {
        Row query = query(context);
        if (query != null) {
            apply(context, query);
        }
    }

    private static void apply(Context context, Row row) {
        read = true;
        settings(row);
        keep(context, row);
        long j = row.time;
        if (j != loadedTime) {
            loadedTime = j;
            if (j == 0) {
                font = null;
                text = null;
                texts = null;
                Style.fontsChanged();
                XLog.i("no SF Pro chosen: the module's own glyphs");
                return;
            }
            try {
                ParcelFileDescriptor openFileDescriptor = context.getContentResolver().openFileDescriptor(SettingsProvider.FONT_URI, "r");
                if (openFileDescriptor != null) {
                    try {
                        Typeface build = new Typeface.Builder(openFileDescriptor.getFileDescriptor()).setFontVariationSettings("'wght' 590").build();
                        PAINT.setTypeface(build);
                        boolean z = build != null && PAINT.hasGlyph(new String(Character.toChars(code("airplane"))));
                        Typeface[] typefaceArr = new Typeface[WEIGHTS.length * OPSZ.length];
                        for (int i = 0; i < WEIGHTS.length; i++) {
                            for (int i2 = 0; i2 < OPSZ.length; i2++) {
                                try {
                                    typefaceArr[(OPSZ.length * i) + i2] = new Typeface.Builder(openFileDescriptor.getFileDescriptor()).setFontVariationSettings("'wght' " + WEIGHTS[i] + ", 'opsz' " + OPSZ[i2]).build();
                                } catch (Throwable th) {
                                    typefaceArr[(OPSZ.length * i) + i2] = null;
                                }
                            }
                        }
                        font = z ? build : null;
                        text = build;
                        texts = typefaceArr;
                        Style.fontsChanged();
                        XLog.i("SF Pro loaded: symbols " + z);
                        if (openFileDescriptor != null) {
                            openFileDescriptor.close();
                            return;
                        }
                        return;
                    } finally {
                    }
                }
                if (openFileDescriptor != null) {
                    openFileDescriptor.close();
                }
            } catch (Throwable th2) {
                font = null;
                text = null;
                texts = null;
                Style.fontsChanged();
                XLog.e("SF Pro", th2);
            }
        }
    }

    static boolean draw(Canvas canvas, String str, float f, float f2, float f3, int i) {
        Typeface typeface = font;
        if (typeface == null) {
            return false;
        }
        String chars = chars(str);
        if (chars.isEmpty()) {
            return false;
        }
        drawAt(canvas, chars, typeface, f, f2, f3 * 0.92f, i);
        return true;
    }

    static boolean drawFit(Canvas canvas, String str, float f, float f2, float f3, int i) {
        float[] fArr = FIT.get(str);
        if (fArr == null) {
            return draw(canvas, str, f, f2, f3, i);
        }
        Typeface typeface = font;
        if (typeface == null) {
            return false;
        }
        String chars = chars(str);
        if (chars.isEmpty()) {
            return false;
        }
        float[] ink = ink(str, chars, typeface);
        if (ink == null) {
            return draw(canvas, str, f, f2, f3, i);
        }
        drawAt(canvas, chars, typeface, f, f2, f3 * Math.min(fArr[0] / ink[0], fArr[1] / ink[1]), i);
        return true;
    }

    static boolean drawControl(Canvas canvas, String str, float f, float f2, float f3, int i) {
        Typeface typeface = font;
        if (typeface == null || f3 <= 0.0f) {
            return false;
        }
        String chars = chars(str);
        if (chars.isEmpty()) {
            return false;
        }
        float[] ink = ink(str, chars, typeface);
        if (ink == null) {
            return draw(canvas, str, f, f2, 36.0f * f3, i);
        }
        float[] controlInk = Glyphs.controlInk(str);
        float fitScale = controlInk != null ? Glyphs.fitScale(controlInk[0], controlInk[1], ink[0], ink[1]) : Glyphs.controlScale(ink[0], ink[1]);
        Glyphs.Layer sfLayer = Glyphs.sfLayer(str);
        if (sfLayer == null) {
            drawAt(canvas, chars, typeface, f, f2, fitScale * f3, i);
            return true;
        }
        PAINT.setTypeface(typeface);
        PAINT.setTextSize(fitScale * f3);
        PAINT.getTextBounds(chars, 0, chars.length(), BOUNDS);
        float measureText = f - (PAINT.measureText(chars) / 2.0f);
        float f4 = f2 - ((BOUNDS.top + BOUNDS.bottom) / 2.0f);
        LAST_INK.set(BOUNDS.left + measureText, BOUNDS.top + f4, BOUNDS.right + measureText, BOUNDS.bottom + f4);
        lastSize = fitScale * f3;
        int i2 = 0;
        while (true) {
            int i3 = i2;
            if (i3 < 2) {
                boolean z = i3 == 1;
                int clipLayer = Glyphs.clipLayer(canvas, sfLayer, LAST_INK, z);
                PAINT.setColor(z ? i : Style.alpha(i, 0.45f));
                canvas.drawText(chars, measureText, f4, PAINT);
                canvas.restoreToCount(clipLayer);
                i2 = i3 + 1;
            } else {
                return true;
            }
        }
    }

    static boolean drawInk(Canvas canvas, String str, float f, float f2, float f3, float f4, int i) {
        float[] ink;
        Typeface typeface = font;
        if (typeface == null || f3 <= 0.0f || f4 <= 0.0f) {
            return false;
        }
        String chars = chars(str);
        if (chars.isEmpty() || (ink = ink(str, chars, typeface)) == null) {
            return false;
        }
        drawAt(canvas, chars, typeface, f, f2, Math.min(f3 / ink[0], f4 / ink[1]), i);
        return true;
    }

    static boolean has(String str) {
        return (font == null || str == null || chars(str).isEmpty()) ? false : true;
    }

    static float lastInk(RectF rectF) {
        rectF.set(LAST_INK);
        return lastSize;
    }

    private static String chars(String str) {
        String str2 = CHARS.get(str);
        if (str2 == null) {
            String str3 = ALIAS.get(str);
            int code = str3 != null ? code(str3) : 0;
            str2 = code == 0 ? "" : new String(Character.toChars(code));
            CHARS.put(str, str2);
        }
        return str2;
    }

    private static float[] ink(String str, String str2, Typeface typeface) {
        if (inkFont != typeface) {
            INK.clear();
            inkFont = typeface;
        }
        float[] fArr = INK.get(str);
        if (fArr == null) {
            PAINT.setTypeface(typeface);
            PAINT.setTextSize(200.0f);
            PAINT.getTextBounds(str2, 0, str2.length(), BOUNDS);
            fArr = new float[]{BOUNDS.width() / 200.0f, BOUNDS.height() / 200.0f};
            INK.put(str, fArr);
        }
        if (fArr[0] <= 0.01f || fArr[1] <= 0.01f) {
            return null;
        }
        return fArr;
    }

    private static void drawAt(Canvas canvas, String str, Typeface typeface, float f, float f2, float f3, int i) {
        PAINT.setTypeface(typeface);
        PAINT.setColor(i);
        PAINT.setTextSize(f3);
        PAINT.getTextBounds(str, 0, str.length(), BOUNDS);
        float measureText = f - (PAINT.measureText(str) / 2.0f);
        float f4 = f2 - ((BOUNDS.top + BOUNDS.bottom) / 2.0f);
        canvas.drawText(str, measureText, f4, PAINT);
        LAST_INK.set(BOUNDS.left + measureText, BOUNDS.top + f4, measureText + BOUNDS.right, f4 + BOUNDS.bottom);
        lastSize = f3;
    }
}
