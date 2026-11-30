package dev.flexy.controlcenter;

import android.util.Log;
import de.robv.android.xposed.XposedBridge;
import java.util.LinkedHashMap;
import java.util.Map;

/* loaded from: classes.dex */
final class XLog {
    static final boolean DEBUG = false;
    private static final int REMEMBERED = 256;
    private static final Map<String, Boolean> SEEN = new LinkedHashMap<String, Boolean>(64, 0.75f, true) { // from class: dev.flexy.controlcenter.XLog.1
        @Override // java.util.LinkedHashMap
        protected boolean removeEldestEntry(Map.Entry<String, Boolean> entry) {
            if (size() > XLog.REMEMBERED) {
                return true;
            }
            return XLog.DEBUG;
        }
    };
    private static final String TAG = "ControlCenter";

    private XLog() {
    }

    private static boolean first(String str) {
        boolean z;
        synchronized (SEEN) {
            z = SEEN.put(str, Boolean.TRUE) == null ? true : DEBUG;
        }
        return z;
    }

    static void i(String str) {
        if (first(str)) {
            write(str);
        }
    }

    static void debug(String str) {
    }

    static void e(String str, Throwable th) {
        String stackTraceString = Log.getStackTraceString(th);
        if (first(str + "\n" + stackTraceString)) {
            Log.e(TAG, str, th);
            try {
                XposedBridge.log("ControlCenter: " + str + ": " + stackTraceString);
            } catch (Throwable th2) {
            }
        }
    }

    private static void write(String str) {
        Log.i(TAG, str);
        try {
            XposedBridge.log("ControlCenter: " + str);
        } catch (Throwable th) {
        }
    }
}
