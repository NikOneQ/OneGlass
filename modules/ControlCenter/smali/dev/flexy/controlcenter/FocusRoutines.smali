.class final Ldev/flexy/controlcenter/FocusRoutines;
.super Ljava/lang/Object;
.source "FocusRoutines.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/FocusRoutines$Entry;,
        Ldev/flexy/controlcenter/FocusRoutines$TileState;,
        Ldev/flexy/controlcenter/FocusRoutines$Item;,
        Ldev/flexy/controlcenter/FocusRoutines$Look;,
        Ldev/flexy/controlcenter/FocusRoutines$Mask;,
        Ldev/flexy/controlcenter/FocusRoutines$Node;,
        Ldev/flexy/controlcenter/FocusRoutines$Capture;
    }
.end annotation


# static fields
.field private static final CALLBACK:Ljava/lang/String; = "com.android.systemui.plugins.qs.QSTile$Callback"

.field private static final CAPTURE:Ljava/lang/reflect/InvocationHandler;

.field private static final CHECKING:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final CHECK_EVERY_MS:J = 0xea60L

.field private static final CUSTOM_COLORS:[I

.field private static final DETAIL_META:Ljava/lang/String; = "android.service.quicksettings.SEM_SUPPORT_DETAIL_VIEW"

.field private static final EXPECT_MS:J = 0x1388L

.field private static final EXPIRED:Ljava/lang/Runnable;

.field private static final FETCH:Ljava/lang/Runnable;

.field private static final FIELDS:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Class",
            "<*>;[",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field static final G_BOOK:Ljava/lang/String; = "routine.book"

.field static final G_CAR:Ljava/lang/String; = "routine.car"

.field static final G_GAME:Ljava/lang/String; = "routine.game"

.field static final G_LEAF:Ljava/lang/String; = "routine.leaf"

.field static final G_MODE:Ljava/lang/String; = "routine.mode"

.field static final G_RUN:Ljava/lang/String; = "routine.run"

.field static final G_THEATER:Ljava/lang/String; = "routine.theater"

.field static final ID_PREFIX:Ljava/lang/String; = "routine:"

.field private static final KEY_KINDS:[I

.field private static final KEY_WORDS:[[Ljava/lang/String;

.field private static final LAST_USED:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOGGED:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOOKS:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ldev/flexy/controlcenter/FocusRoutines$Look;",
            ">;"
        }
    .end annotation
.end field

.field private static final MASK_PX:I = 0x48

.field private static final MAX_ITEMS:I = 0x18

.field private static final MAX_LOOKS:I = 0x30

.field private static final PI_WORDS:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Landroid/app/PendingIntent;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final PKG:Ljava/lang/String; = "com.samsung.android.app.routines"

.field private static final QUEUED:Ljava/util/concurrent/atomic/AtomicBoolean;

.field static final SPEC:Ljava/lang/String; = "custom(com.samsung.android.app.routines/.LifestyleModeTile)"

.field private static final SYNTHETIC:Ljava/lang/String; = "routine.tile:"

.field private static final TILE:Landroid/content/ComponentName;

.field private static final TILE_CALLBACK:Ljava/lang/reflect/InvocationHandler;

.field private static volatile announced:Ljava/lang/String;

.field private static applyHasSize:Z

.field private static applyMethod:Ljava/lang/reflect/Method;

.field private static callback:Ljava/lang/Object;

.field private static capturing:Ldev/flexy/controlcenter/FocusRoutines$Capture;

.field private static volatile checkedAt:J

.field private static volatile detail:Z

.field private static emptyReads:I

.field private static volatile entries:[Ldev/flexy/controlcenter/FocusRoutines$Entry;

.field private static volatile expectId:Ljava/lang/String;

.field private static volatile expectOn:Z

.field private static volatile expectUntil:J

.field private static volatile fetched:Z

.field private static handlerClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class",
            "<*>;"
        }
    .end annotation
.end field

.field private static handlerProxy:Ljava/lang/Object;

.field private static imageResource:Ljava/lang/reflect/Field;

.field private static imageResourceTried:Z

.field private static items:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/FocusRoutines$Item;",
            ">;"
        }
    .end annotation
.end field

.field private static lastLogged:Ljava/lang/String;

.field private static lastLooks:Ljava/lang/String;

.field private static panelCtx:Landroid/content/Context;

.field private static panelFor:Ljava/lang/String;

.field private static piGetIntent:Ljava/lang/reflect/Method;

.field private static piIntentFailed:Z

.field private static volatile present:Z

.field private static retries:I

.field private static volatile shown:Z

.field private static volatile tileRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile tileState:Ldev/flexy/controlcenter/FocusRoutines$TileState;


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .prologue
    const/4 v9, 0x4

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 116
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.samsung.android.app.routines"

    const-string v2, "com.samsung.android.app.routines.LifestyleModeTile"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->TILE:Landroid/content/ComponentName;

    .line 140
    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_162

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->CUSTOM_COLORS:[I

    .line 286
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->CHECKING:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 289
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->tileRef:Ljava/lang/ref/WeakReference;

    .line 292
    new-instance v0, Ldev/flexy/controlcenter/FocusRoutines$TileState;

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/FocusRoutines$TileState;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->tileState:Ldev/flexy/controlcenter/FocusRoutines$TileState;

    .line 296
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->LAST_USED:Ljava/util/concurrent/ConcurrentHashMap;

    .line 298
    new-array v0, v5, [Ldev/flexy/controlcenter/FocusRoutines$Entry;

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->entries:[Ldev/flexy/controlcenter/FocusRoutines$Entry;

    .line 301
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->items:Ljava/util/ArrayList;

    .line 303
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->LOOKS:Ljava/util/HashMap;

    .line 311
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->FIELDS:Ljava/util/HashMap;

    .line 313
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->PI_WORDS:Ljava/util/HashMap;

    .line 318
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->QUEUED:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 327
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->LOGGED:Ljava/util/HashSet;

    .line 526
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines$$Lambda$12;->lambdaFactory$()Ljava/lang/reflect/InvocationHandler;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->TILE_CALLBACK:Ljava/lang/reflect/InvocationHandler;

    .line 590
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines$$Lambda$13;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->EXPIRED:Ljava/lang/Runnable;

    .line 622
    new-instance v0, Ldev/flexy/controlcenter/FocusRoutines$1;

    invoke-direct {v0}, Ldev/flexy/controlcenter/FocusRoutines$1;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->FETCH:Ljava/lang/Runnable;

    .line 982
    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_178

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->KEY_KINDS:[I

    .line 985
    const/16 v0, 0x9

    new-array v0, v0, [[Ljava/lang/String;

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "sleep"

    aput-object v2, v1, v5

    const-string v2, "sleeping"

    aput-object v2, v1, v6

    const-string v2, "bedtime"

    aput-object v2, v1, v7

    const-string v2, "bed"

    aput-object v2, v1, v8

    const-string v2, "night"

    aput-object v2, v1, v9

    const/4 v2, 0x5

    const-string v3, "nighttime"

    aput-object v3, v1, v2

    aput-object v1, v0, v5

    new-array v1, v8, [Ljava/lang/String;

    const-string v2, "driving"

    aput-object v2, v1, v5

    const-string v2, "drive"

    aput-object v2, v1, v6

    const-string v2, "car"

    aput-object v2, v1, v7

    aput-object v1, v0, v6

    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "exercise"

    aput-object v2, v1, v5

    const-string v2, "exercising"

    aput-object v2, v1, v6

    const-string v2, "workout"

    aput-object v2, v1, v7

    const-string v2, "fitness"

    aput-object v2, v1, v8

    const-string v2, "sport"

    aput-object v2, v1, v9

    const/4 v2, 0x5

    const-string v3, "sports"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "running"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "gym"

    aput-object v3, v1, v2

    aput-object v1, v0, v7

    new-array v1, v8, [Ljava/lang/String;

    const-string v2, "work"

    aput-object v2, v1, v5

    const-string v2, "working"

    aput-object v2, v1, v6

    const-string v2, "office"

    aput-object v2, v1, v7

    aput-object v1, v0, v8

    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "relax"

    aput-object v2, v1, v5

    const-string v2, "relaxing"

    aput-object v2, v1, v6

    const-string v2, "relaxation"

    aput-object v2, v1, v7

    const-string v2, "mindful"

    aput-object v2, v1, v8

    const-string v2, "mindfulness"

    aput-object v2, v1, v9

    const/4 v2, 0x5

    const-string v3, "meditation"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "calm"

    aput-object v3, v1, v2

    aput-object v1, v0, v9

    const/4 v1, 0x5

    new-array v2, v8, [Ljava/lang/String;

    const-string v3, "game"

    aput-object v3, v2, v5

    const-string v3, "games"

    aput-object v3, v2, v6

    const-string v3, "gaming"

    aput-object v3, v2, v7

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v8, [Ljava/lang/String;

    const-string v3, "reading"

    aput-object v3, v2, v5

    const-string v3, "book"

    aput-object v3, v2, v6

    const-string v3, "books"

    aput-object v3, v2, v7

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "theater"

    aput-object v3, v2, v5

    const-string v3, "theatre"

    aput-object v3, v2, v6

    const-string v3, "movie"

    aput-object v3, v2, v7

    const-string v3, "movies"

    aput-object v3, v2, v8

    const-string v3, "cinema"

    aput-object v3, v2, v9

    aput-object v2, v0, v1

    const/16 v1, 0x8

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "personal"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->KEY_WORDS:[[Ljava/lang/String;

    .line 1426
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines$$Lambda$14;->lambdaFactory$()Ljava/lang/reflect/InvocationHandler;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->CAPTURE:Ljava/lang/reflect/InvocationHandler;

    return-void

    .line 140
    nop

    :array_162
    .array-data 4
        -0x6b00
        -0xcb38a7
        -0xff3842
        -0xcd521a
        -0xff8501
        -0xa7a92a
        -0x50ad22
        -0xd2ab
        -0x5d7ba2
    .end array-data

    .line 982
    :array_178
    .array-data 4
        0x1
        0x4
        0x5
        0x2
        0x6
        0x7
        0x8
        0x9
        0x3
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 329
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 330
    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3

    .prologue
    .line 113
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/FocusRoutines;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$100()Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    .prologue
    .line 113
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->QUEUED:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$200(Ljava/lang/Runnable;)V
    .registers 1

    .prologue
    .line 113
    invoke-static {p0}, Ldev/flexy/controlcenter/FocusRoutines;->fetch(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$300(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 2

    .prologue
    .line 113
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private static action(Ljava/lang/Object;Ldev/flexy/controlcenter/FocusRoutines$Node;Landroid/content/res/Resources;Ljava/util/ArrayList;Ljava/util/Set;I)V
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ldev/flexy/controlcenter/FocusRoutines$Node;",
            "Landroid/content/res/Resources;",
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/FocusRoutines$Node;",
            ">;",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/Object;",
            ">;I)V"
        }
    .end annotation

    .prologue
    .line 1170
    if-nez p0, :cond_3

    .line 1221
    :cond_2
    return-void

    .line 1171
    :cond_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusRoutines;->fields(Ljava/lang/Class;)[Ljava/lang/reflect/Field;

    move-result-object v10

    .line 1172
    const/4 v7, 0x0

    .line 1173
    array-length v2, v10

    const/4 v0, 0x0

    move v1, v0

    :goto_f
    if-ge v1, v2, :cond_2f

    aget-object v0, v10, v1

    .line 1174
    const-string v3, "mMethodName"

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_24

    move-object v0, v7

    .line 1173
    :goto_20
    add-int/lit8 v1, v1, 0x1

    move-object v7, v0

    goto :goto_f

    .line 1175
    :cond_24
    invoke-static {v0, p0}, Ldev/flexy/controlcenter/FocusRoutines;->value(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1176
    instance-of v3, v0, Ljava/lang/String;

    if-eqz v3, :cond_14d

    check-cast v0, Ljava/lang/String;

    goto :goto_20

    .line 1178
    :cond_2f
    array-length v11, v10

    const/4 v0, 0x0

    move v9, v0

    :goto_32
    if-ge v9, v11, :cond_2

    aget-object v1, v10, v9

    .line 1179
    invoke-static {v1, p0}, Ldev/flexy/controlcenter/FocusRoutines;->value(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1180
    if-nez v0, :cond_40

    .line 1178
    :cond_3c
    :goto_3c
    add-int/lit8 v0, v9, 0x1

    move v9, v0

    goto :goto_32

    .line 1181
    :cond_40
    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v1

    .line 1182
    instance-of v2, v0, Landroid/widget/RemoteViews;

    if-eqz v2, :cond_54

    .line 1183
    add-int/lit8 v5, p5, 0x1

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/FocusRoutines;->scan(Ljava/lang/Object;Ldev/flexy/controlcenter/FocusRoutines$Node;Landroid/content/res/Resources;Ljava/util/ArrayList;Ljava/util/Set;I)V

    goto :goto_3c

    .line 1184
    :cond_54
    instance-of v2, v0, [Ljava/lang/Object;

    if-eqz v2, :cond_77

    move-object v6, v0

    .line 1185
    check-cast v6, [Ljava/lang/Object;

    .line 1186
    const/4 v0, 0x0

    array-length v1, v6

    const/16 v2, 0x40

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v12

    move v8, v0

    :goto_64
    if-ge v8, v12, :cond_3c

    .line 1187
    aget-object v0, v6, v8

    add-int/lit8 v5, p5, 0x1

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/FocusRoutines;->scan(Ljava/lang/Object;Ldev/flexy/controlcenter/FocusRoutines$Node;Landroid/content/res/Resources;Ljava/util/ArrayList;Ljava/util/Set;I)V

    .line 1186
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_64

    .line 1189
    :cond_77
    instance-of v2, v0, Ljava/util/List;

    if-eqz v2, :cond_9f

    move-object v6, v0

    .line 1190
    check-cast v6, Ljava/util/List;

    .line 1191
    const/4 v0, 0x0

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x40

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v12

    move v8, v0

    :goto_8a
    if-ge v8, v12, :cond_3c

    .line 1192
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v5, p5, 0x1

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/FocusRoutines;->scan(Ljava/lang/Object;Ldev/flexy/controlcenter/FocusRoutines$Node;Landroid/content/res/Resources;Ljava/util/ArrayList;Ljava/util/Set;I)V

    .line 1191
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_8a

    .line 1194
    :cond_9f
    instance-of v2, v0, Ljava/lang/CharSequence;

    if-eqz v2, :cond_b4

    .line 1195
    const-string v2, "mMethodName"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3c

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Ldev/flexy/controlcenter/FocusRoutines;->text(Ldev/flexy/controlcenter/FocusRoutines$Node;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3c

    .line 1196
    :cond_b4
    instance-of v2, v0, Landroid/graphics/drawable/Icon;

    if-eqz v2, :cond_c1

    .line 1197
    check-cast v0, Landroid/graphics/drawable/Icon;

    iget-object v1, p1, Ldev/flexy/controlcenter/FocusRoutines$Node;->icons:Ljava/lang/StringBuilder;

    invoke-static {v0, p2, v1}, Ldev/flexy/controlcenter/FocusRoutines;->iconWords(Landroid/graphics/drawable/Icon;Landroid/content/res/Resources;Ljava/lang/StringBuilder;)V

    goto/16 :goto_3c

    .line 1198
    :cond_c1
    instance-of v2, v0, Landroid/content/Intent;

    if-eqz v2, :cond_ce

    .line 1199
    check-cast v0, Landroid/content/Intent;

    iget-object v1, p1, Ldev/flexy/controlcenter/FocusRoutines$Node;->other:Ljava/lang/StringBuilder;

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FocusRoutines;->words(Landroid/content/Intent;Ljava/lang/StringBuilder;)V

    goto/16 :goto_3c

    .line 1200
    :cond_ce
    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_ff

    .line 1203
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1204
    const-string v2, "mResId"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_fa

    const-string v2, "mValue"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    if-eqz v7, :cond_3c

    const-string v1, "Resource"

    .line 1205
    invoke-virtual {v7, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_fa

    const-string v1, "setText"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 1206
    :cond_fa
    invoke-static {p1, p2, v0, v7}, Ldev/flexy/controlcenter/FocusRoutines;->resource(Ldev/flexy/controlcenter/FocusRoutines$Node;Landroid/content/res/Resources;ILjava/lang/String;)V

    goto/16 :goto_3c

    .line 1209
    :cond_ff
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 1210
    const-string v2, "RemoteCollectionItems"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_132

    .line 1211
    const-string v1, "mViews"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1212
    instance-of v1, v0, [Ljava/lang/Object;

    if-eqz v1, :cond_3c

    move-object v6, v0

    .line 1213
    check-cast v6, [Ljava/lang/Object;

    array-length v12, v6

    const/4 v0, 0x0

    move v8, v0

    :goto_11f
    if-ge v8, v12, :cond_3c

    aget-object v0, v6, v8

    add-int/lit8 v5, p5, 0x1

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/FocusRoutines;->scan(Ljava/lang/Object;Ldev/flexy/controlcenter/FocusRoutines$Node;Landroid/content/res/Resources;Ljava/util/ArrayList;Ljava/util/Set;I)V

    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_11f

    .line 1215
    :cond_132
    const-string v2, "RemoteResponse"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 1216
    const-string v1, "mFillIntent"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1217
    instance-of v1, v0, Landroid/content/Intent;

    if-eqz v1, :cond_3c

    check-cast v0, Landroid/content/Intent;

    iget-object v1, p1, Ldev/flexy/controlcenter/FocusRoutines$Node;->other:Ljava/lang/StringBuilder;

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FocusRoutines;->words(Landroid/content/Intent;Ljava/lang/StringBuilder;)V

    goto/16 :goto_3c

    :cond_14d
    move-object v0, v7

    goto/16 :goto_20
.end method

.method private static adapter(Landroid/widget/AdapterView;ILjava/util/ArrayList;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;I",
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/FocusRoutines$Item;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/4 v8, 0x0

    .line 1464
    invoke-virtual {p0}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v3

    .line 1465
    if-nez v3, :cond_8

    .line 1496
    :cond_7
    return-void

    .line 1466
    :cond_8
    invoke-interface {v3}, Landroid/widget/Adapter;->getCount()I

    move-result v0

    const/16 v1, 0x20

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 1467
    const/4 v0, 0x0

    move v2, v0

    :goto_14
    if-ge v2, v4, :cond_7

    .line 1470
    const/4 v0, 0x0

    :try_start_17
    invoke-interface {v3, v2, v0, p0}, Landroid/widget/Adapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_1a} :catch_21

    move-result-object v0

    .line 1475
    if-nez v0, :cond_28

    .line 1467
    :cond_1d
    :goto_1d
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_14

    .line 1471
    :catch_21
    move-exception v0

    .line 1472
    const-string v1, "routines item view"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1d

    .line 1476
    :cond_28
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 1477
    add-int/lit8 v5, p1, 0x1

    invoke-static {v0, v5, p2}, Ldev/flexy/controlcenter/FocusRoutines;->walk(Landroid/view/View;ILjava/util/ArrayList;)V

    .line 1478
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-gt v5, v1, :cond_1d

    .line 1479
    new-instance v5, Ldev/flexy/controlcenter/FocusRoutines$Capture;

    invoke-direct {v5, v8}, Ldev/flexy/controlcenter/FocusRoutines$Capture;-><init>(Ldev/flexy/controlcenter/FocusRoutines$1;)V

    .line 1480
    sput-object v5, Ldev/flexy/controlcenter/FocusRoutines;->capturing:Ldev/flexy/controlcenter/FocusRoutines$Capture;

    .line 1482
    :try_start_3e
    invoke-interface {v3, v2}, Landroid/widget/Adapter;->getItemId(I)J

    move-result-wide v6

    invoke-virtual {p0, v0, v2, v6, v7}, Landroid/widget/AdapterView;->performItemClick(Landroid/view/View;IJ)Z
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_3e .. :try_end_45} :catch_66
    .catchall {:try_start_3e .. :try_end_45} :catchall_6f

    .line 1486
    sput-object v8, Ldev/flexy/controlcenter/FocusRoutines;->capturing:Ldev/flexy/controlcenter/FocusRoutines$Capture;

    .line 1488
    :goto_47
    iget-object v1, v5, Ldev/flexy/controlcenter/FocusRoutines$Capture;->pi:Landroid/app/PendingIntent;

    if-eqz v1, :cond_1d

    .line 1489
    new-instance v1, Ldev/flexy/controlcenter/FocusRoutines$Item;

    invoke-direct {v1, v8}, Ldev/flexy/controlcenter/FocusRoutines$Item;-><init>(Ldev/flexy/controlcenter/FocusRoutines$1;)V

    .line 1490
    iput-object v0, v1, Ldev/flexy/controlcenter/FocusRoutines$Item;->root:Landroid/view/View;

    .line 1491
    iget-object v6, v5, Ldev/flexy/controlcenter/FocusRoutines$Capture;->view:Landroid/view/View;

    if-eqz v6, :cond_58

    iget-object v0, v5, Ldev/flexy/controlcenter/FocusRoutines$Capture;->view:Landroid/view/View;

    :cond_58
    iput-object v0, v1, Ldev/flexy/controlcenter/FocusRoutines$Item;->view:Landroid/view/View;

    .line 1492
    iget-object v0, v5, Ldev/flexy/controlcenter/FocusRoutines$Capture;->pi:Landroid/app/PendingIntent;

    iput-object v0, v1, Ldev/flexy/controlcenter/FocusRoutines$Item;->pi:Landroid/app/PendingIntent;

    .line 1493
    iget-object v0, v5, Ldev/flexy/controlcenter/FocusRoutines$Capture;->response:Ljava/lang/Object;

    iput-object v0, v1, Ldev/flexy/controlcenter/FocusRoutines$Item;->response:Ljava/lang/Object;

    .line 1494
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    .line 1483
    :catch_66
    move-exception v1

    .line 1484
    :try_start_67
    const-string v6, "routines item click"

    invoke-static {v6, v1}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_6c
    .catchall {:try_start_67 .. :try_end_6c} :catchall_6f

    .line 1486
    sput-object v8, Ldev/flexy/controlcenter/FocusRoutines;->capturing:Ldev/flexy/controlcenter/FocusRoutines$Capture;

    goto :goto_47

    :catchall_6f
    move-exception v0

    sput-object v8, Ldev/flexy/controlcenter/FocusRoutines;->capturing:Ldev/flexy/controlcenter/FocusRoutines$Capture;

    .line 1487
    throw v0
.end method

.method private static add(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1359
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1361
    :cond_8
    :goto_8
    return-void

    .line 1360
    :cond_9
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_8
.end method

.method private static addIcon(Ldev/flexy/controlcenter/FocusRoutines$Item;Landroid/view/View;Landroid/graphics/drawable/Drawable;)V
    .registers 5

    .prologue
    .line 1583
    if-eqz p2, :cond_b

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->icons:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_c

    .line 1589
    :cond_b
    :goto_b
    return-void

    .line 1584
    :cond_c
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->icons:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    .line 1585
    if-ne v0, p2, :cond_12

    goto :goto_b

    .line 1587
    :cond_21
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->icons:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1588
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->iconViews:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b
.end method

.method private static apply(Landroid/content/Context;Landroid/widget/RemoteViews;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v9, 0x4

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 1406
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->applyMethod:Ljava/lang/reflect/Method;

    if-nez v0, :cond_49

    .line 1407
    const-string v0, "android.widget.RemoteViews$InteractionHandler"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->handlerClass:Ljava/lang/Class;

    .line 1408
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->handlerClass:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    new-array v1, v6, [Ljava/lang/Class;

    sget-object v2, Ldev/flexy/controlcenter/FocusRoutines;->handlerClass:Ljava/lang/Class;

    aput-object v2, v1, v5

    sget-object v2, Ldev/flexy/controlcenter/FocusRoutines;->CAPTURE:Ljava/lang/reflect/InvocationHandler;

    invoke-static {v0, v1, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->handlerProxy:Ljava/lang/Object;

    .line 1411
    :try_start_25
    const-class v0, Landroid/widget/RemoteViews;

    const-string v1, "apply"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Landroid/content/Context;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-class v4, Landroid/view/ViewGroup;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    sget-object v4, Ldev/flexy/controlcenter/FocusRoutines;->handlerClass:Ljava/lang/Class;

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-class v4, Landroid/util/SizeF;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->applyMethod:Ljava/lang/reflect/Method;

    .line 1413
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/FocusRoutines;->applyHasSize:Z
    :try_end_49
    .catch Ljava/lang/NoSuchMethodException; {:try_start_25 .. :try_end_49} :catch_67

    .line 1420
    :cond_49
    :goto_49
    sget-boolean v0, Ldev/flexy/controlcenter/FocusRoutines;->applyHasSize:Z

    if-eqz v0, :cond_83

    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->applyMethod:Ljava/lang/reflect/Method;

    new-array v1, v9, [Ljava/lang/Object;

    aput-object p0, v1, v5

    aput-object p2, v1, v6

    sget-object v2, Ldev/flexy/controlcenter/FocusRoutines;->handlerProxy:Ljava/lang/Object;

    aput-object v2, v1, v7

    const/4 v2, 0x0

    aput-object v2, v1, v8

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1422
    :goto_60
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_94

    check-cast v0, Landroid/view/View;

    :goto_66
    return-object v0

    .line 1414
    :catch_67
    move-exception v0

    .line 1415
    const-class v0, Landroid/widget/RemoteViews;

    const-string v1, "apply"

    new-array v2, v8, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    aput-object v3, v2, v5

    const-class v3, Landroid/view/ViewGroup;

    aput-object v3, v2, v6

    sget-object v3, Ldev/flexy/controlcenter/FocusRoutines;->handlerClass:Ljava/lang/Class;

    aput-object v3, v2, v7

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->applyMethod:Ljava/lang/reflect/Method;

    .line 1417
    sput-boolean v5, Ldev/flexy/controlcenter/FocusRoutines;->applyHasSize:Z

    goto :goto_49

    .line 1421
    :cond_83
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->applyMethod:Ljava/lang/reflect/Method;

    new-array v1, v8, [Ljava/lang/Object;

    aput-object p0, v1, v5

    aput-object p2, v1, v6

    sget-object v2, Ldev/flexy/controlcenter/FocusRoutines;->handlerProxy:Ljava/lang/Object;

    aput-object v2, v1, v7

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_60

    .line 1422
    :cond_94
    const/4 v0, 0x0

    goto :goto_66
.end method

.method private static attachTile()V
    .registers 6

    .prologue
    const/4 v5, 0x0

    .line 488
    const-string v0, "custom(com.samsung.android.app.routines/.LifestyleModeTile)"

    invoke-static {v0}, Ldev/flexy/controlcenter/CtlTiles;->request(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 489
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->tileRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 490
    if-nez v1, :cond_1c

    .line 491
    if-eqz v0, :cond_14

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusRoutines;->detach(Ljava/lang/Object;)V

    .line 492
    :cond_14
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->tileRef:Ljava/lang/ref/WeakReference;

    .line 511
    :goto_1b
    return-void

    .line 495
    :cond_1c
    if-eq v1, v0, :cond_56

    .line 496
    if-eqz v0, :cond_23

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusRoutines;->detach(Ljava/lang/Object;)V

    .line 497
    :cond_23
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->tileRef:Ljava/lang/ref/WeakReference;

    .line 499
    :try_start_2a
    invoke-static {}, Ldev/flexy/controlcenter/Sys;->classLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 500
    const-string v2, "com.android.systemui.plugins.qs.QSTile$Callback"

    const/4 v3, 0x0

    .line 501
    if-eqz v0, :cond_5a

    .line 500
    :goto_33
    invoke-static {v2, v3, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 502
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->TILE_CALLBACK:Ljava/lang/reflect/InvocationHandler;

    invoke-static {v2, v3, v0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->callback:Ljava/lang/Object;

    .line 504
    const-string v0, "addCallback"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    sget-object v4, Ldev/flexy/controlcenter/FocusRoutines;->callback:Ljava/lang/Object;

    aput-object v4, v2, v3

    invoke-static {v1, v0, v2}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_56
    .catch Ljava/lang/Throwable; {:try_start_2a .. :try_end_56} :catch_63

    .line 510
    :cond_56
    :goto_56
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines;->readTile()V

    goto :goto_1b

    .line 501
    :cond_5a
    :try_start_5a
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    :try_end_61
    .catch Ljava/lang/Throwable; {:try_start_5a .. :try_end_61} :catch_63

    move-result-object v0

    goto :goto_33

    .line 505
    :catch_63
    move-exception v0

    .line 506
    sput-object v5, Ldev/flexy/controlcenter/FocusRoutines;->callback:Ljava/lang/Object;

    .line 507
    const-string v1, "routines tile callback"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_56
.end method

.method private static check(Z)V
    .registers 7

    .prologue
    .line 371
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 372
    if-nez p0, :cond_19

    sget-wide v2, Ldev/flexy/controlcenter/FocusRoutines;->checkedAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_19

    sget-wide v2, Ldev/flexy/controlcenter/FocusRoutines;->checkedAt:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    cmp-long v0, v0, v2

    if-gez v0, :cond_19

    .line 385
    :cond_18
    :goto_18
    return-void

    .line 373
    :cond_19
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v0

    .line 374
    if-eqz v0, :cond_18

    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->CHECKING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 375
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines$$Lambda$1;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_18
.end method

.method private static checkNow()V
    .registers 7

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v2, 0x0

    .line 388
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    .line 389
    if-nez v0, :cond_a

    .line 447
    :cond_9
    :goto_9
    return-void

    .line 390
    :cond_a
    sget-boolean v5, Ldev/flexy/controlcenter/FocusRoutines;->present:Z

    .line 394
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 396
    :try_start_10
    const-string v1, "com.samsung.android.app.routines"

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v6}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 397
    iget-boolean v1, v1, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-nez v1, :cond_76

    .line 398
    const-string v0, "disabled"
    :try_end_1d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_10 .. :try_end_1d} :catch_a8

    move v1, v2

    move v3, v2

    .line 417
    :goto_1f
    sput-boolean v1, Ldev/flexy/controlcenter/FocusRoutines;->detail:Z

    .line 418
    sput-boolean v3, Ldev/flexy/controlcenter/FocusRoutines;->present:Z

    .line 419
    if-eqz v3, :cond_af

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "focus: Modes and Routines found (LifestyleModeTile, "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 421
    :goto_3e
    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->announced:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4b

    .line 422
    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->announced:Ljava/lang/String;

    .line 423
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 425
    :cond_4b
    if-eq v3, v5, :cond_9

    .line 426
    if-nez v3, :cond_68

    .line 427
    new-array v0, v2, [Ldev/flexy/controlcenter/FocusRoutines$Entry;

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->entries:[Ldev/flexy/controlcenter/FocusRoutines$Entry;

    .line 428
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->items:Ljava/util/ArrayList;

    .line 429
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->LOOKS:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 430
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->PI_WORDS:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 431
    sput-object v4, Ldev/flexy/controlcenter/FocusRoutines;->panelCtx:Landroid/content/Context;

    .line 432
    sput-object v4, Ldev/flexy/controlcenter/FocusRoutines;->panelFor:Ljava/lang/String;

    .line 434
    :cond_68
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    .line 435
    if-eqz v0, :cond_9

    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines$$Lambda$2;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_9

    .line 402
    :cond_76
    :try_start_76
    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->TILE:Landroid/content/ComponentName;

    const/16 v6, 0x80

    invoke-virtual {v0, v1, v6}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;
    :try_end_7d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_76 .. :try_end_7d} :catch_89

    move-result-object v0

    .line 406
    :goto_7e
    if-eqz v0, :cond_84

    :try_start_80
    iget-boolean v1, v0, Landroid/content/pm/ServiceInfo;->enabled:Z

    if-nez v1, :cond_8c

    .line 407
    :cond_84
    const-string v0, "no LifestyleModeTile"
    :try_end_86
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_80 .. :try_end_86} :catch_a8

    move v1, v2

    move v3, v2

    goto :goto_1f

    .line 403
    :catch_89
    move-exception v0

    move-object v0, v4

    goto :goto_7e

    .line 410
    :cond_8c
    :try_start_8c
    iget-object v1, v0, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    if-eqz v1, :cond_a2

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    const-string v1, "android.service.quicksettings.SEM_SUPPORT_DETAIL_VIEW"

    const/4 v6, 0x0

    invoke-virtual {v0, v1, v6}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z
    :try_end_98
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_8c .. :try_end_98} :catch_ca

    move-result v0

    if-eqz v0, :cond_a2

    move v1, v3

    .line 411
    :goto_9c
    if-eqz v1, :cond_a4

    :try_start_9e
    const-string v0, "detail view"

    goto/16 :goto_1f

    :cond_a2
    move v1, v2

    .line 410
    goto :goto_9c

    .line 411
    :cond_a4
    const-string v0, "no detail view: the running mode only"
    :try_end_a6
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_9e .. :try_end_a6} :catch_cd

    goto/16 :goto_1f

    .line 414
    :catch_a8
    move-exception v0

    move v1, v2

    move v3, v2

    .line 415
    :goto_ab
    const-string v0, "not installed"

    goto/16 :goto_1f

    .line 420
    :cond_af
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "focus: Modes and Routines not available ("

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "): Focus list as before"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_3e

    .line 414
    :catch_ca
    move-exception v0

    move v1, v2

    goto :goto_ab

    :catch_cd
    move-exception v0

    goto :goto_ab
.end method

.method private static checked(Landroid/view/View;)Ljava/lang/Boolean;
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 1599
    if-eqz p0, :cond_b

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_d

    :cond_b
    move-object v0, v2

    .line 1608
    :goto_c
    return-object v0

    .line 1600
    :cond_d
    instance-of v0, p0, Landroid/widget/Checkable;

    if-eqz v0, :cond_1c

    check-cast p0, Landroid/widget/Checkable;

    invoke-interface {p0}, Landroid/widget/Checkable;->isChecked()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_c

    .line 1601
    :cond_1c
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_38

    .line 1602
    check-cast p0, Landroid/view/ViewGroup;

    .line 1603
    const/4 v0, 0x0

    :goto_23
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_38

    .line 1604
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Ldev/flexy/controlcenter/FocusRoutines;->checked(Landroid/view/View;)Ljava/lang/Boolean;

    move-result-object v1

    .line 1605
    if-eqz v1, :cond_35

    move-object v0, v1

    goto :goto_c

    .line 1603
    :cond_35
    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    :cond_38
    move-object v0, v2

    .line 1608
    goto :goto_c
.end method

.method private static click(Landroid/view/View;)Ldev/flexy/controlcenter/FocusRoutines$Item;
    .registers 7

    .prologue
    const/4 v3, 0x0

    .line 1500
    instance-of v1, p0, Landroid/widget/Checkable;

    if-eqz v1, :cond_3d

    move-object v1, p0

    check-cast v1, Landroid/widget/Checkable;

    invoke-interface {v1}, Landroid/widget/Checkable;->isChecked()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object v2, v1

    .line 1501
    :goto_11
    new-instance v4, Ldev/flexy/controlcenter/FocusRoutines$Capture;

    invoke-direct {v4, v3}, Ldev/flexy/controlcenter/FocusRoutines$Capture;-><init>(Ldev/flexy/controlcenter/FocusRoutines$1;)V

    .line 1502
    sput-object v4, Ldev/flexy/controlcenter/FocusRoutines;->capturing:Ldev/flexy/controlcenter/FocusRoutines$Capture;

    .line 1504
    :try_start_18
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_1b} :catch_3f
    .catchall {:try_start_18 .. :try_end_1b} :catchall_48

    .line 1508
    sput-object v3, Ldev/flexy/controlcenter/FocusRoutines;->capturing:Ldev/flexy/controlcenter/FocusRoutines$Capture;

    .line 1510
    :goto_1d
    if-eqz v2, :cond_38

    .line 1512
    :try_start_1f
    move-object v0, p0

    check-cast v0, Landroid/widget/Checkable;

    move-object v1, v0

    invoke-interface {v1}, Landroid/widget/Checkable;->isChecked()Z

    move-result v1

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eq v1, v5, :cond_38

    move-object v0, p0

    check-cast v0, Landroid/widget/Checkable;

    move-object v1, v0

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-interface {v1, v2}, Landroid/widget/Checkable;->setChecked(Z)V
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_38} :catch_6b

    .line 1516
    :cond_38
    :goto_38
    iget-object v1, v4, Ldev/flexy/controlcenter/FocusRoutines$Capture;->pi:Landroid/app/PendingIntent;

    if-nez v1, :cond_4c

    .line 1523
    :goto_3c
    return-object v3

    :cond_3d
    move-object v2, v3

    .line 1500
    goto :goto_11

    .line 1505
    :catch_3f
    move-exception v1

    .line 1506
    :try_start_40
    const-string v5, "routines click"

    invoke-static {v5, v1}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_45
    .catchall {:try_start_40 .. :try_end_45} :catchall_48

    .line 1508
    sput-object v3, Ldev/flexy/controlcenter/FocusRoutines;->capturing:Ldev/flexy/controlcenter/FocusRoutines$Capture;

    goto :goto_1d

    :catchall_48
    move-exception v1

    sput-object v3, Ldev/flexy/controlcenter/FocusRoutines;->capturing:Ldev/flexy/controlcenter/FocusRoutines$Capture;

    .line 1509
    throw v1

    .line 1517
    :cond_4c
    new-instance v2, Ldev/flexy/controlcenter/FocusRoutines$Item;

    invoke-direct {v2, v3}, Ldev/flexy/controlcenter/FocusRoutines$Item;-><init>(Ldev/flexy/controlcenter/FocusRoutines$1;)V

    .line 1518
    iput-object p0, v2, Ldev/flexy/controlcenter/FocusRoutines$Item;->root:Landroid/view/View;

    .line 1519
    iget-object v1, v4, Ldev/flexy/controlcenter/FocusRoutines$Capture;->view:Landroid/view/View;

    if-eqz v1, :cond_69

    iget-object v1, v4, Ldev/flexy/controlcenter/FocusRoutines$Capture;->view:Landroid/view/View;

    :goto_59
    iput-object v1, v2, Ldev/flexy/controlcenter/FocusRoutines$Item;->view:Landroid/view/View;

    .line 1520
    iget-object v1, v4, Ldev/flexy/controlcenter/FocusRoutines$Capture;->pi:Landroid/app/PendingIntent;

    iput-object v1, v2, Ldev/flexy/controlcenter/FocusRoutines$Item;->pi:Landroid/app/PendingIntent;

    .line 1521
    iget-object v1, v4, Ldev/flexy/controlcenter/FocusRoutines$Capture;->response:Ljava/lang/Object;

    iput-object v1, v2, Ldev/flexy/controlcenter/FocusRoutines$Item;->response:Ljava/lang/Object;

    .line 1522
    instance-of v1, p0, Landroid/widget/Checkable;

    iput-boolean v1, v2, Ldev/flexy/controlcenter/FocusRoutines$Item;->toggle:Z

    move-object v3, v2

    .line 1523
    goto :goto_3c

    :cond_69
    move-object v1, p0

    .line 1519
    goto :goto_59

    .line 1513
    :catch_6b
    move-exception v1

    goto :goto_38
.end method

.method private static detach(Ljava/lang/Object;)V
    .registers 5

    .prologue
    .line 514
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->callback:Ljava/lang/Object;

    .line 515
    const/4 v1, 0x0

    sput-object v1, Ldev/flexy/controlcenter/FocusRoutines;->callback:Ljava/lang/Object;

    .line 516
    if-eqz v0, :cond_12

    .line 518
    :try_start_7
    const-string v1, "removeCallback"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {p0, v1, v2}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_12} :catch_13

    .line 523
    :cond_12
    :goto_12
    return-void

    .line 519
    :catch_13
    move-exception v0

    .line 520
    const-string v1, "routines tile callback off"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_12
.end method

.method private static draw(Landroid/graphics/drawable/Drawable;)Ldev/flexy/controlcenter/FocusRoutines$Mask;
    .registers 23

    .prologue
    .line 1658
    const/4 v4, 0x0

    .line 1660
    const/16 v5, 0x48

    .line 1661
    :try_start_3
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    .line 1662
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    .line 1663
    if-lez v3, :cond_f

    if-gtz v2, :cond_11

    :cond_f
    move v2, v5

    move v3, v5

    .line 1667
    :cond_11
    int-to-float v6, v5

    int-to-float v7, v3

    div-float/2addr v6, v7

    int-to-float v7, v5

    int-to-float v8, v2

    div-float/2addr v7, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 1668
    const/4 v7, 0x1

    int-to-float v3, v3

    mul-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1669
    const/4 v7, 0x1

    int-to-float v2, v2

    mul-float/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v7, v2}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 1670
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v5, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    :try_end_36
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_36} :catch_20b
    .catchall {:try_start_3 .. :try_end_36} :catchall_200

    move-result-object v2

    .line 1671
    :try_start_37
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1672
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/drawable/Drawable;->copyBounds()Landroid/graphics/Rect;

    move-result-object v7

    .line 1673
    sub-int v8, v5, v3

    div-int/lit8 v8, v8, 0x2

    sub-int v9, v5, v6

    div-int/lit8 v9, v9, 0x2

    sub-int v10, v5, v3

    div-int/lit8 v10, v10, 0x2

    add-int/2addr v3, v10

    sub-int v10, v5, v6

    div-int/lit8 v10, v10, 0x2

    add-int/2addr v6, v10

    move-object/from16 v0, p0

    invoke-virtual {v0, v8, v9, v3, v6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    :try_end_57
    .catch Ljava/lang/Throwable; {:try_start_37 .. :try_end_57} :catch_86
    .catchall {:try_start_37 .. :try_end_57} :catchall_208

    .line 1675
    :try_start_57
    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_5c
    .catchall {:try_start_57 .. :try_end_5c} :catchall_7f

    .line 1677
    :try_start_5c
    move-object/from16 v0, p0

    invoke-virtual {v0, v7}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 1679
    const/16 v3, 0x1440

    new-array v3, v3, [I

    .line 1680
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v8, v5

    move v9, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 1682
    const/4 v6, 0x0

    .line 1683
    array-length v7, v3

    const/4 v4, 0x0

    move v15, v6

    :goto_71
    if-ge v4, v7, :cond_94

    aget v6, v3, v4

    ushr-int/lit8 v6, v6, 0x18

    invoke-static {v15, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    add-int/lit8 v4, v4, 0x1

    move v15, v6

    goto :goto_71

    .line 1677
    :catchall_7f
    move-exception v3

    move-object/from16 v0, p0

    invoke-virtual {v0, v7}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 1678
    throw v3
    :try_end_86
    .catch Ljava/lang/Throwable; {:try_start_5c .. :try_end_86} :catch_86
    .catchall {:try_start_5c .. :try_end_86} :catchall_208

    .line 1742
    :catch_86
    move-exception v3

    move-object v4, v2

    .line 1743
    :goto_88
    :try_start_88
    const-string v2, "routines icon"

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_8d
    .catchall {:try_start_88 .. :try_end_8d} :catchall_200

    .line 1744
    const/4 v2, 0x0

    .line 1746
    if-eqz v4, :cond_93

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 1744
    :cond_93
    :goto_93
    return-object v2

    .line 1684
    :cond_94
    const/16 v4, 0x18

    if-ge v15, v4, :cond_a0

    const/4 v3, 0x0

    .line 1746
    if-eqz v2, :cond_9e

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_9e
    move-object v2, v3

    .line 1684
    goto :goto_93

    .line 1685
    :cond_a0
    add-int/lit8 v4, v15, 0x1

    :try_start_a2
    div-int/lit8 v16, v4, 0x2

    .line 1686
    const/4 v6, 0x0

    .line 1687
    const/4 v4, 0x0

    .line 1688
    array-length v8, v3

    const/4 v7, 0x0

    :goto_a8
    if-ge v7, v8, :cond_c0

    aget v9, v3, v7

    .line 1689
    ushr-int/lit8 v10, v9, 0x18

    move/from16 v0, v16

    if-ge v10, v0, :cond_b5

    .line 1688
    :cond_b2
    :goto_b2
    add-int/lit8 v7, v7, 0x1

    goto :goto_a8

    .line 1690
    :cond_b5
    add-int/lit8 v6, v6, 0x1

    .line 1691
    invoke-static {v9}, Ldev/flexy/controlcenter/FocusRoutines;->isLight(I)Z
    :try_end_ba
    .catch Ljava/lang/Throwable; {:try_start_a2 .. :try_end_ba} :catch_86
    .catchall {:try_start_a2 .. :try_end_ba} :catchall_208

    move-result v9

    if-eqz v9, :cond_b2

    add-int/lit8 v4, v4, 0x1

    goto :goto_b2

    .line 1693
    :cond_c0
    if-nez v6, :cond_ca

    const/4 v3, 0x0

    .line 1746
    if-eqz v2, :cond_c8

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_c8
    move-object v2, v3

    .line 1693
    goto :goto_93

    .line 1696
    :cond_ca
    int-to-float v7, v6

    const/16 v8, 0x1440

    int-to-float v8, v8

    const v9, 0x3ed70a3d    # 0.42f

    mul-float/2addr v8, v9

    cmpl-float v7, v7, v8

    if-lez v7, :cond_152

    int-to-float v7, v4

    int-to-float v8, v6

    const v9, 0x3cf5c28f    # 0.03f

    mul-float/2addr v8, v9

    cmpl-float v7, v7, v8

    if-lez v7, :cond_152

    int-to-float v4, v4

    int-to-float v6, v6

    const v7, 0x3f333333    # 0.7f

    mul-float/2addr v6, v7

    cmpg-float v4, v4, v6

    if-gez v4, :cond_152

    const/4 v4, 0x1

    .line 1698
    :goto_eb
    const-wide/16 v12, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v8, 0x0

    .line 1699
    const/4 v7, 0x0

    .line 1700
    const/4 v6, 0x0

    move v14, v6

    :goto_f4
    :try_start_f4
    array-length v6, v3

    if-ge v14, v6, :cond_156

    .line 1701
    aget v17, v3, v14

    .line 1702
    ushr-int/lit8 v6, v17, 0x18

    .line 1703
    invoke-static/range {v17 .. v17}, Ldev/flexy/controlcenter/FocusRoutines;->isLight(I)Z

    move-result v18

    .line 1704
    move/from16 v0, v16

    if-lt v6, v0, :cond_132

    if-nez v18, :cond_132

    .line 1705
    shr-int/lit8 v19, v17, 0x10

    move/from16 v0, v19

    and-int/lit16 v0, v0, 0xff

    move/from16 v19, v0

    move/from16 v0, v19

    int-to-long v0, v0

    move-wide/from16 v20, v0

    add-long v12, v12, v20

    .line 1706
    shr-int/lit8 v19, v17, 0x8

    move/from16 v0, v19

    and-int/lit16 v0, v0, 0xff

    move/from16 v19, v0

    move/from16 v0, v19

    int-to-long v0, v0

    move-wide/from16 v20, v0

    add-long v10, v10, v20

    .line 1707
    move/from16 v0, v17

    and-int/lit16 v0, v0, 0xff

    move/from16 v17, v0

    move/from16 v0, v17

    int-to-long v0, v0

    move-wide/from16 v20, v0

    add-long v8, v8, v20

    .line 1708
    add-int/lit8 v7, v7, 0x1

    .line 1710
    :cond_132
    if-eqz v4, :cond_13a

    move/from16 v0, v16

    if-lt v6, v0, :cond_154

    if-eqz v18, :cond_154

    .line 1711
    :cond_13a
    :goto_13a
    const/16 v17, 0xff

    mul-int/lit16 v6, v6, 0xff

    div-int/2addr v6, v15

    move/from16 v0, v17

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 1712
    shl-int/lit8 v6, v6, 0x18

    const v17, 0xffffff

    or-int v6, v6, v17

    aput v6, v3, v14

    .line 1700
    add-int/lit8 v6, v14, 0x1

    move v14, v6

    goto :goto_f4

    .line 1696
    :cond_152
    const/4 v4, 0x0

    goto :goto_eb

    .line 1710
    :cond_154
    const/4 v6, 0x0

    goto :goto_13a

    .line 1714
    :cond_156
    const/4 v6, 0x0

    .line 1715
    if-lez v7, :cond_219

    .line 1716
    int-to-long v14, v7

    div-long/2addr v12, v14

    long-to-int v12, v12

    int-to-long v14, v7

    div-long/2addr v10, v14

    long-to-int v10, v10

    int-to-long v14, v7

    div-long/2addr v8, v14

    long-to-int v7, v8

    .line 1717
    invoke-static {v10, v7}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static {v12, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 1718
    invoke-static {v10, v7}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v12, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 1720
    sub-int/2addr v8, v9

    const/16 v9, 0x3c

    if-le v8, v9, :cond_219

    const/high16 v6, -0x1000000

    shl-int/lit8 v8, v12, 0x10

    or-int/2addr v6, v8

    shl-int/lit8 v8, v10, 0x8

    or-int/2addr v6, v8

    or-int/2addr v6, v7

    move/from16 v18, v6

    .line 1723
    :goto_182
    const/4 v8, -0x1

    const/4 v9, -0x1

    .line 1724
    const/4 v10, 0x0

    move v7, v5

    move v6, v5

    :goto_187
    if-ge v10, v5, :cond_1b0

    .line 1725
    const/4 v13, 0x0

    move v11, v7

    move v12, v6

    :goto_18c
    if-ge v13, v5, :cond_1ab

    .line 1726
    mul-int v6, v10, v5

    add-int/2addr v6, v13

    aget v6, v3, v6
    :try_end_193
    .catch Ljava/lang/Throwable; {:try_start_f4 .. :try_end_193} :catch_86
    .catchall {:try_start_f4 .. :try_end_193} :catchall_208

    ushr-int/lit8 v6, v6, 0x18

    const/16 v7, 0x10

    if-le v6, v7, :cond_216

    .line 1727
    if-ge v13, v12, :cond_19c

    move v12, v13

    .line 1728
    :cond_19c
    if-le v13, v8, :cond_214

    move v7, v13

    .line 1729
    :goto_19f
    if-ge v10, v11, :cond_212

    move v8, v10

    .line 1730
    :goto_1a2
    if-le v10, v9, :cond_20f

    move v6, v10

    move v11, v8

    .line 1725
    :goto_1a6
    add-int/lit8 v13, v13, 0x1

    move v9, v6

    move v8, v7

    goto :goto_18c

    .line 1724
    :cond_1ab
    add-int/lit8 v10, v10, 0x1

    move v7, v11

    move v6, v12

    goto :goto_187

    .line 1734
    :cond_1b0
    if-lt v8, v6, :cond_1b4

    if-ge v9, v7, :cond_1bd

    :cond_1b4
    const/4 v3, 0x0

    .line 1746
    if-eqz v2, :cond_1ba

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1ba
    move-object v2, v3

    .line 1734
    goto/16 :goto_93

    .line 1736
    :cond_1bd
    if-nez v4, :cond_1cf

    move-object v4, v3

    :try_start_1c0
    invoke-static/range {v4 .. v9}, Ldev/flexy/controlcenter/FocusRoutines;->plain([IIIIII)Z
    :try_end_1c3
    .catch Ljava/lang/Throwable; {:try_start_1c0 .. :try_end_1c3} :catch_86
    .catchall {:try_start_1c0 .. :try_end_1c3} :catchall_208

    move-result v4

    if-eqz v4, :cond_1cf

    const/4 v3, 0x0

    .line 1746
    if-eqz v2, :cond_1cc

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1cc
    move-object v2, v3

    .line 1736
    goto/16 :goto_93

    .line 1737
    :cond_1cf
    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v10, v2

    move-object v11, v3

    move v13, v5

    move/from16 v16, v5

    move/from16 v17, v5

    :try_start_1d9
    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1738
    sub-int v3, v8, v6

    add-int/lit8 v3, v3, 0x1

    sub-int v4, v9, v7

    add-int/lit8 v4, v4, 0x1

    invoke-static {v2, v6, v7, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1739
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object v4

    .line 1740
    if-eq v3, v2, :cond_1f1

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 1741
    :cond_1f1
    new-instance v3, Ldev/flexy/controlcenter/FocusRoutines$Mask;

    move/from16 v0, v18

    invoke-direct {v3, v4, v0}, Ldev/flexy/controlcenter/FocusRoutines$Mask;-><init>(Landroid/graphics/Bitmap;I)V
    :try_end_1f8
    .catch Ljava/lang/Throwable; {:try_start_1d9 .. :try_end_1f8} :catch_86
    .catchall {:try_start_1d9 .. :try_end_1f8} :catchall_208

    .line 1746
    if-eqz v2, :cond_1fd

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1fd
    move-object v2, v3

    .line 1741
    goto/16 :goto_93

    .line 1746
    :catchall_200
    move-exception v2

    move-object v3, v2

    :goto_202
    if-eqz v4, :cond_207

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 1747
    :cond_207
    throw v3

    .line 1746
    :catchall_208
    move-exception v3

    move-object v4, v2

    goto :goto_202

    .line 1742
    :catch_20b
    move-exception v2

    move-object v3, v2

    goto/16 :goto_88

    :cond_20f
    move v6, v9

    move v11, v8

    goto :goto_1a6

    :cond_212
    move v8, v11

    goto :goto_1a2

    :cond_214
    move v7, v8

    goto :goto_19f

    :cond_216
    move v6, v9

    move v7, v8

    goto :goto_1a6

    :cond_219
    move/from16 v18, v6

    goto/16 :goto_182
.end method

.method private static entry(Landroid/content/res/Resources;I)Ljava/lang/String;
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 1350
    if-eqz p0, :cond_c

    if-eqz p1, :cond_c

    const/4 v1, -0x1

    if-eq p1, v1, :cond_c

    ushr-int/lit8 v1, p1, 0x18

    if-nez v1, :cond_d

    .line 1354
    :cond_c
    :goto_c
    return-object v0

    .line 1352
    :cond_d
    :try_start_d
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_10} :catch_12

    move-result-object v0

    goto :goto_c

    .line 1353
    :catch_12
    move-exception v1

    goto :goto_c
.end method

.method private static eq(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3

    .prologue
    .line 2049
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

.method static expect(Ljava/lang/String;Z)V
    .registers 6

    .prologue
    .line 579
    sput-object p0, Ldev/flexy/controlcenter/FocusRoutines;->expectId:Ljava/lang/String;

    .line 580
    sput-boolean p1, Ldev/flexy/controlcenter/FocusRoutines;->expectOn:Z

    .line 581
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x1388

    add-long/2addr v0, v2

    sput-wide v0, Ldev/flexy/controlcenter/FocusRoutines;->expectUntil:J

    .line 582
    if-eqz p1, :cond_1c

    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->LAST_USED:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 583
    :cond_1c
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    .line 584
    if-eqz v0, :cond_2e

    .line 585
    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->EXPIRED:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 586
    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->EXPIRED:Ljava/lang/Runnable;

    const-wide/16 v2, 0x13ba

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 588
    :cond_2e
    return-void
.end method

.method private static fetch(Ljava/lang/Runnable;)V
    .registers 12

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    const/4 v6, 0x0

    .line 635
    sget-boolean v0, Ldev/flexy/controlcenter/FocusRoutines;->present:Z

    if-nez v0, :cond_8

    .line 687
    :cond_7
    :goto_7
    return-void

    .line 636
    :cond_8
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v5

    .line 637
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->tileRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    .line 638
    if-eqz v5, :cond_7

    if-eqz v3, :cond_7

    .line 641
    sget-boolean v0, Ldev/flexy/controlcenter/FocusRoutines;->detail:Z

    if-eqz v0, :cond_e8

    .line 642
    const-string v0, "mService"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 643
    const-string v0, "mOptionalWrapper"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 644
    instance-of v7, v0, Ljava/util/Optional;

    if-eqz v7, :cond_a5

    check-cast v0, Ljava/util/Optional;

    .line 645
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_a5

    move v0, v1

    .line 646
    :goto_33
    if-eqz v0, :cond_a9

    .line 648
    const-string v0, "semGetDetailView"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v4, v0, v3}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 649
    instance-of v3, v0, Landroid/widget/RemoteViews;

    if-eqz v3, :cond_e5

    check-cast v0, Landroid/widget/RemoteViews;

    move-object v4, v0

    .line 650
    :goto_44
    if-eqz v4, :cond_a7

    move v0, v1

    :goto_47
    move v3, v0

    .line 664
    :goto_48
    if-eqz v4, :cond_db

    invoke-static {v5, v4}, Ldev/flexy/controlcenter/FocusRoutines;->panelContext(Landroid/content/Context;Landroid/widget/RemoteViews;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v5, v0, v4}, Ldev/flexy/controlcenter/FocusRoutines;->parse(Landroid/content/Context;Landroid/content/Context;Landroid/widget/RemoteViews;)Ljava/util/ArrayList;

    move-result-object v2

    move-object v9, v2

    .line 665
    :goto_53
    if-eqz v9, :cond_7

    .line 666
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6b

    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->entries:[Ldev/flexy/controlcenter/FocusRoutines$Entry;

    array-length v0, v0

    if-lez v0, :cond_6b

    .line 669
    if-eqz v3, :cond_7

    sget v0, Ldev/flexy/controlcenter/FocusRoutines;->emptyReads:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/FocusRoutines;->emptyReads:I

    const/4 v2, 0x2

    if-lt v0, v2, :cond_7

    .line 671
    :cond_6b
    if-nez v3, :cond_73

    invoke-static {v9}, Ldev/flexy/controlcenter/FocusRoutines;->fewer(Ljava/util/ArrayList;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 676
    :cond_73
    sput v6, Ldev/flexy/controlcenter/FocusRoutines;->emptyReads:I

    .line 677
    sput-boolean v1, Ldev/flexy/controlcenter/FocusRoutines;->fetched:Z

    .line 678
    sput-object v9, Ldev/flexy/controlcenter/FocusRoutines;->items:Ljava/util/ArrayList;

    .line 679
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v10, v0, [Ldev/flexy/controlcenter/FocusRoutines$Entry;

    move v8, v6

    .line 680
    :goto_80
    array-length v0, v10

    if-ge v8, v0, :cond_de

    .line 681
    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ldev/flexy/controlcenter/FocusRoutines$Item;

    .line 682
    invoke-static {v3}, Ldev/flexy/controlcenter/FocusRoutines;->look(Ldev/flexy/controlcenter/FocusRoutines$Item;)Ldev/flexy/controlcenter/FocusRoutines$Look;

    move-result-object v7

    .line 683
    new-instance v0, Ldev/flexy/controlcenter/FocusRoutines$Entry;

    iget-object v1, v3, Ldev/flexy/controlcenter/FocusRoutines$Item;->id:Ljava/lang/String;

    iget-object v2, v3, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    iget-object v3, v3, Ldev/flexy/controlcenter/FocusRoutines$Item;->state:Ljava/lang/Boolean;

    iget-object v4, v7, Ldev/flexy/controlcenter/FocusRoutines$Look;->mask:Landroid/graphics/Bitmap;

    iget v5, v7, Ldev/flexy/controlcenter/FocusRoutines$Look;->color:I

    iget v7, v7, Ldev/flexy/controlcenter/FocusRoutines$Look;->kind:I

    invoke-direct/range {v0 .. v7}, Ldev/flexy/controlcenter/FocusRoutines$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Landroid/graphics/Bitmap;IZI)V

    aput-object v0, v10, v8

    .line 680
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_80

    :cond_a5
    move v0, v6

    .line 645
    goto :goto_33

    :cond_a7
    move v0, v6

    .line 650
    goto :goto_47

    .line 654
    :cond_a9
    const-string v0, "mDetailView"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 655
    instance-of v3, v0, Landroid/widget/RemoteViews;

    if-eqz v3, :cond_e3

    check-cast v0, Landroid/widget/RemoteViews;

    .line 656
    :goto_b5
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v3

    .line 657
    sget v4, Ldev/flexy/controlcenter/FocusRoutines;->retries:I

    const/4 v7, 0x4

    if-ge v4, v7, :cond_d7

    if-eqz v3, :cond_d7

    sget-boolean v4, Ldev/flexy/controlcenter/FocusRoutines;->shown:Z

    if-eqz v4, :cond_d7

    .line 658
    sget v4, Ldev/flexy/controlcenter/FocusRoutines;->retries:I

    add-int/lit8 v4, v4, 0x1

    sput v4, Ldev/flexy/controlcenter/FocusRoutines;->retries:I

    .line 659
    sget-object v4, Ldev/flexy/controlcenter/FocusRoutines;->QUEUED:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4, v6, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v4

    if-eqz v4, :cond_d7

    const-wide/16 v8, 0x258

    invoke-virtual {v3, p0, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_d7
    move v3, v6

    move-object v4, v0

    goto/16 :goto_48

    :cond_db
    move-object v9, v2

    .line 664
    goto/16 :goto_53

    .line 686
    :cond_de
    invoke-static {v10}, Ldev/flexy/controlcenter/FocusRoutines;->publish([Ldev/flexy/controlcenter/FocusRoutines$Entry;)V

    goto/16 :goto_7

    :cond_e3
    move-object v0, v2

    goto :goto_b5

    :cond_e5
    move-object v4, v2

    goto/16 :goto_44

    :cond_e8
    move v3, v6

    move-object v4, v2

    goto/16 :goto_48
.end method

.method private static fewer(Ljava/util/ArrayList;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/FocusRoutines$Item;",
            ">;)Z"
        }
    .end annotation

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 744
    sget-object v4, Ldev/flexy/controlcenter/FocusRoutines;->entries:[Ldev/flexy/controlcenter/FocusRoutines$Entry;

    .line 746
    array-length v5, v4

    move v3, v1

    move v0, v1

    :goto_7
    if-ge v3, v5, :cond_14

    aget-object v6, v4, v3

    .line 747
    iget-boolean v6, v6, Ldev/flexy/controlcenter/FocusRoutines$Entry;->synthetic:Z

    if-nez v6, :cond_11

    add-int/lit8 v0, v0, 0x1

    .line 746
    :cond_11
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 749
    :cond_14
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lt v3, v0, :cond_1c

    move v0, v1

    .line 760
    :goto_1b
    return v0

    .line 750
    :cond_1c
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_20
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_44

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Item;

    .line 752
    array-length v6, v4

    move v3, v1

    :goto_2e
    if-ge v3, v6, :cond_46

    aget-object v7, v4, v3

    .line 753
    iget-object v7, v7, Ldev/flexy/controlcenter/FocusRoutines$Entry;->id:Ljava/lang/String;

    iget-object v8, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->id:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_41

    move v0, v2

    .line 758
    :goto_3d
    if-nez v0, :cond_20

    move v0, v1

    goto :goto_1b

    .line 752
    :cond_41
    add-int/lit8 v3, v3, 0x1

    goto :goto_2e

    :cond_44
    move v0, v2

    .line 760
    goto :goto_1b

    :cond_46
    move v0, v1

    goto :goto_3d
.end method

.method private static fields(Ljava/lang/Class;)[Ljava/lang/reflect/Field;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)[",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 1365
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->FIELDS:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/reflect/Field;

    .line 1366
    if-eqz v0, :cond_c

    .line 1393
    :goto_b
    return-object v0

    .line 1367
    :cond_c
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v2, p0

    .line 1368
    :goto_12
    if-eqz v2, :cond_60

    const-class v0, Ljava/lang/Object;

    if-eq v2, v0, :cond_60

    .line 1371
    :try_start_18
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_1b} :catch_59

    move-result-object v4

    .line 1375
    array-length v5, v4

    move v0, v1

    :goto_1e
    if-ge v0, v5, :cond_5a

    aget-object v6, v4, v0

    .line 1376
    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v7

    if-nez v7, :cond_32

    invoke-virtual {v6}, Ljava/lang/reflect/Field;->isSynthetic()Z

    move-result v7

    if-eqz v7, :cond_35

    .line 1375
    :cond_32
    :goto_32
    add-int/lit8 v0, v0, 0x1

    goto :goto_1e

    .line 1377
    :cond_35
    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v7

    .line 1379
    invoke-virtual {v7}, Ljava/lang/Class;->isPrimitive()Z

    move-result v8

    if-eqz v8, :cond_4f

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_32

    const-string v7, "mResId"

    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_32

    .line 1383
    :cond_4f
    const/4 v7, 0x1

    :try_start_50
    invoke-virtual {v6, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1384
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_56
    .catch Ljava/lang/Throwable; {:try_start_50 .. :try_end_56} :catch_57

    goto :goto_32

    .line 1385
    :catch_57
    move-exception v6

    goto :goto_32

    .line 1372
    :catch_59
    move-exception v0

    .line 1368
    :cond_5a
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    move-object v2, v0

    goto :goto_12

    .line 1390
    :cond_60
    new-array v0, v1, [Ljava/lang/reflect/Field;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/reflect/Field;

    .line 1391
    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->FIELDS:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    const/16 v2, 0x60

    if-lt v1, v2, :cond_77

    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->FIELDS:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 1392
    :cond_77
    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->FIELDS:Ljava/util/HashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b
.end method

.method private static glyphOf(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 1897
    packed-switch p0, :pswitch_data_20

    .line 1917
    const/4 v0, 0x0

    :goto_4
    return-object v0

    .line 1899
    :pswitch_5
    const-string v0, "bed"

    goto :goto_4

    .line 1901
    :pswitch_8
    const-string v0, "focus.work"

    goto :goto_4

    .line 1903
    :pswitch_b
    const-string v0, "person"

    goto :goto_4

    .line 1905
    :pswitch_e
    const-string v0, "routine.car"

    goto :goto_4

    .line 1907
    :pswitch_11
    const-string v0, "routine.run"

    goto :goto_4

    .line 1909
    :pswitch_14
    const-string v0, "routine.leaf"

    goto :goto_4

    .line 1911
    :pswitch_17
    const-string v0, "routine.game"

    goto :goto_4

    .line 1913
    :pswitch_1a
    const-string v0, "routine.book"

    goto :goto_4

    .line 1915
    :pswitch_1d
    const-string v0, "routine.theater"

    goto :goto_4

    .line 1897
    :pswitch_data_20
    .packed-switch 0x1
        :pswitch_5
        :pswitch_8
        :pswitch_b
        :pswitch_e
        :pswitch_11
        :pswitch_14
        :pswitch_17
        :pswitch_1a
        :pswitch_1d
    .end packed-switch
.end method

.method private static glyphs()V
    .registers 3

    .prologue
    .line 349
    const-string v0, "routine.car"

    const-string v1, "car"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/GlyphData;->alias(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    const-string v0, "routine.run"

    const-string v1, "focus.run"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/GlyphData;->alias(Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    const-string v0, "routine.leaf"

    const-string v1, "focus.mindfulness"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/GlyphData;->alias(Ljava/lang/String;Ljava/lang/String;)V

    .line 352
    const-string v0, "routine.theater"

    const-string v1, "focus.theater"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/GlyphData;->alias(Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    const-string v0, "routine.game"

    const-string v1, "focus.gamecontroller"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/GlyphData;->alias(Ljava/lang/String;Ljava/lang/String;)V

    .line 354
    const-string v0, "routine.book"

    const-string v1, "focus.book"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/GlyphData;->alias(Ljava/lang/String;Ljava/lang/String;)V

    .line 355
    const-string v0, "routine.mode"

    const-string v1, "focus.other"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/GlyphData;->alias(Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    const-string v0, "routine.car"

    const-string v1, "car.fill"

    const v2, 0x100659

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 357
    const-string v0, "routine.run"

    const-string v1, "figure.run"

    const v2, 0x100433

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 358
    const-string v0, "routine.leaf"

    const-string v1, "leaf.fill"

    const v2, 0x100973

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 359
    const-string v0, "routine.theater"

    const-string v1, "theatermasks.fill"

    const v2, 0x100ea8

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 360
    const-string v0, "routine.game"

    const-string v1, "gamecontroller.fill"

    const v2, 0x1006f9

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 361
    const-string v0, "routine.book"

    const-string v1, "book.fill"

    const v2, 0x10025b

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 362
    const-string v0, "routine.mode"

    const-string v1, "sparkles"

    const v2, 0x1001bf    # 1.469994E-39f

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 363
    return-void
.end method

.method static holds(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 475
    sget-boolean v0, Ldev/flexy/controlcenter/FocusRoutines;->present:Z

    if-eqz v0, :cond_e

    const-string v0, "custom(com.samsung.android.app.routines/.LifestyleModeTile)"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method private static holdsOther(Landroid/view/View;Ldev/flexy/controlcenter/FocusRoutines$Item;Ljava/util/ArrayList;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ldev/flexy/controlcenter/FocusRoutines$Item;",
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/FocusRoutines$Item;",
            ">;)Z"
        }
    .end annotation

    .prologue
    .line 1536
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Item;

    .line 1537
    if-eq v0, p1, :cond_4

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->root:Landroid/view/View;

    if-eq v2, p0, :cond_1e

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->root:Landroid/view/View;

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/FocusRoutines;->isInside(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_1e
    const/4 v0, 0x1

    .line 1539
    :goto_1f
    return v0

    :cond_20
    const/4 v0, 0x0

    goto :goto_1f
.end method

.method private static iconWords(Landroid/graphics/drawable/Icon;Landroid/content/res/Resources;Ljava/lang/StringBuilder;)V
    .registers 5

    .prologue
    .line 1254
    :try_start_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Icon;->getType()I

    move-result v0

    .line 1255
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2f

    .line 1256
    invoke-virtual {p0}, Landroid/graphics/drawable/Icon;->getResPackage()Ljava/lang/String;

    move-result-object v0

    .line 1257
    if-eqz v0, :cond_23

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_23

    const-string v1, "com.samsung.android.app.routines"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_23

    const-string v1, "android"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 1258
    :cond_23
    invoke-virtual {p0}, Landroid/graphics/drawable/Icon;->getResId()I

    move-result v0

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->entry(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ldev/flexy/controlcenter/FocusRoutines;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 1267
    :cond_2e
    :goto_2e
    return-void

    .line 1260
    :cond_2f
    const/4 v1, 0x4

    if-eq v0, v1, :cond_35

    const/4 v1, 0x6

    if-ne v0, v1, :cond_2e

    .line 1261
    :cond_35
    invoke-virtual {p0}, Landroid/graphics/drawable/Icon;->getUri()Landroid/net/Uri;

    move-result-object v0

    .line 1262
    if-eqz v0, :cond_2e

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ldev/flexy/controlcenter/FocusRoutines;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    :try_end_42
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_42} :catch_43

    goto :goto_2e

    .line 1264
    :catch_43
    move-exception v0

    goto :goto_2e
.end method

.method private static imageRes(Landroid/view/View;)I
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 1333
    instance-of v0, p0, Landroid/widget/ImageView;

    if-nez v0, :cond_6

    .line 1344
    :goto_5
    return v1

    .line 1335
    :cond_6
    :try_start_6
    sget-boolean v0, Ldev/flexy/controlcenter/FocusRoutines;->imageResourceTried:Z

    if-nez v0, :cond_1b

    .line 1336
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/FocusRoutines;->imageResourceTried:Z

    .line 1337
    const-class v0, Landroid/widget/ImageView;

    const-string v2, "mResource"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 1338
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1339
    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->imageResource:Ljava/lang/reflect/Field;

    .line 1341
    :cond_1b
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->imageResource:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_31

    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->imageResource:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1342
    :goto_25
    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_33

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_2e
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_2e} :catch_35

    move-result v0

    :goto_2f
    move v1, v0

    goto :goto_5

    .line 1341
    :cond_31
    const/4 v0, 0x0

    goto :goto_25

    :cond_33
    move v0, v1

    .line 1342
    goto :goto_2f

    .line 1343
    :catch_35
    move-exception v0

    goto :goto_5
.end method

.method private static images(Landroid/view/View;Ldev/flexy/controlcenter/FocusRoutines$Item;)V
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 1565
    if-eqz p0, :cond_12

    iget-object v0, p1, Ldev/flexy/controlcenter/FocusRoutines$Item;->icons:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x4

    if-ge v0, v2, :cond_12

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_13

    .line 1580
    :cond_12
    :goto_12
    return-void

    .line 1566
    :cond_13
    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_22

    move-object v0, p0

    .line 1567
    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {p1, p0, v0}, Ldev/flexy/controlcenter/FocusRoutines;->addIcon(Ldev/flexy/controlcenter/FocusRoutines$Item;Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    goto :goto_12

    .line 1570
    :cond_22
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_48

    move-object v0, p0

    .line 1571
    check-cast v0, Landroid/widget/TextView;

    .line 1572
    invoke-virtual {v0}, Landroid/widget/TextView;->getCompoundDrawablesRelative()[Landroid/graphics/drawable/Drawable;

    move-result-object v3

    array-length v4, v3

    move v2, v1

    :goto_2f
    if-ge v2, v4, :cond_39

    aget-object v5, v3, v2

    invoke-static {p1, p0, v5}, Ldev/flexy/controlcenter/FocusRoutines;->addIcon(Ldev/flexy/controlcenter/FocusRoutines$Item;Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2f

    .line 1573
    :cond_39
    invoke-virtual {v0}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    array-length v2, v0

    :goto_3e
    if-ge v1, v2, :cond_12

    aget-object v3, v0, v1

    invoke-static {p1, p0, v3}, Ldev/flexy/controlcenter/FocusRoutines;->addIcon(Ldev/flexy/controlcenter/FocusRoutines$Item;Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3e

    .line 1576
    :cond_48
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_12

    .line 1577
    check-cast p0, Landroid/view/ViewGroup;

    move v0, v1

    .line 1578
    :goto_4f
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_12

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Ldev/flexy/controlcenter/FocusRoutines;->images(Landroid/view/View;Ldev/flexy/controlcenter/FocusRoutines$Item;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_4f
.end method

.method static install()V
    .registers 2

    .prologue
    .line 337
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines;->glyphs()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_8

    .line 341
    :goto_3
    const/4 v0, 0x0

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusRoutines;->check(Z)V

    .line 342
    return-void

    .line 338
    :catch_8
    move-exception v0

    .line 339
    const-string v1, "routines glyphs"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method private static isInside(Landroid/view/View;Landroid/view/View;)Z
    .registers 4

    .prologue
    .line 1527
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 1528
    :goto_4
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_11

    .line 1529
    if-ne v0, p1, :cond_c

    const/4 v0, 0x1

    .line 1532
    :goto_b
    return v0

    .line 1530
    :cond_c
    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_4

    .line 1532
    :cond_11
    const/4 v0, 0x0

    goto :goto_b
.end method

.method private static isLight(I)Z
    .registers 5

    .prologue
    .line 1776
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 v2, p0, 0xff

    .line 1777
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1778
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1779
    const/16 v1, 0xc8

    if-le v0, v1, :cond_26

    sub-int v0, v3, v0

    const/16 v1, 0x28

    if-ge v0, v1, :cond_26

    const/4 v0, 0x1

    :goto_25
    return v0

    :cond_26
    const/4 v0, 0x0

    goto :goto_25
.end method

.method static keyKind(Ljava/lang/CharSequence;)I
    .registers 13

    .prologue
    const/4 v0, -0x1

    const/4 v2, 0x0

    .line 1000
    if-eqz p0, :cond_a

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_c

    :cond_a
    move v4, v0

    .line 1017
    :cond_b
    return v4

    .line 1001
    :cond_c
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 1002
    invoke-static {p0, v7}, Ldev/flexy/controlcenter/FocusRoutines;->keyWords(Ljava/lang/CharSequence;Ljava/util/ArrayList;)V

    move v1, v2

    move v3, v2

    move v4, v0

    .line 1005
    :goto_17
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->KEY_WORDS:[[Ljava/lang/String;

    array-length v0, v0

    if-ge v1, v0, :cond_b

    .line 1007
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v5, v2

    :cond_21
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_42

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1008
    sget-object v6, Ldev/flexy/controlcenter/FocusRoutines;->KEY_WORDS:[[Ljava/lang/String;

    aget-object v9, v6, v1

    array-length v10, v9

    move v6, v2

    :goto_33
    if-ge v6, v10, :cond_21

    aget-object v11, v9, v6

    .line 1009
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3f

    add-int/lit8 v5, v5, 0x1

    .line 1008
    :cond_3f
    add-int/lit8 v6, v6, 0x1

    goto :goto_33

    .line 1012
    :cond_42
    if-le v5, v3, :cond_49

    .line 1013
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->KEY_KINDS:[I

    aget v4, v0, v1

    move v3, v5

    .line 1005
    :cond_49
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_17
.end method

.method private static keyWords(Ljava/lang/CharSequence;Ljava/util/ArrayList;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 1025
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v7

    move v3, v6

    move v0, v6

    move v2, v6

    .line 1028
    :goto_9
    if-ge v3, v7, :cond_57

    .line 1029
    invoke-interface {p0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    .line 1030
    invoke-static {v4}, Ljava/lang/Character;->isLetter(C)Z

    move-result v1

    if-eqz v1, :cond_4b

    move v1, v5

    .line 1031
    :goto_16
    if-ne v1, v5, :cond_55

    if-ne v0, v5, :cond_55

    invoke-static {v4}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v4

    if-eqz v4, :cond_55

    add-int/lit8 v4, v3, -0x1

    .line 1032
    invoke-interface {p0, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    if-eqz v4, :cond_55

    move v4, v5

    .line 1033
    :goto_2d
    if-ne v1, v0, :cond_31

    if-eqz v4, :cond_48

    .line 1034
    :cond_31
    if-eqz v0, :cond_46

    if-le v3, v2, :cond_46

    .line 1035
    invoke-interface {p0, v2, v3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_46
    move v0, v1

    move v2, v3

    .line 1028
    :cond_48
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 1030
    :cond_4b
    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v1

    if-eqz v1, :cond_53

    const/4 v1, 0x2

    goto :goto_16

    :cond_53
    move v1, v6

    goto :goto_16

    :cond_55
    move v4, v6

    .line 1032
    goto :goto_2d

    .line 1041
    :cond_57
    if-eqz v0, :cond_6c

    if-le v7, v2, :cond_6c

    .line 1042
    invoke-interface {p0, v2, v7}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1044
    :cond_6c
    return-void
.end method

.method private static keys(Landroid/widget/RemoteViews;Landroid/view/View;Ljava/util/ArrayList;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/RemoteViews;",
            "Landroid/view/View;",
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/FocusRoutines$Item;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 1054
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1137
    :cond_6
    return-void

    .line 1055
    :cond_7
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 1058
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1060
    :try_start_10
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v4

    .line 1061
    const/4 v1, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/FocusRoutines;->scan(Ljava/lang/Object;Ldev/flexy/controlcenter/FocusRoutines$Node;Landroid/content/res/Resources;Ljava/util/ArrayList;Ljava/util/Set;I)V
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_1f} :catch_5d

    .line 1065
    :goto_1f
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v10, v0, [I

    .line 1066
    const/4 v0, 0x0

    move v6, v0

    :goto_27
    array-length v0, v10

    if-ge v6, v0, :cond_97

    .line 1067
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Node;

    .line 1068
    const/4 v4, -0x1

    .line 1069
    const/4 v1, 0x0

    move v7, v1

    :goto_33
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Node;->texts:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v7, v1, :cond_84

    .line 1070
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Node;->texts:Ljava/util/ArrayList;

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1071
    const/4 v8, 0x0

    move v5, v4

    :goto_45
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v8, v4, :cond_7f

    .line 1072
    invoke-virtual {p2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/flexy/controlcenter/FocusRoutines$Item;

    .line 1073
    iget-object v9, v4, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    invoke-virtual {v1, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_64

    .line 1071
    :goto_59
    add-int/lit8 v4, v8, 0x1

    move v8, v4

    goto :goto_45

    .line 1062
    :catch_5d
    move-exception v0

    .line 1063
    const-string v1, "routines scan"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1f

    .line 1074
    :cond_64
    const/4 v9, -0x1

    if-eq v5, v9, :cond_69

    if-ne v5, v8, :cond_7c

    :cond_69
    move v9, v8

    .line 1075
    :goto_6a
    iget-object v5, v0, Ldev/flexy/controlcenter/FocusRoutines$Node;->textRes:Ljava/util/ArrayList;

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1076
    if-eqz v5, :cond_7a

    iget-object v11, v4, Ldev/flexy/controlcenter/FocusRoutines$Item;->nameRes:Ljava/lang/String;

    if-nez v11, :cond_7a

    iput-object v5, v4, Ldev/flexy/controlcenter/FocusRoutines$Item;->nameRes:Ljava/lang/String;

    :cond_7a
    move v5, v9

    goto :goto_59

    .line 1074
    :cond_7c
    const/4 v5, -0x2

    move v9, v5

    goto :goto_6a

    .line 1069
    :cond_7f
    add-int/lit8 v1, v7, 0x1

    move v7, v1

    move v4, v5

    goto :goto_33

    .line 1079
    :cond_84
    aput v4, v10, v6

    .line 1081
    const/4 v1, -0x1

    if-eq v4, v1, :cond_93

    .line 1082
    iget-object v0, v0, Ldev/flexy/controlcenter/FocusRoutines$Node;->parent:Ldev/flexy/controlcenter/FocusRoutines$Node;

    :goto_8b
    if-eqz v0, :cond_93

    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Node;->container:Z

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusRoutines$Node;->parent:Ldev/flexy/controlcenter/FocusRoutines$Node;

    goto :goto_8b

    .line 1066
    :cond_93
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_27

    .line 1085
    :cond_97
    const/4 v0, 0x0

    move v4, v0

    :goto_99
    array-length v0, v10

    if-ge v4, v0, :cond_c5

    .line 1086
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Node;

    .line 1087
    aget v1, v10, v4

    if-ltz v1, :cond_aa

    iget-boolean v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Node;->container:Z

    if-eqz v1, :cond_ae

    .line 1085
    :cond_aa
    :goto_aa
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_99

    .line 1088
    :cond_ae
    aget v1, v10, v4

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/FocusRoutines$Item;

    .line 1089
    iget-object v5, v1, Ldev/flexy/controlcenter/FocusRoutines$Item;->keyA:Ljava/lang/StringBuilder;

    iget-object v6, v0, Ldev/flexy/controlcenter/FocusRoutines$Node;->icons:Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 1090
    iget-object v1, v1, Ldev/flexy/controlcenter/FocusRoutines$Item;->keyB:Ljava/lang/StringBuilder;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusRoutines$Node;->other:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    goto :goto_aa

    .line 1092
    :cond_c5
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_c9
    :goto_c9
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_188

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Item;

    .line 1094
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->iconViews:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_db
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->keyA:Ljava/lang/StringBuilder;

    invoke-static {v1}, Ldev/flexy/controlcenter/FocusRoutines;->imageRes(Landroid/view/View;)I

    move-result v1

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/FocusRoutines;->entry(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Ldev/flexy/controlcenter/FocusRoutines;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    goto :goto_db

    .line 1096
    :cond_f5
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->keyB:Ljava/lang/StringBuilder;

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->root:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v3

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/FocusRoutines;->entry(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ldev/flexy/controlcenter/FocusRoutines;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 1097
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->view:Landroid/view/View;

    if-eqz v1, :cond_11d

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->view:Landroid/view/View;

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->root:Landroid/view/View;

    if-eq v1, v3, :cond_11d

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->keyB:Ljava/lang/StringBuilder;

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->view:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v3

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/FocusRoutines;->entry(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ldev/flexy/controlcenter/FocusRoutines;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 1098
    :cond_11d
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->iconViews:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_123
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_13d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->keyB:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v1

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/FocusRoutines;->entry(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Ldev/flexy/controlcenter/FocusRoutines;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    goto :goto_123

    .line 1099
    :cond_13d
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->root:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    .line 1100
    const/4 v1, 0x0

    move v4, v1

    :goto_145
    const/4 v1, 0x2

    if-ge v4, v1, :cond_155

    instance-of v1, v3, Landroid/view/View;

    if-eqz v1, :cond_155

    move-object v1, v3

    .line 1101
    check-cast v1, Landroid/view/View;

    invoke-static {v1, v0, p2}, Ldev/flexy/controlcenter/FocusRoutines;->holdsOther(Landroid/view/View;Ldev/flexy/controlcenter/FocusRoutines$Item;Ljava/util/ArrayList;)Z

    move-result v1

    if-eqz v1, :cond_16e

    .line 1104
    :cond_155
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->response:Ljava/lang/Object;

    if-eqz v1, :cond_186

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->response:Ljava/lang/Object;

    const-string v3, "mFillIntent"

    invoke-static {v1, v3}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1105
    :goto_161
    instance-of v3, v1, Landroid/content/Intent;

    if-eqz v3, :cond_c9

    check-cast v1, Landroid/content/Intent;

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->keyB:Ljava/lang/StringBuilder;

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->words(Landroid/content/Intent;Ljava/lang/StringBuilder;)V

    goto/16 :goto_c9

    .line 1102
    :cond_16e
    iget-object v6, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->keyB:Ljava/lang/StringBuilder;

    move-object v1, v3

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v1

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/FocusRoutines;->entry(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Ldev/flexy/controlcenter/FocusRoutines;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 1100
    add-int/lit8 v1, v4, 0x1

    invoke-interface {v3}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    move v4, v1

    goto :goto_145

    .line 1104
    :cond_186
    const/4 v1, 0x0

    goto :goto_161

    .line 1107
    :cond_188
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v3, v0, [I

    .line 1108
    const/4 v0, 0x0

    move v1, v0

    :goto_190
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_20a

    .line 1109
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Item;

    .line 1110
    const/4 v2, -0x1

    aput v2, v3, v1

    .line 1111
    iget-object v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->nameRes:Ljava/lang/String;

    if-eqz v2, :cond_1de

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->nameRes:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v4, 0x20

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->keyA:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_1be
    invoke-static {v2}, Ldev/flexy/controlcenter/FocusRoutines;->keyKind(Ljava/lang/CharSequence;)I

    move-result v2

    iput v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->kind:I

    .line 1112
    iget v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->kind:I

    if-ltz v2, :cond_1e4

    .line 1113
    iget-object v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->nameRes:Ljava/lang/String;

    if-eqz v2, :cond_1e1

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->nameRes:Ljava/lang/String;

    invoke-static {v2}, Ldev/flexy/controlcenter/FocusRoutines;->keyKind(Ljava/lang/CharSequence;)I

    move-result v2

    iget v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->kind:I

    if-ne v2, v4, :cond_1e1

    const-string v2, "name resource"

    .line 1114
    :goto_1d8
    iput-object v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->via:Ljava/lang/String;

    .line 1108
    :cond_1da
    :goto_1da
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_190

    .line 1111
    :cond_1de
    iget-object v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->keyA:Ljava/lang/StringBuilder;

    goto :goto_1be

    .line 1114
    :cond_1e1
    const-string v2, "icon resource"

    goto :goto_1d8

    .line 1117
    :cond_1e4
    iget-object v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->keyB:Ljava/lang/StringBuilder;

    invoke-static {v2}, Ldev/flexy/controlcenter/FocusRoutines;->keyKind(Ljava/lang/CharSequence;)I

    move-result v2

    aput v2, v3, v1

    .line 1118
    aget v2, v3, v1

    if-gez v2, :cond_1da

    .line 1120
    iget-object v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->pi:Landroid/app/PendingIntent;

    invoke-static {v2}, Ldev/flexy/controlcenter/FocusRoutines;->piWords(Landroid/app/PendingIntent;)Ljava/lang/String;

    move-result-object v2

    .line 1121
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1da

    .line 1122
    iget-object v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->keyB:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1123
    iget-object v0, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->keyB:Ljava/lang/StringBuilder;

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusRoutines;->keyKind(Ljava/lang/CharSequence;)I

    move-result v0

    aput v0, v3, v1

    goto :goto_1da

    .line 1127
    :cond_20a
    const/4 v0, 0x0

    move v1, v0

    :goto_20c
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_6

    .line 1128
    aget v0, v3, v1

    if-gez v0, :cond_21a

    .line 1127
    :cond_216
    :goto_216
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_20c

    .line 1129
    :cond_21a
    const/4 v0, 0x0

    .line 1130
    array-length v4, v3

    const/4 v2, 0x0

    :goto_21d
    if-ge v2, v4, :cond_22a

    aget v5, v3, v2

    .line 1131
    aget v6, v3, v1

    if-ne v5, v6, :cond_227

    add-int/lit8 v0, v0, 0x1

    .line 1130
    :cond_227
    add-int/lit8 v2, v2, 0x1

    goto :goto_21d

    .line 1133
    :cond_22a
    const/4 v2, 0x1

    if-gt v0, v2, :cond_216

    .line 1134
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Item;

    aget v2, v3, v1

    iput v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->kind:I

    .line 1135
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Item;

    const-string v2, "ids / intents"

    iput-object v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->via:Ljava/lang/String;

    goto :goto_216
.end method

.method static synthetic lambda$check$0()V
    .registers 5

    .prologue
    const/4 v4, 0x0

    .line 377
    :try_start_1
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines;->checkNow()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_4} :catch_10
    .catchall {:try_start_1 .. :try_end_4} :catchall_22

    .line 381
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/FocusRoutines;->checkedAt:J

    .line 382
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->CHECKING:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 384
    :goto_f
    return-void

    .line 378
    :catch_10
    move-exception v0

    .line 379
    :try_start_11
    const-string v1, "routines check"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_22

    .line 381
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/FocusRoutines;->checkedAt:J

    .line 382
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->CHECKING:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_f

    .line 381
    :catchall_22
    move-exception v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Ldev/flexy/controlcenter/FocusRoutines;->checkedAt:J

    .line 382
    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->CHECKING:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 383
    throw v0
.end method

.method static synthetic lambda$checkNow$1()V
    .registers 2

    .prologue
    .line 437
    :try_start_0
    sget-boolean v0, Ldev/flexy/controlcenter/FocusRoutines;->present:Z

    if-eqz v0, :cond_10

    sget-boolean v0, Ldev/flexy/controlcenter/FocusRoutines;->shown:Z

    if-eqz v0, :cond_10

    .line 438
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines;->attachTile()V

    .line 439
    const-wide/16 v0, 0x1c2

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FocusRoutines;->refresh(J)V

    .line 441
    :cond_10
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->changed()V
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_13} :catch_14

    .line 445
    :goto_13
    return-void

    .line 442
    :catch_14
    move-exception v0

    .line 443
    const-string v1, "routines present"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_13
.end method

.method static synthetic lambda$send$12(Ldev/flexy/controlcenter/FocusRoutines$Item;)V
    .registers 3

    .prologue
    .line 2001
    :try_start_0
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->pi:Landroid/app/PendingIntent;

    invoke-virtual {v0}, Landroid/app/PendingIntent;->send()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_6

    .line 2005
    :goto_5
    return-void

    .line 2002
    :catch_6
    move-exception v0

    .line 2003
    const-string v1, "routines send activity"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5
.end method

.method static synthetic lambda$send$13(Ldev/flexy/controlcenter/FocusRoutines$Item;)V
    .registers 7

    .prologue
    .line 1989
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/Launch;->starter:Ljava/lang/Object;

    .line 1990
    if-eqz v0, :cond_28

    .line 1991
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "postStartActivityDismissingKeyguard"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Landroid/app/PendingIntent;

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->pi:Landroid/app/PendingIntent;

    aput-object v4, v2, v3

    .line 1992
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_21} :catch_22

    .line 2007
    :goto_21
    return-void

    .line 1995
    :catch_22
    move-exception v0

    .line 1996
    const-string v1, "routines activity"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1998
    :cond_28
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v0

    .line 1999
    if-eqz v0, :cond_35

    invoke-static {p0}, Ldev/flexy/controlcenter/FocusRoutines$$Lambda$8;->lambdaFactory$(Ldev/flexy/controlcenter/FocusRoutines$Item;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2006
    :cond_35
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    goto :goto_21
.end method

.method static synthetic lambda$static$2()V
    .registers 2

    .prologue
    .line 532
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines;->readTile()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 536
    :goto_3
    return-void

    .line 533
    :catch_4
    move-exception v0

    .line 534
    const-string v1, "routines tile state"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method static synthetic lambda$static$3(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 527
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v3

    .line 528
    const-string v4, "onStateChanged"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1e

    .line 529
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    .line 530
    if-eqz v0, :cond_1c

    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines$$Lambda$11;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1c
    move-object v0, v2

    .line 547
    :goto_1d
    return-object v0

    .line 539
    :cond_1e
    const-string v4, "equals"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_36

    if-eqz p2, :cond_34

    array-length v2, p2

    if-ne v2, v0, :cond_34

    aget-object v2, p2, v1

    if-ne p0, v2, :cond_34

    :goto_2f
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_1d

    :cond_34
    move v0, v1

    goto :goto_2f

    .line 540
    :cond_36
    const-string v0, "hashCode"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1d

    .line 541
    :cond_47
    const-string v0, "toString"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    const-string v0, "ControlCenterRoutines"

    goto :goto_1d

    .line 542
    :cond_52
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    .line 543
    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v0, v3, :cond_5d

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_1d

    .line 544
    :cond_5d
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v0, v3, :cond_66

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1d

    .line 545
    :cond_66
    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_71

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_1d

    .line 546
    :cond_71
    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_7b

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto :goto_1d

    :cond_7b
    move-object v0, v2

    .line 547
    goto :goto_1d
.end method

.method static synthetic lambda$static$4()V
    .registers 2

    .prologue
    .line 592
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->changed()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 596
    :goto_3
    return-void

    .line 593
    :catch_4
    move-exception v0

    .line 594
    const-string v1, "routines expired"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method static synthetic lambda$static$5(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    const/4 v5, 0x2

    const/4 v2, 0x1

    const/4 v0, 0x0

    .line 1427
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v3

    .line 1428
    const-string v4, "onInteraction"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_41

    .line 1429
    sget-object v3, Ldev/flexy/controlcenter/FocusRoutines;->capturing:Ldev/flexy/controlcenter/FocusRoutines$Capture;

    .line 1430
    if-eqz v3, :cond_3c

    iget-object v4, v3, Ldev/flexy/controlcenter/FocusRoutines$Capture;->pi:Landroid/app/PendingIntent;

    if-nez v4, :cond_3c

    if-eqz p2, :cond_3c

    array-length v4, p2

    if-lt v4, v5, :cond_3c

    aget-object v4, p2, v2

    instance-of v4, v4, Landroid/app/PendingIntent;

    if-eqz v4, :cond_3c

    .line 1432
    aget-object v4, p2, v0

    instance-of v4, v4, Landroid/view/View;

    if-eqz v4, :cond_3f

    aget-object v0, p2, v0

    check-cast v0, Landroid/view/View;

    :goto_2d
    iput-object v0, v3, Ldev/flexy/controlcenter/FocusRoutines$Capture;->view:Landroid/view/View;

    .line 1433
    aget-object v0, p2, v2

    check-cast v0, Landroid/app/PendingIntent;

    iput-object v0, v3, Ldev/flexy/controlcenter/FocusRoutines$Capture;->pi:Landroid/app/PendingIntent;

    .line 1434
    array-length v0, p2

    if-le v0, v5, :cond_3a

    aget-object v1, p2, v5

    :cond_3a
    iput-object v1, v3, Ldev/flexy/controlcenter/FocusRoutines$Capture;->response:Ljava/lang/Object;

    .line 1436
    :cond_3c
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1441
    :cond_3e
    :goto_3e
    return-object v1

    :cond_3f
    move-object v0, v1

    .line 1432
    goto :goto_2d

    .line 1438
    :cond_41
    const-string v4, "equals"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_58

    if-eqz p2, :cond_53

    array-length v1, p2

    if-ne v1, v2, :cond_53

    aget-object v1, p2, v0

    if-ne p0, v1, :cond_53

    move v0, v2

    :cond_53
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto :goto_3e

    .line 1439
    :cond_58
    const-string v0, "hashCode"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_69

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_3e

    .line 1440
    :cond_69
    const-string v0, "toString"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_74

    const-string v1, "ControlCenterCapture"

    goto :goto_3e

    .line 1441
    :cond_74
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v0, v2, :cond_3e

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_3e
.end method

.method static synthetic lambda$write$10()V
    .registers 2

    .prologue
    .line 1968
    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FocusRoutines;->refresh(J)V

    return-void
.end method

.method static synthetic lambda$write$11()V
    .registers 2

    .prologue
    .line 1969
    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FocusRoutines;->refresh(J)V

    return-void
.end method

.method static synthetic lambda$write$6(Ldev/flexy/controlcenter/FocusModes$Mode;)V
    .registers 3

    .prologue
    .line 1940
    :try_start_0
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    const-string v1, "routine.tile:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string v0, "custom(com.samsung.android.app.routines/.LifestyleModeTile)"

    invoke-static {v0}, Ldev/flexy/controlcenter/CtlTiles;->click(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1945
    :goto_12
    return-void

    .line 1941
    :cond_13
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines;->openApp()V
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_16} :catch_17

    goto :goto_12

    .line 1942
    :catch_17
    move-exception v0

    .line 1943
    const-string v1, "routines tile click"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_12
.end method

.method static synthetic lambda$write$7(Ldev/flexy/controlcenter/FocusRoutines$Item;)V
    .registers 3

    .prologue
    .line 1956
    :try_start_0
    invoke-static {p0}, Ldev/flexy/controlcenter/FocusRoutines;->send(Ldev/flexy/controlcenter/FocusRoutines$Item;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 1960
    :goto_3
    return-void

    .line 1957
    :catch_4
    move-exception v0

    .line 1958
    const-string v1, "routines send"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method static synthetic lambda$write$8(Ldev/flexy/controlcenter/FocusRoutines$Item;)V
    .registers 3

    .prologue
    .line 1953
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v0

    .line 1954
    if-eqz v0, :cond_d

    invoke-static {p0}, Ldev/flexy/controlcenter/FocusRoutines$$Lambda$10;->lambdaFactory$(Ldev/flexy/controlcenter/FocusRoutines$Item;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1961
    :cond_d
    return-void
.end method

.method static synthetic lambda$write$9(Ldev/flexy/controlcenter/FocusRoutines$Item;)V
    .registers 2

    .prologue
    .line 1952
    invoke-static {p0}, Ldev/flexy/controlcenter/FocusRoutines$$Lambda$9;->lambdaFactory$(Ldev/flexy/controlcenter/FocusRoutines$Item;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static logItems(ILjava/util/ArrayList;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/FocusRoutines$Item;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 944
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "focus routines: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " clickables, modes:"

    .line 945
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 946
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_15
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Item;

    .line 947
    const-string v1, " ["

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-boolean v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->activity:Z

    if-eqz v1, :cond_be

    const-string v1, " activity"

    :goto_33
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 948
    iget-boolean v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->toggle:Z

    if-eqz v1, :cond_c2

    const-string v1, " toggle"

    :goto_3d
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->state:Ljava/lang/Boolean;

    if-nez v1, :cond_c6

    const-string v1, ""

    :goto_47
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 950
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->icons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d6

    const-string v1, ""

    :goto_55
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 951
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->nameRes:Ljava/lang/String;

    if-eqz v1, :cond_f1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " name@"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->nameRes:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_72
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 952
    iget v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->kind:I

    if-ltz v1, :cond_f5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " kind="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v5, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->kind:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " by "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->via:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_9b
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " keys={"

    .line 953
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->keyA:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v4, 0x7c

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->keyB:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}]"

    .line 954
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_15

    .line 947
    :cond_be
    const-string v1, " intent"

    goto/16 :goto_33

    .line 948
    :cond_c2
    const-string v1, ""

    goto/16 :goto_3d

    .line 949
    :cond_c6
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->state:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_d2

    const-string v1, " on"

    goto/16 :goto_47

    :cond_d2
    const-string v1, " off"

    goto/16 :goto_47

    .line 950
    :cond_d6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " icons="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->icons:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_55

    .line 951
    :cond_f1
    const-string v1, " literal name"

    goto/16 :goto_72

    .line 952
    :cond_f5
    const-string v1, ""

    goto :goto_9b

    .line 956
    :cond_f8
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 957
    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->lastLogged:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_105

    .line 960
    :goto_104
    return-void

    .line 958
    :cond_105
    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->lastLogged:Ljava/lang/String;

    .line 959
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->debug(Ljava/lang/String;)V

    goto :goto_104
.end method

.method private static logItems([Ldev/flexy/controlcenter/FocusRoutines$Entry;)V
    .registers 8

    .prologue
    .line 964
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v0, "focus routines: looks:"

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 965
    array-length v3, p0

    const/4 v0, 0x0

    move v1, v0

    :goto_a
    if-ge v1, v3, :cond_5d

    aget-object v0, p0, v1

    .line 966
    const-string v4, " ["

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->kind:I

    if-ltz v5, :cond_40

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " key kind="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v0, v0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->kind:I

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_33
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v4, 0x5d

    .line 967
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 965
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_a

    .line 967
    :cond_40
    iget-object v5, v0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->mask:Landroid/graphics/Bitmap;

    if-eqz v5, :cond_47

    const-string v0, " own icon"

    goto :goto_33

    :cond_47
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " name kind="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v0, v0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->nameKind:I

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_33

    .line 969
    :cond_5d
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 970
    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->lastLooks:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6a

    .line 973
    :goto_69
    return-void

    .line 971
    :cond_6a
    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->lastLooks:Ljava/lang/String;

    .line 972
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->debug(Ljava/lang/String;)V

    goto :goto_69
.end method

.method private static logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .prologue
    .line 2053
    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->LOGGED:Ljava/util/HashSet;

    monitor-enter v1

    .line 2054
    :try_start_3
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->LOGGED:Ljava/util/HashSet;

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    monitor-exit v1

    .line 2057
    :goto_c
    return-void

    .line 2055
    :cond_d
    monitor-exit v1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_12

    .line 2056
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c

    .line 2055
    :catchall_12
    move-exception v0

    :try_start_13
    monitor-exit v1
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v0
.end method

.method private static look(Ldev/flexy/controlcenter/FocusRoutines$Item;)Ldev/flexy/controlcenter/FocusRoutines$Look;
    .registers 10

    .prologue
    const/4 v5, 0x0

    const/4 v2, 0x0

    .line 696
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 697
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->LOOKS:Ljava/util/HashMap;

    invoke-virtual {v0, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Look;

    .line 698
    iget v1, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->kind:I

    if-ltz v1, :cond_85

    iget v1, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->kind:I

    move v3, v1

    .line 702
    :goto_19
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->icons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_ec

    .line 703
    if-eqz v0, :cond_e7

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->mask:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_e7

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->src:Ljava/lang/Object;

    if-eqz v1, :cond_e7

    .line 704
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->icons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_31
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    .line 705
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v1

    iget-object v6, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->src:Ljava/lang/Object;

    if-ne v1, v6, :cond_31

    .line 706
    iget-object v7, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->mask:Landroid/graphics/Bitmap;

    .line 707
    iget v6, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->color:I

    .line 708
    iget-object v5, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->src:Ljava/lang/Object;

    move-object v1, v5

    .line 712
    :goto_4c
    if-nez v7, :cond_e4

    move v4, v2

    move-object v5, v1

    .line 713
    :goto_50
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->icons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v4, v1, :cond_8e

    if-nez v7, :cond_8e

    .line 714
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->iconViews:Ljava/util/ArrayList;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->icons:Ljava/util/ArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/FocusRoutines;->render(Landroid/view/View;Landroid/graphics/drawable/Drawable;)Ldev/flexy/controlcenter/FocusRoutines$Mask;

    move-result-object v1

    .line 715
    if-eqz v1, :cond_e2

    .line 716
    iget-object v7, v1, Ldev/flexy/controlcenter/FocusRoutines$Mask;->bitmap:Landroid/graphics/Bitmap;

    .line 717
    iget v6, v1, Ldev/flexy/controlcenter/FocusRoutines$Mask;->color:I

    .line 718
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->icons:Ljava/util/ArrayList;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v2

    .line 713
    :goto_80
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    move-object v5, v2

    goto :goto_50

    .line 698
    :cond_85
    if-eqz v0, :cond_8b

    iget v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->kind:I

    move v3, v1

    goto :goto_19

    :cond_8b
    const/4 v1, -0x1

    move v3, v1

    goto :goto_19

    .line 721
    :cond_8e
    if-eqz v7, :cond_de

    if-eqz v0, :cond_de

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->mask:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_de

    iget v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->color:I

    if-ne v1, v6, :cond_de

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->mask:Landroid/graphics/Bitmap;

    .line 722
    invoke-static {v1, v7}, Ldev/flexy/controlcenter/FocusRoutines;->sameMask(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Z

    move-result v1

    if-eqz v1, :cond_de

    .line 723
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->recycle()V

    .line 724
    iget-object v7, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->mask:Landroid/graphics/Bitmap;

    move-object v1, v5

    move v2, v6

    move-object v4, v7

    .line 728
    :goto_aa
    if-nez v4, :cond_b4

    if-eqz v0, :cond_b4

    .line 730
    iget-object v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->mask:Landroid/graphics/Bitmap;

    .line 731
    iget v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->color:I

    .line 732
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->src:Ljava/lang/Object;

    .line 734
    :cond_b4
    new-instance v5, Ldev/flexy/controlcenter/FocusRoutines$Look;

    invoke-direct {v5, v3, v4, v2, v1}, Ldev/flexy/controlcenter/FocusRoutines$Look;-><init>(ILandroid/graphics/Bitmap;ILjava/lang/Object;)V

    .line 735
    if-eqz v0, :cond_c7

    iget v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->kind:I

    if-ne v2, v3, :cond_c7

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->mask:Landroid/graphics/Bitmap;

    if-ne v2, v4, :cond_c7

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Look;->src:Ljava/lang/Object;

    if-eq v2, v1, :cond_dd

    .line 736
    :cond_c7
    if-nez v0, :cond_d8

    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->LOOKS:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    const/16 v1, 0x30

    if-lt v0, v1, :cond_d8

    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->LOOKS:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 737
    :cond_d8
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->LOOKS:Ljava/util/HashMap;

    invoke-virtual {v0, v8, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 739
    :cond_dd
    return-object v5

    :cond_de
    move-object v1, v5

    move v2, v6

    move-object v4, v7

    goto :goto_aa

    :cond_e2
    move-object v2, v5

    goto :goto_80

    :cond_e4
    move v2, v6

    move-object v4, v7

    goto :goto_aa

    :cond_e7
    move-object v1, v5

    move v6, v2

    move-object v7, v5

    goto/16 :goto_4c

    :cond_ec
    move-object v1, v5

    move-object v4, v5

    goto :goto_aa
.end method

.method private static marked(Landroid/view/View;)Z
    .registers 5

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 1612
    if-eqz p0, :cond_c

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v3, 0x8

    if-ne v0, v3, :cond_d

    .line 1620
    :cond_c
    :goto_c
    return v1

    .line 1613
    :cond_d
    invoke-virtual {p0}, Landroid/view/View;->isSelected()Z

    move-result v0

    if-nez v0, :cond_19

    invoke-virtual {p0}, Landroid/view/View;->isActivated()Z

    move-result v0

    if-eqz v0, :cond_1b

    :cond_19
    move v1, v2

    goto :goto_c

    .line 1614
    :cond_1b
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_c

    .line 1615
    check-cast p0, Landroid/view/ViewGroup;

    move v0, v1

    .line 1616
    :goto_22
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_c

    .line 1617
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Ldev/flexy/controlcenter/FocusRoutines;->marked(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_34

    move v1, v2

    goto :goto_c

    .line 1616
    :cond_34
    add-int/lit8 v0, v0, 0x1

    goto :goto_22
.end method

.method static merge(Ljava/util/ArrayList;)V
    .registers 16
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
    const/4 v2, 0x2

    const/4 v7, -0x1

    const/4 v4, 0x0

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 1791
    sget-boolean v0, Ldev/flexy/controlcenter/FocusRoutines;->present:Z

    if-nez v0, :cond_a

    .line 1856
    :cond_9
    :goto_9
    return-void

    .line 1792
    :cond_a
    sget-object v10, Ldev/flexy/controlcenter/FocusRoutines;->entries:[Ldev/flexy/controlcenter/FocusRoutines$Entry;

    .line 1793
    sget-object v11, Ldev/flexy/controlcenter/FocusRoutines;->tileState:Ldev/flexy/controlcenter/FocusRoutines$TileState;

    .line 1794
    iget v0, v11, Ldev/flexy/controlcenter/FocusRoutines$TileState;->state:I

    if-eq v0, v2, :cond_16

    iget v0, v11, Ldev/flexy/controlcenter/FocusRoutines$TileState;->state:I

    if-ne v0, v6, :cond_41

    :cond_16
    move v0, v6

    .line 1795
    :goto_17
    iget v1, v11, Ldev/flexy/controlcenter/FocusRoutines$TileState;->state:I

    if-ne v1, v2, :cond_43

    move v9, v6

    .line 1797
    :goto_1c
    if-eqz v9, :cond_45

    move v1, v5

    move v2, v7

    .line 1798
    :goto_20
    array-length v3, v10

    if-ge v1, v3, :cond_46

    if-gez v2, :cond_46

    .line 1799
    aget-object v3, v10, v1

    iget-object v3, v3, Ldev/flexy/controlcenter/FocusRoutines$Entry;->name:Ljava/lang/String;

    iget-object v8, v11, Ldev/flexy/controlcenter/FocusRoutines$TileState;->label:Ljava/lang/String;

    invoke-static {v3, v8}, Ldev/flexy/controlcenter/FocusRoutines;->names(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3d

    aget-object v3, v10, v1

    iget-object v3, v3, Ldev/flexy/controlcenter/FocusRoutines$Entry;->name:Ljava/lang/String;

    iget-object v8, v11, Ldev/flexy/controlcenter/FocusRoutines$TileState;->subtitle:Ljava/lang/String;

    invoke-static {v3, v8}, Ldev/flexy/controlcenter/FocusRoutines;->names(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3e

    :cond_3d
    move v2, v1

    .line 1798
    :cond_3e
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    :cond_41
    move v0, v5

    .line 1794
    goto :goto_17

    :cond_43
    move v9, v5

    .line 1795
    goto :goto_1c

    :cond_45
    move v2, v7

    .line 1802
    :cond_46
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    move v1, v5

    move v3, v5

    .line 1804
    :goto_4d
    array-length v8, v10

    if-ge v1, v8, :cond_73

    .line 1805
    aget-object v13, v10, v1

    .line 1807
    if-eqz v0, :cond_62

    if-nez v9, :cond_62

    move v8, v5

    .line 1810
    :goto_57
    or-int/2addr v3, v8

    .line 1811
    invoke-static {v13, v8}, Ldev/flexy/controlcenter/FocusRoutines;->mode(Ldev/flexy/controlcenter/FocusRoutines$Entry;Z)Ldev/flexy/controlcenter/FocusModes$Mode;

    move-result-object v8

    invoke-virtual {v12, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1804
    add-int/lit8 v1, v1, 0x1

    goto :goto_4d

    .line 1808
    :cond_62
    if-ltz v2, :cond_6a

    if-ne v1, v2, :cond_68

    move v8, v6

    goto :goto_57

    :cond_68
    move v8, v5

    goto :goto_57

    .line 1809
    :cond_6a
    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v14, v13, Ldev/flexy/controlcenter/FocusRoutines$Entry;->state:Ljava/lang/Boolean;

    invoke-virtual {v8, v14}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v8

    goto :goto_57

    .line 1815
    :cond_73
    if-eqz v9, :cond_bc

    if-nez v3, :cond_bc

    .line 1816
    iget-object v2, v11, Ldev/flexy/controlcenter/FocusRoutines$TileState;->label:Ljava/lang/String;

    .line 1817
    if-eqz v2, :cond_89

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_89

    iget-object v0, v11, Ldev/flexy/controlcenter/FocusRoutines$TileState;->defaultLabel:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8b

    :cond_89
    iget-object v2, v11, Ldev/flexy/controlcenter/FocusRoutines$TileState;->subtitle:Ljava/lang/String;

    .line 1818
    :cond_8b
    if-eqz v2, :cond_bc

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_bc

    iget-object v0, v11, Ldev/flexy/controlcenter/FocusRoutines$TileState;->defaultLabel:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bc

    .line 1819
    new-instance v0, Ldev/flexy/controlcenter/FocusRoutines$Entry;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "routine.tile:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-direct/range {v0 .. v7}, Ldev/flexy/controlcenter/FocusRoutines$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Landroid/graphics/Bitmap;IZI)V

    .line 1820
    invoke-static {v0, v6}, Ldev/flexy/controlcenter/FocusRoutines;->mode(Ldev/flexy/controlcenter/FocusRoutines$Entry;Z)Ldev/flexy/controlcenter/FocusModes$Mode;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1824
    :cond_bc
    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->expectId:Ljava/lang/String;

    .line 1825
    if-eqz v1, :cond_cc

    .line 1826
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-wide v8, Ldev/flexy/controlcenter/FocusRoutines;->expectUntil:J

    cmp-long v0, v2, v8

    if-lez v0, :cond_107

    .line 1827
    sput-object v4, Ldev/flexy/controlcenter/FocusRoutines;->expectId:Ljava/lang/String;

    .line 1846
    :cond_cc
    :goto_cc
    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    .line 1848
    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_d6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusModes$Mode;

    .line 1849
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    move v2, v1

    :goto_e9
    if-ltz v2, :cond_d6

    .line 1850
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/FocusModes$Mode;

    .line 1851
    iget-boolean v4, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-nez v4, :cond_103

    iget-boolean v4, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-nez v4, :cond_103

    iget-object v4, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    iget-object v5, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    invoke-static {v4, v5}, Ldev/flexy/controlcenter/FocusRoutines;->names(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_138

    .line 1849
    :cond_103
    :goto_103
    add-int/lit8 v1, v2, -0x1

    move v2, v1

    goto :goto_e9

    .line 1829
    :cond_107
    sget-boolean v2, Ldev/flexy/controlcenter/FocusRoutines;->expectOn:Z

    .line 1831
    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_10d
    :goto_10d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_133

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusModes$Mode;

    .line 1832
    iget-object v7, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_129

    .line 1833
    iget-boolean v7, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-eq v7, v2, :cond_10d

    .line 1835
    iput-boolean v2, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    move v6, v5

    goto :goto_10d

    .line 1837
    :cond_129
    if-eqz v2, :cond_10d

    iget-boolean v7, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-eqz v7, :cond_10d

    .line 1840
    iput-boolean v5, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    move v6, v5

    goto :goto_10d

    .line 1843
    :cond_133
    if-eqz v6, :cond_cc

    sput-object v4, Ldev/flexy/controlcenter/FocusRoutines;->expectId:Ljava/lang/String;

    goto :goto_cc

    .line 1852
    :cond_138
    const-string v4, "com.samsung.android.app.routines"

    iget-object v5, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->owner:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_146

    iget-boolean v1, v1, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-nez v1, :cond_103

    :cond_146
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_103

    .line 1855
    :cond_14a
    invoke-virtual {p0, v12}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_9
.end method

.method private static mode(Ldev/flexy/controlcenter/FocusRoutines$Entry;Z)Ldev/flexy/controlcenter/FocusModes$Mode;
    .registers 6

    .prologue
    const/4 v1, 0x1

    .line 1864
    new-instance v2, Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-direct {v2}, Ldev/flexy/controlcenter/FocusModes$Mode;-><init>()V

    .line 1865
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->id:Ljava/lang/String;

    iput-object v0, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    .line 1866
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->name:Ljava/lang/String;

    iput-object v0, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    .line 1867
    iput-boolean v1, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    .line 1868
    iput-boolean p1, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    .line 1869
    iput-boolean v1, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->manual:Z

    .line 1870
    const/4 v0, 0x0

    iput-boolean v0, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->filters:Z

    .line 1871
    iget v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->kind:I

    if-ltz v0, :cond_5e

    iget v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->kind:I

    :goto_1d
    iput v0, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    .line 1872
    iget v0, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->aboutOf(I)Ljava/lang/String;

    move-result-object v0

    .line 1873
    if-eqz v0, :cond_61

    :goto_27
    iput-object v0, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->about:Ljava/lang/String;

    .line 1874
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->on()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->activeText:Ljava/lang/String;

    .line 1875
    iget v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->kind:I

    if-ltz v0, :cond_64

    iget v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->kind:I

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusRoutines;->glyphOf(I)Ljava/lang/String;

    move-result-object v0

    .line 1876
    :goto_39
    iget v1, p0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->nameKind:I

    invoke-static {v1}, Ldev/flexy/controlcenter/FocusRoutines;->glyphOf(I)Ljava/lang/String;

    move-result-object v1

    .line 1877
    if-eqz v0, :cond_66

    .line 1878
    iput-object v0, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->glyph:Ljava/lang/String;

    .line 1879
    iget v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->kind:I

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->colorOf(I)I

    move-result v0

    iput v0, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->color:I

    .line 1890
    :goto_4b
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->LAST_USED:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, p0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 1891
    if-eqz v0, :cond_9b

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    :goto_5b
    iput-wide v0, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->lastUsed:J

    .line 1892
    return-object v2

    .line 1871
    :cond_5e
    iget v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->nameKind:I

    goto :goto_1d

    .line 1873
    :cond_61
    const-string v0, ""

    goto :goto_27

    .line 1875
    :cond_64
    const/4 v0, 0x0

    goto :goto_39

    .line 1880
    :cond_66
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->mask:Landroid/graphics/Bitmap;

    if-nez v0, :cond_6c

    if-nez v1, :cond_90

    .line 1882
    :cond_6c
    const-string v0, "routine.mode"

    iput-object v0, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->glyph:Ljava/lang/String;

    .line 1883
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->mask:Landroid/graphics/Bitmap;

    iput-object v0, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->mask:Landroid/graphics/Bitmap;

    .line 1884
    iget v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->iconColor:I

    if-eqz v0, :cond_7d

    iget v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->iconColor:I

    .line 1885
    :goto_7a
    iput v0, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->color:I

    goto :goto_4b

    :cond_7d
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->CUSTOM_COLORS:[I

    iget-object v1, p0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v3, 0x7fffffff

    and-int/2addr v1, v3

    sget-object v3, Ldev/flexy/controlcenter/FocusRoutines;->CUSTOM_COLORS:[I

    array-length v3, v3

    rem-int/2addr v1, v3

    aget v0, v0, v1

    goto :goto_7a

    .line 1887
    :cond_90
    iput-object v1, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->glyph:Ljava/lang/String;

    .line 1888
    iget v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Entry;->nameKind:I

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusModes;->colorOf(I)I

    move-result v0

    iput v0, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->color:I

    goto :goto_4b

    .line 1891
    :cond_9b
    const-wide/16 v0, 0x0

    goto :goto_5b
.end method

.method private static names(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .prologue
    .line 2041
    if-eqz p0, :cond_14

    if-eqz p1, :cond_14

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method

.method static onShown(Z)V
    .registers 3

    .prologue
    .line 453
    sput-boolean p0, Ldev/flexy/controlcenter/FocusRoutines;->shown:Z

    .line 454
    if-nez p0, :cond_5

    .line 461
    :cond_4
    :goto_4
    return-void

    .line 455
    :cond_5
    const/4 v0, 0x0

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusRoutines;->check(Z)V

    .line 456
    sget-boolean v0, Ldev/flexy/controlcenter/FocusRoutines;->present:Z

    if-eqz v0, :cond_4

    .line 459
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines;->attachTile()V

    .line 460
    sget-boolean v0, Ldev/flexy/controlcenter/FocusRoutines;->fetched:Z

    if-nez v0, :cond_4

    const-wide/16 v0, 0x1c2

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FocusRoutines;->refresh(J)V

    goto :goto_4
.end method

.method static openApp()V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 600
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->tileRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 601
    if-nez v0, :cond_54

    sget-boolean v2, Ldev/flexy/controlcenter/FocusRoutines;->present:Z

    if-eqz v2, :cond_54

    const-string v0, "custom(com.samsung.android.app.routines/.LifestyleModeTile)"

    invoke-static {v0}, Ldev/flexy/controlcenter/CtlTiles;->request(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    .line 602
    :goto_14
    if-eqz v2, :cond_2e

    const-string v0, "mSettingsIntent"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 603
    :goto_1c
    instance-of v3, v0, Landroid/content/Intent;

    if-eqz v3, :cond_30

    new-instance v3, Landroid/content/Intent;

    check-cast v0, Landroid/content/Intent;

    invoke-direct {v3, v0}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    invoke-static {v3}, Ldev/flexy/controlcenter/Launch;->start(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 607
    :cond_2d
    :goto_2d
    return-void

    :cond_2e
    move-object v0, v1

    .line 602
    goto :goto_1c

    .line 604
    :cond_30
    if-eqz v2, :cond_52

    const-string v0, "getLongClickIntent"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v0, v1}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 605
    :goto_3b
    instance-of v1, v0, Landroid/content/Intent;

    if-eqz v1, :cond_4c

    new-instance v1, Landroid/content/Intent;

    check-cast v0, Landroid/content/Intent;

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    invoke-static {v1}, Ldev/flexy/controlcenter/Launch;->start(Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_2d

    .line 606
    :cond_4c
    const-string v0, "com.samsung.android.app.routines"

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->open(Ljava/lang/String;)V

    goto :goto_2d

    :cond_52
    move-object v0, v1

    .line 604
    goto :goto_3b

    :cond_54
    move-object v2, v0

    goto :goto_14
.end method

.method private static panelContext(Landroid/content/Context;Landroid/widget/RemoteViews;)Landroid/content/Context;
    .registers 10

    .prologue
    const/16 v7, 0x7c

    .line 781
    const-string v0, "mApplication"

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 782
    instance-of v1, v0, Landroid/content/pm/ApplicationInfo;

    if-eqz v1, :cond_68

    check-cast v0, Landroid/content/pm/ApplicationInfo;

    move-object v4, v0

    .line 783
    :goto_f
    if-eqz v4, :cond_6b

    iget-object v0, v4, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    if-eqz v0, :cond_6b

    iget-object v0, v4, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 784
    :goto_17
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    const v2, 0x186a0

    div-int v2, v1, v2

    .line 785
    if-eqz v4, :cond_6e

    iget v1, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    const v3, 0x186a0

    div-int/2addr v1, v3

    .line 786
    :goto_28
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines;->phoneLocale()Ljava/util/Locale;

    move-result-object v5

    .line 787
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz v4, :cond_70

    iget-object v3, v4, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    :goto_45
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 788
    invoke-virtual {v5}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 789
    sget-object v6, Ldev/flexy/controlcenter/FocusRoutines;->panelFor:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_73

    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->panelCtx:Landroid/content/Context;

    if-eqz v0, :cond_67

    sget-object p0, Ldev/flexy/controlcenter/FocusRoutines;->panelCtx:Landroid/content/Context;

    .line 812
    :cond_67
    :goto_67
    return-object p0

    .line 782
    :cond_68
    const/4 v0, 0x0

    move-object v4, v0

    goto :goto_f

    .line 783
    :cond_6b
    const-string v0, "com.samsung.android.app.routines"

    goto :goto_17

    :cond_6e
    move v1, v2

    .line 785
    goto :goto_28

    .line 787
    :cond_70
    const-string v3, ""

    goto :goto_45

    .line 790
    :cond_73
    sput-object v3, Ldev/flexy/controlcenter/FocusRoutines;->panelFor:Ljava/lang/String;

    .line 791
    const/4 v3, 0x0

    sput-object v3, Ldev/flexy/controlcenter/FocusRoutines;->panelCtx:Landroid/content/Context;

    .line 794
    if-ne v1, v2, :cond_9f

    .line 795
    const/4 v1, 0x4

    :try_start_7b
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    .line 802
    :goto_7f
    new-instance v1, Landroid/content/res/Configuration;

    invoke-direct {v1}, Landroid/content/res/Configuration;-><init>()V

    .line 803
    new-instance v2, Landroid/os/LocaleList;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/util/Locale;

    const/4 v4, 0x0

    aput-object v5, v3, v4

    invoke-direct {v2, v3}, Landroid/os/LocaleList;-><init>([Ljava/util/Locale;)V

    invoke-virtual {v1, v2}, Landroid/content/res/Configuration;->setLocales(Landroid/os/LocaleList;)V

    .line 804
    invoke-virtual {v0, v1}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->panelCtx:Landroid/content/Context;
    :try_end_98
    .catch Ljava/lang/Throwable; {:try_start_7b .. :try_end_98} :catch_d7

    .line 812
    :goto_98
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->panelCtx:Landroid/content/Context;

    if-eqz v0, :cond_67

    sget-object p0, Ldev/flexy/controlcenter/FocusRoutines;->panelCtx:Landroid/content/Context;

    goto :goto_67

    .line 798
    :cond_9f
    :try_start_9f
    const-class v1, Landroid/content/Context;

    const-string v2, "createPackageContextAsUser"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v6, 0x0

    const-class v7, Ljava/lang/String;

    aput-object v7, v3, v6

    const/4 v6, 0x1

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v3, v6

    const/4 v6, 0x2

    const-class v7, Landroid/os/UserHandle;

    aput-object v7, v3, v6

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    const/4 v3, 0x4

    .line 800
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v0

    const/4 v0, 0x2

    iget v3, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v3

    aput-object v3, v2, v0

    .line 799
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;
    :try_end_d6
    .catch Ljava/lang/Throwable; {:try_start_9f .. :try_end_d6} :catch_d7

    goto :goto_7f

    .line 809
    :catch_d7
    move-exception v0

    .line 810
    const-string v1, "routines panel context"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_98
.end method

.method private static parse(Landroid/content/Context;Landroid/content/Context;Landroid/widget/RemoteViews;)Ljava/util/ArrayList;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/Context;",
            "Landroid/widget/RemoteViews;",
            ")",
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/FocusRoutines$Item;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v12, 0x2

    const/4 v5, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 842
    :try_start_4
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p1, p2, v0}, Ldev/flexy/controlcenter/FocusRoutines;->apply(Landroid/content/Context;Landroid/widget/RemoteViews;Landroid/view/ViewGroup;)Landroid/view/View;
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_c} :catch_12

    move-result-object v0

    move-object v7, v0

    .line 854
    :goto_e
    if-nez v7, :cond_2f

    move-object v0, v2

    .line 940
    :goto_11
    return-object v0

    .line 843
    :catch_12
    move-exception v0

    .line 844
    const-string v1, "routines apply"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 845
    if-ne p1, p0, :cond_1c

    move-object v0, v2

    goto :goto_11

    .line 848
    :cond_1c
    :try_start_1c
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, p2, v0}, Ldev/flexy/controlcenter/FocusRoutines;->apply(Landroid/content/Context;Landroid/widget/RemoteViews;Landroid/view/ViewGroup;)Landroid/view/View;
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_24} :catch_27

    move-result-object v0

    move-object v7, v0

    .line 852
    goto :goto_e

    .line 849
    :catch_27
    move-exception v0

    .line 850
    const-string v1, "routines apply (System UI\'s context)"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v0, v2

    .line 851
    goto :goto_11

    .line 855
    :cond_2f
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 856
    invoke-static {v7, v3, v4}, Ldev/flexy/controlcenter/FocusRoutines;->walk(Landroid/view/View;ILjava/util/ArrayList;)V

    .line 858
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Item;

    .line 859
    iget-object v6, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->root:Landroid/view/View;

    invoke-static {v6}, Ldev/flexy/controlcenter/FocusRoutines;->text(Landroid/view/View;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    .line 860
    iget-object v6, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->root:Landroid/view/View;

    invoke-static {v6, v0}, Ldev/flexy/controlcenter/FocusRoutines;->images(Landroid/view/View;Ldev/flexy/controlcenter/FocusRoutines$Item;)V

    .line 861
    iget-object v6, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->root:Landroid/view/View;

    invoke-static {v6}, Ldev/flexy/controlcenter/FocusRoutines;->state(Landroid/view/View;)Ljava/lang/Boolean;

    move-result-object v6

    iput-object v6, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->state:Ljava/lang/Boolean;

    goto :goto_3b

    .line 865
    :cond_5d
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 866
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_66
    :goto_66
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_bd

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Item;

    .line 868
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_76
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1fc

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/FocusRoutines$Item;

    .line 869
    if-eq v1, v0, :cond_76

    iget-object v10, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->root:Landroid/view/View;

    iget-object v11, v1, Ldev/flexy/controlcenter/FocusRoutines$Item;->root:Landroid/view/View;

    invoke-static {v10, v11}, Ldev/flexy/controlcenter/FocusRoutines;->isInside(Landroid/view/View;Landroid/view/View;)Z

    move-result v10

    if-eqz v10, :cond_76

    .line 874
    :goto_8e
    if-eqz v1, :cond_b9

    iget-object v9, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    if-eqz v9, :cond_9e

    iget-object v9, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    iget-object v10, v1, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b9

    .line 875
    :cond_9e
    iget-boolean v9, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->toggle:Z

    if-eqz v9, :cond_66

    .line 876
    iget-object v9, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->view:Landroid/view/View;

    iput-object v9, v1, Ldev/flexy/controlcenter/FocusRoutines$Item;->view:Landroid/view/View;

    .line 877
    iget-object v9, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->pi:Landroid/app/PendingIntent;

    iput-object v9, v1, Ldev/flexy/controlcenter/FocusRoutines$Item;->pi:Landroid/app/PendingIntent;

    .line 878
    iget-object v9, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->response:Ljava/lang/Object;

    iput-object v9, v1, Ldev/flexy/controlcenter/FocusRoutines$Item;->response:Ljava/lang/Object;

    .line 879
    iput-boolean v5, v1, Ldev/flexy/controlcenter/FocusRoutines$Item;->toggle:Z

    .line 880
    iget-object v9, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->state:Ljava/lang/Boolean;

    if-eqz v9, :cond_66

    iget-object v0, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->state:Ljava/lang/Boolean;

    iput-object v0, v1, Ldev/flexy/controlcenter/FocusRoutines$Item;->state:Ljava/lang/Boolean;

    goto :goto_66

    .line 884
    :cond_b9
    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_66

    .line 888
    :cond_bd
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_c1
    :goto_c1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_143

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Item;

    .line 889
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    if-eqz v1, :cond_d9

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->icons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c1

    .line 890
    :cond_d9
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->root:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    move v4, v3

    .line 891
    :goto_e0
    if-ge v4, v12, :cond_ef

    instance-of v1, v2, Landroid/view/View;

    if-eqz v1, :cond_ef

    move-object v1, v2

    .line 892
    check-cast v1, Landroid/view/View;

    invoke-static {v1, v0, v8}, Ldev/flexy/controlcenter/FocusRoutines;->holdsOther(Landroid/view/View;Ldev/flexy/controlcenter/FocusRoutines$Item;Ljava/util/ArrayList;)Z

    move-result v1

    if-eqz v1, :cond_114

    .line 897
    :cond_ef
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    if-nez v1, :cond_c1

    .line 898
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->root:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v1

    .line 899
    if-eqz v1, :cond_c1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_c1

    .line 900
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    goto :goto_c1

    .line 893
    :cond_114
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    if-nez v1, :cond_121

    move-object v1, v2

    check-cast v1, Landroid/view/View;

    invoke-static {v1}, Ldev/flexy/controlcenter/FocusRoutines;->text(Landroid/view/View;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    .line 894
    :cond_121
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->icons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12f

    move-object v1, v2

    check-cast v1, Landroid/view/View;

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->images(Landroid/view/View;Ldev/flexy/controlcenter/FocusRoutines$Item;)V

    .line 895
    :cond_12f
    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    if-eqz v1, :cond_13b

    iget-object v1, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->icons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_ef

    .line 891
    :cond_13b
    add-int/lit8 v1, v4, 0x1

    invoke-interface {v2}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    move v4, v1

    goto :goto_e0

    .line 907
    :cond_143
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v1, v3

    :goto_148
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_160

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Item;

    .line 908
    iget-object v0, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->icons:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1f9

    add-int/lit8 v0, v1, 0x1

    :goto_15e
    move v1, v0

    .line 909
    goto :goto_148

    .line 910
    :cond_160
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 911
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 913
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v2, v3

    :cond_16f
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1cb

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Item;

    .line 914
    iget-object v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    if-eqz v4, :cond_16f

    iget-object v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->pi:Landroid/app/PendingIntent;

    if-eqz v4, :cond_16f

    .line 915
    if-lt v1, v12, :cond_18d

    iget-object v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->icons:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_16f

    .line 916
    :cond_18d
    iget-object v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 917
    invoke-virtual {v9, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16f

    .line 918
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "routine:"

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v10, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->name:Ljava/lang/String;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->id:Ljava/lang/String;

    .line 920
    :try_start_1b2
    iget-object v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->pi:Landroid/app/PendingIntent;

    invoke-virtual {v4}, Landroid/app/PendingIntent;->isActivity()Z

    move-result v4

    iput-boolean v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->activity:Z
    :try_end_1ba
    .catch Ljava/lang/Throwable; {:try_start_1b2 .. :try_end_1ba} :catch_1e6

    .line 924
    :goto_1ba
    iget-object v4, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->state:Ljava/lang/Boolean;

    if-eqz v4, :cond_1ea

    move v4, v5

    :goto_1bf
    or-int/2addr v2, v4

    .line 925
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 926
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v4, 0x18

    if-lt v0, v4, :cond_16f

    .line 929
    :cond_1cb
    if-eqz v2, :cond_1ec

    .line 930
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1d1
    :goto_1d1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1ec

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Item;

    .line 931
    iget-object v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->state:Ljava/lang/Boolean;

    if-nez v2, :cond_1d1

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->state:Ljava/lang/Boolean;

    goto :goto_1d1

    .line 921
    :catch_1e6
    move-exception v4

    .line 922
    iput-boolean v3, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->activity:Z

    goto :goto_1ba

    :cond_1ea
    move v4, v3

    .line 924
    goto :goto_1bf

    .line 935
    :cond_1ec
    :try_start_1ec
    invoke-static {p2, v7, v6}, Ldev/flexy/controlcenter/FocusRoutines;->keys(Landroid/widget/RemoteViews;Landroid/view/View;Ljava/util/ArrayList;)V
    :try_end_1ef
    .catch Ljava/lang/Throwable; {:try_start_1ec .. :try_end_1ef} :catch_1f2

    :goto_1ef
    move-object v0, v6

    .line 940
    goto/16 :goto_11

    .line 936
    :catch_1f2
    move-exception v0

    .line 937
    const-string v1, "routines keys"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1ef

    :cond_1f9
    move v0, v1

    goto/16 :goto_15e

    :cond_1fc
    move-object v1, v2

    goto/16 :goto_8e
.end method

.method private static phoneLocale()Ljava/util/Locale;
    .registers 2

    .prologue
    .line 818
    :try_start_0
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    .line 819
    if-eqz v0, :cond_22

    invoke-virtual {v0}, Landroid/os/LocaleList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_22

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v1

    if-eqz v1, :cond_22

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1f} :catch_21

    move-result-object v0

    .line 823
    :cond_20
    :goto_20
    return-object v0

    .line 820
    :catch_21
    move-exception v0

    .line 822
    :cond_22
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 823
    if-nez v0, :cond_20

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    goto :goto_20
.end method

.method private static piWords(Landroid/app/PendingIntent;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 1312
    if-eqz p0, :cond_6

    sget-boolean v0, Ldev/flexy/controlcenter/FocusRoutines;->piIntentFailed:Z

    if-eqz v0, :cond_9

    :cond_6
    const-string v0, ""

    .line 1328
    :cond_8
    :goto_8
    return-object v0

    .line 1313
    :cond_9
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->PI_WORDS:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1314
    if-nez v0, :cond_8

    .line 1315
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1317
    :try_start_18
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->piGetIntent:Ljava/lang/reflect/Method;

    if-nez v0, :cond_29

    const-class v0, Landroid/app/PendingIntent;

    const-string v2, "getIntent"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusRoutines;->piGetIntent:Ljava/lang/reflect/Method;

    .line 1318
    :cond_29
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->piGetIntent:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1319
    instance-of v2, v0, Landroid/content/Intent;

    if-eqz v2, :cond_3b

    check-cast v0, Landroid/content/Intent;

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FocusRoutines;->words(Landroid/content/Intent;Ljava/lang/StringBuilder;)V
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_3b} :catch_54

    .line 1325
    :cond_3b
    :goto_3b
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1326
    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->PI_WORDS:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    const/16 v2, 0x40

    if-lt v1, v2, :cond_4e

    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->PI_WORDS:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 1327
    :cond_4e
    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->PI_WORDS:Ljava/util/HashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 1320
    :catch_54
    move-exception v0

    .line 1322
    const/4 v2, 0x1

    sput-boolean v2, Ldev/flexy/controlcenter/FocusRoutines;->piIntentFailed:Z

    .line 1323
    const-string v2, "routines intent words"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3b
.end method

.method private static plain([IIIIII)Z
    .registers 15

    .prologue
    const/16 v3, 0x8

    const/high16 v6, 0x40000000    # 2.0f

    const v5, 0x3f99999a    # 1.2f

    const/4 v2, 0x0

    .line 1755
    sub-int v0, p4, p2

    add-int/lit8 v0, v0, 0x1

    .line 1756
    sub-int v1, p5, p3

    add-int/lit8 v1, v1, 0x1

    .line 1757
    if-lt v0, v3, :cond_22

    if-lt v1, v3, :cond_22

    int-to-float v3, v0

    int-to-float v4, v1

    mul-float/2addr v4, v5

    cmpl-float v3, v3, v4

    if-gtz v3, :cond_22

    int-to-float v3, v1

    int-to-float v4, v0

    mul-float/2addr v4, v5

    cmpl-float v3, v3, v4

    if-lez v3, :cond_24

    :cond_22
    move v0, v2

    .line 1772
    :goto_23
    return v0

    .line 1758
    :cond_24
    add-int v3, p2, p4

    int-to-float v3, v3

    div-float v4, v3, v6

    .line 1759
    add-int v3, p3, p5

    int-to-float v3, v3

    div-float v5, v3, v6

    .line 1760
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3ee66666    # 0.45f

    mul-float v6, v0, v1

    move v0, v2

    move v1, v2

    .line 1763
    :goto_3a
    if-gt p3, p5, :cond_62

    move v3, p2

    .line 1764
    :goto_3d
    if-gt v3, p4, :cond_5f

    .line 1765
    int-to-float v7, v3

    sub-float/2addr v7, v4

    .line 1766
    int-to-float v8, p3

    sub-float/2addr v8, v5

    .line 1767
    mul-float/2addr v7, v7

    mul-float/2addr v8, v8

    add-float/2addr v7, v8

    mul-float v8, v6, v6

    cmpl-float v7, v7, v8

    if-lez v7, :cond_4f

    .line 1764
    :cond_4c
    :goto_4c
    add-int/lit8 v3, v3, 0x1

    goto :goto_3d

    .line 1768
    :cond_4f
    add-int/lit8 v1, v1, 0x1

    .line 1769
    mul-int v7, p3, p1

    add-int/2addr v7, v3

    aget v7, p0, v7

    ushr-int/lit8 v7, v7, 0x18

    const/16 v8, 0x80

    if-lt v7, v8, :cond_4c

    add-int/lit8 v0, v0, 0x1

    goto :goto_4c

    .line 1763
    :cond_5f
    add-int/lit8 p3, p3, 0x1

    goto :goto_3a

    .line 1772
    :cond_62
    if-lez v1, :cond_70

    int-to-float v0, v0

    int-to-float v1, v1

    const v3, 0x3f7851ec    # 0.97f

    mul-float/2addr v1, v3

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_70

    const/4 v0, 0x1

    goto :goto_23

    :cond_70
    move v0, v2

    goto :goto_23
.end method

.method static prepare()V
    .registers 2

    .prologue
    .line 465
    sget-boolean v0, Ldev/flexy/controlcenter/FocusRoutines;->present:Z

    if-nez v0, :cond_9

    .line 466
    const/4 v0, 0x1

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusRoutines;->check(Z)V

    .line 471
    :goto_8
    return-void

    .line 469
    :cond_9
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines;->attachTile()V

    .line 470
    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FocusRoutines;->refresh(J)V

    goto :goto_8
.end method

.method static present()Z
    .registers 1

    .prologue
    .line 483
    sget-boolean v0, Ldev/flexy/controlcenter/FocusRoutines;->present:Z

    return v0
.end method

.method private static publish([Ldev/flexy/controlcenter/FocusRoutines$Entry;)V
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 827
    sget-object v2, Ldev/flexy/controlcenter/FocusRoutines;->entries:[Ldev/flexy/controlcenter/FocusRoutines$Entry;

    .line 828
    array-length v0, v2

    array-length v3, p0

    if-ne v0, v3, :cond_18

    const/4 v0, 0x1

    .line 829
    :goto_8
    if-eqz v0, :cond_1a

    array-length v3, p0

    if-ge v1, v3, :cond_1a

    aget-object v0, p0, v1

    aget-object v3, v2, v1

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/FocusRoutines$Entry;->same(Ldev/flexy/controlcenter/FocusRoutines$Entry;)Z

    move-result v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_18
    move v0, v1

    .line 828
    goto :goto_8

    .line 830
    :cond_1a
    if-eqz v0, :cond_1d

    .line 833
    :goto_1c
    return-void

    .line 831
    :cond_1d
    sput-object p0, Ldev/flexy/controlcenter/FocusRoutines;->entries:[Ldev/flexy/controlcenter/FocusRoutines$Entry;

    .line 832
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->changed()V

    goto :goto_1c
.end method

.method private static readTile()V
    .registers 5

    .prologue
    .line 552
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->tileRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    .line 553
    if-nez v2, :cond_9

    .line 572
    :cond_8
    :goto_8
    return-void

    .line 554
    :cond_9
    const-string v0, "getQsTile"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v0, v1}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 555
    instance-of v1, v0, Landroid/service/quicksettings/Tile;

    if-eqz v1, :cond_8

    .line 556
    check-cast v0, Landroid/service/quicksettings/Tile;

    .line 557
    const/4 v1, 0x0

    .line 559
    :try_start_19
    invoke-virtual {v0}, Landroid/service/quicksettings/Tile;->getSubtitle()Ljava/lang/CharSequence;
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_19 .. :try_end_1c} :catch_4f

    move-result-object v1

    .line 562
    :goto_1d
    const-string v3, "mDefaultLabel"

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 563
    new-instance v3, Ldev/flexy/controlcenter/FocusRoutines$TileState;

    invoke-virtual {v0}, Landroid/service/quicksettings/Tile;->getState()I

    move-result v4

    invoke-virtual {v0}, Landroid/service/quicksettings/Tile;->getLabel()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusRoutines;->str(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1}, Ldev/flexy/controlcenter/FocusRoutines;->str(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2}, Ldev/flexy/controlcenter/FocusRoutines;->str(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v4, v0, v1, v2}, Ldev/flexy/controlcenter/FocusRoutines$TileState;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 564
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->tileState:Ldev/flexy/controlcenter/FocusRoutines$TileState;

    invoke-virtual {v3, v0}, Ldev/flexy/controlcenter/FocusRoutines$TileState;->same(Ldev/flexy/controlcenter/FocusRoutines$TileState;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 565
    sput-object v3, Ldev/flexy/controlcenter/FocusRoutines;->tileState:Ldev/flexy/controlcenter/FocusRoutines$TileState;

    .line 570
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->changed()V

    .line 571
    const-wide/16 v0, 0x12c

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FocusRoutines;->refresh(J)V

    goto :goto_8

    .line 560
    :catch_4f
    move-exception v3

    goto :goto_1d
.end method

.method static refresh(J)V
    .registers 6

    .prologue
    const/4 v3, 0x0

    .line 613
    sget-boolean v0, Ldev/flexy/controlcenter/FocusRoutines;->present:Z

    if-nez v0, :cond_6

    .line 620
    :cond_5
    :goto_5
    return-void

    .line 614
    :cond_6
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v0

    .line 615
    if-eqz v0, :cond_5

    .line 616
    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->QUEUED:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v1, v3, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 617
    sput v3, Ldev/flexy/controlcenter/FocusRoutines;->retries:I

    .line 618
    sget-object v1, Ldev/flexy/controlcenter/FocusRoutines;->FETCH:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_5
.end method

.method private static render(Landroid/view/View;Landroid/graphics/drawable/Drawable;)Ldev/flexy/controlcenter/FocusRoutines$Mask;
    .registers 3

    .prologue
    .line 1632
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/FocusRoutines;->untinted(Landroid/view/View;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1633
    if-eqz v0, :cond_d

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusRoutines;->draw(Landroid/graphics/drawable/Drawable;)Ldev/flexy/controlcenter/FocusRoutines$Mask;

    move-result-object v0

    .line 1634
    :goto_a
    if-eqz v0, :cond_f

    :goto_c
    return-object v0

    .line 1633
    :cond_d
    const/4 v0, 0x0

    goto :goto_a

    .line 1634
    :cond_f
    invoke-static {p1}, Ldev/flexy/controlcenter/FocusRoutines;->draw(Landroid/graphics/drawable/Drawable;)Ldev/flexy/controlcenter/FocusRoutines$Mask;

    move-result-object v0

    goto :goto_c
.end method

.method private static resource(Ldev/flexy/controlcenter/FocusRoutines$Node;Landroid/content/res/Resources;ILjava/lang/String;)V
    .registers 7

    .prologue
    .line 1225
    if-eqz p1, :cond_6

    ushr-int/lit8 v0, p2, 0x18

    if-nez v0, :cond_7

    .line 1241
    :cond_6
    :goto_6
    return-void

    .line 1227
    :cond_7
    :try_start_7
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;

    move-result-object v0

    .line 1228
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v1

    .line 1229
    const-string v2, "string"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    .line 1230
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    .line 1231
    if-eqz v0, :cond_27

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_21
    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/FocusRoutines;->text(Ldev/flexy/controlcenter/FocusRoutines$Node;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    .line 1238
    :catch_25
    move-exception v0

    goto :goto_6

    .line 1231
    :cond_27
    const/4 v0, 0x0

    goto :goto_21

    .line 1232
    :cond_29
    const-string v2, "drawable"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_39

    const-string v2, "mipmap"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    :cond_39
    if-eqz p3, :cond_43

    const-string v0, "Background"

    .line 1233
    invoke-virtual {p3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_49

    .line 1234
    :cond_43
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Node;->icons:Ljava/lang/StringBuilder;

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FocusRoutines;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    goto :goto_6

    .line 1236
    :cond_49
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Node;->other:Ljava/lang/StringBuilder;

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FocusRoutines;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    :try_end_4e
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_4e} :catch_25

    goto :goto_6
.end method

.method private static sameMask(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Z
    .registers 3

    .prologue
    .line 765
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_5

    move-result v0

    .line 767
    :goto_4
    return v0

    .line 766
    :catch_5
    move-exception v0

    .line 767
    const/4 v0, 0x0

    goto :goto_4
.end method

.method private static scan(Ljava/lang/Object;Ldev/flexy/controlcenter/FocusRoutines$Node;Landroid/content/res/Resources;Ljava/util/ArrayList;Ljava/util/Set;I)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ldev/flexy/controlcenter/FocusRoutines$Node;",
            "Landroid/content/res/Resources;",
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/FocusRoutines$Node;",
            ">;",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/Object;",
            ">;I)V"
        }
    .end annotation

    .prologue
    .line 1142
    instance-of v0, p0, Landroid/widget/RemoteViews;

    if-eqz v0, :cond_16

    const/16 v0, 0x8

    if-gt p5, v0, :cond_16

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x80

    if-ge v0, v1, :cond_16

    invoke-interface {p4, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 1161
    :cond_16
    return-void

    .line 1145
    :cond_17
    new-instance v1, Ldev/flexy/controlcenter/FocusRoutines$Node;

    invoke-direct {v1, p1}, Ldev/flexy/controlcenter/FocusRoutines$Node;-><init>(Ldev/flexy/controlcenter/FocusRoutines$Node;)V

    .line 1146
    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1147
    const-string v0, "mActions"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1148
    instance-of v2, v0, Ljava/util/List;

    if-eqz v2, :cond_49

    move-object v6, v0

    .line 1149
    check-cast v6, Ljava/util/List;

    .line 1150
    const/4 v0, 0x0

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x200

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v8

    move v7, v0

    :goto_38
    if-ge v7, v8, :cond_49

    .line 1151
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/FocusRoutines;->action(Ljava/lang/Object;Ldev/flexy/controlcenter/FocusRoutines$Node;Landroid/content/res/Resources;Ljava/util/ArrayList;Ljava/util/Set;I)V

    .line 1150
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_38

    .line 1155
    :cond_49
    const-string v0, "mLandscape"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v5, p5, 0x1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/FocusRoutines;->scan(Ljava/lang/Object;Ldev/flexy/controlcenter/FocusRoutines$Node;Landroid/content/res/Resources;Ljava/util/ArrayList;Ljava/util/Set;I)V

    .line 1156
    const-string v0, "mPortrait"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v5, p5, 0x1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/FocusRoutines;->scan(Ljava/lang/Object;Ldev/flexy/controlcenter/FocusRoutines$Node;Landroid/content/res/Resources;Ljava/util/ArrayList;Ljava/util/Set;I)V

    .line 1157
    const-string v0, "mSizedRemoteViews"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1158
    instance-of v2, v0, Ljava/util/List;

    if-eqz v2, :cond_16

    .line 1159
    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_75
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v5, p5, 0x1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/FocusRoutines;->scan(Ljava/lang/Object;Ldev/flexy/controlcenter/FocusRoutines$Node;Landroid/content/res/Resources;Ljava/util/ArrayList;Ljava/util/Set;I)V

    goto :goto_75
.end method

.method private static send(Ldev/flexy/controlcenter/FocusRoutines$Item;)V
    .registers 9

    .prologue
    const/4 v3, 0x0

    .line 1985
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->activity:Z

    if-eqz v1, :cond_13

    .line 1986
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v1

    .line 1987
    if-eqz v1, :cond_12

    invoke-static {p0}, Ldev/flexy/controlcenter/FocusRoutines$$Lambda$7;->lambdaFactory$(Ldev/flexy/controlcenter/FocusRoutines$Item;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2036
    :cond_12
    :goto_12
    return-void

    .line 2012
    :cond_13
    :try_start_13
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->response:Ljava/lang/Object;

    if-eqz v1, :cond_ae

    .line 2013
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->response:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getLaunchOptions"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Landroid/view/View;

    aput-object v6, v4, v5

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 2014
    iget-object v2, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->response:Ljava/lang/Object;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget-object v6, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->view:Landroid/view/View;

    aput-object v6, v4, v5

    invoke-virtual {v1, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_38} :catch_9d

    move-result-object v1

    :goto_39
    move-object v2, v1

    .line 2020
    :goto_3a
    :try_start_3a
    const-class v1, Landroid/widget/RemoteViews;

    const-string v4, "startPendingIntent"

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v6, 0x0

    const-class v7, Landroid/view/View;

    aput-object v7, v5, v6

    const/4 v6, 0x1

    const-class v7, Landroid/app/PendingIntent;

    aput-object v7, v5, v6

    const/4 v6, 0x2

    const-class v7, Landroid/util/Pair;

    aput-object v7, v5, v6

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 2022
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 2023
    const/4 v4, 0x0

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    iget-object v7, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->view:Landroid/view/View;

    aput-object v7, v5, v6

    const/4 v6, 0x1

    iget-object v7, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->pi:Landroid/app/PendingIntent;

    aput-object v7, v5, v6

    const/4 v6, 0x2

    aput-object v2, v5, v6

    invoke-virtual {v1, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 2024
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v4, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    :try_end_72
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_72} :catch_a5

    move-result v1

    if-nez v1, :cond_12

    .line 2030
    :goto_75
    :try_start_75
    instance-of v1, v2, Landroid/util/Pair;

    if-eqz v1, :cond_ac

    move-object v0, v2

    check-cast v0, Landroid/util/Pair;

    move-object v1, v0

    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    instance-of v1, v1, Landroid/content/Intent;

    if-eqz v1, :cond_ac

    .line 2031
    check-cast v2, Landroid/util/Pair;

    iget-object v1, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Landroid/content/Intent;

    .line 2032
    :goto_89
    iget-object v2, p0, Ldev/flexy/controlcenter/FocusRoutines$Item;->pi:Landroid/app/PendingIntent;

    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v1}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V
    :try_end_93
    .catch Ljava/lang/Throwable; {:try_start_75 .. :try_end_93} :catch_95

    goto/16 :goto_12

    .line 2033
    :catch_95
    move-exception v1

    .line 2034
    const-string v2, "routines send"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_12

    .line 2016
    :catch_9d
    move-exception v1

    .line 2017
    const-string v2, "routines launch options"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v2, v3

    goto :goto_3a

    .line 2025
    :catch_a5
    move-exception v1

    .line 2026
    const-string v4, "routines startPendingIntent"

    invoke-static {v4, v1}, Ldev/flexy/controlcenter/FocusRoutines;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_75

    :cond_ac
    move-object v1, v3

    .line 2031
    goto :goto_89

    :cond_ae
    move-object v1, v3

    goto :goto_39
.end method

.method private static state(Landroid/view/View;)Ljava/lang/Boolean;
    .registers 2

    .prologue
    .line 1593
    invoke-static {p0}, Ldev/flexy/controlcenter/FocusRoutines;->checked(Landroid/view/View;)Ljava/lang/Boolean;

    move-result-object v0

    .line 1594
    if-eqz v0, :cond_7

    .line 1595
    :goto_6
    return-object v0

    :cond_7
    invoke-static {p0}, Ldev/flexy/controlcenter/FocusRoutines;->marked(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_10

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_6

    :cond_10
    const/4 v0, 0x0

    goto :goto_6
.end method

.method private static str(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 2045
    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_6
    return-object v0

    :cond_7
    const/4 v0, 0x0

    goto :goto_6
.end method

.method private static text(Landroid/view/View;)Ljava/lang/String;
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 1544
    if-eqz p0, :cond_9

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_a

    .line 1557
    :cond_9
    :goto_9
    return-object v1

    .line 1545
    :cond_a
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_2a

    .line 1546
    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 1547
    if-eqz v0, :cond_27

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1548
    :goto_1e
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_25

    move-object v0, v1

    :cond_25
    move-object v1, v0

    goto :goto_9

    .line 1547
    :cond_27
    const-string v0, ""

    goto :goto_1e

    .line 1550
    :cond_2a
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_9

    .line 1551
    check-cast p0, Landroid/view/ViewGroup;

    .line 1552
    const/4 v0, 0x0

    :goto_31
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_9

    .line 1553
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Ldev/flexy/controlcenter/FocusRoutines;->text(Landroid/view/View;)Ljava/lang/String;

    move-result-object v2

    .line 1554
    if-eqz v2, :cond_43

    move-object v1, v2

    goto :goto_9

    .line 1552
    :cond_43
    add-int/lit8 v0, v0, 0x1

    goto :goto_31
.end method

.method private static text(Ldev/flexy/controlcenter/FocusRoutines$Node;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 1244
    if-nez p1, :cond_3

    .line 1249
    :cond_2
    :goto_2
    return-void

    .line 1245
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1246
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x64

    if-gt v1, v2, :cond_2

    .line 1247
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusRoutines$Node;->texts:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1248
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusRoutines$Node;->textRes:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2
.end method

.method private static unlockFirst(Z)Z
    .registers 3

    .prologue
    .line 1975
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->tileRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "mUnlockPolicy"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1976
    const-string v1, "ALL"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    if-eqz p0, :cond_1e

    const-string v1, "ON"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    :cond_1e
    if-nez p0, :cond_2a

    const-string v1, "OFF"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    :cond_28
    const/4 v0, 0x1

    :goto_29
    return v0

    :cond_2a
    const/4 v0, 0x0

    goto :goto_29
.end method

.method private static untinted(Landroid/view/View;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 1640
    :try_start_1
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v2

    .line 1641
    if-nez v2, :cond_8

    .line 1653
    :goto_7
    return-object v0

    .line 1642
    :cond_8
    if-eqz p0, :cond_3d

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 1643
    :goto_e
    if-eqz v1, :cond_3f

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 1645
    :goto_1c
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 1646
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    .line 1647
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 1648
    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 1649
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 1650
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getLevel()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    move-object v0, v1

    .line 1651
    goto :goto_7

    :cond_3d
    move-object v1, v0

    .line 1642
    goto :goto_e

    .line 1644
    :cond_3f
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;
    :try_end_42
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_42} :catch_44

    move-result-object v1

    goto :goto_1c

    .line 1652
    :catch_44
    move-exception v1

    goto :goto_7
.end method

.method private static value(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .prologue
    .line 1398
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_5

    move-result-object v0

    .line 1400
    :goto_4
    return-object v0

    .line 1399
    :catch_5
    move-exception v0

    .line 1400
    const/4 v0, 0x0

    goto :goto_4
.end method

.method private static walk(Landroid/view/View;ILjava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "I",
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/FocusRoutines$Item;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 1445
    if-eqz p0, :cond_16

    const/16 v0, 0x28

    if-gt p1, v0, :cond_16

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x40

    if-ge v0, v1, :cond_16

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_17

    .line 1460
    :cond_16
    :goto_16
    return-void

    .line 1448
    :cond_17
    instance-of v0, p0, Landroid/widget/AdapterView;

    if-eqz v0, :cond_21

    .line 1449
    check-cast p0, Landroid/widget/AdapterView;

    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/FocusRoutines;->adapter(Landroid/widget/AdapterView;ILjava/util/ArrayList;)V

    goto :goto_16

    .line 1452
    :cond_21
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-virtual {p0}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v0

    if-nez v0, :cond_31

    instance-of v0, p0, Landroid/widget/Checkable;

    if-eqz v0, :cond_3a

    .line 1453
    :cond_31
    invoke-static {p0}, Ldev/flexy/controlcenter/FocusRoutines;->click(Landroid/view/View;)Ldev/flexy/controlcenter/FocusRoutines$Item;

    move-result-object v0

    .line 1454
    if-eqz v0, :cond_3a

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1456
    :cond_3a
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_16

    .line 1457
    check-cast p0, Landroid/view/ViewGroup;

    .line 1458
    const/4 v0, 0x0

    :goto_41
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_16

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    add-int/lit8 v2, p1, 0x1

    invoke-static {v1, v2, p2}, Ldev/flexy/controlcenter/FocusRoutines;->walk(Landroid/view/View;ILjava/util/ArrayList;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_41
.end method

.method private static words(Landroid/content/Intent;Ljava/lang/StringBuilder;)V
    .registers 9

    .prologue
    const/16 v6, 0x20

    .line 1275
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 1276
    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    .line 1277
    if-eqz v0, :cond_16

    invoke-virtual {v0}, Landroid/content/ComponentName;->getShortClassName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 1278
    :cond_16
    invoke-virtual {p0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 1279
    if-eqz v0, :cond_2a

    .line 1280
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ldev/flexy/controlcenter/FocusRoutines;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 1281
    invoke-virtual {v0}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 1283
    :cond_2a
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    .line 1284
    if-nez v2, :cond_31

    .line 1305
    :cond_30
    :goto_30
    return-void

    .line 1285
    :cond_31
    const/4 v0, 0x0

    .line 1286
    invoke-virtual {v2}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v1, v0

    :cond_3b
    :goto_3b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1287
    add-int/lit8 v1, v1, 0x1

    if-gt v1, v6, :cond_30

    .line 1288
    invoke-static {p1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    :try_end_4e
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_4e} :catch_6c

    .line 1291
    :try_start_4e
    invoke-virtual {v2, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_51
    .catch Ljava/lang/Throwable; {:try_start_4e .. :try_end_51} :catch_7c

    move-result-object v0

    .line 1295
    :try_start_52
    instance-of v4, v0, Ljava/lang/String;

    if-eqz v4, :cond_6e

    .line 1296
    check-cast v0, Ljava/lang/String;

    .line 1297
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x40

    if-gt v4, v5, :cond_3b

    const/16 v4, 0x20

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-gez v4, :cond_3b

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    goto :goto_3b

    .line 1302
    :catch_6c
    move-exception v0

    goto :goto_30

    .line 1298
    :cond_6e
    instance-of v4, v0, Ljava/lang/Enum;

    if-eqz v4, :cond_3b

    .line 1299
    check-cast v0, Ljava/lang/Enum;

    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/FocusRoutines;->add(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    :try_end_7b
    .catch Ljava/lang/Throwable; {:try_start_52 .. :try_end_7b} :catch_6c

    goto :goto_3b

    .line 1292
    :catch_7c
    move-exception v0

    goto :goto_3b
.end method

.method static write(Ldev/flexy/controlcenter/FocusModes$Mode;Z)V
    .registers 7

    .prologue
    .line 1929
    const/4 v1, 0x0

    .line 1930
    sget-object v0, Ldev/flexy/controlcenter/FocusRoutines;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/FocusRoutines$Item;

    .line 1931
    iget-object v3, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->id:Ljava/lang/String;

    if-eqz v3, :cond_7

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusRoutines$Item;->id:Ljava/lang/String;

    iget-object v4, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 1936
    :goto_21
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v1

    .line 1937
    if-nez v0, :cond_49

    .line 1938
    if-eqz v1, :cond_30

    invoke-static {p0}, Ldev/flexy/controlcenter/FocusRoutines$$Lambda$3;->lambdaFactory$(Ldev/flexy/controlcenter/FocusModes$Mode;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1966
    :cond_30
    :goto_30
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v0

    .line 1967
    if-eqz v0, :cond_48

    .line 1968
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines$$Lambda$5;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x2bc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1969
    invoke-static {}, Ldev/flexy/controlcenter/FocusRoutines$$Lambda$6;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1971
    :cond_48
    return-void

    .line 1946
    :cond_49
    invoke-static {p1}, Ldev/flexy/controlcenter/FocusRoutines;->unlockFirst(Z)Z

    move-result v2

    if-eqz v2, :cond_59

    if-eqz v1, :cond_59

    .line 1952
    invoke-static {v0}, Ldev/flexy/controlcenter/FocusRoutines$$Lambda$4;->lambdaFactory$(Ldev/flexy/controlcenter/FocusRoutines$Item;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_30

    .line 1963
    :cond_59
    invoke-static {v0}, Ldev/flexy/controlcenter/FocusRoutines;->send(Ldev/flexy/controlcenter/FocusRoutines$Item;)V

    goto :goto_30

    :cond_5d
    move-object v0, v1

    goto :goto_21
.end method
