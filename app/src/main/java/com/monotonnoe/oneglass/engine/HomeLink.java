package com.monotonnoe.oneglass.engine;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;

import de.robv.android.xposed.XposedBridge;

/**
 * One UI Home's side of the iPhone status bar on the Home screen ({@link HomeStatusBar}, in
 * System UI): whether the Home screen is up, that is One UI Home's Launcher activity resumed.
 * It pauses as an app opens (the status bar then goes back to One UI's place) and resumes when
 * the Home screen is back. With "always" the status bar stays at the iPhone's place: shown
 * whatever is up. Sent to System UI when it changes, and when System UI asks (it has just
 * started).
 */
final class HomeLink {
    static final String ACTION_HOME = "com.monotonnoe.oneglass.engine.HOME";
    static final String ACTION_HOME_REQUEST = "com.monotonnoe.oneglass.engine.HOME_REQUEST";
    static final String EXTRA_SHOWN = "shown";
    /** One UI Home's Home screen activity (LauncherActivity is an alias of it). */
    private static final String HOME_ACTIVITY = "com.sec.android.app.launcher.Launcher";

    private static Context app;
    private static boolean resumed;
    private static Boolean sent;

    private HomeLink() {
    }

    static void install(Context context) {
        if (app != null) return;
        app = context;
        context.registerReceiver(new BroadcastReceiver() {
            @Override
            public void onReceive(Context c, Intent intent) {
                sent = null;
                send();
            }
        }, new IntentFilter(ACTION_HOME_REQUEST), Context.RECEIVER_EXPORTED);
        XposedBridge.hookAllMethods(Activity.class, "onResume",
                SafeHook.after("home resumed", p -> {
                    if (isHome(p.thisObject)) {
                        resumed = true;
                        send();
                    }
                }));
        XposedBridge.hookAllMethods(Activity.class, "onPause",
                SafeHook.after("home paused", p -> {
                    if (isHome(p.thisObject)) {
                        resumed = false;
                        send();
                    }
                }));
        XLog.i("home link installed");
    }

    private static boolean isHome(Object activity) {
        return activity != null && HOME_ACTIVITY.equals(activity.getClass().getName());
    }

    /** The status bar should take the iPhone's place (always, or the Home screen is up). */
    static void send() {
        Context c = app;
        if (c == null) return;
        boolean shown = Config.iosStatusBarAlways || (resumed && Config.iosStatusBar);
        if (sent != null && sent == shown) return;
        sent = shown;
        try {
            c.sendBroadcast(new Intent(ACTION_HOME).setPackage(LockScreenDiag.SYSTEMUI)
                    .putExtra(EXTRA_SHOWN, shown));
        } catch (Throwable t) {
            XLog.e("home link", t);
        }
    }
}
