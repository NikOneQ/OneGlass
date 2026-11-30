package dev.flexy.controlcenter;

import android.app.KeyguardManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import android.provider.Settings;
import java.lang.ref.WeakReference;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArrayList;

/* loaded from: classes.dex */
final class Launch {
    private static final Set<String> LOGGED = new HashSet();
    static final List<WeakReference<Object>> TILES = new CopyOnWriteArrayList();
    static volatile Object starter;

    private Launch() {
    }

    private static void logOnce(String str, Throwable th) {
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
        Context context = Controls.context();
        if (context == null || intent == null) {
            return false;
        }
        try {
            ResolveInfo resolveActivity = context.getPackageManager().resolveActivity(intent, 65536);
            if (resolveActivity == null || resolveActivity.activityInfo == null) {
                return false;
            }
            ActivityInfo activityInfo = resolveActivity.activityInfo;
            if (!activityInfo.enabled) {
                return false;
            }
            if (activityInfo.applicationInfo != null && !activityInfo.applicationInfo.enabled) {
                return false;
            }
            if (!activityInfo.exported && !context.getPackageName().equals(activityInfo.packageName)) {
                return false;
            }
            if (activityInfo.permission != null) {
                if (context.checkSelfPermission(activityInfo.permission) != 0) {
                    return false;
                }
            }
            return true;
        } catch (Throwable th) {
            logOnce("launch: resolve " + intent.getAction() + " " + intent.getComponent(), th);
            return false;
        }
    }

    static boolean start(Intent intent) {
        if (intent == null || !startable(intent)) {
            return false;
        }
        intent.addFlags(270532608);
        Object obj = starter;
        if (obj != null) {
            try {
                obj.getClass().getMethod("postStartActivityDismissingKeyguard", Intent.class, Integer.TYPE).invoke(obj, intent, 0);
                return true;
            } catch (Throwable th) {
                XLog.e("activity starter", th);
            }
        }
        try {
            Controls.context().startActivity(intent);
        } catch (Throwable th2) {
            XLog.e("start " + intent, th2);
        }
        collapse();
        return true;
    }

    static void collapse() {
        try {
            Object systemService = Controls.context().getSystemService("statusbar");
            systemService.getClass().getMethod("collapsePanels", new Class[0]).invoke(systemService, new Object[0]);
        } catch (Throwable th) {
            XLog.e("collapse", th);
        }
    }

    static Intent app(String str) {
        try {
            return Controls.context().getPackageManager().getLaunchIntentForPackage(str);
        } catch (Throwable th) {
            return null;
        }
    }

    static Intent first(Intent... intentArr) {
        for (Intent intent : intentArr) {
            if (intent != null && startable(intent)) {
                return intent;
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void camera() {
        Context context = Controls.context();
        try {
            KeyguardManager keyguardManager = (KeyguardManager) context.getSystemService(KeyguardManager.class);
            if (keyguardManager != null && keyguardManager.isKeyguardLocked()) {
                Intent addFlags = new Intent("android.media.action.STILL_IMAGE_CAMERA_SECURE").setPackage("com.sec.android.app.camera").addFlags(276824064);
                if (startable(addFlags)) {
                    context.startActivity(addFlags);
                    collapse();
                    return;
                }
            }
        } catch (Throwable th) {
            XLog.e("secure camera", th);
        }
        start(first(new Intent("android.intent.action.MAIN").addCategory("android.intent.category.LAUNCHER").setComponent(new ComponentName("com.sec.android.app.camera", "com.sec.android.app.camera.Camera")), new Intent("android.media.action.STILL_IMAGE_CAMERA")));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void calculator() {
        start(first(app("com.sec.android.app.popupcalculator"), new Intent("android.intent.action.MAIN").addCategory("android.intent.category.APP_CALCULATOR")));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void timer() {
        start(first(new Intent("android.intent.action.SHOW_TIMERS"), app("com.sec.android.app.clockpackage")));
    }

    static void scanner() {
        if (clickTile("com.sec.android.app.camera", "com.sec.android.app.camera.service.QrTileService")) {
            return;
        }
        start(first(new Intent().setComponent(new ComponentName("com.sec.android.app.camera", "com.sec.android.app.camera.QrScannerActivity")), new Intent("android.media.action.STILL_IMAGE_CAMERA")));
    }

    static void mirroring() {
        if (clickTile("com.samsung.android.smartmirroring", "com.samsung.android.smartmirroring.tile.SmartMirroringTile")) {
            return;
        }
        start(first(new Intent().setComponent(new ComponentName("com.samsung.android.smartmirroring", "com.samsung.android.smartmirroring.CastingActivity")), new Intent("android.settings.CAST_SETTINGS")));
    }

    static void quickShare() {
        if (clickTile("com.samsung.android.app.sharelive", "com.samsung.android.app.sharelive.presentation.quickpanel.DeviceVisibilityTileService")) {
            return;
        }
        start(first(new Intent("android.service.quicksettings.action.QS_TILE_PREFERENCES").setPackage("com.samsung.android.app.sharelive"), app("com.samsung.android.app.sharelive"), new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.fromParts("package", "com.samsung.android.app.sharelive", null))));
    }

    static boolean clickTile(String str, String str2) {
        for (WeakReference<Object> weakReference : TILES) {
            Object obj = weakReference.get();
            if (obj == null) {
                TILES.remove(weakReference);
            } else {
                try {
                    if (Boolean.TRUE.equals(obj.getClass().getMethod("isDestroyed", new Class[0]).invoke(obj, new Object[0]))) {
                        TILES.remove(weakReference);
                    } else {
                        ComponentName componentName = (ComponentName) obj.getClass().getMethod("getComponent", new Class[0]).invoke(obj, new Object[0]);
                        if (componentName != null && str.equals(componentName.getPackageName()) && str2.equals(componentName.getClassName())) {
                            obj.getClass().getMethod("click", new Class[0]).invoke(obj, new Object[0]);
                            return true;
                        }
                    }
                } catch (Throwable th) {
                    XLog.e("tile " + str2, th);
                }
            }
        }
        return false;
    }

    /* JADX WARN: Removed duplicated region for block: B:17:0x0033  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x0041  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static void secured(Runnable runnable) {
        boolean z;
        KeyguardManager keyguardManager;
        if (runnable != null) {
            Runnable lambdaFactory$ = Launch$$Lambda$1.lambdaFactory$(runnable);
            Context context = Controls.context();
            try {
                keyguardManager = (KeyguardManager) context.getSystemService(KeyguardManager.class);
            } catch (Throwable th) {
                XLog.e("lock functions", th);
                z = true;
            }
            if (keyguardManager != null && keyguardManager.isKeyguardLocked() && keyguardManager.isDeviceLocked()) {
                if (Settings.Secure.getInt(context.getContentResolver(), "lock_function_val", 0) != 0) {
                    z = true;
                    if (z) {
                        lambdaFactory$.run();
                        return;
                    }
                    Object obj = starter;
                    if (obj != null) {
                        try {
                            obj.getClass().getMethod("postQSRunnableDismissingKeyguard", Runnable.class).invoke(obj, lambdaFactory$);
                            return;
                        } catch (Throwable th2) {
                            XLog.e("dismiss keyguard", th2);
                            return;
                        }
                    }
                    return;
                }
            }
            z = false;
            if (z) {
            }
        }
    }

    static /* synthetic */ void lambda$secured$0(Runnable runnable) {
        try {
            runnable.run();
        } catch (Throwable th) {
            XLog.e("secured action", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void settings(String str) {
        start(new Intent(str));
    }

    static void mediaOutput(String str) {
        try {
            FeatureMedia.openOutput(str);
        } catch (Throwable th) {
            XLog.e("media output", th);
            settings("android.settings.SOUND_SETTINGS");
        }
    }

    static void powerMenu() {
        try {
            Object invoke = Class.forName("android.view.WindowManagerGlobal").getMethod("getWindowManagerService", new Class[0]).invoke(null, new Object[0]);
            invoke.getClass().getMethod("showGlobalActions", new Class[0]).invoke(invoke, new Object[0]);
        } catch (Throwable th) {
            XLog.e("power menu", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void open(String str) {
        Intent app = app(str);
        if (app != null) {
            start(app);
        }
    }
}
