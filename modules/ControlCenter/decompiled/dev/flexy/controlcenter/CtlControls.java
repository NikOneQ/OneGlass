package dev.flexy.controlcenter;

import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.ResolveInfo;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import dev.flexy.controlcenter.EditTiles;
import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Layout;
import dev.flexy.controlcenter.Modules;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;

/* loaded from: classes.dex */
final class CtlControls {
    static final String ALARM = "alarm";
    private static final String CAMERA = "com.sec.android.app.camera";
    static final String CHILL = "ambient.chill";
    static final String CLOCK = "com.sec.android.app.clockpackage";
    private static final String GOOGLE_HOME = "com.google.android.apps.chromecast.app";
    private static final String GOOGLE_MAGNIFIER = "com.google.android.apps.accessibility.magnifier";
    private static final String GOOGLE_TRANSLATE = "com.google.android.apps.translate";
    private static final String GOOGLE_WALLET = "com.google.android.apps.walletnfcrel";
    static final String G_CHILL = "ambient.chill";
    static final String G_PRODUCTIVITY = "ambient.productivity";
    static final String G_RECOGNIZE = "recognize.music";
    static final String G_SLEEP = "ambient.sleep";
    static final String G_WELLBEING = "ambient.wellbeing";
    static final String HOME = "home";
    private static final String INTERPRETER = "com.samsung.android.app.interpreter";
    static final String LOW_POWER = "lowpower";
    static final String MAGNIFIER = "magnifier";
    private static final String NOTES = "com.samsung.android.app.notes";
    static final String PRODUCTIVITY = "ambient.productivity";
    private static final String P_BEDTIME = "M524-28.7q-86.26 0-161.74-32.84-75.48-32.85-131.67-89.05-56.2-56.19-89.05-131.67Q108.7-357.74 108.7-444q0-125.17 68.32-228.61 68.33-103.43 183.67-152.78 31.61-14.78 61.07 3.24t31.28 52.89q2.66 79.35 31.24 151.83 28.59 72.47 84.63 128.52 56.05 56.04 128.24 84.34 72.2 28.31 150.98 31.53 35.61 2.39 54.61 29.08 19 26.7 6.48 56.48Q860.7-169.74 756.35-99.22T524-28.7Z";
    private static final String P_FAVORITE = "M479.43-130.04q-19.08 0-37.82-6.98-18.74-6.98-33.7-21.37l-70.13-64.13Q232.91-317.83 146.85-415.3 60.78-512.78 60.78-634q0-102.48 68.09-171.13 68.09-68.65 170.56-68.65 51.87 0 98.31 19.95 46.43 19.96 81.69 56.7 35.27-36.74 81.7-56.7 46.44-19.95 98.3-19.95 102.48 0 171.42 68.65 68.93 68.65 68.93 171.13 0 121.22-86.41 219.2-86.41 97.97-193.28 193.84l-68.57 63.13q-14.95 14.4-33.98 21.09-19.02 6.7-38.11 6.7Z";
    private static final String P_STACKS = "M480-417.78q-13.39 0-26-3.07-12.61-3.06-24.44-9.76L107.96-605q-14.39-7.7-20.87-20.09t-6.48-26.78q0-14.39 6.48-26.5t20.87-19.81l321.6-174.39q11.83-6.69 24.44-9.76 12.61-3.06 26-3.06t26 3.06q12.61 3.07 24.44 9.76l321.6 174.39q14.39 7.7 20.87 19.81t6.48 26.5q0 14.39-6.48 26.78T852.04-605l-321.6 174.39q-11.83 6.7-24.44 9.76-12.61 3.07-26 3.07Zm0 70.95L790.61-515q3.69-2.13 24.09-6.13 20.95 0 35.56 14.61 14.61 14.61 14.61 35.56 0 13.26-6.41 25.09-6.42 11.83-19.68 18.96L530.44-259.3q-11.83 6.69-24.44 9.76-12.61 3.06-26 3.06t-26-3.35q-12.61-3.34-24.44-10.04L121.78-426.91q-13.26-7.13-19.67-18.96-6.41-11.83-6.41-25.09 0-20.95 14.6-35.56 14.61-14.61 35.57-14.61 6.7 0 12.33 1.5t11.76 4.63L480-346.83Zm0 171.31L790.61-343.7q4.82-2.69 24.09-5.56 20.95 0 35.56 14.61 14.61 14.61 14.61 35.56 0 13.26-6.41 25.09-6.42 11.83-19.68 18.96L530.44-88q-11.83 6.7-24.44 9.76-12.61 3.07-26 3.07t-26-3.07Q441.39-81.3 429.56-88L121.78-255.04q-13.26-7.13-19.67-18.96-6.41-11.83-6.41-25.09 0-20.95 14.6-35.56 14.61-14.61 35.57-14.61 6.13 0 12.04 1.5 5.92 1.5 12.05 4.63L480-175.52Z";
    private static final String P_TWILIGHT = "M818.57-696.57q14.95 14.96 14.95 37.05 0 22.08-14.95 37.04l-29 29q-15.96 15.96-37.55 16.24-21.58.28-37.54-15.67-15.96-15.96-15.46-37.83.5-21.87 16.46-37.83l29-29q15.96-14.95 37.54-14.45 21.59.5 36.55 15.45ZM120-129.48q-22.09 0-37.54-15.45Q67-160.39 67-182.48q0-22.08 15.46-37.54 15.45-15.46 37.54-15.46h720q22.09 0 37.54 15.46Q893-204.56 893-182.48q0 22.09-15.46 37.55-15.45 15.45-37.54 15.45H120Zm360-701.04q22.09 0 37.54 15.45Q533-799.61 533-777.52v40q0 22.08-15.46 37.54-15.45 15.46-37.54 15.46t-37.54-15.46Q427-715.44 427-737.52v-40q0-22.09 15.46-37.55 15.45-15.45 37.54-15.45ZM143.43-698.57q14.96-14.95 37.05-14.95 22.08 0 37.04 14.95l29 29q15.96 15.96 16.24 37.55.28 21.58-15.67 37.54-15.96 15.52-38.05 15.24-22.08-.28-37.61-16.24l-29-29q-14.95-15.96-14.45-37.54.5-21.59 15.45-36.55ZM187-307q0-126.04 84.61-216.02T480-613q123.78 0 208.39 89.98Q773-433.04 773-307H187Z";
    static final String QUICK_NOTE = "quicknote";
    private static final String Q_CHILL = "chill music";
    private static final String Q_PRODUCTIVITY = "focus music";
    private static final String Q_SLEEP = "sleep sounds";
    private static final String Q_WELLBEING = "meditation music";
    static final String RECOGNIZE = "recognizemusic";
    private static final long RECORD_COLLAPSE_MS = 180;
    private static final String SAMSUNG_WALLET = "com.samsung.android.spay";
    static final String SCREEN_RECORD = "screenrecord";
    private static final String SHAZAM = "com.shazam.android";
    static final String SLEEP = "ambient.sleep";
    private static final String SMARTTHINGS = "com.samsung.android.oneconnect";
    static final String STOPWATCH = "stopwatch";
    static final String TEXT_SIZE = "textsize";
    static final String TRANSLATE = "translate";
    static final String VOICE_MEMO = "voicememo";
    private static final String VOICE_RECORDER = "com.sec.android.app.voicenote";
    static final String WALLET = "googlewallet";
    static final String WELLBEING = "ambient.wellbeing";
    private static Locale langLocale;
    private static String langName;
    private static final Handler RECORD_MAIN = new Handler(Looper.getMainLooper());
    private static final int[][] WIDE = {new int[]{2, 2}, new int[]{1, 1}, new int[]{2, 1}};
    private static final int[][] STOPWATCH_SIZES = {new int[]{2, 1}, new int[]{1, 1}};

    private CtlControls() {
    }

    static void installHooks(ClassLoader classLoader) {
        CtlTiles.installHooks(classLoader);
    }

    static void register() {
        try {
            glyphs();
        } catch (Throwable th) {
            XLog.e("ctl: glyphs", th);
        }
        try {
            kinds();
        } catch (Throwable th2) {
            XLog.e("ctl: kinds", th2);
        }
        try {
            CtlTiles.scan();
        } catch (Throwable th3) {
            XLog.e("ctl: scan", th3);
        }
    }

    private static void glyphs() {
        GlyphData.add("ambient.sleep", true, P_BEDTIME, null, 0.0f);
        GlyphData.add("ambient.chill", true, P_TWILIGHT, null, 0.0f);
        GlyphData.add("ambient.productivity", true, P_STACKS, null, 0.0f);
        GlyphData.add("ambient.wellbeing", true, P_FAVORITE, null, 0.0f);
        GlyphData.alias(G_RECOGNIZE, "music.note");
        Symbols.add(ALARM, ALARM, 1049645);
        Symbols.add(STOPWATCH, STOPWATCH, 1049647);
        Symbols.add(MAGNIFIER, "plus.magnifyingglass", 1049260);
        Symbols.add("waveform", "waveform", 1050219);
        Symbols.add(TEXT_SIZE, "textformat.size", 1048912);
        Symbols.add("record", "record.circle", 1050777);
        Symbols.add(QUICK_NOTE, "square.and.pencil", 1049102);
        Symbols.add(LOW_POWER, "battery.25percent", 1050345);
        Symbols.add("lightbulb", "lightbulb.fill", 1050350);
        Symbols.add(HOME, "house.fill", 1049503);
        Symbols.add(G_RECOGNIZE, "shazam.logo.fill", 1053237);
        Symbols.add("ambient.sleep", "zzz", 1049987);
        Symbols.add("ambient.chill", "sun.horizon.fill", 1052383);
        Symbols.add("ambient.productivity", "square.stack.fill", 1049612);
        Symbols.add("ambient.wellbeing", "heart.fill", 1049269);
        Symbols.add("wallet", "wallet.pass.fill", 1050623);
    }

    private static void kinds() {
        Fn.ModuleAction moduleAction;
        Fn.ModuleAction moduleAction2;
        Fn.ModuleAction moduleAction3;
        Fn.Factory factory;
        Fn.ModuleAction moduleAction4;
        Fn.Factory factory2;
        Fn.ModuleAction moduleAction5;
        Fn.Factory factory3;
        Fn.ModuleAction moduleAction6;
        Fn.Factory factory4;
        Fn.Factory factory5;
        Fn.ModuleAction moduleAction7;
        Fn.ModuleAction moduleAction8;
        Fn.ModuleAction moduleAction9;
        Fn.ModuleAction moduleAction10;
        Fn.ModuleAction moduleAction11;
        Fn.ModuleAction moduleAction12;
        Fn.ModuleAction moduleAction13;
        String str = CtlText.AMBIENT[0];
        String[] strArr = CtlText.TRANSLATE;
        int[][] iArr = WIDE;
        moduleAction = CtlControls$$Lambda$1.instance;
        launcher(TRANSLATE, strArr, TRANSLATE, iArr, "Инструменты", moduleAction, null);
        String[] strArr2 = CtlText.ALARM;
        int[][] iArr2 = Modules.S1x1;
        moduleAction2 = CtlControls$$Lambda$2.instance;
        moduleAction3 = CtlControls$$Lambda$3.instance;
        launcher(ALARM, strArr2, ALARM, iArr2, "Часы", moduleAction2, moduleAction3);
        Modules.Info info = info(STOPWATCH, CtlText.STOPWATCH, STOPWATCH, STOPWATCH_SIZES, "Часы");
        factory = CtlControls$$Lambda$4.instance;
        Modules.register(info, factory);
        String[] strArr3 = CtlText.MAGNIFIER;
        int[][] iArr3 = Modules.S1x1;
        String str2 = CtlText.SEC_ACCESSIBILITY[0];
        moduleAction4 = CtlControls$$Lambda$5.instance;
        launcher(MAGNIFIER, strArr3, MAGNIFIER, iArr3, str2, moduleAction4, null);
        Modules.Info info2 = info(TEXT_SIZE, CtlText.TEXT_SIZE, TEXT_SIZE, Modules.SLIDER, "Экран");
        factory2 = CtlControls$$Lambda$6.instance;
        Modules.register(info2, factory2);
        String[] strArr4 = CtlText.VOICE_MEMO;
        int[][] iArr4 = Modules.S1x1;
        moduleAction5 = CtlControls$$Lambda$7.instance;
        launcher(VOICE_MEMO, strArr4, "waveform", iArr4, "Инструменты", moduleAction5, null);
        Modules.Info info3 = info(SCREEN_RECORD, CtlText.SCREEN_RECORDING, "record", Modules.S1x1, "Камера");
        factory3 = CtlControls$$Lambda$8.instance;
        Modules.register(info3, factory3);
        String[] strArr5 = CtlText.QUICK_NOTE;
        int[][] iArr5 = Modules.S1x1;
        moduleAction6 = CtlControls$$Lambda$9.instance;
        launcher(QUICK_NOTE, strArr5, QUICK_NOTE, iArr5, "Инструменты", moduleAction6, null);
        Modules.Info info4 = info(LOW_POWER, CtlText.LOW_POWER, LOW_POWER, Modules.S1x1, "Инструменты");
        factory4 = CtlControls$$Lambda$10.instance;
        Modules.register(info4, factory4);
        Modules.Info info5 = info(HOME, CtlText.HOME, "lightbulb", WIDE, "Инструменты");
        factory5 = CtlControls$$Lambda$11.instance;
        Modules.register(info5, factory5);
        String[] strArr6 = CtlText.RECOGNIZE_MUSIC;
        int[][] iArr6 = Modules.S1x1;
        moduleAction7 = CtlControls$$Lambda$12.instance;
        launcher(RECOGNIZE, strArr6, G_RECOGNIZE, iArr6, "Медиа", moduleAction7, null);
        String[] strArr7 = CtlText.SLEEP;
        int[][] iArr7 = Modules.S1x1;
        moduleAction8 = CtlControls$$Lambda$13.instance;
        launcher("ambient.sleep", strArr7, "ambient.sleep", iArr7, str, moduleAction8, null);
        String[] strArr8 = CtlText.CHILL;
        int[][] iArr8 = Modules.S1x1;
        moduleAction9 = CtlControls$$Lambda$14.instance;
        launcher("ambient.chill", strArr8, "ambient.chill", iArr8, str, moduleAction9, null);
        String[] strArr9 = CtlText.PRODUCTIVITY;
        int[][] iArr9 = Modules.S1x1;
        moduleAction10 = CtlControls$$Lambda$15.instance;
        launcher("ambient.productivity", strArr9, "ambient.productivity", iArr9, str, moduleAction10, null);
        String[] strArr10 = CtlText.WELLBEING;
        int[][] iArr10 = Modules.S1x1;
        moduleAction11 = CtlControls$$Lambda$16.instance;
        launcher("ambient.wellbeing", strArr10, "ambient.wellbeing", iArr10, str, moduleAction11, null);
        String[] strArr11 = CtlText.WALLET;
        int[][] iArr11 = Modules.S1x1;
        moduleAction12 = CtlControls$$Lambda$17.instance;
        moduleAction13 = CtlControls$$Lambda$18.instance;
        launcher(WALLET, strArr11, "wallet", iArr11, "Инструменты", moduleAction12, moduleAction13);
    }

    static /* synthetic */ void lambda$kinds$4(CCView cCView, Module module, String str) {
        Runnable runnable;
        Runnable runnable2;
        Menu width = new Menu().from(cCView, module).width(FeatureLaunchers.menuWidth(cCView, 243.0f, CtlText.t(CtlText.CREATE_ALARM), CtlText.t(CtlText.OPEN_ALARMS)));
        String t = CtlText.t(CtlText.CREATE_ALARM);
        runnable = CtlControls$$Lambda$37.instance;
        Menu item = width.item(ALARM, t, runnable);
        String t2 = CtlText.t(CtlText.OPEN_ALARMS);
        runnable2 = CtlControls$$Lambda$38.instance;
        item.item(ALARM, t2, runnable2).show(cCView);
    }

    /* JADX WARN: Multi-variable type inference failed */
    static /* synthetic */ Module lambda$kinds$6(Modules.Info info) {
        Fn.ModuleAction moduleAction;
        String str = STOPWATCH;
        moduleAction = CtlControls$$Lambda$36.instance;
        return new CtlLauncherModule(info, str, moduleAction, null, 0 == true ? 1 : 0, 0 == true ? 1 : 0) { // from class: dev.flexy.controlcenter.CtlControls.1
            @Override // dev.flexy.controlcenter.Module
            boolean step(float f, long j) {
                LaunchActions.refreshShortcuts();
                return super.step(f, j);
            }
        };
    }

    static /* synthetic */ void lambda$kinds$5(CCView cCView, Module module, String str) {
        LaunchActions.refreshShortcuts();
        LaunchActions.stopwatch();
    }

    static /* synthetic */ Module lambda$kinds$8(Modules.Info info) {
        return new CtlTextSizeModule(info);
    }

    static /* synthetic */ boolean lambda$kinds$12() {
        return Controls.now.powerSave;
    }

    static /* synthetic */ Module lambda$kinds$16(Modules.Info info) {
        Fn.Bool bool;
        Fn.ModuleAction moduleAction;
        Fn.ModuleAction moduleAction2;
        bool = CtlControls$$Lambda$32.instance;
        moduleAction = CtlControls$$Lambda$33.instance;
        ToggleModule toggleModule = new ToggleModule(info, bool, moduleAction, -13312, LOW_POWER, LOW_POWER);
        moduleAction2 = CtlControls$$Lambda$34.instance;
        return toggleModule.onHold(moduleAction2);
    }

    static /* synthetic */ void lambda$kinds$13(CCView cCView, Module module, String str) {
        lowPower(!Controls.now.powerSave);
    }

    static /* synthetic */ void lambda$kinds$15(CCView cCView, Module module, String str) {
        Runnable runnable;
        String t = CtlText.t(CtlText.BATTERY_SETTINGS);
        runnable = CtlControls$$Lambda$35.instance;
        FeatureDisplaySound.card(cCView, module, t, runnable);
    }

    static /* synthetic */ Module lambda$kinds$18(Modules.Info info) {
        Fn.ModuleAction moduleAction;
        moduleAction = CtlControls$$Lambda$31.instance;
        return new CtlLauncherModule(info, "lightbulb", moduleAction, null, CtlText.t(CtlText.HOME_SCENE), null);
    }

    static /* synthetic */ void lambda$kinds$27(CCView cCView, Module module, String str) {
        Runnable runnable;
        Runnable runnable2;
        Menu width = new Menu().from(cCView, module).width(FeatureLaunchers.menuWidth(cCView, 243.0f, CtlText.t(CtlText.OPEN_WALLET), CtlText.t(CtlText.CONTACTLESS)));
        String t = CtlText.t(CtlText.OPEN_WALLET);
        runnable = CtlControls$$Lambda$29.instance;
        Menu item = width.item("wallet", t, runnable);
        String t2 = CtlText.t(CtlText.CONTACTLESS);
        runnable2 = CtlControls$$Lambda$30.instance;
        item.item("nfc", t2, runnable2).show(cCView);
    }

    private static Modules.Info info(String str, String[] strArr, String str2, int[][] iArr, String str3) {
        CtlText.kindEn(str, strArr);
        return new Modules.Info(str, CtlControls$$Lambda$19.lambdaFactory$(strArr), str2, iArr, str3, (String) null);
    }

    private static void launcher(String str, String[] strArr, String str2, int[][] iArr, String str3, Fn.ModuleAction moduleAction, Fn.ModuleAction moduleAction2) {
        Modules.register(info(str, strArr, str2, iArr, str3), CtlControls$$Lambda$20.lambdaFactory$(str2, moduleAction, moduleAction2, str));
    }

    static /* synthetic */ Module lambda$launcher$30(String str, Fn.ModuleAction moduleAction, Fn.ModuleAction moduleAction2, String str2, Modules.Info info) {
        return new CtlLauncherModule(info, str, moduleAction, moduleAction2, null, TRANSLATE.equals(str2) ? CtlControls$$Lambda$28.instance : null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Module screenRecording(Modules.Info info) {
        String str = CtlTiles.installed("custom(com.samsung.android.app.smartcapture/com.samsung.android.app.screenrecorder.view.RecordScreenTile)") ? "custom(com.samsung.android.app.smartcapture/com.samsung.android.app.screenrecorder.view.RecordScreenTile)" : SCREEN_RECORD;
        final EditTiles.Mirror mirror = EditTiles.mirror(str);
        return new ToggleModule(info, CtlControls$$Lambda$21.lambdaFactory$(mirror), CtlControls$$Lambda$22.lambdaFactory$(mirror, str), -51140, "record", "record.on") { // from class: dev.flexy.controlcenter.CtlControls.2
            @Override // dev.flexy.controlcenter.Module
            boolean step(float f, long j) {
                EditTiles.refreshSoon(mirror);
                return super.step(f, j);
            }
        }.onHold(CtlControls$$Lambda$23.lambdaFactory$(mirror));
    }

    static /* synthetic */ boolean lambda$screenRecording$31(EditTiles.Mirror mirror) {
        return mirror.state == 2;
    }

    static /* synthetic */ void lambda$screenRecording$32(EditTiles.Mirror mirror, String str, CCView cCView, Module module, String str2) {
        Runnable runnable;
        boolean z = mirror.state != 2;
        if (CtlTiles.click(str) || (!SCREEN_RECORD.equals(str) && CtlTiles.click(SCREEN_RECORD))) {
            if (z) {
                Handler handler = RECORD_MAIN;
                runnable = CtlControls$$Lambda$27.instance;
                handler.postDelayed(runnable, RECORD_COLLAPSE_MS);
                return;
            }
            return;
        }
        LaunchActions.logOnce("ctl: no screen recorder tile took the tap (its long press instead)", null);
        EditTiles.openSettings(mirror);
    }

    static String[] galleryText(String str) {
        if (TRANSLATE.equals(str)) {
            return new String[]{CtlText.t(CtlText.TRANSLATE), translateLanguage()};
        }
        if (HOME.equals(str)) {
            return new String[]{CtlText.t(CtlText.HOME_SCENE), null};
        }
        return null;
    }

    static Collection<String> backingSpecs(Layout layout) {
        HashSet hashSet = new HashSet();
        try {
            Iterator<List<Layout.Placement>> it = layout.pages.iterator();
            while (it.hasNext()) {
                Iterator<Layout.Placement> it2 = it.next().iterator();
                while (it2.hasNext()) {
                    if (SCREEN_RECORD.equals(it2.next().id)) {
                        hashSet.add("custom(com.samsung.android.app.smartcapture/com.samsung.android.app.screenrecorder.view.RecordScreenTile)");
                        hashSet.add(SCREEN_RECORD);
                    }
                }
            }
        } catch (Throwable th) {
            XLog.e("ctl: backing tiles", th);
        }
        return hashSet;
    }

    private static boolean startFirst(Intent... intentArr) {
        Intent first = Launch.first(intentArr);
        return first != null && Launch.start(first);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void translate() {
        if (!CtlApps.start(TRANSLATE) && !CtlTiles.click("custom(com.samsung.android.app.interpreter/.interpretation.view.InterpreterQuickTileService)") && !startFirst(Launch.app(GOOGLE_TRANSLATE), Launch.app(INTERPRETER))) {
            LaunchActions.logOnce("ctl: nothing translates", null);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static String translateLanguage() {
        Locale locale = Locale.getDefault();
        if (locale != langLocale) {
            langLocale = locale;
            String displayLanguage = locale.getDisplayLanguage(locale);
            if (!displayLanguage.isEmpty()) {
                displayLanguage = displayLanguage.substring(0, 1).toUpperCase(locale) + displayLanguage.substring(1);
            }
            langName = displayLanguage;
        }
        return langName;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void alarms() {
        Intent intent = new Intent("android.intent.action.SHOW_ALARMS");
        if (!startFirst(new Intent(intent).setPackage(CLOCK), intent, Launch.app(CLOCK))) {
            LaunchActions.logOnce("ctl: no alarms screen", null);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void magnifier() {
        if (!CtlApps.start(MAGNIFIER)) {
            try {
                Controls.background().post(CtlControls$$Lambda$24.instance);
            } catch (Throwable th) {
                XLog.e("ctl: magnifier", th);
            }
        }
    }

    static /* synthetic */ void lambda$magnifier$35() {
        Intent intent = null;
        try {
            intent = mainActivity(CAMERA, "magnif");
            if (intent == null) {
                intent = mainActivity("com.samsung.accessibility", "magnif");
            }
        } catch (Throwable th) {
            LaunchActions.logOnce("ctl: magnifier lookup", th);
        }
        Controls.handler().post(CtlControls$$Lambda$26.lambdaFactory$(intent));
    }

    static /* synthetic */ void lambda$magnifier$34(Intent intent) {
        if ((intent == null || !Launch.start(intent)) && !startFirst(Launch.app(GOOGLE_MAGNIFIER), new Intent("android.settings.ACCESSIBILITY_SETTINGS"))) {
            LaunchActions.logOnce("ctl: no magnifier", null);
        }
    }

    private static Intent mainActivity(String str, String str2) {
        List<ResolveInfo> queryIntentActivities = Controls.context().getPackageManager().queryIntentActivities(new Intent("android.intent.action.MAIN").setPackage(str), 0);
        if (queryIntentActivities == null) {
            return null;
        }
        for (ResolveInfo resolveInfo : queryIntentActivities) {
            if (resolveInfo.activityInfo != null && resolveInfo.activityInfo.exported && resolveInfo.activityInfo.name.toLowerCase(Locale.ROOT).contains(str2)) {
                return new Intent("android.intent.action.MAIN").setComponent(new ComponentName(resolveInfo.activityInfo.packageName, resolveInfo.activityInfo.name));
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void voiceMemo() {
        if (!CtlApps.start(VOICE_MEMO) && !startFirst(Launch.app(VOICE_RECORDER), new Intent("android.provider.MediaStore.RECORD_SOUND"))) {
            LaunchActions.logOnce("ctl: no voice recorder", null);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void quickNote() {
        if (!CtlApps.start(QUICK_NOTE) && !CtlTiles.click("custom(com.samsung.android.app.notes/com.samsung.android.support.senl.nt.app.quicknote.QuickNoteTileService)")) {
            Intent intent = new Intent("android.intent.action.CREATE_NOTE");
            if (!startFirst(new Intent(intent).setPackage(NOTES), Launch.app(NOTES), intent)) {
                LaunchActions.logOnce("ctl: no notes app", null);
            }
        }
    }

    static void lowPower(boolean z) {
        if (!CtlTiles.click("custom(com.samsung.android.lool/com.samsung.android.sm.battery.ui.mode.BatteryModeTile)") && !CtlTiles.click("battery")) {
            try {
                Controls.background().post(CtlControls$$Lambda$25.lambdaFactory$(z));
            } catch (Throwable th) {
                XLog.e("ctl: power saving", th);
            }
        }
    }

    static /* synthetic */ void lambda$lowPower$36(boolean z) {
        try {
            PowerManager powerManager = (PowerManager) Controls.context().getSystemService(PowerManager.class);
            powerManager.getClass().getMethod("setPowerSaveModeEnabled", Boolean.TYPE).invoke(powerManager, Boolean.valueOf(z));
        } catch (Throwable th) {
            XLog.e("ctl: power saving", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void batterySettings() {
        if (!startFirst(new Intent("android.settings.BATTERY_SAVER_SETTINGS"), new Intent("android.intent.action.POWER_USAGE_SUMMARY"))) {
            LaunchActions.logOnce("ctl: no battery settings", null);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void home() {
        if (!CtlApps.start(HOME) && !startFirst(Launch.app(SMARTTHINGS)) && !CtlTiles.click("DeviceControl") && !startFirst(Launch.app(GOOGLE_HOME))) {
            LaunchActions.logOnce("ctl: no home app", null);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void wallet() {
        if (!CtlApps.start(WALLET) && !startFirst(Launch.app(GOOGLE_WALLET), Launch.app(SAMSUNG_WALLET)) && !startFirst(new Intent("android.settings.NFC_PAYMENT_SETTINGS"))) {
            LaunchActions.logOnce("ctl: no wallet app", null);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void walletSettings() {
        if (!startFirst(new Intent("android.settings.NFC_PAYMENT_SETTINGS"), new Intent("android.settings.NFC_SETTINGS"))) {
            LaunchActions.logOnce("ctl: no contactless payment settings", null);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void recognizeMusic() {
        if (!CtlApps.start(RECOGNIZE) && !startFirst(new Intent("com.shazam.android.intent.actions.START_TAGGING").setPackage(SHAZAM), Launch.app(SHAZAM)) && !CtlTiles.click("custom(com.google.android.googlequicksearchbox/com.google.android.apps.search.soundsearch.quicksettings.SoundSearchTileService)") && !startFirst(new Intent("com.google.android.googlequicksearchbox.MUSIC_SEARCH"))) {
            LaunchActions.logOnce("ctl: nothing recognizes music", null);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void ambient(String str) {
        String str2;
        Intent putExtra = new Intent("android.media.action.MEDIA_PLAY_FROM_SEARCH").putExtra("query", str).putExtra("android.intent.extra.focus", "vnd.android.cursor.item/*");
        try {
            str2 = Media.packageName();
        } catch (Throwable th) {
            str2 = null;
        }
        ArrayList arrayList = new ArrayList();
        if (str2 != null) {
            arrayList.add(new Intent(putExtra).setPackage(str2));
        }
        arrayList.add(putExtra);
        arrayList.add(Intent.makeMainSelectorActivity("android.intent.action.MAIN", "android.intent.category.APP_MUSIC"));
        if (!startFirst((Intent[]) arrayList.toArray(new Intent[0]))) {
            LaunchActions.logOnce("ctl: no music app", null);
        }
    }

    static void fontSettings() {
        if (!CtlTiles.click("font_scaling") && !startFirst(new Intent("android.settings.DISPLAY_SETTINGS"))) {
            LaunchActions.logOnce("ctl: no font settings", null);
        }
    }
}
