package dev.flexy.controlcenter;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.database.Cursor;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.View;
import android.view.Window;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import dev.flexy.controlcenter.Rows;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.text.Collator;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;

/* loaded from: classes.dex */
public final class SettingsActivity extends Activity {
    private static final String PAGE_ABOUT = "about";
    private static final String PAGE_APPS = "apps";
    private static final String PAGE_BACKDROP = "backdrop";
    private static final String PAGE_FONT = "font";
    private static final String PAGE_LANG = "lang";
    private static final String PAGE_MAIN = "main";
    private static final String PAGE_PICK = "pick:";
    private static final String STATE_PAGES = "pages";
    private List<App> apps;
    private boolean appsLoading;
    private TextView backdropValue;
    private TextView langValue;
    private Localized local;
    private NavHost nav;
    private SharedPreferences prefs;
    private CcPreview preview;
    private Rows rows;
    private boolean symbolsFound;
    private long symbolsStamp;
    private Ui ui;
    private static final int PICK_FONT = 1;
    private static final int[] LANG_ORDER = {0, PICK_FONT, 2, 3, 4, 5, 6};
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Runnable relocalize = SettingsActivity$$Lambda$1.lambdaFactory$(this);
    private final List<Runnable> appsWaiting = new ArrayList();

    private static final class Localized extends ContextWrapper {
        int lang;
        private Resources res;

        Localized(Context context) {
            super(context);
            this.lang = -1;
        }

        void setLang(int i) {
            Locale locale;
            this.lang = i;
            switch (i) {
                case SettingsActivity.PICK_FONT /* 1 */:
                    locale = new Locale("ru", "RU");
                    break;
                case 2:
                default:
                    locale = Locale.ENGLISH;
                    break;
                case 3:
                    locale = new Locale("es");
                    break;
                case 4:
                    locale = new Locale("pt", "BR");
                    break;
                case 5:
                    locale = new Locale("in", "ID");
                    break;
                case 6:
                    locale = new Locale("ar");
                    break;
            }
            Configuration configuration = new Configuration(getBaseContext().getResources().getConfiguration());
            configuration.setLocale(locale);
            try {
                this.res = getBaseContext().createConfigurationContext(configuration).getResources();
            } catch (Throwable th) {
                this.res = null;
            }
        }

        @Override // android.content.ContextWrapper, android.content.Context
        public Resources getResources() {
            return this.res != null ? this.res : super.getResources();
        }
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        requestWindowFeature(PICK_FONT);
        this.prefs = getSharedPreferences("controlcenter", 0);
        this.local = new Localized(this);
        this.local.setLang(language());
        this.ui = new Ui(this.local);
        this.rows = new Rows(this.ui);
        Window window = getWindow();
        window.setDecorFitsSystemWindows(false);
        window.setStatusBarColor(0);
        window.setNavigationBarColor(0);
        window.setNavigationBarContrastEnforced(false);
        window.setStatusBarContrastEnforced(false);
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.layoutInDisplayCutoutMode = PICK_FONT;
        window.setAttributes(attributes);
        window.setSoftInputMode(18);
        window.setBackgroundDrawable(new ColorDrawable(this.ui.background));
        this.nav = new NavHost(this.ui);
        setContentView(this.nav);
        WindowInsetsController insetsController = window.getInsetsController();
        if (insetsController != null) {
            insetsController.setSystemBarsAppearance(this.ui.night ? 0 : 24, 24);
        }
        if (bundle == null) {
            CcPreview.forgetBackdrop();
        }
        this.nav.push(page(PAGE_MAIN), false);
        String[] stringArray = bundle != null ? bundle.getStringArray(STATE_PAGES) : null;
        if (stringArray != null) {
            for (int i = PICK_FONT; i < stringArray.length; i += PICK_FONT) {
                if (stringArray[i] != null) {
                    this.nav.push(page(stringArray[i]), false);
                }
            }
        }
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        ArrayList arrayList = new ArrayList();
        Iterator<Page> it = this.nav.pages().iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().id);
        }
        bundle.putStringArray(STATE_PAGES, (String[]) arrayList.toArray(new String[0]));
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (!this.nav.busy()) {
            hideKeyboard();
            if (!this.nav.pop()) {
                super.onBackPressed();
            }
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        this.main.removeCallbacks(this.relocalize);
        if (this.preview != null) {
            this.preview.release();
        }
        super.onDestroy();
    }

    private String s(int i) {
        return this.local.getString(i);
    }

    private int langPref() {
        int i = this.prefs.getInt(PAGE_LANG, 0);
        if (i < 0 || i > 6) {
            return 0;
        }
        return i;
    }

    private int language() {
        return Lang.langFor(langPref());
    }

    private void changed() {
        getContentResolver().notifyChange(SettingsProvider.URI, null);
    }

    private Page page(String str) {
        Page page = new Page(this.ui, str, titleOf(str), PAGE_MAIN.equals(str));
        build(page);
        return page;
    }

    private String titleOf(String str) {
        if (str.startsWith(PAGE_PICK)) {
            return kindTitle(str.substring(PAGE_PICK.length()));
        }
        switch (str) {
            case "font":
                return s(R.string.page_font);
            case "backdrop":
                return s(R.string.page_backdrop);
            case "apps":
                return s(R.string.page_apps);
            case "about":
                return s(R.string.page_about);
            case "lang":
                return s(R.string.lang_title);
            default:
                return s(R.string.title_main);
        }
    }

    private void build(Page page) {
        if (page.id.startsWith(PAGE_PICK)) {
            buildPicker(page.content, page.id.substring(PAGE_PICK.length()));
        }
        switch (page.id) {
            case "font":
                buildFont(page.content);
                break;
            case "backdrop":
                buildBackdrop(page.content);
                break;
            case "apps":
                buildApps(page.content);
                break;
            case "about":
                buildAbout(page.content);
                break;
            case "lang":
                buildLanguage(page.content);
                break;
            default:
                buildMain(page.content);
                break;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void open(String str) {
        if (!this.nav.busy()) {
            this.nav.push(page(str), true);
        }
    }

    private void rebuild(Page page) {
        int scrollY = page.scrollY();
        page.setTitle(titleOf(page.id));
        page.clearRows();
        build(page);
        page.scroll.post(SettingsActivity$$Lambda$2.lambdaFactory$(page, scrollY));
    }

    static /* synthetic */ void lambda$rebuild$1(Page page, int i) {
        page.scroll.scrollTo(0, i);
    }

    private void rebuildAll() {
        Iterator it = new ArrayList(this.nav.pages()).iterator();
        while (it.hasNext()) {
            rebuild((Page) it.next());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void relocalize() {
        int language = language();
        if (language != this.local.lang) {
            this.local.setLang(language);
            rebuildAll();
        }
    }

    private void buildMain(LinearLayout linearLayout) {
        if (this.preview != null) {
            this.preview.release();
        }
        this.preview = new CcPreview(this.ui, s(R.string.preview_not_playing), s(R.string.preview_focus));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.leftMargin = this.ui.px(16.0f);
        layoutParams.rightMargin = this.ui.px(16.0f);
        layoutParams.topMargin = this.ui.px(8.0f);
        linearLayout.addView(this.preview, layoutParams);
        Rows.Section section = this.rows.section(linearLayout, null, null);
        this.rows.navRow(section.card, -10593050, "textsize", s(R.string.page_font), fontValue(), SettingsActivity$$Lambda$3.lambdaFactory$(this));
        this.backdropValue = this.rows.navRow(section.card, -16087809, "darkmode", s(R.string.page_backdrop), backdropName(), SettingsActivity$$Lambda$4.lambdaFactory$(this)).value;
        this.rows.navRow(section.card, -24822, "grid", s(R.string.page_apps), null, SettingsActivity$$Lambda$5.lambdaFactory$(this));
        this.rows.toggleRow(this.rows.section(linearLayout, s(R.string.motion_header), s(R.string.motion_hint)).card, s(R.string.motion_ios), null, motionPref(), SettingsActivity$$Lambda$6.lambdaFactory$(this));
        this.langValue = this.rows.navRow(this.rows.section(linearLayout, null, null).card, -16087809, "translate", s(R.string.lang_title), langName(langPref()), SettingsActivity$$Lambda$7.lambdaFactory$(this)).value;
        this.rows.navRow(this.rows.section(linearLayout, null, null).card, -7434605, "info", s(R.string.page_about), version(), SettingsActivity$$Lambda$8.lambdaFactory$(this));
    }

    private String langName(int i) {
        switch (i) {
            case PICK_FONT /* 1 */:
                return s(R.string.lang_ru);
            case 2:
                return s(R.string.lang_en);
            case 3:
                return s(R.string.lang_es);
            case 4:
                return s(R.string.lang_pt);
            case 5:
                return s(R.string.lang_id);
            case 6:
                return s(R.string.lang_ar);
            default:
                return s(R.string.lang_system);
        }
    }

    private void buildLanguage(LinearLayout linearLayout) {
        Rows.Section section = this.rows.section(linearLayout, null, s(R.string.lang_intro));
        int langPref = langPref();
        Rows.Row[] rowArr = new Rows.Row[LANG_ORDER.length];
        for (int i = 0; i < LANG_ORDER.length; i += PICK_FONT) {
            int i2 = LANG_ORDER[i];
            rowArr[i] = this.rows.checkRow(section.card, langName(i2), null, i2 == langPref, null);
            this.rows.tappable(rowArr[i], SettingsActivity$$Lambda$9.lambdaFactory$(this, rowArr, i2));
        }
    }

    static /* synthetic */ void lambda$buildLanguage$8(SettingsActivity settingsActivity, Rows.Row[] rowArr, int i) {
        for (int i2 = 0; i2 < rowArr.length; i2 += PICK_FONT) {
            Rows.setChecked(rowArr[i2], LANG_ORDER[i2] == i);
        }
        settingsActivity.setLanguage(i);
    }

    private void setLanguage(int i) {
        if (i != this.prefs.getInt(PAGE_LANG, 0)) {
            this.prefs.edit().putInt(PAGE_LANG, i).commit();
            changed();
            if (this.langValue != null) {
                this.langValue.setText(langName(i));
            }
            this.main.removeCallbacks(this.relocalize);
            this.main.postDelayed(this.relocalize, 320L);
        }
    }

    private String version() {
        try {
            return getPackageManager().getPackageInfo(getPackageName(), 0).versionName;
        } catch (Throwable th) {
            return "";
        }
    }

    private String fontName() {
        String string = this.prefs.getString("font_name", null);
        if (string == null || !SettingsProvider.fontFile(this).isFile()) {
            return null;
        }
        return string;
    }

    private String fontValue() {
        String fontName = fontName();
        return fontName != null ? fontName : s(R.string.font_not_chosen);
    }

    private void buildFont(LinearLayout linearLayout) {
        String fontName = fontName();
        Rows.Section section = this.rows.section(linearLayout, s(R.string.font_header), s(R.string.font_intro));
        this.rows.valueRow(section.card, s(R.string.font_current), fontName != null ? fontName : s(R.string.font_not_chosen), false, null);
        if (fontName != null) {
            this.rows.valueRow(section.card, s(R.string.font_symbols), hasSymbols() ? s(R.string.font_symbols_yes) : s(R.string.font_symbols_no), false, null);
        }
        Rows.Section section2 = this.rows.section(linearLayout, null, null);
        this.rows.actionRow(section2.card, s(fontName != null ? R.string.font_choose_other : R.string.font_choose), false, SettingsActivity$$Lambda$10.lambdaFactory$(this));
        if (fontName != null) {
            this.rows.actionRow(section2.card, s(R.string.font_remove), true, SettingsActivity$$Lambda$11.lambdaFactory$(this));
        }
    }

    private boolean hasSymbols() {
        File fontFile = SettingsProvider.fontFile(this);
        long lastModified = fontFile.lastModified() ^ fontFile.length();
        if (lastModified == this.symbolsStamp && lastModified != 0) {
            return this.symbolsFound;
        }
        this.symbolsStamp = lastModified;
        this.symbolsFound = false;
        try {
            Typeface build = new Typeface.Builder(fontFile).build();
            if (build != null) {
                Paint paint = new Paint();
                paint.setTypeface(build);
                this.symbolsFound = paint.hasGlyph(new String(Character.toChars(Symbols.code("airplane"))));
            }
        } catch (Throwable th) {
            this.symbolsFound = false;
        }
        return this.symbolsFound;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pickFont() {
        try {
            startActivityForResult(new Intent("android.intent.action.OPEN_DOCUMENT").addCategory("android.intent.category.OPENABLE").setType("*/*").putExtra("android.intent.extra.MIME_TYPES", new String[]{"font/*", "application/x-font-ttf", "application/x-font-otf", "application/vnd.ms-opentype", "application/octet-stream"}), PICK_FONT);
        } catch (Throwable th) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removeFont() {
        SettingsProvider.fontFile(this).delete();
        this.prefs.edit().remove("font_name").commit();
        changed();
        rebuildAll();
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        Typeface typeface;
        boolean z = false;
        super.onActivityResult(i, i2, intent);
        if (i == PICK_FONT && i2 == -1 && intent != null && intent.getData() != null) {
            Uri data = intent.getData();
            File file = new File(getFilesDir(), "symbols.tmp");
            try {
                InputStream openInputStream = getContentResolver().openInputStream(data);
                try {
                    FileOutputStream fileOutputStream = new FileOutputStream(file);
                    try {
                        byte[] bArr = new byte[65536];
                        while (true) {
                            int read = openInputStream.read(bArr);
                            if (read <= 0) {
                                break;
                            } else {
                                fileOutputStream.write(bArr, 0, read);
                            }
                        }
                        fileOutputStream.close();
                        if (openInputStream != null) {
                            openInputStream.close();
                        }
                        try {
                            typeface = new Typeface.Builder(file).build();
                        } catch (Throwable th) {
                            typeface = null;
                        }
                        if (typeface != null) {
                            Paint paint = new Paint();
                            paint.setTypeface(typeface);
                            z = paint.hasGlyph(new String(Character.toChars(Symbols.code("airplane"))));
                        }
                        if (typeface == null || !file.renameTo(SettingsProvider.fontFile(this))) {
                            file.delete();
                            toast(R.string.font_bad);
                            return;
                        }
                        if (!z) {
                            toast(R.string.font_no_symbols);
                        }
                        this.prefs.edit().putString("font_name", displayName(data)).commit();
                        this.symbolsStamp = 0L;
                        changed();
                        rebuildAll();
                    } catch (Throwable th2) {
                        try {
                            fileOutputStream.close();
                        } catch (Throwable th3) {
                            th2.addSuppressed(th3);
                        }
                        throw th2;
                    }
                } finally {
                }
            } catch (Exception e) {
                file.delete();
                toast(R.string.font_bad);
            }
        }
    }

    private void toast(int i) {
        Toast.makeText(this, s(i), PICK_FONT).show();
    }

    private String displayName(Uri uri) {
        try {
            Cursor query = getContentResolver().query(uri, new String[]{"_display_name"}, null, null, null);
            if (query != null) {
                try {
                    if (query.moveToFirst() && query.getString(0) != null) {
                        String string = query.getString(0);
                        if (query != null) {
                            query.close();
                            return string;
                        }
                        return string;
                    }
                } finally {
                }
            }
            if (query != null) {
                query.close();
            }
        } catch (Exception e) {
        }
        String lastPathSegment = uri.getLastPathSegment();
        return lastPathSegment == null ? PAGE_FONT : lastPathSegment;
    }

    private boolean motionPref() {
        return this.prefs.getInt("ios_motion", PICK_FONT) != 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setMotion(boolean z) {
        if (z != motionPref()) {
            this.prefs.edit().putInt("ios_motion", z ? PICK_FONT : 0).commit();
            changed();
        }
    }

    private int backdropPref() {
        int i = this.prefs.getInt(PAGE_BACKDROP, 0);
        if (i == PICK_FONT) {
            return i;
        }
        return 0;
    }

    private String backdropName() {
        return s(backdropPref() == PICK_FONT ? R.string.backdrop_value_capture : R.string.backdrop_value_system);
    }

    private void buildBackdrop(LinearLayout linearLayout) {
        int backdropPref = backdropPref();
        Rows.Section section = this.rows.section(linearLayout, s(R.string.backdrop_header), s(R.string.backdrop_hint));
        Rows.Row checkRow = this.rows.checkRow(section.card, s(R.string.backdrop_system), null, backdropPref == 0 ? PICK_FONT : false, null);
        Rows.Row checkRow2 = this.rows.checkRow(section.card, s(R.string.backdrop_capture), null, backdropPref == PICK_FONT ? PICK_FONT : false, null);
        this.rows.tappable(checkRow, SettingsActivity$$Lambda$12.lambdaFactory$(this, checkRow, checkRow2));
        this.rows.tappable(checkRow2, SettingsActivity$$Lambda$13.lambdaFactory$(this, checkRow, checkRow2));
        this.rows.toggleRow(this.rows.section(linearLayout, null, null).card, s(R.string.refract_title), s(R.string.refract_hint), refractPref(), SettingsActivity$$Lambda$14.lambdaFactory$(this));
    }

    private boolean refractPref() {
        return this.prefs.getInt("glass_refract", 0) != 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setRefract(boolean z) {
        if (z != refractPref()) {
            this.prefs.edit().putInt("glass_refract", z ? PICK_FONT : 0).commit();
            changed();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setBackdrop(int i, Rows.Row row, Rows.Row row2) {
        Rows.setChecked(row, i == 0 ? PICK_FONT : false);
        Rows.setChecked(row2, i == PICK_FONT);
        if (i != this.prefs.getInt(PAGE_BACKDROP, 0)) {
            this.prefs.edit().putInt(PAGE_BACKDROP, i).commit();
            changed();
            if (this.backdropValue != null) {
                this.backdropValue.setText(backdropName());
            }
        }
    }

    private void buildAbout(LinearLayout linearLayout) {
        Rows.Section section = this.rows.section(linearLayout, null, s(R.string.about_restart));
        this.rows.valueRow(section.card, s(R.string.about_version), version(), false, null);
        this.rows.valueRow(section.card, s(R.string.about_scope), s(R.string.about_scope_value), false, null);
        this.rows.footer(linearLayout, s(R.string.about_note)).setPadding(this.ui.px(32.0f), this.ui.px(22.0f), this.ui.px(32.0f), 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class App {
        final String cls;
        Drawable icon;
        final String label;
        final String pkg;
        final String search;

        App(String str, String str2, String str3) {
            this.pkg = str;
            this.cls = str2;
            this.label = str3;
            this.search = (str3 + " " + str).toLowerCase(Locale.ROOT);
        }
    }

    private String kindTitle(String str) {
        switch (str) {
            case "translate":
                return s(R.string.apps_translate);
            case "home":
                return s(R.string.apps_home);
            case "recognizemusic":
                return s(R.string.apps_recognize);
            case "voicememo":
                return s(R.string.apps_voice_memo);
            case "magnifier":
                return s(R.string.apps_magnifier);
            case "quicknote":
                return s(R.string.apps_quick_note);
            case "googlewallet":
                return s(R.string.apps_wallet);
            default:
                return str;
        }
    }

    private static String kindGlyph(String str) {
        switch (str) {
            case "translate":
                return "translate";
            case "home":
                return "home";
            case "recognizemusic":
                return "music.note";
            case "voicememo":
                return "waveform";
            case "magnifier":
                return "magnifier";
            case "quicknote":
                return "quicknote";
            case "googlewallet":
                return "wallet";
            default:
                return null;
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private static int kindColor(String str) {
        char c = 65535;
        switch (str.hashCode()) {
            case -2017212418:
                if (str.equals("magnifier")) {
                    c = 4;
                    break;
                }
                break;
            case -1175843241:
                if (str.equals("recognizemusic")) {
                    c = 2;
                    break;
                }
                break;
            case -1116576910:
                if (str.equals("googlewallet")) {
                    c = 6;
                    break;
                }
                break;
            case -1018294932:
                if (str.equals("voicememo")) {
                    c = 3;
                    break;
                }
                break;
            case 3208415:
                if (str.equals("home")) {
                    c = 1;
                    break;
                }
                break;
            case 1052832078:
                if (str.equals("translate")) {
                    c = 0;
                    break;
                }
                break;
            case 1301550943:
                if (str.equals("quicknote")) {
                    c = 5;
                    break;
                }
                break;
        }
        switch (c) {
            case 0:
                return -16087809;
            case PICK_FONT /* 1 */:
                return -24822;
            case 2:
                return -10593050;
            case 3:
                return -50384;
            case 4:
            default:
                return -7434605;
            case 5:
                return -18432;
            case 6:
                return -15043608;
        }
    }

    private void buildApps(LinearLayout linearLayout) {
        Rows.Row valueRow;
        Rows.Section section = this.rows.section(linearLayout, null, s(R.string.apps_hint));
        String[] strArr = CtlApps.KINDS;
        int length = strArr.length;
        for (int i = 0; i < length; i += PICK_FONT) {
            String str = strArr[i];
            String string = this.prefs.getString("app." + str, null);
            Runnable lambdaFactory$ = SettingsActivity$$Lambda$15.lambdaFactory$(this, str);
            if (string == null || string.isEmpty()) {
                this.rows.navRow(section.card, kindColor(str), kindGlyph(str), kindTitle(str), s(R.string.apps_automatic), lambdaFactory$);
            } else {
                App describe = describe(string);
                if (describe != null) {
                    valueRow = this.rows.valueRow(section.card, kindTitle(str), describe.label, true, lambdaFactory$);
                } else {
                    valueRow = this.rows.valueRow(section.card, kindTitle(str), this.local.getString(R.string.apps_not_installed_sub, new Object[]{pkgOf(string)}), s(R.string.apps_not_installed), true, lambdaFactory$);
                }
                View view = new View(this.local);
                view.setBackground(new Rows.IconDrawable(this.ui, kindColor(str), kindGlyph(str)));
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(this.ui.px(30.0f), this.ui.px(30.0f));
                layoutParams.rightMargin = this.ui.px(14.0f);
                valueRow.addView(view, 0, layoutParams);
                valueRow.separatorInset = this.ui.dp(60.0f);
            }
        }
    }

    static /* synthetic */ void lambda$buildApps$14(SettingsActivity settingsActivity, String str) {
        settingsActivity.open(PAGE_PICK + str);
    }

    private static String pkgOf(String str) {
        int indexOf = str.indexOf(47);
        return indexOf >= 0 ? str.substring(0, indexOf) : str;
    }

    private App describe(String str) {
        PackageManager packageManager = getPackageManager();
        String pkgOf = pkgOf(str);
        int indexOf = str.indexOf(47);
        String substring = indexOf >= 0 ? str.substring(indexOf + PICK_FONT) : "";
        try {
            if (!substring.isEmpty()) {
                try {
                    ActivityInfo activityInfo = packageManager.getActivityInfo(new ComponentName(pkgOf, substring), 0);
                    App app = new App(pkgOf, substring, String.valueOf(activityInfo.loadLabel(packageManager)));
                    app.icon = activityInfo.loadIcon(packageManager);
                    return app;
                } catch (PackageManager.NameNotFoundException e) {
                }
            }
            ApplicationInfo applicationInfo = packageManager.getApplicationInfo(pkgOf, 0);
            App app2 = new App(pkgOf, substring, String.valueOf(applicationInfo.loadLabel(packageManager)));
            app2.icon = applicationInfo.loadIcon(packageManager);
            return app2;
        } catch (Throwable th) {
            return null;
        }
    }

    private void buildPicker(LinearLayout linearLayout, String str) {
        String str2 = "app." + str;
        String string = this.prefs.getString(str2, "");
        if (string == null) {
            string = "";
        }
        EditText searchField = searchField(linearLayout);
        Rows.Section section = this.rows.section(linearLayout, null, s("googlewallet".equals(str) ? R.string.apps_automatic_hint_wallet : R.string.apps_automatic_hint));
        ArrayList arrayList = new ArrayList();
        Rows.Row checkRow = this.rows.checkRow(section.card, s(R.string.apps_automatic), null, string.isEmpty(), null);
        this.rows.tappable(checkRow, SettingsActivity$$Lambda$16.lambdaFactory$(this, str2, checkRow, arrayList));
        arrayList.add(checkRow);
        Rows.Section section2 = this.rows.section(linearLayout, s(R.string.apps_list), null);
        Rows.Row row = this.rows.row(section2.card, s(R.string.apps_loading), null);
        row.title.setTextColor(this.ui.secondaryLabel);
        TextView footer = this.rows.footer(linearLayout, s(R.string.apps_no_results));
        footer.setVisibility(8);
        ArrayList arrayList2 = new ArrayList();
        final Runnable lambdaFactory$ = SettingsActivity$$Lambda$17.lambdaFactory$(this, searchField, section, arrayList2, section2, footer);
        searchField.addTextChangedListener(new TextWatcher() { // from class: dev.flexy.controlcenter.SettingsActivity.1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                lambdaFactory$.run();
            }
        });
        withApps(SettingsActivity$$Lambda$18.lambdaFactory$(this, section2, row, string, str2, arrayList, arrayList2, lambdaFactory$));
    }

    static /* synthetic */ void lambda$buildPicker$16(SettingsActivity settingsActivity, EditText editText, Rows.Section section, List list, Rows.Section section2, TextView textView) {
        String lowerCase = editText.getText().toString().trim().toLowerCase(Locale.ROOT);
        int i = lowerCase.isEmpty() ? 0 : 8;
        section.card.setVisibility(i);
        if (section.footer != null) {
            section.footer.setVisibility(i);
        }
        Iterator it = list.iterator();
        int i2 = 0;
        while (it.hasNext()) {
            Rows.Row row = (Rows.Row) it.next();
            boolean z = (lowerCase.isEmpty() || ((App) row.getTag()).search.contains(lowerCase)) ? PICK_FONT : false;
            row.setVisibility(z ? 0 : 8);
            i2 = z ? i2 + PICK_FONT : i2;
        }
        boolean z2 = (settingsActivity.apps == null || i2 != 0) ? false : PICK_FONT;
        section2.card.setVisibility(z2 ? 8 : 0);
        textView.setVisibility(z2 ? 0 : 8);
        section2.card.invalidate();
    }

    static /* synthetic */ void lambda$buildPicker$18(SettingsActivity settingsActivity, Rows.Section section, Rows.Row row, String str, String str2, List list, List list2, Runnable runnable) {
        section.card.removeView(row);
        for (App app : settingsActivity.apps) {
            Rows.Row checkRow = settingsActivity.rows.checkRow(section.card, app.label, null, str.equals(new StringBuilder().append(app.pkg).append("/").append(app.cls).toString()) || (str.equals(app.pkg) && !TextUtils.isEmpty(app.pkg)), SettingsActivity$$Lambda$23.lambdaFactory$(settingsActivity, str2, app.pkg + "/" + app.cls, r8, list));
            Rows.Row[] rowArr = {checkRow};
            settingsActivity.rows.addIcon(checkRow, app.icon);
            checkRow.setTag(app);
            list2.add(checkRow);
            list.add(checkRow);
        }
        runnable.run();
    }

    static /* synthetic */ void lambda$buildPicker$17(SettingsActivity settingsActivity, String str, String str2, Rows.Row[] rowArr, List list) {
        settingsActivity.choose(str, str2, rowArr[0], list);
    }

    private EditText searchField(LinearLayout linearLayout) {
        LinearLayout linearLayout2 = new LinearLayout(this.local);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(this.ui.px(8.0f), 0, this.ui.px(10.0f), 0);
        linearLayout2.setMinimumHeight(this.ui.px(38.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(this.ui.segmentTrack);
        gradientDrawable.setCornerRadius(this.ui.dp(10.0f));
        linearLayout2.setBackground(gradientDrawable);
        View view = new View(this.local) { // from class: dev.flexy.controlcenter.SettingsActivity.2
            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                try {
                    Glyphs.draw(canvas, "search", getWidth() / 2.0f, getHeight() / 2.0f, getWidth(), SettingsActivity.this.ui.secondaryLabel);
                } catch (Throwable th) {
                }
            }
        };
        view.setImportantForAccessibility(2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(this.ui.px(22.0f), this.ui.px(22.0f));
        layoutParams.rightMargin = this.ui.px(6.0f);
        linearLayout2.addView(view, layoutParams);
        EditText editText = new EditText(this.local);
        editText.setBackground(null);
        editText.setPadding(0, this.ui.px(8.0f), 0, this.ui.px(8.0f));
        editText.setHint(s(R.string.apps_search));
        editText.setHintTextColor(this.ui.secondaryLabel);
        editText.setTextColor(this.ui.label);
        editText.setTextSize(2, 17.0f);
        editText.setTypeface(this.ui.regular);
        editText.setSingleLine(true);
        editText.setInputType(524289);
        editText.setImeOptions(268435459);
        linearLayout2.addView(editText, new LinearLayout.LayoutParams(0, -2, 1.0f));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.leftMargin = this.ui.px(16.0f);
        layoutParams2.rightMargin = this.ui.px(16.0f);
        layoutParams2.topMargin = this.ui.px(4.0f);
        linearLayout.addView(linearLayout2, layoutParams2);
        return editText;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void choose(String str, String str2, Rows.Row row, List<Rows.Row> list) {
        Iterator<Rows.Row> it = list.iterator();
        while (it.hasNext()) {
            Rows.Row next = it.next();
            Rows.setChecked(next, next == row);
        }
        hideKeyboard();
        if (!str2.equals(this.prefs.getString(str, ""))) {
            SharedPreferences.Editor edit = this.prefs.edit();
            if (str2.isEmpty()) {
                edit.remove(str);
            } else {
                edit.putString(str, str2);
            }
            edit.commit();
            changed();
            Page pVar = this.nav.top();
            Iterator it2 = new ArrayList(this.nav.pages()).iterator();
            while (it2.hasNext()) {
                Page page = (Page) it2.next();
                if (page != pVar) {
                    rebuild(page);
                }
            }
        }
        this.main.postDelayed(SettingsActivity$$Lambda$19.lambdaFactory$(this), 180L);
    }

    static /* synthetic */ void lambda$choose$19(SettingsActivity settingsActivity) {
        if (!settingsActivity.isFinishing() && !settingsActivity.isDestroyed() && settingsActivity.nav.top() != null && settingsActivity.nav.top().id.startsWith(PAGE_PICK)) {
            settingsActivity.nav.pop();
        }
    }

    private void hideKeyboard() {
        try {
            InputMethodManager inputMethodManager = (InputMethodManager) getSystemService("input_method");
            if (inputMethodManager != null) {
                inputMethodManager.hideSoftInputFromWindow(this.nav.getWindowToken(), 0);
            }
            View currentFocus = getCurrentFocus();
            if (currentFocus != null) {
                currentFocus.clearFocus();
            }
        } catch (Throwable th) {
        }
    }

    private void withApps(Runnable runnable) {
        if (this.apps != null) {
            runnable.run();
            return;
        }
        this.appsWaiting.add(runnable);
        if (!this.appsLoading) {
            this.appsLoading = true;
            new Thread(SettingsActivity$$Lambda$20.lambdaFactory$(this, getPackageManager(), getPackageName()), "control-center-apps").start();
        }
    }

    static /* synthetic */ void lambda$withApps$22(SettingsActivity settingsActivity, PackageManager packageManager, String str) {
        ArrayList arrayList = new ArrayList();
        try {
            for (ResolveInfo resolveInfo : packageManager.queryIntentActivities(new Intent("android.intent.action.MAIN").addCategory("android.intent.category.LAUNCHER"), 0)) {
                ActivityInfo activityInfo = resolveInfo.activityInfo;
                if (activityInfo != null && !str.equals(activityInfo.packageName)) {
                    CharSequence loadLabel = resolveInfo.loadLabel(packageManager);
                    App app = new App(activityInfo.packageName, activityInfo.name, loadLabel != null ? loadLabel.toString() : activityInfo.packageName);
                    try {
                        app.icon = resolveInfo.loadIcon(packageManager);
                    } catch (Throwable th) {
                        app.icon = null;
                    }
                    arrayList.add(app);
                }
            }
            Collections.sort(arrayList, SettingsActivity$$Lambda$21.lambdaFactory$(Collator.getInstance()));
        } catch (Throwable th2) {
        }
        settingsActivity.main.post(SettingsActivity$$Lambda$22.lambdaFactory$(settingsActivity, arrayList));
    }

    static /* synthetic */ int lambda$withApps$20(Collator collator, App app, App app2) {
        int compare = collator.compare(app.label, app2.label);
        return compare != 0 ? compare : app.pkg.compareTo(app2.pkg);
    }

    static /* synthetic */ void lambda$withApps$21(SettingsActivity settingsActivity, List list) {
        settingsActivity.apps = list;
        settingsActivity.appsLoading = false;
        if (settingsActivity.isDestroyed()) {
            settingsActivity.appsWaiting.clear();
            return;
        }
        ArrayList arrayList = new ArrayList(settingsActivity.appsWaiting);
        settingsActivity.appsWaiting.clear();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            try {
                ((Runnable) it.next()).run();
            } catch (Throwable th) {
            }
        }
    }
}
