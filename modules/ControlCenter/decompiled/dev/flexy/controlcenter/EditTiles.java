package dev.flexy.controlcenter;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.SystemClock;
import dev.flexy.controlcenter.CtlTiles;
import dev.flexy.controlcenter.FeatureEdit;
import dev.flexy.controlcenter.Layout;
import dev.flexy.controlcenter.Modules;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.function.Supplier;

/* loaded from: classes.dex */
final class EditTiles {
    private static final String CALLBACK = "com.android.systemui.plugins.qs.QSTile$Callback";
    private static final HashSet<String> LOGGED;
    private static final HashMap<String, Mirror> MIRRORS;
    private static final String NON_TOGGLE_85 = "custom(com.samsung.android.mdx/.windowslink.tileservice.SeYourPhoneTileService),custom(com.sec.android.app.camera/.service.QrTileService),custom(com.samsung.android.app.interpreter/.interpretation.view.InterpreterQuickTileService),custom(com.samsung.android.smartmirroring/.tile.SmartMirroringTile),custom(com.samsung.android.mydevice/.quicksettings.MyDeviceTileService),custom(com.sec.android.app.launcher/.search.SearchTileService),custom(com.google.android.googlequicksearchbox/com.google.android.apps.search.soundsearch.quicksettings.SoundSearchTileService),custom(com.samsung.android.app.notes/com.samsung.android.support.senl.nt.app.quicknote.QuickNoteTileService),ScreenCapture,DeviceControl,custom(com.android.settings/com.samsung.android.settings.bluetooth.audiobroadcast.SecAuracastTile),HearingAidSupport";
    static final String PREFIX = "tile:";
    private static final String PREFS = "controlcenter_tiles";
    private static volatile Field fIcon;
    private static volatile Field fLabel;
    private static volatile Field fSecondary;
    private static volatile Field fState;
    private static volatile Field fSupplier;
    private static boolean loggedProxy;
    private static boolean nonToggleLogged;
    private static SharedPreferences prefs;
    private static volatile Class<?> stateClass;
    private static final Kind UNKNOWN_SAMSUNG = new Kind(null, CtlText.SEC_SAMSUNG[0], -16742145, null, null, false, null);
    private static final Kind UNKNOWN_APP = new Kind(null, CtlText.SEC_APPS[0], -16742145, null, null, false, null);
    private static final HashMap<String, Kind> BY_CLASS = new HashMap<>();
    private static final HashMap<String, Kind> BY_PACKAGE = new HashMap<>();
    private static final HashMap<String, Kind> BY_COMPONENT = new HashMap<>();
    private static final HashMap<String, String> SPEC_CLASS = new HashMap<>();
    private static final HashMap<String, Kind> GUESSED = new HashMap<>();

    static final class Kind {
        final int accent;
        final String en;
        final String glyph;
        final String glyphOn;
        final String nativeKind;
        final boolean network;
        final String section;
        final String settings;
        final String[] titles;

        Kind(String str, String str2, int i, String str3, String str4, boolean z, String[] strArr) {
            this(str, str, str2, i, str3, str4, z, strArr);
        }

        Kind(String str, String str2, String str3, int i, String str4, String str5, boolean z, String[] strArr) {
            this.glyph = str;
            this.glyphOn = str2 == null ? str : str2;
            this.section = str3;
            this.accent = i;
            this.nativeKind = str4;
            this.settings = str5;
            this.network = z;
            this.titles = strArr;
            this.en = strArr != null ? CtlText.en(strArr) : null;
        }
    }

    static {
        try {
            CtlTiles.table();
        } catch (Throwable th) {
            XLog.e("tile table", th);
        }
        BY_PACKAGE.put("com.samsung.android.app.sharelive", new Kind("airdrop", "Подключения", -16742145, null, null, false, CtlText.T_QUICK_SHARE));
        BY_PACKAGE.put("com.samsung.android.smartmirroring", new Kind("mirroring", "Инструменты", -16742145, "mirroring", null, false, CtlText.T_SMART_VIEW));
        BY_PACKAGE.put("com.sec.android.app.camera", new Kind("qrcode", "Камера", -16742145, "scanner", null, false, CtlText.T_QR));
        MIRRORS = new HashMap<>();
        LOGGED = new HashSet<>();
    }

    static void kind(String str, String str2, String str3, int i, String str4, String str5, boolean z, String[] strArr) {
        BY_CLASS.put(str, new Kind(str2, str3, i, str4, str5, z, strArr));
    }

    static void kind2(String str, String str2, String str3, String str4, int i, String str5, String str6, boolean z, String[] strArr) {
        BY_CLASS.put(str, new Kind(str2, str3, str4, i, str5, str6, z, strArr));
    }

    static void kindComponent(String str, Kind kind) {
        BY_COMPONENT.put(str, kind);
    }

    static void kindPackage(String str, Kind kind) {
        BY_PACKAGE.put(str, kind);
    }

    static void specClass(String str, String str2) {
        SPEC_CLASS.put(str, str2);
    }

    static String classOf(Mirror mirror) {
        return mirror.cls != null ? mirror.cls : SPEC_CLASS.get(mirror.spec);
    }

    static Kind kindOf(String str, String str2) {
        String str3;
        ComponentName componentOf = componentOf(str);
        if (componentOf != null) {
            Kind kind = BY_COMPONENT.get(componentOf.getPackageName() + "/" + componentOf.getClassName());
            if (kind == null) {
                kind = BY_PACKAGE.get(componentOf.getPackageName());
            }
            if (kind != null) {
                return kind;
            }
            return CtlTiles.samsungApp(componentOf.getPackageName()) ? UNKNOWN_SAMSUNG : UNKNOWN_APP;
        }
        Kind kind2 = str2 != null ? BY_CLASS.get(str2) : null;
        Kind kind3 = (kind2 != null || (str3 = SPEC_CLASS.get(str)) == null) ? kind2 : BY_CLASS.get(str3);
        if (kind3 == null) {
            if (str2 == null) {
                str2 = str;
            }
            String guessSection = CtlTiles.guessSection(str2);
            Kind kind4 = GUESSED.get(guessSection);
            if (kind4 == null) {
                Kind kind5 = new Kind(null, guessSection, -16742145, null, null, false, null);
                GUESSED.put(guessSection, kind5);
                return kind5;
            }
            return kind4;
        }
        return kind3;
    }

    static final class Mirror {
        String cls;
        final ComponentName component;
        Object icon;
        Drawable iconDrawable;
        int iconVersion;
        float[] ink;
        private Kind kind;
        private String kindCls;
        String label;
        private Object proxy;
        String secondary;
        private long seenAt;
        final String spec;
        int state = -1;
        boolean toggle = true;
        int inkVersion = -1;
        private WeakReference<Object> attached = new WeakReference<>(null);
        private int seenOpen = -1;
        final Runnable refresh = EditTiles$Mirror$$Lambda$1.lambdaFactory$(this);

        Mirror(String str) {
            this.spec = str;
            this.component = EditTiles.componentOf(str);
        }

        static /* synthetic */ void lambda$new$0(Mirror mirror) {
            try {
                EditTiles.refreshNow(mirror);
            } catch (Throwable th) {
                EditTiles.once("tile refresh", th);
            }
        }

        Kind kind() {
            Kind kind = this.kind;
            if (kind == null || (this.cls != null && !this.cls.equals(this.kindCls))) {
                Kind kindOf = EditTiles.kindOf(this.spec, this.cls);
                this.kind = kindOf;
                this.kindCls = this.cls;
                return kindOf;
            }
            return kind;
        }

        String glyph() {
            return on() ? glyphOn() : glyphOff();
        }

        String glyphOff() {
            return kind().glyph;
        }

        String glyphOn() {
            Kind kind = kind();
            if (kind.glyph == null) {
                return null;
            }
            return kind.glyphOn;
        }

        boolean on() {
            return this.state == 2 && this.toggle;
        }

        String title() {
            Kind kind = kind();
            return (this.label == null || this.label.isEmpty()) ? kind.titles != null ? CtlText.t(kind.titles) : this.component != null ? this.component.getShortClassName() : this.spec : (kind.titles == null || !Lang.differsFromSystem()) ? this.label : CtlText.t(kind.titles);
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public String stateText() {
            if (this.secondary != null && !this.secondary.isEmpty() && (!this.toggle || this.state == 0 || !Lang.differsFromSystem())) {
                return this.secondary;
            }
            if (this.state == 0) {
                return FeatureEdit.T.UNAVAILABLE;
            }
            if (this.toggle) {
                return Text.onOff(this.state == 2);
            }
            return "";
        }
    }

    private EditTiles() {
    }

    static boolean isTileKind(String str) {
        return str != null && str.startsWith(PREFIX);
    }

    static String specOf(String str) {
        return str.substring(PREFIX.length());
    }

    static ComponentName componentOf(String str) {
        try {
            if (str.startsWith("custom(") && str.endsWith(")")) {
                return ComponentName.unflattenFromString(str.substring(7, str.length() - 1));
            }
        } catch (Throwable th) {
        }
        return null;
    }

    static Mirror mirror(String str) {
        Mirror mirror = MIRRORS.get(str);
        if (mirror == null) {
            mirror = new Mirror(str);
            MIRRORS.put(str, mirror);
            loadCached(mirror);
        }
        attach(mirror, false);
        return mirror;
    }

    static Object tile(Mirror mirror) {
        attach(mirror, true);
        return mirror.attached.get();
    }

    private static boolean nonToggle8(String str) {
        if (!nonToggleLogged) {
            nonToggleLogged = true;
            XLog.i("tiles: One UI 8.0 path (no QSTile.isNonToggleTile): One UI 8.5's list of tiles that open rather than switch");
        }
        return (str == null || str.isEmpty() || !NON_TOGGLE_85.contains(str)) ? false : true;
    }

    private static void attach(Mirror mirror, boolean z) {
        Object call;
        Object tile = Sys.tile(mirror.spec);
        Object request = (tile == null && z) ? CtlTiles.request(mirror.spec) : tile;
        if (request == null) {
            if (mirror.attached.get() != null) {
                detach(mirror);
                return;
            }
            return;
        }
        if (request != mirror.attached.get()) {
            detach(mirror);
            mirror.attached = new WeakReference(request);
            mirror.cls = request.getClass().getSimpleName();
            try {
                Object invoke = request.getClass().getMethod("isNonToggleTile", new Class[0]).invoke(request, new Object[0]);
                if (invoke instanceof Boolean) {
                    mirror.toggle = !((Boolean) invoke).booleanValue();
                }
            } catch (NoSuchMethodException e) {
                Object obj = Sys.get(request, "mTileSpec");
                mirror.toggle = !nonToggle8(obj instanceof String ? (String) obj : mirror.spec);
            } catch (Throwable th) {
            }
            if (mirror.label == null && (call = Sys.call(request, "getTileLabel", new Object[0])) != null && call.toString().length() > 0) {
                mirror.label = call.toString();
            }
            try {
                Object call2 = Sys.call(request, "getState", new Object[0]);
                if (call2 != null) {
                    apply(mirror, read(call2));
                }
            } catch (Throwable th2) {
                once("tile state", th2);
            }
            try {
                ClassLoader classLoader = Sys.classLoader();
                if (classLoader == null) {
                    classLoader = request.getClass().getClassLoader();
                }
                Class<?> cls = Class.forName(CALLBACK, false, classLoader);
                mirror.proxy = Proxy.newProxyInstance(cls.getClassLoader(), new Class[]{cls}, new Callback(mirror));
                Sys.call(request, "addCallback", mirror.proxy);
            } catch (Throwable th3) {
                if (!loggedProxy) {
                    loggedProxy = true;
                    XLog.e("tile callback: refreshed on open only", th3);
                }
            }
            saveCached(mirror);
        }
    }

    static boolean attached(String str) {
        Mirror mirror = MIRRORS.get(str);
        return (mirror == null || mirror.proxy == null || mirror.attached.get() == null) ? false : true;
    }

    private static void detach(Mirror mirror) {
        Object obj = mirror.attached.get();
        Object obj2 = mirror.proxy;
        mirror.attached = new WeakReference(null);
        mirror.proxy = null;
        if (obj != null && obj2 != null) {
            try {
                Sys.call(obj, "removeCallback", obj2);
            } catch (Throwable th) {
                once("tile callback off", th);
            }
        }
    }

    static void prune(Layout layout) {
        try {
            if (!MIRRORS.isEmpty() && layout != null) {
                HashSet hashSet = new HashSet();
                Iterator<List<Layout.Placement>> it = layout.pages.iterator();
                while (it.hasNext()) {
                    for (Layout.Placement placement : it.next()) {
                        if (isTileKind(placement.id)) {
                            hashSet.add(specOf(placement.id));
                        }
                    }
                }
                hashSet.addAll(CtlControls.backingSpecs(layout));
                for (Mirror mirror : MIRRORS.values()) {
                    if (!hashSet.contains(mirror.spec) && mirror.proxy != null) {
                        detach(mirror);
                    }
                }
                for (String str : CtlTiles.held()) {
                    if (!hashSet.contains(str) && !FocusRoutines.holds(str)) {
                        CtlTiles.release(str);
                    }
                }
            }
        } catch (Throwable th) {
            XLog.e("tile prune", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Callback implements InvocationHandler {
        private final Mirror m;

        Callback(Mirror mirror) {
            this.m = mirror;
        }

        @Override // java.lang.reflect.InvocationHandler
        public Object invoke(Object obj, Method method, Object[] objArr) {
            try {
                String name = method.getName();
                if ("onStateChanged".equals(name)) {
                    if (objArr != null && objArr.length > 0 && objArr[0] != null) {
                        Snapshot read = EditTiles.read(objArr[0]);
                        Handler handler = Controls.handler();
                        if (handler != null) {
                            handler.post(EditTiles$Callback$$Lambda$1.lambdaFactory$(this, read));
                        }
                    }
                    return null;
                }
                if ("equals".equals(name)) {
                    return Boolean.valueOf(objArr != null && objArr.length == 1 && obj == objArr[0]);
                }
                return "hashCode".equals(name) ? Integer.valueOf(System.identityHashCode(obj)) : "toString".equals(name) ? "ControlCenterTile(" + this.m.spec + ")" : EditTiles.zero(method.getReturnType());
            } catch (Throwable th) {
                return EditTiles.zero(method.getReturnType());
            }
        }

        static /* synthetic */ void lambda$invoke$0(Callback callback, Snapshot snapshot) {
            try {
                EditTiles.apply(callback.m, snapshot);
            } catch (Throwable th) {
                EditTiles.once("tile state", th);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void once(String str, Throwable th) {
        synchronized (LOGGED) {
            if (LOGGED.add(str)) {
                XLog.e(str, th);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object zero(Class<?> cls) {
        if (cls == Boolean.TYPE) {
            return Boolean.FALSE;
        }
        if (cls == Integer.TYPE) {
            return 0;
        }
        if (cls == Long.TYPE) {
            return 0L;
        }
        if (cls == Float.TYPE) {
            return Float.valueOf(0.0f);
        }
        if (cls == Double.TYPE) {
            return Double.valueOf(0.0d);
        }
        if (cls == Short.TYPE) {
            return (short) 0;
        }
        if (cls == Byte.TYPE) {
            return (byte) 0;
        }
        return cls == Character.TYPE ? (char) 0 : null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Snapshot {
        Object icon;
        Object iconSupplier;
        String label;
        String secondary;
        int state;

        private Snapshot() {
            this.state = -1;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Snapshot read(Object obj) {
        Snapshot snapshot = new Snapshot();
        Class<?> cls = obj.getClass();
        if (stateClass == null || !stateClass.isAssignableFrom(cls)) {
            while (cls.getSuperclass() != null && !cls.getName().endsWith("QSTile$State")) {
                cls = cls.getSuperclass();
            }
            fState = field(cls, "state");
            fLabel = field(cls, "label");
            fSecondary = field(cls, "secondaryLabel");
            fIcon = field(cls, "icon");
            fSupplier = field(cls, "iconSupplier");
            stateClass = cls;
        }
        try {
            if (fState != null) {
                snapshot.state = fState.getInt(obj);
            }
            Object obj2 = fLabel != null ? fLabel.get(obj) : null;
            Object obj3 = fSecondary != null ? fSecondary.get(obj) : null;
            snapshot.label = obj2 != null ? obj2.toString() : null;
            snapshot.secondary = obj3 != null ? obj3.toString() : null;
            snapshot.icon = fIcon != null ? fIcon.get(obj) : null;
            snapshot.iconSupplier = fSupplier != null ? fSupplier.get(obj) : null;
        } catch (Throwable th) {
        }
        return snapshot;
    }

    private static Field field(Class<?> cls, String str) {
        try {
            Field declaredField = cls.getDeclaredField(str);
            declaredField.setAccessible(true);
            return declaredField;
        } catch (Throwable th) {
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:46:0x009a  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static void apply(Mirror mirror, Snapshot snapshot) {
        Drawable drawable;
        Object call;
        boolean z = (snapshot.state == mirror.state && eq(snapshot.label, mirror.label) && eq(snapshot.secondary, mirror.secondary)) ? false : true;
        mirror.state = snapshot.state;
        mirror.secondary = snapshot.secondary;
        boolean z2 = (snapshot.label == null || snapshot.label.isEmpty() || snapshot.label.equals(mirror.label)) ? false : true;
        if (snapshot.label != null && !snapshot.label.isEmpty()) {
            mirror.label = snapshot.label;
        }
        Object obj = snapshot.icon;
        if (obj == null && (snapshot.iconSupplier instanceof Supplier)) {
            try {
                obj = ((Supplier) snapshot.iconSupplier).get();
            } catch (Throwable th) {
            }
        }
        if (obj != null && obj != mirror.icon && !sameIcon(obj, mirror.icon)) {
            mirror.icon = obj;
            try {
                Object obj2 = mirror.attached.get();
                Object obj3 = obj2 != null ? Sys.get(obj2, "mContext") : null;
                call = Sys.call(obj, "getDrawable", obj3 instanceof Context ? (Context) obj3 : Controls.context());
            } catch (Throwable th2) {
                once("tile icon", th2);
            }
            if (call instanceof Drawable) {
                drawable = (Drawable) call;
                if (drawable != null) {
                    mirror.iconDrawable = drawable;
                    mirror.iconVersion++;
                    z = true;
                }
            }
            drawable = null;
            if (drawable != null) {
            }
        }
        if (z2) {
            saveCached(mirror);
        }
        if (z) {
            ControlCenter.refreshAll();
        }
    }

    private static boolean sameIcon(Object obj, Object obj2) {
        if (obj == null || obj2 == null) {
            return false;
        }
        try {
            if (obj.getClass() == obj2.getClass()) {
                return obj.equals(obj2);
            }
            return false;
        } catch (Throwable th) {
            return false;
        }
    }

    private static boolean eq(String str, String str2) {
        return str == null ? str2 == null : str.equals(str2);
    }

    static void refreshSoon(Mirror mirror) {
        Handler handler;
        long uptimeMillis = SystemClock.uptimeMillis();
        int openCount = Features.openCount();
        boolean z = openCount != mirror.seenOpen || uptimeMillis - mirror.seenAt > 1000;
        mirror.seenAt = uptimeMillis;
        mirror.seenOpen = openCount;
        if (z && (handler = Controls.handler()) != null) {
            handler.post(mirror.refresh);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void refreshNow(Mirror mirror) {
        Handler handler;
        if (mirror.attached.get() == null && CCView.inMotion() && Sys.tile(mirror.spec) == null && CtlTiles.cached(mirror.spec) == null && (handler = Controls.handler()) != null) {
            handler.removeCallbacks(mirror.refresh);
            handler.postDelayed(mirror.refresh, 200L);
        } else {
            Object tile = tile(mirror);
            if (tile != null) {
                Sys.call(tile, "refreshState", new Object[0]);
            }
        }
    }

    static void warm(Mirror mirror) {
        Handler handler;
        if (mirror != null && mirror.attached.get() == null && (handler = Controls.handler()) != null) {
            handler.removeCallbacks(mirror.refresh);
            handler.post(mirror.refresh);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void click(CCView cCView, Mirror mirror) {
        if ("ScreenCapture".equals(mirror.spec) || "ScreenCaptureTile".equals(mirror.cls)) {
            ShotGate.fromControl();
            return;
        }
        if (TileDirect.click(mirror)) {
            if (cCView != null) {
                cCView.invalidate();
            }
        } else {
            clickTile(mirror, 0);
            if (cCView != null) {
                cCView.invalidate();
            }
        }
    }

    private static void clickTile(Mirror mirror, int i) {
        boolean z = Sys.tile(mirror.spec) != null;
        Object tile = tile(mirror);
        Kind kind = mirror.kind();
        if (tile == null) {
            Handler handler = Controls.handler();
            if (i < 3 && handler != null) {
                handler.postDelayed(EditTiles$$Lambda$1.lambdaFactory$(mirror, i), 250 + (500 * i));
                return;
            } else {
                TileDirect.path(mirror.spec, "no tile could be made: fallback (app or settings)");
                fallback(mirror, kind);
                return;
            }
        }
        Runnable lambdaFactory$ = EditTiles$$Lambda$2.lambdaFactory$(tile, mirror, z ? "One UI's tile click" : "One UI's tile click (tile made through SecQSTileInstanceManager)", kind);
        if (!kind.network) {
            lambdaFactory$.run();
        } else {
            Launch.secured(lambdaFactory$);
        }
    }

    static /* synthetic */ void lambda$clickTile$0(Mirror mirror, int i) {
        try {
            clickTile(mirror, i + 1);
        } catch (Throwable th) {
            once("tile click retry", th);
        }
    }

    static /* synthetic */ void lambda$clickTile$1(Object obj, Mirror mirror, String str, Kind kind) {
        Sys.call(obj, "refreshState", new Object[0]);
        if (TileDirect.clickObject(obj)) {
            TileDirect.path(mirror.spec, str);
        } else if (Sys.clickTile(mirror.spec)) {
            TileDirect.path(mirror.spec, "One UI's tile click (by spec)");
        } else {
            TileDirect.path(mirror.spec, "tile click failed: fallback (app or settings)");
            fallback(mirror, kind);
        }
        refreshSoonAfterClick(mirror);
    }

    private static void refreshSoonAfterClick(Mirror mirror) {
        Handler handler = Controls.handler();
        if (handler != null) {
            handler.postDelayed(mirror.refresh, 350L);
        }
    }

    private static void fallback(Mirror mirror, Kind kind) {
        if (mirror.component == null || !Launch.clickTile(mirror.component.getPackageName(), mirror.component.getClassName())) {
            if (kind.settings != null) {
                Launch.settings(kind.settings);
            } else if (mirror.component != null) {
                Launch.open(mirror.component.getPackageName());
            } else {
                XLog.i("tile " + mirror.spec + ": not in One UI's panel, nothing to open");
            }
        }
    }

    static void longPress(CCView cCView, Module module, Mirror mirror) {
        String glyph = mirror.glyph();
        if (mirror.toggle && glyph != null && cCView != null) {
            Kind kind = mirror.kind();
            new ToggleCard().from(cCView, module).title(mirror.title()).glyphs(mirror.glyphOff(), mirror.glyphOn()).state(EditTiles$$Lambda$3.lambdaFactory$(mirror)).stateText(EditTiles$$Lambda$4.lambdaFactory$(mirror)).accent(kind.accent == -16777216 ? -10792971 : kind.accent, false).onToggle(EditTiles$$Lambda$5.lambdaFactory$(cCView, mirror)).settings(Text.SETTINGS, EditTiles$$Lambda$6.lambdaFactory$(mirror)).show(cCView);
        } else {
            openSettings(mirror);
        }
    }

    static /* synthetic */ boolean lambda$longPress$2(Mirror mirror) {
        return mirror.state == 2;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void openSettings(Mirror mirror) {
        Object tile = tile(mirror);
        Object call = tile != null ? Sys.call(tile, "getLongClickIntent", new Object[0]) : null;
        if (!(call instanceof Intent) || !Launch.start((Intent) call)) {
            if (tile != null && Sys.longClickTile(mirror.spec)) {
                Launch.collapse();
            } else {
                fallback(mirror, mirror.kind());
            }
        }
    }

    static Modules.Info ensureKind(String str) {
        Mirror mirror = mirror(str);
        String str2 = PREFIX + str;
        Modules.Info info = Modules.info(str2);
        String title = mirror.title();
        if (info == null || !info.title.equals(title)) {
            String glyphOn = mirror.glyphOn();
            if (glyphOn == null) {
                glyphOn = "circle.fill";
            }
            info = new Modules.Info(str2, title, glyphOn, Modules.S1x1, mirror.kind().section, (String) null);
            Modules.register(info, EditTiles$$Lambda$7.lambdaFactory$(str));
        }
        return info;
    }

    static /* synthetic */ Module lambda$ensureKind$6(String str, Modules.Info info) {
        return new EditTileModule(info, mirror(str));
    }

    static List<Mirror> offered() {
        Comparator comparator;
        ArrayList arrayList = new ArrayList();
        LinkedHashSet linkedHashSet = new LinkedHashSet(Sys.tileSpecs());
        try {
            linkedHashSet.addAll(CtlTiles.stockSpecs());
            linkedHashSet.addAll(CtlTiles.customSpecs());
        } catch (Throwable th) {
            XLog.e("tiles: stock and apps", th);
        }
        Iterator it = linkedHashSet.iterator();
        while (it.hasNext()) {
            String str = (String) it.next();
            if (str != null) {
                try {
                    if (!str.isEmpty()) {
                        Mirror mirror = MIRRORS.get(str);
                        Kind kindOf = kindOf(str, mirror != null ? mirror.cls : null);
                        if (kindOf.nativeKind == null || Modules.info(kindOf.nativeKind) == null) {
                            if (!CtlTiles.hidden(str)) {
                                Mirror mirror2 = mirror(str);
                                if (mirror2.component == null) {
                                    Object tile = tile(mirror2);
                                    if (tile != null && CtlTiles.available(tile)) {
                                    }
                                } else if (Sys.tile(str) == null) {
                                    CtlTiles.Custom custom = CtlTiles.custom(str);
                                    if (custom != null) {
                                        if ((mirror2.label == null || mirror2.label.isEmpty()) && custom.label != null) {
                                            mirror2.label = custom.label;
                                        }
                                        if (mirror2.iconDrawable == null && custom.icon != null) {
                                            mirror2.iconDrawable = custom.icon;
                                            mirror2.iconVersion++;
                                        }
                                    }
                                }
                                Kind kind = mirror2.kind();
                                if (kind.nativeKind == null || Modules.info(kind.nativeKind) == null) {
                                    ensureKind(str);
                                    arrayList.add(mirror2);
                                }
                            }
                        }
                    }
                } catch (Throwable th2) {
                    XLog.e("tile " + str, th2);
                }
            }
        }
        comparator = EditTiles$$Lambda$8.instance;
        Collections.sort(arrayList, comparator);
        return arrayList;
    }

    static /* synthetic */ int lambda$offered$7(Mirror mirror, Mirror mirror2) {
        return mirror.title().compareToIgnoreCase(mirror2.title());
    }

    private static SharedPreferences prefs() {
        Context context;
        if (prefs != null) {
            return prefs;
        }
        try {
            context = Controls.context();
        } catch (Throwable th) {
            XLog.e("tile prefs", th);
        }
        if (context == null) {
            return null;
        }
        if (context.getApplicationContext() != null) {
            context = context.getApplicationContext();
        }
        prefs = context.createDeviceProtectedStorageContext().getSharedPreferences(PREFS, 0);
        return prefs;
    }

    private static void loadCached(Mirror mirror) {
        try {
            SharedPreferences prefs2 = prefs();
            String string = prefs2 != null ? prefs2.getString(mirror.spec, null) : null;
            if (string != null) {
                int indexOf = string.indexOf(1);
                String substring = indexOf >= 0 ? string.substring(0, indexOf) : string;
                String substring2 = indexOf >= 0 ? string.substring(indexOf + 1) : null;
                if (mirror.label == null && !substring.isEmpty()) {
                    mirror.label = substring;
                }
                if (mirror.cls != null || substring2 == null || substring2.isEmpty()) {
                    return;
                }
                mirror.cls = substring2;
            }
        } catch (Throwable th) {
            XLog.e("tile cache", th);
        }
    }

    private static void saveCached(Mirror mirror) {
        try {
            SharedPreferences prefs2 = prefs();
            if (prefs2 != null) {
                String str = (mirror.label != null ? mirror.label : "") + (char) 1 + (mirror.cls != null ? mirror.cls : "");
                if (!str.equals(prefs2.getString(mirror.spec, null))) {
                    prefs2.edit().putString(mirror.spec, str).apply();
                }
            }
        } catch (Throwable th) {
            XLog.e("tile cache", th);
        }
    }
}
