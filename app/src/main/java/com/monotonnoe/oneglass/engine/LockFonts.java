package com.monotonnoe.oneglass.engine;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.database.Cursor;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.fonts.Font;
import android.graphics.fonts.FontFamily;
import android.graphics.fonts.FontStyle;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.ParcelFileDescriptor;
import android.os.UserManager;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.nio.MappedByteBuffer;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;

final class LockFonts {
    static final String ACTION_FONTS = "com.monotonnoe.oneglass.engine.LOCK_FONTS";
    static final String ACTION_SYMBOLS = "com.monotonnoe.oneglass.engine.LOCK_SYMBOLS";
    static final String EXTRA_LEFT = "left";
    static final String EXTRA_RIGHT = "right";
    static final int OPTICAL_SIZE = 17;
    static final String SYMBOLS = "symbols";
    static final int SYMBOLS_WEIGHT = 500;
    static final String TEXT = "text";
    static final int TEXT_WEIGHT = 400;
    static final String TITLE = "title";
    static final int TITLE_WEIGHT = 590;
    static final float TRACKING = -0.0156f;
    private static final Typeface[] checked = new Typeface[3];
    private static Typeface chosen;
    private static boolean chosenChecked;
    private static boolean started;
    private static volatile Typeface symbols;
    private static volatile Typeface text;
    private static volatile Typeface title;

    private LockFonts() {
    }

    static Typeface title() {
        return title;
    }

    static Typeface text() {
        return text;
    }

    static synchronized Typeface symbols() {
        Typeface typeface;
        Typeface typeface2 = null;
        int i = 0;
        synchronized (LockFonts.class) {
            Typeface typeface3 = symbols;
            Typeface typeface4 = text;
            Typeface typeface5 = title;
            if (typeface3 == checked[0] && typeface4 == checked[1] && typeface5 == checked[2] && chosenChecked) {
                typeface = chosen;
            } else {
                checked[0] = typeface3;
                checked[1] = typeface4;
                checked[2] = typeface5;
                chosenChecked = true;
                chosen = null;
                Typeface[] typefaceArr = {typeface3, typeface4, typeface5};
                int length = typefaceArr.length;
                while (true) {
                    if (i >= length) {
                        break;
                    }
                    Typeface typeface6 = typefaceArr[i];
                    if (typeface6 != null) {
                        if (typeface2 == null) {
                            typeface2 = typeface6;
                        }
                        if (hasSymbols(typeface6)) {
                            chosen = typeface6;
                            break;
                        }
                    }
                    i++;
                }
                if (chosen == null) {
                    chosen = typeface2;
                }
                typeface = chosen;
            }
        }
        return typeface;
    }

    static boolean hasSymbols(Typeface typeface) {
        if (typeface == null) {
            return false;
        }
        try {
            Paint paint = new Paint();
            paint.setTypeface(typeface);
            return paint.hasGlyph(LockSymbols.chars(0));
        } catch (Throwable th) {
            return false;
        }
    }

    static void start(Context context) {
        if (!started) {
            started = true;
            final Context applicationContext = context.getApplicationContext() != null ? context.getApplicationContext() : context;
            applicationContext.registerReceiver(new BroadcastReceiver() { // from class: com.monotonnoe.oneglass.engine.LockFonts.1
                @Override // android.content.BroadcastReceiver
                public void onReceive(Context context2, Intent intent) {
                    LockFonts.load(applicationContext);
                }
            }, new IntentFilter(ACTION_FONTS), 2);
            applicationContext.registerReceiver(new BroadcastReceiver() { // from class: com.monotonnoe.oneglass.engine.LockFonts.2
                @Override // android.content.BroadcastReceiver
                public void onReceive(Context context2, Intent intent) {
                    LockButtons.setSymbols(intent.getIntExtra(LockFonts.EXTRA_LEFT, 0), intent.getIntExtra(LockFonts.EXTRA_RIGHT, 0));
                }
            }, new IntentFilter(ACTION_SYMBOLS), 2);
            try {
                UserManager userManager = (UserManager) applicationContext.getSystemService(UserManager.class);
                if (userManager != null && !userManager.isUserUnlocked()) {
                    BroadcastReceiver broadcastReceiver = new BroadcastReceiver() { // from class: com.monotonnoe.oneglass.engine.LockFonts.3
                        private boolean done;

                        @Override // android.content.BroadcastReceiver
                        public void onReceive(Context context2, Intent intent) {
                            if (!this.done) {
                                this.done = true;
                                try {
                                    applicationContext.unregisterReceiver(this);
                                } catch (Throwable th) {
                                }
                                XLog.i("lock notifications: user unlocked, fonts read again");
                                LockFonts.load(applicationContext);
                            }
                        }
                    };
                    applicationContext.registerReceiver(broadcastReceiver, new IntentFilter("android.intent.action.USER_UNLOCKED"), null, new Handler(Looper.getMainLooper()), 4);
                    if (userManager.isUserUnlocked()) {
                        broadcastReceiver.onReceive(applicationContext, null);
                    }
                }
            } catch (Throwable th) {
                XLog.e("lock notifications: unlock listener", th);
            }
            load(applicationContext);
        }
    }

    private static void load(Context c) {
        new Thread(() -> {
            Typeface t = read(c, TITLE, TITLE_WEIGHT);
            Typeface x = read(c, TEXT, TEXT_WEIGHT);
            // One file for both: a variable font at the other weight too.
            if (t == null && x != null) t = read(c, TEXT, TITLE_WEIGHT);
            if (x == null && t != null) x = read(c, TITLE, TEXT_WEIGHT);
            title = t;
            text = x;
            XLog.i("lock notifications: fonts, title " + describe(c, TITLE, t)
                    + ", text " + describe(c, TEXT, x));
            new android.os.Handler(android.os.Looper.getMainLooper())
                    .post(LockNotifications::refreshAll);
        }, "BlurIconsFonts").start();
    }

    static /* synthetic */ void lam$load$1(Context context) {
        Typeface read = read(context, TITLE, TITLE_WEIGHT);
        Typeface read2 = read(context, TEXT, TEXT_WEIGHT);
        if (read == null && read2 != null) {
            read = read(context, TEXT, TITLE_WEIGHT);
        }
        if (read2 == null && read != null) {
            read2 = read(context, TITLE, TEXT_WEIGHT);
        }
        title = read;
        text = read2;
        symbols = read(context, SYMBOLS, SYMBOLS_WEIGHT);
        readSymbolSettings(context);
        XLog.i("lock notifications: fonts, title " + describe(context, TITLE, read) + ", text " + describe(context, TEXT, read2) + ", button symbols " + (symbols != null ? "chosen" : "from the cards' font"));
        new Handler(Looper.getMainLooper()).post(LockFonts$$Lambda$2.instance);
    }

    static /* synthetic */ void lam$load$0() {
        LockNotifications.refreshAll();
        LockButtons.refresh();
    }

    private static void readSymbolSettings(Context c) {
        String leftKey = Settings.GLASS_KEYS[Settings.LOCK_LEFT_SYMBOL];
        String rightKey = Settings.GLASS_KEYS[Settings.LOCK_RIGHT_SYMBOL];
        int left = -1;
        int right = -1;
        try (Cursor q = c.getContentResolver().query(Settings.URI, null, null, null, null)) {
            while (q != null && q.moveToNext()) {
                String key = q.getString(0);
                if (leftKey.equals(key)) left = q.getInt(1);
                if (rightKey.equals(key)) right = q.getInt(1);
            }
        } catch (Throwable t) {
            XLog.i("lock buttons: settings not readable: " + t);
        }
        if (left >= 0 && right >= 0) LockButtons.setSymbols(left, right);
    }

    private static String describe(Context c, String which, Typeface face) {
        if (face == null) return "One UI's";
        Typeface thin = read(c, which, 100);
        Typeface heavy = read(c, which, 900);
        if (thin == null || heavy == null) return "chosen";
        android.graphics.Paint p = new android.graphics.Paint();
        p.setTextSize(100f);
        p.setTypeface(thin);
        float a = p.measureText("Hamburgefonstiv");
        p.setTypeface(heavy);
        float b = p.measureText("Hamburgefonstiv");
        return Math.abs(a - b) > 1f ? "chosen, variable" : "chosen, one weight";
    }

    private static Typeface read(Context context, String str, int i) {
        return read(context, str, i, OPTICAL_SIZE);
    }

    private static Typeface read(Context c, String which, int weight, int opsz) {
        Uri uri = Uri.parse("content://" + Settings.AUTHORITY + "/font/" + which);
        try (ParcelFileDescriptor pfd = c.getContentResolver().openFileDescriptor(uri, "r")) {
            if (pfd == null) return null;
            ByteBuffer buffer;
            try (FileInputStream in = new FileInputStream(pfd.getFileDescriptor())) {
                FileChannel ch = in.getChannel();
                buffer = ch.map(FileChannel.MapMode.READ_ONLY, 0, ch.size());
            }
            Font font = new Font.Builder(buffer)
                    .setWeight(weight)
                    .setFontVariationSettings("'wght' " + weight + ", 'opsz' " + opsz)
                    .build();
            return new Typeface.CustomFallbackBuilder(new FontFamily.Builder(font).build())
                    .setStyle(new FontStyle(weight, FontStyle.FONT_SLANT_UPRIGHT))
                    .setSystemFallback("sans-serif")
                    .build();
        } catch (FileNotFoundException none) {
            return null;
        } catch (Throwable t) {
            XLog.e("lock notifications: font " + which, t);
            return null;
        }
    }
}
