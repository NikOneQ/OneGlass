package dev.flexy.controlcenter;

import android.content.Context;
import android.telephony.ServiceState;
import android.telephony.SignalStrength;
import android.telephony.TelephonyCallback;
import android.telephony.TelephonyManager;

/* loaded from: classes.dex */
final class Signal {
    private static TelephonyCallback callback;
    private static TelephonyManager tm;

    private Signal() {
    }

    static void listen(Context context, TelephonyManager telephonyManager) {
        try {
            if (tm != null && callback != null) {
                tm.unregisterTelephonyCallback(callback);
            }
        } catch (Throwable th) {
        }
        tm = null;
        callback = null;
        Listener listener = new Listener();
        telephonyManager.registerTelephonyCallback(context.getMainExecutor(), listener);
        tm = telephonyManager;
        callback = listener;
    }

    private static final class Listener extends TelephonyCallback implements TelephonyCallback.SignalStrengthsListener, TelephonyCallback.ServiceStateListener {
        private Listener() {
        }

        @Override // android.telephony.TelephonyCallback.SignalStrengthsListener
        public void onSignalStrengthsChanged(SignalStrength signalStrength) {
            int level;
            if (signalStrength == null) {
                level = 0;
            } else {
                try {
                    level = signalStrength.getLevel();
                } catch (Throwable th) {
                    XLog.e("signal", th);
                    return;
                }
            }
            if (level != Controls.cellLevel) {
                Controls.cellLevel = level;
                Controls.signalChanged();
            }
        }

        /* JADX WARN: Removed duplicated region for block: B:12:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:5:0x000d A[Catch: Throwable -> 0x0015, TRY_LEAVE, TryCatch #0 {Throwable -> 0x0015, blocks: (B:14:0x0002, B:3:0x0009, B:5:0x000d), top: B:13:0x0002 }] */
        @Override // android.telephony.TelephonyCallback.ServiceStateListener
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public void onServiceStateChanged(ServiceState serviceState) {
            boolean z;
            if (serviceState != null) {
                try {
                    if (serviceState.getState() == 0) {
                        z = true;
                        if (z == Controls.inService) {
                            Controls.inService = z;
                            Controls.signalChanged();
                            return;
                        }
                        return;
                    }
                } catch (Throwable th) {
                    XLog.e("service state", th);
                    return;
                }
            }
            z = false;
            if (z == Controls.inService) {
            }
        }
    }
}
