package dev.flexy.controlcenter;

import android.graphics.Bitmap;
import de.robv.android.xposed.XposedBridge;
import dev.flexy.controlcenter.FocusModes;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final class FeatureFocus {
    private static final FocusModes.Mode[] CLUSTER = new FocusModes.Mode[3];
    private static int clusterN;
    private static FocusModes.Snapshot clusterOf;
    private static boolean onlyDnd;
    private static FocusModes.Snapshot onlyDndOf;

    private FeatureFocus() {
    }

    static void installHooks(ClassLoader classLoader) {
        SafeHook.Body body;
        try {
            Class<?> cls = Class.forName("com.android.systemui.statusbar.policy.ZenModeControllerImpl", false, classLoader);
            XposedBridge.hookAllMethods(cls, "fireConfigChanged", SafeHook.after("focus config", FeatureFocus$$Lambda$1.instance));
            body = FeatureFocus$$Lambda$2.instance;
            XposedBridge.hookAllMethods(cls, "updateZenMode", SafeHook.after("focus zen", body));
        } catch (Throwable th) {
            XLog.e("focus hooks", th);
        }
    }

    static void register() {
        try {
            FocusGlyphs.register();
        } catch (Throwable th) {
            XLog.e("focus glyphs", th);
        }
        try {
            FocusModes.install();
        } catch (Throwable th2) {
            XLog.e("focus install", th2);
        }
    }

    static boolean onlyDnd() {
        boolean z = false;
        FocusModes.Snapshot now = FocusModes.now();
        if (now != onlyDndOf) {
            FocusModes.Mode[] modeArr = now.modes;
            int length = modeArr.length;
            int i = 0;
            while (true) {
                if (i >= length) {
                    z = true;
                    break;
                }
                FocusModes.Mode mode = modeArr[i];
                if (mode != null && !mode.dnd) {
                    break;
                }
                i++;
            }
            onlyDnd = z;
            onlyDndOf = now;
        }
        return onlyDnd;
    }

    static int cluster(FocusModes.Mode[] modeArr) {
        int i;
        FocusModes.Snapshot now = FocusModes.now();
        if (now != clusterOf) {
            FocusModes.Mode[] modeArr2 = now.modes;
            int length = modeArr2.length;
            int i2 = 0;
            int i3 = 0;
            while (true) {
                if (i2 >= length) {
                    i = i3;
                    break;
                }
                FocusModes.Mode mode = modeArr2[i2];
                if (mode != null) {
                    i = i3 + 1;
                    CLUSTER[i3] = mode;
                    if (i == CLUSTER.length) {
                        break;
                    }
                    i3 = i;
                }
                i2++;
            }
            for (int i4 = i; i4 < CLUSTER.length; i4++) {
                CLUSTER[i4] = null;
            }
            clusterN = i;
            clusterOf = now;
        }
        int min = Math.min(clusterN, modeArr.length);
        System.arraycopy(CLUSTER, 0, modeArr, 0, min);
        return min;
    }

    static boolean isActive() {
        boolean z = false;
        FocusModes.Snapshot now = FocusModes.now();
        if (now.real) {
            return now.main != null;
        }
        if (Controls.now.focus || (now.main != null && now.main.routine)) {
            z = true;
        }
        return z;
    }

    static String pillTitle() {
        FocusModes.Mode main = main();
        return main != null ? main.name.isEmpty() ? Text.DND : main.name : isActive() ? Text.DND : Text.FOCUS;
    }

    static String pillSubtitle() {
        FocusModes.Mode main = main();
        if (main == null || main.until <= 0) {
            return null;
        }
        return main.activeText;
    }

    static String pillGlyph() {
        FocusModes.Mode main = main();
        return main != null ? main.glyph : "moon";
    }

    static Bitmap pillMask() {
        FocusModes.Mode main = main();
        if (main != null) {
            return main.mask;
        }
        return null;
    }

    static int accent() {
        FocusModes.Mode main = main();
        if (main != null) {
            return main.color;
        }
        return -10792971;
    }

    private static FocusModes.Mode main() {
        FocusModes.Snapshot now = FocusModes.now();
        if (now.main != null) {
            return now.main;
        }
        if (now.real || !Controls.now.focus || now.modes.length <= 0) {
            return null;
        }
        return now.modes[0];
    }

    static void onTap(CCView cCView, Module module, String str) {
        if ("disc".equals(str) || (module != null && module.w < 2 && module.h < 2)) {
            FocusModes.toggleLastUsed();
        } else {
            open(cCView, module);
        }
    }

    static void onLongPress(CCView cCView, Module module, String str) {
        open(cCView, module);
    }

    private static void open(CCView cCView, Module module) {
        if (!cCView.hasPanel()) {
            FocusModes.prepare();
            new FocusList().from(cCView, module).show(cCView);
        }
    }
}
