.class final Ldev/flexy/controlcenter/NotifCenter;
.super Landroid/view/View;
.source "NotifCenter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/NotifCenter$Item;,
        Ldev/flexy/controlcenter/NotifCenter$Row;
    }
.end annotation


# static fields
.field private static final AIRPLAY_R:F = 25.17f

.field private static final ART:F = 58.8f

.field private static final ARTIST_BASE:F = 58.98f

.field private static final ART_R:F = 9.6f

.field private static final ART_X:F = 12.87f

.field private static final ART_Y:F = 12.88f

.field private static final AT_ME:[I

.field private static final AT_WIN:[I

.field private static final BAR_H:F = 7.0f

.field private static final BAR_L:F = 54.07f

.field private static final BAR_R:F = 53.77f

.field private static final BAR_Y:F = 86.7f

.field private static final BLUR_MS:F = 150.0f

.field private static final BLUR_PT:F = 9.5f

.field private static final BODY_BASE:F = 46.65f

.field private static final CAP:F = 800.0f

.field private static final CARD_FILL:I = 0x389d9d9d

.field private static final CARD_H:F = 65.27f

.field private static final CARD_R:F = 23.0f

.field private static final CHANGED:Ljava/lang/Runnable;

.field private static final CLOCK_L:F = 18.34f

.field private static final CLOCK_PT:F = 12.5f

.field private static final CLOCK_R:F = 16.05f

.field private static final CLOCK_TAU:F = 112.0f

.field private static final CLOCK_Y:F = 86.2f

.field static final COLUMN:Ljava/lang/String; = "notif_center"

.field private static final CONTENT_TOP:F = 166.62f

.field private static final CONTROLS_Y:F = 126.7f

.field private static final DATE_ALPHA:F = 0.9f

.field private static final DATE_AT:F = 80.0f

.field private static final DATE_GAP:F = 21.75f

.field private static final DATE_PT:F = 23.36f

.field private static final DATE_TAU:F = 50.0f

.field private static final DIM_AT:[F

.field private static final DIM_BY:[F

.field private static final DIM_MS:F = 120.0f

.field private static final DROP:F = 50.0f

.field private static final EASE:Landroid/view/animation/PathInterpolator;

.field private static final EDGE_DARK:F = 0.85f

.field private static final EDGE_IN:F = 0.6f

.field private static final EDGE_LIT:F = 0.75f

.field private static final END:F = 1000.0f

.field private static final FADE:F = 50.0f

.field private static final FADE_SEG:F = 70.0f

.field private static final GLOW_BASE:F = 0.025f

.field private static final GLOW_BOT:F = 0.26f

.field private static final GLOW_BOT_TAU:F = 3.4f

.field private static final GLOW_TOP:F = 0.11f

.field private static final GLOW_TOP_TAU:F = 2.2f

.field private static final GROUP_GAP:F = 30.6f

.field private static final G_CALL:I = 0x1

.field private static final G_LIVE:I = 0x0

.field private static final G_REST:I = 0x4

.field private static final G_TALK:I = 0x3

.field private static final G_TIME:I = 0x2

.field private static final HIDDEN:F = 30.0f

.field private static final ICON:F = 37.4f

.field private static final ICON_X:F = 14.14f

.field private static final ITEM_GAP:F = 7.3f

.field private static final LABEL_BASE:F = 20.75f

.field private static final LABEL_PT:F = 13.0f

.field private static final LINE:F = 17.9f

.field private static final LISTENER:Ljava/lang/String; = "com.android.systemui.statusbar.NotificationListener"

.field private static final MAIN:Landroid/os/Handler;

.field private static final MARGIN_L:F = 13.33f

.field private static final MARGIN_R:F = 13.67f

.field private static final MAX_COLUMN:F = 520.0f

.field private static final MEDIA_FILL:I = 0x36d2d2d2

.field private static final MEDIA_H:F = 156.98f

.field private static final MEDIA_R:F = 24.0f

.field private static final M_IGNORE:I = 0x3

.field private static final M_NONE:I = 0x0

.field private static final M_SCROLL:I = 0x1

.field private static final M_SWIPE:I = 0x2

.field private static final NOTHING:Landroid/graphics/Rect;

.field private static final PILL_SHORT:F = 1.9f

.field private static final PILL_X:F = 2.1f

.field private static final PILL_Y:F = 2.3f

.field private static final R_CARD:I = 0x3

.field private static final R_EMPTY:I = 0x5

.field private static final R_HEADER:I = 0x0

.field private static final R_MEDIA:I = 0x2

.field private static final R_SEG:I = 0x1

.field private static final R_STACK:I = 0x4

.field private static final SAID:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SCALE:F = 0.25f

.field private static final SECONDARY:F = 0.6f

.field private static final SEG_END:F = 47.67f

.field private static final SEG_H:F = 31.3f

.field private static final SEG_TOP:F = 119.0f

.field private static final SEG_X:F = 0.17f

.field private static final SETTINGS:Landroid/net/Uri;

.field private static final SHADE_STATE:I = 0x1

.field private static final SHADE_WINDOW:Ljava/lang/String; = "com.android.systemui.shade.NotificationShadeWindowView"

.field private static final SKIP_DX:F = 73.6f

.field private static final SONG_BASE:F = 37.58f

.field private static final SONG_PT:F = 17.0f

.field private static final SONG_X:F = 80.53f

.field private static final SPRING_W:F = 15.4f

.field private static final SPRING_Z:F = 0.7f

.field private static final STACK_DY:[F

.field private static final STACK_SCALE:[F

.field private static final STACK_VIEW:Ljava/lang/String; = "com.android.systemui.statusbar.notification.stack.NotificationStackScrollLayout"

.field private static final STAGGER:F = 30.0f

.field private static final STARTS:[F

.field private static final STAR_X:F = 29.17f

.field private static final TEXT_PT:F = 14.3f

.field private static final TEXT_X:F = 61.9f

.field private static final TIME_BASE:F = 94.0f

.field private static final TIME_INK_X:F = 16.05f

.field private static final TIME_PT:F = 35.06f

.field private static final TITLE_BASE:F = 29.5f

.field private static final TRACK_FILL:F = 0.27f

.field private static final TYPE_STATUS_BAR:I = 0x7d0

.field private static final VALUES:Landroid/net/Uri;

.field private static final WAVE:[F

.field private static final WAVE_RIGHT:F = 24.69f

.field private static final WAVE_Y:F = 26.74f

.field private static final WHEN_RIGHT:F = 15.4f

.field private static final X_CX:F = 17.37f

.field private static final X_FILL:F = 0.5f

.field private static final X_INK:F = 11.45f

.field private static final X_RADIUS:F = 17.0f

.field private static final X_STROKE:F = 1.38f

.field private static enabled:Z

.field private static header:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static hooked:Z

.field private static host:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/ViewGroup;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile listener:Landroid/service/notification/NotificationListenerService;

.field private static loggedShow:Z

.field private static observing:Z

.field private static owning:Z

.field private static registered:Z

.field private static self:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ldev/flexy/controlcenter/NotifCenter;",
            ">;"
        }
    .end annotation
.end field

.field private static stack:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static tab:I

.field private static worker:Landroid/os/Handler;

.field private static workerThread:Landroid/os/HandlerThread;


# instance fields
.field private artFor:Landroid/graphics/Bitmap;

.field private artShader:Landroid/graphics/BitmapShader;

.field private artSize:F

.field private final artist:Landroid/text/TextPaint;

.field private bdAt:J

.field private bdFull:Landroid/graphics/Bitmap;

.field private bdMid:Landroid/graphics/Bitmap;

.field private bdSharp:Landroid/graphics/Bitmap;

.field private final bmp:Landroid/graphics/Paint;

.field private final body:Landroid/text/TextPaint;

.field private final bounds:Landroid/graphics/Rect;

.field private final clip:Landroid/graphics/Path;

.field private clockBase:F

.field private clockFound:Z

.field private clockInkLeft:F

.field private final clockP:Landroid/text/TextPaint;

.field private clockSize:F

.field private cw:F

.field private final dark:Landroid/graphics/Paint;

.field private dateDigits:F

.field private dateInkL:F

.field private final dateP:Landroid/text/TextPaint;

.field private dateText:Ljava/lang/String;

.field private final dimAt:Landroid/graphics/Matrix;

.field private dimFor:I

.field private dimShader:Landroid/graphics/LinearGradient;

.field private downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

.field private downX:F

.field private downY:F

.field private dragKey:Ljava/lang/String;

.field private final fill:Landroid/graphics/Paint;

.field private final flingMin:F

.field private fontsFor:F

.field private gen:I

.field private final glows:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Landroid/graphics/LinearGradient;",
            ">;"
        }
    .end annotation
.end field

.field private final gone:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final icons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/NotifCenter$Item;",
            ">;"
        }
    .end annotation
.end field

.field private final labelP:Landroid/text/TextPaint;

.field private laidOut:Z

.field private lastFrame:J

.field private lastStep:J

.field private lastY:F

.field private left:F

.field private final line:Landroid/graphics/Paint;

.field private lineExtra:F

.field private final lit:Landroid/graphics/Paint;

.field private final litShaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Landroid/graphics/LinearGradient;",
            ">;"
        }
    .end annotation
.end field

.field private final loc:[I

.field private final matrix:Landroid/graphics/Matrix;

.field private maxScroll:F

.field private mode:I

.field private final moving:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation
.end field

.field private passOn:Z

.field private final path:Landroid/graphics/Path;

.field private progress:F

.field private final rect:Landroid/graphics/RectF;

.field private right:F

.field private final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/NotifCenter$Row;",
            ">;"
        }
    .end annotation
.end field

.field private screenH:I

.field private screenW:I

.field private screenX:I

.field private screenY:I

.field private scrollY:F

.field private final scroller:Landroid/widget/OverScroller;

.field private shown:Z

.field private final slop:F

.field private final small:Landroid/text/TextPaint;

.field private final song:Landroid/text/TextPaint;

.field private final sq:Landroid/graphics/Path;

.field private final sqPart:Landroid/graphics/Path;

.field private final sqRect:Landroid/graphics/RectF;

.field private stackOpen:Z

.field private final stackedAt:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private stale:Z

.field private statusBar:F

.field private final swipe:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private t:F

.field private tabAnim:Landroid/animation/ValueAnimator;

.field private tabPos:F

.field private textAt:J

.field private final tick:Ljava/lang/Runnable;

.field private timeDigits:F

.field private timeInkL:F

.field private timeInkW:F

.field private final timeP:Landroid/text/TextPaint;

.field private timeText:Ljava/lang/String;

.field private final title:Landroid/text/TextPaint;

.field private u:F

.field private velocity:Landroid/view/VelocityTracker;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 93
    const-string v0, "content://dev.flexy.controlcenter.settings"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->SETTINGS:Landroid/net/Uri;

    .line 94
    nop

    .line 95
    const-string v0, "content://dev.flexy.controlcenter.settings/haptic"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->VALUES:Landroid/net/Uri;

    .line 97
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    .line 98
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->NOTHING:Landroid/graphics/Rect;

    .line 99
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e4ccccd    # 0.2f

    invoke-direct {v0, v3, v1, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->EASE:Landroid/view/animation/PathInterpolator;

    .line 166
    const/4 v0, 0x3

    new-array v1, v0, [F

    fill-array-data v1, :array_98

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    .line 167
    new-array v0, v0, [F

    fill-array-data v0, :array_a2

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->STACK_SCALE:[F

    .line 182
    const/4 v0, 0x6

    new-array v0, v0, [F

    fill-array-data v0, :array_ac

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->WAVE:[F

    .line 216
    const/16 v0, 0x9

    new-array v1, v0, [F

    fill-array-data v1, :array_bc

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->DIM_AT:[F

    .line 217
    new-array v0, v0, [F

    fill-array-data v0, :array_d2

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->DIM_BY:[F

    .line 236
    const/4 v0, 0x7

    new-array v0, v0, [F

    fill-array-data v0, :array_e8

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->STARTS:[F

    .line 246
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    .line 247
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->host:Ljava/lang/ref/WeakReference;

    .line 248
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    .line 249
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->header:Ljava/lang/ref/WeakReference;

    .line 250
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->enabled:Z

    .line 255
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->SAID:Ljava/util/Set;

    .line 259
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$1;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$1;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->CHANGED:Ljava/lang/Runnable;

    .line 521
    const/4 v0, 0x2

    new-array v1, v0, [I

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->AT_WIN:[I

    .line 522
    new-array v0, v0, [I

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    return-void

    nop

    :array_98
    .array-data 4
        0x420151ec    # 32.33f
        0x42767ae1    # 61.62f
        0x42895c29    # 68.68f
    .end array-data

    :array_a2
    .array-data 4
        0x3f733333    # 0.95f
        0x3f666666    # 0.9f
        0x3f59999a    # 0.85f
    .end array-data

    :array_ac
    .array-data 4
        0x40a00000    # 5.0f
        0x41500000    # 13.0f
        0x41a80000    # 21.0f
        0x412b3333    # 10.7f
        0x41880000    # 17.0f
        0x40e00000    # 7.0f
    .end array-data

    :array_bc
    .array-data 4
        0x0
        0x3dcccccd    # 0.1f
        0x3e4ccccd    # 0.2f
        0x3e99999a    # 0.3f
        0x3ecccccd    # 0.4f
        0x3f000000    # 0.5f
        0x3f19999a    # 0.6f
        0x3f3ae148    # 0.73f
        0x3f800000    # 1.0f
    .end array-data

    :array_d2
    .array-data 4
        0x3d958106    # 0.073f
        0x3e0b4396    # 0.136f
        0x3e418937    # 0.189f
        0x3e6e978d    # 0.233f
        0x3e89ba5e    # 0.269f
        0x3e970a3d    # 0.295f
        0x3ea04189    # 0.313f
        0x3ea45a1d    # 0.321f
        0x3ea45a1d    # 0.321f
    .end array-data

    :array_e8
    .array-data 4
        0x42340000    # 45.0f
        0x42920000    # 73.0f
        0x42d60000    # 107.0f
        0x430c0000    # 140.0f
        0x432d0000    # 173.0f
        0x433e0000    # 190.0f
        0x435c0000    # 220.0f
    .end array-data
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 408
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 301
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    .line 302
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    .line 303
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    .line 304
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    .line 305
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    .line 307
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    .line 309
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    .line 311
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    .line 319
    const/high16 v1, 0x40300000    # 2.75f

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    .line 324
    const/4 v1, 0x2

    new-array v2, v1, [I

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->loc:[I

    .line 349
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->dimAt:Landroid/graphics/Matrix;

    .line 364
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    .line 365
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    .line 366
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    .line 367
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    .line 368
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    .line 369
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    .line 370
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    .line 371
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    .line 372
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    .line 373
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    .line 374
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    .line 375
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    .line 376
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    .line 377
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    .line 378
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    .line 379
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    .line 380
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    .line 381
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    .line 382
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;

    .line 383
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    .line 384
    const-string v0, ""

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    .line 385
    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    .line 392
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsFor:F

    .line 398
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$2;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/NotifCenter$2;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    .line 1697
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->glows:Ljava/util/HashMap;

    .line 1699
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sq:Landroid/graphics/Path;

    .line 1700
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sqPart:Landroid/graphics/Path;

    .line 1701
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    .line 409
    new-instance v0, Landroid/widget/OverScroller;

    invoke-direct {v0, p1}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    .line 410
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 411
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    .line 412
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->flingMin:F

    .line 413
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setVisibility(I)V

    .line 414
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setWillNotDraw(Z)V

    .line 415
    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->setImportantForAccessibility(I)V

    .line 416
    sget p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 417
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 418
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 419
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 420
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 421
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->registerSymbols()V

    .line 422
    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 91
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$100(Ldev/flexy/controlcenter/NotifCenter;)Z
    .registers 1

    .line 91
    iget-boolean p0, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    return p0
.end method

.method static synthetic access$1000()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 91
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$1100()V
    .registers 0

    .line 91
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->guard()V

    return-void
.end method

.method static synthetic access$1200(Landroid/content/Context;)V
    .registers 1

    .line 91
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->readSetting(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1300(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .registers 3

    .line 91
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->software(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(Landroid/graphics/Bitmap;)Z
    .registers 1

    .line 91
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->black(Landroid/graphics/Bitmap;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1500(Ldev/flexy/controlcenter/NotifCenter;)I
    .registers 1

    .line 91
    iget p0, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    return p0
.end method

.method static synthetic access$1602(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .line 91
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$1702(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .line 91
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$1802(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .line 91
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$1902(Ldev/flexy/controlcenter/NotifCenter;J)J
    .registers 3

    .line 91
    iput-wide p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdAt:J

    return-wide p1
.end method

.method static synthetic access$200(Ldev/flexy/controlcenter/NotifCenter;)V
    .registers 1

    .line 91
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->reload()V

    return-void
.end method

.method static synthetic access$2000(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;
    .registers 1

    .line 91
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2100(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Set;
    .registers 1

    .line 91
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$2202(Ldev/flexy/controlcenter/NotifCenter;Z)Z
    .registers 2

    .line 91
    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    return p1
.end method

.method static synthetic access$2300(Ljava/lang/String;)V
    .registers 1

    .line 91
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2402(Ldev/flexy/controlcenter/NotifCenter;F)F
    .registers 2

    .line 91
    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    return p1
.end method

.method static synthetic access$302(Ldev/flexy/controlcenter/NotifCenter;Z)Z
    .registers 2

    .line 91
    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    return p1
.end method

.method static synthetic access$400()Landroid/os/Handler;
    .registers 1

    .line 91
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$502(Landroid/service/notification/NotificationListenerService;)Landroid/service/notification/NotificationListenerService;
    .registers 1

    .line 91
    sput-object p0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    return-object p0
.end method

.method static synthetic access$600()V
    .registers 0

    .line 91
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->changed()V

    return-void
.end method

.method static synthetic access$700(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 91
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->route(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$802(Z)Z
    .registers 1

    .line 91
    sput-boolean p0, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    return p0
.end method

.method static synthetic access$900(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 2

    .line 91
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F
    .registers 8

    .line 1234
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$Row;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$Row;-><init>()V

    .line 1235
    iput p1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    .line 1236
    iput-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    .line 1237
    iput p3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    .line 1238
    iput p4, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 1239
    iput p5, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    .line 1240
    iput-object p6, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 1241
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1242
    add-float/2addr p4, p5

    return p4
.end method

.method private addSquircle(Landroid/graphics/Path;FFFFF)V
    .registers 8

    .line 1710
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1711
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->sqPart:Landroid/graphics/Path;

    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    invoke-static {p2, p3, p6}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    .line 1712
    return-void
.end method

.method private static argb(FIII)I
    .registers 5

    .line 1953
    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/16 v0, 0xff

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 1954
    shl-int/lit8 p0, p0, 0x18

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    shl-int/lit8 p1, p2, 0x8

    or-int/2addr p0, p1

    or-int/2addr p0, p3

    return p0
.end method

.method static attach(Landroid/view/ViewGroup;)V
    .registers 4

    .line 586
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 587
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eq v1, v2, :cond_24

    .line 588
    :cond_14
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;-><init>(Landroid/content/Context;)V

    .line 589
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    .line 591
    :cond_24
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eq v1, p0, :cond_53

    .line 592
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3b

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 593
    :cond_3b
    new-instance v1, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 594
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->constrain(Landroid/view/View;)V

    .line 595
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$6;

    invoke-direct {v1}, Ldev/flexy/controlcenter/NotifCenter$6;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 604
    :cond_53
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->host:Ljava/lang/ref/WeakReference;

    .line 605
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->observe(Landroid/content/Context;)V

    .line 606
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->update()V
    :try_end_64
    .catchall {:try_start_0 .. :try_end_64} :catchall_65

    .line 609
    goto :goto_6b

    .line 607
    :catchall_65
    move-exception p0

    .line 608
    const-string v0, "notification center: attach"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 610
    :goto_6b
    return-void
.end method

.method private static black(Landroid/graphics/Bitmap;)Z
    .registers 9

    .line 950
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 951
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 952
    const/4 v2, 0x1

    move v3, v2

    :goto_a
    const/16 v4, 0x8

    if-ge v3, v4, :cond_2b

    .line 953
    move v5, v2

    :goto_f
    if-ge v5, v4, :cond_28

    .line 954
    add-int/lit8 v6, v0, -0x1

    mul-int/2addr v6, v5

    div-int/2addr v6, v4

    add-int/lit8 v7, v1, -0x1

    mul-int/2addr v7, v3

    div-int/2addr v7, v4

    invoke-virtual {p0, v6, v7}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v6

    .line 955
    const v7, 0xf0f0f0

    and-int/2addr v6, v7

    if-eqz v6, :cond_25

    const/4 p0, 0x0

    return p0

    .line 953
    :cond_25
    add-int/lit8 v5, v5, 0x1

    goto :goto_f

    .line 952
    :cond_28
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 958
    :cond_2b
    return v2
.end method

.method private static cancel(Ljava/lang/String;)V
    .registers 2

    .line 2118
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    .line 2119
    if-nez v0, :cond_5

    return-void

    .line 2121
    :cond_5
    :try_start_5
    invoke-virtual {v0, p0}, Landroid/service/notification/NotificationListenerService;->cancelNotification(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 2124
    goto :goto_f

    .line 2122
    :catchall_9
    move-exception p0

    .line 2123
    const-string v0, "notification center: dismiss"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2125
    :goto_f
    return-void
.end method

.method private capture()V
    .registers 10

    .line 887
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    add-int/lit8 v7, v0, 0x1

    iput v7, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    .line 888
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;

    .line 889
    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;

    .line 890
    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    .line 891
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 892
    if-eqz v0, :cond_5c

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    if-lez v1, :cond_5c

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    if-gtz v1, :cond_1c

    goto :goto_5c

    .line 893
    :cond_1c
    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v3

    .line 894
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    int-to-float v0, v0

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v2, 0x2

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 895
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    int-to-float v0, v0

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 896
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x41180000    # 9.5f

    mul-float/2addr v0, v2

    const v2, 0x43c48000    # 393.0f

    div-float/2addr v0, v2

    mul-float v6, v0, v1

    .line 897
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->worker()Landroid/os/Handler;

    move-result-object v0

    new-instance v8, Ldev/flexy/controlcenter/NotifCenter$8;

    move-object v1, v8

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter$8;-><init>(Ldev/flexy/controlcenter/NotifCenter;IIIFI)V

    invoke-virtual {v0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 930
    return-void

    .line 892
    :cond_5c
    :goto_5c
    return-void
.end method

.method private static changed()V
    .registers 4

    .line 579
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->CHANGED:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 580
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->CHANGED:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 581
    return-void
.end method

.method private static clamp(F)F
    .registers 3

    .line 1499
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_7

    :goto_5
    move p0, v0

    goto :goto_e

    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_e

    goto :goto_5

    :cond_e
    :goto_e
    return p0
.end method

.method private clearAll()V
    .registers 7

    .line 2188
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    .line 2189
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2190
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_34

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 2191
    iget-boolean v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v4, :cond_33

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v5, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_33

    .line 2192
    iget-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2193
    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v3, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2195
    :cond_33
    goto :goto_d

    .line 2196
    :cond_34
    const/4 v2, 0x0

    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 2197
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 2198
    if-eqz v0, :cond_56

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_43

    goto :goto_56

    .line 2200
    :cond_43
    :try_start_43
    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/service/notification/NotificationListenerService;->cancelNotifications([Ljava/lang/String;)V
    :try_end_4e
    .catchall {:try_start_43 .. :try_end_4e} :catchall_4f

    .line 2203
    goto :goto_55

    .line 2201
    :catchall_4f
    move-exception v0

    .line 2202
    const-string v1, "notification center: clear all"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2204
    :goto_55
    return-void

    .line 2198
    :cond_56
    :goto_56
    return-void
.end method

.method private static clipped(Landroid/view/View;Z)V
    .registers 3

    .line 698
    if-nez p0, :cond_3

    return-void

    .line 699
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 700
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    .line 701
    :goto_12
    if-eqz p1, :cond_1c

    if-nez v0, :cond_1c

    .line 702
    sget-object p1, Ldev/flexy/controlcenter/NotifCenter;->NOTHING:Landroid/graphics/Rect;

    invoke-virtual {p0, p1}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    goto :goto_24

    .line 703
    :cond_1c
    if-nez p1, :cond_24

    if-eqz v0, :cond_24

    .line 704
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 706
    :cond_24
    :goto_24
    return-void
.end method

.method private static clock(J)Ljava/lang/String;
    .registers 7

    .line 1943
    const-wide/16 v0, 0x3e8

    div-long/2addr p0, v0

    .line 1944
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v1, 0x3c

    div-long v3, p0, v1

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    rem-long/2addr p0, v1

    const-wide/16 v1, 0xa

    cmp-long v1, p0, v1

    if-gez v1, :cond_20

    const-string v1, "0"

    goto :goto_22

    :cond_20
    const-string v1, ""

    :goto_22
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static constrain(Landroid/view/View;)V
    .registers 9

    .line 613
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 614
    if-eqz v0, :cond_48

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ConstraintLayout$LayoutParams"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_17

    goto :goto_48

    .line 617
    :cond_17
    nop

    .line 618
    const-string v6, "startToStart"

    const-string v7, "endToEnd"

    const-string v2, "leftToLeft"

    const-string v3, "topToTop"

    const-string v4, "rightToRight"

    const-string v5, "bottomToBottom"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_2b
    const/4 v5, 0x6

    if-ge v3, v5, :cond_42

    aget-object v5, v1, v3

    .line 621
    :try_start_30
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_3b
    .catchall {:try_start_30 .. :try_end_3b} :catchall_3e

    .line 622
    add-int/lit8 v4, v4, 0x1

    .line 625
    goto :goto_3f

    .line 623
    :catchall_3e
    move-exception v5

    .line 618
    :goto_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    .line 627
    :cond_42
    if-lez v4, :cond_47

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 628
    :cond_47
    return-void

    .line 615
    :cond_48
    :goto_48
    return-void
.end method

.method private drawBackdrop(Landroid/graphics/Canvas;FJ)V
    .registers 28

    .line 962
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    iget-object v8, v0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    .line 963
    iget-object v9, v0, Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;

    .line 964
    iget-object v10, v0, Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;

    .line 965
    if-eqz v8, :cond_145

    if-eqz v9, :cond_145

    if-nez v10, :cond_12

    goto/16 :goto_145

    .line 966
    :cond_12
    iget-wide v1, v0, Ldev/flexy/controlcenter/NotifCenter;->bdAt:J

    sub-long v1, p3, v1

    long-to-float v1, v1

    const/high16 v2, 0x42b40000    # 90.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v11

    .line 967
    const/high16 v1, 0x43160000    # 150.0f

    div-float v1, p2, v1

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->smooth(F)F

    move-result v12

    .line 968
    const/high16 v1, 0x42f00000    # 120.0f

    div-float v1, p2, v1

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v1, v2, v1

    .line 969
    mul-float/2addr v1, v1

    sub-float v13, v2, v1

    .line 970
    cmpg-float v1, v11, v2

    const/high16 v14, 0x437f0000    # 255.0f

    if-gez v1, :cond_54

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v1

    int-to-float v5, v1

    mul-float v1, v11, v14

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayerAlpha(FFFFI)I

    move-result v1

    goto :goto_58

    .line 971
    :cond_54
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 972
    :goto_58
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    neg-int v2, v2

    int-to-float v2, v2

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    neg-int v3, v3

    int-to-float v3, v3

    invoke-virtual {v7, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 973
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    int-to-float v2, v2

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    int-to-float v3, v3

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-virtual {v7, v2, v3}, Landroid/graphics/Canvas;->scale(FF)V

    .line 974
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 975
    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v4, v12, v2

    const/high16 v5, 0x40000000    # 2.0f

    const/4 v6, 0x0

    if-gez v4, :cond_a3

    .line 976
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {v7, v10, v6, v6, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 977
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    mul-float v4, v12, v14

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 978
    cmpl-float v2, v12, v6

    if-lez v2, :cond_b9

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v6, v6, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_b9

    .line 980
    :cond_a3
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v6, v6, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 981
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    sub-float/2addr v12, v2

    mul-float/2addr v12, v14

    mul-float/2addr v12, v5

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 982
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v6, v6, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 984
    :cond_b9
    :goto_b9
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 985
    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 986
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dimShader:Landroid/graphics/LinearGradient;

    if-eqz v1, :cond_cb

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dimFor:I

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    if-eq v1, v2, :cond_fe

    .line 987
    :cond_cb
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->DIM_BY:[F

    array-length v1, v1

    new-array v2, v1, [I

    .line 988
    const/4 v3, 0x0

    move v4, v3

    :goto_d2
    if-ge v4, v1, :cond_e1

    sget-object v5, Ldev/flexy/controlcenter/NotifCenter;->DIM_BY:[F

    aget v5, v5, v4

    invoke-static {v5, v3, v3, v3}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v5

    aput v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_d2

    .line 989
    :cond_e1
    new-instance v1, Landroid/graphics/LinearGradient;

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    int-to-float v3, v3

    sget-object v21, Ldev/flexy/controlcenter/NotifCenter;->DIM_AT:[F

    sget-object v22, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object v15, v1

    move/from16 v19, v3

    move-object/from16 v20, v2

    invoke-direct/range {v15 .. v22}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dimShader:Landroid/graphics/LinearGradient;

    .line 991
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dimFor:I

    .line 993
    :cond_fe
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dimAt:Landroid/graphics/Matrix;

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    neg-int v2, v2

    int-to-float v2, v2

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    neg-int v3, v3

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 994
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dimShader:Landroid/graphics/LinearGradient;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->dimAt:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 995
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->dimShader:Landroid/graphics/LinearGradient;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 996
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 997
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    mul-float/2addr v13, v14

    mul-float/2addr v13, v11

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 998
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v1

    int-to-float v5, v1

    iget-object v6, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 999
    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1000
    return-void

    .line 965
    :cond_145
    :goto_145
    return-void
.end method

.method private drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V
    .registers 16

    .line 1766
    iget v0, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    .line 1767
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    add-float/2addr p5, p3

    add-float v2, p4, v0

    invoke-virtual {v1, p3, p4, p5, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1768
    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const/high16 v1, 0x41b80000    # 23.0f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v6, v2, v1

    const v8, 0x389d9d9d

    move-object v3, p0

    move-object v4, p1

    move v7, p6

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/NotifCenter;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFI)V

    .line 1769
    const v1, 0x4215999a    # 37.4f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    .line 1770
    sub-float/2addr v0, v2

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr v0, p4

    const/high16 v1, 0x3f000000    # 0.5f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v1

    add-float/2addr v0, v3

    .line 1771
    iget-object v1, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_5f

    .line 1772
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v4, 0x41623d71    # 14.14f

    mul-float/2addr v3, v4

    add-float/2addr v3, p3

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    add-float/2addr v5, p3

    add-float/2addr v5, v2

    add-float/2addr v2, v0

    invoke-virtual {v1, v3, v0, v5, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1773
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr v1, p6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1774
    iget-object v0, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1775
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1777
    :cond_5f
    const v0, 0x4277999a    # 61.9f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float/2addr p3, v1

    .line 1778
    const/high16 v0, 0x41ec0000    # 29.5f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float/2addr v1, p4

    .line 1779
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-static {p6}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 1780
    iget-object v0, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->titleShown:Ljava/lang/String;

    if-eqz v0, :cond_7c

    iget-object v0, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->titleShown:Ljava/lang/String;

    goto :goto_7e

    :cond_7c
    const-string v0, ""

    :goto_7e
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, p3, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1781
    iget-wide v2, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->when:J

    invoke-direct {p0, v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->when(J)Ljava/lang/String;

    move-result-object v0

    .line 1782
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr v3, p6

    invoke-static {v3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 1783
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const/4 v5, 0x0

    invoke-virtual {v2, v0, v5, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1784
    const v2, 0x41766666    # 15.4f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    sub-float/2addr p5, v3

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    sub-float/2addr p5, v2

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, p5, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1785
    iget-object p5, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    if-eqz p5, :cond_df

    .line 1786
    iget-object p5, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    invoke-static {p6}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result p6

    invoke-virtual {p5, p6}, Landroid/text/TextPaint;->setColor(I)V

    .line 1787
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result p5

    .line 1788
    const p6, 0x423a999a    # 46.65f

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, p6

    add-float/2addr p4, v0

    iget-object p6, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    invoke-virtual {p6, v5}, Landroid/text/StaticLayout;->getLineBaseline(I)I

    move-result p6

    int-to-float p6, p6

    sub-float/2addr p4, p6

    invoke-virtual {p1, p3, p4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1789
    iget-object p2, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    invoke-virtual {p2, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 1790
    invoke-virtual {p1, p5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1792
    :cond_df
    return-void
.end method

.method private drawEmpty(Landroid/graphics/Canvas;FF)V
    .registers 7

    .line 1644
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr p3, v1

    invoke-static {p3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/text/TextPaint;->setColor(I)V

    .line 1645
    const-string p3, "\u041d\u0435\u0442 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0439"

    const-string v0, "No Notifications"

    invoke-static {p3, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 1646
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    invoke-virtual {v2, p3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    div-float/2addr v2, v1

    sub-float/2addr v0, v2

    const/high16 v1, 0x41c00000    # 24.0f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float/2addr p2, v2

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    invoke-virtual {p1, p3, v0, p2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1647
    return-void
.end method

.method private drawHeader(Landroid/graphics/Canvas;F)V
    .registers 15

    .line 1509
    neg-float v0, p2

    const/high16 v1, 0x42e00000    # 112.0f

    div-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v0, v1, v0

    .line 1510
    const/high16 v2, 0x447a0000    # 1000.0f

    cmpl-float v2, p2, v2

    if-ltz v2, :cond_15

    move v0, v1

    .line 1511
    :cond_15
    const v3, 0x420c3d71    # 35.06f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    .line 1512
    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v5, 0x41806666    # 16.05f

    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v5

    add-float/2addr v3, v6

    .line 1513
    const/high16 v5, 0x42bc0000    # 94.0f

    invoke-direct {p0, v5}, Ldev/flexy/controlcenter/NotifCenter;->sy(F)F

    move-result v5

    .line 1517
    iget-boolean v6, p0, Ldev/flexy/controlcenter/NotifCenter;->clockFound:Z

    const/high16 v7, 0x40000000    # 2.0f

    if-eqz v6, :cond_37

    .line 1518
    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->clockSize:F

    .line 1519
    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->clockInkLeft:F

    .line 1520
    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->clockBase:F

    goto :goto_62

    .line 1522
    :cond_37
    const v6, 0x4174cccd    # 15.3f

    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v8

    .line 1523
    const/high16 v8, 0x41880000    # 17.0f

    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v9, v8

    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    int-to-float v8, v8

    sub-float v8, v9, v8

    .line 1524
    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    const/4 v10, 0x0

    cmpl-float v9, v9, v10

    if-lez v9, :cond_52

    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    div-float/2addr v9, v7

    goto :goto_57

    :cond_52
    const/high16 v9, 0x41700000    # 15.0f

    iget v10, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v9, v10

    :goto_57
    const v10, 0x40accccd    # 5.4f

    iget v11, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v11, v10

    add-float/2addr v9, v11

    iget v10, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    int-to-float v10, v10

    sub-float/2addr v9, v10

    .line 1526
    :goto_62
    sub-float v10, v4, v6

    mul-float/2addr v10, v0

    add-float/2addr v6, v10

    .line 1527
    div-float v10, v6, v4

    .line 1528
    sub-float/2addr v3, v8

    mul-float/2addr v3, v0

    add-float/2addr v8, v3

    .line 1529
    sub-float/2addr v5, v9

    mul-float/2addr v5, v0

    add-float/2addr v9, v5

    .line 1530
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    invoke-virtual {v0, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1531
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    const/high16 v3, 0x42480000    # 50.0f

    div-float v5, p2, v3

    invoke-static {v5}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v5

    invoke-static {v5}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 1532
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->timeInkL:F

    mul-float/2addr v5, v10

    sub-float v5, v8, v5

    iget-object v6, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, v5, v9, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1533
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1534
    const/high16 v0, 0x42a00000    # 80.0f

    cmpg-float v4, p2, v0

    if-gtz v4, :cond_9c

    return-void

    .line 1535
    :cond_9c
    if-ltz v2, :cond_9f

    goto :goto_a9

    :cond_9f
    sub-float/2addr p2, v0

    neg-float p2, p2

    div-float/2addr p2, v3

    float-to-double v2, p2

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    double-to-float p2, v2

    sub-float/2addr v1, p2

    :goto_a9
    const p2, 0x3f666666    # 0.9f

    mul-float/2addr v1, p2

    .line 1536
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeInkW:F

    mul-float/2addr p2, v10

    add-float/2addr v8, p2

    const/high16 p2, 0x41ae0000    # 21.75f

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, p2

    add-float/2addr v8, v0

    .line 1537
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeDigits:F

    mul-float/2addr p2, v10

    div-float/2addr p2, v7

    sub-float/2addr v9, p2

    .line 1538
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 1539
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateInkL:F

    sub-float/2addr v8, v0

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateDigits:F

    div-float/2addr v0, v7

    add-float/2addr v9, v0

    const v0, 0x3e99999a    # 0.3f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float/2addr v9, v1

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    invoke-virtual {p1, p2, v8, v9, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1540
    return-void
.end method

.method private drawMedia(Landroid/graphics/Canvas;FFJ)V
    .registers 36

    .line 1826
    move-object/from16 v7, p0

    move-object/from16 v15, p1

    move/from16 v14, p2

    move/from16 v13, p3

    iget v12, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    .line 1827
    iget v11, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    .line 1828
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    add-float v10, v12, v11

    const v1, 0x431cfae1    # 156.98f

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float v1, v14, v2

    invoke-virtual {v0, v12, v14, v10, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1829
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const/high16 v0, 0x41c00000    # 24.0f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v3, v1, v0

    const v5, 0x36d2d2d2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFI)V

    .line 1830
    invoke-static {}, Ldev/flexy/controlcenter/Media;->art()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1831
    const v1, 0x426b3333    # 58.8f

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    .line 1832
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v4, 0x414deb85    # 12.87f

    mul-float/2addr v3, v4

    add-float/2addr v3, v12

    iget v5, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v6, 0x414e147b    # 12.88f

    mul-float/2addr v5, v6

    add-float/2addr v5, v14

    iget v8, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v8, v4

    add-float/2addr v8, v12

    add-float/2addr v8, v2

    iget v4, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v6

    add-float/2addr v4, v14

    add-float/2addr v4, v2

    invoke-virtual {v1, v3, v5, v8, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1833
    const/high16 v16, 0x41d00000    # 26.0f

    const/high16 v17, 0x41b00000    # 22.0f

    const v1, 0x4119999a    # 9.6f

    const/4 v6, 0x0

    const/high16 v18, 0x40000000    # 2.0f

    if-eqz v0, :cond_f9

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_f9

    .line 1834
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->artFor:Landroid/graphics/Bitmap;

    if-ne v0, v3, :cond_70

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->artShader:Landroid/graphics/BitmapShader;

    if-nez v3, :cond_7d

    .line 1835
    :cond_70
    iput-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->artFor:Landroid/graphics/Bitmap;

    .line 1836
    new-instance v3, Landroid/graphics/BitmapShader;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, v0, v4, v5}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->artShader:Landroid/graphics/BitmapShader;

    .line 1838
    :cond_7d
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float v3, v2, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v2, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 1839
    iget-object v4, v7, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v3, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 1840
    iget-object v4, v7, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    iget-object v5, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v3

    sub-float v8, v2, v8

    div-float v8, v8, v18

    add-float/2addr v5, v8

    iget-object v8, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    .line 1841
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v3

    sub-float/2addr v2, v0

    div-float v2, v2, v18

    add-float/2addr v8, v2

    .line 1840
    invoke-virtual {v4, v5, v8}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1842
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->artShader:Landroid/graphics/BitmapShader;

    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v2}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 1843
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->artShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1844
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-static {v13, v2, v2, v2}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1845
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v3, v0, Landroid/graphics/RectF;->top:F

    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v4, v0, Landroid/graphics/RectF;->right:F

    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v5, v0, Landroid/graphics/RectF;->bottom:F

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v8, v0, v1

    move-object/from16 v0, p0

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v8

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v15, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1846
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1847
    goto :goto_152

    .line 1848
    :cond_f9
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1849
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v2, 0x3e3851ec    # 0.18f

    mul-float/2addr v2, v13

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1850
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v3, v0, Landroid/graphics/RectF;->top:F

    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v4, v0, Landroid/graphics/RectF;->right:F

    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v5, v0, Landroid/graphics/RectF;->bottom:F

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v6, v0, v1

    move-object/from16 v0, p0

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v15, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1851
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v0, v17

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v0, v16

    const v0, 0x3f333333    # 0.7f

    mul-float/2addr v0, v13

    .line 1852
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v6

    .line 1851
    const-string v1, "music.note"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 1854
    :goto_152
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v1, 0x42a10f5c    # 80.53f

    mul-float/2addr v0, v1

    add-float/2addr v0, v12

    .line 1855
    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v1, v11, v2

    const/high16 v2, 0x42480000    # 50.0f

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    sub-float/2addr v1, v3

    .line 1856
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    invoke-static/range {p3 .. p3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 1857
    invoke-static {}, Ldev/flexy/controlcenter/Media;->title()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    invoke-static {v2, v3, v1}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object v2

    .line 1858
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v5, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const/4 v9, 0x0

    invoke-virtual {v3, v2, v9, v4, v5}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1859
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    sub-float v3, v0, v3

    const v4, 0x421651ec    # 37.58f

    iget v5, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    add-float v4, v14, v5

    iget-object v5, v7, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    invoke-virtual {v15, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1860
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    const v3, 0x3f1eb852    # 0.62f

    mul-float v19, v13, v3

    invoke-static/range {v19 .. v19}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 1861
    invoke-static {}, Ldev/flexy/controlcenter/Media;->artist()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    invoke-static {v2, v3, v1}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object v1

    .line 1862
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2, v1, v9, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1863
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    sub-float/2addr v0, v2

    const v2, 0x426beb85    # 58.98f

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float v2, v14, v3

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    invoke-virtual {v15, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1864
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result v0

    if-eqz v0, :cond_1ee

    const v0, 0x41c5851f    # 24.69f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    sub-float v2, v10, v1

    const v0, 0x41d5eb85    # 26.74f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float v3, v14, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p3

    move-wide/from16 v5, p4

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->wave(Landroid/graphics/Canvas;FFFJ)V

    .line 1865
    :cond_1ee
    invoke-static {}, Ldev/flexy/controlcenter/Media;->duration()J

    move-result-wide v0

    .line 1866
    invoke-static {}, Ldev/flexy/controlcenter/Media;->position()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 1867
    const v6, 0x425847ae    # 54.07f

    iget v8, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v8, v6

    add-float v6, v12, v8

    .line 1868
    const v8, 0x4257147b    # 53.77f

    iget v9, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v9, v8

    sub-float v21, v10, v9

    .line 1869
    const v8, 0x42ad6666    # 86.7f

    iget v9, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v9, v8

    add-float v22, v14, v9

    .line 1870
    const/high16 v8, 0x40e00000    # 7.0f

    iget v9, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v23, v9, v8

    .line 1871
    iget-object v8, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v9, 0x3e800000    # 0.25f

    mul-float/2addr v9, v13

    invoke-static {v9}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 1872
    div-float v24, v23, v18

    sub-float v25, v22, v24

    add-float v26, v22, v24

    iget-object v9, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    move-object/from16 v20, v9

    move v9, v6

    move/from16 v27, v10

    move/from16 v10, v25

    move/from16 v28, v11

    move/from16 v11, v21

    move/from16 v29, v12

    move/from16 v12, v26

    move/from16 v13, v24

    move/from16 v14, v24

    move-object/from16 v15, v20

    invoke-virtual/range {v8 .. v15}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 1873
    cmp-long v4, v0, v4

    if-lez v4, :cond_28d

    .line 1874
    sub-float v5, v21, v6

    long-to-float v8, v2

    mul-float/2addr v5, v8

    long-to-float v8, v0

    div-float/2addr v5, v8

    add-float/2addr v5, v6

    .line 1875
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v15

    .line 1876
    sub-float v8, v22, v23

    add-float v9, v22, v23

    move-object/from16 v14, p1

    invoke-virtual {v14, v6, v8, v5, v9}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 1877
    iget-object v5, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v8, 0x3f59999a    # 0.85f

    mul-float v8, v8, p3

    invoke-static {v8}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1878
    iget-object v5, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    move v9, v6

    move/from16 v10, v25

    move/from16 v11, v21

    move/from16 v12, v26

    move/from16 v13, v24

    move-object v6, v14

    move/from16 v14, v24

    move-wide/from16 p4, v0

    move v0, v15

    move-object v15, v5

    invoke-virtual/range {v8 .. v15}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 1879
    invoke-virtual {v6, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_291

    .line 1873
    :cond_28d
    move-object/from16 v6, p1

    move-wide/from16 p4, v0

    .line 1881
    :goto_291
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    invoke-static/range {v19 .. v19}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 1882
    const-string v0, "--:--"

    if-lez v4, :cond_2a3

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->clock(J)Ljava/lang/String;

    move-result-object v1

    goto :goto_2a4

    :cond_2a3
    move-object v1, v0

    .line 1883
    :goto_2a4
    if-lez v4, :cond_2c1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "-"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v4, p4

    sub-long v2, v4, v2

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->clock(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1884
    :cond_2c1
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    const/16 v3, 0xa

    iget-object v4, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const-string v5, "0123456789"

    const/4 v8, 0x0

    invoke-virtual {v2, v5, v8, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1885
    const v2, 0x42ac6666    # 86.2f

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float v2, p2, v3

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    div-float v3, v3, v18

    sub-float/2addr v2, v3

    .line 1886
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v5, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v3, v1, v8, v4, v5}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1887
    const v3, 0x4192b852    # 18.34f

    iget v4, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    add-float v12, v29, v4

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    sub-float/2addr v12, v3

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    invoke-virtual {v6, v1, v12, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1888
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1, v0, v8, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1889
    const v1, 0x41806666    # 16.05f

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v1

    sub-float v10, v27, v3

    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    sub-float/2addr v10, v1

    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    invoke-virtual {v6, v0, v10, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1890
    const v0, 0x42fd6666    # 126.7f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float v8, p2, v1

    .line 1891
    div-float v11, v28, v18

    add-float v12, v29, v11

    .line 1892
    invoke-static/range {p3 .. p3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v9

    .line 1893
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v10, 0x41e95c29    # 29.17f

    mul-float/2addr v0, v10

    add-float v2, v29, v0

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v0, v17

    const v0, 0x41accccd    # 21.6f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v1, v0

    const-string v1, "nc.star"

    move-object/from16 v0, p1

    move v3, v8

    move v6, v9

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Symbols;->drawInk(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)Z

    move-result v0

    if-nez v0, :cond_35d

    .line 1894
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v10

    add-float v2, v29, v0

    const v0, 0x41366666    # 11.4f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v1, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v8

    move v5, v9

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->star(Landroid/graphics/Canvas;FFFI)V

    .line 1896
    :cond_35d
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v10, 0x42933333    # 73.6f

    mul-float/2addr v0, v10

    sub-float v2, v12, v0

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v11, 0x420a0000    # 34.5f

    mul-float v4, v0, v11

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v13, 0x41a00000    # 20.0f

    mul-float v5, v0, v13

    const-string v1, "backward"

    move-object/from16 v0, p1

    move v3, v8

    move v6, v9

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 1897
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result v0

    const v1, 0x41f0cccd    # 30.1f

    if-eqz v0, :cond_399

    .line 1898
    const v0, 0x41b26666    # 22.3f

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v2, v0

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v0, v1

    const-string v1, "pause"

    move-object/from16 v0, p1

    move v2, v12

    move v3, v8

    move v6, v9

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    goto :goto_3ab

    .line 1900
    :cond_399
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v0, v16

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v0, v1

    const-string v1, "play"

    move-object/from16 v0, p1

    move v2, v12

    move v3, v8

    move v6, v9

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 1902
    :goto_3ab
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v10

    add-float v2, v12, v0

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v0, v11

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v0, v13

    const-string v1, "forward"

    move-object/from16 v0, p1

    move v3, v8

    move v6, v9

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 1903
    const v0, 0x41c95c29    # 25.17f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    sub-float v2, v27, v1

    const/high16 v0, 0x41a80000    # 21.0f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v1, v0

    const v0, 0x41a4cccd    # 20.6f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v1, v0

    const-string v1, "airplay.audio"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 1905
    return-void
.end method

.method private drawSeg(Landroid/graphics/Canvas;FF)V
    .registers 21

    .line 1608
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v0, p2

    move/from16 v8, p3

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v2, 0x3e2e147b    # 0.17f

    iget v3, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 1609
    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v3, 0x423eae14    # 47.67f

    iget v4, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    sub-float/2addr v2, v4

    .line 1610
    const v3, 0x41fa6666    # 31.3f

    iget v4, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    .line 1611
    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1612
    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v5, 0x3e8a3d71    # 0.27f

    mul-float/2addr v5, v8

    invoke-static {v5}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1613
    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    add-float v5, v0, v4

    invoke-virtual {v3, v1, v0, v2, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1614
    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const/high16 v9, 0x40000000    # 2.0f

    div-float v5, v4, v9

    iget-object v10, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v5, v5, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1615
    sub-float/2addr v2, v1

    iget v3, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v10, 0x40866666    # 4.2f

    mul-float/2addr v3, v10

    sub-float v3, v2, v3

    div-float/2addr v3, v9

    const v11, 0x3ff33333    # 1.9f

    iget v12, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v12, v11

    sub-float/2addr v3, v12

    .line 1616
    iget v11, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v11, v10

    sub-float/2addr v2, v11

    sub-float/2addr v2, v3

    .line 1617
    iget v10, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v11, 0x40066666    # 2.1f

    mul-float/2addr v10, v11

    add-float/2addr v10, v1

    iget v12, v6, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    mul-float/2addr v12, v2

    add-float/2addr v10, v12

    .line 1618
    const v12, 0x40933333    # 4.6f

    iget v13, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v13, v12

    sub-float/2addr v4, v13

    .line 1619
    iget-object v12, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v13, 0x3f7851ec    # 0.97f

    mul-float/2addr v13, v8

    invoke-static {v13}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v13

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 1620
    iget-object v12, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v13, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v14, 0x40133333    # 2.3f

    mul-float/2addr v13, v14

    add-float/2addr v13, v0

    add-float v15, v10, v3

    iget v11, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v11, v14

    add-float/2addr v11, v0

    add-float/2addr v11, v4

    invoke-virtual {v12, v10, v13, v15, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1621
    iget-object v10, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    div-float/2addr v4, v9

    iget-object v11, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v7, v10, v4, v4, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1622
    const-string v4, "\u041f\u0440\u0438\u043e\u0440\u0438\u0442\u0435\u0442"

    const-string v10, "Priority"

    invoke-static {v4, v10}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v10, "\u041d\u0435\u0434\u0430\u0432\u043d\u0438\u0435"

    const-string v11, "Recent"

    invoke-static {v10, v11}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    filled-new-array {v4, v10}, [Ljava/lang/String;

    move-result-object v4

    .line 1623
    const/4 v10, 0x0

    move v11, v10

    :goto_ab
    const/4 v12, 0x2

    if-ge v11, v12, :cond_102

    .line 1624
    iget v12, v6, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    int-to-float v13, v11

    sub-float/2addr v12, v13

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v14, v12}, Ljava/lang/Math;->min(FF)F

    move-result v12

    sub-float/2addr v14, v12

    .line 1625
    iget-object v12, v6, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    const v15, 0x3e3851ec    # 0.18f

    mul-float/2addr v14, v15

    const v15, 0x3f51eb85    # 0.82f

    add-float/2addr v14, v15

    mul-float/2addr v14, v8

    invoke-static {v14, v10, v10, v10}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v14

    invoke-virtual {v12, v14}, Landroid/text/TextPaint;->setColor(I)V

    .line 1626
    iget v12, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v14, 0x40066666    # 2.1f

    mul-float/2addr v12, v14

    add-float/2addr v12, v1

    mul-float/2addr v13, v2

    add-float/2addr v12, v13

    div-float v13, v3, v9

    add-float/2addr v12, v13

    .line 1627
    aget-object v13, v4, v11

    iget-object v15, v6, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    const/high16 v16, 0x41400000    # 12.0f

    iget v14, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v14, v14, v16

    sub-float v14, v3, v14

    invoke-static {v13, v15, v14}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object v13

    .line 1628
    iget-object v14, v6, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    invoke-virtual {v14, v13}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v14

    div-float/2addr v14, v9

    sub-float/2addr v12, v14

    const/high16 v14, 0x41a60000    # 20.75f

    iget v15, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v15, v14

    add-float v14, v0, v15

    iget-object v15, v6, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    invoke-virtual {v7, v13, v12, v14, v15}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1623
    add-int/lit8 v11, v11, 0x1

    goto :goto_ab

    .line 1630
    :cond_102
    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v2, 0x418af5c3    # 17.37f

    iget v3, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    sub-float v11, v1, v3

    .line 1631
    add-float v12, v0, v5

    .line 1632
    const/high16 v0, 0x41880000    # 17.0f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v3, v1, v0

    .line 1633
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    sub-float v1, v11, v3

    sub-float v2, v12, v3

    add-float v4, v11, v3

    add-float v5, v12, v3

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1634
    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFI)V

    .line 1635
    const v0, 0x3fb0a3d7    # 1.38f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    .line 1636
    const v0, 0x41373333    # 11.45f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    sub-float/2addr v2, v1

    div-float/2addr v2, v9

    .line 1637
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1638
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-static {v8, v10, v10, v10}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1639
    sub-float v8, v11, v2

    sub-float v9, v12, v2

    add-float v10, v11, v2

    add-float v11, v12, v2

    iget-object v5, v6, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v8

    move v2, v9

    move v3, v10

    move v4, v11

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1640
    iget-object v5, v6, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    move v2, v11

    move v4, v9

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1641
    return-void
.end method

.method private drawStack(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V
    .registers 29

    .line 1796
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    iget-object v10, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 1797
    iget-object v0, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v11, 0x1

    sub-int/2addr v0, v11

    const/4 v1, 0x3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1798
    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    invoke-direct {v7, v10}, Ldev/flexy/controlcenter/NotifCenter;->offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v2

    add-float v12, v1, v2

    .line 1799
    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    add-float v13, p3, v1

    .line 1800
    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/high16 v14, 0x40000000    # 2.0f

    div-float/2addr v2, v14

    add-float v15, v1, v2

    .line 1801
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-static/range {p3 .. p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1802
    move v6, v0

    :goto_36
    if-lt v6, v11, :cond_f8

    .line 1803
    iget-object v0, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 1804
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->STACK_SCALE:[F

    add-int/lit8 v1, v6, -0x1

    aget v4, v0, v1

    .line 1805
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    aget v0, v0, v1

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v1

    add-float v3, v13, v0

    .line 1806
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    iget-object v1, v5, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    iget v2, v5, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sub-float v2, v3, v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1807
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 1808
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 1809
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    add-float v16, v12, v0

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v17, 0x41b80000    # 23.0f

    mul-float v18, v0, v17

    move-object/from16 v0, p0

    move v11, v2

    move v2, v12

    move/from16 v19, v3

    move/from16 v3, p3

    move/from16 v20, v4

    move/from16 v4, v16

    move-object/from16 v21, v5

    move v5, v13

    move v14, v6

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->addSquircle(Landroid/graphics/Path;FFFFF)V

    .line 1810
    const/4 v6, 0x1

    :goto_8a
    if-ge v6, v14, :cond_cd

    .line 1811
    iget-object v0, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 1812
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->STACK_SCALE:[F

    add-int/lit8 v2, v6, -0x1

    aget v1, v1, v2

    .line 1813
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    aget v2, v3, v2

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v3

    add-float v5, v13, v2

    .line 1814
    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    mul-float/2addr v2, v1

    .line 1815
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    const/high16 v16, 0x40000000    # 2.0f

    div-float v2, v2, v16

    sub-float v4, v15, v2

    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    mul-float/2addr v0, v1

    sub-float v18, v5, v0

    add-float v22, v15, v2

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v0, v0, v17

    mul-float v23, v0, v1

    move-object/from16 v0, p0

    move-object v1, v3

    move v2, v4

    move/from16 v3, v18

    move/from16 v4, v22

    move/from16 v18, v6

    move/from16 v6, v23

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->addSquircle(Landroid/graphics/Path;FFFFF)V

    .line 1810
    add-int/lit8 v6, v18, 0x1

    goto :goto_8a

    .line 1817
    :cond_cd
    const/high16 v16, 0x40000000    # 2.0f

    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v8, v0}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 1818
    move/from16 v1, v19

    move/from16 v0, v20

    invoke-virtual {v8, v0, v0, v15, v1}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 1819
    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    move-object/from16 v2, v21

    iget v0, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sub-float v4, v1, v0

    iget v5, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v6, p4

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V

    .line 1820
    invoke-virtual {v8, v11}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1802
    add-int/lit8 v6, v14, -0x1

    move/from16 v14, v16

    const/4 v11, 0x1

    goto/16 :goto_36

    .line 1822
    :cond_f8
    iget v5, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v10

    move v3, v12

    move/from16 v4, p3

    move/from16 v6, p4

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V

    .line 1823
    return-void
.end method

.method private drawStatus(Landroid/graphics/Canvas;F)V
    .registers 22

    .line 1544
    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    const/4 v1, 0x0

    cmpg-float v2, v9, v1

    if-gtz v2, :cond_c

    return-void

    .line 1545
    :cond_c
    sget-object v10, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    .line 1546
    if-nez v10, :cond_11

    return-void

    .line 1547
    :cond_11
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    sub-int/2addr v2, v3

    int-to-float v11, v2

    .line 1548
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    cmpl-float v1, v2, v1

    const/high16 v12, 0x40000000    # 2.0f

    if-lez v1, :cond_23

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    div-float/2addr v1, v12

    goto :goto_28

    :cond_23
    const/high16 v1, 0x41800000    # 16.0f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    :goto_28
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    int-to-float v2, v2

    sub-float v13, v1, v2

    .line 1549
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1551
    const v1, 0x4220c28f    # 40.19f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v7, v11, v2

    .line 1552
    const v1, 0x41cf851f    # 25.94f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v2, v7, v2

    .line 1553
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v14, 0x4155999a    # 13.35f

    mul-float/2addr v1, v14

    .line 1554
    div-float v3, v1, v12

    sub-float v3, v13, v3

    .line 1555
    const v4, 0x4089999a    # 4.3f

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    .line 1556
    iget v4, v10, Ldev/flexy/controlcenter/Controls$State;->battery:I

    const/16 v6, 0x64

    if-gez v4, :cond_5a

    goto :goto_60

    :cond_5a
    iget v4, v10, Ldev/flexy/controlcenter/Controls$State;->battery:I

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v6

    :goto_60
    move v15, v6

    .line 1557
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v6, v9

    invoke-static {v6}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1558
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    add-float v6, v3, v1

    invoke-virtual {v4, v2, v3, v7, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1559
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v8, v1, v5, v5, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1560
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 1561
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 1562
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    iget-object v14, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    sget-object v12, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v14, v5, v5, v12}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 1563
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v8, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1564
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->charging:Z

    if-eqz v1, :cond_9b

    const v1, -0xcb38a7

    goto :goto_ab

    :cond_9b
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->powerSave:Z

    if-eqz v1, :cond_a2

    const/16 v1, -0x3400

    goto :goto_ab

    .line 1565
    :cond_a2
    const/16 v1, 0x14

    if-gt v15, v1, :cond_aa

    const v1, -0xc4d0

    goto :goto_ab

    :cond_aa
    const/4 v1, -0x1

    .line 1566
    :goto_ab
    iget-object v5, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-static {v1, v9}, Ldev/flexy/controlcenter/NotifCenter;->withAlpha(IF)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1567
    sub-float v1, v7, v2

    int-to-float v5, v15

    mul-float/2addr v1, v5

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v1, v5

    add-float v5, v2, v1

    iget-object v12, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v14, v4

    move v4, v5

    move v5, v6

    move-object v6, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1568
    invoke-virtual {v8, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1569
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/16 v2, 0x62

    if-lt v15, v2, :cond_d4

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_d7

    :cond_d4
    const v2, 0x3ee66666    # 0.45f

    :goto_d7
    mul-float/2addr v2, v9

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1570
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const v2, 0x3f428f5c    # 0.76f

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float/2addr v3, v7

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v4, 0x401eb852    # 2.48f

    mul-float/2addr v2, v4

    sub-float v2, v13, v2

    const v5, 0x40433333    # 3.05f

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v5

    add-float/2addr v7, v6

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    add-float/2addr v5, v13

    invoke-virtual {v1, v3, v2, v7, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1571
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr v2, v3

    iget v4, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v8, v1, v2, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1573
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->wifiConnected:Z

    const v14, 0x3e99999a    # 0.3f

    if-eqz v1, :cond_1a3

    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-nez v1, :cond_1a3

    .line 1574
    const v1, 0x42a69eb8    # 83.31f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v15, v11, v2

    .line 1575
    const v1, 0x4198a3d7    # 19.08f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v16, v2, v1

    .line 1576
    const v1, 0x4161c28f    # 14.11f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v17, v2, v1

    .line 1577
    iget v1, v10, Ldev/flexy/controlcenter/Controls$State;->wifiLevel:I

    const/4 v7, 0x1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_137

    move v6, v2

    goto :goto_13e

    :cond_137
    iget v1, v10, Ldev/flexy/controlcenter/Controls$State;->wifiLevel:I

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v6, v1

    .line 1578
    :goto_13e
    if-ge v6, v2, :cond_192

    .line 1579
    mul-float v1, v9, v14

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v18

    const-string v2, "wifi"

    move-object/from16 v1, p1

    move v3, v15

    move v4, v13

    move/from16 v5, v16

    move v14, v6

    move/from16 v6, v17

    move v12, v7

    move/from16 v7, v18

    invoke-static/range {v1 .. v7}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 1580
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v7

    .line 1581
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 1582
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v17, v2

    add-float/2addr v2, v13

    if-ne v14, v12, :cond_16c

    const/high16 v3, 0x40d00000    # 6.5f

    goto :goto_16e

    :cond_16c
    const/high16 v3, 0x41380000    # 11.5f

    :goto_16e
    iget v4, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v4

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v15, v2, v3, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 1584
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v8, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1585
    const-string v2, "wifi"

    invoke-static/range {p2 .. p2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v12

    move-object/from16 v1, p1

    move v3, v15

    move v4, v13

    move/from16 v5, v16

    move/from16 v6, v17

    move v14, v7

    move v7, v12

    invoke-static/range {v1 .. v7}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 1586
    invoke-virtual {v8, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1587
    goto :goto_1a3

    .line 1588
    :cond_192
    const-string v2, "wifi"

    invoke-static/range {p2 .. p2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v7

    move-object/from16 v1, p1

    move v3, v15

    move v4, v13

    move/from16 v5, v16

    move/from16 v6, v17

    invoke-static/range {v1 .. v7}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 1592
    :cond_1a3
    :goto_1a3
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-eqz v1, :cond_1c9

    .line 1593
    const v1, 0x42dccccd    # 110.4f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v2, v11, v2

    const/high16 v1, 0x41880000    # 17.0f

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v3, v1

    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v1, 0x4155999a    # 13.35f

    mul-float v5, v0, v1

    invoke-static/range {p2 .. p2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v6

    const-string v1, "airplane"

    move-object/from16 v0, p1

    move v3, v13

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    goto :goto_233

    .line 1594
    :cond_1c9
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->hasSim:Z

    if-eqz v1, :cond_233

    .line 1595
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->inService:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1d5

    iget v1, v10, Ldev/flexy/controlcenter/Controls$State;->cellLevel:I

    goto :goto_1d6

    :cond_1d5
    move v1, v2

    :goto_1d6
    const/4 v3, 0x4

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1596
    new-array v4, v3, [F

    fill-array-data v4, :array_234

    .line 1597
    const v5, 0x40d5c28f    # 6.68f

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v5

    add-float/2addr v13, v6

    .line 1598
    nop

    :goto_1ec
    if-ge v2, v3, :cond_233

    .line 1599
    const v5, 0x40af0a3d    # 5.47f

    int-to-float v6, v2

    mul-float/2addr v6, v5

    const v5, 0x42f0a3d7    # 120.32f

    sub-float/2addr v5, v6

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v6

    sub-float v5, v11, v5

    .line 1600
    iget-object v6, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    if-ge v2, v1, :cond_203

    const/high16 v7, 0x3f800000    # 1.0f

    goto :goto_206

    :cond_203
    const v7, 0x3e99999a    # 0.3f

    :goto_206
    mul-float/2addr v7, v9

    invoke-static {v7}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 1601
    iget-object v6, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    aget v7, v4, v2

    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v7, v10

    sub-float v7, v13, v7

    const v10, 0x405b851f    # 3.43f

    iget v12, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v12, v10

    add-float/2addr v12, v5

    invoke-virtual {v6, v5, v7, v12, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1602
    iget-object v5, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v7, 0x3f800000    # 1.0f

    mul-float/2addr v6, v7

    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v10, v7

    iget-object v12, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v8, v5, v6, v10, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1598
    add-int/lit8 v2, v2, 0x1

    goto :goto_1ec

    .line 1605
    :cond_233
    :goto_233
    return-void

    :array_234
    .array-data 4
        0x40cfae14    # 6.49f
        0x410c7ae1    # 8.78f
        0x4130f5c3    # 11.06f
        0x4155999a    # 13.35f
    .end array-data
.end method

.method private edges(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V
    .registers 15

    .line 1715
    nop

    .line 1716
    nop

    .line 1717
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1718
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v2, p4

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v3}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1719
    iget v0, p2, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x3f000000    # 0.5f

    add-float v4, v0, v2

    iget v0, p2, Landroid/graphics/RectF;->top:F

    add-float v5, v0, v2

    iget v0, p2, Landroid/graphics/RectF;->right:F

    sub-float v6, v0, v2

    iget v0, p2, Landroid/graphics/RectF;->bottom:F

    sub-float v7, v0, v2

    sub-float v0, p3, v2

    .line 1720
    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 1719
    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1721
    const v0, 0x3f19999a    # 0.6f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v0

    .line 1722
    sub-float/2addr p3, v3

    invoke-static {v2, p3}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 1723
    iget p3, p2, Landroid/graphics/RectF;->top:F

    add-float v6, p3, v3

    .line 1724
    iget p3, p2, Landroid/graphics/RectF;->bottom:F

    sub-float v8, p3, v3

    .line 1725
    sub-float p3, v8, v6

    invoke-direct {p0, p3, v9}, Ldev/flexy/controlcenter/NotifCenter;->litShader(FF)Landroid/graphics/LinearGradient;

    move-result-object p3

    .line 1726
    if-nez p3, :cond_56

    return-void

    .line 1727
    :cond_56
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v2, v6}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 1728
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {p3, v0}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 1729
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1730
    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    const v0, 0x3ed70a3d    # 0.42f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1731
    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    const/high16 v0, 0x437f0000    # 255.0f

    invoke-static {p4}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result p4

    mul-float/2addr p4, v0

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1732
    iget p3, p2, Landroid/graphics/RectF;->left:F

    add-float v5, p3, v3

    iget p2, p2, Landroid/graphics/RectF;->right:F

    sub-float v7, p2, v3

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object p2

    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1733
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1734
    return-void
.end method

.method private static ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;
    .registers 4

    .line 1948
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 1949
    :cond_5
    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {p0, p1, p2, v0}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private endTouch()V
    .registers 2

    .line 2054
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 2055
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_f

    .line 2056
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 2057
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    .line 2059
    :cond_f
    return-void
.end method

.method private static face(IF)Landroid/graphics/Typeface;
    .registers 3

    .line 1325
    nop

    .line 1327
    :try_start_1
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Symbols;->text(IF)Landroid/graphics/Typeface;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    .line 1330
    goto :goto_8

    .line 1328
    :catchall_6
    move-exception p1

    const/4 p1, 0x0

    .line 1331
    :goto_8
    if-eqz p1, :cond_b

    goto :goto_12

    :cond_b
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p1

    :goto_12
    return-object p1
.end method

.method private static find(Landroid/view/View;I)Landroid/view/View;
    .registers 5

    .line 717
    const/4 v0, 0x0

    if-eqz p1, :cond_29

    if-nez p0, :cond_6

    goto :goto_29

    .line 718
    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v1, p1, :cond_d

    return-object p0

    .line 719
    :cond_d
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_28

    .line 720
    check-cast p0, Landroid/view/ViewGroup;

    .line 721
    const/4 v1, 0x0

    :goto_14
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_28

    .line 722
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1}, Ldev/flexy/controlcenter/NotifCenter;->find(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    .line 723
    if-eqz v2, :cond_25

    return-object v2

    .line 721
    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 726
    :cond_28
    return-object v0

    .line 717
    :cond_29
    :goto_29
    return-object v0
.end method

.method private findStatusClock()V
    .registers 10

    .line 834
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clockFound:Z

    .line 836
    :try_start_3
    const-string v1, "android.view.WindowManagerGlobal"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 837
    const-string v2, "getInstance"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 838
    const-string v3, "mRoots"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 839
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 840
    new-instance v4, Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 841
    const-string v1, "clock"

    invoke-static {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->id(Landroid/view/View;Ljava/lang/String;)I

    move-result v1

    .line 842
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getRootView()Landroid/view/View;

    move-result-object v2

    .line 843
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3b
    :goto_3b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 844
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "getView"

    new-array v8, v0, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v0, [Ljava/lang/Object;

    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 845
    instance-of v6, v5, Landroid/view/View;

    if-eqz v6, :cond_3b

    if-ne v5, v2, :cond_5e

    goto :goto_3b

    .line 846
    :cond_5e
    check-cast v5, Landroid/view/View;

    .line 847
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 848
    instance-of v7, v6, Landroid/view/WindowManager$LayoutParams;

    if-eqz v7, :cond_3b

    check-cast v6, Landroid/view/WindowManager$LayoutParams;

    iget v6, v6, Landroid/view/WindowManager$LayoutParams;->type:I

    const/16 v7, 0x7d0

    if-eq v6, v7, :cond_71

    .line 850
    goto :goto_3b

    .line 852
    :cond_71
    invoke-static {v5, v1}, Ldev/flexy/controlcenter/NotifCenter;->find(Landroid/view/View;I)Landroid/view/View;

    move-result-object v5

    .line 853
    instance-of v6, v5, Landroid/widget/TextView;

    if-eqz v6, :cond_3b

    invoke-virtual {v5}, Landroid/view/View;->isShown()Z

    move-result v6

    if-nez v6, :cond_80

    goto :goto_3b

    .line 854
    :cond_80
    check-cast v5, Landroid/widget/TextView;

    .line 855
    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    .line 856
    if-eqz v6, :cond_3b

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_8f

    goto :goto_3b

    .line 857
    :cond_8f
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 858
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->getLocationOnScreen([I)V

    .line 859
    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 860
    invoke-virtual {v5}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    iget-object v7, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v4, v2, v0, v6, v7}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 861
    invoke-virtual {v5}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v2

    .line 862
    const/4 v4, 0x0

    if-eqz v2, :cond_b2

    invoke-virtual {v2, v0}, Landroid/text/Layout;->getLineLeft(I)F

    move-result v2

    goto :goto_b3

    :cond_b2
    move v2, v4

    .line 863
    :goto_b3
    aget v6, v1, v0

    iget v7, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    sub-int/2addr v6, v7

    invoke-virtual {v5}, Landroid/widget/TextView;->getTotalPaddingLeft()I

    move-result v7

    add-int/2addr v6, v7

    int-to-float v6, v6

    add-float/2addr v6, v2

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    add-float/2addr v6, v2

    iput v6, p0, Ldev/flexy/controlcenter/NotifCenter;->clockInkLeft:F

    .line 865
    aget v1, v1, v3

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    sub-int/2addr v1, v2

    invoke-virtual {v5}, Landroid/widget/TextView;->getBaseline()I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->clockBase:F

    .line 866
    invoke-virtual {v5}, Landroid/widget/TextView;->getTextSize()F

    move-result v1

    invoke-virtual {v5}, Landroid/widget/TextView;->getScaleY()F

    move-result v2

    mul-float/2addr v1, v2

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->clockSize:F

    .line 867
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->clockSize:F

    cmpl-float v1, v1, v4

    if-lez v1, :cond_e6

    move v0, v3

    :cond_e6
    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clockFound:Z
    :try_end_e8
    .catchall {:try_start_3 .. :try_end_e8} :catchall_ea

    .line 868
    return-void

    .line 872
    :cond_e9
    goto :goto_f0

    .line 870
    :catchall_ea
    move-exception v0

    .line 871
    const-string v1, "notification center: status bar clock"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 873
    :goto_f0
    return-void
.end method

.method private fonts()V
    .registers 6

    .line 1298
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsFor:F

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_9

    return-void

    .line 1299
    :cond_9
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsFor:F

    .line 1300
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    const/16 v1, 0x24e

    const v2, 0x420c3d71    # 35.06f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1301
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1302
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    const v2, 0x41bae148    # 23.36f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1303
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1304
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    const/16 v2, 0x1fe

    const/high16 v3, 0x41500000    # 13.0f

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1305
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1306
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    const v2, 0x4164cccd    # 14.3f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1307
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1308
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    const/16 v3, 0x190

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1309
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v2

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1310
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1311
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v2

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1312
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    const/high16 v2, 0x41880000    # 17.0f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1313
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1314
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1315
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1316
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    const/high16 v1, 0x41480000    # 12.5f

    invoke-static {v3, v1}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1317
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1319
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 1320
    const v1, 0x418f3333    # 17.9f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    iget v1, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v1, v0

    sub-float/2addr v2, v1

    iput v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lineExtra:F

    .line 1321
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->textAt:J

    .line 1322
    return-void
.end method

.method private glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFI)V
    .registers 13

    .line 1651
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1652
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    ushr-int/lit8 v1, p5, 0x18

    int-to-float v1, v1

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v1, v2

    mul-float/2addr v1, p4

    invoke-static {p5, v1}, Ldev/flexy/controlcenter/NotifCenter;->withAlpha(IF)I

    move-result p5

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1653
    iget v2, p2, Landroid/graphics/RectF;->left:F

    iget v3, p2, Landroid/graphics/RectF;->top:F

    iget v4, p2, Landroid/graphics/RectF;->right:F

    iget v5, p2, Landroid/graphics/RectF;->bottom:F

    move-object v1, p0

    move v6, p3

    invoke-direct/range {v1 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object p5

    .line 1654
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p5, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1655
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v1

    const v2, 0x3f99999a    # 1.2f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3c

    invoke-direct {p0, p1, p5, p2, p4}, Ldev/flexy/controlcenter/NotifCenter;->glow(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/RectF;F)V

    .line 1656
    :cond_3c
    invoke-direct {p0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/NotifCenter;->edges(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V

    .line 1657
    return-void
.end method

.method private glow(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/RectF;F)V
    .registers 22

    .line 1665
    move-object/from16 v0, p0

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->height()F

    move-result v5

    .line 1666
    const/4 v9, 0x0

    cmpg-float v1, v5, v9

    if-gtz v1, :cond_c

    return-void

    .line 1667
    :cond_c
    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-long v1, v1

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v4, 0x42800000    # 64.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-long v3, v3

    const/16 v6, 0x20

    shl-long/2addr v3, v6

    or-long v10, v1, v3

    .line 1668
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->glows:Ljava/util/HashMap;

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/LinearGradient;

    .line 1669
    if-nez v1, :cond_c3

    .line 1670
    nop

    .line 1671
    const v1, 0x400ccccd    # 2.2f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    div-float/2addr v2, v5

    .line 1672
    const v1, 0x4059999a    # 3.4f

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v1

    div-float/2addr v3, v5

    .line 1673
    const/16 v1, 0xe

    new-array v7, v1, [F

    .line 1674
    new-array v6, v1, [I

    .line 1675
    const/4 v1, 0x0

    move v4, v1

    :goto_48
    const v8, 0x3ccccccd    # 0.025f

    const/high16 v12, 0x3f400000    # 0.75f

    const v13, 0x3efae148    # 0.49f

    const/4 v14, 0x6

    if-gt v4, v14, :cond_72

    .line 1676
    int-to-float v14, v4

    mul-float/2addr v14, v2

    mul-float/2addr v14, v12

    invoke-static {v13, v14}, Ljava/lang/Math;->min(FF)F

    move-result v12

    .line 1677
    aput v12, v7, v4

    .line 1678
    neg-float v12, v12

    div-float/2addr v12, v2

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->exp(D)D

    move-result-wide v12

    double-to-float v12, v12

    const v13, 0x3de147ae    # 0.11f

    mul-float/2addr v12, v13

    add-float/2addr v12, v8

    invoke-static {v12}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v8

    aput v8, v6, v4

    .line 1675
    add-int/lit8 v4, v4, 0x1

    goto :goto_48

    .line 1680
    :cond_72
    nop

    :goto_73
    if-gt v1, v14, :cond_ae

    .line 1681
    rsub-int/lit8 v2, v1, 0x6

    int-to-float v2, v2

    mul-float/2addr v2, v3

    mul-float/2addr v2, v12

    invoke-static {v13, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 1682
    const/4 v4, 0x7

    add-int/2addr v4, v1

    aget v15, v7, v14

    add-int/lit8 v1, v1, 0x1

    int-to-float v12, v1

    const v16, 0x38d1b717    # 1.0E-4f

    mul-float v12, v12, v16

    add-float/2addr v15, v12

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float/2addr v12, v2

    invoke-static {v15, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    aput v12, v7, v4

    .line 1683
    neg-float v2, v2

    div-float/2addr v2, v3

    float-to-double v13, v2

    invoke-static {v13, v14}, Ljava/lang/Math;->exp(D)D

    move-result-wide v13

    double-to-float v2, v13

    const v13, 0x3e851eb8    # 0.26f

    mul-float/2addr v2, v13

    add-float/2addr v2, v8

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v2

    aput v2, v6, v4

    .line 1680
    const/high16 v12, 0x3f400000    # 0.75f

    const v13, 0x3efae148    # 0.49f

    const/4 v14, 0x6

    goto :goto_73

    .line 1685
    :cond_ae
    new-instance v12, Landroid/graphics/LinearGradient;

    const/4 v4, 0x0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, v12

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 1686
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->glows:Ljava/util/HashMap;

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v12

    .line 1688
    :cond_c3
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    move-object/from16 v3, p3

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {v2, v9, v3}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 1689
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 1690
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1691
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1692
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v2, 0x437f0000    # 255.0f

    invoke-static/range {p4 .. p4}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v3

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1693
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    invoke-virtual {v2, v3, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1694
    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1695
    return-void
.end method

.method private static group(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;Landroid/service/notification/NotificationListenerService$Ranking;)I
    .registers 8

    .line 1081
    iget-object v0, p1, Landroid/app/Notification;->category:Ljava/lang/String;

    .line 1082
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1083
    const-string v1, "call"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f7

    const-string v1, "missed_call"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f7

    .line 1084
    const-string v1, "dialer"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f7

    const-string v1, "incallui"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f7

    const-string v1, ".phone"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_36

    goto/16 :goto_f7

    .line 1087
    :cond_36
    iget v1, p1, Landroid/app/Notification;->flags:I

    const/4 v2, 0x2

    and-int/2addr v1, v2

    if-eqz v1, :cond_68

    .line 1088
    const-string v1, "progress"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_67

    .line 1089
    const-string v1, "navigation"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    .line 1090
    const-string v1, "stopwatch"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    .line 1091
    const-string v1, "workout"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    iget-object v1, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 1092
    const-string v4, "android.progressMax"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-lez v1, :cond_68

    .line 1093
    :cond_67
    return v3

    .line 1095
    :cond_68
    const-string v1, "alarm"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f6

    const-string v1, "reminder"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f6

    .line 1096
    const-string v3, "event"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f6

    const-string v3, "calendar"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_f6

    .line 1097
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f6

    const-string v1, "clockpackage"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f6

    .line 1098
    const-string v1, "deskclock"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_9f

    goto :goto_f6

    .line 1101
    :cond_9f
    const-string v1, "msg"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f4

    const-string v1, "email"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f4

    if-eqz p2, :cond_b7

    .line 1102
    invoke-virtual {p2}, Landroid/service/notification/NotificationListenerService$Ranking;->isConversation()Z

    move-result p2

    if-nez p2, :cond_f4

    :cond_b7
    iget-object p1, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 1103
    const-string p2, "android.messages"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_f4

    .line 1104
    const-string p1, "messag"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_f4

    const-string p1, "whatsapp"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_f4

    const-string p1, "telegram"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_f4

    .line 1105
    const-string p1, "viber"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_f4

    const-string p1, "mail"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_f4

    const-string p1, ".mms"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_f2

    goto :goto_f4

    .line 1108
    :cond_f2
    const/4 p0, 0x4

    return p0

    .line 1106
    :cond_f4
    :goto_f4
    const/4 p0, 0x3

    return p0

    .line 1099
    :cond_f6
    :goto_f6
    return v2

    .line 1085
    :cond_f7
    :goto_f7
    const/4 p0, 0x1

    return p0
.end method

.method private static guard()V
    .registers 1

    .line 676
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 677
    if-eqz v0, :cond_12

    iget-boolean v0, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->hideOneUi(Z)V

    .line 678
    :cond_12
    return-void
.end method

.method private headerText(J)V
    .registers 8

    .line 1368
    iget-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->textAt:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x3e8

    cmp-long v0, v0, v2

    if-gez v0, :cond_13

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    return-void

    .line 1369
    :cond_13
    iput-wide p1, p0, Ldev/flexy/controlcenter/NotifCenter;->textAt:J

    .line 1370
    new-instance p1, Ljava/util/Date;

    invoke-direct {p1}, Ljava/util/Date;-><init>()V

    .line 1371
    new-instance p2, Ljava/text/SimpleDateFormat;

    .line 1372
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_29

    const-string v0, "H:mm"

    goto :goto_2b

    :cond_29
    const-string v0, "h:mm"

    :goto_2b
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {p2, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1373
    invoke-virtual {p2, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    .line 1374
    new-instance p2, Ljava/text/SimpleDateFormat;

    .line 1375
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-string v1, "MMMdEEE"

    invoke-static {v0, v1}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1376
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {p2, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {p2, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    .line 1377
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2, v0, v1}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1378
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeInkL:F

    .line 1379
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeInkW:F

    .line 1380
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const-string v0, "0123456789"

    const/16 v1, 0xa

    invoke-virtual {p1, v0, v2, v1, p2}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1381
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    neg-int p1, p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeDigits:F

    .line 1382
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p1, p2, v2, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1383
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateInkL:F

    .line 1384
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p1, v0, v2, v1, p2}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1385
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    neg-int p1, p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateDigits:F

    .line 1386
    return-void
.end method

.method private static hideOneUi(Z)V
    .registers 5

    .line 681
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->host:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 682
    if-nez v0, :cond_b

    return-void

    .line 683
    :cond_b
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 684
    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_30

    .line 685
    :cond_1b
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getRootView()Landroid/view/View;

    move-result-object v1

    const-string v2, "notification_stack_scroller"

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/NotifCenter;->id(Landroid/view/View;Ljava/lang/String;)I

    move-result v2

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->find(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    .line 686
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    .line 688
    :cond_30
    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->header:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 689
    if-eqz v2, :cond_40

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eq v3, v0, :cond_4b

    .line 690
    :cond_40
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->motionChild(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 691
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->header:Ljava/lang/ref/WeakReference;

    .line 693
    :cond_4b
    invoke-static {v1, p0}, Ldev/flexy/controlcenter/NotifCenter;->clipped(Landroid/view/View;Z)V

    .line 694
    invoke-static {v2, p0}, Ldev/flexy/controlcenter/NotifCenter;->clipped(Landroid/view/View;Z)V

    .line 695
    return-void
.end method

.method private icon(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 10

    .line 1124
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    .line 1125
    :cond_11
    nop

    .line 1127
    :try_start_12
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1128
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v2, 0x4215999a    # 37.4f

    mul-float/2addr v1, v2

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v2, 0x10

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1129
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 1130
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1131
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    new-instance v5, Landroid/graphics/RectF;

    int-to-float v6, v1

    const/4 v7, 0x0

    invoke-direct {v5, v7, v7, v6, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v7, 0x3e65119d    # 0.2237f

    mul-float/2addr v7, v6

    invoke-static {v4, v5, v7}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    move-result-object v4

    .line 1132
    invoke-virtual {v3, v4}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1133
    instance-of v4, v0, Landroid/graphics/drawable/AdaptiveIconDrawable;

    const/4 v5, -0x1

    if-eqz v4, :cond_83

    .line 1134
    check-cast v0, Landroid/graphics/drawable/AdaptiveIconDrawable;

    .line 1135
    const/high16 v4, 0x40800000    # 4.0f

    div-float/2addr v6, v4

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 1136
    invoke-virtual {v0}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    .line 1137
    invoke-virtual {v0}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1138
    if-eqz v6, :cond_75

    .line 1139
    neg-int v5, v4

    add-int v7, v1, v4

    invoke-virtual {v6, v5, v5, v7, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1140
    invoke-virtual {v6, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_78

    .line 1142
    :cond_75
    invoke-virtual {v3, v5}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 1144
    :goto_78
    if-eqz v0, :cond_82

    .line 1145
    neg-int v5, v4

    add-int/2addr v1, v4

    invoke-virtual {v0, v5, v5, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1146
    invoke-virtual {v0, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1148
    :cond_82
    goto :goto_8d

    .line 1150
    :cond_83
    invoke-virtual {v3, v5}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 1151
    const/4 v4, 0x0

    invoke-virtual {v0, v4, v4, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1152
    invoke-virtual {v0, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_8d
    .catchall {:try_start_12 .. :try_end_8d} :catchall_8e

    .line 1156
    :goto_8d
    goto :goto_90

    .line 1154
    :catchall_8e
    move-exception v0

    .line 1155
    const/4 v2, 0x0

    .line 1157
    :goto_90
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1158
    return-object v2
.end method

.method private static id(Landroid/view/View;Ljava/lang/String;)I
    .registers 4

    .line 710
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return p0

    .line 711
    :catchall_13
    move-exception p0

    .line 712
    const/4 p0, 0x0

    return p0
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .registers 11

    .line 446
    const-string v0, "notification center: "

    const-string v1, "dispatchTouchEvent"

    sget-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->hooked:Z

    if-eqz v2, :cond_9

    return-void

    .line 447
    :cond_9
    const/4 v2, 0x1

    sput-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->hooked:Z

    .line 449
    const/4 v2, 0x0

    :try_start_d
    const-string v3, "com.android.systemui.statusbar.NotificationListener"

    invoke-static {v3, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 450
    new-instance v4, Ldev/flexy/controlcenter/NotifCenter$3;

    invoke-direct {v4}, Ldev/flexy/controlcenter/NotifCenter$3;-><init>()V

    .line 463
    invoke-static {v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->size()I

    move-result v5

    .line 464
    const-string v6, "onListenerConnected"

    const-string v7, "onNotificationPosted"

    const-string v8, "onNotificationRemoved"

    const-string v9, "onNotificationRankingUpdate"

    filled-new-array {v6, v7, v8, v9}, [Ljava/lang/String;

    move-result-object v6

    move v7, v2

    :goto_2d
    const/4 v8, 0x4

    if-ge v7, v8, :cond_3e

    aget-object v8, v6, v7

    .line 466
    invoke-static {v3, v8, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->size()I

    move-result v8

    add-int/2addr v5, v8

    .line 464
    add-int/lit8 v7, v7, 0x1

    goto :goto_2d

    .line 468
    :cond_3e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " listener hooks"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_58
    .catchall {:try_start_d .. :try_end_58} :catchall_59

    .line 471
    goto :goto_5f

    .line 469
    :catchall_59
    move-exception v3

    .line 470
    const-string v4, "notification center: no com.android.systemui.statusbar.NotificationListener"

    invoke-static {v4, v3}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 476
    :goto_5f
    :try_start_5f
    const-string v3, "com.android.systemui.shade.NotificationShadeWindowView"

    invoke-static {v3, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 477
    new-instance v4, Ldev/flexy/controlcenter/NotifCenter$4;

    invoke-direct {v4}, Ldev/flexy/controlcenter/NotifCenter$4;-><init>()V

    invoke-static {v3, v1, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v3

    .line 490
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    .line 491
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " touch hooks"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_8c
    .catchall {:try_start_5f .. :try_end_8c} :catchall_8d

    .line 494
    goto :goto_93

    .line 492
    :catchall_8d
    move-exception v0

    .line 493
    const-string v3, "notification center: no com.android.systemui.shade.NotificationShadeWindowView"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 498
    :goto_93
    :try_start_93
    const-string v0, "com.android.systemui.statusbar.notification.stack.NotificationStackScrollLayout"

    invoke-static {v0, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 499
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$5;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$5;-><init>()V

    .line 508
    invoke-static {p0, v1, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 509
    const-string v1, "onInterceptTouchEvent"

    invoke-static {p0, v1, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 510
    const-string v1, "onTouchEvent"

    invoke-static {p0, v1, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_ab
    .catchall {:try_start_93 .. :try_end_ab} :catchall_ac

    .line 513
    goto :goto_b2

    .line 511
    :catchall_ac
    move-exception p0

    .line 512
    const-string v0, "notification center: no com.android.systemui.statusbar.notification.stack.NotificationStackScrollLayout"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 514
    :goto_b2
    return-void
.end method

.method private label(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1113
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 1114
    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 1115
    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 1116
    if-eqz p1, :cond_18

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_19

    :cond_18
    return-object v0

    .line 1117
    :catchall_19
    move-exception p1

    .line 1118
    return-object v0
.end method

.method private layoutRows()V
    .registers 20

    .line 1164
    move-object/from16 v7, p0

    const/4 v8, 0x1

    iput-boolean v8, v7, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1165
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1166
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    .line 1167
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v9

    .line 1168
    if-lez v0, :cond_247

    if-gtz v9, :cond_18

    goto/16 :goto_247

    .line 1169
    :cond_18
    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    if-lez v1, :cond_1f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    goto :goto_20

    :cond_1f
    move v1, v0

    :goto_20
    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    if-lez v2, :cond_27

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    goto :goto_28

    :cond_27
    move v2, v9

    :goto_28
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x43c48000    # 393.0f

    div-float/2addr v1, v2

    iput v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    .line 1170
    int-to-float v0, v0

    const/high16 v1, 0x41d80000    # 27.0f

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    .line 1171
    const/high16 v1, 0x44020000    # 520.0f

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iput v1, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    .line 1172
    const v1, 0x415547ae    # 13.33f

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr v2, v0

    iput v2, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    .line 1173
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    add-float/2addr v0, v1

    iput v0, v7, Ldev/flexy/controlcenter/NotifCenter;->right:F

    .line 1174
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->fonts()V

    .line 1175
    const/high16 v0, 0x42680000    # 58.0f

    invoke-direct {v7, v0}, Ldev/flexy/controlcenter/NotifCenter;->sy(F)F

    move-result v4

    const/high16 v0, 0x42300000    # 44.0f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v1, v0

    const/4 v6, 0x0

    const/4 v1, 0x0

    const-string v2, "header"

    const/4 v3, -0x1

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    .line 1176
    const/high16 v0, 0x42ee0000    # 119.0f

    invoke-direct {v7, v0}, Ldev/flexy/controlcenter/NotifCenter;->sy(F)F

    move-result v4

    const v0, 0x41fa6666    # 31.3f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v1, v0

    const/4 v1, 0x1

    const-string v2, "seg"

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    .line 1177
    const v0, 0x43269eb8    # 166.62f

    invoke-direct {v7, v0}, Ldev/flexy/controlcenter/NotifCenter;->sy(F)F

    move-result v4

    .line 1178
    nop

    .line 1179
    nop

    .line 1180
    invoke-static {}, Ldev/flexy/controlcenter/Media;->has()Z

    move-result v0

    const/4 v10, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_af

    .line 1181
    const v0, 0x431cfae1    # 156.98f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v1, v0

    const/4 v6, 0x0

    const/4 v1, 0x2

    const-string v2, "media"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v4

    .line 1182
    const/4 v3, 0x2

    move v0, v8

    goto :goto_b0

    .line 1180
    :cond_af
    move v0, v10

    .line 1184
    :goto_b0
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 1185
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_bb
    :goto_bb
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v5, v7, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v6, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_bb

    invoke-interface {v11, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_bb

    .line 1186
    :cond_d5
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v7, v2}, Ldev/flexy/controlcenter/NotifCenter;->measure(Ldev/flexy/controlcenter/NotifCenter$Item;)V

    goto :goto_d9

    .line 1187
    :cond_e9
    sget v1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    const v13, 0x41f4cccd    # 30.6f

    const/4 v14, 0x0

    if-ne v1, v8, :cond_12d

    .line 1188
    nop

    :goto_f2
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v1

    if-ge v10, v1, :cond_20f

    .line 1189
    if-eqz v0, :cond_105

    if-nez v10, :cond_fe

    move v0, v13

    goto :goto_101

    :cond_fe
    const v0, 0x40e9999a    # 7.3f

    :goto_101
    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v1

    goto :goto_106

    :cond_105
    move v0, v14

    :goto_106
    add-float/2addr v4, v0

    .line 1190
    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    add-int/lit8 v15, v3, 0x1

    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ldev/flexy/controlcenter/NotifCenter$Item;

    const/4 v1, 0x3

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v4

    .line 1191
    nop

    .line 1188
    add-int/lit8 v10, v10, 0x1

    move v0, v8

    move v3, v15

    goto :goto_f2

    .line 1194
    :cond_12d
    move v15, v10

    :goto_12e
    const/4 v1, 0x4

    if-gt v15, v1, :cond_20f

    .line 1195
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1196
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_13a
    :goto_13a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_14e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v12, v5, Ldev/flexy/controlcenter/NotifCenter$Item;->group:I

    if-ne v12, v15, :cond_13a

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13a

    .line 1197
    :cond_14e
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_156

    goto/16 :goto_20b

    .line 1198
    :cond_156
    if-ne v15, v1, :cond_1c7

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v8, :cond_1c7

    iget-boolean v2, v7, Ldev/flexy/controlcenter/NotifCenter;->stackOpen:Z

    if-nez v2, :cond_1c7

    .line 1199
    if-eqz v0, :cond_168

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v13

    goto :goto_169

    :cond_168
    move v0, v14

    :goto_169
    add-float/2addr v4, v0

    .line 1200
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$Row;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$Row;-><init>()V

    .line 1201
    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    .line 1202
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stack:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    .line 1203
    add-int/lit8 v1, v3, 0x1

    iput v3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    .line 1204
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 1205
    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/NotifCenter$Item;

    iput-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 1206
    iput-object v6, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    .line 1207
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v8

    const/4 v3, 0x3

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1208
    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v3, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sget-object v5, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    sub-int/2addr v2, v8

    aget v2, v5, v2

    iget v5, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v5

    add-float/2addr v3, v2

    iput v3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    .line 1209
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1210
    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v4, v0

    .line 1211
    nop

    .line 1212
    move v3, v1

    move v0, v8

    goto :goto_20b

    .line 1214
    :cond_1c7
    move v12, v10

    :goto_1c8
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    if-ge v12, v1, :cond_20b

    .line 1215
    if-eqz v0, :cond_1db

    if-nez v12, :cond_1d4

    move v0, v13

    goto :goto_1d7

    :cond_1d4
    const v0, 0x40e9999a    # 7.3f

    :goto_1d7
    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v1

    goto :goto_1dc

    :cond_1db
    move v0, v14

    :goto_1dc
    add-float/2addr v4, v0

    .line 1216
    invoke-interface {v6, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    add-int/lit8 v16, v3, 0x1

    invoke-interface {v6, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    invoke-interface {v6, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Ldev/flexy/controlcenter/NotifCenter$Item;

    const/4 v1, 0x3

    move-object/from16 v0, p0

    move-object/from16 v18, v6

    move-object/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v4

    .line 1217
    nop

    .line 1214
    add-int/lit8 v12, v12, 0x1

    move v0, v8

    move/from16 v3, v16

    move-object/from16 v6, v18

    goto :goto_1c8

    .line 1194
    :cond_20b
    :goto_20b
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_12e

    .line 1221
    :cond_20f
    if-nez v0, :cond_227

    const/high16 v0, 0x42080000    # 34.0f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float/2addr v4, v1

    const/high16 v0, 0x42200000    # 40.0f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v1, v0

    const/4 v6, 0x0

    const/4 v1, 0x5

    const-string v2, "empty"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v4

    .line 1222
    :cond_227
    const/high16 v0, 0x42400000    # 48.0f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float/2addr v4, v1

    .line 1223
    int-to-float v0, v9

    sub-float/2addr v4, v0

    invoke-static {v14, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v7, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    .line 1224
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v14, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v7, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 1225
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->settleRows()V

    .line 1226
    return-void

    .line 1168
    :cond_247
    :goto_247
    return-void
.end method

.method private litShader(FF)Landroid/graphics/LinearGradient;
    .registers 19

    .line 1741
    move-object/from16 v0, p0

    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_9

    const/4 v0, 0x0

    return-object v0

    .line 1742
    :cond_9
    const/high16 v1, 0x40800000    # 4.0f

    mul-float v2, p1, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x18

    shl-long/2addr v2, v4

    mul-float v1, v1, p2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-long v4, v1

    or-long v9, v2, v4

    .line 1743
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/LinearGradient;

    .line 1744
    if-eqz v1, :cond_2d

    return-object v1

    .line 1745
    :cond_2d
    const/4 v1, 0x5

    new-array v2, v1, [F

    fill-array-data v2, :array_a8

    .line 1746
    new-array v3, v1, [F

    fill-array-data v3, :array_b6

    .line 1747
    new-array v4, v1, [F

    fill-array-data v4, :array_c4

    .line 1748
    nop

    .line 1749
    const/16 v5, 0xa

    new-array v6, v5, [I

    .line 1750
    new-array v7, v5, [F

    .line 1751
    nop

    .line 1752
    const/4 v8, 0x0

    :goto_46
    if-ge v8, v1, :cond_7e

    .line 1753
    aget v11, v2, v8

    mul-float v11, v11, p2

    div-float v11, v11, p1

    const/high16 v12, 0x3f000000    # 0.5f

    invoke-static {v12, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    aput v11, v7, v8

    .line 1754
    aget v11, v3, v8

    const/high16 v13, 0x3f400000    # 0.75f

    mul-float/2addr v11, v13

    invoke-static {v11}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v11

    aput v11, v6, v8

    .line 1755
    rsub-int/lit8 v11, v8, 0x9

    .line 1756
    aget v14, v2, v8

    mul-float v14, v14, p2

    div-float v14, v14, p1

    const/high16 v15, 0x3f800000    # 1.0f

    sub-float/2addr v15, v14

    invoke-static {v12, v15}, Ljava/lang/Math;->max(FF)F

    move-result v12

    aput v12, v7, v11

    .line 1757
    aget v12, v4, v8

    mul-float/2addr v12, v13

    invoke-static {v12}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v12

    aput v12, v6, v11

    .line 1752
    add-int/lit8 v8, v8, 0x1

    goto :goto_46

    .line 1759
    :cond_7e
    const/4 v1, 0x1

    :goto_7f
    if-ge v1, v5, :cond_90

    aget v2, v7, v1

    add-int/lit8 v3, v1, -0x1

    aget v3, v7, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    aput v2, v7, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_7f

    .line 1760
    :cond_90
    new-instance v11, Landroid/graphics/LinearGradient;

    const/4 v4, 0x0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, v11

    move/from16 v5, p1

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 1761
    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1762
    return-object v11

    nop

    :array_a8
    .array-data 4
        0x0
        0x3d9ba5e3    # 0.076f
        0x3e960419    # 0.293f
        0x3f1df3b6    # 0.617f
        0x3f333333    # 0.7f
    .end array-data

    :array_b6
    .array-data 4
        0x3f800000    # 1.0f
        0x3f6147ae    # 0.88f
        0x3eeb851f    # 0.46f
        0x3ca3d70a    # 0.02f
        0x0
    .end array-data

    :array_c4
    .array-data 4
        0x3f451eb8    # 0.77f
        0x3eb851ec    # 0.36f
        0x3e19999a    # 0.15f
        0x0
        0x0
    .end array-data
.end method

.method private locate()V
    .registers 6

    .line 812
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->place()V

    .line 813
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 814
    if-eqz v0, :cond_19

    .line 815
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 816
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 817
    iget v0, v1, Landroid/graphics/Point;->x:I

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    .line 818
    iget v0, v1, Landroid/graphics/Point;->y:I

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    .line 820
    :cond_19
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    if-gtz v0, :cond_23

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    .line 821
    :cond_23
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    if-gtz v0, :cond_2d

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    .line 822
    :cond_2d
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_55

    .line 824
    :try_start_34
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "status_bar_height"

    const-string v3, "dimen"

    const-string v4, "android"

    invoke-virtual {v0, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 825
    if-eqz v0, :cond_4e

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    goto :goto_4f

    :cond_4e
    move v0, v1

    :goto_4f
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F
    :try_end_51
    .catchall {:try_start_34 .. :try_end_51} :catchall_52

    .line 828
    goto :goto_55

    .line 826
    :catchall_52
    move-exception v0

    .line 827
    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    .line 830
    :cond_55
    :goto_55
    return-void
.end method

.method private measure(Ldev/flexy/controlcenter/NotifCenter$Item;)V
    .registers 8

    .line 1335
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const v1, 0x4277999a    # 61.9f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    const v1, 0x41766666    # 15.4f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    .line 1336
    iget-wide v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->when:J

    invoke-direct {p0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->when(J)Ljava/lang/String;

    move-result-object v1

    .line 1337
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 1338
    iget-object v2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-eqz v2, :cond_29

    iget-object v2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    goto :goto_2b

    :cond_29
    const-string v2, ""

    :goto_2b
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    sub-float v1, v0, v1

    .line 1339
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 1338
    invoke-static {v2, v3, v1, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 1339
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->titleShown:Ljava/lang/String;

    .line 1340
    const/4 v1, 0x0

    iput-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    .line 1341
    nop

    .line 1342
    iget-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    const/4 v2, 0x1

    if-eqz v1, :cond_91

    .line 1343
    iget-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    iget-object v3, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    .line 1344
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v5, 0xa

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1343
    const/4 v5, 0x0

    invoke-static {v1, v5, v3, v4, v0}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 1345
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 1346
    invoke-virtual {v0, v1}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 1347
    invoke-virtual {v0, v5}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->lineExtra:F

    .line 1348
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v3}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    .line 1349
    invoke-virtual {v0, v1}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 1350
    invoke-virtual {v0}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v0

    iput-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    .line 1351
    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    invoke-virtual {v0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_92

    .line 1342
    :cond_91
    move v0, v2

    .line 1353
    :goto_92
    sub-int/2addr v0, v2

    int-to-float v0, v0

    const v1, 0x418f3333    # 17.9f

    mul-float/2addr v0, v1

    const v1, 0x42828a3d    # 65.27f

    add-float/2addr v0, v1

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v1

    iput v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    .line 1354
    return-void
.end method

.method private mediaTap(FF)V
    .registers 8

    .line 2207
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    .line 2208
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v0, v1

    .line 2209
    const/high16 v2, 0x42c80000    # 100.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    cmpl-float p2, p2, v3

    if-ltz p2, :cond_6c

    .line 2210
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v2, 0x42933333    # 73.6f

    mul-float/2addr p2, v2

    sub-float p2, v1, p2

    sub-float p2, p1, p2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v4, 0x41f00000    # 30.0f

    mul-float/2addr v3, v4

    cmpg-float p2, p2, v3

    if-gez p2, :cond_2a

    .line 2211
    invoke-static {}, Ldev/flexy/controlcenter/Media;->previous()V

    goto :goto_68

    .line 2212
    :cond_2a
    sub-float p2, p1, v1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v4

    cmpg-float p2, p2, v3

    if-gez p2, :cond_3b

    .line 2213
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playPause()V

    goto :goto_68

    .line 2214
    :cond_3b
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr p2, v2

    add-float/2addr v1, p2

    sub-float p2, p1, v1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v4

    cmpg-float p2, p2, v1

    if-gez p2, :cond_50

    .line 2215
    invoke-static {}, Ldev/flexy/controlcenter/Media;->next()V

    goto :goto_68

    .line 2216
    :cond_50
    const/high16 p2, 0x42500000    # 52.0f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, p2

    sub-float/2addr v0, v1

    cmpl-float p1, p1, v0

    if-lez p1, :cond_68

    .line 2218
    :try_start_5a
    invoke-static {}, Ldev/flexy/controlcenter/Media;->packageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/flexy/controlcenter/Launch;->mediaOutput(Ljava/lang/String;)V
    :try_end_61
    .catchall {:try_start_5a .. :try_end_61} :catchall_62

    .line 2221
    goto :goto_68

    .line 2219
    :catchall_62
    move-exception p1

    .line 2220
    const-string p2, "notification center: output"

    invoke-static {p2, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2223
    :cond_68
    :goto_68
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 2224
    return-void

    .line 2226
    :cond_6c
    invoke-static {}, Ldev/flexy/controlcenter/Media;->controller()Landroid/media/session/MediaController;

    move-result-object p1

    .line 2227
    if-eqz p1, :cond_77

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionActivity()Landroid/app/PendingIntent;

    move-result-object p1

    goto :goto_78

    :cond_77
    const/4 p1, 0x0

    .line 2228
    :goto_78
    if-eqz p1, :cond_7d

    .line 2229
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->send(Landroid/app/PendingIntent;)V

    .line 2231
    :cond_7d
    return-void
.end method

.method private static motionChild(Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 6

    .line 730
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_26

    .line 731
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 732
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    :goto_f
    if-eqz v2, :cond_23

    .line 733
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".MotionLayout"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1e

    return-object v1

    .line 732
    :cond_1e
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    goto :goto_f

    .line 730
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 736
    :cond_26
    const/4 p0, 0x0

    return-object p0
.end method

.method private static observe(Landroid/content/Context;)V
    .registers 6

    .line 631
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->observing:Z

    if-eqz v0, :cond_5

    return-void

    .line 632
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->observing:Z

    .line 633
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->readSetting(Landroid/content/Context;)V

    .line 635
    :try_start_b
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->SETTINGS:Landroid/net/Uri;

    new-instance v3, Ldev/flexy/controlcenter/NotifCenter$7;

    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    invoke-direct {v3, v4, p0}, Ldev/flexy/controlcenter/NotifCenter$7;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_1b
    .catchall {:try_start_b .. :try_end_1b} :catchall_1c

    .line 645
    goto :goto_22

    .line 643
    :catchall_1c
    move-exception p0

    .line 644
    const-string v0, "notification center: settings"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 646
    :goto_22
    return-void
.end method

.method private offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F
    .registers 3

    .line 1503
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    .line 1504
    if-eqz p1, :cond_11

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    goto :goto_12

    :cond_11
    const/4 p1, 0x0

    :goto_12
    return p1
.end method

.method private open(Ldev/flexy/controlcenter/NotifCenter$Item;)V
    .registers 3

    .line 2234
    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->intent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_a

    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->intent:Landroid/app/PendingIntent;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->send(Landroid/app/PendingIntent;)V

    goto :goto_d

    .line 2235
    :cond_a
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 2236
    :goto_d
    iget-boolean v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->autoCancel:Z

    if-eqz v0, :cond_1a

    iget-boolean v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v0, :cond_1a

    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V

    .line 2237
    :cond_1a
    return-void
.end method

.method private owns(FFF)Z
    .registers 7

    .line 574
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    const/4 v2, 0x0

    if-ltz v1, :cond_25

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-gtz p1, :cond_25

    cmpg-float p1, p2, v0

    if-ltz p1, :cond_25

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result p1

    int-to-float p1, p1

    cmpl-float p1, p2, p1

    if-lez p1, :cond_1d

    goto :goto_25

    .line 575
    :cond_1d
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    cmpl-float p1, p3, p1

    if-lez p1, :cond_24

    const/4 v2, 0x1

    :cond_24
    return v2

    .line 574
    :cond_25
    :goto_25
    return v2
.end method

.method private paint(Landroid/graphics/Canvas;FJ)V
    .registers 23

    .line 1425
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-direct/range {p0 .. p4}, Ldev/flexy/controlcenter/NotifCenter;->drawBackdrop(Landroid/graphics/Canvas;FJ)V

    .line 1426
    const/high16 v9, 0x42480000    # 50.0f

    div-float v0, p2, v9

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v0

    invoke-direct {v7, v8, v0}, Ldev/flexy/controlcenter/NotifCenter;->drawStatus(Landroid/graphics/Canvas;F)V

    .line 1427
    move-wide/from16 v10, p3

    invoke-direct {v7, v10, v11}, Ldev/flexy/controlcenter/NotifCenter;->headerText(J)V

    .line 1428
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v12

    .line 1429
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    const/4 v13, 0x0

    cmpl-float v0, v0, v13

    if-lez v0, :cond_35

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v8, v13, v0, v1, v2}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 1430
    :cond_35
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    neg-float v0, v0

    invoke-virtual {v8, v13, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1431
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1432
    const/4 v14, 0x0

    move v15, v14

    :goto_42
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v15, v0, :cond_12d

    .line 1433
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 1434
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 1435
    if-eqz v1, :cond_61

    aget v2, v1, v14

    goto :goto_63

    :cond_61
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    :goto_63
    move v4, v2

    .line 1436
    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_6c

    const/4 v3, 0x2

    aget v1, v1, v3

    goto :goto_6d

    :cond_6c
    move v1, v2

    .line 1437
    :goto_6d
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-nez v3, :cond_78

    .line 1438
    invoke-direct/range {p0 .. p2}, Ldev/flexy/controlcenter/NotifCenter;->drawHeader(Landroid/graphics/Canvas;F)V

    .line 1439
    move/from16 v16, v13

    goto/16 :goto_126

    .line 1441
    :cond_78
    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    sub-float v3, v4, v3

    .line 1442
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v5

    int-to-float v5, v5

    cmpl-float v5, v3, v5

    if-gtz v5, :cond_124

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v3, v5

    const/high16 v5, 0x42a00000    # 80.0f

    iget v6, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v5

    add-float/2addr v3, v6

    cmpg-float v3, v3, v13

    if-gez v3, :cond_96

    move/from16 v16, v13

    goto/16 :goto_126

    .line 1443
    :cond_96
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    invoke-static {v3}, Ldev/flexy/controlcenter/NotifCenter;->start(I)F

    move-result v3

    sub-float v3, p2, v3

    .line 1444
    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_a6

    const/high16 v5, 0x428c0000    # 70.0f

    goto :goto_a7

    :cond_a6
    move v5, v9

    .line 1445
    :goto_a7
    const/high16 v6, 0x447a0000    # 1000.0f

    cmpl-float v6, p2, v6

    if-ltz v6, :cond_af

    move v13, v1

    goto :goto_c4

    .line 1446
    :cond_af
    const/high16 v16, 0x41f00000    # 30.0f

    cmpg-float v17, v3, v16

    if-gtz v17, :cond_b7

    move v2, v13

    goto :goto_c2

    :cond_b7
    sub-float v14, v3, v16

    neg-float v14, v14

    div-float/2addr v14, v5

    float-to-double v13, v14

    invoke-static {v13, v14}, Ljava/lang/Math;->exp(D)D

    move-result-wide v13

    double-to-float v5, v13

    sub-float/2addr v2, v5

    :goto_c2
    mul-float/2addr v1, v2

    move v13, v1

    .line 1447
    :goto_c4
    const v1, 0x3b449ba6    # 0.003f

    cmpg-float v1, v13, v1

    if-gtz v1, :cond_ce

    const/16 v16, 0x0

    goto :goto_126

    .line 1448
    :cond_ce
    if-ltz v6, :cond_d2

    const/4 v1, 0x0

    goto :goto_da

    :cond_d2
    invoke-static {v3}, Ldev/flexy/controlcenter/NotifCenter;->spring(F)F

    move-result v1

    mul-float/2addr v1, v9

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    .line 1449
    :goto_da
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v14

    .line 1450
    const/4 v6, 0x0

    invoke-virtual {v8, v6, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1451
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    packed-switch v1, :pswitch_data_132

    .line 1465
    move/from16 v16, v6

    invoke-direct {v7, v8, v4, v13}, Ldev/flexy/controlcenter/NotifCenter;->drawEmpty(Landroid/graphics/Canvas;FF)V

    goto :goto_120

    .line 1462
    :pswitch_ed
    invoke-direct {v7, v8, v0, v4, v13}, Ldev/flexy/controlcenter/NotifCenter;->drawStack(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V

    .line 1463
    move/from16 v16, v6

    goto :goto_120

    .line 1459
    :pswitch_f3
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v7, v0}, Ldev/flexy/controlcenter/NotifCenter;->offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v0

    add-float v3, v1, v0

    iget v5, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v16, v6

    move v6, v13

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V

    .line 1460
    goto :goto_120

    .line 1456
    :pswitch_10c
    move/from16 v16, v6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v4

    move v3, v13

    move-wide/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->drawMedia(Landroid/graphics/Canvas;FFJ)V

    .line 1457
    goto :goto_120

    .line 1453
    :pswitch_11a
    move/from16 v16, v6

    invoke-direct {v7, v8, v4, v13}, Ldev/flexy/controlcenter/NotifCenter;->drawSeg(Landroid/graphics/Canvas;FF)V

    .line 1454
    nop

    .line 1468
    :goto_120
    invoke-virtual {v8, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_126

    .line 1442
    :cond_124
    move/from16 v16, v13

    .line 1432
    :goto_126
    add-int/lit8 v15, v15, 0x1

    move/from16 v13, v16

    const/4 v14, 0x0

    goto/16 :goto_42

    .line 1470
    :cond_12d
    invoke-virtual {v8, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1471
    return-void

    nop

    :pswitch_data_132
    .packed-switch 0x1
        :pswitch_11a
        :pswitch_10c
        :pswitch_f3
        :pswitch_ed
    .end packed-switch
.end method

.method private place()V
    .registers 4

    .line 802
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->loc:[I

    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->getLocationOnScreen([I)V

    .line 803
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->loc:[I

    aget v1, v1, v0

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    .line 804
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->loc:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_14

    .line 808
    goto :goto_19

    .line 805
    :catchall_14
    move-exception v1

    .line 806
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    .line 807
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    .line 809
    :goto_19
    return-void
.end method

.method private static readSetting(Landroid/content/Context;)V
    .registers 7

    .line 649
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->VALUES:Landroid/net/Uri;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_3c

    .line 650
    if-eqz p0, :cond_36

    :try_start_10
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 651
    const-string v0, "notif_center"

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 652
    if-ltz v0, :cond_36

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-eqz v0, :cond_26

    const/4 v0, 0x1

    goto :goto_27

    :cond_26
    const/4 v0, 0x0

    :goto_27
    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->enabled:Z
    :try_end_29
    .catchall {:try_start_10 .. :try_end_29} :catchall_2a

    goto :goto_36

    .line 649
    :catchall_2a
    move-exception v0

    if-eqz p0, :cond_35

    :try_start_2d
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_31

    goto :goto_35

    :catchall_31
    move-exception p0

    :try_start_32
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_35
    :goto_35
    throw v0

    .line 654
    :cond_36
    :goto_36
    if-eqz p0, :cond_3b

    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3b
    .catchall {:try_start_32 .. :try_end_3b} :catchall_3c

    .line 656
    :cond_3b
    goto :goto_3d

    .line 654
    :catchall_3c
    move-exception p0

    .line 657
    :goto_3d
    return-void
.end method

.method private static registerSymbols()V
    .registers 3

    .line 426
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->registered:Z

    if-eqz v0, :cond_5

    return-void

    .line 427
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->registered:Z

    .line 429
    :try_start_8
    const-string v0, "nc.star"

    const-string v1, "star.fill"

    const v2, 0x1002c3

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 430
    const-string v0, "nc.xmark"

    const-string v1, "xmark"

    const v2, 0x100184

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_1d

    .line 433
    goto :goto_23

    .line 431
    :catchall_1d
    move-exception v0

    .line 432
    const-string v1, "notification center: symbols"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 434
    :goto_23
    return-void
.end method

.method private release(Ldev/flexy/controlcenter/NotifCenter$Item;FF)V
    .registers 7

    .line 2084
    iget-boolean v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v0, :cond_2d

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const v2, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_2b

    .line 2085
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x44610000    # 900.0f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2d

    invoke-static {p3}, Ljava/lang/Math;->signum(F)F

    move-result v0

    invoke-static {p2}, Ljava/lang/Math;->signum(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-nez v0, :cond_2d

    :cond_2b
    const/4 v0, 0x1

    goto :goto_2e

    :cond_2d
    const/4 v0, 0x0

    .line 2086
    :goto_2e
    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_49

    cmpl-float v1, p2, v1

    if-nez v1, :cond_38

    move p2, p3

    :cond_38
    invoke-static {p2}, Ljava/lang/Math;->signum(F)F

    move-result p2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result p3

    int-to-float p3, p3

    const/high16 v1, 0x42200000    # 40.0f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float/2addr p3, v2

    mul-float v1, p2, p3

    :cond_49
    invoke-direct {p0, p1, v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->settle(Ljava/lang/String;FZ)V

    .line 2087
    return-void
.end method

.method private reload()V
    .registers 21

    .line 1005
    move-object/from16 v1, p0

    const/4 v2, 0x0

    iput-boolean v2, v1, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    .line 1006
    iget-object v0, v1, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1007
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    .line 1008
    if-nez v0, :cond_11

    .line 1009
    iput-boolean v2, v1, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1010
    return-void

    .line 1013
    :cond_11
    nop

    .line 1015
    :try_start_12
    invoke-virtual {v0}, Landroid/service/notification/NotificationListenerService;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v4

    .line 1016
    invoke-virtual {v0}, Landroid/service/notification/NotificationListenerService;->getCurrentRanking()Landroid/service/notification/NotificationListenerService$RankingMap;

    move-result-object v0
    :try_end_1a
    .catchall {:try_start_12 .. :try_end_1a} :catchall_20

    .line 1020
    move-object/from16 v19, v4

    move-object v4, v0

    move-object/from16 v0, v19

    goto :goto_28

    .line 1017
    :catchall_20
    move-exception v0

    .line 1018
    const-string v4, "notification center: read"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1019
    const/4 v0, 0x0

    const/4 v4, 0x0

    .line 1021
    :goto_28
    if-nez v0, :cond_2c

    new-array v0, v2, [Landroid/service/notification/StatusBarNotification;

    :cond_2c
    move-object v5, v0

    .line 1022
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 1023
    array-length v0, v5

    move v7, v2

    :goto_34
    if-ge v7, v0, :cond_4c

    aget-object v8, v5, v7

    .line 1024
    invoke-virtual {v8}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v9

    iget v9, v9, Landroid/app/Notification;->flags:I

    and-int/lit16 v9, v9, 0x200

    if-nez v9, :cond_49

    .line 1025
    invoke-virtual {v8}, Landroid/service/notification/StatusBarNotification;->getGroupKey()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1023
    :cond_49
    add-int/lit8 v7, v7, 0x1

    goto :goto_34

    .line 1028
    :cond_4c
    new-instance v7, Landroid/service/notification/NotificationListenerService$Ranking;

    invoke-direct {v7}, Landroid/service/notification/NotificationListenerService$Ranking;-><init>()V

    .line 1029
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 1030
    array-length v10, v5

    move v11, v2

    :goto_57
    if-ge v11, v10, :cond_14a

    aget-object v0, v5, v11

    .line 1032
    :try_start_5b
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v12

    .line 1033
    iget-object v13, v12, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 1034
    if-eqz v13, :cond_6d

    const-string v14, "android.mediaSession"

    invoke-virtual {v13, v14}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_6d

    goto/16 :goto_146

    .line 1035
    :cond_6d
    iget v14, v12, Landroid/app/Notification;->flags:I

    and-int/lit16 v14, v14, 0x200

    if-eqz v14, :cond_7f

    .line 1036
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getGroupKey()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v6, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_7f

    .line 1037
    goto/16 :goto_146

    .line 1039
    :cond_7f
    if-eqz v4, :cond_8d

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v4, v15, v7}, Landroid/service/notification/NotificationListenerService$RankingMap;->getRanking(Ljava/lang/String;Landroid/service/notification/NotificationListenerService$Ranking;)Z

    move-result v15

    if-eqz v15, :cond_8d

    const/4 v15, 0x1

    goto :goto_8e

    :cond_8d
    move v15, v2

    .line 1040
    :goto_8e
    if-eqz v15, :cond_98

    invoke-virtual {v7}, Landroid/service/notification/NotificationListenerService$Ranking;->isSuspended()Z

    move-result v16

    if-eqz v16, :cond_98

    goto/16 :goto_146

    .line 1041
    :cond_98
    new-instance v3, Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v3}, Ldev/flexy/controlcenter/NotifCenter$Item;-><init>()V

    .line 1042
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    .line 1043
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    .line 1044
    const-string v14, "android.title"

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    .line 1045
    const-string v14, "android.text"

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 1046
    iget-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-nez v14, :cond_c5

    const-string v14, "android.bigText"

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 1047
    :cond_c5
    iget-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-nez v14, :cond_d1

    const-string v14, "android.subText"

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 1048
    :cond_d1
    iget-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-nez v13, :cond_e1

    iget-object v13, v12, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    if-eqz v13, :cond_e1

    iget-object v13, v12, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    invoke-interface {v13}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v13

    iput-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 1049
    :cond_e1
    iget-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-nez v13, :cond_ed

    iget-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    invoke-direct {v1, v13}, Ldev/flexy/controlcenter/NotifCenter;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    .line 1050
    :cond_ed
    iget-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-nez v13, :cond_f6

    iget-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-nez v13, :cond_f6

    goto :goto_146

    .line 1051
    :cond_f6
    iget-wide v13, v12, Landroid/app/Notification;->when:J

    const-wide/16 v17, 0x0

    cmp-long v13, v13, v17

    if-lez v13, :cond_10c

    iget-wide v13, v12, Landroid/app/Notification;->when:J

    const-wide/32 v17, 0xea60

    add-long v17, v8, v17

    cmp-long v13, v13, v17

    if-gtz v13, :cond_10c

    iget-wide v13, v12, Landroid/app/Notification;->when:J

    goto :goto_110

    :cond_10c
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v13

    :goto_110
    iput-wide v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->when:J

    .line 1052
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->isClearable()Z

    move-result v13

    iput-boolean v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    .line 1053
    iget v13, v12, Landroid/app/Notification;->flags:I

    and-int/lit8 v13, v13, 0x10

    if-eqz v13, :cond_120

    const/4 v14, 0x1

    goto :goto_121

    :cond_120
    move v14, v2

    :goto_121
    iput-boolean v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->autoCancel:Z

    .line 1054
    iget-object v13, v12, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    iput-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->intent:Landroid/app/PendingIntent;

    .line 1055
    if-eqz v15, :cond_12b

    move-object v13, v7

    goto :goto_12c

    :cond_12b
    const/4 v13, 0x0

    :goto_12c
    invoke-static {v0, v12, v13}, Ldev/flexy/controlcenter/NotifCenter;->group(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;Landroid/service/notification/NotificationListenerService$Ranking;)I

    move-result v0

    iput v0, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->group:I

    .line 1056
    iget-object v0, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    invoke-direct {v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->icon(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    .line 1057
    iget-object v0, v1, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_13f
    .catchall {:try_start_5b .. :try_end_13f} :catchall_140

    .line 1060
    goto :goto_146

    .line 1058
    :catchall_140
    move-exception v0

    .line 1059
    const-string v3, "notification center: item"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1030
    :goto_146
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_57

    .line 1062
    :cond_14a
    iget-object v0, v1, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    new-instance v3, Ldev/flexy/controlcenter/NotifCenter$9;

    invoke-direct {v3, v1}, Ldev/flexy/controlcenter/NotifCenter$9;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    invoke-static {v0, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1068
    iput-boolean v2, v1, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1069
    return-void
.end method

.method private requestDisallow(Z)V
    .registers 3

    .line 2062
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 2063
    if-eqz v0, :cond_9

    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 2064
    :cond_9
    return-void
.end method

.method private static route(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 527
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 528
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 529
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_4f

    .line 530
    sput-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 531
    if-eqz v0, :cond_4e

    iget-boolean v4, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v4, :cond_4e

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->isAttachedToWindow()Z

    move-result v4

    if-eqz v4, :cond_4e

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getRootView()Landroid/view/View;

    move-result-object v4

    if-eq v4, p1, :cond_25

    goto :goto_4e

    .line 534
    :cond_25
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    invoke-virtual {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->getLocationOnScreen([I)V

    .line 535
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v4

    sget-object v5, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    aget v5, v5, v3

    int-to-float v5, v5

    sub-float/2addr v4, v5

    .line 536
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v5

    sget-object v6, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    aget v6, v6, v2

    int-to-float v6, v6

    sub-float/2addr v5, v6

    .line 537
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v6

    invoke-direct {v0, v4, v5, v6}, Ldev/flexy/controlcenter/NotifCenter;->owns(FFF)Z

    move-result v4

    if-nez v4, :cond_49

    return v3

    .line 538
    :cond_49
    sput-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 539
    iput-boolean v3, v0, Ldev/flexy/controlcenter/NotifCenter;->passOn:Z

    goto :goto_4f

    .line 532
    :cond_4e
    :goto_4e
    return v3

    .line 541
    :cond_4f
    :goto_4f
    sget-boolean v4, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    if-eqz v4, :cond_b5

    if-eqz v0, :cond_b5

    iget-boolean v4, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-nez v4, :cond_5a

    goto :goto_b5

    .line 545
    :cond_5a
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->AT_WIN:[I

    invoke-virtual {p1, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 546
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    invoke-virtual {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->getLocationOnScreen([I)V

    .line 547
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v4

    .line 548
    sget-object v5, Ldev/flexy/controlcenter/NotifCenter;->AT_WIN:[I

    aget v5, v5, v3

    sget-object v6, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    aget v6, v6, v3

    sub-int/2addr v5, v6

    int-to-float v5, v5

    sget-object v6, Ldev/flexy/controlcenter/NotifCenter;->AT_WIN:[I

    aget v6, v6, v2

    sget-object v7, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    aget v7, v7, v2

    sub-int/2addr v6, v7

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 550
    :try_start_7f
    invoke-virtual {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->onTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_82
    .catchall {:try_start_7f .. :try_end_82} :catchall_b0

    .line 552
    invoke-virtual {v4}, Landroid/view/MotionEvent;->recycle()V

    .line 553
    nop

    .line 554
    iget-boolean v4, v0, Ldev/flexy/controlcenter/NotifCenter;->passOn:Z

    if-eqz v4, :cond_a8

    .line 557
    iput-boolean v3, v0, Ldev/flexy/controlcenter/NotifCenter;->passOn:Z

    .line 558
    sput-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 559
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p2

    .line 560
    invoke-virtual {p2, v3}, Landroid/view/MotionEvent;->setAction(I)V

    .line 562
    :try_start_95
    iget-object p0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->method:Ljava/lang/reflect/Member;

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lde/robv/android/xposed/XposedBridge;->invokeOriginalMethod(Ljava/lang/reflect/Member;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9e
    .catchall {:try_start_95 .. :try_end_9e} :catchall_a3

    .line 564
    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    .line 565
    nop

    .line 566
    return v3

    .line 564
    :catchall_a3
    move-exception p0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    .line 565
    throw p0

    .line 568
    :cond_a8
    if-eq v1, v2, :cond_ad

    const/4 p0, 0x3

    if-ne v1, p0, :cond_af

    :cond_ad
    sput-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 569
    :cond_af
    return v2

    .line 552
    :catchall_b0
    move-exception p0

    invoke-virtual {v4}, Landroid/view/MotionEvent;->recycle()V

    .line 553
    throw p0

    .line 542
    :cond_b5
    :goto_b5
    sput-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 543
    return v3
.end method

.method private rowAt(F)Ldev/flexy/controlcenter/NotifCenter$Row;
    .registers 6

    .line 2075
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 2076
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v3, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 2077
    if-eqz v2, :cond_22

    const/4 v3, 0x0

    aget v2, v2, v3

    goto :goto_24

    :cond_22
    iget v2, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 2078
    :goto_24
    cmpl-float v3, p1, v2

    if-ltz v3, :cond_30

    iget v3, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v2, v3

    cmpg-float v2, p1, v2

    if-gtz v2, :cond_30

    return-object v1

    .line 2079
    :cond_30
    goto :goto_6

    .line 2080
    :cond_31
    const/4 p1, 0x0

    return-object p1
.end method

.method private static say(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .line 437
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->SAID:Ljava/util/Set;

    monitor-enter v0

    .line 438
    :try_start_3
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->SAID:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    monitor-exit v0

    return-void

    .line 439
    :cond_d
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_12

    .line 440
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 441
    return-void

    .line 439
    :catchall_12
    move-exception p0

    :try_start_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw p0
.end method

.method private send(Landroid/app/PendingIntent;)V
    .registers 12

    .line 2240
    nop

    .line 2241
    sget-object v0, Ldev/flexy/controlcenter/Launch;->starter:Ljava/lang/Object;

    .line 2242
    const/4 v1, 0x1

    if-eqz v0, :cond_26

    .line 2244
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "startPendingIntentDismissingKeyguard"

    const-class v4, Landroid/app/PendingIntent;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 2246
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1d
    .catchall {:try_start_6 .. :try_end_1d} :catchall_20

    .line 2247
    nop

    .line 2250
    move v0, v1

    goto :goto_27

    .line 2248
    :catchall_20
    move-exception v0

    .line 2249
    const-string v2, "notification center: starter"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2252
    :cond_26
    const/4 v0, 0x0

    :goto_27
    if-nez v0, :cond_48

    .line 2254
    :try_start_29
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 2255
    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 2257
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v9

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v9}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_41
    .catchall {:try_start_29 .. :try_end_41} :catchall_42

    .line 2260
    goto :goto_48

    .line 2258
    :catchall_42
    move-exception p1

    .line 2259
    const-string v0, "notification center: open"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2262
    :cond_48
    :goto_48
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 2263
    return-void
.end method

.method private setTab(I)V
    .registers 8

    .line 2166
    sget v0, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    if-ne p1, v0, :cond_5

    return-void

    .line 2167
    :cond_5
    sput p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    .line 2168
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 2169
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 2170
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_16

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 2171
    :cond_16
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 2172
    int-to-float p1, p1

    .line 2173
    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_4e

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    .line 2174
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v3, 0x17c

    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 2175
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    new-instance v3, Landroid/view/animation/PathInterpolator;

    const v4, 0x3e99999a    # 0.3f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v0, v0, v5}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 2176
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    new-instance v2, Ldev/flexy/controlcenter/NotifCenter$11;

    invoke-direct {v2, p0, v1, p1}, Ldev/flexy/controlcenter/NotifCenter$11;-><init>(Ldev/flexy/controlcenter/NotifCenter;FF)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2183
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 2184
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 2185
    return-void

    :array_4e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private settle(Ljava/lang/String;FZ)V
    .registers 12

    .line 2090
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 2091
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    move v4, v0

    .line 2092
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_3c

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 2093
    if-eqz p3, :cond_20

    const-wide/16 v1, 0xdc

    goto :goto_22

    :cond_20
    const-wide/16 v1, 0x12c

    :goto_22
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 2094
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->EASE:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 2095
    new-instance v7, Ldev/flexy/controlcenter/NotifCenter$10;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p1

    move v5, p2

    move v6, p3

    invoke-direct/range {v1 .. v6}, Ldev/flexy/controlcenter/NotifCenter$10;-><init>(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/String;FFZ)V

    invoke-virtual {v0, v7}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2114
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 2115
    return-void

    nop

    :array_3c
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private settleRows()V
    .registers 14

    .line 1247
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    const/high16 v1, 0x447a0000    # 1000.0f

    cmpg-float v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gez v0, :cond_c

    move v0, v1

    goto :goto_d

    :cond_c
    move v0, v2

    .line 1248
    :goto_d
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 1249
    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_18
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 1250
    iget-object v6, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v3, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1251
    iget-object v6, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v7, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    .line 1252
    if-eqz v6, :cond_36

    goto :goto_18

    .line 1253
    :cond_36
    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x2

    const/4 v8, 0x3

    const/4 v9, 0x0

    if-eqz v0, :cond_4f

    .line 1254
    iget-object v10, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v11, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    iget v5, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    new-array v8, v8, [F

    aput v5, v8, v2

    aput v9, v8, v1

    aput v6, v8, v7

    invoke-interface {v10, v11, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7a

    .line 1256
    :cond_4f
    iget-object v10, p0, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    iget-object v11, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Float;

    .line 1257
    iget-object v11, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v12, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    if-eqz v10, :cond_6c

    new-array v5, v8, [F

    invoke-virtual {v10}, Ljava/lang/Float;->floatValue()F

    move-result v8

    aput v8, v5, v2

    aput v9, v5, v1

    aput v6, v5, v7

    goto :goto_77

    .line 1258
    :cond_6c
    new-array v6, v8, [F

    iget v5, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    aput v5, v6, v2

    aput v9, v6, v1

    aput v9, v6, v7

    move-object v5, v6

    .line 1257
    :goto_77
    invoke-interface {v11, v12, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1260
    :goto_7a
    goto :goto_18

    .line 1261
    :cond_7b
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_85
    :goto_85
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_99

    .line 1262
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_85

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_85

    .line 1264
    :cond_99
    return-void
.end method

.method private show(ZF)V
    .registers 7

    .line 740
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Ldev/flexy/controlcenter/NotifCenter;->progress:F

    .line 741
    const/4 p2, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_e0

    iget-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-nez v2, :cond_e0

    .line 742
    iput-boolean v1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    .line 743
    iput-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter;->stackOpen:Z

    .line 744
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 745
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {p1, v1}, Landroid/widget/OverScroller;->forceFinished(Z)V

    .line 746
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 747
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 748
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 749
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 750
    sget p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 751
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    .line 752
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lastFrame:J

    .line 753
    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lastStep:J

    .line 754
    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->textAt:J

    .line 755
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->reload()V

    .line 756
    nop

    .line 757
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 758
    instance-of v2, p1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_69

    .line 759
    check-cast p1, Landroid/view/ViewGroup;

    .line 760
    move v2, p2

    :goto_52
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_69

    .line 761
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 762
    if-eq v3, p0, :cond_66

    invoke-virtual {v3}, Landroid/view/View;->getZ()F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 760
    :cond_66
    add-int/lit8 v2, v2, 0x1

    goto :goto_52

    .line 765
    :cond_69
    const/high16 p1, 0x40000000    # 2.0f

    add-float/2addr v0, p1

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->setTranslationZ(F)V

    .line 766
    invoke-virtual {p0, p2}, Ldev/flexy/controlcenter/NotifCenter;->setVisibility(I)V

    .line 767
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->hideOneUi(Z)V

    .line 768
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->locate()V

    .line 769
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->findStatusClock()V

    .line 770
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->capture()V

    .line 771
    sget-object p1, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 772
    sget-object p1, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 773
    sget-boolean p1, Ldev/flexy/controlcenter/NotifCenter;->loggedShow:Z

    if-nez p1, :cond_10f

    .line 774
    sput-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->loggedShow:Z

    .line 775
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "notification center shown: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " notifications, "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 776
    sget-object p2, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_b8

    const-string p2, "One UI\'s list hidden"

    goto :goto_ba

    :cond_b8
    const-string p2, "no One UI list found"

    :goto_ba
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 777
    sget-object p2, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    if-nez p2, :cond_c5

    const-string p2, ", no listener yet"

    goto :goto_c7

    :cond_c5
    const-string p2, ""

    :goto_c7
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 778
    iget-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter;->clockFound:Z

    if-eqz p2, :cond_d2

    const-string p2, ", clock found"

    goto :goto_d4

    :cond_d2
    const-string p2, ", no status bar clock"

    :goto_d4
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 775
    invoke-static {p1}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto :goto_10f

    .line 780
    :cond_e0
    if-nez p1, :cond_10f

    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz p1, :cond_10f

    .line 781
    iput-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    .line 782
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    add-int/2addr p1, v1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    .line 783
    const/4 p1, 0x0

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;

    .line 784
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;

    .line 785
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    .line 786
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->setVisibility(I)V

    .line 787
    invoke-static {p2}, Ldev/flexy/controlcenter/NotifCenter;->hideOneUi(Z)V

    .line 788
    sget-object p2, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 789
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_110

    .line 790
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->recycle()V

    .line 791
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    goto :goto_110

    .line 780
    :cond_10f
    :goto_10f
    nop

    .line 794
    :cond_110
    :goto_110
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz p1, :cond_117

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 795
    :cond_117
    return-void
.end method

.method private static smooth(F)F
    .registers 3

    .line 1494
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result p0

    .line 1495
    mul-float v0, p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p0, v1

    const/high16 v1, 0x40400000    # 3.0f

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0
.end method

.method private static software(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .registers 6

    .line 933
    const/4 v0, 0x0

    if-eqz p0, :cond_40

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_40

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-ge v1, v2, :cond_11

    goto :goto_40

    .line 934
    :cond_11
    nop

    .line 935
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v1, v2, :cond_28

    .line 936
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 937
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 938
    if-nez v1, :cond_27

    return-object v0

    :cond_27
    move-object p0, v1

    .line 940
    :cond_28
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-ne v0, p1, :cond_34

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-eq v0, p2, :cond_3f

    .line 941
    :cond_34
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 942
    if-eq p1, p0, :cond_3e

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 943
    :cond_3e
    move-object p0, p1

    .line 945
    :cond_3f
    return-object p0

    .line 933
    :cond_40
    :goto_40
    return-object v0
.end method

.method private static spring(F)F
    .registers 11

    .line 1486
    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_8

    const/high16 p0, -0x40800000    # -1.0f

    return p0

    .line 1487
    :cond_8
    float-to-double v0, p0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    .line 1488
    const-wide v2, 0x3fe051eb90000000L    # 0.5100000202655792

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    const-wide v4, 0x402eccccc0000000L    # 15.399999618530273

    mul-double/2addr v2, v4

    .line 1489
    const-wide v4, -0x3fda70a3e0000000L    # -10.779999732971191

    mul-double/2addr v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    .line 1490
    neg-double v4, v4

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    const-wide v8, 0x40258f5c20000000L    # 10.779999732971191

    div-double/2addr v8, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double/2addr v8, v0

    add-double/2addr v6, v8

    mul-double/2addr v4, v6

    double-to-float p0, v4

    return p0
.end method

.method private squircle(FFFFF)Landroid/graphics/Path;
    .registers 7

    .line 1705
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1706
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->sq:Landroid/graphics/Path;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    invoke-static {p1, p2, p5}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    move-result-object p1

    return-object p1
.end method

.method private star(Landroid/graphics/Canvas;FFFI)V
    .registers 12

    .line 1925
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 1926
    const/4 v0, 0x0

    :goto_6
    const/16 v1, 0xa

    if-ge v0, v1, :cond_42

    .line 1927
    int-to-double v1, v0

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide/high16 v3, 0x4014000000000000L    # 5.0

    div-double/2addr v1, v3

    const-wide v3, -0x4006de04abbbd2e8L    # -1.5707963267948966

    add-double/2addr v1, v3

    .line 1928
    rem-int/lit8 v3, v0, 0x2

    if-nez v3, :cond_20

    move v3, p4

    goto :goto_24

    :cond_20
    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v3, p4

    .line 1929
    :goto_24
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v3

    add-float/2addr v4, p2

    .line 1930
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v3

    add-float/2addr v1, p3

    .line 1931
    if-nez v0, :cond_3a

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v1}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_3f

    .line 1932
    :cond_3a
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1926
    :goto_3f
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 1934
    :cond_42
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->close()V

    .line 1935
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1936
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1937
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    new-instance p5, Landroid/graphics/CornerPathEffect;

    const v0, 0x3e3851ec    # 0.18f

    mul-float/2addr p4, v0

    invoke-direct {p5, p4}, Landroid/graphics/CornerPathEffect;-><init>(F)V

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 1938
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    iget-object p4, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1939
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 1940
    return-void
.end method

.method private static start(I)F
    .registers 3

    .line 1478
    if-gez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 1479
    :cond_4
    const/16 v0, 0x8

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 1480
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->STARTS:[F

    array-length v0, v0

    if-ge p0, v0, :cond_14

    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->STARTS:[F

    aget p0, v0, p0

    return p0

    .line 1481
    :cond_14
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->STARTS:[F

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->STARTS:[F

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->STARTS:[F

    array-length v1, v1

    sub-int/2addr p0, v1

    add-int/lit8 p0, p0, 0x1

    int-to-float p0, p0

    const/high16 v1, 0x41f00000    # 30.0f

    mul-float/2addr p0, v1

    add-float/2addr v0, p0

    return v0
.end method

.method private stepRows(J)Z
    .registers 15

    .line 1268
    iget-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->lastStep:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/high16 v1, 0x447a0000    # 1000.0f

    const/4 v2, 0x0

    if-nez v0, :cond_d

    move v0, v2

    goto :goto_1a

    :cond_d
    iget-wide v3, p0, Ldev/flexy/controlcenter/NotifCenter;->lastStep:J

    sub-long v3, p1, v3

    long-to-float v0, v3

    div-float/2addr v0, v1

    const v3, 0x3d03126f    # 0.032f

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 1269
    :goto_1a
    iput-wide p1, p0, Ldev/flexy/controlcenter/NotifCenter;->lastStep:J

    .line 1270
    nop

    .line 1271
    nop

    .line 1272
    nop

    .line 1273
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    move v3, p2

    :goto_27
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_bb

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 1274
    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v6, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    .line 1275
    if-nez v5, :cond_40

    goto :goto_27

    .line 1276
    :cond_40
    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    cmpg-float v6, v6, v1

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-gez v6, :cond_53

    .line 1277
    iget v4, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    aput v4, v5, p2

    .line 1278
    aput v2, v5, v9

    .line 1279
    aput v7, v5, v8

    .line 1280
    goto :goto_27

    .line 1282
    :cond_53
    cmpl-float v6, v0, v2

    if-lez v6, :cond_88

    .line 1283
    aget v6, v5, p2

    iget v10, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    sub-float/2addr v6, v10

    const/high16 v10, -0x3c800000    # -256.0f

    mul-float/2addr v10, v6

    const v6, 0x41dc28f6    # 27.52f

    aget v11, v5, v9

    mul-float/2addr v6, v11

    sub-float/2addr v10, v6

    .line 1284
    aget v6, v5, v9

    mul-float/2addr v10, v0

    add-float/2addr v6, v10

    aput v6, v5, v9

    .line 1285
    aget v6, v5, p2

    aget v10, v5, v9

    mul-float/2addr v10, v0

    add-float/2addr v6, v10

    aput v6, v5, p2

    .line 1286
    aget v6, v5, v8

    cmpg-float v6, v6, v7

    if-gez v6, :cond_88

    aget v6, v5, v8

    const v10, 0x3e6147ae    # 0.22f

    div-float v10, v0, v10

    add-float/2addr v6, v10

    invoke-static {v7, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    aput v6, v5, v8

    .line 1288
    :cond_88
    aget v6, v5, p2

    iget v10, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    sub-float/2addr v6, v10

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v10, 0x3ecccccd    # 0.4f

    cmpg-float v6, v6, v10

    if-gez v6, :cond_aa

    aget v6, v5, v9

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const/high16 v10, 0x40c00000    # 6.0f

    cmpg-float v6, v6, v10

    if-gez v6, :cond_aa

    .line 1289
    iget v6, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    aput v6, v5, p2

    .line 1290
    aput v2, v5, v9

    .line 1292
    :cond_aa
    aget v6, v5, p2

    iget v4, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    cmpl-float v4, v6, v4

    if-nez v4, :cond_b8

    aget v4, v5, v8

    cmpg-float v4, v4, v7

    if-gez v4, :cond_b9

    :cond_b8
    move v3, v9

    .line 1293
    :cond_b9
    goto/16 :goto_27

    .line 1294
    :cond_bb
    return v3
.end method

.method private static str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1072
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 1073
    :cond_4
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 1074
    if-nez p0, :cond_b

    return-object v0

    .line 1075
    :cond_b
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1076
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1a

    goto :goto_1b

    :cond_1a
    move-object v0, p0

    :goto_1b
    return-object v0
.end method

.method private sy(F)F
    .registers 3

    .line 1230
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr p1, v0

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    return p1
.end method

.method private tap(FF)V
    .registers 9

    .line 2128
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    add-float/2addr p2, v0

    .line 2129
    invoke-direct {p0, p2}, Ldev/flexy/controlcenter/NotifCenter;->rowAt(F)Ldev/flexy/controlcenter/NotifCenter$Row;

    move-result-object v0

    .line 2130
    if-nez v0, :cond_d

    .line 2131
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 2132
    return-void

    .line 2134
    :cond_d
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 2135
    const/4 v2, 0x0

    if-eqz v1, :cond_1d

    aget v1, v1, v2

    goto :goto_1f

    :cond_1d
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    :goto_1f
    sub-float/2addr p2, v1

    .line 2136
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v3, 0x1

    packed-switch v1, :pswitch_data_84

    .line 2161
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 2163
    return-void

    .line 2154
    :pswitch_2a
    iput-boolean v3, p0, Ldev/flexy/controlcenter/NotifCenter;->stackOpen:Z

    .line 2155
    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 2156
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 2157
    return-void

    .line 2151
    :pswitch_32
    iget-object p1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->open(Ldev/flexy/controlcenter/NotifCenter$Item;)V

    .line 2152
    return-void

    .line 2148
    :pswitch_38
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    sub-float/2addr p1, v0

    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->mediaTap(FF)V

    .line 2149
    return-void

    .line 2138
    :pswitch_3f
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v0, 0x3e2e147b    # 0.17f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float/2addr p2, v1

    .line 2139
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v1, 0x423eae14    # 47.67f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v1

    sub-float/2addr v0, v4

    .line 2140
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v4, 0x418af5c3    # 17.37f

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    sub-float/2addr v1, v5

    const/high16 v4, 0x41880000    # 17.0f

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    sub-float/2addr v1, v5

    const/high16 v4, 0x40c00000    # 6.0f

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    sub-float/2addr v1, v5

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_6e

    .line 2141
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->clearAll()V

    goto :goto_83

    .line 2142
    :cond_6e
    cmpl-float v1, p1, p2

    if-ltz v1, :cond_83

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_83

    .line 2143
    add-float/2addr p2, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    cmpg-float p1, p1, p2

    if-gez p1, :cond_7f

    goto :goto_80

    :cond_7f
    move v2, v3

    :goto_80
    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/NotifCenter;->setTab(I)V

    .line 2145
    :cond_83
    :goto_83
    return-void

    :pswitch_data_84
    .packed-switch 0x1
        :pswitch_3f
        :pswitch_38
        :pswitch_32
        :pswitch_2a
    .end packed-switch
.end method

.method static update()V
    .registers 4

    .line 662
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 663
    if-nez v0, :cond_b

    return-void

    .line 666
    :cond_b
    sget-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->enabled:Z

    if-eqz v1, :cond_28

    sget v1, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_28

    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_28

    .line 667
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->lockScreenUp()Z

    move-result v1

    if-nez v1, :cond_28

    .line 668
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_28

    goto :goto_29

    :cond_28
    const/4 v2, 0x0

    .line 669
    :goto_29
    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    invoke-direct {v0, v2, v1}, Ldev/flexy/controlcenter/NotifCenter;->show(ZF)V
    :try_end_2e
    .catchall {:try_start_0 .. :try_end_2e} :catchall_2f

    .line 672
    goto :goto_35

    .line 670
    :catchall_2f
    move-exception v0

    .line 671
    const-string v1, "notification center: update"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 673
    :goto_35
    return-void
.end method

.method private wave(Landroid/graphics/Canvas;FFFJ)V
    .registers 16

    .line 1909
    const v0, 0x404ccccd    # 3.2f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    .line 1910
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    .line 1911
    const/high16 v3, 0x40a00000    # 5.0f

    mul-float/2addr v3, v1

    add-float/2addr v3, v0

    div-float/2addr v3, v2

    sub-float/2addr p2, v3

    .line 1912
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1913
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v4, -0x25000c

    invoke-static {v4, p4}, Ldev/flexy/controlcenter/NotifCenter;->withAlpha(IF)I

    move-result p4

    invoke-virtual {v3, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1914
    long-to-double p4, p5

    const-wide v3, 0x408f400000000000L    # 1000.0

    div-double/2addr p4, v3

    .line 1915
    const/4 p6, 0x0

    :goto_2b
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->WAVE:[F

    array-length v3, v3

    if-ge p6, v3, :cond_7d

    .line 1916
    int-to-double v3, p6

    const-wide v5, 0x3ff4cccccccccccdL    # 1.3

    mul-double/2addr v5, v3

    const-wide v7, 0x401c666666666666L    # 7.1

    add-double/2addr v5, v7

    mul-double/2addr v5, p4

    const-wide v7, 0x3ffe666666666666L    # 1.9

    mul-double/2addr v3, v7

    add-double/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    const-wide v5, 0x3fd147ae147ae148L    # 0.27

    mul-double/2addr v3, v5

    const-wide v5, 0x3fe8f5c28f5c28f6L    # 0.78

    add-double/2addr v3, v5

    .line 1917
    sget-object v5, Ldev/flexy/controlcenter/NotifCenter;->WAVE:[F

    aget v5, v5, p6

    float-to-double v5, v5

    mul-double/2addr v5, v3

    double-to-float v3, v5

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 1918
    int-to-float v4, p6

    mul-float/2addr v4, v1

    add-float/2addr v4, p2

    .line 1919
    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    div-float/2addr v3, v2

    sub-float v6, p3, v3

    add-float v7, v4, v0

    add-float/2addr v3, p3

    invoke-virtual {v5, v4, v6, v7, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1920
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    div-float v4, v0, v2

    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1915
    add-int/lit8 p6, p6, 0x1

    goto :goto_2b

    .line 1922
    :cond_7d
    return-void
.end method

.method private when(J)Ljava/lang/String;
    .registers 9

    .line 1357
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p1

    .line 1358
    const-wide/32 v2, 0xea60

    cmp-long v4, v0, v2

    if-gez v4, :cond_15

    const-string p1, "\u0441\u0435\u0439\u0447\u0430\u0441"

    const-string p2, "now"

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1359
    :cond_15
    const-wide/32 v4, 0x36ee80

    cmp-long v4, v0, v4

    if-gez v4, :cond_48

    .line 1360
    div-long/2addr v0, v2

    .line 1361
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u043c\u0438\u043d \u043d\u0430\u0437\u0430\u0434"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "m ago"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1363
    :cond_48
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v0

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static white(F)I
    .registers 2

    .line 1958
    const/16 v0, 0xff

    invoke-static {p0, v0, v0, v0}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result p0

    return p0
.end method

.method private static withAlpha(IF)I
    .registers 3

    .line 1962
    const v0, 0xffffff

    and-int/2addr p0, v0

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/16 v0, 0xff

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method

.method private static worker()Landroid/os/Handler;
    .registers 2

    .line 878
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->worker:Landroid/os/Handler;

    if-nez v0, :cond_1f

    .line 879
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "notification center backdrop"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->workerThread:Landroid/os/HandlerThread;

    .line 880
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->workerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 881
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->workerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->worker:Landroid/os/Handler;

    .line 883
    :cond_1f
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->worker:Landroid/os/Handler;

    return-object v0
.end method


# virtual methods
.method public computeScroll()V
    .registers 3

    .line 2068
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 2069
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v1}, Landroid/widget/OverScroller;->getCurrY()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 2070
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    .line 2072
    :cond_1f
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    .line 1401
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-nez v0, :cond_5

    return-void

    .line 1402
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 1403
    iget-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lastFrame:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_13

    const/4 v2, 0x0

    goto :goto_1e

    :cond_13
    iget-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lastFrame:J

    sub-long v2, v0, v2

    long-to-float v2, v2

    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 1404
    :goto_1e
    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->lastFrame:J

    .line 1405
    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->progress:F

    const v4, 0x3f7fbe77    # 0.999f

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_2d

    const v3, 0x7f7fffff    # Float.MAX_VALUE

    goto :goto_32

    :cond_2d
    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->progress:F

    const/high16 v4, 0x44480000    # 800.0f

    mul-float/2addr v3, v4

    .line 1406
    :goto_32
    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    add-float/2addr v4, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iput v4, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    .line 1407
    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    .line 1408
    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    if-gtz v5, :cond_4b

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->locate()V

    goto :goto_4e

    .line 1409
    :cond_4b
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->place()V

    .line 1410
    :goto_4e
    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    const/4 v6, 0x0

    if-eq v5, v4, :cond_55

    iput-boolean v6, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1411
    :cond_55
    iget-boolean v4, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    if-eqz v4, :cond_5c

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->reload()V

    .line 1412
    :cond_5c
    iget-boolean v4, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    if-nez v4, :cond_63

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->layoutRows()V

    .line 1413
    :cond_63
    invoke-direct {p0, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->stepRows(J)Z

    move-result v4

    .line 1414
    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    invoke-direct {p0, p1, v5, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->paint(Landroid/graphics/Canvas;FJ)V

    .line 1415
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    cmpg-float p1, p1, v2

    const/4 v2, 0x1

    if-gez p1, :cond_7b

    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    cmpg-float p1, p1, v3

    if-gez p1, :cond_7b

    move p1, v2

    goto :goto_7c

    :cond_7b
    move p1, v6

    .line 1416
    :goto_7c
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_8a

    iget-wide v7, p0, Ldev/flexy/controlcenter/NotifCenter;->bdAt:J

    sub-long/2addr v0, v7

    const-wide/16 v7, 0x78

    cmp-long v0, v0, v7

    if-gez v0, :cond_8a

    move v6, v2

    .line 1417
    :cond_8a
    if-nez p1, :cond_a3

    if-nez v4, :cond_a3

    if-eqz v6, :cond_91

    goto :goto_a3

    .line 1419
    :cond_91
    invoke-static {}, Ldev/flexy/controlcenter/Media;->has()Z

    move-result p1

    if-eqz p1, :cond_a6

    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result p1

    if-eqz p1, :cond_a6

    .line 1420
    const-wide/16 v0, 0x21

    invoke-virtual {p0, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateDelayed(J)V

    goto :goto_a6

    .line 1418
    :cond_a3
    :goto_a3
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    .line 1422
    :cond_a6
    :goto_a6
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 1392
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 1393
    const/4 p1, 0x0

    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1394
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 1395
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 1396
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_19

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->locate()V

    .line 1397
    :cond_19
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 19

    .line 1974
    move-object/from16 v0, p0

    iget-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    const/4 v2, 0x0

    if-nez v1, :cond_8

    return v2

    .line 1975
    :cond_8
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    if-nez v1, :cond_12

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v1

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    .line 1976
    :cond_12
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 1977
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    .line 1978
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    .line 1979
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    packed-switch v3, :pswitch_data_196

    .line 2049
    return v7

    .line 2045
    :pswitch_2c
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v1, v5, :cond_39

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    if-eqz v1, :cond_39

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    invoke-direct {v0, v1, v6, v2}, Ldev/flexy/controlcenter/NotifCenter;->settle(Ljava/lang/String;FZ)V

    .line 2046
    :cond_39
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 2047
    return v7

    .line 1991
    :pswitch_3d
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    sub-float/2addr v1, v3

    .line 1992
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->downY:F

    sub-float v3, v4, v3

    .line 1993
    iget v8, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v8, :cond_d4

    .line 1994
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v8

    iget v9, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v8, v8, v9

    const/4 v9, 0x3

    if-lez v8, :cond_82

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v8

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const v11, 0x3f99999a    # 1.2f

    mul-float/2addr v10, v11

    cmpl-float v8, v8, v10

    if-lez v8, :cond_82

    iget-object v8, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    if-eqz v8, :cond_82

    iget-object v8, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v8, v8, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-eq v8, v9, :cond_74

    iget-object v8, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v8, v8, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v10, 0x4

    if-ne v8, v10, :cond_82

    .line 1997
    :cond_74
    iput v5, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 1998
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    iput-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    .line 1999
    invoke-direct {v0, v7}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    goto :goto_ca

    .line 2000
    :cond_82
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v8

    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v8, v8, v10

    if-lez v8, :cond_bc

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v8

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v8, v8, v10

    if-ltz v8, :cond_bc

    .line 2003
    iget v8, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    cmpl-float v8, v8, v6

    if-lez v8, :cond_b2

    cmpg-float v3, v3, v6

    if-gez v3, :cond_ab

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    iget v8, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    cmpg-float v3, v3, v8

    if-gez v3, :cond_b2

    goto :goto_b1

    :cond_ab
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    cmpl-float v3, v3, v6

    if-lez v3, :cond_b2

    :goto_b1
    move v2, v7

    .line 2005
    :cond_b2
    if-eqz v2, :cond_b6

    move v2, v7

    goto :goto_b7

    :cond_b6
    move v2, v9

    :goto_b7
    iput v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 2006
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    goto :goto_c9

    .line 2007
    :cond_bc
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_c9

    .line 2009
    iput v9, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    goto :goto_ca

    .line 2007
    :cond_c9
    :goto_c9
    nop

    .line 2011
    :goto_ca
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v2, v9, :cond_d4

    .line 2012
    iput-boolean v7, v0, Ldev/flexy/controlcenter/NotifCenter;->passOn:Z

    .line 2013
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 2014
    return v7

    .line 2017
    :cond_d4
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v2, v7, :cond_f1

    .line 2018
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    sub-float v3, v4, v3

    sub-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 2019
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    .line 2020
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    goto :goto_114

    .line 2021
    :cond_f1
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v2, v5, :cond_114

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    if-eqz v2, :cond_114

    .line 2022
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 2023
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    iget-boolean v2, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v2, :cond_106

    goto :goto_10a

    :cond_106
    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v1, v2

    :goto_10a
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2024
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 2026
    :cond_114
    :goto_114
    return v7

    .line 2029
    :pswitch_115
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    const/16 v3, 0x3e8

    invoke-virtual {v2, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 2030
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v2}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v2

    .line 2031
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v3}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v3

    .line 2032
    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v6, v7, :cond_155

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v6

    iget v8, v0, Ldev/flexy/controlcenter/NotifCenter;->flingMin:F

    cmpl-float v6, v6, v8

    if-lez v6, :cond_155

    .line 2033
    iget-object v8, v0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v10

    neg-float v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v12

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    .line 2034
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v16

    .line 2033
    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-virtual/range {v8 .. v16}, Landroid/widget/OverScroller;->fling(IIIIIIII)V

    .line 2035
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    goto :goto_16f

    .line 2036
    :cond_155
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v3, v5, :cond_168

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    if-eqz v3, :cond_168

    .line 2037
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v3, v3, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v4, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    sub-float/2addr v1, v4

    invoke-direct {v0, v3, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->release(Ldev/flexy/controlcenter/NotifCenter$Item;FF)V

    goto :goto_16f

    .line 2038
    :cond_168
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v2, :cond_16f

    .line 2039
    invoke-direct {v0, v1, v4}, Ldev/flexy/controlcenter/NotifCenter;->tap(FF)V

    .line 2041
    :cond_16f
    :goto_16f
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 2042
    return v7

    .line 1981
    :pswitch_173
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v3, v7}, Landroid/widget/OverScroller;->forceFinished(Z)V

    .line 1982
    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    .line 1983
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter;->downY:F

    .line 1984
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    .line 1985
    iput v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 1986
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    add-float/2addr v4, v1

    invoke-direct {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->rowAt(F)Ldev/flexy/controlcenter/NotifCenter$Row;

    move-result-object v1

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 1987
    const/4 v1, 0x0

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    .line 1988
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    cmpl-float v1, v1, v6

    if-lez v1, :cond_195

    invoke-direct {v0, v7}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    .line 1989
    :cond_195
    return v7

    :pswitch_data_196
    .packed-switch 0x0
        :pswitch_173
        :pswitch_115
        :pswitch_3d
        :pswitch_2c
    .end packed-switch
.end method
