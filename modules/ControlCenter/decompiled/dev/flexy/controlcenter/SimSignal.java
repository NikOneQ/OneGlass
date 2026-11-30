package dev.flexy.controlcenter;

import android.content.Context;
import android.telephony.ServiceState;
import android.telephony.SignalStrength;
import android.telephony.SubscriptionManager;
import android.telephony.TelephonyCallback;
import android.telephony.TelephonyManager;

/* loaded from: classes.dex */
final class SimSignal {
    private static TelephonyCallback cbA;
    private static TelephonyCallback cbB;
    private static boolean failed;
    private static TelephonyManager tmA;
    private static TelephonyManager tmB;
    private static final int INVALID = -1;
    private static volatile int subA = INVALID;
    private static volatile int subB = INVALID;
    private static volatile int levelA = INVALID;
    private static volatile int levelB = INVALID;
    private static volatile boolean serviceA = true;
    private static volatile boolean serviceB = true;

    private SimSignal() {
    }

    static void listen(Context context, int i, int i2) {
        if (i != subA || i2 != subB) {
            stop();
            subA = i;
            subB = i2;
            if (!failed && context != null) {
                try {
                    TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService(TelephonyManager.class);
                    if (SubscriptionManager.isValidSubscriptionId(i)) {
                        TelephonyManager createForSubscriptionId = telephonyManager.createForSubscriptionId(i);
                        Listener listener = new Listener(i);
                        createForSubscriptionId.registerTelephonyCallback(context.getMainExecutor(), listener);
                        tmA = createForSubscriptionId;
                        cbA = listener;
                    }
                    if (SubscriptionManager.isValidSubscriptionId(i2)) {
                        TelephonyManager createForSubscriptionId2 = telephonyManager.createForSubscriptionId(i2);
                        Listener listener2 = new Listener(i2);
                        createForSubscriptionId2.registerTelephonyCallback(context.getMainExecutor(), listener2);
                        tmB = createForSubscriptionId2;
                        cbB = listener2;
                    }
                } catch (Throwable th) {
                    failed = true;
                    stop();
                    XLog.e("sim signal callbacks", th);
                }
            }
        }
    }

    private static void stop() {
        try {
            if (tmA != null && cbA != null) {
                tmA.unregisterTelephonyCallback(cbA);
            }
        } catch (Throwable th) {
        }
        try {
            if (tmB != null && cbB != null) {
                tmB.unregisterTelephonyCallback(cbB);
            }
        } catch (Throwable th2) {
        }
        tmA = null;
        tmB = null;
        cbA = null;
        cbB = null;
        levelA = INVALID;
        levelB = INVALID;
        serviceA = true;
        serviceB = true;
    }

    static int level(int i) {
        return i == INVALID ? INVALID : i == subA ? levelA : i == subB ? levelB : INVALID;
    }

    static boolean inService(int i) {
        if (i == INVALID) {
            return true;
        }
        if (i == subA) {
            return serviceA;
        }
        if (i == subB) {
            return serviceB;
        }
        return true;
    }

    private static final class Listener extends TelephonyCallback implements TelephonyCallback.SignalStrengthsListener, TelephonyCallback.ServiceStateListener {
        private final int sub;

        Listener(int i) {
            this.sub = i;
        }

        @Override // android.telephony.TelephonyCallback.SignalStrengthsListener
        public void onSignalStrengthsChanged(SignalStrength signalStrength) {
            int i = 0;
            if (signalStrength != null) {
                try {
                    i = Math.max(0, Math.min(4, signalStrength.getLevel()));
                } catch (Throwable th) {
                    XLog.e("sim signal", th);
                    return;
                }
            }
            if (this.sub != SimSignal.subA || this.sub == SimSignal.INVALID) {
                if (this.sub == SimSignal.subB && this.sub != SimSignal.INVALID && i != SimSignal.levelB) {
                    int unused = SimSignal.levelB = i;
                    Controls.simSignalChanged(this.sub, i, SimSignal.serviceB);
                    return;
                }
                return;
            }
            if (i != SimSignal.levelA) {
                int unused2 = SimSignal.levelA = i;
                Controls.simSignalChanged(this.sub, i, SimSignal.serviceA);
            }
        }

        @Override // android.telephony.TelephonyCallback.ServiceStateListener
        public void onServiceStateChanged(ServiceState serviceState) {
            boolean z = false;
            if (serviceState != null) {
                try {
                    if (serviceState.getState() == 0) {
                        z = true;
                    }
                } catch (Throwable th) {
                    XLog.e("sim service state", th);
                    return;
                }
            }
            if (this.sub != SimSignal.subA || this.sub == SimSignal.INVALID) {
                if (this.sub == SimSignal.subB && this.sub != SimSignal.INVALID && z != SimSignal.serviceB) {
                    boolean unused = SimSignal.serviceB = z;
                    Controls.simSignalChanged(this.sub, Math.max(0, SimSignal.levelB), z);
                    return;
                }
                return;
            }
            if (z != SimSignal.serviceA) {
                boolean unused2 = SimSignal.serviceA = z;
                Controls.simSignalChanged(this.sub, Math.max(0, SimSignal.levelA), z);
            }
        }
    }
}
