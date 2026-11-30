package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
final class Modules {
    private static boolean registered;
    private static final Map<String, Info> INFO = new LinkedHashMap();
    private static final Map<String, Fn.Factory> FACTORY = new LinkedHashMap();
    static final int[][] S1x1 = {new int[]{1, 1}, new int[]{2, 1}};
    static final int[][] SLIDER = {new int[]{1, 2}, new int[]{2, 2}, new int[]{1, 4}, new int[]{2, 4}};
    static final int[][] PLATTER = {new int[]{2, 2}, new int[]{4, 2}, new int[]{4, 4}, new int[]{4, 6}, new int[]{4, 8}};
    static final int[][] MEDIA = {new int[]{2, 2}, new int[]{4, 1}, new int[]{4, 2}, new int[]{4, 4}, new int[]{4, 6}, new int[]{4, 7}, new int[]{4, 8}};
    static final int[][] FOCUS = {new int[]{2, 1}, new int[]{1, 1}, new int[]{2, 2}};
    static final int[][] MIRRORING = {new int[]{1, 1}, new int[]{2, 1}, new int[]{2, 2}};

    static final class Info {
        final String glyph;
        final String kind;
        final String pageGlyph;
        final String section;
        final int[][] sizes;
        String title;
        final Fn.Str titleFn;

        Info(String str, String str2, String str3, int[][] iArr, String str4, String str5) {
            this(str, str2, null, str3, iArr, str4, str5);
        }

        Info(String str, Fn.Str str2, String str3, int[][] iArr, String str4, String str5) {
            this(str, null, str2, str3, iArr, str4, str5);
        }

        private Info(String str, String str2, Fn.Str str3, String str4, int[][] iArr, String str5, String str6) {
            this.kind = str;
            this.titleFn = str3;
            this.title = str2;
            if (str3 != null) {
                relocalize();
            }
            this.glyph = str4;
            this.sizes = iArr;
            this.section = str5;
            this.pageGlyph = str6;
        }

        void relocalize() {
            if (this.titleFn != null) {
                try {
                    String str = this.titleFn.get();
                    if (str != null) {
                        this.title = str;
                    }
                } catch (Throwable th) {
                    XLog.e("kind title " + this.kind, th);
                }
                if (this.title == null) {
                    this.title = this.kind;
                }
            }
        }

        int defaultW() {
            return this.sizes[0][0];
        }

        int defaultH() {
            return this.sizes[0][1];
        }

        boolean allows(int i, int i2) {
            for (int[] iArr : this.sizes) {
                if (iArr[0] == i && iArr[1] == i2) {
                    return true;
                }
            }
            return false;
        }
    }

    private Modules() {
    }

    static void register(Info info, Fn.Factory factory) {
        INFO.put(info.kind, info);
        FACTORY.put(info.kind, factory);
    }

    static Info info(String str) {
        return INFO.get(str);
    }

    static void relocalize() {
        for (Info info : INFO.values()) {
            if (info != null) {
                info.relocalize();
            }
        }
    }

    static List<Info> all() {
        return new ArrayList(INFO.values());
    }

    static Module create(String str) {
        Info info = INFO.get(str);
        Fn.Factory factory = FACTORY.get(str);
        if (info == null || factory == null) {
            return null;
        }
        try {
            return factory.create(info);
        } catch (Throwable th) {
            XLog.e("module " + str, th);
            return null;
        }
    }

    static void ensureRegistered() {
        if (!registered) {
            registered = true;
            try {
                registerBuiltIns();
            } catch (Throwable th) {
                XLog.e("built-in modules", th);
            }
            Features.register();
        }
    }

    static void registerBuiltIns() {
        Fn.Str str;
        Fn.Factory factory;
        Fn.Str str2;
        Fn.Factory factory2;
        Fn.Str str3;
        Fn.Factory factory3;
        Fn.Str str4;
        Fn.Factory factory4;
        Fn.Str str5;
        Fn.Factory factory5;
        Fn.Str str6;
        Fn.Factory factory6;
        Fn.Str str7;
        Fn.Factory factory7;
        Fn.Str str8;
        Fn.Factory factory8;
        Fn.Str str9;
        Fn.Factory factory9;
        Fn.Str str10;
        Fn.Factory factory10;
        Fn.Str str11;
        Fn.Factory factory11;
        Fn.Str str12;
        Fn.Factory factory12;
        Fn.Str str13;
        Fn.Factory factory13;
        try {
            StateGlyphs.register();
        } catch (Throwable th) {
            XLog.e("state glyphs", th);
        }
        str = Modules$$Lambda$1.instance;
        Info info = new Info("connectivity", str, "antenna", PLATTER, "Подключения", "antenna");
        factory = Modules$$Lambda$2.instance;
        register(info, factory);
        str2 = Modules$$Lambda$3.instance;
        Info info2 = new Info("nowplaying", str2, "music.notes", MEDIA, "Медиа", "music.notes");
        factory2 = Modules$$Lambda$4.instance;
        register(info2, factory2);
        str3 = Modules$$Lambda$5.instance;
        Info info3 = new Info("rotation", str3, "rotation.locked", S1x1, (String) null, (String) null);
        factory3 = Modules$$Lambda$6.instance;
        register(info3, factory3);
        str4 = Modules$$Lambda$7.instance;
        Info info4 = new Info("silent", str4, "bell.slash", S1x1, (String) null, (String) null);
        factory4 = Modules$$Lambda$8.instance;
        register(info4, factory4);
        str5 = Modules$$Lambda$9.instance;
        Info info5 = new Info("brightness", str5, "sun.max", SLIDER, (String) null, (String) null);
        factory5 = Modules$$Lambda$10.instance;
        register(info5, factory5);
        str6 = Modules$$Lambda$11.instance;
        Info info6 = new Info("volume", str6, "speaker.wave.3", SLIDER, (String) null, (String) null);
        factory6 = Modules$$Lambda$12.instance;
        register(info6, factory6);
        str7 = Modules$$Lambda$13.instance;
        Info info7 = new Info("focus", str7, "moon", FOCUS, (String) null, (String) null);
        factory7 = Modules$$Lambda$14.instance;
        register(info7, factory7);
        str8 = Modules$$Lambda$15.instance;
        Info info8 = new Info("flashlight", str8, "flashlight.on", S1x1, (String) null, (String) null);
        factory8 = Modules$$Lambda$16.instance;
        register(info8, factory8);
        str9 = Modules$$Lambda$17.instance;
        Info info9 = new Info("timer", str9, "timer", S1x1, (String) null, (String) null);
        factory9 = Modules$$Lambda$18.instance;
        register(info9, factory9);
        str10 = Modules$$Lambda$19.instance;
        Info info10 = new Info("calculator", str10, "calculator", S1x1, (String) null, (String) null);
        factory10 = Modules$$Lambda$20.instance;
        register(info10, factory10);
        str11 = Modules$$Lambda$21.instance;
        Info info11 = new Info("camera", str11, "camera", S1x1, (String) null, (String) null);
        factory11 = Modules$$Lambda$22.instance;
        register(info11, factory11);
        str12 = Modules$$Lambda$23.instance;
        Info info12 = new Info("mirroring", str12, "mirroring", MIRRORING, (String) null, (String) null);
        factory12 = Modules$$Lambda$24.instance;
        register(info12, factory12);
        str13 = Modules$$Lambda$25.instance;
        Info info13 = new Info("scanner", str13, "qrcode", S1x1, (String) null, (String) null);
        factory13 = Modules$$Lambda$26.instance;
        register(info13, factory13);
    }

    static /* synthetic */ Module lambda$registerBuiltIns$1(Info info) {
        return new ConnectivityModule(info);
    }

    static /* synthetic */ Module lambda$registerBuiltIns$3(Info info) {
        return new NowPlayingModule(info);
    }

    static /* synthetic */ boolean lambda$registerBuiltIns$5() {
        return Controls.now.rotationLocked;
    }

    static /* synthetic */ Module lambda$registerBuiltIns$8(Info info) {
        Fn.Bool bool;
        Fn.ModuleAction moduleAction;
        Fn.ModuleAction moduleAction2;
        bool = Modules$$Lambda$33.instance;
        moduleAction = Modules$$Lambda$34.instance;
        ToggleModule toggleModule = new ToggleModule(info, bool, moduleAction, -51140, "rotation", "rotation.locked");
        moduleAction2 = Modules$$Lambda$35.instance;
        return toggleModule.onHold(moduleAction2);
    }

    static /* synthetic */ void lambda$registerBuiltIns$6(CCView cCView, Module module, String str) {
        Controls.setRotationLocked(!Controls.now.rotationLocked);
    }

    static /* synthetic */ boolean lambda$registerBuiltIns$10() {
        return Controls.now.silent;
    }

    static /* synthetic */ Module lambda$registerBuiltIns$13(Info info) {
        Fn.Bool bool;
        Fn.ModuleAction moduleAction;
        Fn.ModuleAction moduleAction2;
        bool = Modules$$Lambda$30.instance;
        moduleAction = Modules$$Lambda$31.instance;
        ToggleModule toggleModule = new ToggleModule(info, bool, moduleAction, -51140, "bell", "bell.slash");
        moduleAction2 = Modules$$Lambda$32.instance;
        return toggleModule.onHold(moduleAction2);
    }

    static /* synthetic */ void lambda$registerBuiltIns$11(CCView cCView, Module module, String str) {
        Controls.setSilent(!Controls.now.silent);
    }

    static /* synthetic */ Module lambda$registerBuiltIns$15(Info info) {
        return new SliderModule(info, true);
    }

    static /* synthetic */ Module lambda$registerBuiltIns$17(Info info) {
        return new SliderModule(info, false);
    }

    static /* synthetic */ Module lambda$registerBuiltIns$19(Info info) {
        return new FocusModule(info);
    }

    static /* synthetic */ Module lambda$registerBuiltIns$24(Info info) {
        Fn.Bool bool;
        Fn.ModuleAction moduleAction;
        Fn.ModuleAction moduleAction2;
        bool = Modules$$Lambda$27.instance;
        moduleAction = Modules$$Lambda$28.instance;
        ToggleModule toggleModule = new ToggleModule(info, bool, moduleAction, -16742145, "flashlight", "flashlight.on");
        moduleAction2 = Modules$$Lambda$29.instance;
        return toggleModule.onHold(moduleAction2);
    }

    static /* synthetic */ void lambda$registerBuiltIns$22(CCView cCView, Module module, String str) {
        Controls.setTorch(!Controls.torch());
    }

    static /* synthetic */ Module lambda$registerBuiltIns$26(Info info) {
        return new LauncherModule(info, "timer");
    }

    static /* synthetic */ Module lambda$registerBuiltIns$28(Info info) {
        return new LauncherModule(info, "calculator");
    }

    static /* synthetic */ Module lambda$registerBuiltIns$30(Info info) {
        return new LauncherModule(info, "camera");
    }

    static /* synthetic */ Module lambda$registerBuiltIns$32(Info info) {
        return new LauncherModule(info, "mirroring");
    }

    static /* synthetic */ Module lambda$registerBuiltIns$34(Info info) {
        return new LauncherModule(info, "qrcode");
    }
}
