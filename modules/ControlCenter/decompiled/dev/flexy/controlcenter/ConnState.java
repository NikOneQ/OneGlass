package dev.flexy.controlcenter;

import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.nfc.NfcAdapter;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.telephony.SubscriptionInfo;
import android.telephony.SubscriptionManager;
import dev.flexy.controlcenter.Controls;
import java.lang.ref.WeakReference;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.Executor;

/* loaded from: classes.dex */
final class ConnState {
    static final Controls.Listener LISTENER;
    static final String QS_PKG = "com.samsung.android.app.sharelive";
    static final String QS_TILE = "com.samsung.android.app.sharelive.presentation.quickpanel.DeviceVisibilityTileService";
    private static final long QS_WANT_MS = 4000;
    private static final Runnable REFRESH;
    private static boolean bgDeferred;
    private static boolean bgQueued;
    static int btCount;
    static String btName;
    static Boolean hotspotAvailable;
    static int hotspotClients;
    private static long lastBg;
    private static long lastRefresh;
    private static Handler main;
    private static int motionWaits;
    private static boolean probed;
    static String qsSecondary;
    private static long qsWantAt;
    private static boolean queued;
    private static String sBt;
    private static String sCell;
    private static String sHotspot;
    private static String sNfc;
    private static String sShare;
    private static String sVpn;
    private static Controls.State seen;
    private static int strLang;
    private static Controls.State strNow;
    private static int strVersion;
    private static int tileLogs;
    static int version;
    static int qsLevel = -1;
    static int qsTileState = -1;
    private static int qsWant = -1;
    static List<Sim> sims = Collections.emptyList();
    static int dataSubId = -1;
    static volatile WeakReference<Object> sbt = new WeakReference<>(null);

    static {
        Controls.Listener listener;
        Runnable runnable;
        listener = ConnState$$Lambda$20.instance;
        LISTENER = listener;
        runnable = ConnState$$Lambda$21.instance;
        REFRESH = runnable;
        strVersion = -1;
        strLang = -1;
    }

    static final class Sim {
        String carrier;
        String name;
        int slot;
        int subId;

        Sim() {
        }
    }

    private ConnState() {
    }

    static /* synthetic */ void lambda$static$0() {
        try {
            Controls.State state = Controls.now;
            Controls.State state2 = seen;
            seen = state;
            if (state2 == null || state.hotspot || !sameConnectivity(state2, state)) {
                changed();
            }
        } catch (Throwable th) {
            ConnRefl.once("conn: controls changed", th);
        }
    }

    private static boolean sameConnectivity(Controls.State state, Controls.State state2) {
        return state.airplane == state2.airplane && state.wifi == state2.wifi && state.wifiConnected == state2.wifiConnected && state.wifiLevel == state2.wifiLevel && eq(state.wifiName, state2.wifiName) && state.bluetooth == state2.bluetooth && state.bluetoothConnected == state2.bluetoothConnected && state.data == state2.data && state.hasSim == state2.hasSim && eq(state.carrier, state2.carrier) && state.cellLevel == state2.cellLevel && state.inService == state2.inService && state.hotspot == state2.hotspot && state.vpn == state2.vpn && state.nfc == state2.nfc && state.nfcPresent == state2.nfcPresent;
    }

    private static Handler main() {
        if (main == null) {
            main = new Handler(Looper.getMainLooper());
        }
        return main;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void changed() {
        version++;
        if (!queued) {
            queued = true;
            main().postDelayed(REFRESH, Math.max(30L, Math.max(0L, 300 - (SystemClock.uptimeMillis() - lastRefresh))));
        }
    }

    static void changedNow() {
        version++;
        ControlCenter.refreshAll();
    }

    static void refreshLater(long... jArr) {
        for (long j : jArr) {
            main().postDelayed(ConnState$$Lambda$1.instance, j);
        }
    }

    static /* synthetic */ void lambda$static$2() {
        if (CCView.inMotion() && motionWaits < 10) {
            motionWaits++;
            main().postDelayed(REFRESH, 100L);
            return;
        }
        motionWaits = 0;
        queued = false;
        lastRefresh = SystemClock.uptimeMillis();
        try {
            if (readMain()) {
                changedNow();
            }
        } catch (Throwable th) {
            ConnRefl.once("conn: refresh", th);
        }
        readBackground();
    }

    /* JADX WARN: Removed duplicated region for block: B:54:0x00c7  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x00d4  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static boolean readMain() {
        String str;
        int i;
        boolean z;
        Boolean bool;
        Runnable runnable;
        Object quickShareTile = quickShareTile();
        if (quickShareTile != null) {
            Object call = ConnRefl.call(quickShareTile, "getState", new Object[0]);
            Object obj = Sys.get(call, "state");
            i = obj instanceof Integer ? ((Integer) obj).intValue() : -1;
            Object obj2 = Sys.get(call, "secondaryLabel");
            str = (!(obj2 instanceof CharSequence) || ((CharSequence) obj2).length() <= 0) ? null : obj2.toString();
        } else {
            str = null;
            i = -1;
        }
        int levelOf = levelOf(i, str);
        if (qsWant >= 0 && levelOf >= 0 && levelOf != qsLevel) {
            boolean z2 = (levelOf == 0 || qsWant == 0 || textLevel(str) >= 0) && levelOf != qsWant && SystemClock.uptimeMillis() - qsWantAt < QS_WANT_MS;
            qsWant = -1;
            if (z2) {
                Handler main2 = main();
                runnable = ConnState$$Lambda$2.instance;
                main2.post(runnable);
            }
        }
        if (i == qsTileState && levelOf == qsLevel && eq(str, qsSecondary)) {
            z = false;
        } else {
            qsTileState = i;
            qsLevel = levelOf;
            qsSecondary = str;
            z = true;
        }
        Object hotspotTile = hotspotTile();
        if (hotspotTile != null) {
            Object obj3 = Sys.get(ConnRefl.call(hotspotTile, "getState", new Object[0]), "state");
            if (obj3 instanceof Integer) {
                bool = Boolean.valueOf(((Integer) obj3).intValue() != 0);
                if (bool == null && Controls.now.airplane) {
                    bool = Boolean.FALSE;
                }
                if (!eq(bool, hotspotAvailable)) {
                    return z;
                }
                hotspotAvailable = bool;
                return true;
            }
        }
        bool = null;
        if (bool == null) {
            bool = Boolean.FALSE;
        }
        if (!eq(bool, hotspotAvailable)) {
        }
    }

    static /* synthetic */ void lambda$readMain$3() {
        try {
            CCView current = ControlCenter.current();
            if (current == null || !current.shown()) {
                return;
            }
            quickShareSettings();
        } catch (Throwable th) {
            ConnRefl.once("conn: quick share settings", th);
        }
    }

    private static String tileKey(Object obj) {
        return obj.getClass().getSimpleName();
    }

    private static boolean eq(Object obj, Object obj2) {
        return obj == null ? obj2 == null : obj.equals(obj2);
    }

    private static int levelOf(int i, String str) {
        if (i < 0) {
            return -1;
        }
        int textLevel = textLevel(str);
        if (textLevel >= 0) {
            return textLevel;
        }
        if (i == 2) {
            return 1;
        }
        return i == 1 ? 0 : -1;
    }

    private static int textLevel(String str) {
        if (str == null) {
            return -1;
        }
        String lowerCase = str.toLowerCase(Locale.ROOT);
        if (lowerCase.contains("контакт") || lowerCase.contains("contact") || lowerCase.contains("contat") || lowerCase.contains("kontak") || lowerCase.contains("جهات")) {
            return 1;
        }
        if (lowerCase.contains("никто") || lowerCase.contains("no one") || lowerCase.contains("nobody") || lowerCase.contains("выкл") || lowerCase.equals("off") || lowerCase.contains("nadie") || lowerCase.contains("ningu") || lowerCase.contains("tidak ada") || lowerCase.contains("لا أحد") || lowerCase.contains("desactiv") || lowerCase.contains("desativ") || lowerCase.equals("mati") || lowerCase.contains("إيقاف")) {
            return 0;
        }
        return (lowerCase.startsWith("все") || lowerCase.contains("every") || lowerCase.contains("10") || lowerCase.startsWith("todos") || lowerCase.startsWith("semua") || lowerCase.contains("الجميع")) ? 2 : -1;
    }

    private static void readBackground() {
        Runnable runnable;
        if (!bgQueued && !bgDeferred) {
            long uptimeMillis = SystemClock.uptimeMillis() - lastBg;
            if (uptimeMillis < 1500) {
                bgDeferred = true;
                Handler main2 = main();
                runnable = ConnState$$Lambda$3.instance;
                main2.postDelayed(runnable, 1500 - uptimeMillis);
                return;
            }
            Handler background = Controls.background();
            if (background != null) {
                bgQueued = true;
                lastBg = SystemClock.uptimeMillis();
                background.post(ConnState$$Lambda$4.lambdaFactory$(Controls.now.hotspot ? Sys.hotspot() : null, Controls.now.bluetooth, btController(), ConnBluetooth.manager()));
            }
        }
    }

    static /* synthetic */ void lambda$readBackground$4() {
        bgDeferred = false;
        readBackground();
    }

    /* JADX WARN: Can't wrap try/catch for region: R(11:0|1|(11:3|4|5|6|7|8|(3:10|(6:13|(1:27)(1:17)|18|(2:25|26)(2:22|23)|24|11)|28)|30|(4:35|36|(1:38)(1:41)|39)|32|33)|49|7|8|(0)|30|(0)|32|33) */
    /* JADX WARN: Code restructure failed: missing block: B:44:0x0076, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:45:0x0077, code lost:
    
        dev.flexy.controlcenter.ConnRefl.once("conn: subscriptions", r0);
        r4 = r3;
     */
    /* JADX WARN: Removed duplicated region for block: B:10:0x002d A[Catch: Throwable -> 0x0076, TryCatch #2 {Throwable -> 0x0076, blocks: (B:8:0x0017, B:10:0x002d, B:11:0x0031, B:13:0x0037, B:15:0x0058, B:17:0x005e, B:18:0x0062, B:20:0x0066, B:22:0x006c, B:24:0x0070, B:27:0x00a6), top: B:7:0x0017 }] */
    /* JADX WARN: Removed duplicated region for block: B:35:0x007f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static /* synthetic */ void lambda$readBackground$6(Object obj, boolean z, Object obj2, Object obj3) {
        int i;
        List<SubscriptionInfo> activeSubscriptionInfoList;
        String str = null;
        int i2 = 0;
        ArrayList arrayList = new ArrayList();
        int i3 = -1;
        if (obj != null) {
            try {
                i = Math.max(0, ConnRefl.callInt(obj, "getNumConnectedDevices", 0));
            } catch (Throwable th) {
                ConnRefl.once("conn: hotspot clients", th);
            }
            SubscriptionManager subscriptionManager = (SubscriptionManager) Controls.context().getSystemService(SubscriptionManager.class);
            i3 = SubscriptionManager.getDefaultDataSubscriptionId();
            activeSubscriptionInfoList = subscriptionManager.getActiveSubscriptionInfoList();
            if (activeSubscriptionInfoList != null) {
                for (SubscriptionInfo subscriptionInfo : activeSubscriptionInfoList) {
                    Sim sim = new Sim();
                    sim.subId = subscriptionInfo.getSubscriptionId();
                    sim.slot = subscriptionInfo.getSimSlotIndex();
                    CharSequence displayName = subscriptionInfo.getDisplayName();
                    CharSequence carrierName = subscriptionInfo.getCarrierName();
                    sim.name = (displayName == null || displayName.length() <= 0) ? "SIM " + (sim.slot + 1) : displayName.toString();
                    sim.carrier = (carrierName == null || carrierName.length() <= 0) ? null : carrierName.toString();
                    arrayList.add(sim);
                }
            }
            int i4 = i3;
            if (z) {
                try {
                    List<String> connectedNames = ConnBluetooth.connectedNames(obj2, obj3);
                    i2 = connectedNames.size();
                    str = i2 > 0 ? connectedNames.get(0) : null;
                } catch (Throwable th2) {
                    ConnRefl.once("conn: bluetooth names", th2);
                    i2 = i2;
                }
            }
            main().post(ConnState$$Lambda$19.lambdaFactory$(arrayList, i4, str, i2, i));
        }
        i = 0;
        SubscriptionManager subscriptionManager2 = (SubscriptionManager) Controls.context().getSystemService(SubscriptionManager.class);
        i3 = SubscriptionManager.getDefaultDataSubscriptionId();
        activeSubscriptionInfoList = subscriptionManager2.getActiveSubscriptionInfoList();
        if (activeSubscriptionInfoList != null) {
        }
        int i42 = i3;
        if (z) {
        }
        main().post(ConnState$$Lambda$19.lambdaFactory$(arrayList, i42, str, i2, i));
    }

    static /* synthetic */ void lambda$readBackground$5(List list, int i, String str, int i2, int i3) {
        bgQueued = false;
        try {
            applyBackground(list, i, str, i2, i3);
        } catch (Throwable th) {
            ConnRefl.once("conn: apply", th);
        }
    }

    private static void applyBackground(List<Sim> list, int i, String str, int i2, int i3) {
        boolean z = false;
        if (!Controls.now.hotspot) {
            i3 = 0;
        }
        if (i3 != hotspotClients) {
            hotspotClients = i3;
            z = true;
        }
        if (i != dataSubId || !sameSims(list, sims)) {
            dataSubId = i;
            sims = list;
            z = true;
        }
        if (i2 != btCount || !eq(str, btName)) {
            btCount = i2;
            btName = str;
            z = true;
        }
        ConnTelephony.listen(Controls.context(), i);
        if (z) {
            changedNow();
        }
    }

    private static boolean sameSims(List<Sim> list, List<Sim> list2) {
        if (list.size() != list2.size()) {
            return false;
        }
        for (int i = 0; i < list.size(); i++) {
            Sim sim = list.get(i);
            Sim sim2 = list2.get(i);
            if (sim.subId != sim2.subId || !eq(sim.name, sim2.name) || !eq(sim.carrier, sim2.carrier)) {
                return false;
            }
        }
        return true;
    }

    static boolean ccShown() {
        try {
            CCView current = ControlCenter.current();
            if (current != null) {
                if (current.shown()) {
                    return true;
                }
            }
            return false;
        } catch (Throwable th) {
            return true;
        }
    }

    static Object btController() {
        Object obj = sbt.get();
        return obj != null ? obj : Sys.bluetooth();
    }

    static Object quickShareTile() {
        Iterator<WeakReference<Object>> it = Launch.TILES.iterator();
        while (it.hasNext()) {
            Object obj = it.next().get();
            if (obj != null) {
                try {
                    if (Boolean.TRUE.equals(ConnRefl.call(obj, "isDestroyed", new Object[0]))) {
                        continue;
                    } else {
                        Object call = ConnRefl.call(obj, "getComponent", new Object[0]);
                        if ((call instanceof ComponentName) && QS_PKG.equals(((ComponentName) call).getPackageName()) && QS_TILE.equals(((ComponentName) call).getClassName())) {
                            return obj;
                        }
                    }
                } catch (Throwable th) {
                    ConnRefl.once("conn: quick share tile", th);
                }
            }
        }
        return null;
    }

    static Object hotspotTile() {
        Object tile = Sys.tile("HotspotTile");
        if (tile == null) {
            tile = Sys.tile("hotspot");
        }
        return tile == null ? Sys.tile("Hotspot") : tile;
    }

    private static void ensureStrings() {
        String str;
        Controls.State state = Controls.now;
        if (state != strNow || version != strVersion || Lang.serial() != strLang) {
            strNow = state;
            strVersion = version;
            strLang = Lang.serial();
            switch (qsLevel) {
                case 0:
                    sShare = ConnText.QS_NOBODY;
                    break;
                case 1:
                    sShare = ConnText.QS_CONTACTS;
                    break;
                case 2:
                    sShare = ConnText.QS_EVERYONE_SHORT;
                    break;
                default:
                    if (qsSecondary != null && !Lang.differsFromSystem()) {
                        str = qsSecondary;
                    } else if (qsTileState >= 0) {
                        str = Text.onOff(qsTileState == 2);
                    } else {
                        str = null;
                    }
                    sShare = str;
                    break;
            }
            if (!state.hasSim) {
                sCell = ConnText.NO_SIM;
            } else if (state.airplane || !state.data) {
                sCell = Text.OFF;
            } else {
                String label = ConnTelephony.label();
                String str2 = state.carrier;
                if (str2 != null && label != null) {
                    sCell = str2 + " " + label;
                } else if (str2 != null) {
                    sCell = str2;
                } else {
                    if (label == null) {
                        label = Text.ON;
                    }
                    sCell = label;
                }
            }
            if (!state.bluetooth) {
                sBt = Text.OFF;
            } else if (btCount <= 0) {
                sBt = Text.ON;
            } else if (btCount != 1 || btName == null) {
                sBt = ConnText.devices(btCount);
            } else {
                sBt = btName;
            }
            if (state.hotspot) {
                sHotspot = hotspotClients > 0 ? ConnText.connections(hotspotClients) : Text.ON;
            } else {
                sHotspot = Text.OFF;
            }
            String name = state.vpn ? ConnVpn.name() : null;
            if (!state.vpn) {
                name = Text.NOT_CONNECTED;
            } else if (name == null) {
                name = ConnText.CONNECTED;
            }
            sVpn = name;
            sNfc = state.nfcPresent ? Text.onOff(state.nfc) : ConnText.UNAVAILABLE;
        }
    }

    static String status(String str) {
        if (str == null) {
            return null;
        }
        ensureStrings();
        switch (str) {
            case "share":
                return sShare;
            case "cellular":
                return sCell;
            case "bluetooth":
                return sBt;
            case "hotspot":
                return sHotspot;
            case "vpn":
                return sVpn;
            case "nfc":
                return sNfc;
            default:
                return null;
        }
    }

    static Boolean available(String str) {
        if ("hotspot".equals(str)) {
            return hotspotAvailable;
        }
        return null;
    }

    static boolean quickShareOn() {
        if (qsLevel < 1) {
            return qsLevel < 0 && qsTileState == 2;
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void toggleHotspot() {
        boolean z = !Controls.now.hotspot;
        if (z && (Boolean.FALSE.equals(hotspotAvailable) || Controls.now.airplane)) {
            hotspotByTile();
        } else {
            Launch.secured(ConnState$$Lambda$5.lambdaFactory$(z));
        }
    }

    static /* synthetic */ void lambda$toggleHotspot$9(boolean z) {
        Handler background = Controls.background();
        if (background == null) {
            hotspotByTile();
        } else {
            background.post(ConnState$$Lambda$17.lambdaFactory$(z));
        }
    }

    static /* synthetic */ void lambda$toggleHotspot$8(boolean z) {
        boolean z2 = false;
        try {
            z2 = setHotspot(z);
        } catch (Throwable th) {
            ConnRefl.once("conn: hotspot", th);
        }
        main().post(ConnState$$Lambda$18.lambdaFactory$(z2));
    }

    static /* synthetic */ void lambda$toggleHotspot$7(boolean z) {
        if (!z) {
            try {
                hotspotByTile();
            } catch (Throwable th) {
                ConnRefl.once("conn: hotspot after", th);
                return;
            }
        }
        Controls.changed();
        refreshLater(400, 1500);
    }

    private static void hotspotByTile() {
        Object hotspotTile = hotspotTile();
        if ((hotspotTile != null && Sys.clickTile(tileKey(hotspotTile))) || CtlTiles.click("Hotspot")) {
            refreshLater(400, 1500);
        } else {
            openSettings("android.settings.WIFI_AP_SETTINGS", "android.settings.TETHER_SETTINGS", "android.settings.WIRELESS_SETTINGS");
        }
    }

    private static boolean setHotspot(boolean z) throws Exception {
        Object obj;
        InvocationHandler invocationHandler;
        Executor executor;
        Context context = Controls.context();
        try {
            obj = context.getSystemService("sem_wifi");
        } catch (Throwable th) {
            ConnRefl.once("conn: sem_wifi", th);
            obj = null;
        }
        if (z) {
            if (dataSaver(context)) {
                return false;
            }
            try {
                if (Boolean.TRUE.equals(Class.forName("com.samsung.android.wifi.SemWifiApCust").getMethod("isProvisioningNeeded", new Class[0]).invoke(null, new Object[0]))) {
                    return false;
                }
            } catch (Throwable th2) {
            }
            if (obj != null && Boolean.TRUE.equals(ConnRefl.call(obj, "isOverAllMhsDataLimitReached", new Object[0]))) {
                return false;
            }
        }
        if (obj != null) {
            return Boolean.TRUE.equals(obj.getClass().getMethod("setWifiApEnabled", Class.forName("android.net.wifi.SoftApConfiguration"), Boolean.TYPE).invoke(obj, null, Boolean.valueOf(z)));
        }
        Object systemService = context.getSystemService("tethering");
        if (systemService == null) {
            return false;
        }
        if (!z) {
            systemService.getClass().getMethod("stopTethering", Integer.TYPE).invoke(systemService, 0);
            return true;
        }
        Class<?> cls = Class.forName("android.net.TetheringManager$StartTetheringCallback");
        invocationHandler = ConnState$$Lambda$6.instance;
        Object newProxyInstance = Proxy.newProxyInstance(cls.getClassLoader(), new Class[]{cls}, invocationHandler);
        executor = ConnState$$Lambda$7.instance;
        systemService.getClass().getMethod("startTethering", Integer.TYPE, Executor.class, cls).invoke(systemService, 0, executor, newProxyInstance);
        return true;
    }

    static /* synthetic */ Object lambda$setHotspot$10(Object obj, Method method, Object[] objArr) throws Throwable {
        if (method.getReturnType() == Boolean.TYPE) {
            return Boolean.FALSE;
        }
        if (method.getReturnType() == Integer.TYPE) {
            return 0;
        }
        if (method.getReturnType() == String.class) {
            return "ControlCenterTethering";
        }
        return null;
    }

    private static boolean dataSaver(Context context) {
        try {
            Class<?> cls = Class.forName("android.net.NetworkPolicyManager");
            return Boolean.TRUE.equals(cls.getMethod("getRestrictBackground", new Class[0]).invoke(cls.getMethod("from", Context.class).invoke(null, context), new Object[0]));
        } catch (Throwable th) {
            ConnRefl.once("conn: data saver state", th);
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void toggleVpn() {
        Runnable runnable;
        if (!Controls.now.vpn) {
            openSettings("android.settings.VPN_SETTINGS");
        } else {
            runnable = ConnState$$Lambda$8.instance;
            Launch.secured(runnable);
        }
    }

    static /* synthetic */ void lambda$toggleVpn$14() {
        Runnable runnable;
        Handler background = Controls.background();
        if (background == null) {
            openSettings("android.settings.VPN_SETTINGS");
        } else {
            runnable = ConnState$$Lambda$15.instance;
            background.post(runnable);
        }
    }

    static /* synthetic */ void lambda$toggleVpn$13() {
        boolean z = false;
        try {
            z = disconnectVpn();
        } catch (Throwable th) {
            ConnRefl.once("conn: vpn", th);
        }
        main().post(ConnState$$Lambda$16.lambdaFactory$(z));
    }

    static /* synthetic */ void lambda$toggleVpn$12(boolean z) {
        if (!z) {
            try {
                openSettings("android.settings.VPN_SETTINGS");
            } catch (Throwable th) {
                ConnRefl.once("conn: vpn after", th);
                return;
            }
        }
        Controls.changed();
    }

    private static boolean disconnectVpn() throws Exception {
        String str;
        Object systemService = Controls.context().getSystemService("vpn_management");
        if (systemService == null) {
            return false;
        }
        int currentUser = currentUser();
        Object obj = Sys.get(systemService.getClass().getMethod("getVpnConfig", Integer.TYPE).invoke(systemService, Integer.valueOf(currentUser)), "user");
        if (!(obj instanceof String)) {
            return false;
        }
        try {
            Object obj2 = Class.forName("com.android.internal.net.VpnConfig").getField("LEGACY_VPN").get(null);
            str = obj2 instanceof String ? (String) obj2 : "[Legacy VPN]";
        } catch (Throwable th) {
            str = "[Legacy VPN]";
        }
        return Boolean.TRUE.equals(systemService.getClass().getMethod("prepareVpn", String.class, String.class, Integer.TYPE).invoke(systemService, obj, str, Integer.valueOf(currentUser)));
    }

    static int currentUser() {
        try {
            Object invoke = ActivityManager.class.getMethod("getCurrentUser", new Class[0]).invoke(null, new Object[0]);
            if (invoke instanceof Integer) {
                return ((Integer) invoke).intValue();
            }
        } catch (Throwable th) {
        }
        return 0;
    }

    static void toggleQuickShare() {
        qsWant = -1;
        if (Launch.clickTile(QS_PKG, QS_TILE) || CtlTiles.click("custom(com.samsung.android.app.sharelive/com.samsung.android.app.sharelive.presentation.quickpanel.DeviceVisibilityTileService)")) {
            refreshLater(300, 1000, 2500);
        } else {
            quickShareSettings();
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void toggleNfc() {
        Controls.State state = Controls.now;
        if (!state.nfcPresent) {
            openSettings("android.settings.NFC_SETTINGS", "android.settings.WIRELESS_SETTINGS");
            return;
        }
        boolean z = state.nfc ? false : true;
        Handler background = Controls.background();
        if (background != null) {
            background.post(ConnState$$Lambda$9.lambdaFactory$(z));
        }
    }

    static /* synthetic */ void lambda$toggleNfc$16(boolean z) {
        Object obj;
        boolean z2 = false;
        try {
            NfcAdapter defaultAdapter = NfcAdapter.getDefaultAdapter(Controls.context());
            if (defaultAdapter != null) {
                obj = ConnRefl.call(defaultAdapter, z ? "enable" : "disable", new Object[0]);
            } else {
                obj = null;
            }
            z2 = Boolean.TRUE.equals(obj);
        } catch (Throwable th) {
            ConnRefl.once("conn: nfc", th);
        }
        main().post(ConnState$$Lambda$14.lambdaFactory$(z2));
    }

    static /* synthetic */ void lambda$toggleNfc$15(boolean z) {
        if (!z && !Sys.clickTile("NfcTile")) {
            openSettings("android.settings.NFC_SETTINGS", "android.settings.WIRELESS_SETTINGS");
        }
        Controls.changed();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX WARN: Code restructure failed: missing block: B:11:0x0011, code lost:
    
        if ((r4 == 0) != (r2 == 0)) goto L12;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static void setQuickShare(int i) {
        boolean z = false;
        int i2 = qsLevel;
        if (i != i2 || i < 0) {
            if (i2 >= 0) {
            }
            z = true;
            if ((z ? quickShareTile() : null) != null && Launch.clickTile(QS_PKG, QS_TILE)) {
                qsWant = i;
                qsWantAt = SystemClock.uptimeMillis();
                refreshLater(300, 1000, 2500);
            } else {
                qsWant = -1;
                quickShareSettings();
            }
        }
    }

    static void probeQuickShareSettings() {
        if (!probed) {
            probed = true;
            Handler background = Controls.background();
            if (background != null) {
                background.post(ConnState$$Lambda$10.instance);
            }
        }
    }

    static /* synthetic */ void lambda$probeQuickShareSettings$17() {
        Cursor cursor;
        StringBuilder sb = new StringBuilder();
        for (String str : new String[]{"system", "secure", "global"}) {
            try {
                cursor = Controls.context().getContentResolver().query(Uri.parse("content://settings/" + str), new String[]{"name", "value"}, null, null, null);
                while (cursor != null) {
                    try {
                        try {
                            if (!cursor.moveToNext()) {
                                break;
                            }
                            String string = cursor.getString(0);
                            if (string != null) {
                                String lowerCase = string.toLowerCase(Locale.ROOT);
                                if (lowerCase.contains("quick_share") || lowerCase.contains("quickshare") || lowerCase.contains("sharelive") || lowerCase.contains("nearby") || lowerCase.contains("visib") || lowerCase.contains("share_")) {
                                    sb.append(str).append('/').append(string).append('=').append(cursor.getString(1)).append("; ");
                                }
                            }
                        } catch (Throwable th) {
                            th = th;
                            ConnRefl.once("conn: settings probe " + str, th);
                            if (cursor != null) {
                                try {
                                    cursor.close();
                                } catch (Throwable th2) {
                                }
                            }
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        if (cursor != null) {
                            try {
                                cursor.close();
                            } catch (Throwable th4) {
                            }
                        }
                        throw th;
                    }
                }
                if (cursor != null) {
                    try {
                        cursor.close();
                    } catch (Throwable th5) {
                    }
                }
            } catch (Throwable th6) {
                th = th6;
                cursor = null;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void quickShareSettings() {
        Intent resolve = resolve(new Intent("android.service.quicksettings.action.QS_TILE_PREFERENCES").setPackage(QS_PKG).putExtra("android.intent.extra.COMPONENT_NAME", new ComponentName(QS_PKG, QS_TILE)), new Intent("android.service.quicksettings.action.QS_TILE_PREFERENCES").setPackage(QS_PKG), Launch.app(QS_PKG), new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.fromParts("package", QS_PKG, null)));
        if (resolve != null) {
            Launch.start(resolve);
        }
    }

    static void setDataSim(int i) {
        if (i != dataSubId) {
            Launch.secured(ConnState$$Lambda$11.lambdaFactory$(i));
        }
    }

    static /* synthetic */ void lambda$setDataSim$20(int i) {
        Handler background = Controls.background();
        if (background != null) {
            background.post(ConnState$$Lambda$12.lambdaFactory$(i));
        }
    }

    static /* synthetic */ void lambda$setDataSim$19(int i) {
        boolean z;
        try {
            z = ConnRefl.run((SubscriptionManager) Controls.context().getSystemService(SubscriptionManager.class), "setDefaultDataSubId", Integer.valueOf(i));
        } catch (Throwable th) {
            ConnRefl.once("conn: data sim", th);
            z = false;
        }
        main().post(ConnState$$Lambda$13.lambdaFactory$(z));
    }

    static /* synthetic */ void lambda$setDataSim$18(boolean z) {
        if (!z) {
            openSettings("android.settings.MANAGE_ALL_SIM_PROFILES_SETTINGS", "android.settings.DATA_ROAMING_SETTINGS", "android.settings.WIRELESS_SETTINGS");
        }
        Controls.changed();
        refreshLater(500, 2000);
    }

    static void openSettings(String... strArr) {
        Intent[] intentArr = new Intent[strArr.length];
        for (int i = 0; i < strArr.length; i++) {
            intentArr[i] = new Intent(strArr[i]);
        }
        Intent resolve = resolve(intentArr);
        if (resolve == null) {
            resolve = new Intent("android.settings.SETTINGS");
        }
        Launch.start(resolve);
    }

    static Intent resolve(Intent... intentArr) {
        return Launch.first(intentArr);
    }
}
