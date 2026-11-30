.class final Ldev/flexy/controlcenter/FocusModes;
.super Ljava/lang/Object;
.source "FocusModes.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/FocusModes$Snapshot;,
        Ldev/flexy/controlcenter/FocusModes$Event;,
        Ldev/flexy/controlcenter/FocusModes$Mode;,
        Ldev/flexy/controlcenter/FocusModes$NameWords;
    }
.end annotation


# static fields
.field private static final ABOUT:[[Ljava/lang/String;

.field private static final COLOR:[I

.field private static final DND_ABOUT:[Ljava/lang/String;

.field private static final GLYPH:[Ljava/lang/String;

.field static final K_CALENDAR:I = 0xb

.field static final K_DND:I = 0x0

.field static final K_DRIVING:I = 0x4

.field static final K_FITNESS:I = 0x5

.field static final K_GAMING:I = 0x7

.field static final K_MANAGED:I = 0xc

.field static final K_MINDFUL:I = 0x6

.field static final K_OTHER:I = 0xd

.field static final K_PERSONAL:I = 0x3

.field static final K_READING:I = 0x8

.field static final K_SCHEDULE:I = 0xa

.field static final K_SLEEP:I = 0x1

.field static final K_THEATER:I = 0x9

.field static final K_WORK:I = 0x2

.field private static final LOGGED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MODE_OWNERS:[Ljava/lang/String;

.field private static final NAME_KINDS:[I

.field private static final NAME_WORDS:[[Ljava/lang/String;

.field private static final ON_SINCE:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final PENDING:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final QUEUED:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final READ:Ljava/lang/Runnable;

.field private static final REASON:Ljava/lang/String; = "ControlCenter"

.field private static final TYPE_BEDTIME:I = 0x3

.field private static askedFor:I

.field private static descriptions:Ljava/lang/Object;

.field private static descriptionsTried:Z

.field private static volatile event:Ldev/flexy/controlcenter/FocusModes$Event;

.field private static volatile gen:I

.field private static getModes:Ljava/lang/reflect/Method;

.field private static volatile h24:Z

.field private static installed:Z

.field private static lastLogged:Ljava/lang/String;

.field private static volatile lastManualChecked:Z

.field private static ownBackend:Ljava/lang/Object;

.field private static ownBackendTried:Z

.field private static picked:Z

.field private static volatile secure:Z

.field private static snap:Ldev/flexy/controlcenter/FocusModes$Snapshot;

.field private static version:I


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .prologue
    const/16 v9, 0x9

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 72
    new-array v0, v7, [Ljava/lang/String;

    const-string v1, "\u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0432\u0441\u0435 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u044f"

    aput-object v1, v0, v5

    const-string v1, "Silence all notifications"

    aput-object v1, v0, v6

    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->DND_ABOUT:[Ljava/lang/String;

    .line 91
    const/16 v0, 0xe

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "moon"

    aput-object v1, v0, v5

    const-string v1, "bed"

    aput-object v1, v0, v6

    const-string v1, "focus.work"

    aput-object v1, v0, v7

    const-string v1, "person"

    aput-object v1, v0, v8

    const/4 v1, 0x4

    const-string v2, "car"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "focus.run"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "focus.mindfulness"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "focus.gamecontroller"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "focus.book"

    aput-object v2, v0, v1

    const-string v1, "focus.theater"

    aput-object v1, v0, v9

    const/16 v1, 0xa

    const-string v2, "focus.clock"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "focus.calendar"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "lock"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "focus.other"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->GLYPH:[Ljava/lang/String;

    .line 100
    const/16 v0, 0xe

    new-array v0, v0, [I

    fill-array-data v0, :array_808

    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->COLOR:[I

    .line 110
    const/16 v0, 0xe

    new-array v0, v0, [[Ljava/lang/String;

    sget-object v1, Ldev/flexy/controlcenter/FocusModes;->DND_ABOUT:[Ljava/lang/String;

    aput-object v1, v0, v5

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "\u041e\u0442\u0434\u043e\u0445\u043d\u0438\u0442\u0435 \u0438 \u0432\u044b\u0441\u043f\u0438\u0442\u0435\u0441\u044c"

    aput-object v2, v1, v5

    const-string v2, "Wind down and sleep"

    aput-object v2, v1, v6

    aput-object v1, v0, v6

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "\u0414\u043e\u0432\u0435\u0434\u0438\u0442\u0435 \u0434\u0435\u043b\u043e \u0434\u043e \u043a\u043e\u043d\u0446\u0430"

    aput-object v2, v1, v5

    const-string v2, "Get things done"

    aput-object v2, v1, v6

    aput-object v1, v0, v7

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "\u041e\u0442\u043b\u043e\u0436\u0438\u0442\u0435 \u0440\u0430\u0431\u043e\u0447\u0438\u0435 \u0437\u0430\u0434\u0430\u0447\u0438 \u0438 \u0441\u043e\u0441\u0440\u0435\u0434\u043e\u0442\u043e\u0447\u044c\u0442\u0435\u0441\u044c \u043d\u0430 \u0441\u0435\u0431\u0435"

    aput-object v2, v1, v5

    const-string v2, "Set aside work and focus on yourself"

    aput-object v2, v1, v6

    aput-object v1, v0, v8

    const/4 v1, 0x4

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "\u0421\u043e\u0441\u0440\u0435\u0434\u043e\u0442\u043e\u0447\u044c\u0442\u0435\u0441\u044c \u043d\u0430 \u0434\u043e\u0440\u043e\u0433\u0435"

    aput-object v3, v2, v5

    const-string v3, "Focus on the road"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/4 v1, 0x5

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "\u0421\u043e\u0441\u0440\u0435\u0434\u043e\u0442\u043e\u0447\u044c\u0442\u0435\u0441\u044c \u043d\u0430 \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0435"

    aput-object v3, v2, v5

    const-string v3, "Focus on your workout"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "\u041e\u0442\u0434\u043e\u0445\u043d\u0438\u0442\u0435 \u0438 \u0440\u0430\u0441\u0441\u043b\u0430\u0431\u044c\u0442\u0435\u0441\u044c"

    aput-object v3, v2, v5

    const-string v3, "Rest and unwind"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "\u041d\u0438\u0447\u0442\u043e \u043d\u0435 \u043e\u0442\u0432\u043b\u0435\u043a\u0430\u0435\u0442 \u043e\u0442 \u0438\u0433\u0440\u044b"

    aput-object v3, v2, v5

    const-string v3, "Nothing interrupts your game"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x8

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "\u041f\u043e\u0433\u0440\u0443\u0437\u0438\u0442\u0435\u0441\u044c \u0432 \u0447\u0442\u0435\u043d\u0438\u0435"

    aput-object v3, v2, v5

    const-string v3, "Get lost in a book"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "\u0422\u0438\u0448\u0438\u043d\u0430 \u0432\u043e \u0432\u0440\u0435\u043c\u044f \u043f\u0440\u043e\u0441\u043c\u043e\u0442\u0440\u0430"

    aput-object v2, v1, v5

    const-string v2, "Quiet while you watch"

    aput-object v2, v1, v6

    aput-object v1, v0, v9

    const/16 v1, 0xa

    const/4 v2, 0x0

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const/4 v2, 0x0

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const/4 v2, 0x0

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const/4 v2, 0x0

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->ABOUT:[[Ljava/lang/String;

    .line 324
    new-instance v0, Ldev/flexy/controlcenter/FocusModes$Snapshot;

    new-array v1, v6, [Ldev/flexy/controlcenter/FocusModes$Mode;

    const-wide/16 v2, 0x0

    invoke-static {v5, v2, v3}, Ldev/flexy/controlcenter/FocusModes;->plainDnd(ZJ)Ldev/flexy/controlcenter/FocusModes$Mode;

    move-result-object v2

    aput-object v2, v1, v5

    invoke-direct {v0, v1, v5}, Ldev/flexy/controlcenter/FocusModes$Snapshot;-><init>([Ldev/flexy/controlcenter/FocusModes$Mode;Z)V

    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->snap:Ldev/flexy/controlcenter/FocusModes$Snapshot;

    .line 329
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->ON_SINCE:Ljava/util/HashMap;

    .line 334
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->QUEUED:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 336
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->PENDING:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 340
    sput-boolean v6, Ldev/flexy/controlcenter/FocusModes;->secure:Z

    .line 342
    const/4 v0, -0x1

    sput v0, Ldev/flexy/controlcenter/FocusModes;->askedFor:I

    .line 343
    sput-boolean v6, Ldev/flexy/controlcenter/FocusModes;->h24:Z

    .line 346
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->LOGGED:Ljava/util/Set;

    .line 842
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes$$Lambda$11;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->READ:Ljava/lang/Runnable;

    .line 958
    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "com.samsung.android.app.routines"

    aput-object v1, v0, v5

    const-string v1, "com.samsung.android.forest"

    aput-object v1, v0, v6

    const-string v1, "com.google.android.apps.wellbeing"

    aput-object v1, v0, v7

    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->MODE_OWNERS:[Ljava/lang/String;

    .line 1211
    new-array v0, v9, [I

    fill-array-data v0, :array_828

    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->NAME_KINDS:[I

    .line 1213
    new-array v0, v9, [[Ljava/lang/String;

    const/16 v1, 0x17

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "personal"

    aput-object v2, v1, v5

    const-string v2, "family"

    aput-object v2, v1, v6

    const-string v2, "\u043b\u0438\u0447\u043d*"

    aput-object v2, v1, v7

    const-string v2, "\u043f\u0435\u0440\u0441\u043e\u043d\u0430\u043b\u044c\u043d*"

    aput-object v2, v1, v8

    const/4 v2, 0x4

    const-string v3, "\u0441\u0435\u043c\u044c*"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "\u0441\u0435\u043c\u0435\u0439\u043d*"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "\u043e\u0441\u043e\u0431\u0438\u0441\u0442*"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "personnel*"

    aput-object v3, v1, v2

    const/16 v2, 0x8

    const-string v3, "pers\u00f6nlich*"

    aput-object v3, v1, v2

    const-string v2, "personale"

    aput-object v2, v1, v9

    const/16 v2, 0xa

    const-string v3, "pessoal"

    aput-object v3, v1, v2

    const/16 v2, 0xb

    const-string v3, "osobist*"

    aput-object v3, v1, v2

    const/16 v2, 0xc

    const-string v3, "ki\u015fisel"

    aput-object v3, v1, v2

    const/16 v2, 0xd

    const-string v3, "persoonlijk*"

    aput-object v3, v1, v2

    const/16 v2, 0xe

    const-string v3, "privat*"

    aput-object v3, v1, v2

    const/16 v2, 0xf

    const-string v3, "familia"

    aput-object v3, v1, v2

    const/16 v2, 0x10

    const-string v3, "fam\u00edlia"

    aput-object v3, v1, v2

    const/16 v2, 0x11

    const-string v3, "pribadi"

    aput-object v3, v1, v2

    const/16 v2, 0x12

    const-string v3, "keluarga"

    aput-object v3, v1, v2

    const/16 v2, 0x13

    const-string v3, "~\u0634\u062e\u0635\u064a"

    aput-object v3, v1, v2

    const/16 v2, 0x14

    const-string v3, "~\u0639\u0627\u0626\u0644"

    aput-object v3, v1, v2

    const/16 v2, 0x15

    const-string v3, "~\u4e2a\u4eba"

    aput-object v3, v1, v2

    const/16 v2, 0x16

    const-string v3, "~\uac1c\uc778"

    aput-object v3, v1, v2

    aput-object v1, v0, v5

    const/16 v1, 0x1c

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "sleep*"

    aput-object v2, v1, v5

    const-string v2, "bedtime"

    aput-object v2, v1, v6

    const-string v2, "bed"

    aput-object v2, v1, v7

    const-string v2, "night*"

    aput-object v2, v1, v8

    const/4 v2, 0x4

    const-string v3, "\u0441\u043e\u043d"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "\u0441\u043d\u0430"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "\u0441\u043f\u0430\u0442\u044c"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "\u043d\u043e\u0447\u044c"

    aput-object v3, v1, v2

    const/16 v2, 0x8

    const-string v3, "\u043d\u043e\u0447\u043d*"

    aput-object v3, v1, v2

    const-string v2, "sommeil"

    aput-object v2, v1, v9

    const/16 v2, 0xa

    const-string v3, "dormir"

    aput-object v3, v1, v2

    const/16 v2, 0xb

    const-string v3, "coucher"

    aput-object v3, v1, v2

    const/16 v2, 0xc

    const-string v3, "schlaf*"

    aput-object v3, v1, v2

    const/16 v2, 0xd

    const-string v3, "nachtruhe"

    aput-object v3, v1, v2

    const/16 v2, 0xe

    const-string v3, "sue\u00f1o"

    aput-object v3, v1, v2

    const/16 v2, 0xf

    const-string v3, "sonno"

    aput-object v3, v1, v2

    const/16 v2, 0x10

    const-string v3, "dormire"

    aput-object v3, v1, v2

    const/16 v2, 0x11

    const-string v3, "sono"

    aput-object v3, v1, v2

    const/16 v2, 0x12

    const-string v3, "sen"

    aput-object v3, v1, v2

    const/16 v2, 0x13

    const-string v3, "spanie"

    aput-object v3, v1, v2

    const/16 v2, 0x14

    const-string v3, "uyku*"

    aput-object v3, v1, v2

    const/16 v2, 0x15

    const-string v3, "slaap*"

    aput-object v3, v1, v2

    const/16 v2, 0x16

    const-string v3, "s\u00f6mn"

    aput-object v3, v1, v2

    const/16 v2, 0x17

    const-string v3, "tidur"

    aput-object v3, v1, v2

    const/16 v2, 0x18

    const-string v3, "~\u0646\u0648\u0645"

    aput-object v3, v1, v2

    const/16 v2, 0x19

    const-string v3, "~\u7761\u7720"

    aput-object v3, v1, v2

    const/16 v2, 0x1a

    const-string v3, "~\uc218\uba74"

    aput-object v3, v1, v2

    const/16 v2, 0x1b

    const-string v3, "~\u5c31\u5bdd"

    aput-object v3, v1, v2

    aput-object v1, v0, v6

    const/16 v1, 0x2a

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "exercis*"

    aput-object v2, v1, v5

    const-string v2, "workout*"

    aput-object v2, v1, v6

    const-string v2, "fitness"

    aput-object v2, v1, v7

    const-string v2, "sport*"

    aput-object v2, v1, v8

    const/4 v2, 0x4

    const-string v3, "gym"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "run"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "runn*"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "training*"

    aput-object v3, v1, v2

    const/16 v2, 0x8

    const-string v3, "\u0443\u043f\u0440\u0430\u0436\u043d*"

    aput-object v3, v1, v2

    const-string v2, "\u0441\u043f\u043e\u0440\u0442*"

    aput-object v2, v1, v9

    const/16 v2, 0xa

    const-string v3, "\u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432*"

    aput-object v3, v1, v2

    const/16 v2, 0xb

    const-string v3, "\u0444\u0438\u0442\u043d\u0435\u0441*"

    aput-object v3, v1, v2

    const/16 v2, 0xc

    const-string v3, "\u0431\u0435\u0433*"

    aput-object v3, v1, v2

    const/16 v2, 0xd

    const-string v3, "\u0432\u043f\u0440\u0430\u0432*"

    aput-object v3, v1, v2

    const/16 v2, 0xe

    const-string v3, "\u0442\u0440\u0435\u043d\u0443\u0432\u0430\u043d*"

    aput-object v3, v1, v2

    const/16 v2, 0xf

    const-string v3, "exercice*"

    aput-object v3, v1, v2

    const/16 v2, 0x10

    const-string v3, "entra\u00eenement*"

    aput-object v3, v1, v2

    const/16 v2, 0x11

    const-string v3, "\u00fcbung*"

    aput-object v3, v1, v2

    const/16 v2, 0x12

    const-string v3, "ejercicio*"

    aput-object v3, v1, v2

    const/16 v2, 0x13

    const-string v3, "deporte*"

    aput-object v3, v1, v2

    const/16 v2, 0x14

    const-string v3, "entrenamiento*"

    aput-object v3, v1, v2

    const/16 v2, 0x15

    const-string v3, "esercizi*"

    aput-object v3, v1, v2

    const/16 v2, 0x16

    const-string v3, "allenamento*"

    aput-object v3, v1, v2

    const/16 v2, 0x17

    const-string v3, "exerc\u00edcio*"

    aput-object v3, v1, v2

    const/16 v2, 0x18

    const-string v3, "treino*"

    aput-object v3, v1, v2

    const/16 v2, 0x19

    const-string v3, "\u0107wiczeni*"

    aput-object v3, v1, v2

    const/16 v2, 0x1a

    const-string v3, "trening*"

    aput-object v3, v1, v2

    const/16 v2, 0x1b

    const-string v3, "egzersiz*"

    aput-object v3, v1, v2

    const/16 v2, 0x1c

    const-string v3, "spor"

    aput-object v3, v1, v2

    const/16 v2, 0x1d

    const-string v3, "antrenman*"

    aput-object v3, v1, v2

    const/16 v2, 0x1e

    const-string v3, "oefening*"

    aput-object v3, v1, v2

    const/16 v2, 0x1f

    const-string v3, "tr\u00e4ning*"

    aput-object v3, v1, v2

    const/16 v2, 0x20

    const-string v3, "olahraga"

    aput-object v3, v1, v2

    const/16 v2, 0x21

    const-string v3, "latihan"

    aput-object v3, v1, v2

    const/16 v2, 0x22

    const-string v3, "kebugaran"

    aput-object v3, v1, v2

    const/16 v2, 0x23

    const-string v3, "~\u0631\u064a\u0627\u0636"

    aput-object v3, v1, v2

    const/16 v2, 0x24

    const-string v3, "~\u062a\u0645\u0631\u064a\u0646"

    aput-object v3, v1, v2

    const/16 v2, 0x25

    const-string v3, "~\u062a\u0645\u0627\u0631\u064a\u0646"

    aput-object v3, v1, v2

    const/16 v2, 0x26

    const-string v3, "~\u8fd0\u52a8"

    aput-object v3, v1, v2

    const/16 v2, 0x27

    const-string v3, "~\u5065\u8eab"

    aput-object v3, v1, v2

    const/16 v2, 0x28

    const-string v3, "~\uc6b4\ub3d9"

    aput-object v3, v1, v2

    const/16 v2, 0x29

    const-string v3, "~\u30a8\u30af\u30b5\u30b5\u30a4\u30ba"

    aput-object v3, v1, v2

    aput-object v1, v0, v7

    const/16 v1, 0x22

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "work"

    aput-object v2, v1, v5

    const-string v2, "working"

    aput-object v2, v1, v6

    const-string v2, "workday"

    aput-object v2, v1, v7

    const-string v2, "office*"

    aput-object v2, v1, v8

    const/4 v2, 0x4

    const-string v3, "\u0440\u0430\u0431\u043e\u0442*"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "\u043e\u0444\u0438\u0441*"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "\u0440\u043e\u0431\u043e\u0442*"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "\u043e\u0444\u0456\u0441*"

    aput-object v3, v1, v2

    const/16 v2, 0x8

    const-string v3, "travail*"

    aput-object v3, v1, v2

    const-string v2, "bureau"

    aput-object v2, v1, v9

    const/16 v2, 0xa

    const-string v3, "arbeit*"

    aput-object v3, v1, v2

    const/16 v2, 0xb

    const-string v3, "b\u00fcro"

    aput-object v3, v1, v2

    const/16 v2, 0xc

    const-string v3, "trabajo*"

    aput-object v3, v1, v2

    const/16 v2, 0xd

    const-string v3, "oficina"

    aput-object v3, v1, v2

    const/16 v2, 0xe

    const-string v3, "lavoro"

    aput-object v3, v1, v2

    const/16 v2, 0xf

    const-string v3, "ufficio"

    aput-object v3, v1, v2

    const/16 v2, 0x10

    const-string v3, "trabalho"

    aput-object v3, v1, v2

    const/16 v2, 0x11

    const-string v3, "escrit\u00f3rio"

    aput-object v3, v1, v2

    const/16 v2, 0x12

    const-string v3, "praca"

    aput-object v3, v1, v2

    const/16 v2, 0x13

    const-string v3, "pracy"

    aput-object v3, v1, v2

    const/16 v2, 0x14

    const-string v3, "biuro"

    aput-object v3, v1, v2

    const/16 v2, 0x15

    const-string v3, "\u00e7al\u0131\u015fma*"

    aput-object v3, v1, v2

    const/16 v2, 0x16

    const-string v3, "ofis"

    aput-object v3, v1, v2

    const/16 v2, 0x17

    const-string v3, "werk"

    aput-object v3, v1, v2

    const/16 v2, 0x18

    const-string v3, "kantoor"

    aput-object v3, v1, v2

    const/16 v2, 0x19

    const-string v3, "arbete"

    aput-object v3, v1, v2

    const/16 v2, 0x1a

    const-string v3, "kerja"

    aput-object v3, v1, v2

    const/16 v2, 0x1b

    const-string v3, "bekerja"

    aput-object v3, v1, v2

    const/16 v2, 0x1c

    const-string v3, "pekerjaan"

    aput-object v3, v1, v2

    const/16 v2, 0x1d

    const-string v3, "kantor"

    aput-object v3, v1, v2

    const/16 v2, 0x1e

    const-string v3, "~\u0639\u0645\u0644"

    aput-object v3, v1, v2

    const/16 v2, 0x1f

    const-string v3, "~\u5de5\u4f5c"

    aput-object v3, v1, v2

    const/16 v2, 0x20

    const-string v3, "~\uc5c5\ubb34"

    aput-object v3, v1, v2

    const/16 v2, 0x21

    const-string v3, "~\u4ed5\u4e8b"

    aput-object v3, v1, v2

    aput-object v1, v0, v8

    const/4 v1, 0x4

    const/16 v2, 0x2a

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "driv*"

    aput-object v3, v2, v5

    const-string v3, "car"

    aput-object v3, v2, v6

    const-string v3, "vehicle"

    aput-object v3, v2, v7

    const-string v3, "\u0432\u043e\u0436\u0434*"

    aput-object v3, v2, v8

    const/4 v3, 0x4

    const-string v4, "\u0430\u0432\u0442\u043e"

    aput-object v4, v2, v3

    const/4 v3, 0x5

    const-string v4, "\u0430\u0432\u0442\u043e\u043c\u043e\u0431*"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "\u043c\u0430\u0448\u0438\u043d*"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "\u0434\u043e\u0440\u043e\u0433*"

    aput-object v4, v2, v3

    const/16 v3, 0x8

    const-string v4, "\u0440\u0443\u043b\u0435\u043c*"

    aput-object v4, v2, v3

    const-string v3, "\u0440\u0443\u043b\u044c"

    aput-object v3, v2, v9

    const/16 v3, 0xa

    const-string v4, "\u0432\u043e\u0434\u0456\u043d\u043d*"

    aput-object v4, v2, v3

    const/16 v3, 0xb

    const-string v4, "\u043a\u0435\u0440\u043c\u043e*"

    aput-object v4, v2, v3

    const/16 v3, 0xc

    const-string v4, "conduite"

    aput-object v4, v2, v3

    const/16 v3, 0xd

    const-string v4, "conduire"

    aput-object v4, v2, v3

    const/16 v3, 0xe

    const-string v4, "voiture"

    aput-object v4, v2, v3

    const/16 v3, 0xf

    const-string v4, "fahr*"

    aput-object v4, v2, v3

    const/16 v3, 0x10

    const-string v4, "autofahr*"

    aput-object v4, v2, v3

    const/16 v3, 0x11

    const-string v4, "auto"

    aput-object v4, v2, v3

    const/16 v3, 0x12

    const-string v4, "conducci\u00f3n"

    aput-object v4, v2, v3

    const/16 v3, 0x13

    const-string v4, "conducir"

    aput-object v4, v2, v3

    const/16 v3, 0x14

    const-string v4, "coche"

    aput-object v4, v2, v3

    const/16 v3, 0x15

    const-string v4, "guida"

    aput-object v4, v2, v3

    const/16 v3, 0x16

    const-string v4, "guidare"

    aput-object v4, v2, v3

    const/16 v3, 0x17

    const-string v4, "condu\u00e7\u00e3o"

    aput-object v4, v2, v3

    const/16 v3, 0x18

    const-string v4, "dirigir"

    aput-object v4, v2, v3

    const/16 v3, 0x19

    const-string v4, "jazda"

    aput-object v4, v2, v3

    const/16 v3, 0x1a

    const-string v4, "samoch\u00f3d*"

    aput-object v4, v2, v3

    const/16 v3, 0x1b

    const-string v4, "prowadzeni*"

    aput-object v4, v2, v3

    const/16 v3, 0x1c

    const-string v4, "s\u00fcr\u00fc\u015f"

    aput-object v4, v2, v3

    const/16 v3, 0x1d

    const-string v4, "araba"

    aput-object v4, v2, v3

    const/16 v3, 0x1e

    const-string v4, "rijden"

    aput-object v4, v2, v3

    const/16 v3, 0x1f

    const-string v4, "bilk\u00f6rning"

    aput-object v4, v2, v3

    const/16 v3, 0x20

    const-string v4, "mengemudi"

    aput-object v4, v2, v3

    const/16 v3, 0x21

    const-string v4, "berkendara"

    aput-object v4, v2, v3

    const/16 v3, 0x22

    const-string v4, "menyetir"

    aput-object v4, v2, v3

    const/16 v3, 0x23

    const-string v4, "mobil"

    aput-object v4, v2, v3

    const/16 v3, 0x24

    const-string v4, "~\u0642\u064a\u0627\u062f\u0629"

    aput-object v4, v2, v3

    const/16 v3, 0x25

    const-string v4, "~\u0633\u064a\u0627\u0631\u0629"

    aput-object v4, v2, v3

    const/16 v3, 0x26

    const-string v4, "~\u9a7e\u9a76"

    aput-object v4, v2, v3

    const/16 v3, 0x27

    const-string v4, "~\u99d5\u99db"

    aput-object v4, v2, v3

    const/16 v3, 0x28

    const-string v4, "~\uc6b4\uc804"

    aput-object v4, v2, v3

    const/16 v3, 0x29

    const-string v4, "~\u904b\u8ee2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const/16 v2, 0x22

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "relax*"

    aput-object v3, v2, v5

    const-string v3, "mindful*"

    aput-object v3, v2, v6

    const-string v3, "meditat*"

    aput-object v3, v2, v7

    const-string v3, "calm"

    aput-object v3, v2, v8

    const/4 v3, 0x4

    const-string v4, "yoga"

    aput-object v4, v2, v3

    const/4 v3, 0x5

    const-string v4, "\u043e\u0442\u0434\u044b\u0445*"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "\u0440\u0435\u043b\u0430\u043a\u0441*"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "\u0440\u0430\u0441\u0441\u043b\u0430\u0431*"

    aput-object v4, v2, v3

    const/16 v3, 0x8

    const-string v4, "\u043c\u0435\u0434\u0438\u0442*"

    aput-object v4, v2, v3

    const-string v3, "\u043e\u0441\u043e\u0437\u043d\u0430\u043d*"

    aput-object v3, v2, v9

    const/16 v3, 0xa

    const-string v4, "\u0439\u043e\u0433*"

    aput-object v4, v2, v3

    const/16 v3, 0xb

    const-string v4, "\u0432\u0456\u0434\u043f\u043e\u0447\u0438\u043d*"

    aput-object v4, v2, v3

    const/16 v3, 0xc

    const-string v4, "d\u00e9tente"

    aput-object v4, v2, v3

    const/16 v3, 0xd

    const-string v4, "repos"

    aput-object v4, v2, v3

    const/16 v3, 0xe

    const-string v4, "m\u00e9ditation"

    aput-object v4, v2, v3

    const/16 v3, 0xf

    const-string v4, "entspann*"

    aput-object v4, v2, v3

    const/16 v3, 0x10

    const-string v4, "relaj*"

    aput-object v4, v2, v3

    const/16 v3, 0x11

    const-string v4, "descanso"

    aput-object v4, v2, v3

    const/16 v3, 0x12

    const-string v4, "rilass*"

    aput-object v4, v2, v3

    const/16 v3, 0x13

    const-string v4, "relaxar"

    aput-object v4, v2, v3

    const/16 v3, 0x14

    const-string v4, "relaks*"

    aput-object v4, v2, v3

    const/16 v3, 0x15

    const-string v4, "odpoczyn*"

    aput-object v4, v2, v3

    const/16 v3, 0x16

    const-string v4, "rahatla*"

    aput-object v4, v2, v3

    const/16 v3, 0x17

    const-string v4, "dinlen*"

    aput-object v4, v2, v3

    const/16 v3, 0x18

    const-string v4, "ontspan*"

    aput-object v4, v2, v3

    const/16 v3, 0x19

    const-string v4, "avkoppling"

    aput-object v4, v2, v3

    const/16 v3, 0x1a

    const-string v4, "santai"

    aput-object v4, v2, v3

    const/16 v3, 0x1b

    const-string v4, "bersantai"

    aput-object v4, v2, v3

    const/16 v3, 0x1c

    const-string v4, "meditasi"

    aput-object v4, v2, v3

    const/16 v3, 0x1d

    const-string v4, "~\u0627\u0633\u062a\u0631\u062e\u0627\u0621"

    aput-object v4, v2, v3

    const/16 v3, 0x1e

    const-string v4, "~\u062a\u0623\u0645\u0644"

    aput-object v4, v2, v3

    const/16 v3, 0x1f

    const-string v4, "~\u653e\u677e"

    aput-object v4, v2, v3

    const/16 v3, 0x20

    const-string v4, "~\ud734\uc2dd"

    aput-object v4, v2, v3

    const/16 v3, 0x21

    const-string v4, "~\u30ea\u30e9\u30c3\u30af\u30b9"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const/16 v2, 0x1b

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "game*"

    aput-object v3, v2, v5

    const-string v3, "gaming"

    aput-object v3, v2, v6

    const-string v3, "gamer*"

    aput-object v3, v2, v7

    const-string v3, "\u0438\u0433\u0440*"

    aput-object v3, v2, v8

    const/4 v3, 0x4

    const-string v4, "\u0456\u0433\u0440*"

    aput-object v4, v2, v3

    const/4 v3, 0x5

    const-string v4, "\u0433\u0440\u0430"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "jeu"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "jeux"

    aput-object v4, v2, v3

    const/16 v3, 0x8

    const-string v4, "spiel*"

    aput-object v4, v2, v3

    const-string v3, "juego*"

    aput-object v3, v2, v9

    const/16 v3, 0xa

    const-string v4, "jugar"

    aput-object v4, v2, v3

    const/16 v3, 0xb

    const-string v4, "gioc*"

    aput-object v4, v2, v3

    const/16 v3, 0xc

    const-string v4, "jogo*"

    aput-object v4, v2, v3

    const/16 v3, 0xd

    const-string v4, "jogar"

    aput-object v4, v2, v3

    const/16 v3, 0xe

    const-string v4, "gra"

    aput-object v4, v2, v3

    const/16 v3, 0xf

    const-string v4, "gry"

    aput-object v4, v2, v3

    const/16 v3, 0x10

    const-string v4, "gier"

    aput-object v4, v2, v3

    const/16 v3, 0x11

    const-string v4, "oyun*"

    aput-object v4, v2, v3

    const/16 v3, 0x12

    const-string v4, "spel"

    aput-object v4, v2, v3

    const/16 v3, 0x13

    const-string v4, "permainan"

    aput-object v4, v2, v3

    const/16 v3, 0x14

    const-string v4, "gim"

    aput-object v4, v2, v3

    const/16 v3, 0x15

    const-string v4, "~\u0623\u0644\u0639\u0627\u0628"

    aput-object v4, v2, v3

    const/16 v3, 0x16

    const-string v4, "~\u0644\u0639\u0628"

    aput-object v4, v2, v3

    const/16 v3, 0x17

    const-string v4, "~\u6e38\u620f"

    aput-object v4, v2, v3

    const/16 v3, 0x18

    const-string v4, "~\u904a\u6232"

    aput-object v4, v2, v3

    const/16 v3, 0x19

    const-string v4, "~\uac8c\uc784"

    aput-object v4, v2, v3

    const/16 v3, 0x1a

    const-string v4, "~\u30b2\u30fc\u30e0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const/16 v2, 0x25

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "read"

    aput-object v3, v2, v5

    const-string v3, "reading"

    aput-object v3, v2, v6

    const-string v3, "book*"

    aput-object v3, v2, v7

    const-string v3, "\u0447\u0442\u0435\u043d\u0438*"

    aput-object v3, v2, v8

    const/4 v3, 0x4

    const-string v4, "\u043a\u043d\u0438\u0433*"

    aput-object v4, v2, v3

    const/4 v3, 0x5

    const-string v4, "\u0447\u0438\u0442\u0430\u0442*"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "\u0447\u0438\u0442\u0430\u043d\u043d*"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "lecture"

    aput-object v4, v2, v3

    const/16 v3, 0x8

    const-string v4, "livre*"

    aput-object v4, v2, v3

    const-string v3, "lire"

    aput-object v3, v2, v9

    const/16 v3, 0xa

    const-string v4, "lesen"

    aput-object v4, v2, v3

    const/16 v3, 0xb

    const-string v4, "buch"

    aput-object v4, v2, v3

    const/16 v3, 0xc

    const-string v4, "b\u00fccher"

    aput-object v4, v2, v3

    const/16 v3, 0xd

    const-string v4, "lekt\u00fcre"

    aput-object v4, v2, v3

    const/16 v3, 0xe

    const-string v4, "lectura"

    aput-object v4, v2, v3

    const/16 v3, 0xf

    const-string v4, "leer"

    aput-object v4, v2, v3

    const/16 v3, 0x10

    const-string v4, "libro*"

    aput-object v4, v2, v3

    const/16 v3, 0x11

    const-string v4, "lettura"

    aput-object v4, v2, v3

    const/16 v3, 0x12

    const-string v4, "leggere"

    aput-object v4, v2, v3

    const/16 v3, 0x13

    const-string v4, "leitura"

    aput-object v4, v2, v3

    const/16 v3, 0x14

    const-string v4, "ler"

    aput-object v4, v2, v3

    const/16 v3, 0x15

    const-string v4, "livro*"

    aput-object v4, v2, v3

    const/16 v3, 0x16

    const-string v4, "czytani*"

    aput-object v4, v2, v3

    const/16 v3, 0x17

    const-string v4, "ksi\u0105\u017ck*"

    aput-object v4, v2, v3

    const/16 v3, 0x18

    const-string v4, "okuma"

    aput-object v4, v2, v3

    const/16 v3, 0x19

    const-string v4, "kitap*"

    aput-object v4, v2, v3

    const/16 v3, 0x1a

    const-string v4, "lezen"

    aput-object v4, v2, v3

    const/16 v3, 0x1b

    const-string v4, "l\u00e4sning"

    aput-object v4, v2, v3

    const/16 v3, 0x1c

    const-string v4, "membaca"

    aput-object v4, v2, v3

    const/16 v3, 0x1d

    const-string v4, "baca"

    aput-object v4, v2, v3

    const/16 v3, 0x1e

    const-string v4, "buku"

    aput-object v4, v2, v3

    const/16 v3, 0x1f

    const-string v4, "~\u0642\u0631\u0627\u0621\u0629"

    aput-object v4, v2, v3

    const/16 v3, 0x20

    const-string v4, "~\u0643\u062a\u0627\u0628"

    aput-object v4, v2, v3

    const/16 v3, 0x21

    const-string v4, "~\u9605\u8bfb"

    aput-object v4, v2, v3

    const/16 v3, 0x22

    const-string v4, "~\u95b1\u8b80"

    aput-object v4, v2, v3

    const/16 v3, 0x23

    const-string v4, "~\ub3c5\uc11c"

    aput-object v4, v2, v3

    const/16 v3, 0x24

    const-string v4, "~\u8aad\u66f8"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const/16 v2, 0x1f

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "theat*"

    aput-object v3, v2, v5

    const-string v3, "theatr*"

    aput-object v3, v2, v6

    const-string v3, "movie*"

    aput-object v3, v2, v7

    const-string v3, "cinema*"

    aput-object v3, v2, v8

    const/4 v3, 0x4

    const-string v4, "film*"

    aput-object v4, v2, v3

    const/4 v3, 0x5

    const-string v4, "\u0442\u0435\u0430\u0442\u0440*"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "\u043a\u0438\u043d\u043e*"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "\u0444\u0438\u043b\u044c\u043c*"

    aput-object v4, v2, v3

    const/16 v3, 0x8

    const-string v4, "\u043a\u0456\u043d\u043e*"

    aput-object v4, v2, v3

    const-string v3, "\u0444\u0456\u043b\u044c\u043c*"

    aput-object v3, v2, v9

    const/16 v3, 0xa

    const-string v4, "th\u00e9\u00e2tre"

    aput-object v4, v2, v3

    const/16 v3, 0xb

    const-string v4, "cin\u00e9ma"

    aput-object v4, v2, v3

    const/16 v3, 0xc

    const-string v4, "kino*"

    aput-object v4, v2, v3

    const/16 v3, 0xd

    const-string v4, "teatro*"

    aput-object v4, v2, v3

    const/16 v3, 0xe

    const-string v4, "cine"

    aput-object v4, v2, v3

    const/16 v3, 0xf

    const-string v4, "pel\u00edcula*"

    aput-object v4, v2, v3

    const/16 v3, 0x10

    const-string v4, "teatr*"

    aput-object v4, v2, v3

    const/16 v3, 0x11

    const-string v4, "tiyatro*"

    aput-object v4, v2, v3

    const/16 v3, 0x12

    const-string v4, "sinema*"

    aput-object v4, v2, v3

    const/16 v3, 0x13

    const-string v4, "bioscoop"

    aput-object v4, v2, v3

    const/16 v3, 0x14

    const-string v4, "teater"

    aput-object v4, v2, v3

    const/16 v3, 0x15

    const-string v4, "bioskop"

    aput-object v4, v2, v3

    const/16 v3, 0x16

    const-string v4, "~\u0645\u0633\u0631\u062d"

    aput-object v4, v2, v3

    const/16 v3, 0x17

    const-string v4, "~\u0633\u064a\u0646\u0645\u0627"

    aput-object v4, v2, v3

    const/16 v3, 0x18

    const-string v4, "~\u0623\u0641\u0644\u0627\u0645"

    aput-object v4, v2, v3

    const/16 v3, 0x19

    const-string v4, "~\u5267\u9662"

    aput-object v4, v2, v3

    const/16 v3, 0x1a

    const-string v4, "~\u5f71\u9662"

    aput-object v4, v2, v3

    const/16 v3, 0x1b

    const-string v4, "~\u5287\u9662"

    aput-object v4, v2, v3

    const/16 v3, 0x1c

    const-string v4, "~\uadf9\uc7a5"

    aput-object v4, v2, v3

    const/16 v3, 0x1d

    const-string v4, "~\u6620\u753b"

    aput-object v4, v2, v3

    const/16 v3, 0x1e

    const-string v4, "~\u30b7\u30a2\u30bf\u30fc"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->NAME_WORDS:[[Ljava/lang/String;

    return-void

    .line 100
    nop

    :array_808
    .array-data 4
        -0xa4b00b
        -0xa4b00b
        -0xff3c30
        -0x50ad22
        -0xff7701
        -0xcb38a7
        -0xcf4f39
        -0xa7a92a
        -0x6b00
        -0x167c3
        -0x828501
        -0xc4d0
        -0x71716d
        -0xff7701
    .end array-data

    .line 1211
    :array_828
    .array-data 4
        0x3
        0x1
        0x5
        0x2
        0x4
        0x6
        0x7
        0x8
        0x9
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 354
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 355
    return-void
.end method

.method static aboutOf(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 598
    if-ltz p0, :cond_10

    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->ABOUT:[[Ljava/lang/String;

    array-length v0, v0

    if-ge p0, v0, :cond_10

    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->ABOUT:[[Ljava/lang/String;

    aget-object v0, v0, p0

    invoke-static {v0}, Ldev/flexy/controlcenter/Lang;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_f
    return-object v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method private static absorb(Ldev/flexy/controlcenter/FocusModes$Mode;Ldev/flexy/controlcenter/FocusModes$Mode;)V
    .registers 11

    .prologue
    const/4 v3, 0x0

    const/16 v8, 0xd

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1062
    iget-boolean v4, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    .line 1063
    iget-boolean v0, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-nez v0, :cond_94

    iget-boolean v0, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-nez v0, :cond_94

    iget-object v0, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    if-eqz v0, :cond_94

    iget-object v0, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    iget-object v5, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    .line 1064
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_94

    move v0, v1

    .line 1065
    :goto_1e
    new-instance v5, Ljava/util/ArrayList;

    const/4 v6, 0x2

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 1066
    iget-object v6, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    if-eqz v6, :cond_2d

    iget-object v6, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-static {v5, v6}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 1067
    :cond_2d
    iget-object v6, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    if-eqz v6, :cond_36

    iget-object v6, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-static {v5, v6}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 1068
    :cond_36
    if-eqz v0, :cond_96

    .line 1069
    invoke-virtual {p1}, Ldev/flexy/controlcenter/FocusModes$Mode;->copy()Ldev/flexy/controlcenter/FocusModes$Mode;

    move-result-object v0

    .line 1070
    iput-object v3, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    .line 1071
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1075
    :goto_41
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9e

    move-object v0, v3

    :goto_48
    iput-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    .line 1076
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    iget-boolean v2, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    or-int/2addr v0, v2

    iput-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    .line 1077
    iget-wide v2, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->lastUsed:J

    iget-wide v6, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->lastUsed:J

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->lastUsed:J

    .line 1078
    iget-boolean v0, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-eqz v0, :cond_65

    iget-boolean v0, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->filters:Z

    if-eqz v0, :cond_65

    iput-boolean v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->filters:Z

    .line 1079
    :cond_65
    if-nez v4, :cond_73

    iget-boolean v0, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-eqz v0, :cond_73

    .line 1080
    iget-object v0, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->activeText:Ljava/lang/String;

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->activeText:Ljava/lang/String;

    .line 1081
    iget-wide v0, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->until:J

    iput-wide v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->until:J

    .line 1083
    :cond_73
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-nez v0, :cond_93

    iget v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    if-ne v0, v8, :cond_93

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->mask:Landroid/graphics/Bitmap;

    if-nez v0, :cond_93

    iget v0, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    if-eq v0, v8, :cond_93

    iget v0, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    if-eqz v0, :cond_93

    .line 1085
    iget v0, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    iput v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    .line 1086
    iget-object v0, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->glyph:Ljava/lang/String;

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->glyph:Ljava/lang/String;

    .line 1087
    iget v0, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->color:I

    iput v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->color:I

    .line 1089
    :cond_93
    return-void

    :cond_94
    move v0, v2

    .line 1064
    goto :goto_1e

    .line 1073
    :cond_96
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->selfActive:Z

    iget-boolean v6, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->selfActive:Z

    or-int/2addr v0, v6

    iput-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->selfActive:Z

    goto :goto_41

    .line 1075
    :cond_9e
    new-array v0, v2, [Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ldev/flexy/controlcenter/FocusModes$Mode;

    goto :goto_48
.end method

.method static synthetic access$000(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3

    .prologue
    .line 67
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/FocusModes;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$100()[[Ljava/lang/String;
    .registers 1

    .prologue
    .line 67
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->NAME_WORDS:[[Ljava/lang/String;

    return-object v0
.end method

.method static activate(Ldev/flexy/controlcenter/FocusModes$Mode;J)V
    .registers 16

    .prologue
    const-wide/16 v2, 0x0

    const/4 v12, 0x1

    const/4 v5, 0x0

    .line 493
    sget-object v6, Ldev/flexy/controlcenter/FocusModes;->snap:Ldev/flexy/controlcenter/FocusModes$Snapshot;

    .line 494
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ldev/flexy/controlcenter/FocusModes$Snapshot;->find(Ljava/lang/String;)Ldev/flexy/controlcenter/FocusModes$Mode;

    move-result-object v0

    .line 495
    if-nez v0, :cond_95

    .line 497
    :goto_e
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 498
    iget-object v8, v6, Ldev/flexy/controlcenter/FocusModes$Snapshot;->modes:[Ldev/flexy/controlcenter/FocusModes$Mode;

    array-length v9, v8

    move v4, v5

    :goto_17
    if-ge v4, v9, :cond_63

    aget-object v0, v8, v4

    .line 499
    invoke-virtual {v0}, Ldev/flexy/controlcenter/FocusModes$Mode;->copy()Ldev/flexy/controlcenter/FocusModes$Mode;

    move-result-object v10

    .line 500
    if-eq v0, p0, :cond_2b

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    iget-object v11, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4e

    .line 501
    :cond_2b
    iput-boolean v12, v10, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    .line 502
    iput-boolean v12, v10, Ldev/flexy/controlcenter/FocusModes$Mode;->selfActive:Z

    .line 503
    cmp-long v0, p1, v2

    if-lez v0, :cond_47

    move-wide v0, p1

    :goto_34
    iput-wide v0, v10, Ldev/flexy/controlcenter/FocusModes$Mode;->until:J

    .line 504
    cmp-long v0, p1, v2

    if-lez v0, :cond_49

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/FocusModes;->untilText(J)Ljava/lang/String;

    move-result-object v0

    :goto_3e
    iput-object v0, v10, Ldev/flexy/controlcenter/FocusModes$Mode;->activeText:Ljava/lang/String;

    .line 511
    :cond_40
    :goto_40
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 498
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_17

    :cond_47
    move-wide v0, v2

    .line 503
    goto :goto_34

    .line 504
    :cond_49
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->on()Ljava/lang/String;

    move-result-object v0

    goto :goto_3e

    .line 505
    :cond_4e
    iget-boolean v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-eqz v1, :cond_40

    iget-boolean v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-eqz v1, :cond_40

    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-eqz v1, :cond_40

    .line 508
    invoke-virtual {v0}, Ldev/flexy/controlcenter/FocusModes$Mode;->twinOn()Z

    move-result v0

    iput-boolean v0, v10, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    .line 509
    iput-boolean v5, v10, Ldev/flexy/controlcenter/FocusModes$Mode;->selfActive:Z

    goto :goto_40

    .line 513
    :cond_63
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-eqz v0, :cond_6c

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    invoke-static {v0, v12}, Ldev/flexy/controlcenter/FocusRoutines;->expect(Ljava/lang/String;Z)V

    .line 514
    :cond_6c
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->ON_SINCE:Ljava/util/HashMap;

    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 515
    new-instance v1, Ldev/flexy/controlcenter/FocusModes$Snapshot;

    new-array v0, v5, [Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ldev/flexy/controlcenter/FocusModes$Mode;

    iget-boolean v2, v6, Ldev/flexy/controlcenter/FocusModes$Snapshot;->real:Z

    invoke-direct {v1, v0, v2}, Ldev/flexy/controlcenter/FocusModes$Snapshot;-><init>([Ldev/flexy/controlcenter/FocusModes$Mode;Z)V

    invoke-static {v1}, Ldev/flexy/controlcenter/FocusModes;->optimistic(Ldev/flexy/controlcenter/FocusModes$Snapshot;)V

    .line 516
    invoke-static {p1, p2, p0}, Ldev/flexy/controlcenter/FocusModes$$Lambda$3;->lambdaFactory$(JLdev/flexy/controlcenter/FocusModes$Mode;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->background(Ljava/lang/Runnable;)V

    .line 528
    return-void

    :cond_95
    move-object p0, v0

    goto/16 :goto_e
.end method

.method static appendTime(Ljava/lang/StringBuilder;Ljava/util/Calendar;)V
    .registers 9

    .prologue
    const/16 v6, 0x30

    const/16 v5, 0xa

    const/16 v1, 0xc

    .line 733
    const/16 v0, 0xb

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result v2

    .line 734
    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result v3

    .line 735
    invoke-static {}, Ldev/flexy/controlcenter/Lang;->lang()I

    move-result v4

    .line 736
    sget-boolean v0, Ldev/flexy/controlcenter/FocusModes;->h24:Z

    if-eqz v0, :cond_42

    .line 737
    if-ge v2, v5, :cond_1d

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 738
    :cond_1d
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 743
    :goto_20
    const/4 v0, 0x5

    if-ne v4, v0, :cond_4e

    const/16 v0, 0x2e

    :goto_25
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 744
    if-ge v3, v5, :cond_2d

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 745
    :cond_2d
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 746
    sget-boolean v0, Ldev/flexy/controlcenter/FocusModes;->h24:Z

    if-nez v0, :cond_41

    .line 747
    if-ge v2, v1, :cond_51

    const/4 v0, 0x1

    .line 748
    :goto_37
    packed-switch v4, :pswitch_data_6c

    .line 756
    :pswitch_3a
    if-eqz v0, :cond_69

    const-string v0, " AM"

    :goto_3e
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 760
    :cond_41
    :goto_41
    return-void

    .line 740
    :cond_42
    rem-int/lit8 v0, v2, 0xc

    if-nez v0, :cond_4b

    move v0, v1

    .line 741
    :goto_47
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_20

    .line 740
    :cond_4b
    rem-int/lit8 v0, v2, 0xc

    goto :goto_47

    .line 743
    :cond_4e
    const/16 v0, 0x3a

    goto :goto_25

    .line 747
    :cond_51
    const/4 v0, 0x0

    goto :goto_37

    .line 750
    :pswitch_53
    if-eqz v0, :cond_5b

    const-string v0, " a.\u00a0m."

    :goto_57
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_41

    :cond_5b
    const-string v0, " p.\u00a0m."

    goto :goto_57

    .line 753
    :pswitch_5e
    if-eqz v0, :cond_66

    const-string v0, " \u0635"

    :goto_62
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_41

    :cond_66
    const-string v0, " \u0645"

    goto :goto_62

    .line 756
    :cond_69
    const-string v0, " PM"

    goto :goto_3e

    .line 748
    :pswitch_data_6c
    .packed-switch 0x3
        :pswitch_53
        :pswitch_3a
        :pswitch_3a
        :pswitch_5e
    .end packed-switch
.end method

.method private static backend(Landroid/content/Context;)Ljava/lang/Object;
    .registers 5

    .prologue
    const/4 v1, 0x1

    .line 1093
    invoke-static {}, Ldev/flexy/controlcenter/Sys;->zenModes()Ljava/lang/Object;

    move-result-object v0

    .line 1094
    if-eqz v0, :cond_8

    .line 1105
    :goto_7
    return-object v0

    .line 1095
    :cond_8
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->ownBackend:Ljava/lang/Object;

    if-nez v0, :cond_10

    sget-boolean v0, Ldev/flexy/controlcenter/FocusModes;->ownBackendTried:Z

    if-eqz v0, :cond_13

    :cond_10
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->ownBackend:Ljava/lang/Object;

    goto :goto_7

    .line 1096
    :cond_13
    sput-boolean v1, Ldev/flexy/controlcenter/FocusModes;->ownBackendTried:Z

    .line 1098
    :try_start_15
    const-string v0, "com.android.settingslib.notification.modes.ZenModesBackend"

    const/4 v1, 0x0

    invoke-static {}, Ldev/flexy/controlcenter/Sys;->classLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-static {v0, v1, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 1099
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    const-class v3, Landroid/content/Context;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 1100
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->ownBackend:Ljava/lang/Object;
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_38} :catch_3b

    .line 1105
    :goto_38
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->ownBackend:Ljava/lang/Object;

    goto :goto_7

    .line 1102
    :catch_3b
    move-exception v0

    .line 1103
    const-string v1, "focus: no ZenModesBackend"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_38
.end method

.method private static background(Ljava/lang/Runnable;)V
    .registers 3

    .prologue
    .line 825
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v0

    .line 826
    if-nez v0, :cond_7

    .line 840
    :goto_6
    return-void

    .line 827
    :cond_7
    sget-object v1, Ldev/flexy/controlcenter/FocusModes;->PENDING:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 828
    invoke-static {p0}, Ldev/flexy/controlcenter/FocusModes$$Lambda$6;->lambdaFactory$(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_6
.end method

.method static changed()V
    .registers 4

    .prologue
    .line 438
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_1f

    move-result-object v0

    .line 442
    if-eqz v0, :cond_c

    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_d

    .line 444
    :cond_c
    :goto_c
    return-void

    .line 443
    :cond_d
    sget-object v1, Ldev/flexy/controlcenter/FocusModes;->QUEUED:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_c

    sget-object v1, Ldev/flexy/controlcenter/FocusModes;->READ:Ljava/lang/Runnable;

    const-wide/16 v2, 0x50

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_c

    .line 439
    :catch_1f
    move-exception v0

    goto :goto_c
.end method

.method static colorOf(I)I
    .registers 2

    .prologue
    .line 593
    if-ltz p0, :cond_c

    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->COLOR:[I

    array-length v0, v0

    if-ge p0, v0, :cond_c

    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->COLOR:[I

    aget v0, v0, p0

    :goto_b
    return v0

    :cond_c
    const v0, -0xff7701

    goto :goto_b
.end method

.method private static condition(Landroid/net/Uri;Z)Landroid/service/notification/Condition;
    .registers 7

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 1684
    if-eqz p1, :cond_5

    move v1, v0

    .line 1686
    :cond_5
    :try_start_5
    const-class v0, Landroid/service/notification/Condition;

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Landroid/net/Uri;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const/4 v3, 0x3

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 1688
    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v3, 0x1

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/service/notification/Condition;
    :try_end_42
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_42} :catch_43

    .line 1690
    :goto_42
    return-object v0

    .line 1689
    :catch_43
    move-exception v0

    .line 1690
    new-instance v0, Landroid/service/notification/Condition;

    const-string v2, ""

    invoke-direct {v0, p0, v2, v1}, Landroid/service/notification/Condition;-><init>(Landroid/net/Uri;Ljava/lang/String;I)V

    goto :goto_42
.end method

.method private static countdown(Landroid/content/Context;J)Landroid/net/Uri;
    .registers 12

    .prologue
    const/4 v1, 0x0

    .line 1696
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1698
    const-wide/32 v4, 0xea60

    add-long/2addr v4, v2

    cmp-long v0, p1, v4

    if-gez v0, :cond_12

    const-wide/32 v4, 0xea60

    add-long p1, v2, v4

    .line 1699
    :cond_12
    const-wide/16 v4, 0x1

    sub-long v2, p1, v2

    const-wide/32 v6, 0xea5f

    add-long/2addr v2, v6

    const-wide/32 v6, 0xea60

    div-long/2addr v2, v6

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    .line 1702
    :try_start_23
    const-class v0, Landroid/app/ActivityManager;

    const-string v3, "getCurrentUser"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1703
    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_112

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_3f
    .catch Ljava/lang/Throwable; {:try_start_23 .. :try_end_3f} :catch_99

    move-result v0

    .line 1707
    :goto_40
    :try_start_40
    const-string v1, "android.service.notification.ZenModeConfig"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_40 .. :try_end_45} :catch_dc

    move-result-object v1

    .line 1710
    :try_start_46
    const-string v3, "toTimeCondition"

    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Landroid/content/Context;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    const/4 v5, 0x2

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    const/4 v5, 0x3

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    const/4 v5, 0x4

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x5

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object p0, v5, v6

    const/4 v6, 0x1

    .line 1711
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    aput-object v7, v5, v6

    const/4 v6, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v6

    const/4 v6, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v6

    const/4 v6, 0x4

    const/4 v7, 0x1

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8f
    .catch Ljava/lang/NoSuchMethodException; {:try_start_46 .. :try_end_8f} :catch_9c
    .catch Ljava/lang/Throwable; {:try_start_46 .. :try_end_8f} :catch_dc

    move-result-object v0

    .line 1716
    :goto_90
    :try_start_90
    instance-of v1, v0, Landroid/service/notification/Condition;

    if-eqz v1, :cond_e2

    check-cast v0, Landroid/service/notification/Condition;

    iget-object v0, v0, Landroid/service/notification/Condition;->id:Landroid/net/Uri;

    .line 1721
    :goto_98
    return-object v0

    .line 1704
    :catch_99
    move-exception v0

    move v0, v1

    goto :goto_40

    .line 1712
    :catch_9c
    move-exception v3

    .line 1713
    const-string v3, "toTimeCondition"

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Landroid/content/Context;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    const/4 v5, 0x2

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    const/4 v5, 0x3

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p0, v4, v5

    const/4 v5, 0x1

    .line 1714
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, v5

    const/4 v2, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v2

    const/4 v0, 0x3

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v4, v0

    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_da
    .catch Ljava/lang/Throwable; {:try_start_90 .. :try_end_da} :catch_dc

    move-result-object v0

    goto :goto_90

    .line 1717
    :catch_dc
    move-exception v0

    .line 1718
    const-string v1, "focus toTimeCondition"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1721
    :cond_e2
    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v1, "condition"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "android"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "countdown"

    .line 1722
    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "alarm"

    .line 1723
    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "false"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    goto :goto_98

    :cond_112
    move v0, v1

    goto/16 :goto_40
.end method

.method private static countdownEnd(Landroid/net/Uri;)J
    .registers 8

    .prologue
    const-wide/16 v2, 0x0

    .line 1449
    if-nez p0, :cond_6

    move-wide v0, v2

    .line 1466
    :goto_5
    return-wide v0

    .line 1451
    :cond_6
    :try_start_6
    const-string v0, "android.service.notification.ZenModeConfig"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1452
    const-string v1, "tryParseCountdownConditionId"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Landroid/net/Uri;

    aput-object v6, v4, v5

    invoke-virtual {v0, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p0, v4, v5

    invoke-virtual {v0, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1453
    instance-of v1, v0, Ljava/lang/Long;

    if-eqz v1, :cond_3c

    const-wide/16 v4, 0x0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J
    :try_end_34
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_34} :catch_36

    move-result-wide v0

    goto :goto_5

    .line 1454
    :catch_36
    move-exception v0

    .line 1455
    const-string v1, "focus countdown parse"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1459
    :cond_3c
    :try_start_3c
    invoke-virtual {p0}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    .line 1460
    const-string v1, "condition"

    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_79

    const-string v1, "android"

    invoke-virtual {p0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_79

    .line 1461
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v4, 0x2

    if-lt v1, v4, :cond_79

    const-string v1, "countdown"

    const/4 v4, 0x0

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_79

    .line 1462
    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_76
    .catch Ljava/lang/Throwable; {:try_start_3c .. :try_end_76} :catch_78

    move-result-wide v0

    goto :goto_5

    .line 1464
    :catch_78
    move-exception v0

    :cond_79
    move-wide v0, v2

    .line 1466
    goto :goto_5
.end method

.method private static dayIndex(Ljava/util/Calendar;)I
    .registers 3

    .prologue
    .line 725
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x190

    const/4 v1, 0x6

    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method static deactivate(Ldev/flexy/controlcenter/FocusModes$Mode;)V
    .registers 11

    .prologue
    const/4 v2, 0x0

    .line 535
    sget-object v3, Ldev/flexy/controlcenter/FocusModes;->snap:Ldev/flexy/controlcenter/FocusModes$Snapshot;

    .line 536
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ldev/flexy/controlcenter/FocusModes$Snapshot;->find(Ljava/lang/String;)Ldev/flexy/controlcenter/FocusModes$Mode;

    move-result-object v0

    .line 537
    if-eqz v0, :cond_c

    move-object p0, v0

    .line 538
    :cond_c
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 539
    iget-object v1, v3, Ldev/flexy/controlcenter/FocusModes$Snapshot;->modes:[Ldev/flexy/controlcenter/FocusModes$Mode;

    array-length v5, v1

    move v0, v2

    :goto_15
    if-ge v0, v5, :cond_35

    aget-object v6, v1, v0

    .line 540
    invoke-virtual {v6}, Ldev/flexy/controlcenter/FocusModes$Mode;->copy()Ldev/flexy/controlcenter/FocusModes$Mode;

    move-result-object v7

    .line 541
    iget-object v6, v6, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    iget-object v8, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2f

    .line 542
    iput-boolean v2, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    .line 543
    iput-boolean v2, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->selfActive:Z

    .line 544
    const-wide/16 v8, 0x0

    iput-wide v8, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->until:J

    .line 546
    :cond_2f
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 539
    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    .line 550
    :cond_35
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    if-eqz v0, :cond_3d

    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->selfActive:Z

    if-eqz v0, :cond_64

    :cond_3d
    const/4 v0, 0x1

    move v1, v0

    .line 551
    :goto_3f
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-eqz v0, :cond_4a

    if-eqz v1, :cond_4a

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/FocusRoutines;->expect(Ljava/lang/String;Z)V

    .line 552
    :cond_4a
    new-instance v5, Ldev/flexy/controlcenter/FocusModes$Snapshot;

    new-array v0, v2, [Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ldev/flexy/controlcenter/FocusModes$Mode;

    iget-boolean v2, v3, Ldev/flexy/controlcenter/FocusModes$Snapshot;->real:Z

    invoke-direct {v5, v0, v2}, Ldev/flexy/controlcenter/FocusModes$Snapshot;-><init>([Ldev/flexy/controlcenter/FocusModes$Mode;Z)V

    invoke-static {v5}, Ldev/flexy/controlcenter/FocusModes;->optimistic(Ldev/flexy/controlcenter/FocusModes$Snapshot;)V

    .line 553
    invoke-static {p0, v1}, Ldev/flexy/controlcenter/FocusModes$$Lambda$4;->lambdaFactory$(Ldev/flexy/controlcenter/FocusModes$Mode;Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->background(Ljava/lang/Runnable;)V

    .line 562
    return-void

    :cond_64
    move v1, v2

    .line 550
    goto :goto_3f
.end method

.method static dedupe(Ljava/util/ArrayList;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/FocusModes$Mode;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 983
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_8

    .line 1011
    :cond_7
    return-void

    .line 984
    :cond_8
    new-instance v6, Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-direct {v6, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 985
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_17
    if-ltz v0, :cond_25

    .line 986
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_22

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 985
    :cond_22
    add-int/lit8 v0, v0, -0x1

    goto :goto_17

    .line 988
    :cond_25
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_29
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusModes$Mode;

    .line 989
    iget-boolean v2, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    iput-boolean v2, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->selfActive:Z

    .line 990
    iget-object v2, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    if-eqz v2, :cond_4b

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->fold(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_47
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_29

    :cond_4b
    const-string v0, ""

    goto :goto_47

    .line 993
    :cond_4e
    const/4 v0, 0x0

    move v4, v0

    :goto_50
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v4, v0, :cond_7

    .line 994
    add-int/lit8 v0, v4, 0x1

    move v5, v0

    :goto_59
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v5, v0, :cond_96

    .line 995
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusModes$Mode;

    .line 996
    invoke-virtual {p0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/FocusModes$Mode;

    .line 997
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v0, v2, v1, v3, p0}, Ldev/flexy/controlcenter/FocusModes;->sameMode(Ldev/flexy/controlcenter/FocusModes$Mode;Ljava/lang/String;Ldev/flexy/controlcenter/FocusModes$Mode;Ljava/lang/String;Ljava/util/ArrayList;)Z

    move-result v2

    if-nez v2, :cond_81

    .line 994
    :goto_7d
    add-int/lit8 v0, v5, 0x1

    move v5, v0

    goto :goto_59

    .line 998
    :cond_81
    invoke-static {v1}, Ldev/flexy/controlcenter/FocusModes;->rank(Ldev/flexy/controlcenter/FocusModes$Mode;)I

    move-result v2

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->rank(Ldev/flexy/controlcenter/FocusModes$Mode;)I

    move-result v3

    if-le v2, v3, :cond_9a

    .line 999
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusModes;->absorb(Ldev/flexy/controlcenter/FocusModes$Mode;Ldev/flexy/controlcenter/FocusModes$Mode;)V

    .line 1000
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1001
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1002
    add-int/lit8 v4, v4, -0x1

    .line 993
    :cond_96
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_50

    .line 1005
    :cond_9a
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FocusModes;->absorb(Ldev/flexy/controlcenter/FocusModes$Mode;Ldev/flexy/controlcenter/FocusModes$Mode;)V

    .line 1006
    invoke-virtual {p0, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1007
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1008
    add-int/lit8 v5, v5, -0x1

    goto :goto_7d
.end method

.method private static dndFallback(Z)V
    .registers 3

    .prologue
    .line 1652
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    .line 1653
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v1

    .line 1654
    if-nez v0, :cond_b

    .line 1668
    :goto_a
    return-void

    .line 1655
    :cond_b
    invoke-static {p0, v1}, Ldev/flexy/controlcenter/FocusModes$$Lambda$7;->lambdaFactory$(ZLandroid/os/Handler;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_a
.end method

.method private static dndName(Ldev/flexy/controlcenter/FocusModes$Mode;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .prologue
    const/4 v0, 0x1

    .line 1052
    if-eqz p2, :cond_9

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    :cond_9
    const/4 v0, 0x0

    .line 1057
    :cond_a
    :goto_a
    return v0

    .line 1053
    :cond_b
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/flexy/controlcenter/FocusModes;->fold(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 1054
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->sysName:Ljava/lang/String;

    if-eqz v1, :cond_2f

    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->sysName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/flexy/controlcenter/FocusModes;->fold(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 1055
    :cond_2f
    sget-object v1, Ldev/flexy/controlcenter/Text;->DND:Ljava/lang/String;

    .line 1056
    if-eqz v1, :cond_41

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/flexy/controlcenter/FocusModes;->fold(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 1057
    :cond_41
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u041d\u0435 \u0431\u0435\u0441\u043f\u043e\u043a\u043e\u0438\u0442\u044c"

    const-string v2, "Do Not Disturb"

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Lang;->isAny(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    goto :goto_a
.end method

.method private static enumName(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 1470
    instance-of v0, p0, Ljava/lang/Enum;

    if-eqz v0, :cond_b

    check-cast p0, Ljava/lang/Enum;

    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    :goto_a
    return-object v0

    :cond_b
    const/4 v0, 0x0

    goto :goto_a
.end method

.method private static eq(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3

    .prologue
    .line 1478
    if-nez p0, :cond_8

    if-nez p1, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5

    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_5
.end method

.method static event()Ldev/flexy/controlcenter/FocusModes$Event;
    .registers 1

    .prologue
    .line 371
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->event:Ldev/flexy/controlcenter/FocusModes$Event;

    return-object v0
.end method

.method private static fallback(Landroid/content/Context;)Ldev/flexy/controlcenter/FocusModes$Snapshot;
    .registers 9

    .prologue
    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 1395
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "zen_mode"

    invoke-static {v0, v1, v6}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_49

    move v4, v5

    .line 1396
    :goto_f
    const-wide/16 v2, 0x0

    .line 1397
    if-eqz v4, :cond_3b

    .line 1399
    :try_start_13
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 1400
    const-string v1, "getZenModeConfig"

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v0, v1, v7}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1401
    const-string v1, "manualRule"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1402
    const-string v1, "conditionId"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1403
    instance-of v1, v0, Landroid/net/Uri;

    if-eqz v1, :cond_52

    check-cast v0, Landroid/net/Uri;

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->countdownEnd(Landroid/net/Uri;)J
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_39} :catch_4b

    move-result-wide v0

    :goto_3a
    move-wide v2, v0

    .line 1408
    :cond_3b
    :goto_3b
    new-instance v0, Ldev/flexy/controlcenter/FocusModes$Snapshot;

    new-array v1, v5, [Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-static {v4, v2, v3}, Ldev/flexy/controlcenter/FocusModes;->plainDnd(ZJ)Ldev/flexy/controlcenter/FocusModes$Mode;

    move-result-object v2

    aput-object v2, v1, v6

    invoke-direct {v0, v1, v6}, Ldev/flexy/controlcenter/FocusModes$Snapshot;-><init>([Ldev/flexy/controlcenter/FocusModes$Mode;Z)V

    return-object v0

    :cond_49
    move v4, v6

    .line 1395
    goto :goto_f

    .line 1404
    :catch_4b
    move-exception v0

    .line 1405
    const-string v1, "focus manual rule"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3b

    :cond_52
    move-wide v0, v2

    goto :goto_3a
.end method

.method static fold(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .prologue
    .line 1299
    :try_start_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {v0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_b} :catch_31

    move-result-object v0

    .line 1304
    :goto_c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1305
    const/4 v1, 0x0

    :goto_16
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_43

    .line 1306
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 1307
    invoke-static {v2}, Ljava/lang/Character;->getType(C)I

    move-result v4

    .line 1308
    const/4 v5, 0x6

    if-eq v4, v5, :cond_2e

    const/4 v5, 0x7

    if-eq v4, v5, :cond_2e

    const/16 v5, 0x8

    if-ne v4, v5, :cond_39

    .line 1305
    :cond_2e
    :goto_2e
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 1301
    :catch_31
    move-exception v0

    .line 1302
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 1312
    :cond_39
    const/16 v4, 0x131

    if-ne v2, v4, :cond_3f

    const/16 v2, 0x69

    :cond_3f
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2e

    .line 1314
    :cond_43
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static hasField(Ljava/lang/Class;Ljava/lang/String;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .prologue
    const/4 v0, 0x1

    .line 1113
    :goto_1
    if-eqz p0, :cond_d

    .line 1115
    :try_start_3
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    :try_end_6
    .catch Ljava/lang/NoSuchFieldException; {:try_start_3 .. :try_end_6} :catch_7
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_6} :catch_f

    .line 1122
    :goto_6
    return v0

    .line 1117
    :catch_7
    move-exception v1

    .line 1113
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_1

    .line 1122
    :cond_d
    const/4 v0, 0x0

    goto :goto_6

    .line 1118
    :catch_f
    move-exception v1

    goto :goto_6
.end method

.method static install()V
    .registers 4

    .prologue
    .line 381
    sget-boolean v0, Ldev/flexy/controlcenter/FocusModes;->installed:Z

    if-eqz v0, :cond_5

    .line 431
    :cond_4
    :goto_4
    return-void

    .line 382
    :cond_5
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    .line 383
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v1

    .line 384
    if-eqz v0, :cond_4

    if-eqz v1, :cond_4

    .line 385
    const/4 v2, 0x1

    sput-boolean v2, Ldev/flexy/controlcenter/FocusModes;->installed:Z

    .line 387
    :try_start_14
    new-instance v2, Ldev/flexy/controlcenter/FocusModes$1;

    invoke-direct {v2, v1}, Ldev/flexy/controlcenter/FocusModes$1;-><init>(Landroid/os/Handler;)V

    .line 397
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 398
    const-string v1, "zen_mode"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 399
    const-string v1, "zen_mode_config_etag"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_31} :catch_3f

    .line 409
    :goto_31
    :try_start_31
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/Controls$Listener;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Controls;->listen(Ldev/flexy/controlcenter/Controls$Listener;)V
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_31 .. :try_end_38} :catch_46

    .line 426
    :goto_38
    :try_start_38
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines;->install()V
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_38 .. :try_end_3b} :catch_4d

    .line 430
    :goto_3b
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->changed()V

    goto :goto_4

    .line 401
    :catch_3f
    move-exception v0

    .line 402
    const-string v1, "focus observers"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_31

    .line 422
    :catch_46
    move-exception v0

    .line 423
    const-string v1, "focus listen"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_38

    .line 427
    :catch_4d
    move-exception v0

    .line 428
    const-string v1, "focus routines"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3b
.end method

.method private static varargs invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class",
            "<*>;[",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 1728
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 1729
    invoke-virtual {v1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_c} :catch_2b
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_c} :catch_e

    .line 1730
    const/4 v0, 0x1

    .line 1735
    :goto_d
    return v0

    .line 1733
    :catch_e
    move-exception v1

    .line 1734
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "focus "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, p2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_d

    .line 1731
    :catch_2b
    move-exception v1

    goto :goto_d
.end method

.method static kindOf(Ljava/lang/String;I)I
    .registers 3

    .prologue
    .line 1351
    invoke-static {p0}, Ldev/flexy/controlcenter/FocusModes;->nameKind(Ljava/lang/String;)I

    move-result v0

    .line 1352
    if-ltz v0, :cond_7

    .line 1369
    :goto_6
    return v0

    .line 1353
    :cond_7
    packed-switch p1, :pswitch_data_20

    .line 1369
    const/16 v0, 0xd

    goto :goto_6

    .line 1355
    :pswitch_d
    const/16 v0, 0xa

    goto :goto_6

    .line 1357
    :pswitch_10
    const/16 v0, 0xb

    goto :goto_6

    .line 1359
    :pswitch_13
    const/4 v0, 0x1

    goto :goto_6

    .line 1361
    :pswitch_15
    const/4 v0, 0x4

    goto :goto_6

    .line 1363
    :pswitch_17
    const/4 v0, 0x7

    goto :goto_6

    .line 1365
    :pswitch_19
    const/16 v0, 0x9

    goto :goto_6

    .line 1367
    :pswitch_1c
    const/16 v0, 0xc

    goto :goto_6

    .line 1353
    nop

    :pswitch_data_20
    .packed-switch 0x1
        :pswitch_d
        :pswitch_10
        :pswitch_13
        :pswitch_15
        :pswitch_17
        :pswitch_19
        :pswitch_1c
    .end packed-switch
.end method

.method static synthetic lambda$activate$2(JLdev/flexy/controlcenter/FocusModes$Mode;)V
    .registers 9

    .prologue
    const-wide/16 v0, 0x0

    .line 517
    .line 518
    cmp-long v2, p0, v0

    if-gez v2, :cond_26

    .line 520
    iget-boolean v2, p2, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-eqz v2, :cond_2b

    .line 521
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "zen_duration"

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 523
    if-lez v2, :cond_2b

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    int-to-long v2, v2

    const-wide/32 v4, 0xea60

    mul-long/2addr v2, v4

    add-long p0, v0, v2

    .line 526
    :cond_26
    :goto_26
    const/4 v0, 0x1

    invoke-static {p2, v0, p0, p1}, Ldev/flexy/controlcenter/FocusModes;->write(Ldev/flexy/controlcenter/FocusModes$Mode;ZJ)V

    .line 527
    return-void

    :cond_2b
    move-wide p0, v0

    goto :goto_26
.end method

.method static synthetic lambda$background$5(Ljava/lang/Runnable;)V
    .registers 3

    .prologue
    .line 830
    :try_start_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_e
    .catchall {:try_start_0 .. :try_end_3} :catchall_1a

    .line 834
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->PENDING:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 838
    :goto_8
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->READ:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 839
    return-void

    .line 831
    :catch_e
    move-exception v0

    .line 832
    :try_start_f
    const-string v1, "focus write"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_14
    .catchall {:try_start_f .. :try_end_14} :catchall_1a

    .line 834
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->PENDING:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    goto :goto_8

    :catchall_1a
    move-exception v0

    sget-object v1, Ldev/flexy/controlcenter/FocusModes;->PENDING:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 835
    throw v0
.end method

.method static synthetic lambda$deactivate$3(Ldev/flexy/controlcenter/FocusModes$Mode;Z)V
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 554
    iget-object v2, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    .line 555
    if-eqz v2, :cond_17

    .line 556
    array-length v3, v2

    move v0, v1

    :goto_7
    if-ge v0, v3, :cond_17

    aget-object v4, v2, v0

    .line 557
    if-eqz v4, :cond_14

    iget-boolean v5, v4, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-eqz v5, :cond_14

    invoke-static {v4}, Ldev/flexy/controlcenter/FocusModes;->twinOff(Ldev/flexy/controlcenter/FocusModes$Mode;)V

    .line 556
    :cond_14
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 560
    :cond_17
    if-eqz p1, :cond_1e

    const-wide/16 v2, 0x0

    invoke-static {p0, v1, v2, v3}, Ldev/flexy/controlcenter/FocusModes;->write(Ldev/flexy/controlcenter/FocusModes$Mode;ZJ)V

    .line 561
    :cond_1e
    return-void
.end method

.method static synthetic lambda$dndFallback$8(Z)V
    .registers 1

    .prologue
    .line 1663
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->setFocus(Z)V

    return-void
.end method

.method static synthetic lambda$dndFallback$9(ZLandroid/os/Handler;)V
    .registers 10

    .prologue
    const/4 v7, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1657
    const/4 v2, 0x3

    :try_start_4
    new-array v3, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v4, "dnd"

    aput-object v4, v3, v2

    const/4 v2, 0x1

    const-string v4, "DndTile"

    aput-object v4, v3, v2

    const/4 v2, 0x2

    const-string v4, "ModesDndTile"

    aput-object v4, v3, v2

    array-length v4, v3

    move v2, v1

    :goto_17
    if-ge v2, v4, :cond_2e

    aget-object v5, v3, v2

    .line 1658
    invoke-static {v5}, Ldev/flexy/controlcenter/Sys;->tileState(Ljava/lang/String;)I

    move-result v6

    .line 1659
    if-gez v6, :cond_24

    .line 1657
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 1660
    :cond_24
    if-ne v6, v7, :cond_2c

    :goto_26
    if-eq v0, p0, :cond_2b

    invoke-static {v5}, Ldev/flexy/controlcenter/Sys;->clickTile(Ljava/lang/String;)Z

    .line 1667
    :cond_2b
    :goto_2b
    return-void

    :cond_2c
    move v0, v1

    .line 1660
    goto :goto_26

    .line 1663
    :cond_2e
    if-eqz p1, :cond_2b

    invoke-static {p0}, Ldev/flexy/controlcenter/FocusModes$$Lambda$9;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_37
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_37} :catch_38

    goto :goto_2b

    .line 1664
    :catch_38
    move-exception v0

    .line 1665
    const-string v1, "focus dnd fallback"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2b
.end method

.method static synthetic lambda$install$0()V
    .registers 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 411
    :try_start_2
    sget-object v2, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v3, v2, Ldev/flexy/controlcenter/Controls$State;->focus:Z

    .line 412
    sget-object v2, Ldev/flexy/controlcenter/FocusModes;->snap:Ldev/flexy/controlcenter/FocusModes$Snapshot;

    iget-boolean v2, v2, Ldev/flexy/controlcenter/FocusModes$Snapshot;->zenOn:Z

    if-ne v3, v2, :cond_10

    .line 413
    const/4 v0, -0x1

    sput v0, Ldev/flexy/controlcenter/FocusModes;->askedFor:I

    .line 421
    :cond_f
    :goto_f
    return-void

    .line 414
    :cond_10
    sget v4, Ldev/flexy/controlcenter/FocusModes;->askedFor:I

    if-eqz v3, :cond_26

    move v2, v0

    :goto_15
    if-eq v4, v2, :cond_f

    .line 415
    if-eqz v3, :cond_28

    :goto_19
    sput v0, Ldev/flexy/controlcenter/FocusModes;->askedFor:I

    .line 416
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->changed()V
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_1e} :catch_1f

    goto :goto_f

    .line 418
    :catch_1f
    move-exception v0

    .line 419
    const-string v1, "focus controls"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_f

    :cond_26
    move v2, v1

    .line 414
    goto :goto_15

    :cond_28
    move v0, v1

    .line 415
    goto :goto_19
.end method

.method static synthetic lambda$noWay$10(Ldev/flexy/controlcenter/FocusModes$Mode;)V
    .registers 3

    .prologue
    .line 1675
    :try_start_0
    invoke-static {p0}, Ldev/flexy/controlcenter/FocusModes;->openSettings(Ldev/flexy/controlcenter/FocusModes$Mode;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 1679
    :goto_3
    return-void

    .line 1676
    :catch_4
    move-exception v0

    .line 1677
    const-string v1, "focus settings"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method static synthetic lambda$prepare$1()V
    .registers 2

    .prologue
    .line 464
    const/16 v0, 0xa

    :try_start_2
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 466
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->readEvent()V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_8} :catch_9

    .line 470
    :goto_8
    return-void

    .line 467
    :catch_9
    move-exception v0

    .line 468
    const-string v1, "calendar"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8
.end method

.method static synthetic lambda$static$6(ILdev/flexy/controlcenter/FocusModes$Snapshot;)V
    .registers 4

    .prologue
    .line 858
    :try_start_0
    sget v0, Ldev/flexy/controlcenter/FocusModes;->gen:I

    if-ne p0, v0, :cond_c

    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->PENDING:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-lez v0, :cond_d

    .line 866
    :cond_c
    :goto_c
    return-void

    .line 861
    :cond_d
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->snap:Ldev/flexy/controlcenter/FocusModes$Snapshot;

    invoke-virtual {p1, v0}, Ldev/flexy/controlcenter/FocusModes$Snapshot;->same(Ldev/flexy/controlcenter/FocusModes$Snapshot;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 862
    invoke-static {p1}, Ldev/flexy/controlcenter/FocusModes;->publish(Ldev/flexy/controlcenter/FocusModes$Snapshot;)V
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_18} :catch_19

    goto :goto_c

    .line 863
    :catch_19
    move-exception v0

    .line 864
    const-string v1, "focus publish"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c
.end method

.method static synthetic lambda$static$7()V
    .registers 3

    .prologue
    .line 843
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->QUEUED:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 844
    sget v0, Ldev/flexy/controlcenter/FocusModes;->gen:I

    .line 847
    :try_start_8
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->read()Ldev/flexy/controlcenter/FocusModes$Snapshot;
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_b} :catch_13

    move-result-object v1

    .line 852
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v2

    .line 853
    if-nez v2, :cond_1a

    .line 867
    :goto_12
    return-void

    .line 848
    :catch_13
    move-exception v0

    .line 849
    const-string v1, "focus read"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_12

    .line 854
    :cond_1a
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FocusModes$$Lambda$10;->lambdaFactory$(ILdev/flexy/controlcenter/FocusModes$Snapshot;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_12
.end method

.method static synthetic lambda$toggleDnd$4(Z)V
    .registers 1

    .prologue
    .line 620
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->setFocus(Z)V

    return-void
.end method

.method static languageChanged()V
    .registers 10

    .prologue
    .line 1429
    sget-object v2, Ldev/flexy/controlcenter/FocusModes;->snap:Ldev/flexy/controlcenter/FocusModes$Snapshot;

    .line 1430
    iget-object v0, v2, Ldev/flexy/controlcenter/FocusModes$Snapshot;->modes:[Ldev/flexy/controlcenter/FocusModes$Mode;

    array-length v0, v0

    new-array v3, v0, [Ldev/flexy/controlcenter/FocusModes$Mode;

    .line 1431
    const/4 v0, 0x0

    :goto_8
    array-length v1, v3

    if-ge v0, v1, :cond_6a

    .line 1432
    iget-object v1, v2, Ldev/flexy/controlcenter/FocusModes$Snapshot;->modes:[Ldev/flexy/controlcenter/FocusModes$Mode;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Ldev/flexy/controlcenter/FocusModes$Mode;->copy()Ldev/flexy/controlcenter/FocusModes$Mode;

    move-result-object v4

    .line 1433
    iget v1, v4, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    if-ltz v1, :cond_63

    iget v1, v4, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    sget-object v5, Ldev/flexy/controlcenter/FocusModes;->ABOUT:[[Ljava/lang/String;

    array-length v5, v5

    if-ge v1, v5, :cond_63

    sget-object v1, Ldev/flexy/controlcenter/FocusModes;->ABOUT:[[Ljava/lang/String;

    iget v5, v4, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    aget-object v1, v1, v5

    .line 1434
    :goto_24
    if-eqz v1, :cond_2c

    invoke-static {v1}, Ldev/flexy/controlcenter/Lang;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Ldev/flexy/controlcenter/FocusModes$Mode;->about:Ljava/lang/String;

    .line 1435
    :cond_2c
    iget-wide v6, v4, Ldev/flexy/controlcenter/FocusModes$Mode;->until:J

    const-wide/16 v8, 0x0

    cmp-long v1, v6, v8

    if-lez v1, :cond_65

    iget-wide v6, v4, Ldev/flexy/controlcenter/FocusModes$Mode;->until:J

    invoke-static {v6, v7}, Ldev/flexy/controlcenter/FocusModes;->untilText(J)Ljava/lang/String;

    move-result-object v1

    :goto_3a
    iput-object v1, v4, Ldev/flexy/controlcenter/FocusModes$Mode;->activeText:Ljava/lang/String;

    .line 1436
    iget-boolean v1, v4, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-eqz v1, :cond_5e

    iget-object v1, v4, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5a

    invoke-static {}, Ldev/flexy/controlcenter/Lang;->differsFromSystem()Z

    move-result v1

    if-nez v1, :cond_5a

    iget-object v1, v4, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    const-string v5, "\u041d\u0435 \u0431\u0435\u0441\u043f\u043e\u043a\u043e\u0438\u0442\u044c"

    const-string v6, "Do Not Disturb"

    .line 1437
    invoke-static {v1, v5, v6}, Ldev/flexy/controlcenter/Lang;->isAny(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5e

    .line 1438
    :cond_5a
    sget-object v1, Ldev/flexy/controlcenter/Text;->DND:Ljava/lang/String;

    iput-object v1, v4, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    .line 1440
    :cond_5e
    aput-object v4, v3, v0

    .line 1431
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 1433
    :cond_63
    const/4 v1, 0x0

    goto :goto_24

    .line 1435
    :cond_65
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->on()Ljava/lang/String;

    move-result-object v1

    goto :goto_3a

    .line 1442
    :cond_6a
    new-instance v0, Ldev/flexy/controlcenter/FocusModes$Snapshot;

    iget-boolean v1, v2, Ldev/flexy/controlcenter/FocusModes$Snapshot;->real:Z

    invoke-direct {v0, v3, v1}, Ldev/flexy/controlcenter/FocusModes$Snapshot;-><init>([Ldev/flexy/controlcenter/FocusModes$Mode;Z)V

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->publish(Ldev/flexy/controlcenter/FocusModes$Snapshot;)V

    .line 1444
    sget-boolean v0, Ldev/flexy/controlcenter/FocusModes;->installed:Z

    if-eqz v0, :cond_7b

    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->changed()V

    .line 1445
    :cond_7b
    return-void
.end method

.method private static logModes(Ldev/flexy/controlcenter/FocusModes$Snapshot;)V
    .registers 13

    .prologue
    const/4 v2, 0x0

    .line 871
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v0, "focus: "

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 872
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Snapshot;->real:Z

    if-eqz v0, :cond_106

    const-string v0, "ZenModesBackend"

    :goto_e
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 873
    iget-object v5, p0, Ldev/flexy/controlcenter/FocusModes$Snapshot;->modes:[Ldev/flexy/controlcenter/FocusModes$Mode;

    array-length v6, v5

    move v3, v2

    :goto_1b
    if-ge v3, v6, :cond_139

    aget-object v1, v5, v3

    .line 874
    const-string v0, " ["

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v7, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " kind="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v7, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 875
    iget-boolean v0, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-eqz v0, :cond_10a

    const-string v0, " dnd"

    :goto_3d
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-boolean v0, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-eqz v0, :cond_10e

    const-string v0, " samsung"

    :goto_47
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 876
    iget-boolean v0, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-eqz v0, :cond_112

    const-string v0, " on"

    :goto_51
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-boolean v0, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->manual:Z

    if-eqz v0, :cond_116

    const-string v0, ""

    :goto_5b
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 877
    iget-object v0, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->owner:Ljava/lang/String;

    if-eqz v0, :cond_11a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " owner="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v8, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->owner:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_78
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 878
    iget v0, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->ruleType:I

    if-ltz v0, :cond_11e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " type="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v8, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->ruleType:I

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_95
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 879
    iget-object v0, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    if-eqz v0, :cond_12f

    .line 880
    iget-boolean v0, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->selfActive:Z

    if-eqz v0, :cond_122

    const-string v0, " self-on"

    :goto_a2
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 881
    iget-object v7, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    array-length v8, v7

    move v1, v2

    :goto_a9
    if-ge v1, v8, :cond_12f

    aget-object v9, v7, v1

    .line 882
    const-string v0, " +{"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v10, v9, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v0, v9, Ldev/flexy/controlcenter/FocusModes$Mode;->owner:Ljava/lang/String;

    if-eqz v0, :cond_126

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, " owner="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v11, v9, Ldev/flexy/controlcenter/FocusModes$Mode;->owner:Ljava/lang/String;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_d2
    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 883
    iget v0, v9, Ldev/flexy/controlcenter/FocusModes$Mode;->ruleType:I

    if-ltz v0, :cond_129

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, " type="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v11, v9, Ldev/flexy/controlcenter/FocusModes$Mode;->ruleType:I

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_ef
    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 884
    iget-boolean v0, v9, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-eqz v0, :cond_12c

    const-string v0, " on"

    :goto_f9
    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v9, 0x7d

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 881
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_a9

    .line 872
    :cond_106
    const-string v0, "plain DND"

    goto/16 :goto_e

    .line 875
    :cond_10a
    const-string v0, ""

    goto/16 :goto_3d

    :cond_10e
    const-string v0, ""

    goto/16 :goto_47

    .line 876
    :cond_112
    const-string v0, ""

    goto/16 :goto_51

    :cond_116
    const-string v0, " auto-only"

    goto/16 :goto_5b

    .line 877
    :cond_11a
    const-string v0, ""

    goto/16 :goto_78

    .line 878
    :cond_11e
    const-string v0, ""

    goto/16 :goto_95

    .line 880
    :cond_122
    const-string v0, " self-off"

    goto/16 :goto_a2

    .line 883
    :cond_126
    const-string v0, ""

    goto :goto_d2

    :cond_129
    const-string v0, ""

    goto :goto_ef

    .line 884
    :cond_12c
    const-string v0, ""

    goto :goto_f9

    .line 887
    :cond_12f
    const/16 v0, 0x5d

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 873
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto/16 :goto_1b

    .line 889
    :cond_139
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 890
    sget-object v1, Ldev/flexy/controlcenter/FocusModes;->lastLogged:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_146

    .line 893
    :goto_145
    return-void

    .line 891
    :cond_146
    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->lastLogged:Ljava/lang/String;

    .line 892
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->debug(Ljava/lang/String;)V

    goto :goto_145
.end method

.method static logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .prologue
    .line 896
    sget-object v1, Ldev/flexy/controlcenter/FocusModes;->LOGGED:Ljava/util/Set;

    monitor-enter v1

    .line 897
    :try_start_3
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->LOGGED:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    monitor-exit v1

    .line 900
    :goto_c
    return-void

    .line 898
    :cond_d
    monitor-exit v1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_12

    .line 899
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c

    .line 898
    :catchall_12
    move-exception v0

    :try_start_13
    monitor-exit v1
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v0
.end method

.method private static mode(Landroid/content/Context;Ljava/lang/Object;)Ldev/flexy/controlcenter/FocusModes$Mode;
    .registers 13

    .prologue
    const/4 v6, 0x0

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 1127
    const-string v0, "mKind"

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->enumName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1128
    const-string v0, "mStatus"

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->enumName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1129
    const-string v1, "ENABLED_AND_ACTIVE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_31

    if-nez v0, :cond_5d

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v5, "isActive"

    new-array v7, v3, [Ljava/lang/Object;

    .line 1130
    invoke-static {p1, v5, v7}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5d

    :cond_31
    move v9, v4

    .line 1131
    :goto_32
    if-nez v9, :cond_3e

    const-string v1, "ENABLED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3e

    if-nez v0, :cond_5f

    :cond_3e
    move v0, v4

    .line 1132
    :goto_3f
    const-string v1, "MANUAL_DND"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    if-nez v2, :cond_61

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v5, "isManualDnd"

    new-array v7, v3, [Ljava/lang/Object;

    .line 1133
    invoke-static {p1, v5, v7}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_61

    :cond_59
    move v8, v4

    .line 1136
    :goto_5a
    if-nez v0, :cond_63

    .line 1199
    :cond_5c
    :goto_5c
    return-object v6

    :cond_5d
    move v9, v3

    .line 1130
    goto :goto_32

    :cond_5f
    move v0, v3

    .line 1131
    goto :goto_3f

    :cond_61
    move v8, v3

    .line 1133
    goto :goto_5a

    .line 1137
    :cond_63
    const-string v0, "IMPLICIT"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6d

    if-eqz v9, :cond_5c

    .line 1138
    :cond_6d
    const-string v0, "mRule"

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1139
    instance-of v0, v1, Landroid/app/AutomaticZenRule;

    if-eqz v0, :cond_1a3

    move-object v0, v1

    check-cast v0, Landroid/app/AutomaticZenRule;

    move-object v5, v0

    .line 1140
    :goto_7b
    new-instance v7, Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-direct {v7}, Ldev/flexy/controlcenter/FocusModes$Mode;-><init>()V

    .line 1141
    iput-object p1, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->zen:Ljava/lang/Object;

    .line 1142
    const-string v0, "mId"

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->str(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    .line 1143
    iget-object v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    if-nez v0, :cond_98

    if-eqz v8, :cond_1a6

    const-string v0, "manual_dnd"

    :goto_96
    iput-object v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    .line 1144
    :cond_98
    iput-boolean v8, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    .line 1145
    iput-boolean v9, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    .line 1146
    const-string v0, "getName"

    new-array v10, v3, [Ljava/lang/Object;

    invoke-static {p1, v0, v10}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1147
    if-eqz v0, :cond_1b0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1148
    :goto_aa
    iput-object v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    .line 1149
    iget-object v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    iput-object v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->sysName:Ljava/lang/String;

    .line 1150
    const-string v0, "IMPLICIT"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->implicit:Z

    .line 1152
    if-eqz v8, :cond_cc

    iget-object v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c8

    invoke-static {}, Ldev/flexy/controlcenter/Lang;->differsFromSystem()Z

    move-result v0

    if-eqz v0, :cond_cc

    :cond_c8
    sget-object v0, Ldev/flexy/controlcenter/Text;->DND:Ljava/lang/String;

    iput-object v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    .line 1153
    :cond_cc
    if-eqz v5, :cond_1c2

    invoke-virtual {v5}, Landroid/app/AutomaticZenRule;->getConditionId()Landroid/net/Uri;

    move-result-object v0

    :goto_d2
    iput-object v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->conditionId:Landroid/net/Uri;

    .line 1155
    const-string v0, "getOwnerPackage"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {p1, v0, v2}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1156
    instance-of v0, v2, Ljava/lang/String;

    if-eqz v0, :cond_ed

    move-object v0, v2

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_ed

    check-cast v2, Ljava/lang/String;

    iput-object v2, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->owner:Ljava/lang/String;

    .line 1157
    :cond_ed
    if-eqz v5, :cond_10e

    iget-object v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->owner:Ljava/lang/String;

    if-nez v0, :cond_10e

    .line 1160
    :try_start_f3
    const-string v0, "getPackageName"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v5, v0, v2}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1161
    invoke-virtual {v5}, Landroid/app/AutomaticZenRule;->getOwner()Landroid/content/ComponentName;

    move-result-object v2

    .line 1162
    if-nez v2, :cond_106

    invoke-virtual {v5}, Landroid/app/AutomaticZenRule;->getConfigurationActivity()Landroid/content/ComponentName;

    move-result-object v2

    .line 1163
    :cond_106
    instance-of v10, v0, Ljava/lang/String;

    if-eqz v10, :cond_1c5

    check-cast v0, Ljava/lang/String;

    .line 1164
    :goto_10c
    iput-object v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->owner:Ljava/lang/String;
    :try_end_10e
    .catch Ljava/lang/Throwable; {:try_start_f3 .. :try_end_10e} :catch_202

    .line 1168
    :cond_10e
    :goto_10e
    if-nez v8, :cond_118

    if-eqz v5, :cond_118

    .line 1169
    invoke-virtual {v5}, Landroid/app/AutomaticZenRule;->getInterruptionFilter()I

    move-result v0

    if-eq v0, v4, :cond_1d0

    :cond_118
    move v0, v4

    :goto_119
    iput-boolean v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->filters:Z

    .line 1170
    const/4 v2, -0x1

    .line 1171
    const-string v0, "getType"

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v1, v0, v5}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1172
    instance-of v5, v0, Ljava/lang/Integer;

    if-eqz v5, :cond_12f

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v2, v0

    .line 1173
    :cond_12f
    iput v2, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->ruleType:I

    .line 1174
    const-string v0, "isManualInvocationAllowed"

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v1, v0, v5}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1175
    if-nez v8, :cond_147

    instance-of v5, v0, Ljava/lang/Boolean;

    if-eqz v5, :cond_147

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1d3

    :cond_147
    move v0, v4

    :goto_148
    iput-boolean v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->manual:Z

    .line 1176
    const-string v0, "mLastManualActivation"

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1177
    instance-of v5, v0, Ljava/time/Instant;

    if-eqz v5, :cond_1d6

    .line 1179
    :try_start_154
    check-cast v0, Ljava/time/Instant;

    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v4

    iput-wide v4, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->lastUsed:J
    :try_end_15c
    .catch Ljava/lang/Throwable; {:try_start_154 .. :try_end_15c} :catch_1ff

    .line 1191
    :cond_15c
    :goto_15c
    if-eqz v8, :cond_1ef

    :goto_15e
    iput v3, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    .line 1192
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->GLYPH:[Ljava/lang/String;

    iget v2, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    aget-object v0, v0, v2

    iput-object v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->glyph:Ljava/lang/String;

    .line 1193
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->COLOR:[I

    iget v2, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    aget v0, v0, v2

    iput v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->color:I

    .line 1194
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->ABOUT:[[Ljava/lang/String;

    iget v2, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    aget-object v0, v0, v2

    invoke-static {v0}, Ldev/flexy/controlcenter/Lang;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1195
    if-nez v0, :cond_180

    invoke-static {p0, p1, v1}, Ldev/flexy/controlcenter/FocusModes;->trigger(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1196
    :cond_180
    if-eqz v0, :cond_1f7

    :goto_182
    iput-object v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->about:Ljava/lang/String;

    .line 1197
    if-eqz v8, :cond_190

    if-eqz v9, :cond_190

    iget-object v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->conditionId:Landroid/net/Uri;

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->countdownEnd(Landroid/net/Uri;)J

    move-result-wide v0

    iput-wide v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->until:J

    .line 1198
    :cond_190
    iget-wide v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->until:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1fa

    iget-wide v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->until:J

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FocusModes;->untilText(J)Ljava/lang/String;

    move-result-object v0

    :goto_19e
    iput-object v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->activeText:Ljava/lang/String;

    move-object v6, v7

    .line 1199
    goto/16 :goto_5c

    :cond_1a3
    move-object v5, v6

    .line 1139
    goto/16 :goto_7b

    .line 1143
    :cond_1a6
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_96

    .line 1147
    :cond_1b0
    if-eqz v5, :cond_1be

    invoke-virtual {v5}, Landroid/app/AutomaticZenRule;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1be

    .line 1148
    invoke-virtual {v5}, Landroid/app/AutomaticZenRule;->getName()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_aa

    :cond_1be
    const-string v0, ""

    goto/16 :goto_aa

    :cond_1c2
    move-object v0, v6

    .line 1153
    goto/16 :goto_d2

    .line 1163
    :cond_1c5
    if-eqz v2, :cond_1cd

    :try_start_1c7
    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;
    :try_end_1ca
    .catch Ljava/lang/Throwable; {:try_start_1c7 .. :try_end_1ca} :catch_202

    move-result-object v0

    goto/16 :goto_10c

    :cond_1cd
    move-object v0, v6

    .line 1164
    goto/16 :goto_10c

    :cond_1d0
    move v0, v3

    .line 1169
    goto/16 :goto_119

    :cond_1d3
    move v0, v3

    .line 1175
    goto/16 :goto_148

    .line 1182
    :cond_1d6
    sget-boolean v0, Ldev/flexy/controlcenter/FocusModes;->lastManualChecked:Z

    if-nez v0, :cond_15c

    .line 1183
    sput-boolean v4, Ldev/flexy/controlcenter/FocusModes;->lastManualChecked:Z

    .line 1184
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v4, "mLastManualActivation"

    invoke-static {v0, v4}, Ldev/flexy/controlcenter/FocusModes;->hasField(Ljava/lang/Class;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_15c

    .line 1187
    const-string v0, "focus: One UI 8.0 path (no ZenMode.mLastManualActivation): the Focus switched by a tap is Do Not Disturb"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto/16 :goto_15c

    .line 1191
    :cond_1ef
    iget-object v0, v7, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/FocusModes;->kindOf(Ljava/lang/String;I)I

    move-result v3

    goto/16 :goto_15e

    .line 1196
    :cond_1f7
    const-string v0, ""

    goto :goto_182

    .line 1198
    :cond_1fa
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->on()Ljava/lang/String;

    move-result-object v0

    goto :goto_19e

    .line 1180
    :catch_1ff
    move-exception v0

    goto/16 :goto_15c

    .line 1165
    :catch_202
    move-exception v0

    goto/16 :goto_10e
.end method

.method static nameKind(Ljava/lang/String;)I
    .registers 16

    .prologue
    const/4 v5, 0x1

    const/4 v3, -0x1

    const/4 v1, 0x0

    .line 1319
    if-eqz p0, :cond_b

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1346
    :cond_b
    :goto_b
    return v3

    .line 1320
    :cond_c
    invoke-static {p0}, Ldev/flexy/controlcenter/FocusModes;->fold(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1321
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move v0, v1

    move v2, v3

    .line 1323
    :goto_17
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v4

    if-gt v0, v4, :cond_44

    .line 1324
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v0, v4, :cond_42

    invoke-virtual {v6, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v4

    if-eqz v4, :cond_42

    move v4, v5

    .line 1325
    :goto_2e
    if-eqz v4, :cond_33

    if-gez v2, :cond_33

    move v2, v0

    .line 1326
    :cond_33
    if-nez v4, :cond_3f

    if-ltz v2, :cond_3f

    .line 1327
    invoke-virtual {v6, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v2, v3

    .line 1323
    :cond_3f
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    :cond_42
    move v4, v1

    .line 1324
    goto :goto_2e

    .line 1331
    :cond_44
    sget-object v8, Ldev/flexy/controlcenter/FocusModes$NameWords;->FOLDED:[[Ljava/lang/String;

    move v2, v1

    .line 1332
    :goto_47
    array-length v0, v8

    if-ge v2, v0, :cond_b

    .line 1333
    aget-object v9, v8, v2

    array-length v10, v9

    move v4, v1

    :goto_4e
    if-ge v4, v10, :cond_9a

    aget-object v0, v9, v4

    .line 1334
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v11

    .line 1335
    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    .line 1336
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_64

    .line 1333
    :cond_60
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_4e

    .line 1337
    :cond_64
    const/16 v0, 0x7e

    if-ne v11, v0, :cond_73

    .line 1338
    invoke-virtual {v6, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_60

    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->NAME_KINDS:[I

    aget v3, v0, v2

    goto :goto_b

    .line 1341
    :cond_73
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_77
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_60

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1342
    const/16 v14, 0x2a

    if-ne v11, v14, :cond_93

    invoke-virtual {v0, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_77

    :goto_8d
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->NAME_KINDS:[I

    aget v3, v0, v2

    goto/16 :goto_b

    :cond_93
    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_77

    goto :goto_8d

    .line 1332
    :cond_9a
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_47
.end method

.method private static noWay(Ldev/flexy/controlcenter/FocusModes$Mode;)V
    .registers 3

    .prologue
    .line 1672
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    .line 1673
    if-eqz v0, :cond_d

    invoke-static {p0}, Ldev/flexy/controlcenter/FocusModes$$Lambda$8;->lambdaFactory$(Ldev/flexy/controlcenter/FocusModes$Mode;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1680
    :cond_d
    return-void
.end method

.method static now()Ldev/flexy/controlcenter/FocusModes$Snapshot;
    .registers 1

    .prologue
    .line 361
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->snap:Ldev/flexy/controlcenter/FocusModes$Snapshot;

    return-object v0
.end method

.method static on()Ljava/lang/String;
    .registers 1

    .prologue
    .line 125
    sget-object v0, Ldev/flexy/controlcenter/Text;->ON:Ljava/lang/String;

    return-object v0
.end method

.method static openModesSettings()V
    .registers 1

    .prologue
    .line 649
    const-string v0, "android.settings.ZEN_MODE_SETTINGS"

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->settings(Ljava/lang/String;)V

    .line 650
    return-void
.end method

.method static openSettings(Ldev/flexy/controlcenter/FocusModes$Mode;)V
    .registers 4

    .prologue
    .line 630
    if-eqz p0, :cond_a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-eqz v0, :cond_a

    .line 631
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines;->openApp()V

    .line 645
    :cond_9
    :goto_9
    return-void

    .line 634
    :cond_a
    if-eqz p0, :cond_2d

    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-nez v0, :cond_2d

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    if-eqz v0, :cond_2d

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->zen:Ljava/lang/Object;

    if-eqz v0, :cond_2d

    .line 636
    :try_start_18
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.AUTOMATIC_ZEN_RULE_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.provider.extra.AUTOMATIC_ZEN_RULE_ID"

    iget-object v2, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    .line 638
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 639
    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->start(Landroid/content/Intent;)Z
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_2a} :catch_31

    move-result v0

    if-nez v0, :cond_9

    .line 644
    :cond_2d
    :goto_2d
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->openModesSettings()V

    goto :goto_9

    .line 640
    :catch_31
    move-exception v0

    .line 641
    const-string v1, "mode settings"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2d
.end method

.method private static optimistic(Ldev/flexy/controlcenter/FocusModes$Snapshot;)V
    .registers 2

    .prologue
    .line 773
    sget v0, Ldev/flexy/controlcenter/FocusModes;->gen:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/FocusModes;->gen:I

    .line 774
    invoke-static {p0}, Ldev/flexy/controlcenter/FocusModes;->publish(Ldev/flexy/controlcenter/FocusModes$Snapshot;)V

    .line 775
    return-void
.end method

.method private static pickMain(Ldev/flexy/controlcenter/FocusModes$Snapshot;)V
    .registers 15

    .prologue
    .line 797
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 798
    const/4 v4, 0x0

    .line 799
    const-wide/high16 v2, -0x8000000000000000L

    .line 800
    iget-object v9, p0, Ldev/flexy/controlcenter/FocusModes$Snapshot;->modes:[Ldev/flexy/controlcenter/FocusModes$Mode;

    array-length v10, v9

    const/4 v0, 0x0

    move v8, v0

    :goto_c
    if-ge v8, v10, :cond_5a

    aget-object v5, v9, v8

    .line 801
    if-eqz v5, :cond_60

    iget-object v0, v5, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    if-nez v0, :cond_1c

    move-wide v0, v2

    .line 800
    :goto_17
    add-int/lit8 v5, v8, 0x1

    move v8, v5

    move-wide v2, v0

    goto :goto_c

    .line 802
    :cond_1c
    iget-boolean v0, v5, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-nez v0, :cond_29

    .line 803
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->ON_SINCE:Ljava/util/HashMap;

    iget-object v1, v5, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-wide v0, v2

    .line 804
    goto :goto_17

    .line 806
    :cond_29
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->ON_SINCE:Ljava/util/HashMap;

    iget-object v1, v5, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 807
    if-nez v0, :cond_45

    .line 808
    sget-boolean v0, Ldev/flexy/controlcenter/FocusModes;->picked:Z

    if-eqz v0, :cond_57

    move-wide v0, v6

    :goto_3a
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 809
    sget-object v1, Ldev/flexy/controlcenter/FocusModes;->ON_SINCE:Ljava/util/HashMap;

    iget-object v11, v5, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    invoke-virtual {v1, v11, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 811
    :cond_45
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-wide v12, v5, Ldev/flexy/controlcenter/FocusModes$Mode;->lastUsed:J

    invoke-static {v0, v1, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 812
    if-eqz v4, :cond_55

    cmp-long v11, v0, v2

    if-lez v11, :cond_60

    :cond_55
    move-object v4, v5

    .line 814
    goto :goto_17

    .line 808
    :cond_57
    iget-wide v0, v5, Ldev/flexy/controlcenter/FocusModes$Mode;->lastUsed:J

    goto :goto_3a

    .line 817
    :cond_5a
    iput-object v4, p0, Ldev/flexy/controlcenter/FocusModes$Snapshot;->main:Ldev/flexy/controlcenter/FocusModes$Mode;

    .line 818
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/FocusModes;->picked:Z

    .line 819
    return-void

    :cond_60
    move-wide v0, v2

    goto :goto_17
.end method

.method private static plainDnd(ZJ)Ldev/flexy/controlcenter/FocusModes$Mode;
    .registers 8

    .prologue
    .line 1412
    new-instance v1, Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-direct {v1}, Ldev/flexy/controlcenter/FocusModes$Mode;-><init>()V

    .line 1413
    const-string v0, "manual_dnd"

    iput-object v0, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    .line 1414
    sget-object v0, Ldev/flexy/controlcenter/Text;->DND:Ljava/lang/String;

    iput-object v0, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    .line 1415
    const/4 v0, 0x1

    iput-boolean v0, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    .line 1416
    const/4 v0, 0x0

    iput v0, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    .line 1417
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->DND_ABOUT:[Ljava/lang/String;

    invoke-static {v0}, Ldev/flexy/controlcenter/Lang;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->about:Ljava/lang/String;

    .line 1418
    iput-boolean p0, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    .line 1419
    iput-wide p1, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->until:J

    .line 1420
    const-wide/16 v2, 0x0

    cmp-long v0, p1, v2

    if-lez v0, :cond_2c

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/FocusModes;->untilText(J)Ljava/lang/String;

    move-result-object v0

    :goto_29
    iput-object v0, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->activeText:Ljava/lang/String;

    .line 1421
    return-object v1

    .line 1420
    :cond_2c
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->on()Ljava/lang/String;

    move-result-object v0

    goto :goto_29
.end method

.method static prepare()V
    .registers 3

    .prologue
    .line 451
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->changed()V

    .line 453
    :try_start_3
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines;->prepare()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_6} :catch_1c

    .line 457
    :goto_6
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->event:Ldev/flexy/controlcenter/FocusModes$Event;

    .line 462
    :try_start_9
    new-instance v0, Ljava/lang/Thread;

    invoke-static {}, Ldev/flexy/controlcenter/FocusModes$$Lambda$2;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    const-string v2, "CCFocusCalendar"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 471
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 472
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_1b} :catch_23

    .line 476
    :goto_1b
    return-void

    .line 454
    :catch_1c
    move-exception v0

    .line 455
    const-string v1, "focus routines prepare"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6

    .line 473
    :catch_23
    move-exception v0

    .line 474
    const-string v1, "calendar thread"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1b
.end method

.method private static publish(Ldev/flexy/controlcenter/FocusModes$Snapshot;)V
    .registers 3

    .prologue
    .line 778
    invoke-static {p0}, Ldev/flexy/controlcenter/FocusModes;->pickMain(Ldev/flexy/controlcenter/FocusModes$Snapshot;)V

    .line 779
    sput-object p0, Ldev/flexy/controlcenter/FocusModes;->snap:Ldev/flexy/controlcenter/FocusModes$Snapshot;

    .line 780
    sget v0, Ldev/flexy/controlcenter/FocusModes;->version:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/FocusModes;->version:I

    .line 782
    :try_start_b
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->refreshAll()V
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_e} :catch_f

    .line 786
    :goto_e
    return-void

    .line 783
    :catch_f
    move-exception v0

    .line 784
    const-string v1, "focus refresh"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_e
.end method

.method private static rank(Ldev/flexy/controlcenter/FocusModes$Mode;)I
    .registers 3

    .prologue
    .line 1015
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x4

    .line 1017
    :goto_5
    return v0

    .line 1016
    :cond_6
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-eqz v0, :cond_1c

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    const-string v1, "routine:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x3

    goto :goto_5

    :cond_1a
    const/4 v0, 0x2

    goto :goto_5

    .line 1017
    :cond_1c
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->manual:Z

    if-eqz v0, :cond_22

    const/4 v0, 0x1

    goto :goto_5

    :cond_22
    const/4 v0, 0x0

    goto :goto_5
.end method

.method private static read()Ldev/flexy/controlcenter/FocusModes$Snapshot;
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 905
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v3

    .line 907
    :try_start_5
    invoke-static {v3}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v0

    sput-boolean v0, Ldev/flexy/controlcenter/FocusModes;->h24:Z
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_b} :catch_a9

    .line 910
    :goto_b
    const/4 v1, 0x0

    .line 911
    invoke-static {v3}, Ldev/flexy/controlcenter/FocusModes;->backend(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v0

    .line 912
    if-eqz v0, :cond_41

    .line 914
    :try_start_12
    sget-object v4, Ldev/flexy/controlcenter/FocusModes;->getModes:Ljava/lang/reflect/Method;

    if-eqz v4, :cond_22

    sget-object v4, Ldev/flexy/controlcenter/FocusModes;->getModes:Ljava/lang/reflect/Method;

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    if-eq v4, v5, :cond_31

    .line 915
    :cond_22
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getModes"

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    sput-object v4, Ldev/flexy/controlcenter/FocusModes;->getModes:Ljava/lang/reflect/Method;

    .line 917
    :cond_31
    sget-object v4, Ldev/flexy/controlcenter/FocusModes;->getModes:Ljava/lang/reflect/Method;

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v4, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 918
    instance-of v4, v0, Ljava/util/List;

    if-eqz v4, :cond_ac

    check-cast v0, Ljava/util/List;
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_40} :catch_67

    :goto_40
    move-object v1, v0

    .line 923
    :cond_41
    :goto_41
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 924
    if-eqz v1, :cond_6e

    .line 925
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4c
    :goto_4c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 927
    :try_start_56
    invoke-static {v3, v0}, Ldev/flexy/controlcenter/FocusModes;->mode(Landroid/content/Context;Ljava/lang/Object;)Ldev/flexy/controlcenter/FocusModes$Mode;

    move-result-object v0

    .line 928
    if-eqz v0, :cond_4c

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_5f
    .catch Ljava/lang/Throwable; {:try_start_56 .. :try_end_5f} :catch_60

    goto :goto_4c

    .line 929
    :catch_60
    move-exception v0

    .line 930
    const-string v5, "focus mode"

    invoke-static {v5, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4c

    .line 919
    :catch_67
    move-exception v0

    .line 920
    const-string v4, "focus getModes"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_41

    .line 934
    :cond_6e
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_99

    const/4 v0, 0x1

    move v1, v0

    .line 935
    :goto_76
    if-nez v1, :cond_85

    invoke-static {v3}, Ldev/flexy/controlcenter/FocusModes;->fallback(Landroid/content/Context;)Ldev/flexy/controlcenter/FocusModes$Snapshot;

    move-result-object v0

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusModes$Snapshot;->modes:[Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 938
    :cond_85
    :try_start_85
    invoke-static {v4}, Ldev/flexy/controlcenter/FocusRoutines;->merge(Ljava/util/ArrayList;)V
    :try_end_88
    .catch Ljava/lang/Throwable; {:try_start_85 .. :try_end_88} :catch_9b

    .line 944
    :goto_88
    :try_start_88
    invoke-static {v4}, Ldev/flexy/controlcenter/FocusModes;->dedupe(Ljava/util/ArrayList;)V
    :try_end_8b
    .catch Ljava/lang/Throwable; {:try_start_88 .. :try_end_8b} :catch_a2

    .line 948
    :goto_8b
    new-instance v3, Ldev/flexy/controlcenter/FocusModes$Snapshot;

    new-array v0, v2, [Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-direct {v3, v0, v1}, Ldev/flexy/controlcenter/FocusModes$Snapshot;-><init>([Ldev/flexy/controlcenter/FocusModes$Mode;Z)V

    return-object v3

    :cond_99
    move v1, v2

    .line 934
    goto :goto_76

    .line 939
    :catch_9b
    move-exception v0

    .line 940
    const-string v3, "focus routines merge"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_88

    .line 945
    :catch_a2
    move-exception v0

    .line 946
    const-string v3, "focus dedupe"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8b

    .line 908
    :catch_a9
    move-exception v0

    goto/16 :goto_b

    :cond_ac
    move-object v0, v1

    goto :goto_40
.end method

.method private static readEvent()V
    .registers 24

    .prologue
    .line 1487
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v5

    .line 1488
    if-nez v5, :cond_7

    .line 1561
    :cond_6
    :goto_6
    return-void

    .line 1489
    :cond_7
    const/4 v2, 0x0

    sput-object v2, Ldev/flexy/controlcenter/FocusModes;->event:Ldev/flexy/controlcenter/FocusModes$Event;

    .line 1490
    const/4 v3, 0x1

    .line 1492
    :try_start_b
    const-class v2, Landroid/app/KeyguardManager;

    invoke-virtual {v5, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/KeyguardManager;

    .line 1493
    if-eqz v2, :cond_1b

    invoke-virtual {v2}, Landroid/app/KeyguardManager;->isKeyguardSecure()Z

    move-result v4

    if-eqz v4, :cond_4f

    :cond_1b
    const/4 v4, 0x1

    .line 1494
    :goto_1c
    sput-boolean v4, Ldev/flexy/controlcenter/FocusModes;->secure:Z

    .line 1495
    if-eqz v4, :cond_51

    if-eqz v2, :cond_2e

    invoke-virtual {v2}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result v4

    if-nez v4, :cond_2e

    invoke-virtual {v2}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_2b} :catch_53

    move-result v2

    if-eqz v2, :cond_51

    :cond_2e
    const/4 v2, 0x1

    :goto_2f
    move v8, v2

    .line 1499
    :goto_30
    const-string v2, "android.permission.READ_CALENDAR"

    invoke-virtual {v5, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_5b

    .line 1501
    sget-object v3, Ldev/flexy/controlcenter/FocusModes;->LOGGED:Ljava/util/Set;

    monitor-enter v3

    .line 1502
    :try_start_3b
    sget-object v2, Ldev/flexy/controlcenter/FocusModes;->LOGGED:Ljava/util/Set;

    const-string v4, "calendar permission"

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4a

    const-string v2, "focus: no READ_CALENDAR"

    invoke-static {v2}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 1503
    :cond_4a
    monitor-exit v3

    goto :goto_6

    :catchall_4c
    move-exception v2

    monitor-exit v3
    :try_end_4e
    .catchall {:try_start_3b .. :try_end_4e} :catchall_4c

    throw v2

    .line 1493
    :cond_4f
    const/4 v4, 0x0

    goto :goto_1c

    .line 1495
    :cond_51
    const/4 v2, 0x0

    goto :goto_2f

    .line 1496
    :catch_53
    move-exception v2

    .line 1497
    const-string v4, "focus keyguard"

    invoke-static {v4, v2}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v8, v3

    goto :goto_30

    .line 1506
    :cond_5b
    invoke-static {v5}, Ldev/flexy/controlcenter/FocusModes;->userResolver(Landroid/content/Context;)Landroid/content/ContentResolver;

    move-result-object v2

    .line 1507
    if-eqz v2, :cond_6

    .line 1508
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    .line 1509
    sget-object v3, Landroid/provider/CalendarContract$Instances;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v3

    .line 1510
    const-wide/32 v4, 0x5265c00

    sub-long v4, v18, v4

    invoke-static {v3, v4, v5}, Landroid/content/ContentUris;->appendId(Landroid/net/Uri$Builder;J)Landroid/net/Uri$Builder;

    .line 1511
    const-wide/32 v4, 0x2932e00

    add-long v4, v4, v18

    invoke-static {v3, v4, v5}, Landroid/content/ContentUris;->appendId(Landroid/net/Uri$Builder;J)Landroid/net/Uri$Builder;

    .line 1512
    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "begin"

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-string v6, "end"

    aput-object v6, v4, v5

    const/4 v5, 0x2

    const-string v6, "title"

    aput-object v6, v4, v5

    .line 1514
    const-string v5, "allDay=0 AND visible=1 AND end>? AND selfAttendeeStatus!=2"

    .line 1519
    const/16 v16, 0x0

    .line 1520
    const-wide v12, 0x7fffffffffffffffL

    .line 1521
    const/4 v15, 0x0

    .line 1522
    const-wide v10, 0x7fffffffffffffffL

    .line 1523
    const/4 v9, 0x0

    .line 1525
    :try_start_9d
    invoke-virtual {v3}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v3

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    .line 1526
    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v6, v7

    const-string v7, "begin ASC"

    .line 1525
    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_b0
    .catchall {:try_start_9d .. :try_end_b0} :catchall_160

    move-result-object v14

    move-wide v2, v10

    move-object v6, v15

    move-object/from16 v9, v16

    .line 1527
    :cond_b5
    :goto_b5
    if-eqz v14, :cond_155

    :try_start_b7
    invoke-interface {v14}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_155

    .line 1528
    const/4 v4, 0x0

    invoke-interface {v14, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    .line 1529
    const/4 v7, 0x1

    invoke-interface {v14, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    .line 1530
    cmp-long v7, v10, v18

    if-lez v7, :cond_b5

    sub-long v16, v10, v18

    const-wide/32 v20, 0x5265c00

    cmp-long v7, v16, v20

    if-gtz v7, :cond_b5

    .line 1533
    cmp-long v7, v4, v18

    if-gtz v7, :cond_13e

    const/4 v7, 0x1

    move/from16 v16, v7

    .line 1534
    :goto_db
    if-eqz v16, :cond_142

    cmp-long v7, v10, v12

    if-gez v7, :cond_b5

    .line 1538
    :cond_e1
    const/4 v7, 0x0

    .line 1539
    if-nez v8, :cond_16d

    .line 1540
    const/4 v7, 0x2

    invoke-interface {v14, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 1541
    new-instance v15, Ljava/lang/StringBuilder;

    const/16 v17, 0x20

    move/from16 v0, v17

    invoke-direct {v15, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1542
    invoke-static {v4, v5}, Ldev/flexy/controlcenter/FocusModes;->timeText(J)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    const-string v20, " \u2013 "

    move-object/from16 v0, v17

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    invoke-static {v10, v11}, Ldev/flexy/controlcenter/FocusModes;->timeText(J)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, v17

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1543
    if-eqz v7, :cond_12e

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->isEmpty()Z

    move-result v17

    if-nez v17, :cond_12e

    .line 1544
    const/16 v17, 0x20

    move/from16 v0, v17

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v17

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v17

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1546
    :cond_12e
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object v15, v7

    .line 1548
    :goto_133
    new-instance v7, Ldev/flexy/controlcenter/FocusModes$Event;

    invoke-direct {v7, v10, v11, v15}, Ldev/flexy/controlcenter/FocusModes$Event;-><init>(JLjava/lang/String;)V
    :try_end_138
    .catchall {:try_start_b7 .. :try_end_138} :catchall_16a

    .line 1549
    if-eqz v16, :cond_151

    move-object v9, v7

    :goto_13b
    move-wide v12, v10

    .line 1556
    goto/16 :goto_b5

    .line 1533
    :cond_13e
    const/4 v7, 0x0

    move/from16 v16, v7

    goto :goto_db

    .line 1534
    :cond_142
    cmp-long v7, v4, v2

    if-gez v7, :cond_b5

    sub-long v20, v4, v18

    const-wide/32 v22, 0x2932e00

    cmp-long v7, v20, v22

    if-lez v7, :cond_e1

    goto/16 :goto_b5

    :cond_151
    move-wide v2, v4

    move-object v6, v7

    move-wide v10, v12

    .line 1554
    goto :goto_13b

    .line 1558
    :cond_155
    if-eqz v14, :cond_15a

    invoke-interface {v14}, Landroid/database/Cursor;->close()V

    .line 1560
    :cond_15a
    if-eqz v9, :cond_168

    :goto_15c
    sput-object v9, Ldev/flexy/controlcenter/FocusModes;->event:Ldev/flexy/controlcenter/FocusModes$Event;

    goto/16 :goto_6

    .line 1558
    :catchall_160
    move-exception v2

    move-object v3, v9

    :goto_162
    if-eqz v3, :cond_167

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 1559
    :cond_167
    throw v2

    :cond_168
    move-object v9, v6

    .line 1560
    goto :goto_15c

    .line 1558
    :catchall_16a
    move-exception v2

    move-object v3, v14

    goto :goto_162

    :cond_16d
    move-object v15, v7

    goto :goto_133
.end method

.method private static sameMode(Ldev/flexy/controlcenter/FocusModes$Mode;Ljava/lang/String;Ldev/flexy/controlcenter/FocusModes$Mode;Ljava/lang/String;Ljava/util/ArrayList;)Z
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldev/flexy/controlcenter/FocusModes$Mode;",
            "Ljava/lang/String;",
            "Ldev/flexy/controlcenter/FocusModes$Mode;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/FocusModes$Mode;",
            ">;)Z"
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1022
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    if-eqz v0, :cond_12

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    iget-object v3, p2, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    move v2, v1

    .line 1047
    :cond_11
    :goto_11
    return v2

    .line 1023
    :cond_12
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-eqz v0, :cond_1c

    iget-boolean v0, p2, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-eqz v0, :cond_1c

    move v2, v1

    goto :goto_11

    .line 1024
    :cond_1c
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-nez v0, :cond_24

    iget-boolean v0, p2, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-eqz v0, :cond_48

    .line 1025
    :cond_24
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-eqz v0, :cond_40

    move-object v0, p0

    .line 1026
    :goto_29
    iget-boolean v3, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-eqz v3, :cond_42

    .line 1027
    :goto_2d
    iget-boolean v3, p2, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-nez v3, :cond_46

    iget-object v3, p2, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    iget-boolean v4, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-eqz v4, :cond_44

    :goto_37
    invoke-static {v0, v3, p3}, Ldev/flexy/controlcenter/FocusModes;->dndName(Ldev/flexy/controlcenter/FocusModes$Mode;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_46

    move v0, v1

    :goto_3e
    move v2, v0

    goto :goto_11

    :cond_40
    move-object v0, p2

    .line 1025
    goto :goto_29

    :cond_42
    move-object p2, p0

    .line 1026
    goto :goto_2d

    :cond_44
    move-object p3, p1

    .line 1027
    goto :goto_37

    :cond_46
    move v0, v2

    goto :goto_3e

    .line 1029
    :cond_48
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_56

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    move v2, v1

    goto :goto_11

    .line 1030
    :cond_56
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    iget-boolean v3, p2, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-eq v0, v3, :cond_11

    .line 1031
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-eqz v0, :cond_92

    move-object v3, p0

    .line 1032
    :goto_61
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-eqz v0, :cond_94

    .line 1033
    :goto_65
    iget-boolean v0, p2, Ldev/flexy/controlcenter/FocusModes$Mode;->implicit:Z

    if-eqz v0, :cond_99

    .line 1034
    iget-boolean v0, v3, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-eqz v0, :cond_11

    const-string v0, "com.samsung.android.app.routines"

    iget-object v4, p2, Ldev/flexy/controlcenter/FocusModes$Mode;->owner:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 1035
    invoke-virtual {p4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_7b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_96

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusModes$Mode;

    .line 1036
    if-eq v0, v3, :cond_7b

    iget-boolean v5, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-eqz v5, :cond_7b

    iget-boolean v0, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-eqz v0, :cond_7b

    goto :goto_11

    :cond_92
    move-object v3, p2

    .line 1031
    goto :goto_61

    :cond_94
    move-object p2, p0

    .line 1032
    goto :goto_65

    :cond_96
    move v2, v1

    .line 1038
    goto/16 :goto_11

    .line 1040
    :cond_99
    iget v0, v3, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    if-lt v0, v1, :cond_11

    iget v0, v3, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    const/16 v4, 0x9

    if-gt v0, v4, :cond_11

    iget v0, v3, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    iget v4, p2, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    if-ne v0, v4, :cond_11

    .line 1042
    sget-object v5, Ldev/flexy/controlcenter/FocusModes;->MODE_OWNERS:[Ljava/lang/String;

    array-length v6, v5

    move v0, v2

    move v4, v2

    :goto_ae
    if-ge v0, v6, :cond_bc

    aget-object v7, v5, v0

    iget-object v8, p2, Ldev/flexy/controlcenter/FocusModes$Mode;->owner:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v4, v7

    add-int/lit8 v0, v0, 0x1

    goto :goto_ae

    .line 1043
    :cond_bc
    if-nez v4, :cond_c7

    iget v0, p2, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    if-ne v0, v1, :cond_11

    iget v0, p2, Ldev/flexy/controlcenter/FocusModes$Mode;->ruleType:I

    const/4 v4, 0x3

    if-ne v0, v4, :cond_11

    .line 1044
    :cond_c7
    invoke-virtual {p4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_cb
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusModes$Mode;

    .line 1045
    if-eq v0, v3, :cond_cb

    iget-boolean v5, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-eqz v5, :cond_cb

    iget v0, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    iget v5, v3, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    if-ne v0, v5, :cond_cb

    goto/16 :goto_11

    :cond_e5
    move v2, v1

    .line 1047
    goto/16 :goto_11
.end method

.method static secure()Z
    .registers 1

    .prologue
    .line 376
    sget-boolean v0, Ldev/flexy/controlcenter/FocusModes;->secure:Z

    return v0
.end method

.method private static str(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 1474
    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_6
    return-object v0

    :cond_7
    const/4 v0, 0x0

    goto :goto_6
.end method

.method static timeText(J)Ljava/lang/String;
    .registers 6

    .prologue
    .line 763
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 764
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 765
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 766
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusModes;->appendTime(Ljava/lang/StringBuilder;Ljava/util/Calendar;)V

    .line 767
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static toggle(Ldev/flexy/controlcenter/FocusModes$Mode;)V
    .registers 3

    .prologue
    .line 480
    if-nez p0, :cond_3

    .line 483
    :goto_2
    return-void

    .line 481
    :cond_3
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-eqz v0, :cond_b

    invoke-static {p0}, Ldev/flexy/controlcenter/FocusModes;->deactivate(Ldev/flexy/controlcenter/FocusModes$Mode;)V

    goto :goto_2

    .line 482
    :cond_b
    const-wide/16 v0, -0x1

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/FocusModes;->activate(Ldev/flexy/controlcenter/FocusModes$Mode;J)V

    goto :goto_2
.end method

.method static toggleDnd()V
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 610
    sget-object v4, Ldev/flexy/controlcenter/FocusModes;->snap:Ldev/flexy/controlcenter/FocusModes$Snapshot;

    .line 611
    const/4 v2, 0x0

    .line 612
    iget-object v5, v4, Ldev/flexy/controlcenter/FocusModes$Snapshot;->modes:[Ldev/flexy/controlcenter/FocusModes$Mode;

    array-length v6, v5

    move v3, v0

    :goto_8
    if-ge v3, v6, :cond_3e

    aget-object v1, v5, v3

    .line 613
    if-eqz v1, :cond_23

    iget-boolean v7, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-eqz v7, :cond_23

    .line 618
    :goto_12
    if-nez v1, :cond_27

    .line 619
    sget-object v1, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v1, v1, Ldev/flexy/controlcenter/Controls$State;->focus:Z

    if-nez v1, :cond_1b

    const/4 v0, 0x1

    .line 620
    :cond_1b
    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes$$Lambda$5;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->background(Ljava/lang/Runnable;)V

    .line 626
    :goto_22
    return-void

    .line 612
    :cond_23
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_8

    .line 623
    :cond_27
    iget-boolean v0, v4, Ldev/flexy/controlcenter/FocusModes$Snapshot;->real:Z

    if-eqz v0, :cond_33

    iget-boolean v0, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    .line 624
    :goto_2d
    if-eqz v0, :cond_38

    invoke-static {v1}, Ldev/flexy/controlcenter/FocusModes;->deactivate(Ldev/flexy/controlcenter/FocusModes$Mode;)V

    goto :goto_22

    .line 623
    :cond_33
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->focus:Z

    goto :goto_2d

    .line 625
    :cond_38
    const-wide/16 v2, -0x1

    invoke-static {v1, v2, v3}, Ldev/flexy/controlcenter/FocusModes;->activate(Ldev/flexy/controlcenter/FocusModes$Mode;J)V

    goto :goto_22

    :cond_3e
    move-object v1, v2

    goto :goto_12
.end method

.method static toggleLastUsed()V
    .registers 10

    .prologue
    const/4 v1, 0x0

    .line 570
    sget-object v2, Ldev/flexy/controlcenter/FocusModes;->snap:Ldev/flexy/controlcenter/FocusModes$Snapshot;

    .line 571
    iget-object v0, v2, Ldev/flexy/controlcenter/FocusModes$Snapshot;->main:Ldev/flexy/controlcenter/FocusModes$Mode;

    if-nez v0, :cond_1e

    iget-boolean v0, v2, Ldev/flexy/controlcenter/FocusModes$Snapshot;->real:Z

    if-nez v0, :cond_1e

    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->focus:Z

    if-eqz v0, :cond_1e

    iget-object v0, v2, Ldev/flexy/controlcenter/FocusModes$Snapshot;->modes:[Ldev/flexy/controlcenter/FocusModes$Mode;

    array-length v0, v0

    if-lez v0, :cond_1e

    .line 573
    iget-object v0, v2, Ldev/flexy/controlcenter/FocusModes$Snapshot;->modes:[Ldev/flexy/controlcenter/FocusModes$Mode;

    aget-object v0, v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->deactivate(Ldev/flexy/controlcenter/FocusModes$Mode;)V

    .line 589
    :cond_1d
    :goto_1d
    return-void

    .line 576
    :cond_1e
    iget-object v0, v2, Ldev/flexy/controlcenter/FocusModes$Snapshot;->main:Ldev/flexy/controlcenter/FocusModes$Mode;

    if-eqz v0, :cond_28

    .line 577
    iget-object v0, v2, Ldev/flexy/controlcenter/FocusModes$Snapshot;->main:Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->deactivate(Ldev/flexy/controlcenter/FocusModes$Mode;)V

    goto :goto_1d

    .line 580
    :cond_28
    const/4 v0, 0x0

    .line 581
    iget-object v3, v2, Ldev/flexy/controlcenter/FocusModes$Snapshot;->modes:[Ldev/flexy/controlcenter/FocusModes$Mode;

    array-length v4, v3

    move v2, v1

    :goto_2d
    if-ge v2, v4, :cond_55

    aget-object v1, v3, v2

    .line 582
    iget-boolean v5, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->manual:Z

    if-nez v5, :cond_39

    .line 581
    :cond_35
    :goto_35
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_2d

    .line 583
    :cond_39
    if-eqz v0, :cond_53

    iget-wide v6, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->lastUsed:J

    iget-wide v8, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->lastUsed:J

    cmp-long v5, v6, v8

    if-gtz v5, :cond_53

    iget-wide v6, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->lastUsed:J

    iget-wide v8, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->lastUsed:J

    cmp-long v5, v6, v8

    if-nez v5, :cond_35

    iget-boolean v5, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-eqz v5, :cond_35

    iget-boolean v5, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-nez v5, :cond_35

    :cond_53
    move-object v0, v1

    .line 585
    goto :goto_35

    .line 588
    :cond_55
    if-eqz v0, :cond_1d

    const-wide/16 v2, -0x1

    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/FocusModes;->activate(Ldev/flexy/controlcenter/FocusModes$Mode;J)V

    goto :goto_1d
.end method

.method private static trigger(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 1375
    sget-boolean v0, Ldev/flexy/controlcenter/FocusModes;->descriptionsTried:Z

    if-nez v0, :cond_2c

    .line 1376
    sput-boolean v6, Ldev/flexy/controlcenter/FocusModes;->descriptionsTried:Z

    .line 1378
    :try_start_9
    const-string v0, "com.android.settingslib.notification.modes.ZenModeDescriptions"

    const/4 v2, 0x0

    .line 1380
    invoke-static {}, Ldev/flexy/controlcenter/Sys;->classLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    .line 1378
    invoke-static {v0, v2, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 1381
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Landroid/content/Context;

    aput-object v4, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusModes;->descriptions:Ljava/lang/Object;
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_2c} :catch_5a

    .line 1386
    :cond_2c
    :goto_2c
    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->descriptions:Ljava/lang/Object;

    if-eqz v0, :cond_61

    sget-object v0, Ldev/flexy/controlcenter/FocusModes;->descriptions:Ljava/lang/Object;

    const-string v2, "getTriggerDescription"

    new-array v3, v6, [Ljava/lang/Object;

    aput-object p1, v3, v5

    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1388
    :goto_3c
    if-nez v0, :cond_46

    const-string v0, "getTriggerDescription"

    new-array v2, v5, [Ljava/lang/Object;

    invoke-static {p2, v0, v2}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1389
    :cond_46
    if-eqz v0, :cond_63

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1390
    :goto_50
    if-eqz v0, :cond_58

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_59

    :cond_58
    move-object v0, v1

    :cond_59
    return-object v0

    .line 1382
    :catch_5a
    move-exception v0

    .line 1383
    const-string v2, "focus descriptions"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2c

    :cond_61
    move-object v0, v1

    .line 1387
    goto :goto_3c

    :cond_63
    move-object v0, v1

    .line 1389
    goto :goto_50
.end method

.method private static twinOff(Ldev/flexy/controlcenter/FocusModes$Mode;)V
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 1633
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-nez v0, :cond_9

    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-eqz v0, :cond_f

    .line 1634
    :cond_9
    const-wide/16 v0, 0x0

    invoke-static {p0, v2, v0, v1}, Ldev/flexy/controlcenter/FocusModes;->write(Ldev/flexy/controlcenter/FocusModes$Mode;ZJ)V

    .line 1645
    :cond_e
    :goto_e
    return-void

    .line 1637
    :cond_f
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->conditionId:Landroid/net/Uri;

    if-eqz v0, :cond_e

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    if-eqz v0, :cond_e

    .line 1639
    :try_start_17
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 1641
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    iget-object v2, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->conditionId:Landroid/net/Uri;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/FocusModes;->condition(Landroid/net/Uri;Z)Landroid/service/notification/Condition;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->setAutomaticZenRuleState(Ljava/lang/String;Landroid/service/notification/Condition;)V
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_2f} :catch_30

    goto :goto_e

    .line 1642
    :catch_30
    move-exception v0

    .line 1643
    const-string v1, "focus twin state"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_e
.end method

.method static untilText(J)Ljava/lang/String;
    .registers 16

    .prologue
    const/4 v12, 0x2

    const/16 v11, 0x30

    const/16 v10, 0xa

    const/16 v9, 0x2f

    const/4 v1, 0x1

    .line 660
    invoke-static {}, Ldev/flexy/controlcenter/Lang;->lang()I

    move-result v2

    .line 661
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 662
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    .line 663
    invoke-virtual {v3, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 664
    invoke-static {v3}, Ldev/flexy/controlcenter/FocusModes;->dayIndex(Ljava/util/Calendar;)I

    move-result v4

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->dayIndex(Ljava/util/Calendar;)I

    move-result v0

    sub-int/2addr v4, v0

    .line 665
    if-gt v4, v1, :cond_24

    if-gez v4, :cond_4e

    :cond_24
    move v0, v1

    .line 666
    :goto_25
    invoke-virtual {v3, v12}, Ljava/util/Calendar;->get(I)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    .line 667
    const/4 v6, 0x5

    invoke-virtual {v3, v6}, Ljava/util/Calendar;->get(I)I

    move-result v6

    .line 668
    new-instance v7, Ljava/lang/StringBuilder;

    const/16 v8, 0x18

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 669
    packed-switch v2, :pswitch_data_14a

    .line 712
    :pswitch_3a
    const-string v2, "Until "

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 713
    if-ne v4, v1, :cond_135

    .line 714
    const-string v0, "tomorrow, "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 720
    :cond_46
    :goto_46
    invoke-static {v7, v3}, Ldev/flexy/controlcenter/FocusModes;->appendTime(Ljava/lang/StringBuilder;Ljava/util/Calendar;)V

    .line 721
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 665
    :cond_4e
    const/4 v0, 0x0

    goto :goto_25

    .line 671
    :pswitch_50
    const-string v2, "\u0414\u043e "

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 672
    if-ne v4, v1, :cond_5d

    .line 673
    const-string v0, "\u0437\u0430\u0432\u0442\u0440\u0430, "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_46

    .line 674
    :cond_5d
    if-eqz v0, :cond_46

    .line 675
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 676
    if-ge v5, v10, :cond_6d

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 677
    :cond_6d
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_46

    .line 682
    :pswitch_77
    const/16 v2, 0xb

    invoke-virtual {v3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    .line 683
    sget-boolean v8, Ldev/flexy/controlcenter/FocusModes;->h24:Z

    if-eqz v8, :cond_96

    if-ne v2, v1, :cond_9a

    :cond_83
    const-string v2, "a la "

    .line 684
    :goto_85
    const-string v8, "Hasta "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 685
    if-ne v4, v1, :cond_9d

    const-string v0, "ma\u00f1ana "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_46

    .line 683
    :cond_96
    rem-int/lit8 v2, v2, 0xc

    if-eq v2, v1, :cond_83

    :cond_9a
    const-string v2, "a las "

    goto :goto_85

    .line 686
    :cond_9d
    if-eqz v0, :cond_bb

    const-string v0, "el "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 687
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_46

    .line 688
    :cond_bb
    invoke-virtual {v2, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_46

    .line 691
    :pswitch_c3
    const-string v2, "At\u00e9 "

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 692
    if-ne v4, v1, :cond_d1

    .line 693
    const-string v0, "amanh\u00e3, "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_46

    .line 694
    :cond_d1
    if-eqz v0, :cond_46

    .line 695
    if-ge v6, v10, :cond_d8

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 696
    :cond_d8
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 697
    if-ge v5, v10, :cond_e4

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 698
    :cond_e4
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_46

    .line 702
    :pswitch_ef
    const-string v2, "Hingga "

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 703
    if-ne v4, v1, :cond_fd

    const-string v0, "besok, "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_46

    .line 704
    :cond_fd
    if-eqz v0, :cond_46

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_46

    .line 707
    :pswitch_112
    const-string v2, "\u062d\u062a\u0649 "

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 708
    if-ne v4, v1, :cond_120

    const-string v0, "\u0627\u0644\u063a\u062f\u060c "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_46

    .line 709
    :cond_120
    if-eqz v0, :cond_46

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u060c "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_46

    .line 715
    :cond_135
    if-eqz v0, :cond_46

    .line 716
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_46

    .line 669
    :pswitch_data_14a
    .packed-switch 0x1
        :pswitch_50
        :pswitch_3a
        :pswitch_77
        :pswitch_c3
        :pswitch_ef
        :pswitch_112
    .end packed-switch
.end method

.method private static userResolver(Landroid/content/Context;)Landroid/content/ContentResolver;
    .registers 8

    .prologue
    const v5, 0x186a0

    const/4 v2, 0x0

    .line 1569
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    div-int v1, v0, v5

    .line 1572
    :try_start_a
    const-class v0, Landroid/app/ActivityManager;

    const-string v3, "getCurrentUser"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    .line 1573
    invoke-virtual {v0, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1574
    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_34

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_26} :catch_2e

    move-result v0

    .line 1578
    :goto_27
    if-ne v0, v1, :cond_36

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1586
    :goto_2d
    return-object v0

    .line 1575
    :catch_2e
    move-exception v0

    .line 1576
    const-string v3, "focus current user"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_34
    move v0, v1

    goto :goto_27

    .line 1580
    :cond_36
    mul-int/2addr v0, v5

    :try_start_37
    invoke-static {v0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 1581
    const-class v1, Landroid/content/Context;

    const-string v3, "createContextAsUser"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Landroid/os/UserHandle;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    const/4 v4, 0x0

    .line 1582
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v0

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1583
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_6d

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    :try_end_6b
    .catch Ljava/lang/Throwable; {:try_start_37 .. :try_end_6b} :catch_6f

    move-result-object v0

    goto :goto_2d

    :cond_6d
    move-object v0, v2

    goto :goto_2d

    .line 1584
    :catch_6f
    move-exception v0

    .line 1585
    const-string v1, "focus calendar user"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v0, v2

    .line 1586
    goto :goto_2d
.end method

.method static version()I
    .registers 1

    .prologue
    .line 366
    sget v0, Ldev/flexy/controlcenter/FocusModes;->version:I

    return v0
.end method

.method private static write(Ldev/flexy/controlcenter/FocusModes$Mode;ZJ)V
    .registers 16

    .prologue
    const/4 v8, 0x4

    const/4 v10, 0x3

    const/4 v9, 0x2

    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 1594
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-eqz v0, :cond_d

    .line 1595
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/FocusRoutines;->write(Ldev/flexy/controlcenter/FocusModes$Mode;Z)V

    .line 1625
    :cond_c
    :goto_c
    return-void

    .line 1598
    :cond_d
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v1

    .line 1599
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 1600
    iget-boolean v4, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-eqz v4, :cond_88

    .line 1601
    if-eqz p1, :cond_83

    const-wide/16 v4, 0x0

    cmp-long v4, p2, v4

    if-lez v4, :cond_83

    invoke-static {v1, p2, p3}, Ldev/flexy/controlcenter/FocusModes;->countdown(Landroid/content/Context;J)Landroid/net/Uri;

    move-result-object v1

    move-object v4, v1

    .line 1602
    :goto_2a
    if-eqz p1, :cond_86

    move v1, v2

    .line 1603
    :goto_2d
    const-string v5, "setZenMode"

    new-array v6, v8, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v3

    const-class v7, Landroid/net/Uri;

    aput-object v7, v6, v2

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v9

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v10

    new-array v7, v8, [Ljava/lang/Object;

    .line 1605
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v3

    aput-object v4, v7, v2

    const-string v8, "ControlCenter"

    aput-object v8, v7, v9

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    aput-object v8, v7, v10

    .line 1603
    invoke-static {v0, v5, v6, v7}, Ldev/flexy/controlcenter/FocusModes;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c

    .line 1608
    const-string v5, "setZenMode"

    new-array v6, v10, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v3

    const-class v7, Landroid/net/Uri;

    aput-object v7, v6, v2

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v9

    new-array v7, v10, [Ljava/lang/Object;

    .line 1609
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v7, v3

    aput-object v4, v7, v2

    const-string v1, "ControlCenter"

    aput-object v1, v7, v9

    .line 1608
    invoke-static {v0, v5, v6, v7}, Ldev/flexy/controlcenter/FocusModes;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 1612
    invoke-static {p1}, Ldev/flexy/controlcenter/FocusModes;->dndFallback(Z)V

    goto :goto_c

    .line 1601
    :cond_83
    const/4 v1, 0x0

    move-object v4, v1

    goto :goto_2a

    :cond_86
    move v1, v3

    .line 1602
    goto :goto_2d

    .line 1615
    :cond_88
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->conditionId:Landroid/net/Uri;

    if-eqz v1, :cond_90

    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    if-nez v1, :cond_95

    .line 1616
    :cond_90
    invoke-static {p0}, Ldev/flexy/controlcenter/FocusModes;->noWay(Ldev/flexy/controlcenter/FocusModes$Mode;)V

    goto/16 :goto_c

    .line 1620
    :cond_95
    :try_start_95
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    iget-object v2, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->conditionId:Landroid/net/Uri;

    invoke-static {v2, p1}, Ldev/flexy/controlcenter/FocusModes;->condition(Landroid/net/Uri;Z)Landroid/service/notification/Condition;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->setAutomaticZenRuleState(Ljava/lang/String;Landroid/service/notification/Condition;)V
    :try_end_a0
    .catch Ljava/lang/Throwable; {:try_start_95 .. :try_end_a0} :catch_a2

    goto/16 :goto_c

    .line 1621
    :catch_a2
    move-exception v0

    .line 1622
    const-string v1, "focus rule state"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusModes;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1623
    invoke-static {p0}, Ldev/flexy/controlcenter/FocusModes;->noWay(Ldev/flexy/controlcenter/FocusModes$Mode;)V

    goto/16 :goto_c
.end method
