package dev.flexy.controlcenter;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.View;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.text.Collator;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;

/**
 * The notification center's own app icons (2.53): in the module's settings a page lists the
 * apps (name, search, the icon used now on the right); a tap picks a picture for that app or
 * puts One UI's icon back. The pictures live in the module app's files and reach System UI
 * through the module's provider: {@code /nc_icons} lists them (package, stamp) and
 * {@code /nc_icon?p=package} gives one as PNG bytes.
 *
 * <p>Wired from Haptics (the row under the notification center switch, the page, the provider)
 * and from SettingsActivity.onActivityResult (the picked picture).
 */
final class NcIcons {
    static final String PAGE = "nc_icons";
    static final String LIST = "/nc_icons";
    static final String ONE = "/nc_icon";
    static final Uri SETTINGS = Uri.parse("content://dev.flexy.controlcenter.settings");
    private static final String DIR = "nc_icons";
    private static final int SIZE = 192;
    private static final int REQUEST = 0x4E43;
    /** Notifications' colour on iOS. */
    private static final int ROW_COLOR = 0xFFFF3B30;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static String pendingPkg;
    private static WeakReference<ImageView> pendingView = new WeakReference<>(null);
    private static List<App> apps;

    private NcIcons() {
    }

    private static final class App {
        String pkg;
        String label;
        String search;
        Drawable icon;
    }

    // ---- the provider (the module app's process)

    static Cursor query(Context c, Uri uri) {
        if (uri == null) return null;
        String path = uri.getPath();
        if (LIST.equals(path)) {
            MatrixCursor m = new MatrixCursor(new String[]{"pkg", "stamp"});
            File[] fs = dir(c).listFiles();
            if (fs != null) {
                for (File f : fs) {
                    String n = f.getName();
                    if (!n.endsWith(".png")) continue;
                    m.addRow(new Object[]{n.substring(0, n.length() - 4), f.lastModified()});
                }
            }
            return m;
        }
        if (ONE.equals(path)) {
            String pkg = uri.getQueryParameter("p");
            MatrixCursor m = new MatrixCursor(new String[]{"png"});
            if (pkg == null || !safe(pkg)) return m;
            File f = new File(dir(c), pkg + ".png");
            if (!f.isFile()) return m;
            try (FileInputStream in = new FileInputStream(f)) {
                m.addRow(new Object[]{read(in)});
            } catch (Throwable ignored) {
                // None then.
            }
            return m;
        }
        return null;
    }

    private static File dir(Context c) {
        File d = new File(c.getFilesDir(), DIR);
        if (!d.isDirectory()) d.mkdirs();
        return d;
    }

    private static boolean safe(String pkg) {
        return pkg.matches("[A-Za-z0-9_.]+");
    }

    private static byte[] read(InputStream in) throws Exception {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] b = new byte[16384];
        int n;
        while ((n = in.read(b)) > 0) out.write(b, 0, n);
        return out.toByteArray();
    }

    // ---- System UI: reading them

    /** Package to picture, as the provider has them now (on a worker thread). */
    static void load(Context c, java.util.Map<String, Bitmap> into, java.util.Map<String, Long> stamps) {
        ContentResolver r = c.getContentResolver();
        HashSet<String> seen = new HashSet<>();
        try (Cursor cur = r.query(Uri.withAppendedPath(SETTINGS, LIST.substring(1)), null, null,
                null, null)) {
            if (cur == null) return;
            while (cur.moveToNext()) {
                String pkg = cur.getString(0);
                long stamp = cur.getLong(1);
                seen.add(pkg);
                Long had = stamps.get(pkg);
                if (had != null && had == stamp && into.containsKey(pkg)) continue;
                Bitmap b = null;
                try (Cursor one = r.query(SETTINGS.buildUpon().appendPath(ONE.substring(1))
                        .appendQueryParameter("p", pkg).build(), null, null, null, null)) {
                    if (one != null && one.moveToFirst()) {
                        byte[] png = one.getBlob(0);
                        if (png != null) b = BitmapFactory.decodeByteArray(png, 0, png.length);
                    }
                }
                if (b != null) {
                    into.put(pkg, b);
                    stamps.put(pkg, stamp);
                }
            }
        } catch (Throwable t) {
            return;
        }
        into.keySet().retainAll(seen);
        stamps.keySet().retainAll(seen);
    }

    // ---- the settings app

    static String title(Rows rows) {
        return text(rows).title;
    }

    static void mainRow(final SettingsActivity activity, Rows rows, Rows.Card card) {
        final Text t = text(rows);
        int n = 0;
        File[] fs = dir(activity).listFiles();
        if (fs != null) for (File f : fs) if (f.getName().endsWith(".png")) n++;
        rows.navRow(card, ROW_COLOR, "bell", t.title, n > 0 ? String.valueOf(n) : t.standard,
                new Runnable() {
                    @Override
                    public void run() {
                        SettingsActivity.access$9001(activity, PAGE);
                    }
                });
    }

    static boolean build(final SettingsActivity activity, final Rows rows, Page page) {
        if (page == null || !PAGE.equals(page.id)) return false;
        final Text t = text(rows);
        LinearLayout c = page.content;
        final EditText search = SettingsActivity.access$9002(activity, c);
        final Rows.Section list = rows.section(c, null, t.footer);
        final Rows.Row loading = rows.row(list.card, t.loading, null);
        final TextView none = rows.footer(c, t.noResults);
        none.setVisibility(View.GONE);
        final List<Rows.Row> made = new ArrayList<>();
        final Runnable filter = new Runnable() {
            @Override
            public void run() {
                String q = search.getText().toString().trim().toLowerCase(Locale.ROOT);
                int shown = 0;
                for (Rows.Row r : made) {
                    boolean on = q.isEmpty() || ((App) r.getTag()).search.contains(q);
                    r.setVisibility(on ? View.VISIBLE : View.GONE);
                    if (on) shown++;
                }
                boolean empty = !made.isEmpty() && shown == 0;
                list.card.setVisibility(empty ? View.GONE : View.VISIBLE);
                none.setVisibility(empty ? View.VISIBLE : View.GONE);
                list.card.invalidate();
            }
        };
        search.addTextChangedListener(new TextWatcher() {
            @Override
            public void beforeTextChanged(CharSequence s, int a, int b, int d) {
            }

            @Override
            public void onTextChanged(CharSequence s, int a, int b, int d) {
            }

            @Override
            public void afterTextChanged(Editable e) {
                filter.run();
            }
        });
        withApps(activity, new Runnable() {
            @Override
            public void run() {
                if (activity.isDestroyed()) return;
                list.card.removeView(loading);
                for (final App a : apps) {
                    final Rows.Row r = rows.row(list.card, a.label, null);
                    final ImageView iv = new ImageView(activity);
                    iv.setScaleType(ImageView.ScaleType.FIT_CENTER);
                    iv.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
                    show(activity, iv, a);
                    LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                            rows.ui.px(30f), rows.ui.px(30f));
                    lp.leftMargin = rows.ui.px(8f);
                    r.addView(iv, lp);
                    r.icon = iv;
                    r.setTag(a);
                    rows.tappable(r, new Runnable() {
                        @Override
                        public void run() {
                            choose(activity, t, a, iv);
                        }
                    });
                    made.add(r);
                }
                filter.run();
            }
        });
        return true;
    }

    /** The icon the notification center uses for the app now: its own picture or One UI's. */
    private static void show(Context c, ImageView iv, App a) {
        File f = new File(dir(c), a.pkg + ".png");
        Bitmap b = f.isFile() ? BitmapFactory.decodeFile(f.getPath()) : null;
        if (b != null) iv.setImageDrawable(new BitmapDrawable(c.getResources(), b));
        else iv.setImageDrawable(a.icon);
    }

    private static void choose(final Activity activity, Text t, final App a, final ImageView iv) {
        final File f = new File(dir(activity), a.pkg + ".png");
        if (!f.isFile()) {
            pick(activity, a.pkg, iv);
            return;
        }
        new AlertDialog.Builder(activity)
                .setTitle(a.label)
                .setItems(new String[]{t.pick, t.reset}, (d, which) -> {
                    if (which == 0) {
                        pick(activity, a.pkg, iv);
                    } else {
                        f.delete();
                        iv.setImageDrawable(a.icon);
                        changed(activity);
                    }
                })
                .show();
    }

    private static void pick(Activity activity, String pkg, ImageView iv) {
        pendingPkg = pkg;
        pendingView = new WeakReference<>(iv);
        try {
            Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
            i.addCategory(Intent.CATEGORY_OPENABLE);
            i.setType("image/*");
            activity.startActivityForResult(i, REQUEST);
        } catch (Throwable t) {
            try {
                activity.startActivityForResult(new Intent(Intent.ACTION_GET_CONTENT)
                        .setType("image/*"), REQUEST);
            } catch (Throwable ignored) {
                pendingPkg = null;
            }
        }
    }

    /** From SettingsActivity.onActivityResult: true when the result was ours. */
    static boolean onResult(final Activity activity, int request, int result, Intent data) {
        if (request != REQUEST) return false;
        final String pkg = pendingPkg;
        pendingPkg = null;
        final Uri uri = data != null ? data.getData() : null;
        if (result != Activity.RESULT_OK || uri == null || pkg == null) return true;
        final Context app = activity.getApplicationContext();
        new Thread(new Runnable() {
            @Override
            public void run() {
                final Bitmap b = square(app, uri);
                boolean ok = false;
                if (b != null) {
                    File f = new File(dir(app), pkg + ".png");
                    File tmp = new File(dir(app), pkg + ".tmp");
                    try (FileOutputStream out = new FileOutputStream(tmp)) {
                        ok = b.compress(Bitmap.CompressFormat.PNG, 100, out);
                    } catch (Throwable ignored) {
                        ok = false;
                    }
                    ok = ok && tmp.renameTo(f);
                    if (!ok) tmp.delete();
                }
                final boolean saved = ok;
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        if (!saved) return;
                        ImageView iv = pendingView.get();
                        if (iv != null) {
                            iv.setImageDrawable(new BitmapDrawable(app.getResources(), b));
                        }
                        changed(app);
                    }
                });
            }
        }, "nc-icon").start();
        return true;
    }

    /** The picture's middle square at 192 px. */
    private static Bitmap square(Context c, Uri uri) {
        try {
            BitmapFactory.Options o = new BitmapFactory.Options();
            o.inJustDecodeBounds = true;
            try (InputStream in = c.getContentResolver().openInputStream(uri)) {
                BitmapFactory.decodeStream(in, null, o);
            }
            int side = Math.min(o.outWidth, o.outHeight);
            if (side <= 0) return null;
            int sample = 1;
            while (side / (sample * 2) >= SIZE) sample *= 2;
            BitmapFactory.Options d = new BitmapFactory.Options();
            d.inSampleSize = sample;
            Bitmap src;
            try (InputStream in = c.getContentResolver().openInputStream(uri)) {
                src = BitmapFactory.decodeStream(in, null, d);
            }
            if (src == null) return null;
            int s = Math.min(src.getWidth(), src.getHeight());
            int x = (src.getWidth() - s) / 2;
            int y = (src.getHeight() - s) / 2;
            Bitmap out = Bitmap.createBitmap(SIZE, SIZE, Bitmap.Config.ARGB_8888);
            new Canvas(out).drawBitmap(src, new Rect(x, y, x + s, y + s),
                    new Rect(0, 0, SIZE, SIZE), new Paint(Paint.FILTER_BITMAP_FLAG));
            src.recycle();
            return out;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void changed(Context c) {
        try {
            c.getContentResolver().notifyChange(SETTINGS, null);
        } catch (Throwable ignored) {
            // System UI reads them when the notification center opens next.
        }
    }

    /** The launcher's apps, one row each, sorted by name (loaded once, off the main thread). */
    private static void withApps(final Activity activity, final Runnable then) {
        if (apps != null) {
            then.run();
            return;
        }
        final PackageManager pm = activity.getPackageManager();
        final String me = activity.getPackageName();
        new Thread(new Runnable() {
            @Override
            public void run() {
                final List<App> out = new ArrayList<>();
                HashSet<String> seen = new HashSet<>();
                try {
                    for (ResolveInfo ri : pm.queryIntentActivities(new Intent(Intent.ACTION_MAIN)
                            .addCategory(Intent.CATEGORY_LAUNCHER), 0)) {
                        if (ri.activityInfo == null) continue;
                        String pkg = ri.activityInfo.packageName;
                        if (me.equals(pkg) || !seen.add(pkg)) continue;
                        App a = new App();
                        a.pkg = pkg;
                        CharSequence l = null;
                        try {
                            ApplicationInfo ai = pm.getApplicationInfo(pkg, 0);
                            l = pm.getApplicationLabel(ai);
                            a.icon = pm.getApplicationIcon(ai);
                        } catch (Throwable ignored) {
                            a.icon = ri.loadIcon(pm);
                        }
                        a.label = l != null ? l.toString() : pkg;
                        a.search = (a.label + " " + pkg).toLowerCase(Locale.ROOT);
                        out.add(a);
                    }
                    final Collator col = Collator.getInstance();
                    Collections.sort(out, new Comparator<App>() {
                        @Override
                        public int compare(App x, App y) {
                            int c = col.compare(x.label, y.label);
                            return c != 0 ? c : x.pkg.compareTo(y.pkg);
                        }
                    });
                } catch (Throwable ignored) {
                    // What there is.
                }
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        apps = out;
                        then.run();
                    }
                });
            }
        }, "nc-icon-apps").start();
    }

    // ---- text

    private static final class Text {
        String title, standard, footer, loading, noResults, pick, reset;
    }

    private static Text text(Rows rows) {
        String lang = "en";
        try {
            lang = rows.ui.context.getResources().getConfiguration().getLocales().get(0)
                    .getLanguage();
        } catch (Throwable ignored) {
            // English.
        }
        Text t = new Text();
        switch (lang) {
            case "ru":
                t.title = "Иконки уведомлений";
                t.standard = "One UI";
                t.footer = "Справа — иконка, которую центр уведомлений показывает сейчас. Нажмите на приложение, чтобы выбрать свою картинку (берётся середина, квадрат) или вернуть иконку One UI.";
                t.loading = "Загрузка…";
                t.noResults = "Ничего не найдено";
                t.pick = "Выбрать картинку";
                t.reset = "Вернуть иконку One UI";
                break;
            case "es":
                t.title = "Iconos de notificaciones";
                t.standard = "One UI";
                t.footer = "A la derecha, el icono que usa ahora el centro de notificaciones. Toca una app para elegir tu imagen (el cuadrado central) o volver al de One UI.";
                t.loading = "Cargando…";
                t.noResults = "Sin resultados";
                t.pick = "Elegir imagen";
                t.reset = "Volver al icono de One UI";
                break;
            case "pt":
                t.title = "Ícones das notificações";
                t.standard = "One UI";
                t.footer = "À direita, o ícone que a central de notificações usa agora. Toque num app para escolher sua imagem (o quadrado central) ou voltar ao do One UI.";
                t.loading = "Carregando…";
                t.noResults = "Nenhum resultado";
                t.pick = "Escolher imagem";
                t.reset = "Voltar ao ícone do One UI";
                break;
            case "in":
            case "id":
                t.title = "Ikon notifikasi";
                t.standard = "One UI";
                t.footer = "Di kanan, ikon yang dipakai pusat notifikasi sekarang. Ketuk aplikasi untuk memilih gambar sendiri (persegi tengah) atau kembali ke ikon One UI.";
                t.loading = "Memuat…";
                t.noResults = "Tidak ada hasil";
                t.pick = "Pilih gambar";
                t.reset = "Kembali ke ikon One UI";
                break;
            case "ar":
                t.title = "أيقونات الإشعارات";
                t.standard = "One UI";
                t.footer = "على اليمين الأيقونة التي يعرضها مركز الإشعارات الآن. انقر على تطبيق لاختيار صورتك (المربع الأوسط) أو للعودة إلى أيقونة One UI.";
                t.loading = "جارٍ التحميل…";
                t.noResults = "لا نتائج";
                t.pick = "اختيار صورة";
                t.reset = "العودة إلى أيقونة One UI";
                break;
            default:
                t.title = "Notification Icons";
                t.standard = "One UI";
                t.footer = "On the right, the icon the notification center shows now. Tap an app to pick your own picture (its middle square) or go back to One UI's icon.";
                t.loading = "Loading…";
                t.noResults = "No Results";
                t.pick = "Choose Picture";
                t.reset = "Use One UI's Icon";
                break;
        }
        return t;
    }
}
