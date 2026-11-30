package dev.flexy.controlcenter;

import android.bluetooth.BluetoothClass;
import android.bluetooth.BluetoothDevice;
import android.os.Handler;
import android.os.Looper;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collection;
import java.util.ConcurrentModificationException;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;

/* loaded from: classes.dex */
final class ConnBluetooth {
    private static int generation;
    static boolean loaded;
    private static Handler main;
    private static boolean noSingleton;
    private static boolean polling;
    private static int users;
    static List<Dev> devs = new ArrayList();
    private static WeakReference<Object> singleton = new WeakReference<>(null);

    static final class Dev {
        Object cached;
        boolean connected;
        boolean connecting;
        String name;
        int battery = -1;
        String glyph = "bluetooth";

        Dev() {
        }
    }

    private ConnBluetooth() {
    }

    private static Handler main() {
        if (main == null) {
            main = new Handler(Looper.getMainLooper());
        }
        return main;
    }

    static Object manager() {
        Object obj = Sys.get(ConnState.sbt.get(), "mLocalBluetoothManager");
        if (obj == null) {
            obj = Sys.localBluetoothManager();
        }
        if (obj == null) {
            obj = singleton.get();
        }
        if (obj == null && !noSingleton) {
            obj = ConnRefl.staticField("com.android.settingslib.bluetooth.LocalBluetoothManager", "sInstance");
            if (obj != null) {
                singleton = new WeakReference<>(obj);
            } else {
                noSingleton = true;
            }
        }
        return obj;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void start() {
        users++;
        if (!polling) {
            polling = true;
            loaded = false;
            generation++;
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
        polling = false;
        generation++;
    }

    private static void poll(int i, long j) {
        main().postDelayed(ConnBluetooth$$Lambda$1.lambdaFactory$(i), j);
    }

    static /* synthetic */ void lambda$poll$0(int i) {
        if (polling && i == generation) {
            if (!ConnState.ccShown()) {
                stopNow();
            } else {
                read(i);
            }
        }
    }

    static void pollSoon() {
        if (polling) {
            generation++;
            poll(generation, 350L);
        }
    }

    private static void read(int i) {
        Handler background = Controls.background();
        if (background != null) {
            background.post(ConnBluetooth$$Lambda$2.lambdaFactory$(manager(), i));
        }
    }

    static /* synthetic */ void lambda$read$2(Object obj, int i) {
        main().post(ConnBluetooth$$Lambda$4.lambdaFactory$(i, readDevices(obj)));
    }

    static /* synthetic */ void lambda$read$1(int i, List list) {
        if (polling && i == generation) {
            devs = list;
            loaded = true;
            ConnState.changedNow();
            poll(i, 2000L);
        }
    }

    private static List<Dev> readDevices(Object obj) {
        Object obj2;
        String budsGlyph;
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        try {
            for (Object obj3 : cachedDevices(obj)) {
                BluetoothDevice bluetoothDevice = (BluetoothDevice) Sys.get(obj3, "mDevice");
                int intField = ConnRefl.intField(obj3, "mBondState", -1);
                if (intField < 0 && bluetoothDevice != null) {
                    intField = bluetoothDevice.getBondState();
                }
                if (intField == 12) {
                    Dev dev2 = new Dev();
                    dev2.cached = obj3;
                    dev2.name = ConnRefl.callString(obj3, "getName");
                    if (dev2.name == null || dev2.name.isEmpty()) {
                        dev2.name = bluetoothDevice != null ? bluetoothDevice.getAddress() : "?";
                    }
                    dev2.connected = ConnRefl.callBool(obj3, "isConnected", false);
                    if (!dev2.connected) {
                        dev2.connecting = ConnRefl.intField(obj3, "mCachedMaxConnectionState", -1) == 1;
                    }
                    if (dev2.connected && bluetoothDevice != null) {
                        Object call = ConnRefl.call(bluetoothDevice, "getBatteryLevel", new Object[0]);
                        int intValue = call instanceof Integer ? ((Integer) call).intValue() : -1;
                        if (intValue < 0 || intValue > 100) {
                            intValue = -1;
                        }
                        dev2.battery = intValue;
                    }
                    Object obj4 = Sys.get(obj3, "mBtClass");
                    if ((obj4 instanceof BluetoothClass) || bluetoothDevice == null) {
                        obj2 = obj4;
                    } else {
                        try {
                            obj2 = bluetoothDevice.getBluetoothClass();
                        } catch (Throwable th) {
                            obj2 = obj4;
                        }
                    }
                    dev2.glyph = glyphFor(obj2 instanceof BluetoothClass ? (BluetoothClass) obj2 : null);
                    if (("conn.headphones".equals(dev2.glyph) || "bluetooth".equals(dev2.glyph)) && (budsGlyph = FeatureMedia.budsGlyph(dev2.name.toLowerCase(Locale.ROOT))) != null) {
                        dev2.glyph = budsGlyph;
                    }
                    (dev2.connected ? arrayList : arrayList2).add(dev2);
                }
            }
        } catch (Throwable th2) {
            ConnRefl.once("conn: bluetooth devices", th2);
        }
        arrayList.addAll(arrayList2);
        return arrayList;
    }

    private static Collection<?> cachedDevices(Object obj) {
        Object obj2 = Sys.get(obj, "mCachedDeviceManager");
        if (obj2 == null) {
            obj2 = ConnRefl.call(obj, "getCachedDeviceManager", new Object[0]);
        }
        Object call = ConnRefl.call(obj2, "getCachedDevicesCopy", new Object[0]);
        return call instanceof Collection ? (Collection) call : new ArrayList();
    }

    static List<String> connectedNames(Object obj, Object obj2) {
        String callString;
        ArrayList arrayList = new ArrayList();
        Object obj3 = Sys.get(obj, "mConnectedDevices");
        if ((obj3 instanceof List) && !((List) obj3).isEmpty()) {
            for (int i = 0; i < 2; i++) {
                try {
                    arrayList.clear();
                    Iterator it = new ArrayList((List) obj3).iterator();
                    while (it.hasNext()) {
                        String callString2 = ConnRefl.callString(it.next(), "getName");
                        if (callString2 != null && !callString2.isEmpty()) {
                            arrayList.add(callString2);
                        }
                    }
                    return arrayList;
                } catch (ConcurrentModificationException e) {
                }
            }
        }
        arrayList.clear();
        for (Object obj4 : cachedDevices(obj2)) {
            if (ConnRefl.callBool(obj4, "isConnected", false) && (callString = ConnRefl.callString(obj4, "getName")) != null && !callString.isEmpty()) {
                arrayList.add(callString);
            }
        }
        return arrayList;
    }

    private static String glyphFor(BluetoothClass bluetoothClass) {
        if (bluetoothClass == null) {
            return "bluetooth";
        }
        int deviceClass = bluetoothClass.getDeviceClass();
        switch (deviceClass) {
            case 1044:
            case 1052:
            case 1064:
                break;
            case 1056:
                break;
            case 1060:
            case 1080:
            case 1084:
                break;
            default:
                switch (bluetoothClass.getMajorDeviceClass()) {
                    case 256:
                        break;
                    case 512:
                        break;
                    case 1024:
                        break;
                    case 1280:
                        if ((deviceClass & 64) == 0) {
                            if ((deviceClass & 128) != 0) {
                            }
                        }
                        break;
                    case 1792:
                        break;
                }
        }
        return "bluetooth";
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void toggle(Dev dev2) {
        if (dev2 != null && dev2.cached != null) {
            Object obj = dev2.cached;
            boolean z = dev2.connected;
            if (z || !dev2.connecting) {
                Launch.secured(ConnBluetooth$$Lambda$3.lambdaFactory$(z, obj));
                if (!z) {
                    dev2.connecting = true;
                    ConnState.changedNow();
                }
            }
        }
    }

    static /* synthetic */ void lambda$toggle$3(boolean z, Object obj) {
        try {
            if (z) {
                ConnRefl.run(obj, "disconnect", new Object[0]);
            } else if (!ConnRefl.run(obj, "connect$1", new Object[0]) && !ConnRefl.run(obj, "connect", new Object[0]) && !ConnRefl.run(obj, "connectDevice", new Object[0])) {
                ConnRefl.once("conn: no CachedBluetoothDevice connect", null);
                ConnState.openSettings("android.settings.BLUETOOTH_SETTINGS");
            }
        } catch (Throwable th) {
            ConnRefl.once("conn: bluetooth connect", th);
        }
        pollSoon();
        ConnState.refreshLater(600, 2000);
    }
}
