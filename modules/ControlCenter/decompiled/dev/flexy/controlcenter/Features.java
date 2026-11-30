package dev.flexy.controlcenter;

import java.util.HashSet;
import java.util.Set;

/* loaded from: classes.dex */
final class Features {
    private static final Set<String> FAILED = new HashSet();
    private static int opened;

    private Features() {
    }

    static int openCount() {
        return opened;
    }

    static void onShown(boolean z) {
        if (z) {
            opened++;
        }
        if (z) {
            try {
                Lang.checkSystem();
            } catch (Throwable th) {
                failed("Lang checkSystem", th);
            }
        }
        try {
            FeatureConnectivity.onShown(z);
        } catch (Throwable th2) {
            failed("FeatureConnectivity onShown", th2);
        }
        try {
            CtlTiles.onShown(z);
        } catch (Throwable th3) {
            failed("CtlTiles onShown", th3);
        }
        try {
            FocusRoutines.onShown(z);
        } catch (Throwable th4) {
            failed("FocusRoutines onShown", th4);
        }
    }

    static void failed(String str, Throwable th) {
        synchronized (FAILED) {
            if (FAILED.add(str)) {
                XLog.e(str, th);
            }
        }
    }

    static void installHooks(ClassLoader classLoader) {
        try {
            FeatureConnectivity.installHooks(classLoader);
        } catch (Throwable th) {
            XLog.e("FeatureConnectivity hooks", th);
        }
        try {
            FeatureMedia.installHooks(classLoader);
        } catch (Throwable th2) {
            XLog.e("FeatureMedia hooks", th2);
        }
        try {
            FeatureDisplaySound.installHooks(classLoader);
        } catch (Throwable th3) {
            XLog.e("FeatureDisplaySound hooks", th3);
        }
        try {
            FeatureFocus.installHooks(classLoader);
        } catch (Throwable th4) {
            XLog.e("FeatureFocus hooks", th4);
        }
        try {
            FeatureLaunchers.installHooks(classLoader);
        } catch (Throwable th5) {
            XLog.e("FeatureLaunchers hooks", th5);
        }
        try {
            FeatureEdit.installHooks(classLoader);
        } catch (Throwable th6) {
            XLog.e("FeatureEdit hooks", th6);
        }
        try {
            CtlControls.installHooks(classLoader);
        } catch (Throwable th7) {
            XLog.e("CtlControls hooks", th7);
        }
    }

    static void register() {
        try {
            FeatureConnectivity.register();
        } catch (Throwable th) {
            XLog.e("FeatureConnectivity register", th);
        }
        try {
            FeatureMedia.register();
        } catch (Throwable th2) {
            XLog.e("FeatureMedia register", th2);
        }
        try {
            FeatureDisplaySound.register();
        } catch (Throwable th3) {
            XLog.e("FeatureDisplaySound register", th3);
        }
        try {
            FeatureFocus.register();
        } catch (Throwable th4) {
            XLog.e("FeatureFocus register", th4);
        }
        try {
            FeatureLaunchers.register();
        } catch (Throwable th5) {
            XLog.e("FeatureLaunchers register", th5);
        }
        try {
            CtlControls.register();
        } catch (Throwable th6) {
            XLog.e("CtlControls register", th6);
        }
        try {
            FeatureEdit.register();
        } catch (Throwable th7) {
            XLog.e("FeatureEdit register", th7);
        }
    }
}
