package dev.flexy.controlcenter;

import android.app.Activity;
import android.content.ContentValues;
import android.content.Context;
import android.content.SharedPreferences;
import android.view.MotionEvent;
import android.view.View;
import android.widget.LinearLayout;

/**
 * 3.09: the features made for foldable phones (Galaxy Z Fold: cover screen and the big inner screen), from the
 * 2.73 Fold build, in one place: the settings app's "Складные телефоны" section and every hook they come in by.
 *
 * - "Переход пальцем" (pref fold_switch, bit 17 of ios_motion): the switch between the notifications and the
 *   quick settings follows the finger both ways from anywhere off the cards (NcFollow, NcSwitch); the tiles fall in
 *   from above (TileDrop); a screen-fixed dim under the panels while they slide (FixedBackdrop); on big screens
 *   both panels come and go with the finger in turns, the rows dropping in one by one (FingerSwitch, RowDrop).
 * - "Колонкой слева" (pref nc_column, bit 16): on big screens the notifications are a column on the left, the
 *   mirror of the quick settings (NcLayout). Works with the main switch on.
 *
 * With the main switch off (the default) every hook here returns what it was given: the module is unchanged.
 */
final class FoldPrefs {
    static final int BIT_SWITCH = 1 << 17;
    static volatile boolean swipe;

    private FoldPrefs() {
    }

    // ---- transport (settings provider → System UI) ----

    /** SettingsProvider.query, after GlassLook.packWith: the Fold bits added to the ios_motion column. */
    static int packWith(Context ctx, int iosMotion) {
        try {
            SharedPreferences p = ctx.getSharedPreferences("controlcenter", 0);
            return iosMotion | (p.getInt("fold_switch", 0) != 0 ? BIT_SWITCH : 0) | NcLayout.pack(p);
        } catch (Throwable th) {
            return iosMotion;
        }
    }

    /** Symbols (System UI), before GlassLook.unpack: reads the Fold bits; returns the value unchanged. */
    static int unpack(int raw) {
        try {
            swipe = (raw & BIT_SWITCH) != 0;
            NcLayout.unpack(raw);
        } catch (Throwable th) {
            XLog.e("fold prefs", th);
        }
        return raw;
    }

    /** SettingsProvider.update: fold_switch / nc_column (also for the shell: content update --bind fold_switch:i:1). */
    static boolean update(Context ctx, ContentValues values) {
        if (values == null || !(values.containsKey("fold_switch") || values.containsKey("nc_column"))) {
            return false;
        }
        SharedPreferences.Editor e = ctx.getSharedPreferences("controlcenter", 0).edit();
        for (String k : new String[] {"fold_switch", "nc_column"}) {
            if (values.containsKey(k)) {
                Integer v = values.getAsInteger(k);
                e.putInt(k, v != null && v != 0 ? 1 : 0);
            }
        }
        e.commit();
        ctx.getContentResolver().notifyChange(android.net.Uri.parse("content://dev.flexy.controlcenter.settings"), null);
        return true;
    }

    // ---- settings app ----

    /** SettingsActivity.buildMain, after the motion section: the "Складные телефоны" section. */
    static void addSection(final Activity activity, LinearLayout parent) {
        try {
            final SharedPreferences prefs = activity.getSharedPreferences("controlcenter", 0);
            Object rows = field(activity, "rows");
            Object section = call(rows, "section", 3, parent, Lang.t("СКЛАДНЫЕ ТЕЛЕФОНЫ", "FOLDABLE PHONES"),
                Lang.t("Для Galaxy Z Fold и других складных: внешний экран и большой внутренний. Выключено — всё как "
                    + "раньше.", "For Galaxy Z Fold and other foldables: the cover screen and the big inner screen. "
                    + "Off: everything as before."));
            Object card = section.getClass().getDeclaredField("card").get(section);
            call(rows, "toggleRow", 5, card, Lang.t("Переход пальцем", "Switch with the finger"),
                Lang.t("Уведомления ⇄ Пункт управления свайпом вбок с любого места вне карточек: панель идёт за "
                    + "пальцем, плитки падают сверху. На внутреннем экране обе панели сменяются вслед за пальцем, "
                    + "ряды падают по одному",
                    "Notifications ⇄ Control Center by a sideways swipe anywhere off the cards: the panel follows the "
                    + "finger, the tiles fall in from above. On the inner screen both panels change with the finger, "
                    + "the rows dropping in one by one"),
                prefs.getInt("fold_switch", 0) != 0, new GlassToggle.Listener() {
                    @Override
                    public void onChanged(boolean on) {
                        set(activity, prefs, "fold_switch", on);
                    }
                });
            call(rows, "toggleRow", 5, card, Lang.t("Колонкой слева", "Column on the left"),
                Lang.t("Раскрытый Fold и планшеты: уведомления колонкой слева, как быстрые настройки справа. "
                    + "Выкл. — на весь экран. Работает с включённым «Переходом пальцем»",
                    "Unfolded Fold and tablets: notifications as a column on the left, like the quick settings on "
                    + "the right. Off: the whole screen. Works with \"Switch with the finger\" on"),
                prefs.getInt("nc_column", 0) != 0, new GlassToggle.Listener() {
                    @Override
                    public void onChanged(boolean on) {
                        set(activity, prefs, "nc_column", on);
                    }
                });
        } catch (Throwable th) {
            XLog.e("fold section", th);
        }
    }

    private static void set(Activity activity, SharedPreferences prefs, String key, boolean on) {
        try {
            prefs.edit().putInt(key, on ? 1 : 0).commit();
            activity.getContentResolver().notifyChange(
                android.net.Uri.parse("content://dev.flexy.controlcenter.settings"), null);
        } catch (Throwable th) {
            XLog.e("fold set " + key, th);
        }
    }

    // ---- System UI hooks (smali call sites; each returns its input while the switch is off) ----

    /** ControlCenter.onSplitState. */
    static void onSplitState(View view, int state) {
        if (swipe) {
            FixedBackdrop.update(view, state);
        }
    }

    /** CCView.drawNotifBand / drawSafely: the scrim's alpha. */
    static int scrimAlpha(int alpha) {
        return swipe ? NcLayout.scrimAlpha(alpha) : alpha;
    }

    /** CCView.drawSafely: the Control Center's dim. */
    static float ccDim(float dim) {
        return swipe ? NcLayout.ccDim(dim) : dim;
    }

    /** CCView.drawSafely: the Control Center skips its own backdrop while the panels slide (FixedBackdrop). */
    static boolean ccBackdropOff() {
        return swipe && ControlCenter.splitState == 2;
    }

    /** CCView.drawSafely: the band's alphas follow the finger (FingerSwitch). */
    static float band(float a) {
        return swipe ? FingerSwitch.band(a) : a;
    }

    /** CCView.drawStatusRow. */
    static float ccStatus(float a) {
        return swipe ? FingerSwitch.ccStatus(a) : a;
    }

    /** CCView.rowsWanted: no row layer while the panels slide or the rows drop in. */
    static boolean rowsOff() {
        if (CcClose.frame(ControlCenter.current())) {
            return true; // 3.09: Control Center closing by the finger (whatever the settings)
        }
        return swipe && (RowDrop.active() | ControlCenter.splitState == 2);
    }

    /** CCView.startSwipe: big screens, quick settings → notifications with the finger. */
    static boolean startToNc(CCView cc, MotionEvent e, float dx) {
        return swipe && FingerSwitch.startToNc(cc, e, dx);
    }

    /** First in CCView.onTouchEvent. */
    static boolean ccTouch(View cc, MotionEvent e) {
        return swipe && FingerSwitch.ccTouch(cc, e);
    }

    /** SystemBlur (the blur ratio while NcSwitch replays the opening). */
    static boolean replaying() {
        return swipe && NcSwitch.replaying();
    }

    /** SystemBlur: One UI's window tint arguments. */
    static Object[] tintArgs(Object[] args) {
        return swipe ? NcLayout.tintArgs(args) : args;
    }

    /** SystemBlur: One UI's window blur radius. */
    static float windowBlur(float radius) {
        return swipe ? NcLayout.windowBlur(radius) : radius;
    }

    private static Object call(Object o, String name, int n, Object... args) throws Exception {
        for (java.lang.reflect.Method m : o.getClass().getDeclaredMethods()) {
            if (m.getName().equals(name) && m.getParameterTypes().length == n) {
                m.setAccessible(true);
                return m.invoke(o, args);
            }
        }
        throw new NoSuchMethodException(name);
    }

    private static Object field(Object o, String name) throws Exception {
        java.lang.reflect.Field f = o.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f.get(o);
    }
}
