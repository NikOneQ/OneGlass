package dev.flexy.controlcenter;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.ServiceInfo;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.SystemClock;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import dev.flexy.controlcenter.EditTiles;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
final class CtlTiles {
    private static final String BIND = "android.permission.BIND_QUICK_SETTINGS_TILE";
    private static final String DEX_ONLY = "android.service.quicksettings.SEM_DEFAULT_TILE_DEXMODE_ONLY";
    private static final String FACTORY = "com.android.systemui.qs.tileimpl.QSFactoryImpl";
    static final String HOST = "ControlCenter";
    static final String INTERPRETER = "custom(com.samsung.android.app.interpreter/.interpretation.view.InterpreterQuickTileService)";
    private static final Set<String> LOGGED;
    private static final String MANAGER = "com.android.systemui.qs.SecQSTileInstanceManager";
    static final String POWER_SAVING = "custom(com.samsung.android.lool/com.samsung.android.sm.battery.ui.mode.BatteryModeTile)";
    private static final String QS_TILE = "android.service.quicksettings.action.QS_TILE";
    static final String QUICK_NOTE = "custom(com.samsung.android.app.notes/com.samsung.android.support.senl.nt.app.quicknote.QuickNoteTileService)";
    private static final long RELEASE_AFTER_MS = 300000;
    private static final Runnable RELEASE_UNUSED;
    static final String SCREEN_RECORDER = "custom(com.samsung.android.app.smartcapture/com.samsung.android.app.screenrecorder.view.RecordScreenTile)";
    static final String SOUND_SEARCH = "custom(com.google.android.googlequicksearchbox/com.google.android.apps.search.soundsearch.quicksettings.SoundSearchTileService)";
    private static final String STOCK_REPO = "com.android.systemui.qs.panels.data.repository.StockTilesRepository";
    private static final String TILE_SPEC_COMPANION = "com.android.systemui.qs.pipeline.shared.TileSpec$Companion";
    private static long scannedAt;
    private static boolean scanning;
    private static boolean shown;
    private static Method specCreate;
    private static boolean specCreateMissing;
    static final String[] STOCK = {"Wifi", "Bluetooth", "SoundMode", "RotationLock", "AirplaneMode", "Flashlight", "MobileData", "Hotspot", "Location", "BlueLightFilter", "UiModeNight", "Dnd", "CameraToggle", "MicrophoneToggle", "WorkMode", "Sync", "ScreenCapture", "ReduceBrightColors", "HighContrastFont", "ColorInversion", "ColorLens", "ColorCorrection", "ColorAdjustment", "HearingAidSupport", "ScreenPrivacy", "DeviceControl", "MediaOutput"};
    private static volatile WeakReference<Object> manager = new WeakReference<>(null);
    private static volatile WeakReference<Object> factory = new WeakReference<>(null);
    private static volatile WeakReference<Object> stockRepo = new WeakReference<>(null);
    private static final LinkedHashMap<String, Object> HELD = new LinkedHashMap<>();
    private static final LinkedHashMap<String, WeakReference<Object>> MADE = new LinkedHashMap<>();
    private static final HashSet<String> MADE_LOGGED = new HashSet<>();
    private static final LinkedHashMap<String, WeakReference<Object>> LISTENING = new LinkedHashMap<>();
    private static volatile Map<String, Custom> customs = new LinkedHashMap();

    static {
        Runnable runnable;
        runnable = CtlTiles$$Lambda$4.instance;
        RELEASE_UNUSED = runnable;
        LOGGED = new HashSet();
    }

    static final class Custom {
        final ComponentName component;
        final Drawable icon;
        final String label;
        final String spec;

        Custom(String str, ComponentName componentName, String str2, Drawable drawable) {
            this.spec = str;
            this.component = componentName;
            this.label = str2;
            this.icon = drawable;
        }
    }

    private CtlTiles() {
    }

    static void installHooks(ClassLoader classLoader) {
        hookCtor(classLoader, MANAGER, 0);
        hookCtor(classLoader, FACTORY, 1);
        hookCtor(classLoader, STOCK_REPO, 2);
    }

    private static void hookCtor(ClassLoader classLoader, String str, int i) {
        try {
            XposedBridge.hookAllConstructors(Class.forName(str, false, classLoader), SafeHook.after("ctl: " + str, CtlTiles$$Lambda$1.lambdaFactory$(i)));
        } catch (Throwable th) {
            XLog.e("ctl: no " + str, th);
        }
    }

    static /* synthetic */ void lambda$hookCtor$0(int i, XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        WeakReference<Object> weakReference = new WeakReference<>(methodHookParam.thisObject);
        if (i != 0) {
            if (i != 1) {
                stockRepo = weakReference;
                return;
            } else {
                factory = weakReference;
                return;
            }
        }
        manager = weakReference;
    }

    private static Object manager() {
        return manager.get();
    }

    private static Object factory() {
        Object obj = factory.get();
        return obj != null ? obj : Sys.get(manager(), "mQsFactory");
    }

    private static Object host() {
        Object obj = Sys.get(manager(), "mQSHost");
        if (obj == null) {
            obj = Sys.get(factory(), "mQsHostLazy");
        }
        if (obj != null) {
            return Sys.call(obj, "get", new Object[0]);
        }
        return null;
    }

    private static Set<?> tileMap() {
        Object obj = Sys.get(factory(), "mTileMap");
        if (obj instanceof Map) {
            return ((Map) obj).keySet();
        }
        return null;
    }

    private static Object tileSpec(String str) {
        try {
            if (specCreate == null && !specCreateMissing) {
                Method[] declaredMethods = Class.forName(TILE_SPEC_COMPANION, false, Sys.classLoader()).getDeclaredMethods();
                int length = declaredMethods.length;
                int i = 0;
                while (true) {
                    if (i >= length) {
                        break;
                    }
                    Method method = declaredMethods[i];
                    Class<?>[] parameterTypes = method.getParameterTypes();
                    if (!"create".equals(method.getName()) || parameterTypes.length != 1 || parameterTypes[0] != String.class) {
                        i++;
                    } else {
                        method.setAccessible(true);
                        specCreate = method;
                        break;
                    }
                }
                specCreateMissing = specCreate == null;
            }
            if (specCreate == null) {
                return null;
            }
            return specCreate.invoke(!Modifier.isStatic(specCreate.getModifiers()) ? Class.forName(TILE_SPEC_COMPANION.substring(0, TILE_SPEC_COMPANION.indexOf(36)), false, Sys.classLoader()).getField("Companion").get(null) : null, str);
        } catch (Throwable th) {
            once("ctl: TileSpec.create", th);
            return null;
        }
    }

    static List<String> stockSpecs() {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        for (String str : STOCK) {
            linkedHashSet.add(str);
        }
        try {
            Object obj = Sys.get(stockRepo.get(), "stockTiles");
            if (obj instanceof Collection) {
                Iterator it = ((Collection) obj).iterator();
                while (it.hasNext()) {
                    Object call = Sys.call(it.next(), "getSpec", new Object[0]);
                    if (call instanceof String) {
                        linkedHashSet.add((String) call);
                    }
                }
            }
        } catch (Throwable th) {
            once("ctl: stock tiles", th);
        }
        Set<?> tileMap = tileMap();
        ArrayList arrayList = new ArrayList();
        Iterator it2 = linkedHashSet.iterator();
        while (it2.hasNext()) {
            String str2 = (String) it2.next();
            if (!str2.startsWith("custom(") && (tileMap == null || tileMap.contains(str2))) {
                arrayList.add(str2);
            }
        }
        return arrayList;
    }

    static List<String> customSpecs() {
        maybeScan();
        return new ArrayList(customs.keySet());
    }

    static Custom custom(String str) {
        return customs.get(str);
    }

    /* JADX WARN: Code restructure failed: missing block: B:21:0x0036, code lost:
    
        if (r3.getPackageManager().getServiceInfo(r2, 0) != null) goto L19;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static boolean installed(String str) {
        boolean z = true;
        if (str == null) {
            return false;
        }
        if (str.startsWith("custom(") && !customs.containsKey(str)) {
            if (scannedAt != 0) {
                return false;
            }
            ComponentName componentOf = EditTiles.componentOf(str);
            try {
                Context context = Controls.context();
                if (componentOf != null && context != null) {
                }
                z = false;
                return z;
            } catch (Throwable th) {
                return false;
            }
        }
        return true;
    }

    static boolean hidden(String str) {
        Object host = host();
        if (host == null) {
            return false;
        }
        try {
            if (!Boolean.TRUE.equals(Sys.call(host, "isUnsupportedTile", str)) && !Boolean.TRUE.equals(Sys.call(host, "shouldBeHiddenByKnox", str))) {
                if (!str.startsWith("custom(")) {
                    return false;
                }
                Object call = Sys.call(host, "isBarTile", str);
                if (call == null) {
                    Object tileSpec = tileSpec(str);
                    Object obj = Sys.get(host, "interactor");
                    if (tileSpec != null && obj != null) {
                        call = Sys.call(obj, "isBarTile", tileSpec);
                    }
                }
                if (Boolean.TRUE.equals(call)) {
                    return true;
                }
                return Boolean.FALSE.equals(Sys.call(host, "isAvailableCustomTile", str));
            }
            return true;
        } catch (Throwable th) {
            once("ctl: host filters", th);
            return false;
        }
    }

    static void maybeScan() {
        long uptimeMillis = SystemClock.uptimeMillis();
        if (scanning) {
            return;
        }
        if (scannedAt == 0 || uptimeMillis - scannedAt >= 60000) {
            scan();
        }
    }

    static void scan() {
        try {
            if (!scanning) {
                scanning = true;
                Controls.background().post(CtlTiles$$Lambda$2.instance);
            }
        } catch (Throwable th) {
            scanning = false;
            once("ctl: scan", th);
        }
    }

    static /* synthetic */ void lambda$scan$2() {
        Bundle bundle;
        Drawable drawable;
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        try {
            PackageManager packageManager = Controls.context().getPackageManager();
            List<ResolveInfo> queryIntentServices = packageManager.queryIntentServices(new Intent(QS_TILE), 128);
            if (queryIntentServices != null) {
                Iterator<ResolveInfo> it = queryIntentServices.iterator();
                while (it.hasNext()) {
                    try {
                        ServiceInfo serviceInfo = it.next().serviceInfo;
                        if (serviceInfo != null && BIND.equals(serviceInfo.permission) && serviceInfo.isEnabled() && ((bundle = serviceInfo.metaData) == null || !bundle.getBoolean(DEX_ONLY, false))) {
                            ComponentName componentName = new ComponentName(serviceInfo.packageName, serviceInfo.name);
                            String str = "custom(" + componentName.flattenToShortString() + ")";
                            CharSequence loadLabel = serviceInfo.loadLabel(packageManager);
                            try {
                                drawable = serviceInfo.loadIcon(packageManager);
                            } catch (Throwable th) {
                                drawable = null;
                            }
                            linkedHashMap.put(str, new Custom(str, componentName, loadLabel != null ? loadLabel.toString() : null, drawable));
                        }
                    } catch (Throwable th2) {
                        once("ctl: tile service", th2);
                    }
                }
            }
        } catch (Throwable th3) {
            once("ctl: tile services", th3);
        }
        Controls.handler().post(CtlTiles$$Lambda$3.lambdaFactory$(linkedHashMap));
    }

    static /* synthetic */ void lambda$scan$1(Map map) {
        customs = map;
        scannedAt = SystemClock.uptimeMillis();
        scanning = false;
    }

    static Object request(String str) {
        Object obj;
        Object tile = Sys.tile(str);
        if (tile == null) {
            Object cached = cached(str);
            if (cached == null) {
                if (!installed(str)) {
                    return null;
                }
                Object manager2 = manager();
                if (manager2 == null) {
                    once("ctl: no SecQSTileInstanceManager", null);
                    return null;
                }
                Object obj2 = HELD.get(str);
                Object tileSpec = obj2 == null ? tileSpec(str) : obj2;
                if (tileSpec == null) {
                    return null;
                }
                try {
                    obj = Sys.call(manager2, "requestTileUsing", HOST, tileSpec);
                } catch (Throwable th) {
                    once("ctl: requestTileUsing " + str, th);
                    obj = null;
                }
                if (obj == null) {
                    return null;
                }
                HELD.put(str, tileSpec);
                MADE.put(str, new WeakReference<>(obj));
                if (shown) {
                    listen(str, obj);
                    return obj;
                }
                return obj;
            }
            return cached;
        }
        return tile;
    }

    static Object cached(String str) {
        if (!HELD.containsKey(str)) {
            return null;
        }
        WeakReference<Object> weakReference = MADE.get(str);
        Object obj = weakReference != null ? weakReference.get() : null;
        if (obj == null) {
            return null;
        }
        if (Boolean.TRUE.equals(Sys.call(obj, "isDestroyed", new Object[0]))) {
            MADE.remove(str);
            return null;
        }
        return obj;
    }

    static boolean available(Object obj) {
        return (obj == null || Boolean.FALSE.equals(Sys.call(obj, "isAvailable", new Object[0]))) ? false : true;
    }

    static List<String> held() {
        return new ArrayList(HELD.keySet());
    }

    static void release(String str) {
        Object manager2;
        Object remove = HELD.remove(str);
        MADE.remove(str);
        WeakReference<Object> remove2 = LISTENING.remove(str);
        Object obj = remove2 != null ? remove2.get() : null;
        if (obj != null) {
            Sys.call(obj, "setListening", HOST, Boolean.FALSE);
        }
        if (remove != null && (manager2 = manager()) != null) {
            Sys.call(manager2, "releaseTileUsing", HOST, remove);
        }
    }

    private static void listen(String str, Object obj) {
        WeakReference<Object> weakReference = LISTENING.get(str);
        if (weakReference == null || weakReference.get() != obj) {
            if (weakReference != null && weakReference.get() != null) {
                Sys.call(weakReference.get(), "setListening", HOST, Boolean.FALSE);
            }
            Sys.call(obj, "setListening", HOST, Boolean.TRUE);
            LISTENING.put(str, new WeakReference<>(obj));
        }
    }

    static void onShown(boolean z) {
        try {
            shown = z;
            Handler handler = Controls.handler();
            if (handler != null) {
                handler.removeCallbacks(RELEASE_UNUSED);
            }
            if (z) {
                Iterator it = new ArrayList(HELD.keySet()).iterator();
                while (it.hasNext()) {
                    String str = (String) it.next();
                    Object tile = Sys.tile(str);
                    if (tile == null) {
                        tile = cached(str);
                    }
                    if (tile != null) {
                        listen(str, tile);
                    }
                }
                return;
            }
            Iterator<Map.Entry<String, WeakReference<Object>>> it2 = LISTENING.entrySet().iterator();
            while (it2.hasNext()) {
                Object obj = it2.next().getValue().get();
                if (obj != null) {
                    Sys.call(obj, "setListening", HOST, Boolean.FALSE);
                }
            }
            LISTENING.clear();
            if (handler == null || HELD.isEmpty()) {
                return;
            }
            handler.postDelayed(RELEASE_UNUSED, RELEASE_AFTER_MS);
        } catch (Throwable th) {
            once("ctl: listening", th);
        }
    }

    static /* synthetic */ void lambda$static$3() {
        try {
            if (!shown) {
                Iterator it = new ArrayList(HELD.keySet()).iterator();
                while (it.hasNext()) {
                    String str = (String) it.next();
                    if (!EditTiles.attached(str) && !FocusRoutines.holds(str)) {
                        release(str);
                    }
                }
            }
        } catch (Throwable th) {
            once("ctl: release", th);
        }
    }

    static boolean click(String str) {
        try {
            boolean z = Sys.tile(str) != null;
            Object request = request(str);
            if (request == null || !available(request)) {
                return false;
            }
            if (z && Sys.tileState(str) == 0) {
                return false;
            }
            if (!LISTENING.containsKey(str) && HELD.containsKey(str)) {
                listen(str, request);
            }
            Sys.call(request, "refreshState", new Object[0]);
            if (!TileDirect.clickObject(request) && !Sys.clickTile(str)) {
                request.getClass().getMethod("click", new Class[0]).invoke(request, new Object[0]);
                return true;
            }
            return true;
        } catch (Throwable th) {
            once("ctl: click " + str, th);
            return false;
        }
    }

    static void table() {
        String str = CtlText.SEC_ACCESSIBILITY[0];
        String str2 = CtlText.SEC_SECURITY[0];
        String str3 = CtlText.SEC_SAMSUNG[0];
        EditTiles.kind2("WifiTile", "wifi.slash", "wifi", "Подключения", -16742145, null, "android.settings.WIFI_SETTINGS", true, CtlText.T_WIFI);
        EditTiles.kind("SBluetoothTile", "bluetooth", "Подключения", -16742145, null, "android.settings.BLUETOOTH_SETTINGS", true, CtlText.T_BLUETOOTH);
        EditTiles.kind("BluetoothTile", "bluetooth", "Подключения", -16742145, null, "android.settings.BLUETOOTH_SETTINGS", true, CtlText.T_BLUETOOTH);
        EditTiles.kind("MobileDataTile", "cellular", "Подключения", -13318311, null, "android.settings.DATA_USAGE_SETTINGS", true, CtlText.T_MOBILE_DATA);
        EditTiles.kind("AirplaneModeTile", "airplane", "Подключения", -92099, null, "android.settings.AIRPLANE_MODE_SETTINGS", true, CtlText.T_AIRPLANE);
        EditTiles.kind2("HotspotTile", "hotspot.off", "hotspot", "Подключения", -13318311, null, "android.settings.WIFI_AP_SETTINGS", true, CtlText.T_HOTSPOT);
        EditTiles.kind("NfcTile", "nfc", "Подключения", -16742145, null, "android.settings.NFC_SETTINGS", true, CtlText.T_NFC);
        EditTiles.kind("DataSaverTile", null, "Подключения", -92099, null, "android.settings.DATA_SAVER_SETTINGS", true, CtlText.T_DATA_SAVER);
        EditTiles.kind("CastTile", "cast", "Подключения", -16742145, null, "android.settings.CAST_SETTINGS", false, CtlText.T_CAST);
        EditTiles.kind("BlueLightFilterTile", "nightshift", "Экран", -92099, null, "android.settings.DISPLAY_SETTINGS", false, CtlText.T_EYE_COMFORT);
        EditTiles.kind("NightDisplayTile", "nightshift", "Экран", -92099, null, "android.settings.NIGHT_DISPLAY_SETTINGS", false, CtlText.T_NIGHT_LIGHT);
        EditTiles.kind2("UiModeNightTile", "darkmode", "darkmode.on", "Экран", -16777216, "darkmode", "android.settings.DISPLAY_SETTINGS", false, CtlText.T_DARK_MODE);
        EditTiles.kind("FontScalingTile", "textsize", "Экран", -16742145, "textsize", "android.settings.DISPLAY_SETTINGS", false, CtlText.T_FONT_SIZE);
        EditTiles.kind2("SRotationLockTile", "rotation.locked", "rotation", "Экран", -51140, "rotation", "android.settings.DISPLAY_SETTINGS", false, CtlText.T_ROTATION);
        EditTiles.kind2("SoundModeTile", "bell.slash", "bell", "Звук", -51140, null, "android.settings.SOUND_SETTINGS", false, CtlText.T_SOUND_MODE);
        EditTiles.kind("MediaOutputTile", "airplay.audio", "Звук", -16742145, null, null, false, CtlText.T_MEDIA_OUTPUT);
        EditTiles.kind("HearingDevicesTile", "hearing", str, -16742145, null, null, false, CtlText.T_HEARING);
        EditTiles.kind("HearingAidSupportTile", "hearing", str, -16742145, null, null, false, CtlText.T_HEARING);
        EditTiles.kind("ColorInversionTile", "accessibility", str, -16742145, null, "android.settings.ACCESSIBILITY_SETTINGS", false, CtlText.T_INVERSION);
        EditTiles.kind("ColorCorrectionTile", "accessibility", str, -16742145, null, "android.settings.ACCESSIBILITY_SETTINGS", false, CtlText.T_CORRECTION);
        EditTiles.kind("ColorAdjustmentTile", null, str, -16742145, null, "android.settings.ACCESSIBILITY_SETTINGS", false, CtlText.T_ADJUSTMENT);
        EditTiles.kind("HighContrastFontTile", null, str, -16742145, null, "android.settings.ACCESSIBILITY_SETTINGS", false, CtlText.T_CONTRAST);
        EditTiles.kind("ColorLensTile", null, str, -16742145, null, "android.settings.ACCESSIBILITY_SETTINGS", false, CtlText.T_LENS);
        EditTiles.kind("ReduceBrightColorsTile", null, str, -16742145, null, "android.settings.ACCESSIBILITY_SETTINGS", false, CtlText.T_EXTRA_DIM);
        EditTiles.kind2("ScreenRecordTile", "record", "record.on", "Камера", -51140, "screenrecord", null, false, CtlText.SCREEN_RECORDING);
        EditTiles.kind("QRCodeScannerTile", "qrcode", "Камера", -16742145, "scanner", null, false, CtlText.T_QR);
        EditTiles.kind("ScreenCaptureTile", null, "Камера", -16742145, null, null, false, CtlText.T_SCREENSHOT);
        EditTiles.kind2("CameraToggleTile", "camera.off", "camera", str2, -13318311, null, null, false, CtlText.T_CAMERA_ACCESS);
        EditTiles.kind2("MicrophoneToggleTile", "mic.slash", "mic", str2, -13318311, null, null, false, CtlText.T_MIC_ACCESS);
        EditTiles.kind("SWorkModeTile", "work", str2, -16727088, null, null, false, CtlText.T_WORK);
        EditTiles.kind("ScreenPrivacyTile", null, str2, -16742145, null, null, false, CtlText.T_PRIVACY);
        EditTiles.kind2("LocationTile", "location.slash", "location", str2, -16742145, null, "android.settings.LOCATION_SOURCE_SETTINGS", true, CtlText.T_LOCATION);
        EditTiles.kind("AlarmTile", "alarm", "Часы", -24822, "alarm", null, false, CtlText.ALARM);
        EditTiles.kind2("FlashlightTile", "flashlight", "flashlight.on", "Инструменты", -16742145, "flashlight", null, false, CtlText.T_FLASHLIGHT);
        EditTiles.kind2("FlashlightTileWithLevel", "flashlight", "flashlight.on", "Инструменты", -16742145, "flashlight", null, false, CtlText.T_FLASHLIGHT);
        EditTiles.kind("BatterySaverTile", "lowpower", "Инструменты", -13312, "lowpower", "android.settings.BATTERY_SAVER_SETTINGS", false, CtlText.LOW_POWER);
        EditTiles.kind("NotesTile", "quicknote", "Инструменты", -13312, "quicknote", null, false, CtlText.T_NOTES);
        EditTiles.kind("SecDeviceControlsTile", "home", "Инструменты", -92099, null, null, false, CtlText.T_DEVICES);
        EditTiles.kind("SyncTile", null, "Инструменты", -16742145, null, "android.settings.SYNC_SETTINGS", false, CtlText.T_SYNC);
        EditTiles.kind("DndTile", "moon", "Режимы", -10792971, null, "android.settings.ZEN_MODE_SETTINGS", false, CtlText.T_DND);
        EditTiles.kind("ModesDndTile", "moon", "Режимы", -10792971, null, "android.settings.ZEN_MODE_SETTINGS", false, CtlText.T_DND);
        EditTiles.kind("ModesTile", "focus", "Режимы", -10792971, null, "android.settings.ZEN_MODE_SETTINGS", false, CtlText.T_MODES);
        for (String[] strArr : new String[][]{new String[]{"Wifi", "WifiTile"}, new String[]{"Bluetooth", "SBluetoothTile"}, new String[]{"MobileData", "MobileDataTile"}, new String[]{"AirplaneMode", "AirplaneModeTile"}, new String[]{"Hotspot", "HotspotTile"}, new String[]{"nfc", "NfcTile"}, new String[]{"saver", "DataSaverTile"}, new String[]{"cast", "CastTile"}, new String[]{"BlueLightFilter", "BlueLightFilterTile"}, new String[]{"night", "NightDisplayTile"}, new String[]{"UiModeNight", "UiModeNightTile"}, new String[]{"font_scaling", "FontScalingTile"}, new String[]{"RotationLock", "SRotationLockTile"}, new String[]{"SoundMode", "SoundModeTile"}, new String[]{"MediaOutput", "MediaOutputTile"}, new String[]{"hearing_devices", "HearingDevicesTile"}, new String[]{"HearingAidSupport", "HearingAidSupportTile"}, new String[]{"ColorInversion", "ColorInversionTile"}, new String[]{"ColorCorrection", "ColorCorrectionTile"}, new String[]{"ColorAdjustment", "ColorAdjustmentTile"}, new String[]{"HighContrastFont", "HighContrastFontTile"}, new String[]{"ColorLens", "ColorLensTile"}, new String[]{"ReduceBrightColors", "ReduceBrightColorsTile"}, new String[]{"screenrecord", "ScreenRecordTile"}, new String[]{"qr_code_scanner", "QRCodeScannerTile"}, new String[]{"ScreenCapture", "ScreenCaptureTile"}, new String[]{"CameraToggle", "CameraToggleTile"}, new String[]{"MicrophoneToggle", "MicrophoneToggleTile"}, new String[]{"WorkMode", "SWorkModeTile"}, new String[]{"ScreenPrivacy", "ScreenPrivacyTile"}, new String[]{"Location", "LocationTile"}, new String[]{"alarm", "AlarmTile"}, new String[]{"Flashlight", "FlashlightTile"}, new String[]{"battery", "BatterySaverTile"}, new String[]{"notes", "NotesTile"}, new String[]{"DeviceControl", "SecDeviceControlsTile"}, new String[]{"Sync", "SyncTile"}, new String[]{"Dnd", "DndTile"}, new String[]{"dnd", "DndTile"}, new String[]{"modes_dnd", "ModesDndTile"}}) {
            EditTiles.specClass(strArr[0], strArr[1]);
        }
        comp2("com.samsung.android.app.smartcapture/com.samsung.android.app.screenrecorder.view.RecordScreenTile", "record", "record.on", "Камера", -51140, "screenrecord", CtlText.SCREEN_RECORDING);
        comp("com.samsung.android.lool/com.samsung.android.sm.battery.ui.mode.BatteryModeTile", "lowpower", "Инструменты", -13312, "lowpower", CtlText.LOW_POWER);
        comp("com.android.settings/com.samsung.android.settings.qstile.PowerSavingTile", "lowpower", "Инструменты", -13312, "lowpower", CtlText.LOW_POWER);
        comp("com.samsung.android.app.notes/com.samsung.android.support.senl.nt.app.quicknote.QuickNoteTileService", "quicknote", "Инструменты", -13312, "quicknote", CtlText.QUICK_NOTE);
        comp("com.samsung.android.app.interpreter/com.samsung.android.app.interpreter.interpretation.view.InterpreterQuickTileService", "translate", "Инструменты", -16742145, "translate", CtlText.TRANSLATE);
        comp("com.google.android.googlequicksearchbox/com.google.android.apps.search.soundsearch.quicksettings.SoundSearchTileService", "recognize.music", "Звук", -16742145, "recognizemusic", CtlText.RECOGNIZE_MUSIC);
        comp2("com.android.settings/com.samsung.android.settings.qstile.NightThemeTiles", "darkmode", "darkmode.on", "Экран", -16777216, "darkmode", CtlText.T_DARK_MODE);
        comp("com.android.settings/com.samsung.android.settings.qstile.ScreensaverTile", null, "Экран", -16742145, null, null);
        comp("com.android.settings/com.samsung.android.settings.bluetooth.audiobroadcast.SecAuracastTile", null, "Звук", -16742145, null, CtlText.T_AURACAST);
        comp("com.android.settings/com.samsung.android.settings.bluetooth.BluetoothCastTile", null, "Звук", -16742145, null, null);
        comp("com.google.android.gms/com.google.android.gms.nearby.sharing.SharingTileService", null, "Подключения", -16742145, null, CtlText.T_NEARBY_SHARE);
        comp("com.sec.android.app.launcher/com.sec.android.app.launcher.search.SearchTileService", "search", "Инструменты", -16742145, null, CtlText.T_SEARCH);
        comp("com.sec.android.app.launcher/com.honeyspace.dexservice.DesktopModeTile", null, str3, -16742145, null, CtlText.T_DEX);
        comp("com.google.android.permissioncontroller/com.android.permissioncontroller.permission.service.v33.SafetyCenterQsTileService", null, str2, -16742145, null, CtlText.T_SAFETY);
        pkg("com.samsung.android.nfc", "nfc", "Подключения", CtlText.T_NFC);
        pkg("com.sec.unifiedwfc", null, "Подключения", CtlText.T_WIFI_CALLING);
        pkg("com.samsung.android.app.telephonyui", null, "Подключения", null);
        pkg("com.samsung.android.mdecservice", null, "Подключения", CtlText.T_CALLS_OTHER);
        pkg("com.samsung.android.mdx", null, "Подключения", CtlText.T_LINK_WINDOWS);
        pkg("com.samsung.android.mydevice", null, "Подключения", CtlText.T_NEARBY);
        pkg("com.samsung.android.oneconnect", null, "Подключения", null);
        pkg("com.samsung.android.uds", null, "Подключения", null);
        pkg("com.samsung.android.satellite.pointing.ui", null, "Подключения", CtlText.T_SATELLITE);
        pkg("com.samsung.android.secondscreen", null, "Экран", CtlText.T_SECOND_SCREEN);
        pkg("com.samsung.android.app.aodservice", null, "Экран", CtlText.T_AOD);
        pkg("com.samsung.android.app.cocktailbarservice", null, "Экран", CtlText.T_EDGE);
        pkg("com.sec.android.app.soundalive", null, "Звук", CtlText.T_DOLBY);
        pkg("com.samsung.accessibility", "accessibility", str, null);
        pkg("com.google.android.marvin.talkback", "accessibility", str, null);
        pkg("com.google.audio.hearing.visualization.accessibility.scribe", "hearing", str, null);
        pkg("com.google.audio.hearing.visualization.accessibility.dolphin", "hearing", str, null);
        pkg("com.samsung.android.hwresourceshare", null, "Камера", null);
        pkg("com.samsung.android.app.routines", null, "Режимы", CtlText.T_ROUTINES);
        pkg("com.samsung.android.forest", null, "Режимы", null);
        pkg("com.samsung.knox.securefolder", "lock", str2, CtlText.T_SECURE_FOLDER);
        pkg("com.sec.android.app.safetyassurance", null, str2, CtlText.T_EMERGENCY);
        pkg("com.samsung.android.lool", null, "Инструменты", CtlText.T_POWER_SHARE);
        pkg("com.samsung.android.app.powerplanning", null, "Инструменты", null);
        pkg("com.sec.android.emergencymode.service", null, "Инструменты", null);
        pkg("com.samsung.android.inputshare", null, str3, CtlText.T_MULTI_CONTROL);
        pkg("com.samsung.android.kidsinstaller", null, str3, CtlText.T_KIDS);
        pkg("com.sec.android.desktopmode.uiservice", null, str3, CtlText.T_DEX);
    }

    private static void comp(String str, String str2, String str3, int i, String str4, String[] strArr) {
        EditTiles.kindComponent(str, new EditTiles.Kind(str2, str3, i, str4, null, false, strArr));
    }

    private static void comp2(String str, String str2, String str3, String str4, int i, String str5, String[] strArr) {
        EditTiles.kindComponent(str, new EditTiles.Kind(str2, str3, str4, i, str5, null, false, strArr));
    }

    private static void pkg(String str, String str2, String str3, String[] strArr) {
        EditTiles.kindPackage(str, new EditTiles.Kind(str2, str3, -16742145, null, null, false, strArr));
    }

    static boolean samsungApp(String str) {
        return str != null && (str.startsWith("com.samsung.") || str.startsWith("com.sec.") || str.startsWith("com.android.") || str.equals("android"));
    }

    static String guessSection(String str) {
        if (str == null) {
            return "Другие";
        }
        String lowerCase = str.toLowerCase(Locale.ROOT);
        if (lowerCase.contains("color") || lowerCase.contains("contrast") || lowerCase.contains("hearing") || lowerCase.contains("access") || lowerCase.contains("magnif") || lowerCase.contains("onehand")) {
            return CtlText.SEC_ACCESSIBILITY[0];
        }
        if (lowerCase.contains("privacy") || lowerCase.contains("toggle") || lowerCase.contains("secur") || lowerCase.contains("lock") || lowerCase.contains("knox") || lowerCase.contains("work")) {
            return CtlText.SEC_SECURITY[0];
        }
        if (lowerCase.contains("wifi") || lowerCase.contains("bluetooth") || lowerCase.contains("data") || lowerCase.contains("net") || lowerCase.contains("cast") || lowerCase.contains("nfc") || lowerCase.contains("hotspot") || lowerCase.contains("airplane")) {
            return "Подключения";
        }
        if (lowerCase.contains("sound") || lowerCase.contains("audio") || lowerCase.contains("media")) {
            return "Звук";
        }
        if (lowerCase.contains("display") || lowerCase.contains("night") || lowerCase.contains("bright") || lowerCase.contains("font") || lowerCase.contains("screen") || lowerCase.contains("dream")) {
            return "Экран";
        }
        return (lowerCase.contains("dnd") || lowerCase.contains("mode")) ? "Режимы" : "Другие";
    }

    private static void once(String str, Throwable th) {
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
