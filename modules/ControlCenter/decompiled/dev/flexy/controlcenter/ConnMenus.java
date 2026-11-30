package dev.flexy.controlcenter;

import dev.flexy.controlcenter.ConnBluetooth;
import dev.flexy.controlcenter.ConnMenu;
import dev.flexy.controlcenter.ConnState;
import dev.flexy.controlcenter.ConnWifi;
import dev.flexy.controlcenter.Controls;
import dev.flexy.controlcenter.Fn;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
final class ConnMenus {
    private static final int LIST_MAX = 64;
    private static final float LIST_WIDTH = 253.0f;

    private ConnMenus() {
    }

    static void registerGlyphs() {
        glyph("conn.lock", "lock", "lock.fill", 1049505);
        glyph("conn.wifi", "wifi", null, 0);
        glyph("conn.headphones", "headphones", "headphones", 1049672);
        glyph("conn.watch", "watch", "applewatch", 1050596);
        glyph("conn.car", "car", "car.fill", 1050201);
        glyph("conn.laptop", "laptop", "laptopcomputer", 1050587);
        glyph("conn.phone", "phone", "iphone", 1050588);
        glyph("conn.tv", "tv", "tv", 1049522);
        glyph("conn.speaker", "speaker.device", "hifispeaker.fill", 1050447);
        glyph("conn.keyboard", "bluetooth", "keyboard", 1049075);
        glyph("conn.mouse", "bluetooth", "computermouse.fill", 1052324);
    }

    private static void glyph(String str, String str2, String str3, int i) {
        try {
            GlyphData.alias(str, str2);
            if (str3 != null) {
                Symbols.add(str, str3, i);
            }
        } catch (Throwable th) {
            ConnRefl.once("conn: glyph " + str, th);
        }
    }

    static ConnMenu forPart(String str) {
        if (str == null) {
            return null;
        }
        switch (str) {
            case "wifi":
                return wifi();
            case "bluetooth":
                return bluetooth();
            case "cellular":
                return cellular();
            case "hotspot":
                return hotspot();
            case "vpn":
                return vpn();
            case "nfc":
                return nfc();
            case "share":
                return quickShare();
            case "airplane":
                return airplane();
            default:
                return null;
        }
    }

    static ConnMenu wifi() {
        ConnMenu.Model model;
        Runnable runnable;
        Runnable runnable2;
        model = ConnMenus$$Lambda$1.instance;
        ConnMenu devices = new ConnMenu(model).width(LIST_WIDTH).devices();
        runnable = ConnMenus$$Lambda$2.instance;
        ConnMenu onOpen = devices.onOpen(runnable);
        runnable2 = ConnMenus$$Lambda$3.instance;
        return onOpen.onDismiss(runnable2);
    }

    static /* synthetic */ boolean lambda$wifi$0() {
        return Controls.now.wifi;
    }

    static /* synthetic */ void lambda$wifi$5(ConnMenu connMenu) {
        Fn.Bool bool;
        Runnable runnable;
        Runnable runnable2;
        String str;
        String str2 = Text.WIFI;
        bool = ConnMenus$$Lambda$40.instance;
        runnable = ConnMenus$$Lambda$41.instance;
        connMenu.header("wifi", str2, bool, runnable);
        if (Controls.now.wifi) {
            List<ConnWifi.Net> list = ConnWifi.nets;
            int i = 0;
            for (ConnWifi.Net net : list) {
                if (i >= LIST_MAX) {
                    break;
                }
                ConnMenu.Row item = connMenu.item(null, net.title, null);
                item.action = ConnMenus$$Lambda$42.lambdaFactory$(net, connMenu);
                item.stays = true;
                item.oneLine = true;
                item.checkLeft = true;
                item.checked = net.state == 2;
                if (net.state == 1) {
                    str = ConnText.CONNECTING;
                } else {
                    str = net.state == 2 ? ConnText.CONNECTED : Text.NOT_CONNECTED;
                }
                item.subtitle = str;
                item.wifiLevel = Math.max(0, net.level);
                item.lock = net.secured;
                i++;
            }
            if (list.isEmpty()) {
                connMenu.info(null, ConnWifi.waiting ? ConnText.SEARCHING : ConnText.NO_NETWORKS);
            }
        } else {
            connMenu.info(null, ConnText.WIFI_OFF);
        }
        connMenu.separator();
        String str3 = ConnText.WIFI_SETTINGS;
        runnable2 = ConnMenus$$Lambda$43.instance;
        connMenu.item(null, str3, runnable2);
    }

    static /* synthetic */ void lambda$wifi$2() {
        boolean z = !Controls.now.wifi;
        if (z) {
            ConnWifi.wifiTurnedOn();
        }
        Launch.secured(ConnMenus$$Lambda$44.lambdaFactory$(z));
    }

    static /* synthetic */ void lambda$wifi$3(ConnWifi.Net net, ConnMenu connMenu) {
        if (!ConnWifi.join(net)) {
            connMenu.dismiss();
        }
    }

    static /* synthetic */ void lambda$wifi$4() {
        ConnState.openSettings("android.settings.WIFI_SETTINGS");
    }

    static ConnMenu bluetooth() {
        ConnMenu.Model model;
        Runnable runnable;
        Runnable runnable2;
        model = ConnMenus$$Lambda$4.instance;
        ConnMenu devices = new ConnMenu(model).width(LIST_WIDTH).devices();
        runnable = ConnMenus$$Lambda$5.instance;
        ConnMenu onOpen = devices.onOpen(runnable);
        runnable2 = ConnMenus$$Lambda$6.instance;
        return onOpen.onDismiss(runnable2);
    }

    static /* synthetic */ void lambda$bluetooth$13(ConnMenu connMenu) {
        Fn.Bool bool;
        Runnable runnable;
        Runnable runnable2;
        String str;
        String str2 = Text.BLUETOOTH;
        bool = ConnMenus$$Lambda$35.instance;
        runnable = ConnMenus$$Lambda$36.instance;
        connMenu.header("bluetooth", str2, bool, runnable);
        if (Controls.now.bluetooth) {
            List<ConnBluetooth.Dev> list = ConnBluetooth.devs;
            int i = 0;
            Iterator<ConnBluetooth.Dev> it = list.iterator();
            while (true) {
                int i2 = i;
                if (!it.hasNext()) {
                    break;
                }
                ConnBluetooth.Dev next = it.next();
                if (i2 >= LIST_MAX) {
                    break;
                }
                ConnMenu.Row item = connMenu.item(null, next.name, ConnMenus$$Lambda$37.lambdaFactory$(next));
                item.stays = true;
                item.oneLine = true;
                item.checkRight = true;
                item.checked = next.connected;
                item.trailText = (!next.connected || next.battery < 0) ? null : next.battery + "%";
                if (next.connecting) {
                    str = ConnText.CONNECTING;
                } else {
                    str = next.connected ? ConnText.CONNECTED : Text.NOT_CONNECTED;
                }
                item.subtitle = str;
                i = i2 + 1;
            }
            if (list.isEmpty()) {
                connMenu.info(null, ConnBluetooth.loaded ? ConnText.NO_DEVICES : ConnText.LOADING);
            }
        } else {
            connMenu.info(null, ConnText.BT_OFF);
        }
        connMenu.separator();
        String str3 = ConnText.BT_SETTINGS;
        runnable2 = ConnMenus$$Lambda$38.instance;
        connMenu.item(null, str3, runnable2);
    }

    static /* synthetic */ boolean lambda$bluetooth$8() {
        return Controls.now.bluetooth;
    }

    static /* synthetic */ void lambda$bluetooth$10() {
        Launch.secured(ConnMenus$$Lambda$39.lambdaFactory$(!Controls.now.bluetooth));
    }

    static /* synthetic */ void lambda$bluetooth$12() {
        ConnState.openSettings("android.settings.BLUETOOTH_SETTINGS");
    }

    static ConnMenu cellular() {
        ConnMenu.Model model;
        model = ConnMenus$$Lambda$7.instance;
        return new ConnMenu(model);
    }

    static /* synthetic */ void lambda$cellular$21(ConnMenu connMenu) {
        Fn.Bool bool;
        Runnable runnable;
        Runnable runnable2;
        Controls.State state = Controls.now;
        boolean available = ConnectivityModule.available("cellular");
        String str = Text.MOBILE_DATA;
        bool = ConnMenus$$Lambda$30.instance;
        runnable = ConnMenus$$Lambda$31.instance;
        connMenu.header("cellular", str, bool, runnable).enabled = available;
        List<ConnState.Sim> list = ConnState.sims;
        if (list.size() >= 2) {
            for (ConnState.Sim sim : list) {
                ConnMenu.Row item = connMenu.item(null, sim.name, ConnMenus$$Lambda$32.lambdaFactory$(sim));
                item.checkLeft = true;
                item.checked = sim.subId == ConnState.dataSubId;
                item.subtitle = (sim.carrier == null || sim.carrier.equals(sim.name)) ? null : sim.carrier;
                item.enabled = !state.airplane;
                item.stays = true;
            }
        } else if (state.hasSim) {
            String label = (!state.data || state.airplane) ? null : ConnTelephony.label();
            if (state.carrier != null) {
                label = label != null ? state.carrier + " " + label : state.carrier;
            }
            if (label != null) {
                connMenu.info(null, label);
            }
        } else {
            connMenu.info(null, ConnText.NO_SIM);
        }
        connMenu.separator();
        String str2 = ConnText.DATA_OPTIONS;
        runnable2 = ConnMenus$$Lambda$33.instance;
        connMenu.item(null, str2, runnable2);
    }

    static /* synthetic */ boolean lambda$cellular$16() {
        return Controls.now.data && Controls.now.hasSim && !Controls.now.airplane;
    }

    static /* synthetic */ void lambda$cellular$18() {
        if (ConnectivityModule.available("cellular")) {
            Launch.secured(ConnMenus$$Lambda$34.lambdaFactory$(!Controls.now.data));
        }
    }

    static /* synthetic */ void lambda$cellular$19(ConnState.Sim sim) {
        ConnState.setDataSim(sim.subId);
    }

    static /* synthetic */ void lambda$cellular$20() {
        ConnState.openSettings("android.settings.DATA_USAGE_SETTINGS", "android.settings.DATA_ROAMING_SETTINGS", "android.settings.WIRELESS_SETTINGS");
    }

    static ConnMenu hotspot() {
        ConnMenu.Model model;
        Runnable runnable;
        model = ConnMenus$$Lambda$8.instance;
        ConnMenu connMenu = new ConnMenu(model);
        runnable = ConnMenus$$Lambda$9.instance;
        return connMenu.onOpen(runnable);
    }

    static /* synthetic */ boolean lambda$hotspot$22() {
        return Controls.now.hotspot;
    }

    static /* synthetic */ void lambda$hotspot$25(ConnMenu connMenu) {
        Fn.Bool bool;
        Runnable runnable;
        Runnable runnable2;
        String str = Text.HOTSPOT;
        bool = ConnMenus$$Lambda$27.instance;
        runnable = ConnMenus$$Lambda$28.instance;
        connMenu.header("hotspot", str, bool, runnable).enabled = ConnectivityModule.available("hotspot") || Controls.now.hotspot;
        if (Controls.now.hotspot) {
            int i = ConnState.hotspotClients;
            connMenu.info(null, i > 0 ? ConnText.connections(i) : ConnText.NO_CLIENTS);
        }
        connMenu.separator();
        String str2 = ConnText.HOTSPOT_SETTINGS;
        runnable2 = ConnMenus$$Lambda$29.instance;
        connMenu.item(null, str2, runnable2);
    }

    static /* synthetic */ void lambda$hotspot$24() {
        ConnState.openSettings("android.settings.WIFI_AP_SETTINGS", "android.settings.TETHER_SETTINGS", "android.settings.WIRELESS_SETTINGS");
    }

    static ConnMenu vpn() {
        ConnMenu.Model model;
        model = ConnMenus$$Lambda$10.instance;
        return new ConnMenu(model);
    }

    static /* synthetic */ boolean lambda$vpn$27() {
        return Controls.now.vpn;
    }

    static /* synthetic */ void lambda$vpn$30(ConnMenu connMenu) {
        Fn.Bool bool;
        Runnable runnable;
        Runnable runnable2;
        String str = Text.VPN;
        bool = ConnMenus$$Lambda$24.instance;
        runnable = ConnMenus$$Lambda$25.instance;
        connMenu.header("vpn", str, bool, runnable).enabled = Controls.now.vpn;
        connMenu.info(null, ConnectivityModule.status("vpn"));
        connMenu.separator();
        String str2 = ConnText.VPN_SETTINGS;
        runnable2 = ConnMenus$$Lambda$26.instance;
        connMenu.item(null, str2, runnable2);
    }

    static /* synthetic */ void lambda$vpn$29() {
        ConnState.openSettings("android.settings.VPN_SETTINGS");
    }

    static ConnMenu nfc() {
        ConnMenu.Model model;
        model = ConnMenus$$Lambda$11.instance;
        return new ConnMenu(model);
    }

    static /* synthetic */ boolean lambda$nfc$31() {
        return Controls.now.nfc;
    }

    static /* synthetic */ void lambda$nfc$34(ConnMenu connMenu) {
        Fn.Bool bool;
        Runnable runnable;
        Runnable runnable2;
        String str = Text.NFC;
        bool = ConnMenus$$Lambda$21.instance;
        runnable = ConnMenus$$Lambda$22.instance;
        connMenu.header("nfc", str, bool, runnable).enabled = Controls.now.nfcPresent;
        if (!Controls.now.nfcPresent) {
            connMenu.info(null, ConnText.UNAVAILABLE);
        }
        connMenu.separator();
        String str2 = ConnText.NFC_SETTINGS;
        runnable2 = ConnMenus$$Lambda$23.instance;
        connMenu.item(null, str2, runnable2);
    }

    static /* synthetic */ void lambda$nfc$33() {
        ConnState.openSettings("android.settings.NFC_SETTINGS", "android.settings.WIRELESS_SETTINGS");
    }

    static ConnMenu airplane() {
        ConnMenu.Model model;
        model = ConnMenus$$Lambda$12.instance;
        return new ConnMenu(model);
    }

    static /* synthetic */ boolean lambda$airplane$35() {
        return Controls.now.airplane;
    }

    static /* synthetic */ void lambda$airplane$39(ConnMenu connMenu) {
        Fn.Bool bool;
        Runnable runnable;
        Runnable runnable2;
        String str = Text.AIRPLANE;
        bool = ConnMenus$$Lambda$17.instance;
        runnable = ConnMenus$$Lambda$18.instance;
        connMenu.header("airplane", str, bool, runnable);
        connMenu.separator();
        String str2 = ConnText.CONN_SETTINGS;
        runnable2 = ConnMenus$$Lambda$19.instance;
        connMenu.item(null, str2, runnable2);
    }

    static /* synthetic */ void lambda$airplane$37() {
        Launch.secured(ConnMenus$$Lambda$20.lambdaFactory$(!Controls.now.airplane));
    }

    static /* synthetic */ void lambda$airplane$38() {
        ConnState.openSettings("android.settings.WIRELESS_SETTINGS");
    }

    static ConnMenu quickShare() {
        ConnMenu.Model model;
        model = ConnMenus$$Lambda$13.instance;
        return new ConnMenu(model).onOpen(ConnMenus$$Lambda$14.instance);
    }

    static /* synthetic */ void lambda$quickShare$41(ConnMenu connMenu) {
        Runnable runnable;
        connMenu.header("airdrop", Text.QUICK_SHARE, null, null);
        level(connMenu, ConnText.QS_NOBODY, 0);
        level(connMenu, ConnText.QS_CONTACTS, 1);
        level(connMenu, ConnText.QS_EVERYONE, 2);
        connMenu.separator();
        String str = ConnText.QS_SETTINGS;
        runnable = ConnMenus$$Lambda$16.instance;
        connMenu.item(null, str, runnable);
    }

    static /* synthetic */ void lambda$quickShare$42() {
        ConnState.changed();
        ConnState.probeQuickShareSettings();
    }

    private static void level(ConnMenu connMenu, String str, int i) {
        ConnMenu.Row item = connMenu.item(null, str, ConnMenus$$Lambda$15.lambdaFactory$(i));
        item.checkLeft = true;
        item.checked = ConnState.qsLevel == i;
    }
}
