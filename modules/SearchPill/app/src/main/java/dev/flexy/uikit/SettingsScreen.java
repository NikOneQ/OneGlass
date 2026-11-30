package dev.flexy.uikit;

import android.app.Activity;
import android.graphics.drawable.ColorDrawable;
import android.os.Bundle;
import android.view.Window;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import java.util.ArrayList;
import java.util.Iterator;

public abstract class SettingsScreen extends Activity {
    public static final String ROOT = "main";
    private static final String STATE_PAGES = "pages";
    protected NavHost nav;
    protected Rows rows;
    protected Ui ui;

    protected abstract void build(Page page);

    protected abstract String titleOf(String str);

    protected void onPrepare() {
    }

    protected String backLabel() {
        return "Back";
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        requestWindowFeature(1);
        onPrepare();
        this.ui = new Ui(this);
        this.ui.backLabel = backLabel();
        this.rows = new Rows(this.ui);
        Window window = getWindow();
        window.setDecorFitsSystemWindows(false);
        window.setStatusBarColor(0);
        window.setNavigationBarColor(0);
        window.setNavigationBarContrastEnforced(false);
        window.setStatusBarContrastEnforced(false);
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.layoutInDisplayCutoutMode = 1;
        window.setAttributes(attributes);
        window.setBackgroundDrawable(new ColorDrawable(this.ui.background));
        this.nav = new NavHost(this.ui);
        this.nav.setTextDirection(5);
        setContentView(this.nav);
        WindowInsetsController insetsController = window.getInsetsController();
        if (insetsController != null) {
            insetsController.setSystemBarsAppearance(this.ui.night ? 0 : 24, 24);
        }
        this.nav.push(page(ROOT), false);
        String[] stringArray = bundle != null ? bundle.getStringArray(STATE_PAGES) : null;
        if (stringArray != null) {
            for (int i = 1; i < stringArray.length; i++) {
                this.nav.push(page(stringArray[i]), false);
            }
        }
    }

    private Page page(String str) {
        Page page = new Page(this.ui, str, titleOf(str), ROOT.equals(str));
        build(page);
        return page;
    }

    public void open(String str) {
        if (!this.nav.busy()) {
            this.nav.push(page(str), true);
        }
    }

    protected void rebuild() {
        for (Page page : this.nav.pages()) {
            int scrollY = page.scrollY();
            page.clearRows();
            build(page);
            page.scroll.post(SettingsScreen$$Lambda$1.lambdaFactory$(page, scrollY));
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
        if (!this.nav.busy() && !this.nav.pop()) {
            super.onBackPressed();
        }
    }

    protected String versionName() {
        try {
            return getPackageManager().getPackageInfo(getPackageName(), 0).versionName;
        } catch (Throwable th) {
            return "";
        }
    }
}
