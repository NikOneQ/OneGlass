package dev.flexy.controlcenter;

import android.app.AlarmManager;
import android.app.NotificationManager;
import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothManager;
import android.content.BroadcastReceiver;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.database.ContentObserver;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraManager;
import android.hardware.display.DisplayManager;
import android.media.AudioManager;
import android.net.ConnectivityManager;
import android.net.Uri;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.nfc.NfcAdapter;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.PowerManager;
import android.os.SystemClock;
import android.provider.Settings;
import android.telephony.ServiceState;
import android.telephony.SignalStrength;
import android.telephony.SubscriptionInfo;
import android.telephony.SubscriptionManager;
import android.telephony.TelephonyManager;
import android.view.Display;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Optional;

/* loaded from: classes.dex */
final class Controls {
    private static final Runnable APPLY_BRIGHTNESS;
    private static final Runnable APPLY_VOLUME;
    private static final Object BRIGHT;
    static final long HIDDEN_READ_DELAY_MS = 1500;
    static final long HIDDEN_READ_GAP_MS = 15000;
    private static final Runnable REFRESH;
    private static final Object VOLUME;
    private static boolean again;
    static volatile int battery;
    private static Handler bg;
    private static boolean brightDone;
    private static volatile float brightMax;
    private static volatile float brightMin;
    private static float brightPos;
    private static boolean brightQueued;
    static volatile boolean charging;
    private static Context ctx;
    private static boolean hiddenPosted;
    static volatile boolean hotspot;
    private static boolean installed;
    private static Handler main;
    private static volatile int musicMax;
    private static Method nextAlarmForUser;
    private static boolean nextAlarmForUserFailed;
    private static NfcAdapter nfcAdapter;
    private static boolean nfcMissing;
    private static boolean queued;
    private static Method setFinal;
    private static Method setTemporary;
    private static boolean torch;
    private static volatile String torchId;
    private static boolean unchanged;
    private static boolean visible;
    private static boolean volumeQueued;
    private static int volumeSet;
    private static long volumeSetAt;
    private static int volumeWant;
    static volatile boolean vpn;
    private static final Object LOCK = new Object();
    private static boolean dirty = true;
    private static long hiddenReadAt = -4611686018427387904L;
    private static final Runnable HIDDEN_READ = new Runnable() { // from class: dev.flexy.controlcenter.Controls.1
        @Override // java.lang.Runnable
        public void run() {
            boolean unused = Controls.hiddenPosted = false;
            try {
                if (!Controls.visible && Controls.dirty && Controls.main != null) {
                    long uptimeMillis = SystemClock.uptimeMillis();
                    long j = (Controls.hiddenReadAt + Controls.HIDDEN_READ_GAP_MS) - uptimeMillis;
                    if (j > 0) {
                        boolean unused2 = Controls.hiddenPosted = true;
                        Controls.main.postDelayed(this, j);
                    } else if (Controls.screenOn()) {
                        long unused3 = Controls.hiddenReadAt = uptimeMillis;
                        Controls.schedule();
                    }
                }
            } catch (Throwable th) {
                XLog.e("controls hidden read", th);
            }
        }
    };
    private static final List<Listener> LISTENERS = new ArrayList();
    static volatile int cellLevel = -1;
    static volatile boolean inService = true;
    static volatile State now = new State();

    interface Listener {
        void onControlsChanged();
    }

    /* JADX INFO: Access modifiers changed from: private */
    interface Patch {
        void apply(State state);
    }

    static {
        Runnable runnable;
        Runnable runnable2;
        Runnable runnable3;
        runnable = Controls$$Lambda$19.instance;
        REFRESH = runnable;
        brightMin = Float.NaN;
        brightMax = Float.NaN;
        BRIGHT = new Object();
        runnable2 = Controls$$Lambda$20.instance;
        APPLY_BRIGHTNESS = runnable2;
        musicMax = -1;
        volumeSet = -1;
        VOLUME = new Object();
        runnable3 = Controls$$Lambda$21.instance;
        APPLY_VOLUME = runnable3;
        battery = -1;
    }

    private Controls() {
    }

    static void install(Context context) {
        if (!installed) {
            installed = true;
            if (context.getApplicationContext() != null) {
                context = context.getApplicationContext();
            }
            ctx = context;
            main = new Handler(Looper.getMainLooper());
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction("android.net.wifi.WIFI_STATE_CHANGED");
            intentFilter.addAction("android.bluetooth.adapter.action.STATE_CHANGED");
            intentFilter.addAction("android.intent.action.AIRPLANE_MODE");
            intentFilter.addAction("android.media.RINGER_MODE_CHANGED");
            intentFilter.addAction("android.media.VOLUME_CHANGED_ACTION");
            intentFilter.addAction("android.app.action.INTERRUPTION_FILTER_CHANGED");
            intentFilter.addAction("android.net.conn.CONNECTIVITY_CHANGE");
            intentFilter.addAction("android.intent.action.BATTERY_CHANGED");
            intentFilter.addAction("android.media.INTERNAL_RINGER_MODE_CHANGED_ACTION");
            intentFilter.addAction("android.intent.action.ACTION_DEFAULT_DATA_SUBSCRIPTION_CHANGED");
            intentFilter.addAction("android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED");
            intentFilter.addAction("android.net.wifi.RSSI_CHANGED");
            intentFilter.addAction("android.net.wifi.STATE_CHANGE");
            intentFilter.addAction("android.net.wifi.WIFI_AP_STATE_CHANGED");
            intentFilter.addAction("android.os.action.POWER_SAVE_MODE_CHANGED");
            intentFilter.addAction("android.nfc.action.ADAPTER_STATE_CHANGED");
            intentFilter.addAction("android.telephony.action.SERVICE_PROVIDERS_UPDATED");
            intentFilter.addAction("android.intent.action.SIM_STATE_CHANGED");
            intentFilter.addAction("android.app.action.NEXT_ALARM_CLOCK_CHANGED");
            intentFilter.addAction("android.intent.action.HEADSET_PLUG");
            intentFilter.addAction("android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED");
            try {
                ctx.registerReceiver(new BroadcastReceiver() { // from class: dev.flexy.controlcenter.Controls.2
                    @Override // android.content.BroadcastReceiver
                    public void onReceive(Context context2, Intent intent) {
                        try {
                            Controls.receive(intent);
                        } catch (Throwable th) {
                            XLog.e("controls broadcast", th);
                        }
                    }
                }, intentFilter, null, main, 2);
            } catch (Throwable th) {
                XLog.e("controls receiver", th);
            }
            ContentObserver contentObserver = new ContentObserver(main) { // from class: dev.flexy.controlcenter.Controls.3
                @Override // android.database.ContentObserver
                public void onChange(boolean z) {
                    try {
                        Controls.changed();
                    } catch (Throwable th2) {
                        XLog.e("controls observer", th2);
                    }
                }
            };
            ContentResolver contentResolver = ctx.getContentResolver();
            try {
                contentResolver.registerContentObserver(Settings.System.getUriFor("accelerometer_rotation"), false, contentObserver);
                contentResolver.registerContentObserver(Settings.System.getUriFor("screen_brightness"), false, contentObserver);
                contentResolver.registerContentObserver(Settings.System.getUriFor("screen_brightness_mode"), false, contentObserver);
                contentResolver.registerContentObserver(Settings.Global.getUriFor("mobile_data"), true, contentObserver);
                contentResolver.registerContentObserver(Settings.Global.getUriFor("zen_mode"), false, contentObserver);
                List<SubscriptionInfo> activeSubscriptionInfoList = ((SubscriptionManager) ctx.getSystemService(SubscriptionManager.class)).getActiveSubscriptionInfoList();
                if (activeSubscriptionInfoList != null) {
                    Iterator<SubscriptionInfo> it = activeSubscriptionInfoList.iterator();
                    while (it.hasNext()) {
                        contentResolver.registerContentObserver(Settings.Global.getUriFor("mobile_data" + it.next().getSubscriptionId()), false, contentObserver);
                    }
                }
            } catch (Throwable th2) {
                XLog.e("controls observers", th2);
            }
            try {
                ((CameraManager) ctx.getSystemService(CameraManager.class)).registerTorchCallback(new AnonymousClass4(), main);
            } catch (Throwable th3) {
                XLog.e("torch callback", th3);
            }
            ConnVpn.install(ctx);
            try {
                ((SubscriptionManager) ctx.getSystemService(SubscriptionManager.class)).addOnSubscriptionsChangedListener(ctx.getMainExecutor(), new SubscriptionManager.OnSubscriptionsChangedListener() { // from class: dev.flexy.controlcenter.Controls.5
                    @Override // android.telephony.SubscriptionManager.OnSubscriptionsChangedListener
                    public void onSubscriptionsChanged() {
                        try {
                            Controls.changed();
                        } catch (Throwable th4) {
                            XLog.e("controls subscriptions", th4);
                        }
                    }
                });
            } catch (Throwable th4) {
                XLog.e("subscriptions listener", th4);
            }
            try {
                hotspot = Boolean.TRUE.equals(WifiManager.class.getMethod("isWifiApEnabled", new Class[0]).invoke(ctx.getSystemService(WifiManager.class), new Object[0]));
            } catch (Throwable th5) {
            }
            listenSignal();
            schedule();
            bg().post(Controls$$Lambda$1.instance);
        }
    }

    /* renamed from: dev.flexy.controlcenter.Controls$4, reason: invalid class name */
    class AnonymousClass4 extends CameraManager.TorchCallback {
        AnonymousClass4() {
        }

        @Override // android.hardware.camera2.CameraManager.TorchCallback
        public void onTorchModeChanged(String str, boolean z) {
            Patch patch;
            try {
                if (str.equals(Controls.torchId())) {
                    boolean unused = Controls.torch = z;
                    patch = Controls$4$$Lambda$1.instance;
                    Controls.patch(patch);
                }
            } catch (Throwable th) {
                XLog.e("torch", th);
            }
        }

        static /* synthetic */ void lambda$onTorchModeChanged$0(State state) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public static void receive(Intent intent) {
        char c;
        String action = intent.getAction();
        if (action != null) {
            switch (action.hashCode()) {
                case -1940635523:
                    if (action.equals("android.media.VOLUME_CHANGED_ACTION")) {
                        c = 3;
                        break;
                    }
                    c = 65535;
                    break;
                case -1538406691:
                    if (action.equals("android.intent.action.BATTERY_CHANGED")) {
                        c = 0;
                        break;
                    }
                    c = 65535;
                    break;
                case -385684331:
                    if (action.equals("android.net.wifi.RSSI_CHANGED")) {
                        c = 2;
                        break;
                    }
                    c = 65535;
                    break;
                case -25388475:
                    if (action.equals("android.intent.action.ACTION_DEFAULT_DATA_SUBSCRIPTION_CHANGED")) {
                        c = 4;
                        break;
                    }
                    c = 65535;
                    break;
                case 409953495:
                    if (action.equals("android.net.wifi.WIFI_AP_STATE_CHANGED")) {
                        c = 1;
                        break;
                    }
                    c = 65535;
                    break;
                default:
                    c = 65535;
                    break;
            }
            switch (c) {
                case 0:
                    int intExtra = intent.getIntExtra("level", -1);
                    int round = intExtra >= 0 ? Math.round((intExtra * 100.0f) / Math.max(1, intent.getIntExtra("scale", 100))) : -1;
                    boolean z = intent.getIntExtra("plugged", 0) != 0;
                    if (round != battery || z != charging) {
                        battery = round;
                        charging = z;
                        patch(Controls$$Lambda$2.lambdaFactory$(round, z));
                        return;
                    }
                    return;
                case 1:
                    int intExtra2 = intent.getIntExtra("wifi_state", 11);
                    boolean z2 = intExtra2 == 13 || intExtra2 == 12;
                    hotspot = z2;
                    patch(Controls$$Lambda$3.lambdaFactory$(z2));
                    return;
                case 2:
                    int intExtra3 = intent.getIntExtra("newRssi", Integer.MIN_VALUE);
                    if (intExtra3 != Integer.MIN_VALUE) {
                        int max = Math.max(0, Math.min(4, WifiManager.calculateSignalLevel(intExtra3, 5)));
                        State state = now;
                        if (!visible || (state.wifiConnected && state.wifiLevel != max)) {
                            patch(Controls$$Lambda$4.lambdaFactory$(max));
                            return;
                        }
                        return;
                    }
                    break;
                case 3:
                    int intExtra4 = intent.getIntExtra("android.media.EXTRA_VOLUME_STREAM_TYPE", -1);
                    int intExtra5 = intent.getIntExtra("android.media.EXTRA_VOLUME_STREAM_VALUE", -1);
                    int i = musicMax;
                    if (intExtra4 == 3) {
                        if (intExtra5 >= 0 && i > 0) {
                            patch(Controls$$Lambda$5.lambdaFactory$(clamp01(intExtra5 / i)));
                            return;
                        }
                    } else {
                        return;
                    }
                    break;
                case 4:
                    listenSignal();
                    break;
            }
            changed();
        }
    }

    static /* synthetic */ void lambda$receive$1(int i, boolean z, State state) {
        state.battery = i;
        state.charging = z;
    }

    static /* synthetic */ void lambda$receive$3(int i, State state) {
        if (state.wifiConnected) {
            state.wifiLevel = i;
        }
    }

    private static void listenSignal() {
        try {
            Signal.listen(ctx, dataTm());
        } catch (Throwable th) {
            XLog.e("signal callback", th);
        }
    }

    static final class State {
        boolean airplane;
        boolean alarm;
        boolean bluetooth;
        boolean bluetoothConnected;
        float brightness;
        String carrier;
        String carrierA;
        String carrierB;
        int cellLevel;
        boolean charging;
        boolean data;
        boolean focus;
        boolean hasSim;
        boolean hotspot;
        boolean inService;
        int levelA;
        int levelB;
        boolean nfc;
        boolean nfcPresent;
        boolean powerSave;
        boolean rotationLocked;
        boolean silent;
        int slotA;
        int slotB;
        float volume;
        boolean vpn;
        boolean wifi;
        boolean wifiConnected;
        int wifiLevel;
        String wifiName;
        int ringer = 2;
        int battery = -1;
        int subA = -1;
        int subB = -1;
        boolean serviceA = true;
        boolean serviceB = true;
        int dataSub = -1;

        State() {
        }

        boolean dual() {
            return (this.subA == -1 || this.subB == -1) ? false : true;
        }

        State copy() {
            State state = new State();
            state.wifi = this.wifi;
            state.bluetooth = this.bluetooth;
            state.data = this.data;
            state.airplane = this.airplane;
            state.silent = this.silent;
            state.focus = this.focus;
            state.rotationLocked = this.rotationLocked;
            state.brightness = this.brightness;
            state.volume = this.volume;
            state.wifiConnected = this.wifiConnected;
            state.wifiLevel = this.wifiLevel;
            state.wifiName = this.wifiName;
            state.hasSim = this.hasSim;
            state.carrier = this.carrier;
            state.cellLevel = this.cellLevel;
            state.inService = this.inService;
            state.hotspot = this.hotspot;
            state.vpn = this.vpn;
            state.nfc = this.nfc;
            state.nfcPresent = this.nfcPresent;
            state.powerSave = this.powerSave;
            state.ringer = this.ringer;
            state.bluetoothConnected = this.bluetoothConnected;
            state.battery = this.battery;
            state.charging = this.charging;
            state.subA = this.subA;
            state.subB = this.subB;
            state.slotA = this.slotA;
            state.slotB = this.slotB;
            state.carrierA = this.carrierA;
            state.carrierB = this.carrierB;
            state.levelA = this.levelA;
            state.levelB = this.levelB;
            state.serviceA = this.serviceA;
            state.serviceB = this.serviceB;
            state.dataSub = this.dataSub;
            state.alarm = this.alarm;
            return state;
        }

        boolean same(State state) {
            return state != null && this.wifi == state.wifi && this.bluetooth == state.bluetooth && this.data == state.data && this.airplane == state.airplane && this.silent == state.silent && this.focus == state.focus && this.rotationLocked == state.rotationLocked && Float.compare(this.brightness, state.brightness) == 0 && Float.compare(this.volume, state.volume) == 0 && this.wifiConnected == state.wifiConnected && this.wifiLevel == state.wifiLevel && eq(this.wifiName, state.wifiName) && this.hasSim == state.hasSim && eq(this.carrier, state.carrier) && this.cellLevel == state.cellLevel && this.inService == state.inService && this.hotspot == state.hotspot && this.vpn == state.vpn && this.nfc == state.nfc && this.nfcPresent == state.nfcPresent && this.powerSave == state.powerSave && this.ringer == state.ringer && this.bluetoothConnected == state.bluetoothConnected && this.battery == state.battery && this.charging == state.charging && this.subA == state.subA && this.subB == state.subB && this.slotA == state.slotA && this.slotB == state.slotB && eq(this.carrierA, state.carrierA) && eq(this.carrierB, state.carrierB) && this.levelA == state.levelA && this.levelB == state.levelB && this.serviceA == state.serviceA && this.serviceB == state.serviceB && this.dataSub == state.dataSub && this.alarm == state.alarm;
        }

        private static boolean eq(String str, String str2) {
            return str == null ? str2 == null : str.equals(str2);
        }
    }

    private static State read() {
        SubscriptionInfo subscriptionInfo;
        SubscriptionInfo subscriptionInfo2 = null;
        State state = new State();
        state.wifi = wifi();
        state.bluetooth = bluetooth();
        state.data = mobileData();
        state.airplane = airplane();
        state.ringer = ringerMode();
        state.silent = state.ringer != 2;
        state.focus = focus();
        state.rotationLocked = rotationLocked();
        state.brightness = brightness();
        state.volume = volume();
        try {
            WifiInfo connectionInfo = state.wifi ? ((WifiManager) ctx.getSystemService(WifiManager.class)).getConnectionInfo() : null;
            state.wifiConnected = (connectionInfo == null || connectionInfo.getNetworkId() == -1) ? false : true;
            state.wifiLevel = state.wifiConnected ? Math.max(0, Math.min(4, WifiManager.calculateSignalLevel(connectionInfo.getRssi(), 5))) : 0;
            state.wifiName = state.wifiConnected ? ssid(connectionInfo) : null;
        } catch (Throwable th) {
            state.wifiConnected = false;
        }
        try {
            SubscriptionManager subscriptionManager = (SubscriptionManager) ctx.getSystemService(SubscriptionManager.class);
            int defaultDataSubscriptionId = SubscriptionManager.getDefaultDataSubscriptionId();
            List<SubscriptionInfo> activeSubscriptionInfoList = subscriptionManager.getActiveSubscriptionInfoList();
            if (activeSubscriptionInfoList != null) {
                Iterator<SubscriptionInfo> it = activeSubscriptionInfoList.iterator();
                while (true) {
                    subscriptionInfo = subscriptionInfo2;
                    if (!it.hasNext()) {
                        break;
                    }
                    subscriptionInfo2 = it.next();
                    if (subscriptionInfo2 == null || subscriptionInfo2.getSubscriptionId() != defaultDataSubscriptionId) {
                        subscriptionInfo2 = subscriptionInfo;
                    }
                }
                subscriptionInfo2 = subscriptionInfo;
            }
            SubscriptionInfo activeSubscriptionInfo = (subscriptionInfo2 == null && SubscriptionManager.isValidSubscriptionId(defaultDataSubscriptionId)) ? subscriptionManager.getActiveSubscriptionInfo(defaultDataSubscriptionId) : subscriptionInfo2;
            SubscriptionInfo subscriptionInfo3 = (activeSubscriptionInfo != null || activeSubscriptionInfoList == null || activeSubscriptionInfoList.isEmpty()) ? activeSubscriptionInfo : activeSubscriptionInfoList.get(0);
            state.hasSim = subscriptionInfo3 != null;
            state.carrier = carrierName(subscriptionInfo3);
            state.dataSub = defaultDataSubscriptionId;
            try {
                readSimLines(state, activeSubscriptionInfoList);
            } catch (Throwable th2) {
                state.subA = -1;
                state.subB = -1;
                XLog.e("sim lines read", th2);
            }
        } catch (Throwable th3) {
            state.hasSim = false;
        }
        state.cellLevel = Math.max(0, cellLevel);
        state.inService = inService;
        state.hotspot = hotspot;
        boolean z = vpn;
        try {
            z = ConnVpn.poll();
        } catch (Throwable th4) {
            XLog.e("vpn read", th4);
        }
        vpn = z;
        state.vpn = z;
        state.alarm = alarmSet();
        try {
            if (nfcAdapter == null && !nfcMissing) {
                nfcAdapter = NfcAdapter.getDefaultAdapter(ctx);
                nfcMissing = nfcAdapter == null;
            }
            state.nfcPresent = nfcAdapter != null;
            state.nfc = nfcAdapter != null && nfcAdapter.isEnabled();
        } catch (Throwable th5) {
            state.nfc = false;
        }
        try {
            state.powerSave = ((PowerManager) ctx.getSystemService(PowerManager.class)).isPowerSaveMode();
        } catch (Throwable th6) {
        }
        try {
            BluetoothAdapter bt = bt();
            state.bluetoothConnected = bt != null && state.bluetooth && bt.getConnectionState() == 2;
        } catch (Throwable th7) {
        }
        state.battery = battery;
        state.charging = charging;
        return state;
    }

    private static String carrierName(SubscriptionInfo subscriptionInfo) {
        if (subscriptionInfo == null) {
            return null;
        }
        CharSequence carrierName = subscriptionInfo.getCarrierName();
        if (carrierName == null || carrierName.length() == 0) {
            carrierName = subscriptionInfo.getDisplayName();
        }
        if (carrierName != null) {
            return carrierName.toString();
        }
        return null;
    }

    private static int slotKey(SubscriptionInfo subscriptionInfo) {
        int simSlotIndex = subscriptionInfo.getSimSlotIndex();
        if (simSlotIndex >= 0) {
            return simSlotIndex;
        }
        return 1000;
    }

    private static void readSimLines(State state, List<SubscriptionInfo> list) {
        SubscriptionInfo subscriptionInfo;
        if (list != null && list.size() >= 2) {
            SubscriptionInfo subscriptionInfo2 = null;
            SubscriptionInfo subscriptionInfo3 = null;
            for (SubscriptionInfo subscriptionInfo4 : list) {
                if (subscriptionInfo4 != null) {
                    if (!subscriptionInfo4.isOpportunistic()) {
                        if (subscriptionInfo3 == null || slotKey(subscriptionInfo4) < slotKey(subscriptionInfo3)) {
                            subscriptionInfo2 = subscriptionInfo3;
                            subscriptionInfo = subscriptionInfo4;
                        } else if (subscriptionInfo2 == null || slotKey(subscriptionInfo4) < slotKey(subscriptionInfo2)) {
                            subscriptionInfo2 = subscriptionInfo4;
                            subscriptionInfo = subscriptionInfo3;
                        } else {
                            subscriptionInfo = subscriptionInfo3;
                        }
                        subscriptionInfo3 = subscriptionInfo;
                    }
                }
            }
            if (subscriptionInfo3 != null && subscriptionInfo2 != null) {
                TelephonyManager telephonyManager = (TelephonyManager) ctx.getSystemService(TelephonyManager.class);
                state.subA = subscriptionInfo3.getSubscriptionId();
                state.subB = subscriptionInfo2.getSubscriptionId();
                state.slotA = subscriptionInfo3.getSimSlotIndex();
                state.slotB = subscriptionInfo2.getSimSlotIndex();
                state.carrierA = carrierName(subscriptionInfo3);
                state.carrierB = carrierName(subscriptionInfo2);
                state.levelA = lineLevel(telephonyManager, state.subA);
                state.levelB = lineLevel(telephonyManager, state.subB);
                state.serviceA = lineService(telephonyManager, state.subA);
                state.serviceB = lineService(telephonyManager, state.subB);
            }
        }
    }

    private static int lineLevel(TelephonyManager telephonyManager, int i) {
        int level = SimSignal.level(i);
        if (level >= 0) {
            return level;
        }
        try {
            SignalStrength signalStrength = telephonyManager.createForSubscriptionId(i).getSignalStrength();
            if (signalStrength != null) {
                return Math.max(0, Math.min(4, signalStrength.getLevel()));
            }
            return 0;
        } catch (Throwable th) {
            return 0;
        }
    }

    private static boolean lineService(TelephonyManager telephonyManager, int i) {
        if (SimSignal.level(i) >= 0) {
            return SimSignal.inService(i);
        }
        try {
            ServiceState serviceState = telephonyManager.createForSubscriptionId(i).getServiceState();
            if (serviceState != null) {
                return serviceState.getState() == 0;
            }
            return true;
        } catch (Throwable th) {
            return true;
        }
    }

    private static boolean alarmSet() {
        try {
            AlarmManager alarmManager = (AlarmManager) ctx.getSystemService(AlarmManager.class);
            if (alarmManager == null) {
                return false;
            }
            if (!nextAlarmForUserFailed) {
                try {
                    if (nextAlarmForUser == null) {
                        nextAlarmForUser = AlarmManager.class.getMethod("getNextAlarmClock", Integer.TYPE);
                    }
                    return nextAlarmForUser.invoke(alarmManager, -2) != null;
                } catch (Throwable th) {
                    nextAlarmForUserFailed = true;
                }
            }
            return alarmManager.getNextAlarmClock() != null;
        } catch (Throwable th2) {
            return false;
        }
    }

    private static Handler bg() {
        Handler handler;
        synchronized (LOCK) {
            if (bg == null) {
                HandlerThread handlerThread = new HandlerThread("CCControls", 10);
                handlerThread.start();
                bg = new Handler(handlerThread.getLooper());
            }
            handler = bg;
        }
        return handler;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void schedule() {
        dirty = false;
        Handler bg2 = bg();
        synchronized (LOCK) {
            if (queued) {
                again = true;
            } else {
                queued = true;
                bg2.post(REFRESH);
            }
        }
    }

    static /* synthetic */ void lambda$static$6() {
        boolean z;
        synchronized (LOCK) {
            again = false;
        }
        try {
            main.post(Controls$$Lambda$18.lambdaFactory$(read()));
        } catch (Throwable th) {
            XLog.e("controls refresh", th);
        }
        synchronized (LOCK) {
            z = again;
            if (!z) {
                queued = false;
            }
        }
        if (z) {
            try {
                bg().post(REFRESH);
            } catch (Throwable th2) {
                synchronized (LOCK) {
                    queued = false;
                    XLog.e("controls refresh", th2);
                }
            }
        }
    }

    static boolean unchanged() {
        return unchanged;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void publishRead(State state) {
        try {
            SimSignal.listen(ctx, state.subA, state.subB);
        } catch (Throwable th) {
            XLog.e("sim lines", th);
        }
        try {
            if (state.hasSim) {
                ConnTelephony.listen(ctx, state.dataSub);
            }
        } catch (Throwable th2) {
            XLog.e("network type", th2);
        }
        State state2 = now;
        publish(state, state2 != null && state2.same(state));
    }

    private static void publish(State state) {
        publish(state, false);
    }

    private static void publish(State state, boolean z) {
        now = state;
        unchanged = z;
        Iterator it = new ArrayList(LISTENERS).iterator();
        while (it.hasNext()) {
            try {
                ((Listener) it.next()).onControlsChanged();
            } catch (Throwable th) {
                XLog.e("controls listener", th);
            }
        }
        unchanged = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void patch(Patch patch) {
        if (!visible) {
            dirty = true;
            hiddenSoon();
        } else {
            State state = now;
            State copy = state.copy();
            patch.apply(copy);
            publish(copy, state.same(copy));
        }
    }

    static void setVisible(boolean z) {
        if (z != visible) {
            visible = z;
            if (z && dirty && main != null) {
                schedule();
            }
            try {
                Features.onShown(z);
            } catch (Throwable th) {
                XLog.e("shown", th);
            }
        }
    }

    static void warm() {
        if (!dirty || main == null) {
            return;
        }
        schedule();
    }

    static void signalChanged() {
        patch(Controls$$Lambda$6.lambdaFactory$(Math.max(0, cellLevel), inService));
    }

    static /* synthetic */ void lambda$signalChanged$7(int i, boolean z, State state) {
        state.cellLevel = i;
        state.inService = z;
    }

    static void vpnChanged(boolean z) {
        vpn = z;
        patch(Controls$$Lambda$7.lambdaFactory$(z));
    }

    static void simSignalChanged(int i, int i2, boolean z) {
        patch(Controls$$Lambda$8.lambdaFactory$(i, i2, z));
    }

    static /* synthetic */ void lambda$simSignalChanged$9(int i, int i2, boolean z, State state) {
        if (state.subA == i) {
            state.levelA = i2;
            state.serviceA = z;
        } else if (state.subB == i) {
            state.levelB = i2;
            state.serviceB = z;
        }
    }

    static int ringerMode() {
        try {
            return ((AudioManager) ctx.getSystemService(AudioManager.class)).getRingerModeInternal();
        } catch (Throwable th) {
            try {
                return ((AudioManager) ctx.getSystemService(AudioManager.class)).getRingerMode();
            } catch (Throwable th2) {
                return 2;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void setRingerMode(int i) {
        write("ringer", Controls$$Lambda$9.lambdaFactory$(i));
    }

    static /* synthetic */ void lambda$setRingerMode$10(int i) {
        AudioManager audioManager = (AudioManager) ctx.getSystemService(AudioManager.class);
        try {
            AudioManager.class.getMethod("setRingerModeInternal", Integer.TYPE).invoke(audioManager, Integer.valueOf(i));
        } catch (Throwable th) {
            audioManager.setRingerMode(i);
        }
    }

    static void listen(Listener listener) {
        if (!LISTENERS.contains(listener)) {
            LISTENERS.add(listener);
        }
    }

    static void unlisten(Listener listener) {
        LISTENERS.remove(listener);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void changed() {
        if (main != null) {
            if (Looper.myLooper() != Looper.getMainLooper()) {
                main.post(Controls$$Lambda$10.instance);
            } else if (!visible) {
                dirty = true;
                hiddenSoon();
            } else {
                schedule();
            }
        }
    }

    private static void hiddenSoon() {
        if (!hiddenPosted && main != null) {
            hiddenPosted = true;
            main.postDelayed(HIDDEN_READ, HIDDEN_READ_DELAY_MS);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean screenOn() {
        try {
            Display display = ((DisplayManager) ctx.getSystemService(DisplayManager.class)).getDisplay(0);
            if (display != null) {
                if (display.getState() != 2) {
                    return false;
                }
            }
            return true;
        } catch (Throwable th) {
            return true;
        }
    }

    private static void write(String str, Runnable runnable) {
        Runnable lambdaFactory$ = Controls$$Lambda$11.lambdaFactory$(runnable, str);
        try {
            Handler bg2 = bg();
            if (Looper.myLooper() == bg2.getLooper()) {
                lambdaFactory$.run();
            } else {
                bg2.post(lambdaFactory$);
            }
        } catch (Throwable th) {
            XLog.e(str, th);
        }
    }

    static /* synthetic */ void lambda$write$12(Runnable runnable, String str) {
        try {
            runnable.run();
        } catch (Throwable th) {
            XLog.e(str, th);
        }
    }

    static boolean wifi() {
        try {
            int wifiState = ((WifiManager) ctx.getSystemService(WifiManager.class)).getWifiState();
            return wifiState == 3 || wifiState == 2;
        } catch (Throwable th) {
            return false;
        }
    }

    static /* synthetic */ void lambda$setWifi$13(boolean z) {
        ((WifiManager) ctx.getSystemService(WifiManager.class)).setWifiEnabled(z);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void setWifi(boolean z) {
        write("wifi", Controls$$Lambda$12.lambdaFactory$(z));
    }

    static String wifiName() {
        try {
            return ssid(((WifiManager) ctx.getSystemService(WifiManager.class)).getConnectionInfo());
        } catch (Throwable th) {
            return null;
        }
    }

    private static String ssid(WifiInfo wifiInfo) {
        if (wifiInfo != null) {
            try {
                if (wifiInfo.getNetworkId() != -1) {
                    String ssid = wifiInfo.getSSID();
                    if (ssid == null || ssid.equals("<unknown ssid>")) {
                        return null;
                    }
                    if (ssid.length() > 1 && ssid.startsWith("\"") && ssid.endsWith("\"")) {
                        return ssid.substring(1, ssid.length() - 1);
                    }
                    return ssid;
                }
            } catch (Throwable th) {
                return null;
            }
        }
        return null;
    }

    private static BluetoothAdapter bt() {
        try {
            BluetoothManager bluetoothManager = (BluetoothManager) ctx.getSystemService(BluetoothManager.class);
            if (bluetoothManager != null) {
                return bluetoothManager.getAdapter();
            }
            return null;
        } catch (Throwable th) {
            return null;
        }
    }

    static boolean bluetooth() {
        try {
            BluetoothAdapter bt = bt();
            if (bt == null) {
                return false;
            }
            int state = bt.getState();
            return state == 12 || state == 11;
        } catch (Throwable th) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void setBluetooth(boolean z) {
        write("bluetooth", Controls$$Lambda$13.lambdaFactory$(z));
    }

    static /* synthetic */ void lambda$setBluetooth$14(boolean z) {
        BluetoothAdapter bt = bt();
        if (bt != null) {
            if (!z) {
                bt.disable();
            } else {
                bt.enable();
            }
        }
    }

    private static TelephonyManager dataTm() {
        TelephonyManager telephonyManager = (TelephonyManager) ctx.getSystemService(TelephonyManager.class);
        int defaultDataSubscriptionId = SubscriptionManager.getDefaultDataSubscriptionId();
        return SubscriptionManager.isValidSubscriptionId(defaultDataSubscriptionId) ? telephonyManager.createForSubscriptionId(defaultDataSubscriptionId) : telephonyManager;
    }

    static boolean mobileData() {
        try {
            return dataTm().isDataEnabledForReason(0);
        } catch (Throwable th) {
            return false;
        }
    }

    static /* synthetic */ void lambda$setMobileData$15(boolean z) {
        dataTm().setDataEnabledForReason(0, z);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void setMobileData(boolean z) {
        write("mobile data", Controls$$Lambda$14.lambdaFactory$(z));
    }

    static boolean airplane() {
        return Settings.Global.getInt(ctx.getContentResolver(), "airplane_mode_on", 0) != 0;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void setAirplane(boolean z) {
        try {
            Object invoke = Class.forName("android.sysprop.TelephonyProperties").getMethod("in_ecm_mode", new Class[0]).invoke(null, new Object[0]);
            if ((invoke instanceof Optional) && Boolean.TRUE.equals(((Optional) invoke).orElse(null))) {
                Launch.start(new Intent("android.telephony.action.SHOW_NOTICE_ECM_BLOCK_OTHERS"));
                return;
            }
        } catch (Throwable th) {
        }
        write("airplane", Controls$$Lambda$15.lambdaFactory$(z));
    }

    static /* synthetic */ void lambda$setAirplane$16(boolean z) {
        try {
            ConnectivityManager.class.getMethod("setAirplaneMode", Boolean.TYPE).invoke((ConnectivityManager) ctx.getSystemService(ConnectivityManager.class), Boolean.valueOf(z));
        } catch (Throwable th) {
            XLog.e("airplane", th);
        }
    }

    static boolean rotationLocked() {
        return Settings.System.getInt(ctx.getContentResolver(), "accelerometer_rotation", 1) == 0;
    }

    static void setRotationLocked(boolean z) {
        try {
            Class.forName("com.android.internal.view.RotationPolicy").getMethod("setRotationLock", Context.class, Boolean.TYPE, String.class).invoke(null, ctx, Boolean.valueOf(z), "ControlCenter");
        } catch (Throwable th) {
            try {
                Class.forName("com.android.internal.view.RotationPolicy").getMethod("setRotationLock", Context.class, Boolean.TYPE).invoke(null, ctx, Boolean.valueOf(z));
            } catch (Throwable th2) {
                try {
                    Settings.System.putInt(ctx.getContentResolver(), "accelerometer_rotation", z ? 0 : 1);
                } catch (Throwable th3) {
                    XLog.e("rotation", th3);
                }
            }
        }
    }

    static boolean silent() {
        try {
            return ((AudioManager) ctx.getSystemService(AudioManager.class)).getRingerModeInternal() != 2;
        } catch (Throwable th) {
            try {
                return ((AudioManager) ctx.getSystemService(AudioManager.class)).getRingerMode() != 2;
            } catch (Throwable th2) {
                return false;
            }
        }
    }

    static void setSilent(boolean z) {
        write("silent", Controls$$Lambda$16.lambdaFactory$(z));
    }

    static /* synthetic */ void lambda$setSilent$17(boolean z) {
        AudioManager audioManager = (AudioManager) ctx.getSystemService(AudioManager.class);
        int i = z ? 1 : 2;
        try {
            AudioManager.class.getMethod("setRingerModeInternal", Integer.TYPE).invoke(audioManager, Integer.valueOf(i));
        } catch (Throwable th) {
            audioManager.setRingerMode(i);
        }
    }

    static boolean focus() {
        return Settings.Global.getInt(ctx.getContentResolver(), "zen_mode", 0) != 0;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void setFocus(boolean z) {
        try {
            NotificationManager notificationManager = (NotificationManager) ctx.getSystemService(NotificationManager.class);
            try {
                Method method = NotificationManager.class.getMethod("setZenMode", Integer.TYPE, Uri.class, String.class);
                Object[] objArr = new Object[3];
                objArr[0] = Integer.valueOf(z ? 1 : 0);
                objArr[1] = null;
                objArr[2] = "ControlCenter";
                method.invoke(notificationManager, objArr);
            } catch (Throwable th) {
                notificationManager.setInterruptionFilter(z ? 2 : 1);
            }
        } catch (Throwable th2) {
            XLog.e("focus", th2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x0041, code lost:
    
        dev.flexy.controlcenter.Controls.torchId = r6;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String torchId() {
        if (torchId != null) {
            return torchId;
        }
        try {
            CameraManager cameraManager = (CameraManager) ctx.getSystemService(CameraManager.class);
            String[] cameraIdList = cameraManager.getCameraIdList();
            int length = cameraIdList.length;
            int i = 0;
            while (true) {
                if (i >= length) {
                    break;
                }
                String str = cameraIdList[i];
                CameraCharacteristics cameraCharacteristics = cameraManager.getCameraCharacteristics(str);
                Boolean bool = (Boolean) cameraCharacteristics.get(CameraCharacteristics.FLASH_INFO_AVAILABLE);
                Integer num = (Integer) cameraCharacteristics.get(CameraCharacteristics.LENS_FACING);
                if (Boolean.TRUE.equals(bool) && num != null && num.intValue() == 1) {
                    break;
                }
                i++;
            }
        } catch (Throwable th) {
            XLog.e("torch id", th);
        }
        return torchId;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean torch() {
        return torch;
    }

    static void setTorch(boolean z) {
        Runnable lambdaFactory$ = Controls$$Lambda$17.lambdaFactory$(z);
        try {
            Handler bg2 = bg();
            if (Looper.myLooper() == bg2.getLooper()) {
                lambdaFactory$.run();
            } else {
                bg2.post(lambdaFactory$);
            }
        } catch (Throwable th) {
            XLog.e("torch", th);
        }
    }

    static /* synthetic */ void lambda$setTorch$18(boolean z) {
        try {
            String str = torchId();
            if (str != null) {
                ((CameraManager) ctx.getSystemService(CameraManager.class)).setTorchMode(str, z);
            }
        } catch (Throwable th) {
            XLog.e("torch", th);
        }
    }

    private static float[] range() {
        try {
            Object invoke = Display.class.getMethod("getBrightnessInfo", new Class[0]).invoke(((DisplayManager) ctx.getSystemService(DisplayManager.class)).getDisplay(0), new Object[0]);
            if (invoke != null) {
                Class<?> cls = invoke.getClass();
                float[] fArr = {cls.getField("brightnessMinimum").getFloat(invoke), cls.getField("brightnessMaximum").getFloat(invoke), cls.getField("brightness").getFloat(invoke)};
                brightMin = fArr[0];
                brightMax = fArr[1];
                return fArr;
            }
        } catch (Throwable th) {
        }
        return new float[]{0.0f, 1.0f, Float.NaN};
    }

    static float brightness() {
        float[] range = range();
        return !Float.isNaN(range[2]) ? clamp01((range[2] - range[0]) / Math.max(1.0E-6f, range[1] - range[0])) : Settings.System.getInt(ctx.getContentResolver(), "screen_brightness", 128) / 255.0f;
    }

    static void setBrightness(float f, boolean z) {
        boolean z2;
        if (main != null) {
            float clamp01 = clamp01(f);
            synchronized (BRIGHT) {
                brightPos = clamp01;
                brightDone |= z;
                z2 = brightQueued ? false : true;
                brightQueued = true;
            }
            if (z2) {
                bg().postAtFrontOfQueue(APPLY_BRIGHTNESS);
            }
            if (z) {
                State copy = now.copy();
                copy.brightness = clamp01;
                now = copy;
            }
        }
    }

    static /* synthetic */ void lambda$static$19() {
        float f;
        boolean z;
        synchronized (BRIGHT) {
            f = brightPos;
            z = brightDone;
            brightDone = false;
            brightQueued = false;
        }
        applyBrightness(f, z);
    }

    private static void applyBrightness(float f, boolean z) {
        float f2 = brightMin;
        float f3 = brightMax;
        if (Float.isNaN(f2) || Float.isNaN(f3)) {
            float[] range = range();
            f2 = range[0];
            f3 = range[1];
        }
        float f4 = f2 + ((f3 - f2) * f);
        try {
            Method method = z ? setFinal : setTemporary;
            if (method == null) {
                method = DisplayManager.class.getMethod(z ? "setBrightness" : "setTemporaryBrightness", Integer.TYPE, Float.TYPE);
                if (z) {
                    setFinal = method;
                } else {
                    setTemporary = method;
                }
            }
            method.invoke(ctx.getSystemService(DisplayManager.class), 0, Float.valueOf(f4));
        } catch (Throwable th) {
            try {
                Settings.System.putInt(ctx.getContentResolver(), "screen_brightness", Math.round(255.0f * f));
            } catch (Throwable th2) {
                XLog.e("brightness", th2);
            }
        }
    }

    private static float clamp01(float f) {
        return Math.max(0.0f, Math.min(1.0f, f));
    }

    static float volume() {
        try {
            int streamMaxVolume = ((AudioManager) ctx.getSystemService(AudioManager.class)).getStreamMaxVolume(3);
            musicMax = streamMaxVolume;
            if (streamMaxVolume <= 0) {
                return 0.0f;
            }
            return r0.getStreamVolume(3) / streamMaxVolume;
        } catch (Throwable th) {
            return 0.0f;
        }
    }

    static void setVolume(float f) {
        boolean z;
        if (main != null) {
            int i = musicMax;
            if (i <= 0) {
                changed();
                return;
            }
            int round = Math.round(clamp01(f) * i);
            long uptimeMillis = SystemClock.uptimeMillis();
            int round2 = (volumeSet < 0 || uptimeMillis - volumeSetAt >= HIDDEN_READ_DELAY_MS) ? Math.round(now.volume * i) : volumeSet;
            volumeSetAt = uptimeMillis;
            if (round != round2) {
                volumeSet = round;
                State copy = now.copy();
                copy.volume = round / i;
                now = copy;
                synchronized (VOLUME) {
                    volumeWant = round;
                    z = !volumeQueued;
                    volumeQueued = true;
                }
                if (z) {
                    bg().postAtFrontOfQueue(APPLY_VOLUME);
                }
            }
        }
    }

    static /* synthetic */ void lambda$static$20() {
        int i;
        synchronized (VOLUME) {
            i = volumeWant;
            volumeQueued = false;
        }
        try {
            ((AudioManager) ctx.getSystemService(AudioManager.class)).setStreamVolume(3, i, 0);
        } catch (Throwable th) {
            XLog.e("volume", th);
        }
    }

    static Context context() {
        return ctx;
    }

    static Handler handler() {
        return main;
    }

    static Handler background() {
        return bg();
    }
}
