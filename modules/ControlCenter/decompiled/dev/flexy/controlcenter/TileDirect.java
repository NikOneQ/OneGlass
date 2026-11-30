package dev.flexy.controlcenter;

import android.content.ContentResolver;
import android.content.Context;
import android.location.LocationManager;
import android.os.Handler;
import android.os.UserHandle;
import android.provider.Settings;
import dev.flexy.controlcenter.EditTiles;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.HashSet;

/* loaded from: classes.dex */
final class TileDirect {
    private static final HashMap<String, String> AOSP = new HashMap<>();
    private static final HashSet<String> LOGGED = new HashSet<>();

    /* JADX INFO: Access modifiers changed from: private */
    interface Task {
        void run() throws Exception;
    }

    private TileDirect() {
    }

    static {
        for (String[] strArr : new String[][]{new String[]{"wifi", "WifiTile"}, new String[]{"bt", "SBluetoothTile"}, new String[]{"airplane", "AirplaneModeTile"}, new String[]{"cell", "MobileDataTile"}, new String[]{"hotspot", "HotspotTile"}, new String[]{"location", "LocationTile"}, new String[]{"rotation", "SRotationLockTile"}, new String[]{"dark", "UiModeNightTile"}, new String[]{"modes", "ModesTile"}, new String[]{"sync", "SyncTile"}}) {
            AOSP.put(strArr[0], strArr[1]);
        }
    }

    static void path(String str, String str2) {
    }

    static boolean click(EditTiles.Mirror mirror) {
        Object tile;
        String str;
        Runnable runnable;
        Runnable runnable2;
        Runnable runnable3;
        Runnable runnable4;
        if (mirror != null) {
            try {
                if (mirror.state != 0) {
                    String classOf = EditTiles.classOf(mirror);
                    String str2 = classOf == null ? AOSP.get(mirror.spec) : classOf;
                    if (str2 == null) {
                        return false;
                    }
                    switch (str2) {
                        case "HotspotTile":
                            ConnState.toggleHotspot();
                            str = "SemWifiManager.setWifiApEnabled (ConnState.toggleHotspot)";
                            break;
                        case "ModesDndTile":
                        case "DndTile":
                            FocusModes.toggleDnd();
                            str = "NotificationManager.setZenMode (FocusModes.toggleDnd)";
                            break;
                        case "ModesTile":
                            FocusModes.toggleLastUsed();
                            str = "FocusModes.toggleLastUsed";
                            break;
                        case "WifiTile":
                            Launch.secured(TileDirect$$Lambda$1.lambdaFactory$(!Controls.now.wifi));
                            str = "WifiManager.setWifiEnabled (Controls.setWifi)";
                            break;
                        case "SBluetoothTile":
                        case "BluetoothTile":
                            Launch.secured(TileDirect$$Lambda$2.lambdaFactory$(!Controls.now.bluetooth));
                            str = "BluetoothAdapter.enable/disable (Controls.setBluetooth)";
                            break;
                        case "AirplaneModeTile":
                            Launch.secured(TileDirect$$Lambda$3.lambdaFactory$(!Controls.now.airplane));
                            str = "ConnectivityManager.setAirplaneMode (Controls.setAirplane)";
                            break;
                        case "MobileDataTile":
                            if (Controls.now.hasSim && !Controls.now.airplane) {
                                Launch.secured(TileDirect$$Lambda$4.lambdaFactory$(!Controls.now.data));
                                str = "TelephonyManager.setDataEnabledForReason (Controls.setMobileData)";
                                break;
                            } else {
                                return false;
                            }
                            break;
                        case "NfcTile":
                            if (!Controls.now.nfcPresent) {
                                return false;
                            }
                            runnable4 = TileDirect$$Lambda$5.instance;
                            Launch.secured(runnable4);
                            str = "NfcAdapter.enable/disable (ConnState.toggleNfc)";
                            break;
                        case "LocationTile":
                            runnable3 = TileDirect$$Lambda$6.instance;
                            Launch.secured(runnable3);
                            str = "LocationManager.setLocationEnabledForUser";
                            break;
                        case "DataSaverTile":
                            runnable2 = TileDirect$$Lambda$7.instance;
                            Launch.secured(runnable2);
                            str = "NetworkPolicyManager.setRestrictBackground";
                            break;
                        case "SyncTile":
                            runnable = TileDirect$$Lambda$8.instance;
                            Launch.secured(runnable);
                            str = "ContentResolver.setMasterSyncAutomaticallyAsUser";
                            break;
                        case "SRotationLockTile":
                            Controls.setRotationLocked(!Controls.now.rotationLocked);
                            str = "RotationPolicy.setRotationLock (Controls.setRotationLocked)";
                            break;
                        case "UiModeNightTile":
                            DSState.toggleDark();
                            str = "DSState.toggleDark (its tile, else UiModeManager)";
                            break;
                        case "BlueLightFilterTile":
                            if (mirror.state == 1 && (tile = EditTiles.tile(mirror)) != null) {
                                eyeComfortOn(tile);
                                str = "BlueLightFilterTile.setMode(true) where its click asks for location";
                                break;
                            }
                            return false;
                        default:
                            return false;
                    }
                    path(mirror.spec, str);
                    optimistic(mirror);
                    return true;
                }
            } catch (Throwable th) {
                XLog.e("tile direct " + (mirror != null ? mirror.spec : ""), th);
                return false;
            }
        }
        return false;
    }

    static /* synthetic */ void lambda$click$6() {
        Task task;
        task = TileDirect$$Lambda$15.instance;
        background("location", task);
    }

    static /* synthetic */ void lambda$click$8() {
        Task task;
        task = TileDirect$$Lambda$14.instance;
        background("data saver", task);
    }

    static /* synthetic */ void lambda$click$10() {
        Task task;
        task = TileDirect$$Lambda$13.instance;
        background("sync", task);
    }

    static boolean eyeComfort() {
        Object tile = Sys.tile("BlueLightFilterTile");
        if (tile == null) {
            tile = CtlTiles.request("BlueLightFilter");
        }
        if (tile == null) {
            return false;
        }
        Integer num = 0;
        if (num.equals(Sys.get(Sys.call(tile, "getState", new Object[0]), "state"))) {
            return clickObject(tile);
        }
        if (!DSState.eyeComfort) {
            eyeComfortOn(tile);
            return true;
        }
        return clickObject(tile);
    }

    private static void optimistic(EditTiles.Mirror mirror) {
        if (mirror.state == 1 || mirror.state == 2) {
            mirror.state = 3 - mirror.state;
        }
        Handler handler = Controls.handler();
        if (handler != null) {
            handler.postDelayed(mirror.refresh, 700L);
            handler.postDelayed(mirror.refresh, 2000L);
        }
        try {
            ControlCenter.refreshAll();
        } catch (Throwable th) {
            XLog.e("tile direct refresh", th);
        }
    }

    private static void background(String str, Task task) {
        Handler background = Controls.background();
        if (background != null) {
            background.post(TileDirect$$Lambda$9.lambdaFactory$(task, str));
        }
    }

    static /* synthetic */ void lambda$background$11(Task task, String str) {
        try {
            task.run();
        } catch (Throwable th) {
            XLog.e("tile direct " + str, th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void dataSaver() throws Exception {
        Context context = Controls.context();
        Class<?> cls = Class.forName("android.net.NetworkPolicyManager");
        Object invoke = cls.getMethod("from", Context.class).invoke(null, context);
        boolean equals = Boolean.TRUE.equals(cls.getMethod("getRestrictBackground", new Class[0]).invoke(invoke, new Object[0]));
        Method method = cls.getMethod("setRestrictBackground", Boolean.TYPE);
        Object[] objArr = new Object[1];
        objArr[0] = Boolean.valueOf(equals ? false : true);
        method.invoke(invoke, objArr);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void location() throws Exception {
        LocationManager locationManager = (LocationManager) Controls.context().getSystemService(LocationManager.class);
        UserHandle of = UserHandle.of(ConnState.currentUser());
        locationManager.getClass().getMethod("setLocationEnabledForUser", Boolean.TYPE, UserHandle.class).invoke(locationManager, Boolean.valueOf(!Boolean.TRUE.equals(locationManager.getClass().getMethod("isLocationEnabledForUser", UserHandle.class).invoke(locationManager, of))), of);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void sync() throws Exception {
        int currentUser = ConnState.currentUser();
        ContentResolver.class.getMethod("setMasterSyncAutomaticallyAsUser", Boolean.TYPE, Integer.TYPE).invoke(null, Boolean.valueOf(!Boolean.TRUE.equals(ContentResolver.class.getMethod("getMasterSyncAutomaticallyAsUser", Integer.TYPE).invoke(null, Integer.valueOf(currentUser)))), Integer.valueOf(currentUser));
    }

    private static void eyeComfortOn(Object obj) {
        Handler background = Controls.background();
        Handler handler = Controls.handler();
        if (background == null || handler == null) {
            clickObject(obj);
        } else {
            background.post(TileDirect$$Lambda$10.lambdaFactory$(handler, obj));
        }
    }

    static /* synthetic */ void lambda$eyeComfortOn$14(Handler handler, Object obj) {
        boolean z = false;
        try {
            ContentResolver contentResolver = Controls.context().getContentResolver();
            if (Settings.Secure.getInt(contentResolver, "location_mode", 0) == 0) {
                if (Settings.System.getInt(contentResolver, "blue_light_filter_type", 0) == 2) {
                    z = true;
                }
            }
        } catch (Throwable th) {
            XLog.e("tile direct: eye comfort settings", th);
        }
        handler.post(TileDirect$$Lambda$11.lambdaFactory$(z, obj));
    }

    static /* synthetic */ void lambda$eyeComfortOn$13(boolean z, Object obj) {
        try {
            if (z) {
                Launch.secured(TileDirect$$Lambda$12.lambdaFactory$(obj));
            } else {
                clickObject(obj);
            }
        } catch (Throwable th) {
            XLog.e("tile direct: eye comfort", th);
        }
    }

    static /* synthetic */ void lambda$eyeComfortOn$12(Object obj) {
        if (hasSetMode(obj)) {
            Sys.call(obj, "setMode", Boolean.TRUE);
        } else {
            clickObject(obj);
        }
        Sys.call(obj, "refreshState", new Object[0]);
    }

    private static boolean hasSetMode(Object obj) {
        for (Class<?> cls = obj.getClass(); cls != null; cls = cls.getSuperclass()) {
            try {
                cls.getDeclaredMethod("setMode", Boolean.TYPE);
                return true;
            } catch (NoSuchMethodException e) {
            } catch (Throwable th) {
                return false;
            }
        }
        return false;
    }

    static boolean clickObject(Object obj) {
        Method method;
        if (obj == null) {
            return false;
        }
        try {
            obj.getClass().getMethod("click", new Class[0]).invoke(obj, new Object[0]);
            return true;
        } catch (Throwable th) {
            for (Class<?> cls = obj.getClass(); cls != null; cls = cls.getSuperclass()) {
                try {
                    Method[] declaredMethods = cls.getDeclaredMethods();
                    int length = declaredMethods.length;
                    int i = 0;
                    while (true) {
                        if (i >= length) {
                            method = null;
                            break;
                        }
                        method = declaredMethods[i];
                        if ("click".equals(method.getName()) && method.getParameterTypes().length == 1 && !method.getParameterTypes()[0].isPrimitive()) {
                            break;
                        }
                        i++;
                    }
                    if (method != null) {
                        method.setAccessible(true);
                        method.invoke(obj, null);
                        return true;
                    }
                } catch (Throwable th2) {
                    XLog.e("tile direct: click", th2);
                    return false;
                }
            }
            return false;
        }
    }
}
