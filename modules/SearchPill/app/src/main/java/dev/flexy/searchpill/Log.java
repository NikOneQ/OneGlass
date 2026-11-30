package dev.flexy.searchpill;

import de.robv.android.xposed.XposedBridge;

final class Log {
    private static final String TAG = "SearchPill";

    private Log() {
    }

    static void i(String str) {
        android.util.Log.i(TAG, str);
        try {
            XposedBridge.log("SearchPill: " + str);
        } catch (Throwable th) {
        }
    }

    static void e(String str, Throwable th) {
        android.util.Log.e(TAG, str, th);
        try {
            XposedBridge.log("SearchPill: " + str + ": " + android.util.Log.getStackTraceString(th));
        } catch (Throwable th2) {
        }
    }
}
