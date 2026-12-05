package com.monotonnoe.oneglass.engine;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import java.util.Locale;

final class LockSymbols {
    static final int AUTO = 0;
    static final int FIRST = 2;
    /**
     * The symbol's box in the button, as iOS 26's (9.14, measured on its lock screen at full
     * width): the flashlight 0.553 of the button's width high, the camera 0.49 of it wide.
     */
    static final float GLYPH_HIGH = 0.553f;
    static final float GLYPH_WIDE = 0.49f;
    static final String[] NAMES = {"phone.fill", "message.fill", "envelope.fill", "paperplane.fill", "bubble.left.fill", "camera.fill", "video.fill", "camera.viewfinder", "photo.fill", "photo.on.rectangle", "flashlight.off.fill", "flashlight.on.fill", "qrcode.viewfinder", "alarm.fill", "clock.fill", "timer", "stopwatch.fill", "calendar", "note.text", "square.and.pencil", "book.fill", "music.note", "headphones", "play.rectangle.fill", "tv.fill", "gamecontroller.fill", "map.fill", "location.fill", "car.fill", "airplane", "house.fill", "gearshape.fill", "globe", "magnifyingglass", "wallet.pass.fill", "creditcard.fill", "cart.fill", "bag.fill", "heart.fill", "star.fill", "bolt.fill", "moon.fill", "bell.fill", "mic.fill", "waveform", "person.crop.circle.fill", "person.2.fill", "figure.run", "leaf.fill", "pawprint.fill", "sparkles", "lock.fill", "key.fill", "cloud.fill", "sun.max.fill", "wifi", "antenna.radiowaves.left.and.right", "doc.text.fill", "folder.fill", "scissors", "paintbrush.fill", "fork.knife", "cup.and.saucer.fill", "gift.fill"};
    private static final int[] CODES = {1049407, 1049381, 1049430, 1049120, 1049387, 1049375, 1049418, 1049532, 1049542, 1049579, 1050444, 1050507, 1049531, 1049646, 1049644, 1049649, 1049648, 1049161, 1049813, 1049102, 1049179, 1049706, 1049672, 1049242, 1049782, 1050361, 1050187, 1049298, 1050201, 1049683, 1049503, 1050828, 1049002, 1049259, 1050623, 1049456, 1049450, 1049444, 1049269, 1049283, 1049318, 1049018, 1049306, 1049265, 1050219, 1049198, 1049196, 1049651, 1050995, 1052575, 1049023, 1049505, 1050582, 1049027, 1049006, 1050183, 1049984, 1049152, 1049110, 1049160, 1049490, 1052201, 1052185, 1049674};
    static final int APP = 1;
    private static final Paint PAINT = new Paint(APP);
    private static final Rect INK = new Rect();
    private static final String[] CHARS = new String[NAMES.length];

    private LockSymbols() {
    }

    static int index(String str) {
        if (str == null) {
            return -1;
        }
        for (int i = AUTO; i < NAMES.length; i += APP) {
            if (NAMES[i].equals(str)) {
                return i;
            }
        }
        return -1;
    }

    static String chars(int i) {
        String str = CHARS[i];
        if (str == null) {
            String str2 = new String(Character.toChars(CODES[i]));
            CHARS[i] = str2;
            return str2;
        }
        return str;
    }

    static String symbolFor(int i, String str, boolean z, boolean z2) {
        if (i >= FIRST && i - 2 < NAMES.length) {
            String str2 = NAMES[i - 2];
            if (str2.startsWith("flashlight.")) {
                return z2 ? "flashlight.on.fill" : "flashlight.off.fill";
            }
            return str2;
        }
        if (i != 0) {
            return null;
        }
        if (str != null && "Flashlight".equalsIgnoreCase(str)) {
            return z2 ? "flashlight.on.fill" : "flashlight.off.fill";
        }
        if (z) {
            return "camera.fill";
        }
        if (str == null) {
            return null;
        }
        if (str.indexOf(47) >= 0) {
            str = str.substring(AUTO, str.indexOf(47));
        }
        return forPackage(str.toLowerCase(Locale.ROOT));
    }

    private static String forPackage(String str) {
        if (str.contains("dialer") || str.contains("incallui") || str.endsWith(".phone") || str.equals("com.android.contacts.dialer")) {
            return "phone.fill";
        }
        if (str.contains("messaging") || str.contains(".mms") || str.equals("com.whatsapp") || str.contains("viber")) {
            return "message.fill";
        }
        if (str.contains("telegram")) {
            return "paperplane.fill";
        }
        if (str.contains("camera")) {
            return "camera.fill";
        }
        if (str.contains("gallery") || str.contains("photos")) {
            return "photo.on.rectangle";
        }
        if (str.contains("clock") || str.contains("alarm")) {
            return "alarm.fill";
        }
        if (str.contains("calendar")) {
            return "calendar";
        }
        if (str.contains("notes") || str.contains(".keep") || str.contains("memo")) {
            return "note.text";
        }
        if (str.contains("sbrowser") || str.contains("chrome") || str.contains("browser") || str.contains("firefox") || str.contains("opera")) {
            return "globe";
        }
        if (str.contains("maps") || str.contains("navi")) {
            return "map.fill";
        }
        if (str.contains("youtube.music") || str.contains("spotify") || str.contains(".music") || str.contains("soundcloud")) {
            return "music.note";
        }
        if (str.contains("youtube")) {
            return "play.rectangle.fill";
        }
        if (str.equals("com.android.settings")) {
            return "gearshape.fill";
        }
        if (str.contains("email") || str.endsWith(".gm") || str.contains("mail")) {
            return "envelope.fill";
        }
        if (str.contains("contacts")) {
            return "person.crop.circle.fill";
        }
        if (str.contains("wallet") || str.contains("spay") || str.contains(".pay")) {
            return "wallet.pass.fill";
        }
        if (str.contains("voicenote") || str.contains("recorder")) {
            return "waveform";
        }
        if (str.contains("oneconnect") || str.contains("smartthings") || str.contains(".home")) {
            return "house.fill";
        }
        if (str.contains("qr") || str.contains("scanner")) {
            return "qrcode.viewfinder";
        }
        if (str.contains("calculator")) {
            return null;
        }
        if (str.contains("game")) {
            return "gamecontroller.fill";
        }
        if (str.contains("shop") || str.contains("store") || str.contains("market")) {
            return "bag.fill";
        }
        return null;
    }

    static boolean draw(Canvas canvas, Typeface typeface, String str, float f, float f2, float f3, int i) {
        int index = index(str);
        if (typeface == null || index < 0) {
            return false;
        }
        String chars = chars(index);
        Paint paint = PAINT;
        paint.setTypeface(typeface);
        paint.setTextSize(100.0f);
        if (!paint.hasGlyph(chars)) {
            return false;
        }
        paint.getTextBounds(chars, AUTO, chars.length(), INK);
        if (INK.isEmpty()) {
            return false;
        }
        paint.setTextSize(Math.min((GLYPH_HIGH * f3) / INK.height(), (GLYPH_WIDE * f3) / INK.width()) * 100.0f);
        paint.getTextBounds(chars, AUTO, chars.length(), INK);
        paint.setColor(i);
        canvas.drawText(chars, f - INK.exactCenterX(), f2 - INK.exactCenterY(), paint);
        return true;
    }
}
