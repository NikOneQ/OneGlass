package dev.flexy.controlcenter;

import android.app.ActivityManager;
import android.app.AutomaticZenRule;
import android.app.KeyguardManager;
import android.app.NotificationManager;
import android.content.ComponentName;
import android.content.ContentResolver;
import android.content.ContentUris;
import android.content.Context;
import android.content.Intent;
import android.database.ContentObserver;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Handler;
import android.os.Process;
import android.os.UserHandle;
import android.provider.CalendarContract;
import android.provider.Settings;
import android.service.notification.Condition;
import android.text.format.DateFormat;
import dev.flexy.controlcenter.Controls;
import java.lang.reflect.Method;
import java.text.Normalizer;
import java.time.Instant;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;

/* loaded from: classes.dex */
final class FocusModes {
    static final int K_CALENDAR = 11;
    static final int K_DND = 0;
    static final int K_MANAGED = 12;
    static final int K_OTHER = 13;
    static final int K_PERSONAL = 3;
    static final int K_SCHEDULE = 10;
    private static final String REASON = "ControlCenter";
    private static final int TYPE_BEDTIME = 3;
    private static Object descriptions;
    private static boolean descriptionsTried;
    private static volatile Event event;
    private static volatile int gen;
    private static Method getModes;
    private static boolean installed;
    private static String lastLogged;
    private static volatile boolean lastManualChecked;
    private static Object ownBackend;
    private static boolean ownBackendTried;
    private static boolean picked;
    private static int version;
    private static final String[] DND_ABOUT = {"Выключить все уведомления", "Silence all notifications"};
    private static final String[] GLYPH = {"moon", "bed", "focus.work", "person", "car", "focus.run", "focus.mindfulness", "focus.gamecontroller", "focus.book", "focus.theater", "focus.clock", "focus.calendar", "lock", "focus.other"};
    private static final int[] COLOR = {-10792971, -10792971, -16727088, -5287202, -16742145, -13318311, -13586233, -10987818, -27392, -92099, -8553729, -50384, -7434605, -16742145};
    private static final String[][] ABOUT = {DND_ABOUT, new String[]{"Отдохните и выспитесь", "Wind down and sleep"}, new String[]{"Доведите дело до конца", "Get things done"}, new String[]{"Отложите рабочие задачи и сосредоточьтесь на себе", "Set aside work and focus on yourself"}, new String[]{"Сосредоточьтесь на дороге", "Focus on the road"}, new String[]{"Сосредоточьтесь на тренировке", "Focus on your workout"}, new String[]{"Отдохните и расслабьтесь", "Rest and unwind"}, new String[]{"Ничто не отвлекает от игры", "Nothing interrupts your game"}, new String[]{"Погрузитесь в чтение", "Get lost in a book"}, new String[]{"Тишина во время просмотра", "Quiet while you watch"}, null, null, null, null};
    private static Snapshot snap = new Snapshot(new Mode[]{plainDnd(false, 0)}, false);
    private static final HashMap<String, Long> ON_SINCE = new HashMap<>();
    private static final AtomicBoolean QUEUED = new AtomicBoolean();
    private static final AtomicInteger PENDING = new AtomicInteger();
    private static volatile boolean secure = true;
    private static int askedFor = -1;
    private static volatile boolean h24 = true;
    private static final Set<String> LOGGED = new HashSet();
    private static final Runnable READ = FocusModes$$Lambda$11.instance;
    private static final String[] MODE_OWNERS = {"com.samsung.android.app.routines", "com.samsung.android.forest", "com.google.android.apps.wellbeing"};
    static final int K_SLEEP = 1;
    static final int K_FITNESS = 5;
    static final int K_WORK = 2;
    static final int K_DRIVING = 4;
    static final int K_MINDFUL = 6;
    static final int K_GAMING = 7;
    static final int K_READING = 8;
    static final int K_THEATER = 9;
    private static final int[] NAME_KINDS = {3, K_SLEEP, K_FITNESS, K_WORK, K_DRIVING, K_MINDFUL, K_GAMING, K_READING, K_THEATER};
    private static final String[][] NAME_WORDS = {new String[]{"personal", "family", "личн*", "персональн*", "семь*", "семейн*", "особист*", "personnel*", "persönlich*", "personale", "pessoal", "osobist*", "kişisel", "persoonlijk*", "privat*", "familia", "família", "pribadi", "keluarga", "~شخصي", "~عائل", "~个人", "~개인"}, new String[]{"sleep*", "bedtime", "bed", "night*", "сон", "сна", "спать", "ночь", "ночн*", "sommeil", "dormir", "coucher", "schlaf*", "nachtruhe", "sueño", "sonno", "dormire", "sono", "sen", "spanie", "uyku*", "slaap*", "sömn", "tidur", "~نوم", "~睡眠", "~수면", "~就寝"}, new String[]{"exercis*", "workout*", "fitness", "sport*", "gym", "run", "runn*", "training*", "упражн*", "спорт*", "трениров*", "фитнес*", "бег*", "вправ*", "тренуван*", "exercice*", "entraînement*", "übung*", "ejercicio*", "deporte*", "entrenamiento*", "esercizi*", "allenamento*", "exercício*", "treino*", "ćwiczeni*", "trening*", "egzersiz*", "spor", "antrenman*", "oefening*", "träning*", "olahraga", "latihan", "kebugaran", "~رياض", "~تمرين", "~تمارين", "~运动", "~健身", "~운동", "~エクササイズ"}, new String[]{"work", "working", "workday", "office*", "работ*", "офис*", "робот*", "офіс*", "travail*", "bureau", "arbeit*", "büro", "trabajo*", "oficina", "lavoro", "ufficio", "trabalho", "escritório", "praca", "pracy", "biuro", "çalışma*", "ofis", "werk", "kantoor", "arbete", "kerja", "bekerja", "pekerjaan", "kantor", "~عمل", "~工作", "~업무", "~仕事"}, new String[]{"driv*", "car", "vehicle", "вожд*", "авто", "автомоб*", "машин*", "дорог*", "рулем*", "руль", "водінн*", "кермо*", "conduite", "conduire", "voiture", "fahr*", "autofahr*", "auto", "conducción", "conducir", "coche", "guida", "guidare", "condução", "dirigir", "jazda", "samochód*", "prowadzeni*", "sürüş", "araba", "rijden", "bilkörning", "mengemudi", "berkendara", "menyetir", "mobil", "~قيادة", "~سيارة", "~驾驶", "~駕駛", "~운전", "~運転"}, new String[]{"relax*", "mindful*", "meditat*", "calm", "yoga", "отдых*", "релакс*", "расслаб*", "медит*", "осознан*", "йог*", "відпочин*", "détente", "repos", "méditation", "entspann*", "relaj*", "descanso", "rilass*", "relaxar", "relaks*", "odpoczyn*", "rahatla*", "dinlen*", "ontspan*", "avkoppling", "santai", "bersantai", "meditasi", "~استرخاء", "~تأمل", "~放松", "~휴식", "~リラックス"}, new String[]{"game*", "gaming", "gamer*", "игр*", "ігр*", "гра", "jeu", "jeux", "spiel*", "juego*", "jugar", "gioc*", "jogo*", "jogar", "gra", "gry", "gier", "oyun*", "spel", "permainan", "gim", "~ألعاب", "~لعب", "~游戏", "~遊戲", "~게임", "~ゲーム"}, new String[]{"read", "reading", "book*", "чтени*", "книг*", "читат*", "читанн*", "lecture", "livre*", "lire", "lesen", "buch", "bücher", "lektüre", "lectura", "leer", "libro*", "lettura", "leggere", "leitura", "ler", "livro*", "czytani*", "książk*", "okuma", "kitap*", "lezen", "läsning", "membaca", "baca", "buku", "~قراءة", "~كتاب", "~阅读", "~閱讀", "~독서", "~読書"}, new String[]{"theat*", "theatr*", "movie*", "cinema*", "film*", "театр*", "кино*", "фильм*", "кіно*", "фільм*", "théâtre", "cinéma", "kino*", "teatro*", "cine", "película*", "teatr*", "tiyatro*", "sinema*", "bioscoop", "teater", "bioskop", "~مسرح", "~سينما", "~أفلام", "~剧院", "~影院", "~劇院", "~극장", "~映画", "~シアター"}};

    static String on() {
        return Text.ON;
    }

    static final class Mode {
        boolean active;
        Uri conditionId;
        boolean dnd;
        String id;
        boolean implicit;
        long lastUsed;
        Bitmap mask;
        String owner;
        boolean routine;
        boolean selfActive;
        String sysName;
        boolean template;
        Mode[] twins;
        long until;
        Object zen;
        String name = "";
        String about = "";
        String activeText = FocusModes.on();
        String glyph = "moon";
        int color = -10792971;
        int kind = FocusModes.K_OTHER;
        boolean manual = true;
        boolean filters = true;
        int ruleType = -1;

        Mode() {
        }

        Mode copy() {
            Mode mode = new Mode();
            mode.id = this.id;
            mode.zen = this.zen;
            mode.conditionId = this.conditionId;
            mode.name = this.name;
            mode.about = this.about;
            mode.activeText = this.activeText;
            mode.glyph = this.glyph;
            mode.color = this.color;
            mode.kind = this.kind;
            mode.dnd = this.dnd;
            mode.active = this.active;
            mode.manual = this.manual;
            mode.until = this.until;
            mode.lastUsed = this.lastUsed;
            mode.filters = this.filters;
            mode.routine = this.routine;
            mode.template = this.template;
            mode.mask = this.mask;
            mode.owner = this.owner;
            mode.sysName = this.sysName;
            mode.ruleType = this.ruleType;
            mode.implicit = this.implicit;
            mode.twins = this.twins;
            mode.selfActive = this.selfActive;
            return mode;
        }

        boolean twinOn() {
            if (this.twins == null) {
                return false;
            }
            Mode[] modeArr = this.twins;
            int length = modeArr.length;
            for (int i = FocusModes.K_DND; i < length; i += FocusModes.K_SLEEP) {
                Mode mode = modeArr[i];
                if (mode != null && mode.active) {
                    return true;
                }
            }
            return false;
        }

        private boolean sameTwins(Mode mode) {
            if (this.twins == null || mode.twins == null) {
                return (this.twins == null && mode.twins == null) ? true : FocusModes.K_DND;
            }
            if (this.twins.length != mode.twins.length || this.selfActive != mode.selfActive) {
                return false;
            }
            for (int i = FocusModes.K_DND; i < this.twins.length; i += FocusModes.K_SLEEP) {
                if (!FocusModes.eq(this.twins[i].id, mode.twins[i].id) || this.twins[i].active != mode.twins[i].active) {
                    return false;
                }
            }
            return true;
        }

        boolean same(Mode mode) {
            if (mode != null && FocusModes.eq(this.id, mode.id) && FocusModes.eq(this.name, mode.name) && FocusModes.eq(this.about, mode.about) && FocusModes.eq(this.activeText, mode.activeText) && FocusModes.eq(this.glyph, mode.glyph) && this.color == mode.color && this.kind == mode.kind && this.dnd == mode.dnd && this.active == mode.active && this.manual == mode.manual && this.until == mode.until && this.lastUsed == mode.lastUsed && this.filters == mode.filters && FocusModes.eq(this.conditionId, mode.conditionId)) {
                if ((this.zen == null ? FocusModes.K_SLEEP : FocusModes.K_DND) == (mode.zen == null ? FocusModes.K_SLEEP : FocusModes.K_DND) && this.routine == mode.routine && this.template == mode.template && this.mask == mode.mask && sameTwins(mode)) {
                    return true;
                }
            }
            return false;
        }

        String subtitle() {
            return this.active ? this.activeText : this.template ? this.about : "";
        }

        boolean hasDots() {
            return !this.template;
        }

        boolean hasOptions() {
            return this.dnd;
        }
    }

    static final class Snapshot {
        Mode main;
        final Mode[] modes;
        final boolean real;
        final boolean zenOn;

        Snapshot(Mode[] modeArr, boolean z) {
            this.modes = modeArr;
            this.real = z;
            int length = modeArr.length;
            boolean z2 = FocusModes.K_DND;
            for (int i = FocusModes.K_DND; i < length; i += FocusModes.K_SLEEP) {
                Mode mode = modeArr[i];
                if (mode.active) {
                    z2 |= mode.filters;
                }
            }
            this.zenOn = z2;
        }

        boolean same(Snapshot snapshot) {
            if (snapshot == null || this.real != snapshot.real || this.modes.length != snapshot.modes.length) {
                return false;
            }
            for (int i = FocusModes.K_DND; i < this.modes.length; i += FocusModes.K_SLEEP) {
                if (!this.modes[i].same(snapshot.modes[i])) {
                    return false;
                }
            }
            return true;
        }

        Mode find(String str) {
            if (str == null) {
                return null;
            }
            Mode[] modeArr = this.modes;
            int length = modeArr.length;
            for (int i = FocusModes.K_DND; i < length; i += FocusModes.K_SLEEP) {
                Mode mode = modeArr[i];
                if (str.equals(mode.id)) {
                    return mode;
                }
            }
            return null;
        }
    }

    static final class Event {
        final long end;
        final String line;

        Event(long j, String str) {
            this.end = j;
            this.line = str;
        }
    }

    private FocusModes() {
    }

    static Snapshot now() {
        return snap;
    }

    static int version() {
        return version;
    }

    static Event event() {
        return event;
    }

    static boolean secure() {
        return secure;
    }

    static void install() {
        Controls.Listener listener;
        if (!installed) {
            Context context = Controls.context();
            Handler handler = Controls.handler();
            if (context != null && handler != null) {
                installed = true;
                try {
                    ContentObserver contentObserver = new ContentObserver(handler) { // from class: dev.flexy.controlcenter.FocusModes.1
                        @Override // android.database.ContentObserver
                        public void onChange(boolean z) {
                            try {
                                FocusModes.changed();
                            } catch (Throwable th) {
                                XLog.e("focus observer", th);
                            }
                        }
                    };
                    ContentResolver contentResolver = context.getContentResolver();
                    contentResolver.registerContentObserver(Settings.Global.getUriFor("zen_mode"), false, contentObserver);
                    contentResolver.registerContentObserver(Settings.Global.getUriFor("zen_mode_config_etag"), false, contentObserver);
                } catch (Throwable th) {
                    XLog.e("focus observers", th);
                }
                try {
                    listener = FocusModes$$Lambda$1.instance;
                    Controls.listen(listener);
                } catch (Throwable th2) {
                    XLog.e("focus listen", th2);
                }
                try {
                    FocusRoutines.install();
                } catch (Throwable th3) {
                    XLog.e("focus routines", th3);
                }
                changed();
            }
        }
    }

    static /* synthetic */ void lambda$install$0() {
        int i = K_SLEEP;
        try {
            boolean z = Controls.now.focus;
            if (z == snap.zenOn) {
                askedFor = -1;
            } else {
                if (askedFor != (z ? K_SLEEP : K_DND)) {
                    if (!z) {
                        i = K_DND;
                    }
                    askedFor = i;
                    changed();
                }
            }
        } catch (Throwable th) {
            XLog.e("focus controls", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void changed() {
        try {
            Handler background = Controls.background();
            if (background == null || Controls.context() == null || !QUEUED.compareAndSet(false, true)) {
                return;
            }
            background.postDelayed(READ, 80L);
        } catch (Throwable th) {
        }
    }

    static void prepare() {
        Runnable runnable;
        changed();
        try {
            FocusRoutines.prepare();
        } catch (Throwable th) {
            logOnce("focus routines prepare", th);
        }
        event = null;
        try {
            runnable = FocusModes$$Lambda$2.instance;
            Thread thread = new Thread(runnable, "CCFocusCalendar");
            thread.setDaemon(true);
            thread.start();
        } catch (Throwable th2) {
            logOnce("calendar thread", th2);
        }
    }

    static /* synthetic */ void lambda$prepare$1() {
        try {
            Process.setThreadPriority(K_SCHEDULE);
            readEvent();
        } catch (Throwable th) {
            logOnce("calendar", th);
        }
    }

    static void toggle(Mode mode) {
        if (mode != null) {
            if (!mode.active) {
                activate(mode, -1L);
            } else {
                deactivate(mode);
            }
        }
    }

    static void activate(Mode mode, long j) {
        Snapshot snapshot = snap;
        Mode find = snapshot.find(mode.id);
        if (find != null) {
            mode = find;
        }
        ArrayList arrayList = new ArrayList();
        Mode[] modeArr = snapshot.modes;
        int length = modeArr.length;
        for (int i = K_DND; i < length; i += K_SLEEP) {
            Mode mode2 = modeArr[i];
            Mode copy = mode2.copy();
            if (mode2 == mode || mode2.id.equals(mode.id)) {
                copy.active = true;
                copy.selfActive = true;
                copy.until = j > 0 ? j : 0L;
                copy.activeText = j > 0 ? untilText(j) : on();
            } else if (mode2.active && mode2.routine && mode.routine) {
                copy.active = mode2.twinOn();
                copy.selfActive = false;
            }
            arrayList.add(copy);
        }
        if (mode.routine) {
            FocusRoutines.expect(mode.id, true);
        }
        ON_SINCE.put(mode.id, Long.valueOf(System.currentTimeMillis()));
        optimistic(new Snapshot((Mode[]) arrayList.toArray(new Mode[K_DND]), snapshot.real));
        background(FocusModes$$Lambda$3.lambdaFactory$(j, mode));
    }

    static /* synthetic */ void lambda$activate$2(long j, Mode mode) {
        int i;
        if (j < 0) {
            j = (!mode.dnd || (i = Settings.Global.getInt(Controls.context().getContentResolver(), "zen_duration", K_DND)) <= 0) ? 0L : System.currentTimeMillis() + (i * 60000);
        }
        write(mode, true, j);
    }

    static void deactivate(Mode mode) {
        Snapshot snapshot = snap;
        Mode find = snapshot.find(mode.id);
        if (find != null) {
            mode = find;
        }
        ArrayList arrayList = new ArrayList();
        Mode[] modeArr = snapshot.modes;
        int length = modeArr.length;
        for (int i = K_DND; i < length; i += K_SLEEP) {
            Mode mode2 = modeArr[i];
            Mode copy = mode2.copy();
            if (mode2.id.equals(mode.id)) {
                copy.active = false;
                copy.selfActive = false;
                copy.until = 0L;
            }
            arrayList.add(copy);
        }
        boolean z = (mode.twins == null || mode.selfActive) ? K_SLEEP : K_DND;
        if (mode.routine && z) {
            FocusRoutines.expect(mode.id, false);
        }
        optimistic(new Snapshot((Mode[]) arrayList.toArray(new Mode[K_DND]), snapshot.real));
        background(FocusModes$$Lambda$4.lambdaFactory$(mode, z));
    }

    static /* synthetic */ void lambda$deactivate$3(Mode mode, boolean z) {
        Mode[] modeArr = mode.twins;
        if (modeArr != null) {
            int length = modeArr.length;
            for (int i = K_DND; i < length; i += K_SLEEP) {
                Mode mode2 = modeArr[i];
                if (mode2 != null && mode2.active) {
                    twinOff(mode2);
                }
            }
        }
        if (z) {
            write(mode, false, 0L);
        }
    }

    static void toggleLastUsed() {
        Snapshot snapshot = snap;
        if (snapshot.main == null && !snapshot.real && Controls.now.focus && snapshot.modes.length > 0) {
            deactivate(snapshot.modes[K_DND]);
            return;
        }
        if (snapshot.main != null) {
            deactivate(snapshot.main);
            return;
        }
        Mode mode = null;
        Mode[] modeArr = snapshot.modes;
        int length = modeArr.length;
        for (int i = K_DND; i < length; i += K_SLEEP) {
            Mode mode2 = modeArr[i];
            if (mode2.manual && (mode == null || mode2.lastUsed > mode.lastUsed || (mode2.lastUsed == mode.lastUsed && mode2.dnd && !mode.dnd))) {
                mode = mode2;
            }
        }
        if (mode != null) {
            activate(mode, -1L);
        }
    }

    static int colorOf(int i) {
        if (i < 0 || i >= COLOR.length) {
            return -16742145;
        }
        return COLOR[i];
    }

    static String aboutOf(int i) {
        if (i < 0 || i >= ABOUT.length) {
            return null;
        }
        return Lang.t(ABOUT[i]);
    }

    static void toggleDnd() {
        Mode mode;
        Snapshot snapshot = snap;
        Mode[] modeArr = snapshot.modes;
        int length = modeArr.length;
        int i = K_DND;
        while (true) {
            if (i >= length) {
                mode = null;
                break;
            }
            mode = modeArr[i];
            if (mode != null && mode.dnd) {
                break;
            } else {
                i += K_SLEEP;
            }
        }
        if (mode == null) {
            background(FocusModes$$Lambda$5.lambdaFactory$(Controls.now.focus ? false : true));
            return;
        }
        if (!(snapshot.real ? mode.active : Controls.now.focus)) {
            activate(mode, -1L);
        } else {
            deactivate(mode);
        }
    }

    static void openSettings(Mode mode) {
        if (mode != null && mode.routine) {
            FocusRoutines.openApp();
            return;
        }
        if (mode != null && !mode.dnd && mode.id != null && mode.zen != null) {
            try {
                if (Launch.start(new Intent("android.settings.AUTOMATIC_ZEN_RULE_SETTINGS").putExtra("android.provider.extra.AUTOMATIC_ZEN_RULE_ID", mode.id))) {
                    return;
                }
            } catch (Throwable th) {
                logOnce("mode settings", th);
            }
        }
        openModesSettings();
    }

    static void openModesSettings() {
        Launch.settings("android.settings.ZEN_MODE_SETTINGS");
    }

    static String untilText(long j) {
        int lang = Lang.lang();
        Calendar calendar = Calendar.getInstance();
        Calendar calendar2 = Calendar.getInstance();
        calendar2.setTimeInMillis(j);
        int dayIndex = dayIndex(calendar2) - dayIndex(calendar);
        boolean z = (dayIndex > K_SLEEP || dayIndex < 0) ? K_SLEEP : false;
        int i = calendar2.get(K_WORK) + K_SLEEP;
        int i2 = calendar2.get(K_FITNESS);
        StringBuilder sb = new StringBuilder(24);
        switch (lang) {
            case K_SLEEP /* 1 */:
                sb.append("До ");
                if (dayIndex == K_SLEEP) {
                    sb.append("завтра, ");
                    break;
                } else if (z) {
                    sb.append(i2).append('.');
                    if (i < K_SCHEDULE) {
                        sb.append('0');
                    }
                    sb.append(i).append(", ");
                    break;
                }
                break;
            case K_WORK /* 2 */:
            default:
                sb.append("Until ");
                if (dayIndex == K_SLEEP) {
                    sb.append("tomorrow, ");
                    break;
                } else if (z) {
                    sb.append(i).append('/').append(i2).append(", ");
                    break;
                }
                break;
            case 3:
                int i3 = calendar2.get(K_CALENDAR);
                String str = (!h24 ? i3 % K_MANAGED != K_SLEEP : i3 != K_SLEEP) ? "a la " : "a las ";
                sb.append("Hasta ");
                if (dayIndex != K_SLEEP) {
                    if (z) {
                        sb.append("el ").append(i2).append('/').append(i).append(' ').append(str);
                        break;
                    } else {
                        sb.append(str.substring(K_WORK));
                        break;
                    }
                } else {
                    sb.append("mañana ").append(str);
                    break;
                }
                break;
            case K_DRIVING /* 4 */:
                sb.append("Até ");
                if (dayIndex == K_SLEEP) {
                    sb.append("amanhã, ");
                    break;
                } else if (z) {
                    if (i2 < K_SCHEDULE) {
                        sb.append('0');
                    }
                    sb.append(i2).append('/');
                    if (i < K_SCHEDULE) {
                        sb.append('0');
                    }
                    sb.append(i).append(", ");
                    break;
                }
                break;
            case K_FITNESS /* 5 */:
                sb.append("Hingga ");
                if (dayIndex != K_SLEEP) {
                    if (z) {
                        sb.append(i2).append('/').append(i).append(", ");
                        break;
                    }
                } else {
                    sb.append("besok, ");
                    break;
                }
                break;
            case K_MINDFUL /* 6 */:
                sb.append("حتى ");
                if (dayIndex != K_SLEEP) {
                    if (z) {
                        sb.append(i2).append('/').append(i).append("، ");
                        break;
                    }
                } else {
                    sb.append("الغد، ");
                    break;
                }
                break;
        }
        appendTime(sb, calendar2);
        return sb.toString();
    }

    private static int dayIndex(Calendar calendar) {
        return (calendar.get(K_SLEEP) * 400) + calendar.get(K_MINDFUL);
    }

    static void appendTime(StringBuilder sb, Calendar calendar) {
        int i = calendar.get(K_CALENDAR);
        int i2 = calendar.get(K_MANAGED);
        int lang = Lang.lang();
        if (h24) {
            if (i < K_SCHEDULE) {
                sb.append('0');
            }
            sb.append(i);
        } else {
            sb.append(i % K_MANAGED == 0 ? K_MANAGED : i % K_MANAGED);
        }
        sb.append(lang == K_FITNESS ? '.' : ':');
        if (i2 < K_SCHEDULE) {
            sb.append('0');
        }
        sb.append(i2);
        if (!h24) {
            boolean z = i < K_MANAGED;
            switch (lang) {
                case 3:
                    sb.append(z ? " a. m." : " p. m.");
                    break;
                case K_DRIVING /* 4 */:
                case K_FITNESS /* 5 */:
                default:
                    sb.append(z ? " AM" : " PM");
                    break;
                case K_MINDFUL /* 6 */:
                    sb.append(z ? " ص" : " م");
                    break;
            }
        }
    }

    static String timeText(long j) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(j);
        StringBuilder sb = new StringBuilder(K_READING);
        appendTime(sb, calendar);
        return sb.toString();
    }

    private static void optimistic(Snapshot snapshot) {
        gen += K_SLEEP;
        publish(snapshot);
    }

    private static void publish(Snapshot snapshot) {
        pickMain(snapshot);
        snap = snapshot;
        version += K_SLEEP;
        try {
            ControlCenter.refreshAll();
        } catch (Throwable th) {
            XLog.e("focus refresh", th);
        }
    }

    private static void pickMain(Snapshot snapshot) {
        long j;
        long currentTimeMillis = System.currentTimeMillis();
        Mode mode = null;
        long j2 = Long.MIN_VALUE;
        Mode[] modeArr = snapshot.modes;
        int length = modeArr.length;
        int i = K_DND;
        while (i < length) {
            Mode mode2 = modeArr[i];
            if (mode2 != null) {
                if (mode2.id == null) {
                    j = j2;
                } else if (!mode2.active) {
                    ON_SINCE.remove(mode2.id);
                    j = j2;
                } else {
                    Long l = ON_SINCE.get(mode2.id);
                    if (l == null) {
                        l = Long.valueOf(picked ? currentTimeMillis : mode2.lastUsed);
                        ON_SINCE.put(mode2.id, l);
                    }
                    j = Math.max(l.longValue(), mode2.lastUsed);
                    if (mode == null || j > j2) {
                        mode = mode2;
                    }
                }
                i += K_SLEEP;
                j2 = j;
            }
            j = j2;
            i += K_SLEEP;
            j2 = j;
        }
        snapshot.main = mode;
        picked = true;
    }

    private static void background(Runnable runnable) {
        Handler background = Controls.background();
        if (background != null) {
            PENDING.incrementAndGet();
            background.post(FocusModes$$Lambda$6.lambdaFactory$(runnable));
        }
    }

    static /* synthetic */ void lambda$background$5(Runnable runnable) {
        try {
            runnable.run();
        } catch (Throwable th) {
            XLog.e("focus write", th);
        } finally {
            PENDING.decrementAndGet();
        }
        READ.run();
    }

    static /* synthetic */ void lambda$static$7() {
        QUEUED.set(false);
        int i = gen;
        try {
            Snapshot read = read();
            Handler handler = Controls.handler();
            if (handler != null) {
                handler.post(FocusModes$$Lambda$10.lambdaFactory$(i, read));
            }
        } catch (Throwable th) {
            logOnce("focus read", th);
        }
    }

    static /* synthetic */ void lambda$static$6(int i, Snapshot snapshot) {
        try {
            if (i == gen && PENDING.get() <= 0 && !snapshot.same(snap)) {
                publish(snapshot);
            }
        } catch (Throwable th) {
            XLog.e("focus publish", th);
        }
    }

    private static void logModes(Snapshot snapshot) {
        StringBuilder sb = new StringBuilder("focus: ");
        sb.append(snapshot.real ? "ZenModesBackend" : "plain DND").append(':');
        Mode[] modeArr = snapshot.modes;
        int length = modeArr.length;
        for (int i = K_DND; i < length; i += K_SLEEP) {
            Mode mode = modeArr[i];
            sb.append(" [").append(mode.name).append(" kind=").append(mode.kind).append(mode.dnd ? " dnd" : "").append(mode.routine ? " samsung" : "").append(mode.active ? " on" : "").append(mode.manual ? "" : " auto-only").append(mode.owner != null ? " owner=" + mode.owner : "").append(mode.ruleType >= 0 ? " type=" + mode.ruleType : "");
            if (mode.twins != null) {
                sb.append(mode.selfActive ? " self-on" : " self-off");
                Mode[] modeArr2 = mode.twins;
                int length2 = modeArr2.length;
                for (int i2 = K_DND; i2 < length2; i2 += K_SLEEP) {
                    Mode mode2 = modeArr2[i2];
                    sb.append(" +{").append(mode2.name).append(mode2.owner != null ? " owner=" + mode2.owner : "").append(mode2.ruleType >= 0 ? " type=" + mode2.ruleType : "").append(mode2.active ? " on" : "").append('}');
                }
            }
            sb.append(']');
        }
        String sb2 = sb.toString();
        if (!sb2.equals(lastLogged)) {
            lastLogged = sb2;
            XLog.debug(sb2);
        }
    }

    static void logOnce(String str, Throwable th) {
        synchronized (LOGGED) {
            if (LOGGED.add(str)) {
                XLog.e(str, th);
            }
        }
    }

    private static Snapshot read() {
        Context context = Controls.context();
        try {
            h24 = DateFormat.is24HourFormat(context);
        } catch (Throwable th) {
        }
        List list = null;
        Object backend = backend(context);
        if (backend != null) {
            try {
                if (getModes == null || getModes.getDeclaringClass() != backend.getClass()) {
                    getModes = backend.getClass().getMethod("getModes", new Class[K_DND]);
                }
                Object invoke = getModes.invoke(backend, new Object[K_DND]);
                list = invoke instanceof List ? (List) invoke : null;
            } catch (Throwable th2) {
                logOnce("focus getModes", th2);
            }
        }
        ArrayList arrayList = new ArrayList();
        if (list != null) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                try {
                    Mode mode = mode(context, it.next());
                    if (mode != null) {
                        arrayList.add(mode);
                    }
                } catch (Throwable th3) {
                    logOnce("focus mode", th3);
                }
            }
        }
        boolean z = !arrayList.isEmpty() ? K_SLEEP : K_DND;
        if (!z) {
            arrayList.addAll(Arrays.asList(fallback(context).modes));
        }
        try {
            FocusRoutines.merge(arrayList);
        } catch (Throwable th4) {
            logOnce("focus routines merge", th4);
        }
        try {
            dedupe(arrayList);
        } catch (Throwable th5) {
            logOnce("focus dedupe", th5);
        }
        return new Snapshot((Mode[]) arrayList.toArray(new Mode[K_DND]), z);
    }

    static void dedupe(ArrayList<Mode> arrayList) {
        if (arrayList.size() >= K_WORK) {
            ArrayList arrayList2 = new ArrayList(arrayList.size());
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                if (arrayList.get(size) == null) {
                    arrayList.remove(size);
                }
            }
            Iterator<Mode> it = arrayList.iterator();
            while (it.hasNext()) {
                Mode next = it.next();
                next.selfActive = next.active;
                arrayList2.add(next.name != null ? fold(next.name.trim()) : "");
            }
            int i = K_DND;
            while (true) {
                int i2 = i;
                if (i2 < arrayList.size()) {
                    int i3 = i2 + K_SLEEP;
                    while (true) {
                        int i4 = i3;
                        if (i4 < arrayList.size()) {
                            Mode mode = arrayList.get(i2);
                            Mode mode2 = arrayList.get(i4);
                            if (sameMode(mode, (String) arrayList2.get(i2), mode2, (String) arrayList2.get(i4), arrayList)) {
                                if (rank(mode2) > rank(mode)) {
                                    absorb(mode2, mode);
                                    arrayList.remove(i2);
                                    arrayList2.remove(i2);
                                    i2--;
                                    break;
                                }
                                absorb(mode, mode2);
                                arrayList.remove(i4);
                                arrayList2.remove(i4);
                                i4--;
                            }
                            i3 = i4 + K_SLEEP;
                        }
                    }
                    i = i2 + K_SLEEP;
                } else {
                    return;
                }
            }
        }
    }

    private static int rank(Mode mode) {
        if (mode.dnd) {
            return K_DRIVING;
        }
        if (!mode.routine) {
            return mode.manual ? K_SLEEP : K_DND;
        }
        if (mode.id == null || !mode.id.startsWith("routine:")) {
            return K_WORK;
        }
        return 3;
    }

    private static boolean sameMode(Mode mode, String str, Mode mode2, String str2, ArrayList<Mode> arrayList) {
        boolean z;
        if (mode.id != null && mode.id.equals(mode2.id)) {
            return true;
        }
        if (mode.dnd && mode2.dnd) {
            return true;
        }
        if (mode.dnd || mode2.dnd) {
            Mode mode3 = mode.dnd ? mode : mode2;
            if (!mode.dnd) {
                mode2 = mode;
            }
            if (!mode2.routine) {
                String str3 = mode2.name;
                if (!mode.dnd) {
                    str2 = str;
                }
                if (dndName(mode3, str3, str2)) {
                    z = K_SLEEP;
                    return z;
                }
            }
            z = K_DND;
            return z;
        }
        if (!str.isEmpty() && str.equals(str2)) {
            return true;
        }
        if (mode.routine == mode2.routine) {
            return false;
        }
        Mode mode4 = mode.routine ? mode : mode2;
        if (!mode.routine) {
            mode2 = mode;
        }
        if (mode2.implicit) {
            if (!mode4.active || !"com.samsung.android.app.routines".equals(mode2.owner)) {
                return false;
            }
            Iterator<Mode> it = arrayList.iterator();
            while (it.hasNext()) {
                Mode next = it.next();
                if (next != mode4 && next.routine && next.active) {
                    return false;
                }
            }
            return true;
        }
        if (mode4.kind < K_SLEEP || mode4.kind > K_THEATER || mode4.kind != mode2.kind) {
            return false;
        }
        String[] strArr = MODE_OWNERS;
        int length = strArr.length;
        boolean z2 = K_DND;
        for (int i = K_DND; i < length; i += K_SLEEP) {
            z2 |= strArr[i].equals(mode2.owner);
        }
        if (!z2 && (mode2.kind != K_SLEEP || mode2.ruleType != 3)) {
            return false;
        }
        Iterator<Mode> it2 = arrayList.iterator();
        while (it2.hasNext()) {
            Mode next2 = it2.next();
            if (next2 != mode4 && next2.routine && next2.kind == mode4.kind) {
                return false;
            }
        }
        return true;
    }

    private static boolean dndName(Mode mode, String str, String str2) {
        if (str2 == null || str2.isEmpty()) {
            return false;
        }
        if (str2.equals(fold(mode.name.trim()))) {
            return true;
        }
        if (mode.sysName != null && str2.equals(fold(mode.sysName.trim()))) {
            return true;
        }
        String str3 = Text.DND;
        if (str3 == null || !str2.equals(fold(str3.trim()))) {
            return Lang.isAny(str.trim(), "Не беспокоить", "Do Not Disturb");
        }
        return true;
    }

    private static void absorb(Mode mode, Mode mode2) {
        boolean z = mode.active;
        boolean z2 = (mode2.dnd || mode2.routine || mode2.id == null || mode2.id.equals(mode.id)) ? K_DND : K_SLEEP;
        ArrayList arrayList = new ArrayList(K_WORK);
        if (mode.twins != null) {
            Collections.addAll(arrayList, mode.twins);
        }
        if (mode2.twins != null) {
            Collections.addAll(arrayList, mode2.twins);
        }
        if (z2) {
            Mode copy = mode2.copy();
            copy.twins = null;
            arrayList.add(copy);
        } else {
            mode.selfActive |= mode2.selfActive;
        }
        mode.twins = arrayList.isEmpty() ? null : (Mode[]) arrayList.toArray(new Mode[K_DND]);
        mode.active |= mode2.active;
        mode.lastUsed = Math.max(mode.lastUsed, mode2.lastUsed);
        if (mode2.active && mode2.filters) {
            mode.filters = true;
        }
        if (!z && mode2.active) {
            mode.activeText = mode2.activeText;
            mode.until = mode2.until;
        }
        if (!mode.dnd && mode.kind == K_OTHER && mode.mask == null && mode2.kind != K_OTHER && mode2.kind != 0) {
            mode.kind = mode2.kind;
            mode.glyph = mode2.glyph;
            mode.color = mode2.color;
        }
    }

    private static Object backend(Context context) {
        Object zenModes = Sys.zenModes();
        if (zenModes == null) {
            if (ownBackend != null || ownBackendTried) {
                return ownBackend;
            }
            ownBackendTried = true;
            try {
                ownBackend = Class.forName("com.android.settingslib.notification.modes.ZenModesBackend", false, Sys.classLoader()).getConstructor(Context.class).newInstance(context);
            } catch (Throwable th) {
                logOnce("focus: no ZenModesBackend", th);
            }
            return ownBackend;
        }
        return zenModes;
    }

    private static boolean hasField(Class<?> cls, String str) {
        while (cls != null) {
            try {
                cls.getDeclaredField(str);
                return true;
            } catch (NoSuchFieldException e) {
                cls = cls.getSuperclass();
            } catch (Throwable th) {
                return true;
            }
        }
        return false;
    }

    private static Mode mode(Context context, Object obj) {
        String name;
        String packageName;
        int i = K_DND;
        String enumName = enumName(Sys.get(obj, "mKind"));
        String enumName2 = enumName(Sys.get(obj, "mStatus"));
        boolean z = ("ENABLED_AND_ACTIVE".equals(enumName2) || (enumName2 == null && Boolean.TRUE.equals(Sys.call(obj, "isActive", new Object[K_DND])))) ? K_SLEEP : K_DND;
        boolean z2 = (z || "ENABLED".equals(enumName2) || enumName2 == null) ? K_SLEEP : K_DND;
        boolean z3 = ("MANUAL_DND".equals(enumName) || (enumName == null && Boolean.TRUE.equals(Sys.call(obj, "isManualDnd", new Object[K_DND])))) ? K_SLEEP : K_DND;
        if (!z2) {
            return null;
        }
        if ("IMPLICIT".equals(enumName) && !z) {
            return null;
        }
        Object obj2 = Sys.get(obj, "mRule");
        AutomaticZenRule automaticZenRule = obj2 instanceof AutomaticZenRule ? (AutomaticZenRule) obj2 : null;
        Mode mode = new Mode();
        mode.zen = obj;
        mode.id = str(Sys.get(obj, "mId"));
        if (mode.id == null) {
            mode.id = z3 ? "manual_dnd" : String.valueOf(System.identityHashCode(obj));
        }
        mode.dnd = z3;
        mode.active = z;
        Object call = Sys.call(obj, "getName", new Object[K_DND]);
        if (call != null) {
            name = call.toString();
        } else {
            name = (automaticZenRule == null || automaticZenRule.getName() == null) ? "" : automaticZenRule.getName();
        }
        mode.name = name;
        mode.sysName = mode.name;
        mode.implicit = "IMPLICIT".equals(enumName);
        if (z3 && (mode.name.isEmpty() || Lang.differsFromSystem())) {
            mode.name = Text.DND;
        }
        mode.conditionId = automaticZenRule != null ? automaticZenRule.getConditionId() : null;
        Object call2 = Sys.call(obj, "getOwnerPackage", new Object[K_DND]);
        if ((call2 instanceof String) && !((String) call2).isEmpty()) {
            mode.owner = (String) call2;
        }
        if (automaticZenRule != null && mode.owner == null) {
            try {
                Object call3 = Sys.call(automaticZenRule, "getPackageName", new Object[K_DND]);
                ComponentName owner = automaticZenRule.getOwner();
                if (owner == null) {
                    owner = automaticZenRule.getConfigurationActivity();
                }
                if (call3 instanceof String) {
                    packageName = (String) call3;
                } else {
                    packageName = owner != null ? owner.getPackageName() : null;
                }
                mode.owner = packageName;
            } catch (Throwable th) {
            }
        }
        mode.filters = (z3 || automaticZenRule == null || automaticZenRule.getInterruptionFilter() != K_SLEEP) ? K_SLEEP : K_DND;
        Object call4 = Sys.call(obj2, "getType", new Object[K_DND]);
        int intValue = call4 instanceof Integer ? ((Integer) call4).intValue() : -1;
        mode.ruleType = intValue;
        Object call5 = Sys.call(obj2, "isManualInvocationAllowed", new Object[K_DND]);
        mode.manual = (z3 || !(call5 instanceof Boolean) || ((Boolean) call5).booleanValue()) ? K_SLEEP : K_DND;
        Object obj3 = Sys.get(obj, "mLastManualActivation");
        if (obj3 instanceof Instant) {
            try {
                mode.lastUsed = ((Instant) obj3).toEpochMilli();
            } catch (Throwable th2) {
            }
        } else if (!lastManualChecked) {
            lastManualChecked = true;
            if (!hasField(obj.getClass(), "mLastManualActivation")) {
                XLog.i("focus: One UI 8.0 path (no ZenMode.mLastManualActivation): the Focus switched by a tap is Do Not Disturb");
            }
        }
        if (!z3) {
            i = kindOf(mode.name, intValue);
        }
        mode.kind = i;
        mode.glyph = GLYPH[mode.kind];
        mode.color = COLOR[mode.kind];
        String t = Lang.t(ABOUT[mode.kind]);
        if (t == null) {
            t = trigger(context, obj, obj2);
        }
        if (t == null) {
            t = "";
        }
        mode.about = t;
        if (z3 && z) {
            mode.until = countdownEnd(mode.conditionId);
        }
        mode.activeText = mode.until > 0 ? untilText(mode.until) : on();
        return mode;
    }

    private static final class NameWords {
        static final String[][] FOLDED = folded();

        private NameWords() {
        }

        private static String[][] folded() {
            char c;
            String[][] strArr = new String[FocusModes.NAME_WORDS.length][];
            for (int i = FocusModes.K_DND; i < FocusModes.NAME_WORDS.length; i += FocusModes.K_SLEEP) {
                strArr[i] = new String[FocusModes.NAME_WORDS[i].length];
                for (int i2 = FocusModes.K_DND; i2 < FocusModes.NAME_WORDS[i].length; i2 += FocusModes.K_SLEEP) {
                    String str = FocusModes.NAME_WORDS[i][i2];
                    if (str.charAt(FocusModes.K_DND) == '~') {
                        c = '~';
                    } else {
                        c = str.endsWith("*") ? '*' : ' ';
                    }
                    if (c == '~') {
                        str = str.substring(FocusModes.K_SLEEP);
                    } else if (c == '*') {
                        str = str.substring(FocusModes.K_DND, str.length() - 1);
                    }
                    strArr[i][i2] = c + FocusModes.fold(str);
                }
            }
            return strArr;
        }
    }

    static String fold(String str) {
        String lowerCase;
        try {
            lowerCase = Normalizer.normalize(str.toLowerCase(Locale.ROOT), Normalizer.Form.NFD);
        } catch (Throwable th) {
            lowerCase = str.toLowerCase(Locale.ROOT);
        }
        StringBuilder sb = new StringBuilder(lowerCase.length());
        for (int i = K_DND; i < lowerCase.length(); i += K_SLEEP) {
            char charAt = lowerCase.charAt(i);
            int type = Character.getType(charAt);
            if (type != K_MINDFUL && type != K_GAMING && type != K_READING) {
                if (charAt == 305) {
                    charAt = 'i';
                }
                sb.append(charAt);
            }
        }
        return sb.toString();
    }

    static int nameKind(String str) {
        if (str == null || str.isEmpty()) {
            return -1;
        }
        String fold = fold(str);
        ArrayList arrayList = new ArrayList();
        int i = K_DND;
        int i2 = -1;
        while (i <= fold.length()) {
            boolean z = (i >= fold.length() || !Character.isLetterOrDigit(fold.charAt(i))) ? K_DND : K_SLEEP;
            if (z && i2 < 0) {
                i2 = i;
            }
            if (!z && i2 >= 0) {
                arrayList.add(fold.substring(i2, i));
                i2 = -1;
            }
            i += K_SLEEP;
        }
        String[][] strArr = NameWords.FOLDED;
        for (int i3 = K_DND; i3 < strArr.length; i3 += K_SLEEP) {
            String[] strArr2 = strArr[i3];
            int length = strArr2.length;
            for (int i4 = K_DND; i4 < length; i4 += K_SLEEP) {
                String str2 = strArr2[i4];
                char charAt = str2.charAt(K_DND);
                String substring = str2.substring(K_SLEEP);
                if (!substring.isEmpty()) {
                    if (charAt == '~') {
                        if (fold.contains(substring)) {
                            return NAME_KINDS[i3];
                        }
                    } else {
                        Iterator it = arrayList.iterator();
                        while (it.hasNext()) {
                            String str3 = (String) it.next();
                            if (charAt == '*') {
                                if (str3.startsWith(substring)) {
                                    return NAME_KINDS[i3];
                                }
                            } else if (str3.equals(substring)) {
                                return NAME_KINDS[i3];
                            }
                        }
                    }
                }
            }
        }
        return -1;
    }

    static int kindOf(String str, int i) {
        int nameKind = nameKind(str);
        if (nameKind < 0) {
            switch (i) {
                case K_SLEEP /* 1 */:
                    return K_SCHEDULE;
                case K_WORK /* 2 */:
                    return K_CALENDAR;
                case 3:
                    return K_SLEEP;
                case K_DRIVING /* 4 */:
                    return K_DRIVING;
                case K_FITNESS /* 5 */:
                    return K_GAMING;
                case K_MINDFUL /* 6 */:
                    return K_THEATER;
                case K_GAMING /* 7 */:
                    return K_MANAGED;
                default:
                    return K_OTHER;
            }
        }
        return nameKind;
    }

    private static String trigger(Context context, Object obj, Object obj2) {
        if (!descriptionsTried) {
            descriptionsTried = true;
            try {
                descriptions = Class.forName("com.android.settingslib.notification.modes.ZenModeDescriptions", false, Sys.classLoader()).getConstructor(Context.class).newInstance(context);
            } catch (Throwable th) {
                logOnce("focus descriptions", th);
            }
        }
        Object call = descriptions != null ? Sys.call(descriptions, "getTriggerDescription", obj) : null;
        if (call == null) {
            call = Sys.call(obj2, "getTriggerDescription", new Object[K_DND]);
        }
        String trim = call != null ? call.toString().trim() : null;
        if (trim == null || trim.isEmpty()) {
            return null;
        }
        return trim;
    }

    private static Snapshot fallback(Context context) {
        boolean z = Settings.Global.getInt(context.getContentResolver(), "zen_mode", K_DND) != 0 ? K_SLEEP : K_DND;
        long j = 0;
        if (z) {
            try {
                Object obj = Sys.get(Sys.get(Sys.call((NotificationManager) context.getSystemService(NotificationManager.class), "getZenModeConfig", new Object[K_DND]), "manualRule"), "conditionId");
                j = obj instanceof Uri ? countdownEnd((Uri) obj) : 0L;
            } catch (Throwable th) {
                logOnce("focus manual rule", th);
            }
        }
        return new Snapshot(new Mode[]{plainDnd(z, j)}, false);
    }

    private static Mode plainDnd(boolean z, long j) {
        Mode mode = new Mode();
        mode.id = "manual_dnd";
        mode.name = Text.DND;
        mode.dnd = true;
        mode.kind = K_DND;
        mode.about = Lang.t(DND_ABOUT);
        mode.active = z;
        mode.until = j;
        mode.activeText = j > 0 ? untilText(j) : on();
        return mode;
    }

    static void languageChanged() {
        Snapshot snapshot = snap;
        Mode[] modeArr = new Mode[snapshot.modes.length];
        for (int i = K_DND; i < modeArr.length; i += K_SLEEP) {
            Mode copy = snapshot.modes[i].copy();
            String[] strArr = (copy.kind < 0 || copy.kind >= ABOUT.length) ? null : ABOUT[copy.kind];
            if (strArr != null) {
                copy.about = Lang.t(strArr);
            }
            copy.activeText = copy.until > 0 ? untilText(copy.until) : on();
            if (copy.dnd && (copy.name.isEmpty() || Lang.differsFromSystem() || Lang.isAny(copy.name, "Не беспокоить", "Do Not Disturb"))) {
                copy.name = Text.DND;
            }
            modeArr[i] = copy;
        }
        publish(new Snapshot(modeArr, snapshot.real));
        if (installed) {
            changed();
        }
    }

    private static long countdownEnd(Uri uri) {
        if (uri == null) {
            return 0L;
        }
        try {
            Object invoke = Class.forName("android.service.notification.ZenModeConfig").getMethod("tryParseCountdownConditionId", Uri.class).invoke(null, uri);
            if (invoke instanceof Long) {
                return Math.max(0L, ((Long) invoke).longValue());
            }
        } catch (Throwable th) {
            logOnce("focus countdown parse", th);
        }
        try {
            List<String> pathSegments = uri.getPathSegments();
            if ("condition".equals(uri.getScheme()) && "android".equals(uri.getAuthority()) && pathSegments.size() >= K_WORK && "countdown".equals(pathSegments.get(K_DND))) {
                return Long.parseLong(pathSegments.get(K_SLEEP));
            }
        } catch (Throwable th2) {
        }
        return 0L;
    }

    private static String enumName(Object obj) {
        if (obj instanceof Enum) {
            return ((Enum) obj).name();
        }
        return null;
    }

    private static String str(Object obj) {
        if (obj != null) {
            return obj.toString();
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean eq(Object obj, Object obj2) {
        return obj == null ? obj2 == null : obj.equals(obj2);
    }

    /* JADX WARN: Code restructure failed: missing block: B:18:0x002c, code lost:
    
        if (r2.isKeyguardLocked() != false) goto L18;
     */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0038  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x005b  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x00e4 A[Catch: all -> 0x016a, TryCatch #2 {all -> 0x016a, blocks: (B:45:0x00b7, B:47:0x00bd, B:50:0x00cb, B:66:0x00e4, B:68:0x0113, B:70:0x011d, B:71:0x012e, B:72:0x0133), top: B:44:0x00b7 }] */
    /* JADX WARN: Removed duplicated region for block: B:74:0x013a  */
    /* JADX WARN: Removed duplicated region for block: B:78:0x0151  */
    /* JADX WARN: Removed duplicated region for block: B:79:0x016d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static void readEvent() {
        boolean z;
        Cursor cursor;
        String str;
        KeyguardManager keyguardManager;
        boolean z2;
        boolean z3;
        Context context = Controls.context();
        if (context != null) {
            event = null;
            try {
                keyguardManager = (KeyguardManager) context.getSystemService(KeyguardManager.class);
                z2 = keyguardManager == null || keyguardManager.isKeyguardSecure();
                secure = z2;
            } catch (Throwable th) {
                logOnce("focus keyguard", th);
                z = K_SLEEP;
            }
            if (z2) {
                if (keyguardManager != null && !keyguardManager.isDeviceLocked()) {
                }
                z3 = true;
                z = z3;
                if (context.checkSelfPermission("android.permission.READ_CALENDAR") == 0) {
                    synchronized (LOGGED) {
                        if (LOGGED.add("calendar permission")) {
                            XLog.i("focus: no READ_CALENDAR");
                        }
                    }
                    return;
                }
                ContentResolver userResolver = userResolver(context);
                if (userResolver != null) {
                    long currentTimeMillis = System.currentTimeMillis();
                    Uri.Builder buildUpon = CalendarContract.Instances.CONTENT_URI.buildUpon();
                    ContentUris.appendId(buildUpon, currentTimeMillis - 86400000);
                    ContentUris.appendId(buildUpon, 43200000 + currentTimeMillis);
                    long j = Long.MAX_VALUE;
                    try {
                        Cursor query = userResolver.query(buildUpon.build(), new String[]{"begin", "end", "title"}, "allDay=0 AND visible=1 AND end>? AND selfAttendeeStatus!=2", new String[]{Long.toString(currentTimeMillis)}, "begin ASC");
                        long j2 = Long.MAX_VALUE;
                        Event event2 = null;
                        Event event3 = null;
                        while (query != null) {
                            try {
                                if (!query.moveToNext()) {
                                    break;
                                }
                                long j3 = query.getLong(K_DND);
                                long j4 = query.getLong(K_SLEEP);
                                if (j4 > currentTimeMillis && j4 - currentTimeMillis <= 86400000) {
                                    boolean z4 = j3 <= currentTimeMillis ? K_SLEEP : K_DND;
                                    if (z4) {
                                        if (j4 < j) {
                                            if (!z) {
                                                str = null;
                                            } else {
                                                String string = query.getString(K_WORK);
                                                StringBuilder sb = new StringBuilder(32);
                                                sb.append(timeText(j3)).append(" – ").append(timeText(j4));
                                                if (string != null && !string.trim().isEmpty()) {
                                                    sb.append(' ').append(string.trim());
                                                }
                                                str = sb.toString();
                                            }
                                            Event event4 = new Event(j4, str);
                                            if (z4) {
                                                j2 = j3;
                                                event2 = event4;
                                                j4 = j;
                                            } else {
                                                event3 = event4;
                                            }
                                            j = j4;
                                        }
                                    } else if (j3 < j2 && j3 - currentTimeMillis <= 43200000) {
                                        if (!z) {
                                        }
                                        Event event42 = new Event(j4, str);
                                        if (z4) {
                                        }
                                        j = j4;
                                    }
                                }
                            } catch (Throwable th2) {
                                th = th2;
                                cursor = query;
                                if (cursor != null) {
                                    cursor.close();
                                }
                                throw th;
                            }
                        }
                        if (query != null) {
                            query.close();
                        }
                        if (event3 == null) {
                            event3 = event2;
                        }
                        event = event3;
                        return;
                    } catch (Throwable th3) {
                        th = th3;
                        cursor = null;
                    }
                } else {
                    return;
                }
            }
            z3 = false;
            z = z3;
            if (context.checkSelfPermission("android.permission.READ_CALENDAR") == 0) {
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x0036  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0029  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static ContentResolver userResolver(Context context) {
        int i;
        Object invoke;
        int myUid = Process.myUid() / 100000;
        try {
            invoke = ActivityManager.class.getMethod("getCurrentUser", new Class[K_DND]).invoke(null, new Object[K_DND]);
        } catch (Throwable th) {
            logOnce("focus current user", th);
        }
        if (invoke instanceof Integer) {
            i = ((Integer) invoke).intValue();
            if (i != myUid) {
                return context.getContentResolver();
            }
            try {
                Object invoke2 = Context.class.getMethod("createContextAsUser", UserHandle.class, Integer.TYPE).invoke(context, UserHandle.getUserHandleForUid(i * 100000), Integer.valueOf(K_DND));
                if (invoke2 instanceof Context) {
                    return ((Context) invoke2).getContentResolver();
                }
                return null;
            } catch (Throwable th2) {
                logOnce("focus calendar user", th2);
                return null;
            }
        }
        i = myUid;
        if (i != myUid) {
        }
    }

    private static void write(Mode mode, boolean z, long j) {
        if (mode.routine) {
            FocusRoutines.write(mode, z);
            return;
        }
        Context context = Controls.context();
        NotificationManager notificationManager = (NotificationManager) context.getSystemService(NotificationManager.class);
        if (mode.dnd) {
            Uri countdown = (!z || j <= 0) ? null : countdown(context, j);
            int i = z ? K_SLEEP : K_DND;
            if (!invoke(notificationManager, "setZenMode", new Class[]{Integer.TYPE, Uri.class, String.class, Boolean.TYPE}, Integer.valueOf(i), countdown, REASON, true) && !invoke(notificationManager, "setZenMode", new Class[]{Integer.TYPE, Uri.class, String.class}, Integer.valueOf(i), countdown, REASON)) {
                dndFallback(z);
                return;
            }
            return;
        }
        if (mode.conditionId == null || mode.id == null) {
            noWay(mode);
            return;
        }
        try {
            notificationManager.setAutomaticZenRuleState(mode.id, condition(mode.conditionId, z));
        } catch (Throwable th) {
            logOnce("focus rule state", th);
            noWay(mode);
        }
    }

    private static void twinOff(Mode mode) {
        if (mode.dnd || mode.routine) {
            write(mode, false, 0L);
            return;
        }
        if (mode.conditionId != null && mode.id != null) {
            try {
                ((NotificationManager) Controls.context().getSystemService(NotificationManager.class)).setAutomaticZenRuleState(mode.id, condition(mode.conditionId, false));
            } catch (Throwable th) {
                logOnce("focus twin state", th);
            }
        }
    }

    private static void dndFallback(boolean z) {
        Handler handler = Controls.handler();
        Handler background = Controls.background();
        if (handler != null) {
            handler.post(FocusModes$$Lambda$7.lambdaFactory$(z, background));
        }
    }

    static /* synthetic */ void lambda$dndFallback$9(boolean z, Handler handler) {
        try {
            String[] strArr = {"dnd", "DndTile", "ModesDndTile"};
            int length = strArr.length;
            for (int i = K_DND; i < length; i += K_SLEEP) {
                String str = strArr[i];
                int tileState = Sys.tileState(str);
                if (tileState >= 0) {
                    if ((tileState != K_WORK ? K_DND : true) != z) {
                        Sys.clickTile(str);
                        return;
                    }
                    return;
                }
            }
            if (handler != null) {
                handler.post(FocusModes$$Lambda$9.lambdaFactory$(z));
            }
        } catch (Throwable th) {
            XLog.e("focus dnd fallback", th);
        }
    }

    private static void noWay(Mode mode) {
        Handler handler = Controls.handler();
        if (handler != null) {
            handler.post(FocusModes$$Lambda$8.lambdaFactory$(mode));
        }
    }

    static /* synthetic */ void lambda$noWay$10(Mode mode) {
        try {
            openSettings(mode);
        } catch (Throwable th) {
            XLog.e("focus settings", th);
        }
    }

    private static Condition condition(Uri uri, boolean z) {
        int i = K_DND;
        if (z) {
            i = K_SLEEP;
        }
        try {
            return (Condition) Condition.class.getConstructor(Uri.class, String.class, Integer.TYPE, Integer.TYPE).newInstance(uri, "", Integer.valueOf(i), Integer.valueOf(K_SLEEP));
        } catch (Throwable th) {
            return new Condition(uri, "", i);
        }
    }

    private static Uri countdown(Context context, long j) {
        int i;
        Object invoke;
        long currentTimeMillis = System.currentTimeMillis();
        if (j < 60000 + currentTimeMillis) {
            j = currentTimeMillis + 60000;
        }
        int max = (int) Math.max(1L, ((j - currentTimeMillis) + 59999) / 60000);
        try {
            Object invoke2 = ActivityManager.class.getMethod("getCurrentUser", new Class[K_DND]).invoke(null, new Object[K_DND]);
            i = invoke2 instanceof Integer ? ((Integer) invoke2).intValue() : K_DND;
        } catch (Throwable th) {
            i = K_DND;
        }
        try {
            Class<?> cls = Class.forName("android.service.notification.ZenModeConfig");
            try {
                invoke = cls.getMethod("toTimeCondition", Context.class, Long.TYPE, Integer.TYPE, Integer.TYPE, Boolean.TYPE).invoke(null, context, Long.valueOf(j), Integer.valueOf(max), Integer.valueOf(i), true);
            } catch (NoSuchMethodException e) {
                invoke = cls.getMethod("toTimeCondition", Context.class, Integer.TYPE, Integer.TYPE, Boolean.TYPE).invoke(null, context, Integer.valueOf(max), Integer.valueOf(i), true);
            }
            if (invoke instanceof Condition) {
                return ((Condition) invoke).id;
            }
        } catch (Throwable th2) {
            logOnce("focus toTimeCondition", th2);
        }
        return new Uri.Builder().scheme("condition").authority("android").appendPath("countdown").appendPath(Long.toString(j)).appendPath("alarm").appendPath("false").build();
    }

    private static boolean invoke(Object obj, String str, Class<?>[] clsArr, Object... objArr) {
        try {
            obj.getClass().getMethod(str, clsArr).invoke(obj, objArr);
            return true;
        } catch (NoSuchMethodException e) {
            return false;
        } catch (Throwable th) {
            logOnce("focus " + str + clsArr.length, th);
            return false;
        }
    }
}
