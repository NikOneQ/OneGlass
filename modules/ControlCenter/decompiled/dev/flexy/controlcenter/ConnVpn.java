package dev.flexy.controlcenter;

import android.content.Context;
import android.content.pm.PackageManager;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkRequest;
import android.os.Handler;
import java.lang.reflect.Method;
import java.util.HashSet;
import java.util.Set;

/* loaded from: classes.dex */
final class ConnVpn {
    private static final Runnable REPOLL;
    private static final Set<Network> UP = new HashSet();
    private static boolean configMissing;
    private static Method getConfig;
    private static Method getLegacy;
    private static boolean installed;
    private static String labelPkg;
    private static String labelText;
    private static volatile String name;

    static {
        Runnable runnable;
        runnable = ConnVpn$$Lambda$3.instance;
        REPOLL = runnable;
    }

    static /* synthetic */ void lambda$static$0() {
        try {
            pollAndPost();
        } catch (Throwable th) {
            ConnRefl.once("conn: vpn repoll", th);
        }
    }

    private ConnVpn() {
    }

    static void install(Context context) {
        if (!installed && context != null) {
            installed = true;
            try {
                ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService(ConnectivityManager.class);
                NetworkRequest.Builder removeCapability = new NetworkRequest.Builder().addTransportType(4).removeCapability(15).removeCapability(13).removeCapability(14);
                allUids(removeCapability);
                connectivityManager.registerNetworkCallback(removeCapability.build(), new ConnectivityManager.NetworkCallback() { // from class: dev.flexy.controlcenter.ConnVpn.1
                    @Override // android.net.ConnectivityManager.NetworkCallback
                    public void onAvailable(Network network) {
                        try {
                            ConnVpn.UP.add(network);
                            ConnVpn.changed();
                        } catch (Throwable th) {
                            ConnRefl.once("conn: vpn available", th);
                        }
                    }

                    @Override // android.net.ConnectivityManager.NetworkCallback
                    public void onLost(Network network) {
                        try {
                            ConnVpn.UP.remove(network);
                            ConnVpn.changed();
                        } catch (Throwable th) {
                            ConnRefl.once("conn: vpn lost", th);
                        }
                    }
                }, Controls.background());
            } catch (Throwable th) {
                XLog.e("vpn callback", th);
            }
        }
    }

    private static void allUids(NetworkRequest.Builder builder) {
        try {
            NetworkRequest.Builder.class.getMethod("setIncludeOtherUidNetworks", Boolean.TYPE).invoke(builder, true);
        } catch (Throwable th) {
            try {
                NetworkRequest.Builder.class.getMethod("setUids", Set.class).invoke(builder, null);
            } catch (Throwable th2) {
                ConnRefl.once("conn: vpn request for every uid", th2);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void changed() {
        pollAndPost();
        Handler background = Controls.background();
        if (background != null) {
            background.removeCallbacks(REPOLL);
            background.postDelayed(REPOLL, 1000L);
        }
    }

    private static void pollAndPost() {
        Handler handler;
        boolean poll = poll();
        if (poll != Controls.vpn && (handler = Controls.handler()) != null) {
            handler.post(ConnVpn$$Lambda$1.lambdaFactory$(poll));
        }
    }

    static /* synthetic */ void lambda$pollAndPost$1(boolean z) {
        try {
            Controls.vpnChanged(z);
        } catch (Throwable th) {
            ConnRefl.once("conn: vpn publish", th);
        }
    }

    static boolean poll() {
        String str;
        boolean z;
        Context context = Controls.context();
        Object config = config(context);
        if (config != null) {
            String str2 = str(Sys.get(config, "user"));
            str = str(Sys.get(config, "session"));
            if (Boolean.TRUE.equals(Sys.get(config, "legacy")) || "[Legacy VPN]".equals(str2)) {
                z = legacyConnected(context);
            } else {
                String label = label(context, str2);
                if (label == null) {
                    z = true;
                } else {
                    str = label;
                    z = true;
                }
            }
        } else {
            str = null;
            z = false;
        }
        boolean z2 = z || !UP.isEmpty();
        String str3 = z2 ? str : null;
        if (!eq(str3, name)) {
            name = str3;
            Handler handler = Controls.handler();
            if (handler != null) {
                handler.post(ConnVpn$$Lambda$2.instance);
            }
        }
        return z2;
    }

    static /* synthetic */ void lambda$poll$2() {
        try {
            ConnState.changedNow();
        } catch (Throwable th) {
            ConnRefl.once("conn: vpn name", th);
        }
    }

    static String name() {
        return name;
    }

    private static Object config(Context context) {
        if (configMissing || context == null) {
            return null;
        }
        try {
            Object systemService = context.getSystemService("vpn_management");
            if (systemService == null) {
                return null;
            }
            if (getConfig == null) {
                getConfig = systemService.getClass().getMethod("getVpnConfig", Integer.TYPE);
            }
            return getConfig.invoke(systemService, Integer.valueOf(ConnState.currentUser()));
        } catch (NoSuchMethodException e) {
            configMissing = true;
            ConnRefl.once("conn: no VpnManager.getVpnConfig", e);
            return null;
        } catch (Throwable th) {
            ConnRefl.once("conn: vpn config", th);
            return null;
        }
    }

    private static boolean legacyConnected(Context context) {
        boolean z;
        try {
            Object systemService = context.getSystemService("vpn_management");
            if (systemService == null) {
                return false;
            }
            if (getLegacy == null) {
                getLegacy = systemService.getClass().getMethod("getLegacyVpnInfo", Integer.TYPE);
            }
            Object obj = Sys.get(getLegacy.invoke(systemService, Integer.valueOf(ConnState.currentUser())), "state");
            if (obj instanceof Integer) {
                if (((Integer) obj).intValue() == 3) {
                    z = true;
                    return z;
                }
            }
            z = false;
            return z;
        } catch (Throwable th) {
            ConnRefl.once("conn: legacy vpn info", th);
            return true;
        }
    }

    private static String label(Context context, String str) {
        String str2 = null;
        if (str == null || str.isEmpty()) {
            return null;
        }
        if (str.equals(labelPkg)) {
            return labelText;
        }
        try {
            PackageManager packageManager = context.getPackageManager();
            CharSequence applicationLabel = packageManager.getApplicationLabel(packageManager.getApplicationInfo(str, 0));
            if (applicationLabel != null && applicationLabel.toString().trim().length() > 0) {
                str2 = applicationLabel.toString().trim();
            }
        } catch (Throwable th) {
        }
        labelPkg = str;
        labelText = str2;
        return str2;
    }

    private static String str(Object obj) {
        if (!(obj instanceof String)) {
            return null;
        }
        String trim = ((String) obj).trim();
        if (trim.isEmpty()) {
            return null;
        }
        return trim;
    }

    private static boolean eq(String str, String str2) {
        return str == null ? str2 == null : str.equals(str2);
    }
}
