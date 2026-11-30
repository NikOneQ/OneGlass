package dev.flexy.controlcenter;

import android.content.Context;
import android.telephony.SubscriptionManager;
import android.telephony.TelephonyCallback;
import android.telephony.TelephonyDisplayInfo;
import android.telephony.TelephonyManager;

/* loaded from: classes.dex */
final class ConnTelephony {
    private static TelephonyCallback callback;
    private static boolean failed;
    static volatile int networkType;
    static volatile int overrideType;
    private static int subId = Integer.MIN_VALUE;
    private static TelephonyManager tm;

    private ConnTelephony() {
    }

    static void listen(Context context, int i) {
        if (!failed && context != null) {
            if (i != subId || callback == null) {
                try {
                    if (tm != null && callback != null) {
                        tm.unregisterTelephonyCallback(callback);
                    }
                } catch (Throwable th) {
                }
                tm = null;
                callback = null;
                subId = i;
                networkType = 0;
                overrideType = 0;
                try {
                    TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService(TelephonyManager.class);
                    if (SubscriptionManager.isValidSubscriptionId(i)) {
                        telephonyManager = telephonyManager.createForSubscriptionId(i);
                    }
                    Listener listener = new Listener();
                    telephonyManager.registerTelephonyCallback(context.getMainExecutor(), listener);
                    tm = telephonyManager;
                    callback = listener;
                } catch (Throwable th2) {
                    failed = true;
                    ConnRefl.once("conn: display info callback", th2);
                }
            }
        }
    }

    static String label() {
        int i = overrideType;
        int i2 = networkType;
        if (i == 4 || i == 5) {
            return "5G+";
        }
        if (i == 3 || i2 == 20) {
            return "5G";
        }
        if (i == 1 || i == 2 || i2 == 13 || i2 == 19) {
            return "LTE";
        }
        if (i2 == 3 || i2 == 8 || i2 == 9 || i2 == 10 || i2 == 15 || i2 == 17) {
            return "3G";
        }
        if (i2 == 2) {
            return "E";
        }
        if (i2 == 1 || i2 == 16) {
            return "G";
        }
        return null;
    }

    private static final class Listener extends TelephonyCallback implements TelephonyCallback.DisplayInfoListener {
        private Listener() {
        }

        @Override // android.telephony.TelephonyCallback.DisplayInfoListener
        public void onDisplayInfoChanged(TelephonyDisplayInfo telephonyDisplayInfo) {
            if (telephonyDisplayInfo != null) {
                try {
                    int networkType = telephonyDisplayInfo.getNetworkType();
                    int overrideNetworkType = telephonyDisplayInfo.getOverrideNetworkType();
                    if (networkType != ConnTelephony.networkType || overrideNetworkType != ConnTelephony.overrideType) {
                        ConnTelephony.networkType = networkType;
                        ConnTelephony.overrideType = overrideNetworkType;
                        ConnState.changedNow();
                    }
                } catch (Throwable th) {
                    ConnRefl.once("conn: display info", th);
                }
            }
        }
    }
}
