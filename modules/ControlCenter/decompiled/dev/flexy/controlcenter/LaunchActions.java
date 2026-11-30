package dev.flexy.controlcenter;

import android.app.KeyguardManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.LauncherApps;
import android.content.pm.ShortcutInfo;
import android.os.Handler;
import android.os.Process;
import android.os.SystemClock;
import android.provider.Settings;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import dev.flexy.controlcenter.SafeHook;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/* loaded from: classes.dex */
final class LaunchActions {
    static final String CAMERA = "com.sec.android.app.camera";
    static final String CLOCK = "com.sec.android.app.clockpackage";
    private static final String DEPENDENCY = "com.android.systemui.Dependency";
    static final String MIRROR = "com.samsung.android.smartmirroring";
    static final String MIRROR_TILE = "com.samsung.android.smartmirroring.tile.SmartMirroringTile";
    static final String MIRROR_TILE_SPEC = "custom(com.samsung.android.smartmirroring/.tile.SmartMirroringTile)";
    static final int PORTRAIT = 1;
    static final int PORTRAIT_SELFIE = 0;
    private static final String QR_CONTROLLER = "com.android.systemui.qrcodescanner.controller.QRCodeScannerController";
    static final String QR_TILE = "com.sec.android.app.camera.service.QrTileService";
    static final String QR_TILE_SPEC = "custom(com.sec.android.app.camera/.service.QrTileService)";
    static final int SELFIE = 3;
    static final int VIDEO = 2;
    private static volatile List<ShortcutInfo> cameraShortcuts;
    private static volatile List<ShortcutInfo> clockShortcuts;
    private static volatile WeakReference<Object> qrController;
    private static long shortcutsAt;
    private static final String[] STOPWATCH_ACTIVITIES = {"com.sec.android.app.clockpackage.stopwatch.activity.StopwatchActivity", "com.sec.android.app.clockpackage.stopwatch.StopwatchActivity"};
    private static final Set<String> LOGGED = new HashSet();
    private static final String[] W_PORTRAIT = {"portrait", "live_focus", "livefocus", "live focus", "портрет"};
    private static final String[] W_SELFIE = {"selfie", "front", "селфи", "фронт"};
    private static final String[] W_VIDEO = {"video", "record", "видео", "запис"};
    private static final String[] W_STOPWATCH = {"stopwatch", "stop_watch", "секундомер"};

    private LaunchActions() {
    }

    static void installHooks(ClassLoader classLoader) {
        SafeHook.Body body;
        try {
            Class<?> cls = Class.forName(QR_CONTROLLER, false, classLoader);
            body = LaunchActions$$Lambda$1.instance;
            XposedBridge.hookAllConstructors(cls, SafeHook.after("qr controller", body));
        } catch (Throwable th) {
            XLog.e("launchers: no com.android.systemui.qrcodescanner.controller.QRCodeScannerController", th);
        }
    }

    static /* synthetic */ void lambda$installHooks$0(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        qrController = new WeakReference<>(methodHookParam.thisObject);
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

    static boolean startable(Intent intent) {
        return Launch.startable(intent);
    }

    static boolean startFirst(Intent... intentArr) {
        int length = intentArr.length;
        for (int i = PORTRAIT_SELFIE; i < length; i += PORTRAIT) {
            Intent intent = intentArr[i];
            if (intent != null && startable(intent)) {
                Launch.start(intent);
                return true;
            }
        }
        return false;
    }

    static boolean keyguardLocked() {
        try {
            KeyguardManager keyguardManager = (KeyguardManager) Controls.context().getSystemService(KeyguardManager.class);
            if (keyguardManager != null) {
                if (keyguardManager.isKeyguardLocked()) {
                    return true;
                }
            }
            return false;
        } catch (Throwable th) {
            return false;
        }
    }

    static void afterUnlock(Runnable runnable) {
        Object obj;
        Runnable lambdaFactory$ = LaunchActions$$Lambda$2.lambdaFactory$(runnable);
        if (keyguardLocked() && (obj = Launch.starter) != null) {
            try {
                obj.getClass().getMethod("executeRunnableDismissingKeyguard", Runnable.class, Runnable.class, Boolean.TYPE, Boolean.TYPE, Boolean.TYPE).invoke(obj, lambdaFactory$, null, true, true, false);
                return;
            } catch (Throwable th) {
                logOnce("launchers: executeRunnableDismissingKeyguard", th);
            }
        }
        lambdaFactory$.run();
        Launch.collapse();
    }

    static /* synthetic */ void lambda$afterUnlock$1(Runnable runnable) {
        try {
            runnable.run();
        } catch (Throwable th) {
            XLog.e("launchers: after unlock", th);
        }
    }

    static void refreshShortcuts() {
        Runnable runnable;
        long uptimeMillis = SystemClock.uptimeMillis();
        if (shortcutsAt == 0 || uptimeMillis - shortcutsAt >= 60000) {
            shortcutsAt = uptimeMillis;
            try {
                Handler background = Controls.background();
                runnable = LaunchActions$$Lambda$3.instance;
                background.post(runnable);
            } catch (Throwable th) {
                XLog.e("launchers: shortcuts", th);
            }
        }
    }

    static /* synthetic */ void lambda$refreshShortcuts$2() {
        List<ShortcutInfo> query = query(CAMERA);
        if (query != null) {
            cameraShortcuts = query;
        }
        List<ShortcutInfo> query2 = query(CLOCK);
        if (query2 != null) {
            clockShortcuts = query2;
        }
    }

    private static List<ShortcutInfo> query(String str) {
        List<ShortcutInfo> shortcuts;
        Context context = Controls.context();
        if (context == null) {
            return null;
        }
        try {
            LauncherApps launcherApps = (LauncherApps) context.getSystemService(LauncherApps.class);
            if (launcherApps == null) {
                shortcuts = null;
            } else if (!launcherApps.hasShortcutHostPermission()) {
                logOnce("launchers: no shortcut host permission", null);
                shortcuts = null;
            } else {
                shortcuts = launcherApps.getShortcuts(new LauncherApps.ShortcutQuery().setPackage(str).setQueryFlags(9), Process.myUserHandle());
            }
            return shortcuts;
        } catch (Throwable th) {
            logOnce("launchers: shortcuts of " + str, th);
            return null;
        }
    }

    private static boolean has(String str, String... strArr) {
        int length = strArr.length;
        for (int i = PORTRAIT_SELFIE; i < length; i += PORTRAIT) {
            if (str.contains(strArr[i])) {
                return true;
            }
        }
        return false;
    }

    private static ShortcutInfo match(List<ShortcutInfo> list, int i) {
        boolean z;
        if (list == null) {
            return null;
        }
        for (ShortcutInfo shortcutInfo : list) {
            try {
                if (shortcutInfo.isEnabled()) {
                    String lowerCase = (shortcutInfo.getId() + " " + ((Object) shortcutInfo.getShortLabel()) + " " + ((Object) shortcutInfo.getLongLabel())).toLowerCase(Locale.ROOT);
                    boolean has = has(lowerCase, W_PORTRAIT);
                    boolean has2 = has(lowerCase, W_SELFIE);
                    switch (i) {
                        case PORTRAIT_SELFIE /* 0 */:
                            if (!has || !has2) {
                                z = PORTRAIT_SELFIE;
                                break;
                            } else {
                                z = PORTRAIT;
                                break;
                            }
                        case PORTRAIT /* 1 */:
                            if (!has || has2) {
                                z = PORTRAIT_SELFIE;
                                break;
                            } else {
                                z = PORTRAIT;
                                break;
                            }
                        case VIDEO /* 2 */:
                            if (!has(lowerCase, W_VIDEO) || has) {
                                z = PORTRAIT_SELFIE;
                                break;
                            } else {
                                z = PORTRAIT;
                                break;
                            }
                        case SELFIE /* 3 */:
                            if (has2 && !has && !has(lowerCase, W_VIDEO)) {
                                z = PORTRAIT;
                                break;
                            } else {
                                z = PORTRAIT_SELFIE;
                                break;
                            }
                        default:
                            z = has(lowerCase, W_STOPWATCH);
                            break;
                    }
                    if (z) {
                        return shortcutInfo;
                    }
                } else {
                    continue;
                }
            } catch (Throwable th) {
            }
        }
        return null;
    }

    private static boolean startShortcut(ShortcutInfo shortcutInfo, Runnable runnable) {
        if (shortcutInfo == null) {
            return false;
        }
        afterUnlock(LaunchActions$$Lambda$4.lambdaFactory$(shortcutInfo, runnable));
        return true;
    }

    static /* synthetic */ void lambda$startShortcut$3(ShortcutInfo shortcutInfo, Runnable runnable) {
        try {
            ((LauncherApps) Controls.context().getSystemService(LauncherApps.class)).startShortcut(shortcutInfo, null, null);
        } catch (Throwable th) {
            XLog.e("launchers: shortcut " + shortcutInfo.getId(), th);
            if (runnable != null) {
                runnable.run();
            }
        }
    }

    static void startTimer(int i) {
        Intent putExtra = new Intent("android.intent.action.SET_TIMER").putExtra("android.intent.extra.alarm.LENGTH", Math.max(PORTRAIT, i) * 60).putExtra("android.intent.extra.alarm.SKIP_UI", true);
        if (!startFirst(new Intent(putExtra).setPackage(CLOCK), putExtra)) {
            Launch.timer();
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void stopwatch() {
        Runnable runnable;
        ShortcutInfo match = match(clockShortcuts, -1);
        runnable = LaunchActions$$Lambda$5.instance;
        if (!startShortcut(match, runnable)) {
            String[] strArr = STOPWATCH_ACTIVITIES;
            int length = strArr.length;
            for (int i = PORTRAIT_SELFIE; i < length; i += PORTRAIT) {
                Intent component = new Intent().setComponent(new ComponentName(CLOCK, strArr[i]));
                if (startable(component)) {
                    Launch.start(component);
                    return;
                }
            }
            Launch.open(CLOCK);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void createAlarm() {
        Intent intent = new Intent("android.intent.action.SET_ALARM");
        if (!startFirst(new Intent(intent).setPackage(CLOCK), intent)) {
            Launch.open(CLOCK);
        }
    }

    private static Intent front(Intent intent) {
        return intent.putExtra("android.intent.extras.CAMERA_FACING", PORTRAIT).putExtra("android.intent.extras.LENS_FACING_FRONT", PORTRAIT).putExtra("android.intent.extra.USE_FRONT_CAMERA", true);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void camera(int i) {
        Runnable runnable;
        boolean z = (i == 0 || i == SELFIE) ? PORTRAIT : PORTRAIT_SELFIE;
        if (keyguardLocked()) {
            if (!z || !secureCamera(true)) {
                Launch.camera();
                return;
            }
        }
        ShortcutInfo match = match(cameraShortcuts, i);
        runnable = LaunchActions$$Lambda$6.instance;
        if (!startShortcut(match, runnable)) {
            switch (i) {
                case PORTRAIT /* 1 */:
                    Launch.camera();
                    break;
                case VIDEO /* 2 */:
                    Intent intent = new Intent("android.media.action.VIDEO_CAMERA");
                    if (!startFirst(new Intent(intent).setPackage(CAMERA), intent)) {
                        Launch.camera();
                        break;
                    }
                    break;
                default:
                    Intent front = front(new Intent("android.media.action.STILL_IMAGE_CAMERA"));
                    if (!startFirst(new Intent(front).setPackage(CAMERA), front)) {
                        Launch.camera();
                        break;
                    }
                    break;
            }
        }
    }

    private static boolean secureCamera(boolean z) {
        Context context = Controls.context();
        try {
            Intent addFlags = new Intent("android.media.action.STILL_IMAGE_CAMERA_SECURE").setPackage(CAMERA).addFlags(276824064);
            if (z) {
                front(addFlags);
            }
            if (!startable(addFlags)) {
                return false;
            }
            context.startActivity(addFlags);
            Launch.collapse();
            return true;
        } catch (Throwable th) {
            XLog.e("launchers: secure camera", th);
            return false;
        }
    }

    static void mirroring() {
        if (!Sys.clickTile(MIRROR_TILE_SPEC) && !Launch.clickTile(MIRROR, MIRROR_TILE) && !startFirst(new Intent().setComponent(new ComponentName(MIRROR, "com.samsung.android.smartmirroring.CastingActivity")), new Intent("android.settings.CAST_SETTINGS"))) {
            logOnce("launchers: nothing opens Smart View", null);
        }
    }

    static void scanner() {
        if (!Sys.clickTile(QR_TILE_SPEC) && !Launch.clickTile(CAMERA, QR_TILE)) {
            WeakReference<Object> weakReference = qrController;
            Object obj = Sys.get(weakReference != null ? weakReference.get() : null, "mIntent");
            if ((!(obj instanceof Intent) || !startFirst(new Intent((Intent) obj))) && !Sys.clickTile("qr_code_scanner")) {
                Launch.camera();
            }
        }
    }

    static boolean powerNeedsUnlock() {
        Context context = Controls.context();
        try {
            KeyguardManager keyguardManager = (KeyguardManager) context.getSystemService(KeyguardManager.class);
            if (keyguardManager != null && keyguardManager.isKeyguardLocked() && keyguardManager.isDeviceLocked()) {
                if (Settings.Secure.getInt(context.getContentResolver(), "lock_function_val", PORTRAIT_SELFIE) != 0) {
                    return true;
                }
            }
            return false;
        } catch (Throwable th) {
            XLog.e("launchers: lock functions", th);
            return true;
        }
    }

    static Object globalActions() {
        Object globalActions = Sys.globalActions();
        if (globalActions == null) {
            try {
                ClassLoader classLoader = Sys.classLoader();
                Class<?> cls = Class.forName(DEPENDENCY, false, classLoader);
                Field declaredField = cls.getDeclaredField("sDependency");
                declaredField.setAccessible(true);
                Object obj = declaredField.get(null);
                if (obj == null) {
                    return null;
                }
                Method declaredMethod = cls.getDeclaredMethod("getDependencyInner", Object.class);
                declaredMethod.setAccessible(true);
                return declaredMethod.invoke(obj, Class.forName("com.android.systemui.globalactions.GlobalActionsComponent", false, classLoader));
            } catch (Throwable th) {
                logOnce("launchers: GlobalActionsComponent from Dependency", th);
                return null;
            }
        }
        return globalActions;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void power(boolean z, Runnable runnable) {
        try {
            Controls.background().post(LaunchActions$$Lambda$7.lambdaFactory$(globalActions(), z, runnable));
        } catch (Throwable th) {
            XLog.e("launchers: power", th);
            if (runnable != null) {
                runnable.run();
            }
            onePowerMenu();
        }
    }

    static /* synthetic */ void lambda$power$7(Object obj, boolean z, Runnable runnable) {
        boolean z2 = true;
        if (obj != null) {
            try {
                if (z) {
                    obj.getClass().getMethod("reboot", Boolean.TYPE).invoke(obj, false);
                } else {
                    obj.getClass().getMethod("shutdown", new Class[PORTRAIT_SELFIE]).invoke(obj, new Object[PORTRAIT_SELFIE]);
                }
            } catch (Throwable th) {
                XLog.e("launchers: " + (z ? "reboot" : "shutdown"), th);
                z2 = PORTRAIT_SELFIE;
            }
        } else {
            XLog.i("launchers: no GlobalActionsComponent");
            z2 = PORTRAIT_SELFIE;
        }
        if (!z2) {
            Controls.handler().post(LaunchActions$$Lambda$8.lambdaFactory$(runnable));
        }
    }

    static /* synthetic */ void lambda$power$6(Runnable runnable) {
        if (runnable != null) {
            runnable.run();
        }
        onePowerMenu();
    }

    static void onePowerMenu() {
        try {
            Class.forName("com.android.systemui.globalactions.presentation.view.SamsungGlobalActionsDialog", false, Sys.classLoader()).getMethod("showGlobalActionsfromQuickPanel", new Class[PORTRAIT_SELFIE]).invoke(null, new Object[PORTRAIT_SELFIE]);
        } catch (Throwable th) {
            logOnce("launchers: showGlobalActionsfromQuickPanel", th);
            try {
                Object globalActions = Sys.globalActions();
                if (globalActions != null) {
                    globalActions.getClass().getMethod("handleShowGlobalActionsMenu", Integer.TYPE).invoke(globalActions, Integer.valueOf(PORTRAIT_SELFIE));
                    return;
                }
            } catch (Throwable th2) {
                logOnce("launchers: handleShowGlobalActionsMenu", th2);
            }
            Launch.powerMenu();
        }
    }
}
