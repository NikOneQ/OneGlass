package dev.flexy.controlcenter;

import de.robv.android.xposed.XposedBridge;
import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final class FeatureConnectivity {
    private FeatureConnectivity() {
    }

    static void installHooks(ClassLoader classLoader) {
        try {
            XposedBridge.hookAllConstructors(Class.forName("com.android.systemui.statusbar.policy.SBluetoothControllerImpl", false, classLoader), SafeHook.after("conn: bluetooth controller", FeatureConnectivity$$Lambda$1.instance));
        } catch (Throwable th) {
            ConnRefl.once("conn: no SBluetoothControllerImpl", th);
        }
    }

    static void register() {
        Fn.Factory factory;
        try {
            Modules.Info info = Modules.info("connectivity");
            if (info != null) {
                factory = FeatureConnectivity$$Lambda$2.instance;
                Modules.register(info, factory);
            }
        } catch (Throwable th) {
            XLog.e("conn: register kind", th);
        }
        try {
            ConnMenus.registerGlyphs();
        } catch (Throwable th2) {
            XLog.e("conn: glyphs", th2);
        }
        try {
            Controls.listen(ConnState.LISTENER);
        } catch (Throwable th3) {
            XLog.e("conn: listen", th3);
        }
    }

    static /* synthetic */ Module lambda$register$1(Modules.Info info) {
        return new ConnPageModule(info);
    }

    static void onShown(boolean z) {
        if (z) {
            try {
                ConnState.changed();
            } catch (Throwable th) {
                ConnRefl.once("conn: shown", th);
            }
        }
    }

    static boolean quickShareOn() {
        try {
            return ConnState.quickShareOn();
        } catch (Throwable th) {
            return false;
        }
    }

    static String status(String str) {
        try {
            return ConnState.status(str);
        } catch (Throwable th) {
            ConnRefl.once("conn: status", th);
            return null;
        }
    }

    static Boolean available(String str) {
        try {
            return ConnState.available(str);
        } catch (Throwable th) {
            return null;
        }
    }

    static void onTap(CCView cCView, Module module, String str) {
        if (str != null) {
            try {
                switch (str) {
                    case "share":
                        ConnState.toggleQuickShare();
                        break;
                    case "hotspot":
                        ConnState.toggleHotspot();
                        break;
                    case "vpn":
                        ConnState.toggleVpn();
                        break;
                    case "nfc":
                        ConnState.toggleNfc();
                        break;
                }
            } catch (Throwable th) {
                XLog.e("conn: tap " + str, th);
            }
        }
    }

    static void onLongPress(CCView cCView, Module module, String str) {
        try {
            if ((module instanceof ConnectivityModule) && ((ConnectivityModule) module).list()) {
                ConnMenu forPart = ConnMenus.forPart(str);
                if (forPart != null) {
                    forPart.fromPart(cCView, module, str).show(cCView);
                }
            } else {
                ConnExpanded.open(cCView, module);
            }
        } catch (Throwable th) {
            XLog.e("conn: hold " + str, th);
        }
    }
}
