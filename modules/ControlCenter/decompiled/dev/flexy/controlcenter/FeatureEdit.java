package dev.flexy.controlcenter;

import android.content.Context;
import android.graphics.Canvas;
import android.view.MotionEvent;
import dev.flexy.controlcenter.Layout;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
final class FeatureEdit {
    private static boolean overlayFailed;
    private static boolean topFailed;
    private static boolean touchFailed;
    private static boolean underlayFailed;

    static final class T {
        static String ADD = null;
        static String ALL = null;
        static String NOTHING = null;
        static String SEARCH = null;
        static String SECTIONS = null;
        static String UNAVAILABLE;
        static final String SEC_CONNECTIVITY = "Подключения";
        static final String SEC_DISPLAY = "Экран";
        static final String SEC_SOUND = "Звук";
        static final String SEC_MEDIA = "Медиа";
        static final String SEC_CAMERA = "Камера";
        static final String SEC_CLOCK = "Часы";
        static final String SEC_UTILITIES = "Инструменты";
        static final String SEC_MODES = "Режимы";
        static final String SEC_ONEUI = "Быстрые настройки One UI";
        static final String SEC_OTHER = "Другие";
        private static final String[][] SEC_EN = {new String[]{SEC_CONNECTIVITY, "Connectivity"}, new String[]{SEC_DISPLAY, "Display"}, new String[]{SEC_SOUND, "Sound"}, new String[]{SEC_MEDIA, "Media"}, new String[]{SEC_CAMERA, "Camera"}, new String[]{SEC_CLOCK, "Clock"}, new String[]{SEC_UTILITIES, "Utilities"}, new String[]{SEC_MODES, "Modes"}, new String[]{SEC_ONEUI, "One UI Quick Settings"}, new String[]{SEC_OTHER, "Other"}, CtlText.SEC_ACCESSIBILITY, CtlText.SEC_SECURITY, CtlText.SEC_SAMSUNG, CtlText.SEC_APPS, CtlText.AMBIENT};

        static {
            load();
        }

        private T() {
        }

        static void load() {
            ADD = Lang.t("Добавить элемент", "Add a Control");
            SEARCH = Lang.t("Поиск элементов управления", "Search Controls");
            NOTHING = Lang.t("Ничего не найдено", "No Results");
            SECTIONS = Lang.t("Разделы", "Sections");
            ALL = Lang.t("Все элементы", "All Controls");
            UNAVAILABLE = Lang.t("Недоступно", "Unavailable");
        }

        static String sec(String str) {
            if (str != null && Lang.lang() != 1) {
                for (String[] strArr : SEC_EN) {
                    if (strArr[0].equals(str)) {
                        return Lang.t(strArr);
                    }
                }
                return str;
            }
            return str;
        }

        static String secKey(String str) {
            if (str == null) {
                return null;
            }
            for (String[] strArr : SEC_EN) {
                if (Lang.isAny(str, strArr)) {
                    return strArr[0];
                }
            }
            return str;
        }
    }

    private FeatureEdit() {
    }

    static void installHooks(ClassLoader classLoader) {
    }

    static void register() {
        try {
            registerTileKinds();
        } catch (Throwable th) {
            XLog.e("edit: tile kinds", th);
        }
        try {
            checkSaved();
        } catch (Throwable th2) {
            XLog.e("edit: saved layout", th2);
        }
    }

    private static void registerTileKinds() {
        Context context = Controls.context();
        if (context != null) {
            Iterator<List<Layout.Placement>> it = Layout.load(context).pages.iterator();
            while (it.hasNext()) {
                for (Layout.Placement placement : it.next()) {
                    if (EditTiles.isTileKind(placement.id)) {
                        EditTiles.ensureKind(EditTiles.specOf(placement.id));
                    }
                }
            }
        }
    }

    private static void checkSaved() {
        boolean repair;
        Context context = Controls.context();
        if (context != null) {
            Layout load = Layout.load(context);
            if (EditGrid.count(load) == 0) {
                XLog.i("edit: the saved layout has no control: iOS's default");
                load = Layout.defaults();
                repair = true;
            } else {
                repair = EditGrid.repair(load);
            }
            if (repair) {
                load.save(context);
            }
        }
    }

    static void onPlus(CCView cCView) {
        if (cCView != null) {
            try {
                if (!cCView.landscape()) {
                    EditMode.enter(cCView);
                }
            } catch (Throwable th) {
                XLog.e("edit: plus", th);
            }
        }
    }

    static boolean onLongPressEmpty(CCView cCView, float f, float f2) {
        try {
            if (cCView.landscape() || cCView.isEditing() || cCView.hasPanel()) {
                return false;
            }
            return EditMode.enter(cCView);
        } catch (Throwable th) {
            XLog.e("edit: hold", th);
            return false;
        }
    }

    static void onEmptyTap(CCView cCView, long j) {
        if (cCView != null) {
            try {
                if (!cCView.landscape()) {
                    EditMode.emptyTap(cCView, j);
                }
            } catch (Throwable th) {
                XLog.e("edit: empty tap", th);
            }
        }
    }

    static void onEditingChanged(CCView cCView, boolean z) {
        try {
            EditMode.changed(cCView, z);
        } catch (Throwable th) {
            XLog.e("edit: changed", th);
        }
    }

    static boolean onTouch(CCView cCView, MotionEvent motionEvent, float f, float f2) {
        boolean z = false;
        try {
            if (cCView.landscape()) {
                if (motionEvent.getActionMasked() == 3) {
                    EditMode.onTouch(cCView, motionEvent, f, f2);
                }
            } else {
                z = EditMode.onTouch(cCView, motionEvent, f, f2);
            }
        } catch (Throwable th) {
            if (!touchFailed) {
                touchFailed = true;
                XLog.e("edit: touch", th);
            }
        }
        return z;
    }

    static void drawUnderlay(Canvas canvas, CCView cCView, int i, float f) {
        try {
            if (!cCView.landscape()) {
                EditMode.drawUnderlay(canvas, cCView, i, f);
            }
        } catch (Throwable th) {
            if (!underlayFailed) {
                underlayFailed = true;
                XLog.e("edit: underlay", th);
            }
        }
    }

    static void drawOverlay(Canvas canvas, CCView cCView, int i, float f) {
        try {
            if (!cCView.landscape()) {
                EditMode.drawOverlay(canvas, cCView, i, f);
            }
        } catch (Throwable th) {
            if (!overlayFailed) {
                overlayFailed = true;
                XLog.e("edit: overlay", th);
            }
        }
    }

    static int extraPageSlots(CCView cCView) {
        return (cCView == null || !cCView.landscape()) ? 1 : 0;
    }

    static void drawOverlayTop(Canvas canvas, CCView cCView, float f) {
        try {
            if (!cCView.landscape()) {
                EditMode.drawOverlayTop(canvas, cCView, f);
            }
        } catch (Throwable th) {
            if (!topFailed) {
                topFailed = true;
                XLog.e("edit: overlay top", th);
            }
        }
    }
}
