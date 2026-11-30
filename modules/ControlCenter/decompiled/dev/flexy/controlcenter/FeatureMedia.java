package dev.flexy.controlcenter;

import android.app.KeyguardManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.graphics.RectF;
import android.media.session.MediaController;
import android.os.Handler;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.HashSet;
import java.util.Set;

/* loaded from: classes.dex */
final class FeatureMedia {
    static final String AIRPODS = "media.airpods";
    static final String AIRPODS_3 = "media.airpods.gen3";
    static final String AIRPODS_MAX = "media.airpodsmax";
    static final String AIRPODS_PRO = "media.airpodspro";
    static final String BEATS_BUDS = "media.beats.studiobuds";
    static final String BEATS_HEADPHONES = "media.beats.headphones";
    private static final String DETAIL = "com.android.systemui.qs.tiles.detail.MediaOutputDetailAdapter";
    private static final String DIALOG_ACTION = "com.android.systemui.action.LAUNCH_MEDIA_OUTPUT_DIALOG";
    static final String EARBUDS = "media.earbuds";
    private static final int FROM_NOW_BAR = 60;
    private static final String OPEN_ACTION = "com.android.systemui.action.OPEN_MEDIA_OUTPUT";
    static final String OTHER_GLYPH = "media.speakers.tv";
    private static final String SCENE = "com.android.systemui.samsung.quicksetting.ui.details.MediaOutputScene";
    static final String SPEAKER_MIN = "media.speaker.min";
    private static final String SYSTEM_DIALOG_ACTION = "com.android.systemui.action.LAUNCH_SYSTEM_MEDIA_OUTPUT_DIALOG";
    private static volatile WeakReference<Object> detail;
    private static volatile WeakReference<Object> scene;
    private static final Set<String> LOGGED = new HashSet();
    private static final RectF ANCHOR = new RectF();

    static final class T {
        static String CAST;
        static String DOCK;
        static String EXTERNAL;
        static String HEADPHONES;
        static String HEADSET;
        static String HEARING_AIDS;
        static String MEDIA_OUTPUT;
        static String OPEN_APP;
        static String OTHER_1;
        static String OTHER_2;
        private static final String[][] OUTPUTS = {new String[]{"Этот телефон", "This Phone"}, new String[]{"Наушники", "Headphones"}, new String[]{"Гарнитура", "Headset"}, new String[]{"USB-аудиоустройство", "USB Audio"}, new String[]{"Внешнее устройство", "External Device"}, new String[]{"Колонка с док-станцией", "Dock Speaker"}, new String[]{"Слуховые аппараты", "Hearing Aids"}, new String[]{"Трансляция", "Cast"}};
        static String THIS_PHONE;
        static String USB_AUDIO;

        private T() {
        }

        static {
            load();
        }

        static void load() {
            THIS_PHONE = Lang.t(OUTPUTS[0]);
            HEADPHONES = Lang.t(OUTPUTS[1]);
            HEADSET = Lang.t(OUTPUTS[2]);
            USB_AUDIO = Lang.t(OUTPUTS[3]);
            EXTERNAL = Lang.t(OUTPUTS[4]);
            DOCK = Lang.t(OUTPUTS[5]);
            HEARING_AIDS = Lang.t(OUTPUTS[6]);
            CAST = Lang.t(OUTPUTS[7]);
            MEDIA_OUTPUT = mediaOutput();
            OTHER_1 = Lang.t("Другие колонки", "Control Other");
            OTHER_2 = Lang.t("и телевизоры", "Speakers & TVs");
            OPEN_APP = Lang.t("Открыть приложение", "Open App");
        }

        static String relocalize(String str) {
            if (str == null) {
                return null;
            }
            for (String[] strArr : OUTPUTS) {
                if (Lang.isAny(str, strArr)) {
                    return Lang.t(strArr);
                }
            }
            return str;
        }

        static String mediaOutput() {
            return Lang.t("Вывод медиаданных", "Media Output");
        }

        static String open(String str) {
            if (str == null) {
                return OPEN_APP;
            }
            switch (Lang.lang()) {
                case 1:
                    return "Открыть «" + str + "»";
                case 2:
                default:
                    return "Open “" + str + "”";
                case 3:
                    return "Abrir «" + str + "»";
                case 4:
                    return "Abrir “" + str + "”";
                case 5:
                    return "Buka “" + str + "”";
                case 6:
                    return "فتح «" + str + "»";
            }
        }
    }

    private FeatureMedia() {
    }

    static void installHooks(ClassLoader classLoader) {
        catchOwner(classLoader, SCENE, true);
        catchOwner(classLoader, DETAIL, false);
    }

    private static void catchOwner(ClassLoader classLoader, String str, boolean z) {
        try {
            XposedBridge.hookAllConstructors(Class.forName(str, false, classLoader), SafeHook.after("media output owner", FeatureMedia$$Lambda$1.lambdaFactory$(z, str)));
        } catch (ClassNotFoundException e) {
            logOnce("media: no " + str + (z ? " (One UI 8.0), the detail adapter's output window instead" : ""), z ? null : e);
        } catch (Throwable th) {
            logOnce("media: no " + str, th);
        }
    }

    static /* synthetic */ void lambda$catchOwner$0(boolean z, String str, XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        WeakReference<Object> weakReference = new WeakReference<>(methodHookParam.thisObject);
        if (!z) {
            detail = weakReference;
        } else {
            scene = weakReference;
        }
    }

    static void register() {
        Fn.Factory factory;
        Fn.Str str;
        registerGlyphs();
        Modules.Info info = Modules.info("nowplaying");
        if (info == null) {
            str = FeatureMedia$$Lambda$2.instance;
            info = new Modules.Info("nowplaying", str, "music.notes", Modules.MEDIA, "Медиа", "music.notes");
        }
        factory = FeatureMedia$$Lambda$3.instance;
        Modules.register(info, factory);
        try {
            MediaRoute.install(Controls.context());
        } catch (Throwable th) {
            logOnce("media route install", th);
        }
    }

    static /* synthetic */ Module lambda$register$2(Modules.Info info) {
        return new MediaModule(info);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static String outputGlyph() {
        return MediaRoute.glyph();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static String outputName() {
        return MediaRoute.name();
    }

    static void onTap(CCView cCView, Module module, String str) {
        if (str == null) {
            if (!page(module)) {
                MediaExpanded.show(cCView, module);
            }
            return;
        }
        switch (str) {
            case "artwork":
            case "title":
                if (Media.packageName() == null) {
                    if (!page(module)) {
                        MediaExpanded.show(cCView, module);
                        break;
                    }
                } else {
                    openApp();
                    break;
                }
                break;
            case "output":
            case "other":
                openOutput();
                break;
            case "more":
                float moreAnchor = (cCView.landscape() && (module instanceof MediaModule)) ? ((MediaModule) module).moreAnchor(cCView, ANCHOR) : -1.0f;
                showMore(cCView, moreAnchor > 0.0f ? new Menu().from(ANCHOR, moreAnchor) : new Menu().fromPart(cCView, module, "more"));
                break;
        }
    }

    static void onLongPress(CCView cCView, Module module, String str) {
        if (!page(module)) {
            MediaExpanded.show(cCView, module);
        }
    }

    private static boolean page(Module module) {
        return module != null && module.h >= 3;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void openApp() {
        MediaController controller = Media.controller();
        String packageName = Media.packageName();
        if (controller != null && packageName != null) {
            Object obj = Launch.starter;
            if (obj != null) {
                try {
                    PendingIntent sessionActivity = controller.getSessionActivity();
                    if (sessionActivity != null) {
                        method(obj.getClass(), "postStartActivityDismissingKeyguard", PendingIntent.class).invoke(obj, sessionActivity);
                        return;
                    }
                } catch (Throwable th) {
                    logOnce("media: session activity", th);
                }
            }
            Launch.open(packageName);
        }
    }

    static void showMore(CCView cCView, Menu menu) {
        Runnable runnable;
        String packageName = Media.packageName();
        float f = 0.0f;
        if (packageName != null) {
            String open = T.open(MediaRoute.label(packageName));
            menu.item("music.notes", open, FeatureMedia$$Lambda$4.instance);
            f = textPt(cCView, open);
        }
        String outputGlyph = NowPlayingModule.outputGlyph();
        String str = T.MEDIA_OUTPUT;
        runnable = FeatureMedia$$Lambda$5.instance;
        menu.item(outputGlyph, str, runnable);
        float max = Math.max(f, textPt(cCView, T.MEDIA_OUTPUT)) + 62.7f + 16.0f + 2.0f;
        float screenWidth = (cCView.screenWidth() / cCView.pt()) - 32.0f;
        if (max > 243.0f) {
            menu.width(Math.min(max, Math.max(243.0f, screenWidth)));
        }
        menu.show(cCView);
    }

    private static float textPt(CCView cCView, String str) {
        return cCView.text(17.0f, 400, -1).measureText(str) / cCView.pt();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void openOutput() {
        openOutput(Media.packageName());
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x002d  */
    /* JADX WARN: Removed duplicated region for block: B:15:0x0053  */
    /* JADX WARN: Removed duplicated region for block: B:18:0x0069  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x0066  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static void openOutput(String str) {
        boolean z;
        Handler handler;
        KeyguardManager keyguardManager;
        boolean z2;
        if (str == null) {
            str = Media.packageName();
        }
        boolean lockScreenUp = CCHost.lockScreenUp();
        try {
            keyguardManager = (KeyguardManager) Controls.context().getSystemService(KeyguardManager.class);
        } catch (Throwable th) {
            logOnce("media output: keyguard", th);
            z = lockScreenUp;
        }
        if (keyguardManager != null) {
            if (keyguardManager.isKeyguardLocked()) {
                z2 = true;
                z = z2 | lockScreenUp;
                Intent putExtra = new Intent(OPEN_ACTION).setPackage("com.android.systemui").putExtra("extra_cp_package", str == null ? str : "").putExtra("android.intent.extra.PACKAGE_NAME", str).putExtra("extra_from", FROM_NOW_BAR).putExtra("extra_isOccluded", z);
                Launch.collapse();
                Runnable lambdaFactory$ = FeatureMedia$$Lambda$6.lambdaFactory$(putExtra, str);
                handler = Controls.handler();
                if (handler != null) {
                    lambdaFactory$.run();
                    return;
                } else {
                    handler.post(lambdaFactory$);
                    return;
                }
            }
        }
        z2 = false;
        z = z2 | lockScreenUp;
        Intent putExtra2 = new Intent(OPEN_ACTION).setPackage("com.android.systemui").putExtra("extra_cp_package", str == null ? str : "").putExtra("android.intent.extra.PACKAGE_NAME", str).putExtra("extra_from", FROM_NOW_BAR).putExtra("extra_isOccluded", z);
        Launch.collapse();
        Runnable lambdaFactory$2 = FeatureMedia$$Lambda$6.lambdaFactory$(putExtra2, str);
        handler = Controls.handler();
        if (handler != null) {
        }
    }

    static /* synthetic */ void lambda$openOutput$5(Intent intent, String str) {
        try {
            boolean z = showWindow(intent, scene) || showWindow(intent, detail);
            if (!z) {
                z = aospDialog(str);
            }
            if (!z) {
                Launch.settings("android.settings.SOUND_SETTINGS");
            }
        } catch (Throwable th) {
            logOnce("media output: show", th);
        }
    }

    private static boolean showWindow(Intent intent, WeakReference<Object> weakReference) {
        Object obj = weakReference != null ? weakReference.get() : null;
        if (obj == null) {
            return false;
        }
        try {
            Object obj2 = Sys.get(obj, "mediaOutputWindowFactory");
            if (obj2 == null) {
                if (showProvided(intent, obj)) {
                    return true;
                }
                logOnce("media output: no factory in " + obj.getClass().getSimpleName(), null);
                return false;
            }
            Object obj3 = Sys.get(obj, "context");
            Context context = obj3 instanceof Context ? (Context) obj3 : Controls.context();
            try {
                Method method = method(method(obj2.getClass(), "create", Context.class).getReturnType(), "show", Intent.class);
                Object invoke = method(obj2.getClass(), "create", Context.class).invoke(obj2, context);
                if (invoke == null) {
                    return false;
                }
                method.invoke(invoke, intent);
                return true;
            } catch (Throwable th) {
                context.sendBroadcast(intent);
                return true;
            }
        } catch (Throwable th2) {
            logOnce("media output window", th2);
            return false;
        }
    }

    private static boolean showProvided(Intent intent, Object obj) throws Exception {
        Object invoke;
        Object obj2 = Sys.get(obj, "mediaOutputWindowProvider");
        if (obj2 == null || (invoke = method(obj2.getClass(), "get", new Class[0]).invoke(obj2, new Object[0])) == null) {
            return false;
        }
        method(invoke.getClass(), "show", Intent.class).invoke(invoke, intent);
        logOnce("media output: One UI 8.0 path, MediaOutputDetailAdapter.mediaOutputWindowProvider's window", null);
        return true;
    }

    private static Method method(Class<?> cls, String str, Class<?>... clsArr) throws NoSuchMethodException {
        try {
            Method method = cls.getMethod(str, clsArr);
            method.setAccessible(true);
            return method;
        } catch (NoSuchMethodException e) {
            while (cls != null) {
                try {
                    Method declaredMethod = cls.getDeclaredMethod(str, clsArr);
                    declaredMethod.setAccessible(true);
                    return declaredMethod;
                } catch (NoSuchMethodException e2) {
                    cls = cls.getSuperclass();
                }
            }
            throw e;
        }
    }

    private static boolean aospDialog(String str) {
        try {
            Intent intent = new Intent(str != null ? DIALOG_ACTION : SYSTEM_DIALOG_ACTION).setPackage("com.android.systemui");
            if (str != null) {
                intent.putExtra("package_name", str);
            }
            Controls.context().sendBroadcast(intent);
            return true;
        } catch (Throwable th) {
            logOnce("media output dialog", th);
            return false;
        }
    }

    static String budsGlyph(String str) {
        if (str == null) {
            return null;
        }
        if (str.contains("airpods")) {
            return str.contains("max") ? AIRPODS_MAX : str.contains("pro") ? AIRPODS_PRO : (str.contains("3") || str.contains("4")) ? AIRPODS_3 : AIRPODS;
        }
        if (str.contains("beats")) {
            return (str.contains("bud") || str.contains("fit") || str.contains("powerbeats")) ? BEATS_BUDS : BEATS_HEADPHONES;
        }
        if (str.contains("buds") || str.contains("pods") || str.contains("earbud") || str.contains("earphone")) {
            return AIRPODS_PRO;
        }
        return null;
    }

    private static void registerGlyphs() {
        GlyphData.alias(AIRPODS, EARBUDS);
        GlyphData.alias(AIRPODS_3, EARBUDS);
        GlyphData.alias(AIRPODS_PRO, EARBUDS);
        GlyphData.alias(BEATS_BUDS, EARBUDS);
        GlyphData.alias(AIRPODS_MAX, "headphones");
        GlyphData.alias(BEATS_HEADPHONES, "headphones");
        Symbols.add(AIRPODS, "airpods", 1050597);
        Symbols.add(AIRPODS_3, "airpods.gen3", 1052961);
        Symbols.add(AIRPODS_PRO, "airpodspro", 1051319);
        Symbols.add(AIRPODS_MAX, "airpodsmax", 1052345);
        Symbols.add(BEATS_BUDS, "beats.studiobuds", 1052578);
        Symbols.add(BEATS_HEADPHONES, "beats.headphones", 1052333);
        Symbols.add(EARBUDS, "earbuds", 1052216);
        GlyphData.alias(SPEAKER_MIN, "speaker");
        Symbols.add(SPEAKER_MIN, "speaker.fill", 1049249);
        GlyphData.add(EARBUDS, false, "M7.4 4.9A3.6 3.6 0 0 1 7.4 12.1A3.6 3.6 0 0 1 7.4 4.9ZM8.6 8.5A1.2 1.2 0 0 1 9.8 9.7V18.3A1.2 1.2 0 0 1 7.4 18.3V9.7A1.2 1.2 0 0 1 8.6 8.5ZM16.6 4.9A3.6 3.6 0 0 1 16.6 12.1A3.6 3.6 0 0 1 16.6 4.9ZM15.4 8.5A1.2 1.2 0 0 1 16.6 9.7V18.3A1.2 1.2 0 0 1 14.2 18.3V9.7A1.2 1.2 0 0 1 15.4 8.5Z", null, 0.0f);
        GlyphData.add(OTHER_GLYPH, false, "M3 4H14A2 2 0 0 1 16 6V12.5A2 2 0 0 1 14 14.5H3A2 2 0 0 1 1 12.5V6A2 2 0 0 1 3 4ZM6.3 16H10.7A0.8 0.8 0 0 1 10.7 17.6H6.3A0.8 0.8 0 0 1 6.3 16ZM19.3 6.5H21.2A1.8 1.8 0 0 1 23 8.3V18.2A1.8 1.8 0 0 1 21.2 20H19.3A1.8 1.8 0 0 1 17.5 18.2V8.3A1.8 1.8 0 0 1 19.3 6.5ZM20.25 13.7A1.9 1.9 0 0 0 20.25 17.5A1.9 1.9 0 0 0 20.25 13.7ZM20.25 9.3A0.9 0.9 0 0 0 20.25 11.1A0.9 0.9 0 0 0 20.25 9.3Z", null, 0.0f);
    }

    static void logOnce(String str, Throwable th) {
        synchronized (LOGGED) {
            if (LOGGED.add(str)) {
                if (th == null) {
                    XLog.i(str);
                } else {
                    XLog.e(str, th);
                }
            }
        }
    }
}
