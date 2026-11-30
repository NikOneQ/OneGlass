package dev.flexy.controlcenter;

import android.content.Intent;
import android.net.wifi.ScanResult;
import android.net.wifi.WifiManager;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* loaded from: classes.dex */
final class ConnWifi {
    private static final String CALLBACK = "com.android.systemui.statusbar.connectivity.AccessPointController$AccessPointCallback";
    private static final String CONNECT_CALLBACK = "com.android.wifitrackerlib.WifiEntry$ConnectCallback";
    private static final long SEARCH_MS = 8000;
    private static Object apc;
    private static int generation;
    private static Handler main;
    static List<Net> nets = new ArrayList();
    private static Object proxy;
    private static boolean started;
    private static int users;
    private static boolean viaTracker;
    static boolean waiting;
    private static long waitingSince;

    static final class Net {
        Object entry;
        int level;
        boolean saved;
        boolean secured;
        int security;
        int state;
        String title;

        Net() {
        }
    }

    private ConnWifi() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Handler main() {
        if (main == null) {
            main = new Handler(Looper.getMainLooper());
        }
        return main;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void start() {
        users++;
        if (!started) {
            started = true;
            waiting = true;
            waitingSince = SystemClock.uptimeMillis();
            generation++;
            viaTracker = false;
            try {
                viaTracker = attach();
            } catch (Throwable th) {
                ConnRefl.once("conn: wifi tracker", th);
                viaTracker = false;
            }
            if (!viaTracker) {
                ConnRefl.once("conn: wifi menu without WifiPickerTracker (scan results)", null);
            }
            poll(generation, 0L);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void stop() {
        users = Math.max(0, users - 1);
        if (users == 0) {
            stopNow();
        }
    }

    private static void stopNow() {
        users = 0;
        if (started) {
            started = false;
            generation++;
            try {
                detach();
            } catch (Throwable th) {
                ConnRefl.once("conn: wifi tracker stop", th);
            }
        }
    }

    private static boolean attach() throws Exception {
        boolean z;
        Object accessPoints = Sys.accessPoints();
        Object wifiPickerTracker = Sys.wifiPickerTracker();
        if (accessPoints == null || wifiPickerTracker == null) {
            return false;
        }
        Object obj = Sys.get(accessPoints, "mCallbacks");
        if (!(obj instanceof List)) {
            return false;
        }
        ClassLoader classLoader = accessPoints.getClass().getClassLoader();
        if (proxy == null) {
            proxy = Proxy.newProxyInstance(classLoader, new Class[]{Class.forName(CALLBACK, false, classLoader)}, new Callback());
        }
        List list = (List) obj;
        if (list.contains(proxy)) {
            z = false;
        } else {
            list.add(proxy);
            z = true;
        }
        apc = accessPoints;
        if (z && list.size() == 1) {
            if (hasWifiManager(accessPoints)) {
                ConnRefl.run(wifiPickerTracker, "onStart", new Object[0]);
            } else {
                lifecycle(accessPoints, "STARTED");
            }
        }
        ConnRefl.run(accessPoints, "scanForAccessPoints", new Object[0]);
        if (!ConnRefl.run(wifiPickerTracker, "semForceScan", new Object[0]) && wifiPickerTracker != null && !ConnRefl.has(wifiPickerTracker, "semForceScan", 0)) {
            ConnRefl.once("conn: One UI 8.0 path (no WifiPickerTracker.semForceScan): AccessPointController.scanForAccessPoints only", null);
        }
        return true;
    }

    private static void detach() {
        Object obj = apc;
        apc = null;
        if (obj != null && proxy != null) {
            Object obj2 = Sys.get(obj, "mCallbacks");
            if (obj2 instanceof List) {
                List list = (List) obj2;
                if (list.remove(proxy) && list.isEmpty()) {
                    if (hasWifiManager(obj)) {
                        Object obj3 = Sys.get(obj, "mWifiPickerTracker");
                        if (obj3 != null) {
                            ConnRefl.run(obj3, "onStop", new Object[0]);
                            return;
                        }
                        return;
                    }
                    lifecycle(obj, "CREATED");
                }
            }
        }
    }

    private static boolean hasWifiManager(Object obj) {
        Object obj2 = Sys.get(obj, "mWifiPickerTrackerFactory");
        return obj2 == null || Sys.get(obj2, "wifiManager") != null;
    }

    private static void lifecycle(Object obj, String str) {
        try {
            Object obj2 = Sys.get(obj, "mLifecycle");
            if (obj2 != null) {
                Field declaredField = Class.forName("androidx.lifecycle.Lifecycle$State", false, obj.getClass().getClassLoader()).getDeclaredField(str);
                declaredField.setAccessible(true);
                Object obj3 = declaredField.get(null);
                if (obj3 != null) {
                    ConnRefl.run(obj2, "setCurrentState", obj3);
                }
            }
        } catch (Throwable th) {
            ConnRefl.once("conn: wifi lifecycle", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Callback implements InvocationHandler {
        private Callback() {
        }

        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        @Override // java.lang.reflect.InvocationHandler
        public Object invoke(Object obj, Method method, Object[] objArr) {
            char c;
            try {
                String name = method.getName();
                c = 65535;
                switch (name.hashCode()) {
                    case -1883530002:
                        if (name.equals("onAccessPointsChanged")) {
                            c = 0;
                            break;
                        }
                        break;
                    case -1776922004:
                        if (name.equals("toString")) {
                            c = 3;
                            break;
                        }
                        break;
                    case -1295482945:
                        if (name.equals("equals")) {
                            c = 1;
                            break;
                        }
                        break;
                    case 147696667:
                        if (name.equals("hashCode")) {
                            c = 2;
                            break;
                        }
                        break;
                }
            } catch (Throwable th) {
                ConnRefl.once("conn: wifi callback", th);
            }
            switch (c) {
                case 0:
                    ConnWifi.main().post(ConnWifi$Callback$$Lambda$1.lambdaFactory$(ConnWifi.generation, (objArr == null || objArr.length <= 0 || !(objArr[0] instanceof List)) ? null : new ArrayList((List) objArr[0])));
                    return null;
                case 1:
                    return Boolean.valueOf(objArr != null && objArr.length == 1 && obj == objArr[0]);
                case 2:
                    return Integer.valueOf(System.identityHashCode(obj));
                case 3:
                    return "ControlCenterWifiCallback";
                default:
                    Class<?> returnType = method.getReturnType();
                    if (returnType == Boolean.TYPE) {
                        return false;
                    }
                    return returnType == Integer.TYPE ? 0 : null;
            }
        }

        static /* synthetic */ void lambda$invoke$0(int i, List list) {
            if (ConnWifi.started && i == ConnWifi.generation && list != null) {
                ConnWifi.onEntries(list);
            }
        }
    }

    private static void poll(int i, long j) {
        main().postDelayed(ConnWifi$$Lambda$1.lambdaFactory$(i), j);
    }

    static /* synthetic */ void lambda$poll$0(int i) {
        if (started && i == generation) {
            if (!ConnState.ccShown()) {
                stopNow();
                return;
            }
            try {
                if (viaTracker && apc != null) {
                    ConnRefl.run(apc, "scanForAccessPoints", new Object[0]);
                } else {
                    readScanResults(i);
                }
            } catch (Throwable th) {
                ConnRefl.once("conn: wifi poll", th);
            }
            poll(i, 3000L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void onEntries(List<Object> list) {
        String callString;
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        HashMap hashMap = new HashMap();
        for (Object obj : list) {
            if (obj != null && (callString = ConnRefl.callString(obj, "getTitle")) != null && !callString.isEmpty() && !hashMap.containsKey(callString)) {
                hashMap.put(callString, Boolean.TRUE);
                Net net = new Net();
                net.entry = obj;
                net.title = callString;
                net.level = ConnRefl.callInt(obj, "getLevel", -1);
                net.security = ConnRefl.callInt(obj, "getSecurity", 0);
                net.secured = (net.security == 0 || net.security == 4) ? false : true;
                net.saved = ConnRefl.callBool(obj, "isSaved", false);
                net.state = ConnRefl.callInt(obj, "getConnectedState", 0);
                (net.state != 0 ? arrayList : arrayList2).add(net);
            }
        }
        arrayList.addAll(arrayList2);
        nets = arrayList;
        searched(arrayList.isEmpty() ? false : true);
        ConnState.changedNow();
    }

    private static void searched(boolean z) {
        if (z || SystemClock.uptimeMillis() - waitingSince > SEARCH_MS) {
            waiting = false;
        }
    }

    static void wifiTurnedOn() {
        if (started) {
            waiting = true;
            waitingSince = SystemClock.uptimeMillis();
        }
    }

    private static void readScanResults(int i) {
        Handler background = Controls.background();
        if (background != null) {
            background.post(ConnWifi$$Lambda$2.lambdaFactory$(i, Controls.now.wifiName));
        }
    }

    static /* synthetic */ void lambda$readScanResults$2(int i, String str) {
        ArrayList arrayList = new ArrayList();
        try {
            WifiManager wifiManager = (WifiManager) Controls.context().getSystemService(WifiManager.class);
            if (i == generation && waiting) {
                try {
                    wifiManager.startScan();
                } catch (Throwable th) {
                }
            }
            HashMap hashMap = new HashMap();
            ArrayList<Net> arrayList2 = new ArrayList();
            for (ScanResult scanResult : wifiManager.getScanResults()) {
                String str2 = scanResult.SSID;
                if (str2 != null && !str2.isEmpty()) {
                    int max = Math.max(0, Math.min(4, WifiManager.calculateSignalLevel(scanResult.level, 5)));
                    Net net = (Net) hashMap.get(str2);
                    if (net == null) {
                        Net net2 = new Net();
                        net2.title = str2;
                        net2.level = max;
                        String str3 = scanResult.capabilities != null ? scanResult.capabilities : "";
                        net2.secured = str3.contains("WEP") || str3.contains("PSK") || str3.contains("SAE") || str3.contains("EAP");
                        net2.security = net2.secured ? 2 : 0;
                        net2.state = str2.equals(str) ? 2 : 0;
                        hashMap.put(str2, net2);
                        arrayList2.add(net2);
                    } else if (max > net.level) {
                        net.level = max;
                    }
                }
            }
            for (Net net3 : arrayList2) {
                if (net3.state == 2) {
                    arrayList.add(0, net3);
                } else {
                    arrayList.add(net3);
                }
            }
        } catch (Throwable th2) {
            ConnRefl.once("conn: wifi scan results", th2);
        }
        main().post(ConnWifi$$Lambda$6.lambdaFactory$(i, arrayList));
    }

    static /* synthetic */ void lambda$readScanResults$1(int i, List list) {
        if (started && i == generation) {
            nets = list;
            searched(!list.isEmpty());
            ConnState.changedNow();
        }
    }

    static boolean join(Net net) {
        if (net == null || net.state == 2) {
            return false;
        }
        if (net.state == 1) {
            return true;
        }
        if (!viaTracker || net.entry == null || (net.secured && !net.saved)) {
            openSettings(net);
            return false;
        }
        Launch.secured(ConnWifi$$Lambda$3.lambdaFactory$(net, net.entry));
        net.state = 1;
        ConnState.changedNow();
        return true;
    }

    static /* synthetic */ void lambda$join$3(Net net, Object obj) {
        try {
            if (!ConnRefl.run(obj, "connect", connectCallback(net))) {
                openSettings(net);
            }
        } catch (Throwable th) {
            ConnRefl.once("conn: wifi connect", th);
            openSettings(net);
        }
    }

    private static Object connectCallback(Net net) {
        try {
            ClassLoader classLoader = net.entry.getClass().getClassLoader();
            return Proxy.newProxyInstance(classLoader, new Class[]{Class.forName(CONNECT_CALLBACK, false, classLoader)}, ConnWifi$$Lambda$4.lambdaFactory$(net));
        } catch (Throwable th) {
            ConnRefl.once("conn: wifi connect callback class", th);
            return null;
        }
    }

    static /* synthetic */ Object lambda$connectCallback$5(Net net, Object obj, Method method, Object[] objArr) throws Throwable {
        boolean z = false;
        try {
        } catch (Throwable th) {
            ConnRefl.once("conn: wifi connect callback", th);
        }
        if ("onConnectResult".equals(method.getName()) && objArr != null && objArr.length == 1 && (objArr[0] instanceof Integer)) {
            int intValue = ((Integer) objArr[0]).intValue();
            if (intValue != 0 && intValue == 1) {
                main().post(ConnWifi$$Lambda$5.lambdaFactory$(net));
            }
            return null;
        }
        if ("equals".equals(method.getName())) {
            if (objArr != null && obj == objArr[0]) {
                z = true;
            }
            return Boolean.valueOf(z);
        }
        if ("hashCode".equals(method.getName())) {
            return Integer.valueOf(System.identityHashCode(obj));
        }
        if ("toString".equals(method.getName())) {
            return "ControlCenterConnect";
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void openSettings(Net net) {
        Intent intent = new Intent("android.settings.WIFI_SETTINGS");
        if (net != null && net.title != null) {
            intent.putExtra("wifi_start_connect_ssid", net.title).putExtra("wifi_start_connect_security", net.security).setPackage("com.android.settings");
            if (ConnState.resolve(intent) == null) {
                intent = new Intent("android.settings.WIFI_SETTINGS");
            }
        }
        Launch.start(intent);
    }
}
