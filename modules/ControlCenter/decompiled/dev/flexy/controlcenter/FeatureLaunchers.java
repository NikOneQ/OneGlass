package dev.flexy.controlcenter;

import android.graphics.RectF;
import android.text.TextPaint;
import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final class FeatureLaunchers {
    private static final RectF AREA = new RectF();
    static final String RESTART_GLYPH = "arrow.clockwise";
    private static final String RESTART_PATH = "M18.511 7.436A8.5 8.5 0 1 1 10.817 4.483L11.123 6.661A6.3 6.3 0 1 0 16.826 8.85ZM16.569 8.143A1.1 1.1 0 1 1 18.769 8.143A1.1 1.1 0 1 1 16.569 8.143ZM15.6 5.5L10.4 9.7L10.4 1.3Z";

    static final class T {
        static String CANCEL;
        static String OPEN_CALCULATOR;
        static String PORTRAIT;
        static String PORTRAIT_SELFIE;
        static String POWER_OFF;
        static String RESTART;
        static String SLIDE_POWER_OFF;
        static String SLIDE_RESTART;
        static String START;

        static {
            load();
        }

        private T() {
        }

        static void load() {
            START = Lang.t("Запустить", "Start");
            PORTRAIT_SELFIE = Lang.t("Портретное селфи", "Take Portrait Selfie");
            PORTRAIT = Lang.t("Портрет", "Take Portrait");
            OPEN_CALCULATOR = Lang.t("Открыть калькулятор", "Open Calculator");
            SLIDE_POWER_OFF = Lang.t("Проведите для выключения", "slide to power off");
            SLIDE_RESTART = Lang.t("Проведите для перезагрузки", "slide to restart");
            RESTART = Lang.t("Перезагрузить", "Restart");
            POWER_OFF = Lang.t("Выключить", "Power Off");
            CANCEL = Lang.t("Отмена", "Cancel");
        }
    }

    private FeatureLaunchers() {
    }

    static void installHooks(ClassLoader classLoader) {
        LaunchActions.installHooks(classLoader);
    }

    static void register() {
        Fn.Factory factory;
        if (!GlyphData.has(RESTART_GLYPH)) {
            GlyphData.add(RESTART_GLYPH, false, RESTART_PATH, null, 0.0f);
        }
        Modules.Info info = Modules.info("mirroring");
        if (info != null) {
            factory = FeatureLaunchers$$Lambda$1.instance;
            Modules.register(info, factory);
        }
    }

    static /* synthetic */ Module lambda$register$0(Modules.Info info) {
        return new LaunchMirroringModule(info);
    }

    static float menuWidth(CCView cCView, float f, String... strArr) {
        float pt = cCView.pt();
        float f2 = 0.0f;
        try {
            TextPaint text = cCView.text(17.0f, 400, -1);
            for (String str : strArr) {
                if (str != null) {
                    f2 = Math.max(f2, text.measureText(str));
                }
            }
        } catch (Throwable th) {
            XLog.e("launchers: menu width", th);
        }
        return Math.max(f, Math.min(cCView.landscape() ? cCView.contentArea(AREA).width() / pt : (cCView.screenWidth() / pt) - 32.0f, (float) Math.ceil((f2 / pt) + 62.7f + 16.0f + 2.0f)));
    }

    static void onTap(CCView cCView, Module module, String str) {
        try {
            switch (module.id) {
                case "timer":
                    openTimer(cCView);
                    break;
                case "calculator":
                    Launch.calculator();
                    break;
                case "camera":
                    Launch.camera();
                    break;
                case "mirroring":
                    LaunchActions.mirroring();
                    break;
                case "scanner":
                    LaunchActions.scanner();
                    break;
            }
        } catch (Throwable th) {
            XLog.e("launcher tap " + module.id, th);
        }
    }

    private static void openTimer(CCView cCView) {
        if (!(cCView.topPanel() instanceof LaunchTimerPanel)) {
            cCView.open(new LaunchTimerPanel(cCView));
        }
    }

    static boolean hasLongPress(Module module) {
        switch (module.id) {
            case "timer":
            case "camera":
            case "calculator":
                return true;
            default:
                return false;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    static void onLongPress(CCView cCView, Module module, String str) {
        Runnable runnable;
        Runnable runnable2;
        Runnable runnable3;
        Runnable runnable4;
        Runnable runnable5;
        Runnable runnable6;
        boolean z = false;
        try {
            String str2 = module.id;
            switch (str2.hashCode()) {
                case -1367751899:
                    if (str2.equals("camera")) {
                        break;
                    }
                    z = -1;
                    break;
                case -1138529534:
                    if (str2.equals("calculator")) {
                        z = 2;
                        break;
                    }
                    z = -1;
                    break;
                case 110364485:
                    if (str2.equals("timer")) {
                        z = true;
                        break;
                    }
                    z = -1;
                    break;
                default:
                    z = -1;
                    break;
            }
            switch (z) {
                case false:
                    LaunchActions.refreshShortcuts();
                    Menu item = new CameraMenu().from(cCView, module).width(menuWidth(cCView, 242.7f, T.PORTRAIT_SELFIE, T.PORTRAIT, Text.VIDEO, Text.SELFIE)).item("f.circle", T.PORTRAIT_SELFIE, FeatureLaunchers$$Lambda$2.instance).item("f.circle", T.PORTRAIT, FeatureLaunchers$$Lambda$3.instance);
                    String str3 = Text.VIDEO;
                    runnable5 = FeatureLaunchers$$Lambda$4.instance;
                    Menu item2 = item.item("video", str3, runnable5);
                    String str4 = Text.SELFIE;
                    runnable6 = FeatureLaunchers$$Lambda$5.instance;
                    item2.item("selfie", str4, runnable6).show(cCView);
                    break;
                case true:
                    LaunchActions.refreshShortcuts();
                    Menu width = new Menu().from(cCView, module).width(menuWidth(cCView, 236.0f, Text.START_TIMER, Text.START_STOPWATCH, Text.CREATE_ALARM));
                    String str5 = Text.START_TIMER;
                    runnable2 = FeatureLaunchers$$Lambda$6.instance;
                    Menu item3 = width.item("timer", str5, runnable2);
                    String str6 = Text.START_STOPWATCH;
                    runnable3 = FeatureLaunchers$$Lambda$7.instance;
                    Menu item4 = item3.item("stopwatch", str6, runnable3);
                    String str7 = Text.CREATE_ALARM;
                    runnable4 = FeatureLaunchers$$Lambda$8.instance;
                    item4.item("alarm", str7, runnable4).show(cCView);
                    break;
                case true:
                    Menu width2 = new Menu().from(cCView, module).width(menuWidth(cCView, 243.0f, T.OPEN_CALCULATOR));
                    String str8 = T.OPEN_CALCULATOR;
                    runnable = FeatureLaunchers$$Lambda$9.instance;
                    width2.item("calculator", str8, runnable).show(cCView);
                    break;
                default:
                    onTap(cCView, module, str);
                    break;
            }
        } catch (Throwable th) {
            XLog.e("launcher hold " + module.id, th);
        }
    }

    static void onPowerTap(CCView cCView) {
    }

    static void onPowerLongPress(CCView cCView) {
        try {
            Panel panel = cCView.topPanel();
            if (!(panel instanceof LaunchPowerOff)) {
                if (panel != null) {
                    cCView.close(panel);
                }
                cCView.open(new LaunchPowerOff(cCView));
            }
        } catch (Throwable th) {
            XLog.e("power hold", th);
            LaunchActions.onePowerMenu();
        }
    }

    static final class CameraMenu extends Menu {
        CameraMenu() {
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        @Override // dev.flexy.controlcenter.Menu, dev.flexy.controlcenter.Panel
        public CameraMenu from(CCView cCView, Module module) {
            super.from(cCView, module);
            return this;
        }

        @Override // dev.flexy.controlcenter.Menu
        float heightPt() {
            return super.heightPt() - 2.5f;
        }
    }
}
