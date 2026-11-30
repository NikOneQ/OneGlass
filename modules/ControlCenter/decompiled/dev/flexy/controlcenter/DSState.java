package dev.flexy.controlcenter;

import android.app.UiModeManager;
import android.content.ComponentName;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.database.ContentObserver;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraManager;
import android.os.Handler;
import android.os.SystemClock;
import android.provider.Settings;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
final class DSState {
    private static final Runnable APPLY_TORCH;
    private static final Runnable CHECK_TORCH;
    private static final String KEY_EYE = "blue_light_filter";
    private static final String KEY_TORCH = "Flashlight_brightness_level";
    private static final Runnable SHOW_UNAVAILABLE;
    static final String TILE_DARK = "UiModeNightTile";
    static final String TILE_EYE = "BlueLightFilterTile";
    private static final Object TORCH;
    static final int TORCH_LEVELS = 5;
    static volatile boolean autoBrightness;
    static volatile boolean eyeComfort;
    private static boolean installed;
    private static long messageAt;
    private static volatile String torchId;
    private static boolean torchQueued;
    private static boolean torchSave;
    private static int torchWant;
    private static final int[] TORCH_VALUES = {1001, 1002, 1004, 1006, 1009};
    private static volatile boolean torchAvailable = true;
    private static volatile boolean torchAllowed = true;
    private static volatile int savedTorch = 3;
    private static volatile int torchMax = -1;
    private static final Map<String, Method> METHODS = new HashMap();
    private static final Set<String> LOGGED = new HashSet();

    static {
        Runnable runnable;
        Runnable runnable2;
        Runnable runnable3;
        runnable = DSState$$Lambda$7.instance;
        CHECK_TORCH = runnable;
        runnable2 = DSState$$Lambda$8.instance;
        SHOW_UNAVAILABLE = runnable2;
        TORCH = new Object();
        runnable3 = DSState$$Lambda$9.instance;
        APPLY_TORCH = runnable3;
    }

    private DSState() {
    }

    static void install() {
        Context context;
        if (!installed && (context = Controls.context()) != null) {
            installed = true;
            Handler background = Controls.background();
            background.post(DSState$$Lambda$1.lambdaFactory$(background, context));
        }
    }

    static /* synthetic */ void lambda$install$0(Handler handler, Context context) {
        try {
            ContentObserver contentObserver = new ContentObserver(handler) { // from class: dev.flexy.controlcenter.DSState.1
                @Override // android.database.ContentObserver
                public void onChange(boolean z) {
                    try {
                        DSState.read();
                    } catch (Throwable th) {
                        XLog.e("ds: observer", th);
                    }
                }
            };
            ContentResolver contentResolver = context.getContentResolver();
            contentResolver.registerContentObserver(Settings.System.getUriFor(KEY_EYE), false, contentObserver);
            contentResolver.registerContentObserver(Settings.System.getUriFor("screen_brightness_mode"), false, contentObserver);
            contentResolver.registerContentObserver(Settings.System.getUriFor(KEY_TORCH), false, contentObserver);
        } catch (Throwable th) {
            XLog.e("ds: observers", th);
        }
        try {
            ((CameraManager) context.getSystemService(CameraManager.class)).registerTorchCallback(new CameraManager.TorchCallback() { // from class: dev.flexy.controlcenter.DSState.2
                @Override // android.hardware.camera2.CameraManager.TorchCallback
                public void onTorchModeUnavailable(String str) {
                    if (str != null) {
                        try {
                            if (str.equals(DSState.torchId())) {
                                DSState.available(false);
                            }
                        } catch (Throwable th2) {
                            XLog.e("ds: torch unavailable", th2);
                        }
                    }
                }

                @Override // android.hardware.camera2.CameraManager.TorchCallback
                public void onTorchModeChanged(String str, boolean z) {
                    if (str != null) {
                        try {
                            if (str.equals(DSState.torchId())) {
                                DSState.available(true);
                            }
                        } catch (Throwable th2) {
                            XLog.e("ds: torch changed", th2);
                        }
                    }
                }
            }, handler);
        } catch (Throwable th2) {
            XLog.e("ds: torch callback", th2);
        }
        read();
        checkTorch();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void available(boolean z) {
        if (torchAvailable != z) {
            torchAvailable = z;
            refreshMain();
        }
        Handler background = Controls.background();
        background.removeCallbacks(CHECK_TORCH);
        background.postDelayed(CHECK_TORCH, 300L);
    }

    static void refresh() {
        install();
        try {
            Controls.background().post(DSState$$Lambda$2.instance);
        } catch (Throwable th) {
            XLog.e("ds: refresh", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void read() {
        Context context = Controls.context();
        if (context != null) {
            try {
                ContentResolver contentResolver = context.getContentResolver();
                eyeComfort = Settings.System.getInt(contentResolver, KEY_EYE, 0) == 1;
                autoBrightness = Settings.System.getInt(contentResolver, "screen_brightness_mode", 0) == 1;
                int i = Settings.System.getInt(contentResolver, KEY_TORCH, 0);
                for (int i2 = 0; i2 < TORCH_VALUES.length; i2++) {
                    if (TORCH_VALUES[i2] == i) {
                        savedTorch = i2 + 1;
                    }
                }
            } catch (Throwable th) {
                XLog.e("ds: read", th);
            }
            refreshMain();
        }
    }

    private static void refreshMain() {
        Runnable runnable;
        Handler handler = Controls.handler();
        if (handler != null) {
            runnable = DSState$$Lambda$3.instance;
            handler.post(runnable);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean dark() {
        try {
            Context context = Controls.context();
            if (context == null) {
                return false;
            }
            return (context.getResources().getConfiguration().uiMode & 48) == 32;
        } catch (Throwable th) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void toggleDark() {
        if (!Sys.clickTile(TILE_DARK)) {
            logOnce("ds: no UiModeNightTile, UiModeManager instead");
            Controls.background().post(DSState$$Lambda$4.lambdaFactory$(!dark()));
        }
    }

    static /* synthetic */ void lambda$toggleDark$3(boolean z) {
        try {
            UiModeManager uiModeManager = (UiModeManager) Controls.context().getSystemService(UiModeManager.class);
            int nightMode = uiModeManager.getNightMode();
            if (nightMode == 0 || nightMode == 3) {
                UiModeManager.class.getMethod("setNightModeActivated", Boolean.TYPE).invoke(uiModeManager, Boolean.valueOf(z));
            } else {
                uiModeManager.setNightMode(z ? 2 : 1);
            }
        } catch (Throwable th) {
            XLog.e("ds: dark mode", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void toggleEye() {
        if (TileDirect.eyeComfort()) {
            refresh();
        } else {
            logOnce("ds: no BlueLightFilterTile, its settings instead");
            eyeSettings();
        }
    }

    static void eyeSettings() {
        Launch.start(resolvable(new Intent("android.intent.action.MAIN").setComponent(new ComponentName("com.android.settings", "com.android.settings.Settings$EyeComfortSettingsActivity")), new Intent("android.intent.action.MAIN").setComponent(new ComponentName("com.android.settings", "com.android.settings.Settings$BlueLightFilterSettingsActivity")), new Intent("android.settings.DISPLAY_SETTINGS")));
    }

    private static Intent resolvable(Intent... intentArr) {
        Intent first = Launch.first(intentArr);
        return first != null ? first : intentArr[intentArr.length - 1];
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void toggleAuto() {
        boolean z = !autoBrightness;
        autoBrightness = z;
        Controls.background().post(DSState$$Lambda$5.lambdaFactory$(z));
    }

    static /* synthetic */ void lambda$toggleAuto$4(boolean z) {
        try {
            Settings.System.putInt(Controls.context().getContentResolver(), "screen_brightness_mode", z ? 1 : 0);
        } catch (Throwable th) {
            XLog.e("ds: adaptive brightness", th);
        }
        read();
    }

    static int torchLevel() {
        int intValue;
        Object obj = Sys.get(Sys.flashlight(), "mFlashlightLevel");
        return (!(obj instanceof Integer) || (intValue = ((Integer) obj).intValue()) < 0 || intValue >= TORCH_LEVELS) ? Math.max(1, Math.min(TORCH_LEVELS, savedTorch)) : intValue + 1;
    }

    static boolean torchUsable() {
        return torchAvailable && torchAllowed;
    }

    static void refreshTorch() {
        install();
        try {
            Handler background = Controls.background();
            background.removeCallbacks(CHECK_TORCH);
            background.post(CHECK_TORCH);
        } catch (Throwable th) {
            XLog.e("ds: torch check", th);
        }
    }

    static /* synthetic */ void lambda$static$5() {
        try {
            checkTorch();
        } catch (Throwable th) {
            XLog.e("ds: torch check", th);
        }
    }

    private static boolean checkTorch() {
        boolean z;
        Object flashlightAosp = Sys.flashlightAosp();
        Method method = method(flashlightAosp, "isAvailable", new Class[0]);
        if (method != null) {
            try {
                z = !Boolean.FALSE.equals(method.invoke(flashlightAosp, new Object[0]));
            } catch (Throwable th) {
                logOnce("ds: isAvailable failed: " + th);
                z = true;
            }
        } else {
            z = true;
        }
        if (torchAllowed != z) {
            torchAllowed = z;
            refreshMain();
        }
        return z && (method != null || torchAvailable);
    }

    static void showTorchUnavailable() {
        try {
            Controls.background().post(SHOW_UNAVAILABLE);
        } catch (Throwable th) {
            XLog.e("ds: torch message", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void showUnavailableNow() {
        long uptimeMillis = SystemClock.uptimeMillis();
        if (messageAt == 0 || uptimeMillis - messageAt >= 1500) {
            messageAt = uptimeMillis;
            Object flashlight = Sys.flashlight();
            Method method = method(flashlight, "showUnavailableMessage", new Class[0]);
            if (method != null) {
                try {
                    method.invoke(flashlight, new Object[0]);
                } catch (Throwable th) {
                    XLog.e("ds: torch message", th);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void toggleTorch() {
        try {
            Controls.background().post(DSState$$Lambda$6.lambdaFactory$(!Controls.torch()));
        } catch (Throwable th) {
            XLog.e("ds: torch toggle", th);
        }
    }

    static /* synthetic */ void lambda$toggleTorch$7(boolean z) {
        if (z) {
            try {
                if (!checkTorch()) {
                    showUnavailableNow();
                    return;
                }
            } catch (Throwable th) {
                XLog.e("ds: torch toggle", th);
                return;
            }
        }
        Object flashlightAosp = Sys.flashlightAosp();
        Method method = method(flashlightAosp, "setFlashlight", Boolean.TYPE);
        if (method != null) {
            try {
                method.invoke(flashlightAosp, Boolean.valueOf(z));
                return;
            } catch (Throwable th2) {
                XLog.e("ds: setFlashlight", th2);
            }
        }
        Controls.setTorch(z);
    }

    static void setTorchLevel(int i, boolean z) {
        boolean z2;
        synchronized (TORCH) {
            torchWant = i;
            torchSave |= z;
            z2 = torchQueued ? false : true;
            torchQueued = true;
        }
        if (z2) {
            Controls.background().postAtFrontOfQueue(APPLY_TORCH);
        }
    }

    static /* synthetic */ void lambda$static$8() {
        int i;
        boolean z;
        synchronized (TORCH) {
            i = torchWant;
            z = torchSave;
            torchSave = false;
            torchQueued = false;
        }
        try {
            applyTorch(i, z);
        } catch (Throwable th) {
            XLog.e("ds: torch level", th);
        }
    }

    private static void applyTorch(int i, boolean z) throws Exception {
        CameraManager cameraManager = (CameraManager) Controls.context().getSystemService(CameraManager.class);
        if (i <= 0) {
            String str = torchId();
            if (str != null) {
                cameraManager.setTorchMode(str, false);
                return;
            }
            return;
        }
        if (!checkTorch()) {
            showUnavailableNow();
            return;
        }
        int min = Math.min(TORCH_LEVELS, i);
        Object flashlight = Sys.flashlight();
        Method method = method(flashlight, "isTorchStrengthControllable", new Class[0]);
        Method method2 = method(flashlight, "setFlashlightLevel", Integer.TYPE, Boolean.TYPE);
        if (method != null && method2 != null && Boolean.TRUE.equals(method.invoke(flashlight, new Object[0]))) {
            method2.invoke(flashlight, Integer.valueOf(min), Boolean.valueOf(z));
            if (z) {
                savedTorch = min;
                return;
            }
            return;
        }
        String str2 = torchId();
        if (str2 != null) {
            int i2 = torchMax(cameraManager, str2);
            if (i2 > 1) {
                cameraManager.turnOnTorchWithStrengthLevel(str2, Math.max(1, Math.round((min / 5.0f) * i2)));
            } else {
                cameraManager.setTorchMode(str2, true);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String torchId() {
        String str = torchId;
        if (str == null) {
            try {
                CameraManager cameraManager = (CameraManager) Controls.context().getSystemService(CameraManager.class);
                for (String str2 : cameraManager.getCameraIdList()) {
                    CameraCharacteristics cameraCharacteristics = cameraManager.getCameraCharacteristics(str2);
                    Boolean bool = (Boolean) cameraCharacteristics.get(CameraCharacteristics.FLASH_INFO_AVAILABLE);
                    Integer num = (Integer) cameraCharacteristics.get(CameraCharacteristics.LENS_FACING);
                    if (Boolean.TRUE.equals(bool) && num != null && num.intValue() == 1) {
                        torchId = str2;
                        return str2;
                    }
                }
            } catch (Throwable th) {
                XLog.e("ds: torch id", th);
            }
            return null;
        }
        return str;
    }

    private static int torchMax(CameraManager cameraManager, String str) {
        int i = torchMax;
        if (i < 0) {
            try {
                Integer num = (Integer) cameraManager.getCameraCharacteristics(str).get(CameraCharacteristics.FLASH_INFO_STRENGTH_MAXIMUM_LEVEL);
                i = num != null ? num.intValue() : 1;
            } catch (Throwable th) {
                i = 1;
            }
            torchMax = i;
        }
        return i;
    }

    static Method method(Object obj, String str, Class<?>... clsArr) {
        Method method = null;
        if (obj != null) {
            String str2 = obj.getClass().getName() + '#' + str + '/' + clsArr.length;
            synchronized (METHODS) {
                if (METHODS.containsKey(str2)) {
                    method = METHODS.get(str2);
                } else {
                    Method method2 = null;
                    for (Class<?> cls = obj.getClass(); cls != null && method2 == null; cls = cls.getSuperclass()) {
                        try {
                            method2 = cls.getDeclaredMethod(str, clsArr);
                            method2.setAccessible(true);
                        } catch (NoSuchMethodException e) {
                            method2 = null;
                        } catch (Throwable th) {
                        }
                    }
                    method = method2;
                    if (method == null) {
                        logOnce("ds: no " + str2);
                    }
                    synchronized (METHODS) {
                        METHODS.put(str2, method);
                    }
                }
            }
        }
        return method;
    }

    static void logOnce(String str) {
        synchronized (LOGGED) {
            if (LOGGED.add(str)) {
                XLog.i(str);
            }
        }
    }
}
