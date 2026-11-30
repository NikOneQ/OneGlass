package dev.flexy.controlcenter;

import dev.flexy.controlcenter.FeatureMedia;
import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final class FeatureDisplaySound {
    private FeatureDisplaySound() {
    }

    static final class T {
        static String ADAPTIVE;
        static String DARK_MODE;
        static String DISPLAY_SETTINGS;
        static String EYE_COMFORT;
        static String OUTPUT;
        static String PHONE;
        static String SOUND_MODE;

        static {
            load();
        }

        private T() {
        }

        static void load() {
            DARK_MODE = Lang.t("Темный режим", "Dark Mode");
            EYE_COMFORT = Lang.t("Комфорт для глаз", "Eye Comfort Shield");
            ADAPTIVE = Lang.t("Адаптивная яркость", "Adaptive Brightness");
            OUTPUT = FeatureMedia.T.mediaOutput();
            SOUND_MODE = Lang.t("Режим звука", "Sound Mode");
            PHONE = Lang.t("Телефон", "Phone");
            DISPLAY_SETTINGS = Lang.t("Настройки дисплея", "Display Settings");
        }
    }

    static void installHooks(ClassLoader classLoader) {
    }

    static void register() {
        Fn.Str str;
        Fn.Factory factory;
        Fn.Factory factory2;
        try {
            DSGlyphs.register();
        } catch (Throwable th) {
            XLog.e("ds: glyphs", th);
        }
        try {
            Modules.Info info = Modules.info("flashlight");
            if (info != null) {
                factory2 = FeatureDisplaySound$$Lambda$1.instance;
                Modules.register(info, factory2);
            }
            str = FeatureDisplaySound$$Lambda$2.instance;
            Modules.Info info2 = new Modules.Info("darkmode", str, "darkmode", Modules.S1x1, "Экран", (String) null);
            factory = FeatureDisplaySound$$Lambda$3.instance;
            Modules.register(info2, factory);
        } catch (Throwable th2) {
            XLog.e("ds: modules", th2);
        }
        try {
            DSState.install();
        } catch (Throwable th3) {
            XLog.e("ds: state", th3);
        }
    }

    static /* synthetic */ Module lambda$register$0(Modules.Info info) {
        return new DSTorchModule(info);
    }

    static /* synthetic */ Module lambda$register$5(Modules.Info info) {
        Fn.Bool bool;
        Fn.ModuleAction moduleAction;
        Fn.ModuleAction moduleAction2;
        bool = FeatureDisplaySound$$Lambda$17.instance;
        moduleAction = FeatureDisplaySound$$Lambda$18.instance;
        ToggleModule toggleModule = new ToggleModule(info, bool, moduleAction, -16777216, "darkmode", "darkmode.on");
        moduleAction2 = FeatureDisplaySound$$Lambda$19.instance;
        return toggleModule.onHold(moduleAction2);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public static void onLongPress(CCView cCView, Module module, String str) {
        Runnable runnable;
        Fn.Bool bool;
        Runnable runnable2;
        Runnable runnable3;
        char c = 0;
        try {
            String str2 = module.id;
            switch (str2.hashCode()) {
                case -1183073498:
                    if (str2.equals("flashlight")) {
                        c = 2;
                        break;
                    }
                    c = 65535;
                    break;
                case -902327211:
                    if (str2.equals("silent")) {
                        c = 3;
                        break;
                    }
                    c = 65535;
                    break;
                case -810883302:
                    if (str2.equals("volume")) {
                        c = 1;
                        break;
                    }
                    c = 65535;
                    break;
                case -40300674:
                    if (str2.equals("rotation")) {
                        c = 4;
                        break;
                    }
                    c = 65535;
                    break;
                case 648162385:
                    if (str2.equals("brightness")) {
                        break;
                    }
                    c = 65535;
                    break;
                case 1741782553:
                    if (str2.equals("darkmode")) {
                        c = 5;
                        break;
                    }
                    c = 65535;
                    break;
                default:
                    c = 65535;
                    break;
            }
            switch (c) {
                case 0:
                    cCView.open(new DSBrightnessPanel().from(cCView, module));
                    break;
                case 1:
                    cCView.open(new DSVolumePanel().from(cCView, module));
                    break;
                case 2:
                    cCView.open(new DSTorchPanel().from(cCView, module));
                    break;
                case 3:
                    soundModeMenu(new Menu().from(cCView, module)).show(cCView);
                    break;
                case 4:
                    ToggleCard glyphs = new ToggleCard().from(cCView, module).title(Text.ORIENTATION).glyphs("rotation", "rotation.locked");
                    bool = FeatureDisplaySound$$Lambda$4.instance;
                    ToggleCard accent = glyphs.state(bool).accent(-51140, false);
                    runnable2 = FeatureDisplaySound$$Lambda$5.instance;
                    ToggleCard onToggle = accent.onToggle(runnable2);
                    String str3 = T.DISPLAY_SETTINGS;
                    runnable3 = FeatureDisplaySound$$Lambda$6.instance;
                    onToggle.settings(str3, runnable3).show(cCView);
                    break;
                case 5:
                    String str4 = T.DISPLAY_SETTINGS;
                    runnable = FeatureDisplaySound$$Lambda$7.instance;
                    card(cCView, module, str4, runnable);
                    break;
                default:
                    card(cCView, module, null, null);
                    break;
            }
        } catch (Throwable th) {
            XLog.e("ds: long press " + module.id, th);
        }
    }

    static /* synthetic */ boolean lambda$onLongPress$6() {
        return Controls.now.rotationLocked;
    }

    static /* synthetic */ void lambda$onLongPress$7() {
        Controls.setRotationLocked(!Controls.now.rotationLocked);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void displaySettings() {
        Launch.settings("android.settings.DISPLAY_SETTINGS");
    }

    static void card(CCView cCView, Module module, String str, Runnable runnable) {
        if (module instanceof ToggleModule) {
            ToggleModule toggleModule = (ToggleModule) module;
            ToggleCard onToggle = new ToggleCard().from(cCView, module).title(module.title()).glyphs(toggleModule.glyphOff, toggleModule.glyphOn).state(FeatureDisplaySound$$Lambda$8.lambdaFactory$(toggleModule)).accent(toggleModule.accent, toggleModule.colorFilled()).onToggle(FeatureDisplaySound$$Lambda$9.lambdaFactory$(toggleModule, cCView));
            if (str != null && runnable != null) {
                onToggle.settings(str, runnable);
            }
            onToggle.show(cCView);
        }
    }

    static /* synthetic */ void lambda$card$11(ToggleModule toggleModule, CCView cCView) {
        if (toggleModule.tap != null) {
            toggleModule.tap.run(cCView, toggleModule, null);
        }
    }

    static Menu soundModeMenu(Menu menu) {
        Fn.Bool bool;
        Fn.Bool bool2;
        Fn.Bool bool3;
        Runnable runnable;
        Runnable runnable2;
        String str = Text.SOUND;
        bool = FeatureDisplaySound$$Lambda$10.instance;
        Menu check = menu.check("bell", str, bool, FeatureDisplaySound$$Lambda$11.instance);
        String str2 = Text.VIBRATE;
        bool2 = FeatureDisplaySound$$Lambda$12.instance;
        Menu check2 = check.check("vibrate", str2, bool2, FeatureDisplaySound$$Lambda$13.instance);
        String str3 = Text.MUTE;
        bool3 = FeatureDisplaySound$$Lambda$14.instance;
        runnable = FeatureDisplaySound$$Lambda$15.instance;
        Menu separator = check2.check("bell.slash", str3, bool3, runnable).separator();
        String str4 = Text.SOUND_SETTINGS;
        runnable2 = FeatureDisplaySound$$Lambda$16.instance;
        return separator.item("gear", str4, runnable2);
    }

    static /* synthetic */ boolean lambda$soundModeMenu$12() {
        return Controls.now.ringer == 2;
    }

    static /* synthetic */ boolean lambda$soundModeMenu$14() {
        return Controls.now.ringer == 1;
    }

    static /* synthetic */ boolean lambda$soundModeMenu$16() {
        return Controls.now.ringer == 0;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static String ringerGlyph() {
        int i = Controls.now.ringer;
        return i == 2 ? "bell" : i == 1 ? "vibrate" : "bell.slash";
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static String ringerName() {
        int i = Controls.now.ringer;
        return i == 2 ? Text.SOUND : i == 1 ? Text.VIBRATE : Text.MUTE;
    }
}
