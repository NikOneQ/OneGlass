package dev.flexy.controlcenter;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothClass;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageManager;
import android.media.AudioAttributes;
import android.media.AudioDeviceCallback;
import android.media.AudioDeviceInfo;
import android.media.AudioManager;
import android.media.session.MediaController;
import android.os.Handler;
import android.os.SystemClock;
import dev.flexy.controlcenter.Controls;
import dev.flexy.controlcenter.FeatureMedia;
import java.lang.reflect.Method;
import java.util.List;
import java.util.Locale;

/* loaded from: classes.dex */
final class MediaRoute {
    private static final Runnable READ;
    private static boolean again;
    private static Method devicesFor;
    private static boolean devicesForMissing;
    private static boolean installed;
    private static String label;
    private static String labelPkg;
    private static boolean queued;
    private static long readAt;
    private static MediaController readFor;
    private static boolean remote;
    private static int remoteCur;
    private static boolean remoteFixed;
    private static int remoteMax;
    private static boolean remotePosted;
    private static MediaController remoteTarget;
    private static String sliderGlyph;
    private static boolean swapPosted;
    private static MediaController watched;
    private static final AudioAttributes MEDIA = new AudioAttributes.Builder().setUsage(1).build();
    private static String glyph = "airplay.audio";
    private static String name = FeatureMedia.T.THIS_PHONE;
    private static boolean dirty = true;
    private static final Object LOCK = new Object();
    private static int remoteWant = -1;
    private static final MediaController.Callback CALLBACK = new MediaController.Callback() { // from class: dev.flexy.controlcenter.MediaRoute.1
        @Override // android.media.session.MediaController.Callback
        public void onAudioInfoChanged(MediaController.PlaybackInfo playbackInfo) {
            try {
                MediaRoute.setRemote(playbackInfo);
                ControlCenter.refreshAll();
            } catch (Throwable th) {
                FeatureMedia.logOnce("media audio info", th);
            }
        }
    };

    static {
        Runnable runnable;
        runnable = MediaRoute$$Lambda$5.instance;
        READ = runnable;
    }

    private MediaRoute() {
    }

    static void install(Context context) {
        Controls.Listener listener;
        if (!installed && context != null) {
            installed = true;
            Handler handler = Controls.handler();
            try {
                ((AudioManager) context.getSystemService(AudioManager.class)).registerAudioDeviceCallback(new AudioDeviceCallback() { // from class: dev.flexy.controlcenter.MediaRoute.2
                    @Override // android.media.AudioDeviceCallback
                    public void onAudioDevicesAdded(AudioDeviceInfo[] audioDeviceInfoArr) {
                        try {
                            MediaRoute.changed();
                        } catch (Throwable th) {
                            FeatureMedia.logOnce("media route: devices added", th);
                        }
                    }

                    @Override // android.media.AudioDeviceCallback
                    public void onAudioDevicesRemoved(AudioDeviceInfo[] audioDeviceInfoArr) {
                        try {
                            MediaRoute.changed();
                        } catch (Throwable th) {
                            FeatureMedia.logOnce("media route: devices removed", th);
                        }
                    }
                }, handler);
            } catch (Throwable th) {
                FeatureMedia.logOnce("media route: device callback", th);
            }
            try {
                IntentFilter intentFilter = new IntentFilter();
                intentFilter.addAction("android.bluetooth.a2dp.profile.action.ACTIVE_DEVICE_CHANGED");
                intentFilter.addAction("android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED");
                intentFilter.addAction("android.bluetooth.action.LE_AUDIO_ACTIVE_DEVICE_CHANGED");
                intentFilter.addAction("android.bluetooth.hearingaid.profile.action.ACTIVE_DEVICE_CHANGED");
                intentFilter.addAction("android.bluetooth.device.action.ALIAS_CHANGED");
                intentFilter.addAction("android.intent.action.HEADSET_PLUG");
                context.registerReceiver(new BroadcastReceiver() { // from class: dev.flexy.controlcenter.MediaRoute.3
                    @Override // android.content.BroadcastReceiver
                    public void onReceive(Context context2, Intent intent) {
                        try {
                            MediaRoute.changed();
                        } catch (Throwable th2) {
                            FeatureMedia.logOnce("media route: broadcast", th2);
                        }
                    }
                }, intentFilter, null, handler, 2);
            } catch (Throwable th2) {
                FeatureMedia.logOnce("media route: receiver", th2);
            }
            listener = MediaRoute$$Lambda$1.instance;
            Controls.listen(listener);
            changed();
        }
    }

    static /* synthetic */ void lambda$install$0() {
        if (dirty || SystemClock.uptimeMillis() - readAt > 10000) {
            read();
        }
    }

    static void changed() {
        dirty = true;
        if (CCHost.shown()) {
            read();
        }
    }

    static void languageChanged() {
        name = FeatureMedia.T.relocalize(name);
        changed();
    }

    static void sync() {
        if (Media.controller() != watched && !swapPosted) {
            swapPosted = true;
            Handler handler = Controls.handler();
            if (handler != null) {
                handler.post(MediaRoute$$Lambda$2.instance);
            } else {
                swapPosted = false;
            }
        }
        if (!dirty || !CCHost.shown()) {
            return;
        }
        read();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void swap() {
        swapPosted = false;
        MediaController controller = Media.controller();
        if (controller != watched) {
            if (watched != null) {
                try {
                    watched.unregisterCallback(CALLBACK);
                } catch (Throwable th) {
                }
            }
            watched = controller;
            remote = false;
            remoteFixed = false;
            remoteMax = 0;
            if (controller != null) {
                try {
                    controller.registerCallback(CALLBACK, Controls.handler());
                } catch (Throwable th2) {
                    FeatureMedia.logOnce("media route: session callback", th2);
                }
            }
            dirty = true;
            read();
        }
    }

    private static void read() {
        Handler background = Controls.background();
        if (background != null) {
            dirty = false;
            readAt = SystemClock.uptimeMillis();
            synchronized (LOCK) {
                readFor = watched;
                if (queued) {
                    again = true;
                } else {
                    queued = true;
                    background.post(READ);
                }
            }
        }
    }

    static /* synthetic */ void lambda$static$3() {
        MediaController mediaController;
        while (true) {
            synchronized (LOCK) {
                again = false;
                mediaController = readFor;
            }
            String str = null;
            if (mediaController != null) {
                try {
                    str = mediaController.getPackageName();
                } catch (Throwable th) {
                    FeatureMedia.logOnce("media route: package", th);
                }
            }
            Result readNow = readNow(mediaController, str);
            Handler handler = Controls.handler();
            if (handler != null) {
                try {
                    handler.post(MediaRoute$$Lambda$4.lambdaFactory$(readNow));
                } catch (Throwable th2) {
                    FeatureMedia.logOnce("media route read", th2);
                }
            }
            synchronized (LOCK) {
                if (!again) {
                    queued = false;
                    return;
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Result {
        boolean cast;
        String glyph;
        MediaController.PlaybackInfo info;
        String label;
        String name;
        String pkg;
        MediaController session;

        private Result() {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:38:0x0135  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static Result readNow(MediaController mediaController, String str) {
        AudioDeviceInfo[] audioDeviceInfoArr;
        AudioDeviceInfo audioDeviceInfo;
        String str2;
        Context context = Controls.context();
        Result result = new Result();
        result.session = mediaController;
        result.pkg = str;
        if (mediaController != null) {
            try {
                result.info = mediaController.getPlaybackInfo();
            } catch (Throwable th) {
                FeatureMedia.logOnce("media route: playback info", th);
            }
        }
        if (str != null) {
            try {
                PackageManager packageManager = context.getPackageManager();
                CharSequence applicationLabel = packageManager.getApplicationLabel(packageManager.getApplicationInfo(str, 0));
                result.label = applicationLabel != null ? applicationLabel.toString() : null;
            } catch (Throwable th2) {
            }
        }
        result.glyph = "airplay.audio";
        result.name = FeatureMedia.T.THIS_PHONE;
        if (result.info != null && result.info.getPlaybackType() == 2) {
            result.glyph = "tv";
            result.name = FeatureMedia.T.CAST;
            result.cast = true;
            return result;
        }
        AudioManager audioManager = (AudioManager) context.getSystemService(AudioManager.class);
        int i = -1;
        String str3 = null;
        if (!devicesForMissing) {
            try {
                if (devicesFor == null) {
                    devicesFor = AudioManager.class.getMethod("getDevicesForAttributes", AudioAttributes.class);
                }
                List list = (List) devicesFor.invoke(audioManager, MEDIA);
                if (list != null) {
                    for (Object obj : list) {
                        int intValue = ((Integer) obj.getClass().getMethod("getType", new Class[0]).invoke(obj, new Object[0])).intValue();
                        String str4 = (String) obj.getClass().getMethod("getAddress", new Class[0]).invoke(obj, new Object[0]);
                        if (i == -1 || builtIn(i)) {
                            i = intValue;
                        } else {
                            str4 = str3;
                        }
                        str3 = str4;
                    }
                }
            } catch (Throwable th3) {
                devicesForMissing = true;
                FeatureMedia.logOnce("media route: getDevicesForAttributes", th3);
            }
        }
        try {
            audioDeviceInfoArr = audioManager.getDevices(2);
        } catch (Throwable th4) {
            FeatureMedia.logOnce("media route: outputs", th4);
            audioDeviceInfoArr = null;
        }
        if (audioDeviceInfoArr != null) {
            if (i == -1) {
                int i2 = Integer.MAX_VALUE;
                int length = audioDeviceInfoArr.length;
                int i3 = 0;
                audioDeviceInfo = null;
                while (i3 < length) {
                    AudioDeviceInfo audioDeviceInfo2 = audioDeviceInfoArr[i3];
                    int rank = rank(audioDeviceInfo2.getType());
                    if (rank >= i2) {
                        rank = i2;
                        audioDeviceInfo2 = audioDeviceInfo;
                    }
                    i3++;
                    i2 = rank;
                    audioDeviceInfo = audioDeviceInfo2;
                }
                if (audioDeviceInfo != null) {
                    i = audioDeviceInfo.getType();
                    str3 = audioDeviceInfo.getAddress();
                }
            } else {
                int length2 = audioDeviceInfoArr.length;
                for (int i4 = 0; i4 < length2; i4++) {
                    audioDeviceInfo = audioDeviceInfoArr[i4];
                    if (audioDeviceInfo.getType() == i && (str3 == null || str3.isEmpty() || str3.equals(audioDeviceInfo.getAddress()))) {
                        break;
                    }
                }
            }
            str2 = null;
            if (audioDeviceInfo != null && audioDeviceInfo.getProductName() != null) {
                str2 = audioDeviceInfo.getProductName().toString().trim();
                if (str2.isEmpty()) {
                    str2 = null;
                }
            }
            describe(result, context, i, str3, str2);
            return result;
        }
        audioDeviceInfo = null;
        str2 = null;
        if (audioDeviceInfo != null) {
            str2 = audioDeviceInfo.getProductName().toString().trim();
            if (str2.isEmpty()) {
            }
        }
        describe(result, context, i, str3, str2);
        return result;
    }

    private static boolean builtIn(int i) {
        return i == 2 || i == 1 || i == 24;
    }

    private static int rank(int i) {
        switch (i) {
            case 2:
                return 9;
            case 3:
            case 4:
                return 2;
            case 5:
            case 6:
            case 9:
            case 10:
            case 13:
            case 19:
            case 29:
                return 4;
            case 7:
            case 14:
            case 15:
            case 16:
            case 17:
            case 18:
            case 20:
            case 21:
            case 24:
            case 25:
            case 28:
            default:
                return Integer.MAX_VALUE;
            case 8:
            case 26:
            case 27:
            case 30:
                return 1;
            case 11:
            case 12:
            case 22:
                return 3;
            case 23:
                return 0;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:26:0x0049  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0058  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x0072  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x006f  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static void describe(Result result, Context context, int i, String str, String str2) {
        int i2;
        BluetoothAdapter adapter;
        int i3;
        String str3 = null;
        switch (i) {
            case 3:
                result.glyph = "headphones";
                result.name = FeatureMedia.T.HEADSET;
                break;
            case 4:
                result.glyph = "headphones";
                result.name = FeatureMedia.T.HEADPHONES;
                break;
            case 5:
            case 6:
            case 19:
                result.glyph = "speaker.device";
                result.name = FeatureMedia.T.EXTERNAL;
                break;
            case 7:
            case 8:
            case 23:
            case 26:
            case 27:
            case 30:
                try {
                    BluetoothManager bluetoothManager = (BluetoothManager) context.getSystemService(BluetoothManager.class);
                    adapter = bluetoothManager != null ? bluetoothManager.getAdapter() : null;
                } catch (Throwable th) {
                    FeatureMedia.logOnce("media route: bluetooth device", th);
                    i2 = -1;
                }
                if (adapter != null && str != null && BluetoothAdapter.checkBluetoothAddress(str)) {
                    BluetoothDevice remoteDevice = adapter.getRemoteDevice(str);
                    str3 = remoteDevice.getAlias();
                    if (str3 == null) {
                        str3 = remoteDevice.getName();
                    }
                    BluetoothClass bluetoothClass = remoteDevice.getBluetoothClass();
                    if (bluetoothClass != null) {
                        i3 = bluetoothClass.getDeviceClass();
                        i2 = i3;
                        String trim = (str3 != null || str3.trim().isEmpty()) ? str2 : str3.trim();
                        result.name = trim == null ? trim : Text.BLUETOOTH;
                        String lowerCase = result.name.toLowerCase(Locale.ROOT);
                        if (i != 23) {
                            result.glyph = "hearing";
                            if (trim == null) {
                                result.name = FeatureMedia.T.HEARING_AIDS;
                                break;
                            }
                        } else if (i2 == 1056) {
                            result.glyph = "car";
                            break;
                        } else if (i == 27 || i2 == 1044 || i2 == 1064 || i2 == 1052) {
                            result.glyph = "speaker.device";
                            break;
                        } else if (i2 == 1084 || i2 == 1080) {
                            result.glyph = "tv";
                            break;
                        } else {
                            String budsGlyph = FeatureMedia.budsGlyph(lowerCase);
                            if (budsGlyph == null) {
                                budsGlyph = "headphones";
                            }
                            result.glyph = budsGlyph;
                            break;
                        }
                    }
                }
                i3 = -1;
                i2 = i3;
                if (str3 != null) {
                }
                result.name = trim == null ? trim : Text.BLUETOOTH;
                String lowerCase2 = result.name.toLowerCase(Locale.ROOT);
                if (i != 23) {
                }
                break;
            case 9:
            case 10:
            case 29:
                result.glyph = "tv";
                if (str2 == null) {
                    str2 = FeatureMedia.T.EXTERNAL;
                }
                result.name = str2;
                break;
            case 11:
            case 12:
            case 22:
                result.glyph = "headphones";
                if (str2 == null) {
                    str2 = FeatureMedia.T.USB_AUDIO;
                }
                result.name = str2;
                break;
            case 13:
                result.glyph = "speaker.device";
                result.name = FeatureMedia.T.DOCK;
                break;
            case 25:
                result.glyph = "tv";
                result.name = FeatureMedia.T.CAST;
                result.cast = true;
                break;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void apply(Result result) {
        boolean z = false;
        if (result.session == watched && result.info != null) {
            boolean z2 = remote;
            int i = remoteCur;
            setRemote(result.info);
            if (z2 != remote || i != remoteCur) {
                z = true;
            }
        }
        String str = null;
        try {
            str = StateGlyphs.routeGlyph(result.glyph, result.cast);
        } catch (Throwable th) {
            FeatureMedia.logOnce("media route: slider glyph", th);
        }
        if (!result.glyph.equals(glyph) || !result.name.equals(name) || !same(str, sliderGlyph)) {
            glyph = result.glyph;
            sliderGlyph = str;
            name = result.name;
            z = true;
        }
        if (result.pkg != null && (!result.pkg.equals(labelPkg) || result.label != null)) {
            labelPkg = result.pkg;
            label = result.label;
        }
        if (z) {
            ControlCenter.refreshAll();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void setRemote(MediaController.PlaybackInfo playbackInfo) {
        if (playbackInfo != null) {
            remote = playbackInfo.getPlaybackType() == 2;
            remoteFixed = playbackInfo.getVolumeControl() == 0;
            remoteMax = playbackInfo.getMaxVolume();
            synchronized (LOCK) {
                if (!remotePosted) {
                    remoteCur = playbackInfo.getCurrentVolume();
                }
            }
        }
    }

    static String glyph() {
        return glyph;
    }

    static String sliderGlyph() {
        return sliderGlyph;
    }

    private static boolean same(String str, String str2) {
        return str == null ? str2 == null : str.equals(str2);
    }

    static String name() {
        return name;
    }

    static String label(String str) {
        if (str == null || !str.equals(labelPkg)) {
            return null;
        }
        return label;
    }

    static float volume() {
        if (!remote) {
            return Controls.now.volume;
        }
        if (remoteMax > 0) {
            return Style.clamp01(remoteCur / remoteMax);
        }
        return 0.0f;
    }

    static boolean volumeAdjustable() {
        return !remote || (!remoteFixed && remoteMax > 0);
    }

    static void setVolume(float f) {
        Runnable runnable;
        if (!remote) {
            Controls.setVolume(f);
            return;
        }
        if (!remoteFixed && remoteMax > 0 && watched != null) {
            int round = Math.round(Style.clamp01(f) * remoteMax);
            Handler background = Controls.background();
            if (background != null) {
                synchronized (LOCK) {
                    if (round != remoteCur || remotePosted) {
                        remoteCur = round;
                        remoteWant = round;
                        remoteTarget = watched;
                        if (!remotePosted) {
                            remotePosted = true;
                            runnable = MediaRoute$$Lambda$3.instance;
                            background.post(runnable);
                        }
                    }
                }
            }
        }
    }

    static /* synthetic */ void lambda$setVolume$4() {
        int i;
        MediaController mediaController;
        while (true) {
            synchronized (LOCK) {
                i = remoteWant;
                mediaController = remoteTarget;
                remoteWant = -1;
                if (i < 0) {
                    remotePosted = false;
                    return;
                }
            }
            if (mediaController != null) {
                try {
                    mediaController.setVolumeTo(i, 0);
                } catch (Throwable th) {
                    FeatureMedia.logOnce("media route: remote volume", th);
                }
            }
        }
    }
}
