package dev.flexy.searchpill;

import android.content.SharedPreferences;
import android.widget.LinearLayout;
import dev.flexy.uikit.Page;
import dev.flexy.uikit.Rows;
import dev.flexy.uikit.SettingsScreen;
import java.util.Locale;

public final class SettingsActivity extends SettingsScreen {
    private static final String[][] LANGS = {new String[]{"en", "English"}, new String[]{"ru", "Русский"}, new String[]{"uk", "Українська"}, new String[]{"be", "Беларуская"}, new String[]{"kk", "Қазақ тілі"}, new String[]{"fr", "Français"}, new String[]{"de", "Deutsch"}, new String[]{"es", "Español"}, new String[]{"pt-BR", "Português (Brasil)"}, new String[]{"pt-PT", "Português (Portugal)"}, new String[]{"it", "Italiano"}, new String[]{"nl", "Nederlands"}, new String[]{"pl", "Polski"}, new String[]{"cs", "Čeština"}, new String[]{"tr", "Türkçe"}, new String[]{"id", "Bahasa Indonesia"}, new String[]{"ms", "Bahasa Melayu"}, new String[]{"vi", "Tiếng Việt"}, new String[]{"ar", "العربية"}, new String[]{"he", "עברית"}, new String[]{"ja", "日本語"}, new String[]{"ko", "한국어"}, new String[]{"zh-Hans", "简体中文"}, new String[]{"zh-Hant", "繁體中文"}};
    private static final int OFFSET_Y = 0;
    static final String PAGE_LANG = "lang";
    private SharedPreferences prefs;

    @Override // dev.flexy.uikit.SettingsScreen
    protected void onPrepare() {
        this.prefs = getSharedPreferences("searchpill", 0);
    }

    @Override // dev.flexy.uikit.SettingsScreen
    protected String backLabel() {
        return getString(R.string.back);
    }

    @Override // dev.flexy.uikit.SettingsScreen
    protected String titleOf(String str) {
        return getString(PAGE_LANG.equals(str) ? R.string.language : R.string.app_name);
    }

    @Override // dev.flexy.uikit.SettingsScreen
    protected void build(Page page) {
        LinearLayout linearLayout = page.content;
        if (PAGE_LANG.equals(page.id)) {
            buildLanguages(linearLayout);
            return;
        }
        slider(this.rows.section(linearLayout, getString(R.string.place), getString(R.string.intro)).card, R.string.offset_y, 0, SettingsProvider.values(this), R.string.unit_dp);
        this.rows.valueRow(this.rows.section(linearLayout, getString(R.string.label_section), null).card, getString(R.string.language), languageName(language()), true, SettingsActivity$$Lambda$1.lambdaFactory$(this));
        this.rows.actionRow(this.rows.section(linearLayout, null, null).card, getString(R.string.reset), true, SettingsActivity$$Lambda$4.lambdaFactory$(this));
        this.rows.footer(linearLayout, getString(R.string.about, new Object[]{versionName()}));
    }

    static /* synthetic */ void lam$build$1(SettingsActivity settingsActivity) {
        settingsActivity.prefs.edit().remove(SettingsProvider.KEYS[0]).commit();
        settingsActivity.changed();
        settingsActivity.rebuild();
    }

    private void slider(Rows.Card card, int i, int i2, int[] iArr, int i3) {
        this.rows.sliderCell(card, getString(i), SettingsProvider.MIN[i2], SettingsProvider.MAX[i2], iArr[i2], SettingsActivity$$Lambda$5.lambdaFactory$(this, i3), SettingsActivity$$Lambda$6.lambdaFactory$(this, i2));
    }

    static /* synthetic */ String lam$slider$2(SettingsActivity settingsActivity, int i, int i2) {
        return settingsActivity.getString(i, new Object[]{Integer.valueOf(i2)});
    }

    static /* synthetic */ void lam$slider$3(SettingsActivity settingsActivity, int i, int i2, boolean z) {
        SharedPreferences.Editor putInt = settingsActivity.prefs.edit().putInt(SettingsProvider.KEYS[i], i2);
        if (z) {
            putInt.commit();
        } else {
            putInt.apply();
        }
        settingsActivity.changed();
    }

    private String language() {
        String string = this.prefs.getString("label_lang", "");
        return string != null ? string : "";
    }

    private String languageName(String str) {
        if (str.isEmpty()) {
            return getString(R.string.lang_auto);
        }
        for (String[] strArr : LANGS) {
            if (strArr[0].equals(str)) {
                return strArr[1];
            }
        }
        return str;
    }

    private void buildLanguages(LinearLayout linearLayout) {
        String language = language();
        this.rows.checkRow(this.rows.section(linearLayout, null, getString(R.string.lang_hint)).card, getString(R.string.lang_auto) + " · " + PillView.label(Locale.getDefault()), language.isEmpty(), SettingsActivity$$Lambda$7.lambdaFactory$(this));
        Rows.Section section = this.rows.section(linearLayout, null, null);
        for (String[] strArr : LANGS) {
            String str = strArr[0];
            this.rows.checkRow(section.card, strArr[1] + " · " + PillView.label(Locale.forLanguageTag(str)), str.equals(language), SettingsActivity$$Lambda$8.lambdaFactory$(this, str));
        }
    }

    public void choose(String str) {
        if (!str.equals(language())) {
            if (str.isEmpty()) {
                this.prefs.edit().remove("label_lang").commit();
            } else {
                this.prefs.edit().putString("label_lang", str).commit();
            }
            changed();
            rebuild();
        }
    }

    private void changed() {
        getContentResolver().notifyChange(SettingsProvider.URI, null);
    }
}
