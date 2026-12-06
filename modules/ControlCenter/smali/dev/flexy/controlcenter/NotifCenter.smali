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

.field private static final M_TAB:I = 0x4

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

.field private static volatile customStale:Z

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

.field private static likeAt:J

.field private static likeShown:Ljava/lang/Boolean;

.field private static volatile listener:Landroid/service/notification/NotificationListenerService;

.field private static loggedShow:Z

.field private static noTray:Z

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

.field private static toneApplied:Ljava/lang/reflect/Field;

.field private static toneBroken:Z

.field private static toneFrom:[Ljava/lang/reflect/Field;

.field private static toneLogged:Z

.field private static toneSnap:Ljava/lang/reflect/Field;

.field private static toneTo:[Ljava/lang/reflect/Field;

.field private static trayIcon:Ljava/lang/reflect/Method;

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

.field private final custom:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final customStamps:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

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

.field private live:Z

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

.field private tabFrom:F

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

    .line 98
    const-string v0, "content://dev.flexy.controlcenter.settings"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->SETTINGS:Landroid/net/Uri;

    .line 99
    nop

    .line 100
    const-string v0, "content://dev.flexy.controlcenter.settings/haptic"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->VALUES:Landroid/net/Uri;

    .line 102
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    .line 103
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->NOTHING:Landroid/graphics/Rect;

    .line 104
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e4ccccd    # 0.2f

    invoke-direct {v0, v3, v1, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->EASE:Landroid/view/animation/PathInterpolator;

    .line 171
    const/4 v0, 0x3

    new-array v1, v0, [F

    fill-array-data v1, :array_9a

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    .line 172
    new-array v0, v0, [F

    fill-array-data v0, :array_a4

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->STACK_SCALE:[F

    .line 187
    const/4 v0, 0x6

    new-array v0, v0, [F

    fill-array-data v0, :array_ae

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->WAVE:[F

    .line 221
    const/16 v0, 0x9

    new-array v1, v0, [F

    fill-array-data v1, :array_be

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->DIM_AT:[F

    .line 222
    new-array v0, v0, [F

    fill-array-data v0, :array_d4

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->DIM_BY:[F

    .line 241
    const/4 v0, 0x7

    new-array v0, v0, [F

    fill-array-data v0, :array_ea

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->STARTS:[F

    .line 251
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    .line 252
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->host:Ljava/lang/ref/WeakReference;

    .line 253
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    .line 254
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->header:Ljava/lang/ref/WeakReference;

    .line 255
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->enabled:Z

    .line 260
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->SAID:Ljava/util/Set;

    .line 264
    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$1;

    invoke-direct {v1}, Ldev/flexy/controlcenter/NotifCenter$1;-><init>()V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->CHANGED:Ljava/lang/Runnable;

    .line 630
    const/4 v1, 0x2

    new-array v2, v1, [I

    sput-object v2, Ldev/flexy/controlcenter/NotifCenter;->AT_WIN:[I

    .line 631
    new-array v1, v1, [I

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    .line 1321
    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->customStale:Z

    return-void

    nop

    :array_9a
    .array-data 4
        0x420151ec    # 32.33f
        0x42767ae1    # 61.62f
        0x42895c29    # 68.68f
    .end array-data

    :array_a4
    .array-data 4
        0x3f733333    # 0.95f
        0x3f666666    # 0.9f
        0x3f59999a    # 0.85f
    .end array-data

    :array_ae
    .array-data 4
        0x40a00000    # 5.0f
        0x41500000    # 13.0f
        0x41a80000    # 21.0f
        0x412b3333    # 10.7f
        0x41880000    # 17.0f
        0x40e00000    # 7.0f
    .end array-data

    :array_be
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

    :array_d4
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

    :array_ea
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

    .line 415
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 306
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    .line 307
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    .line 308
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    .line 309
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    .line 310
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    .line 312
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    .line 314
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    .line 316
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    .line 324
    const/high16 v1, 0x40300000    # 2.75f

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    .line 329
    const/4 v1, 0x2

    new-array v2, v1, [I

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->loc:[I

    .line 356
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->dimAt:Landroid/graphics/Matrix;

    .line 371
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    .line 372
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    .line 373
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    .line 374
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    .line 375
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    .line 376
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    .line 377
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    .line 378
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    .line 379
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    .line 380
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    .line 381
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    .line 382
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    .line 383
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    .line 384
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    .line 385
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    .line 386
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    .line 387
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    .line 388
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    .line 389
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;

    .line 390
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    .line 391
    const-string v0, ""

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    .line 392
    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    .line 399
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsFor:F

    .line 405
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$2;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/NotifCenter$2;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    .line 1319
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;

    .line 1320
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->customStamps:Ljava/util/HashMap;

    .line 1886
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->glows:Ljava/util/HashMap;

    .line 1888
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sq:Landroid/graphics/Path;

    .line 1889
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sqPart:Landroid/graphics/Path;

    .line 1890
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    .line 416
    new-instance v0, Landroid/widget/OverScroller;

    invoke-direct {v0, p1}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    .line 417
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 418
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    .line 419
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->flingMin:F

    .line 420
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setVisibility(I)V

    .line 421
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setWillNotDraw(Z)V

    .line 422
    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->setImportantForAccessibility(I)V

    .line 423
    sget p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 424
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 425
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 426
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 427
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 428
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->registerSymbols()V

    .line 429
    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 96
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$100(Ldev/flexy/controlcenter/NotifCenter;)Z
    .registers 1

    .line 96
    iget-boolean p0, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    return p0
.end method

.method static synthetic access$1000()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 96
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$1100()V
    .registers 0

    .line 96
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->guard()V

    return-void
.end method

.method static synthetic access$1202(Z)Z
    .registers 1

    .line 96
    sput-boolean p0, Ldev/flexy/controlcenter/NotifCenter;->customStale:Z

    return p0
.end method

.method static synthetic access$1300(Landroid/content/Context;)V
    .registers 1

    .line 96
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->readSetting(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1400(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .registers 3

    .line 96
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->software(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1500(Landroid/graphics/Bitmap;)Z
    .registers 1

    .line 96
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->black(Landroid/graphics/Bitmap;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1600(Ldev/flexy/controlcenter/NotifCenter;)I
    .registers 1

    .line 96
    iget p0, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    return p0
.end method

.method static synthetic access$1702(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .line 96
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$1802(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .line 96
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$1902(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .line 96
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$200(Ldev/flexy/controlcenter/NotifCenter;)V
    .registers 1

    .line 96
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->reload()V

    return-void
.end method

.method static synthetic access$2002(Ldev/flexy/controlcenter/NotifCenter;J)J
    .registers 3

    .line 96
    iput-wide p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdAt:J

    return-wide p1
.end method

.method static synthetic access$2100(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/HashMap;
    .registers 1

    .line 96
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$2200(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/HashMap;
    .registers 1

    .line 96
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->customStamps:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$2300(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;
    .registers 1

    .line 96
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2400(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/List;
    .registers 1

    .line 96
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2500(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 2

    .line 96
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->icon(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2600(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;
    .registers 1

    .line 96
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2700(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Set;
    .registers 1

    .line 96
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$2802(Ldev/flexy/controlcenter/NotifCenter;Z)Z
    .registers 2

    .line 96
    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    return p1
.end method

.method static synthetic access$2900(Ljava/lang/String;)V
    .registers 1

    .line 96
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3002(Ldev/flexy/controlcenter/NotifCenter;F)F
    .registers 2

    .line 96
    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    return p1
.end method

.method static synthetic access$302(Ldev/flexy/controlcenter/NotifCenter;Z)Z
    .registers 2

    .line 96
    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    return p1
.end method

.method static synthetic access$400()Landroid/os/Handler;
    .registers 1

    .line 96
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$502(Landroid/service/notification/NotificationListenerService;)Landroid/service/notification/NotificationListenerService;
    .registers 1

    .line 96
    sput-object p0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    return-object p0
.end method

.method static synthetic access$600()V
    .registers 0

    .line 96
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

    .line 96
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->route(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$802(Z)Z
    .registers 1

    .line 96
    sput-boolean p0, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    return p0
.end method

.method static synthetic access$900(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 2

    .line 96
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private static actionSaysLiked(Landroid/media/session/PlaybackState$CustomAction;)Z
    .registers 3

    .line 2174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/media/session/PlaybackState$CustomAction;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/media/session/PlaybackState$CustomAction;->getName()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 2175
    const-string v0, "remove"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_80

    const-string v0, "unlike"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_80

    const-string v0, "unfav"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_80

    .line 2176
    const-string v0, "liked"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_80

    const-string v0, "saved"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_80

    const-string v0, "\u0443\u0434\u0430\u043b"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_80

    .line 2177
    const-string v0, "\u0443\u0431\u0440\u0430\u0442\u044c"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_80

    const-string v0, "_on"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_80

    const-string v0, " on"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_80

    .line 2178
    const-string v0, "filled"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_80

    const-string v0, "active"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_7e

    goto :goto_80

    :cond_7e
    const/4 p0, 0x0

    goto :goto_81

    :cond_80
    :goto_80
    const/4 p0, 0x1

    .line 2175
    :goto_81
    return p0
.end method

.method private add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F
    .registers 8

    .line 1423
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$Row;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$Row;-><init>()V

    .line 1424
    iput p1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    .line 1425
    iput-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    .line 1426
    iput p3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    .line 1427
    iput p4, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 1428
    iput p5, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    .line 1429
    iput-object p6, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 1430
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1431
    add-float/2addr p4, p5

    return p4
.end method

.method private addSquircle(Landroid/graphics/Path;FFFFF)V
    .registers 8

    .line 1899
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1900
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->sqPart:Landroid/graphics/Path;

    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    invoke-static {p2, p3, p6}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    .line 1901
    return-void
.end method

.method private static argb(FIII)I
    .registers 5

    .line 2258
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

    .line 2259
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

    .line 695
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 696
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eq v1, v2, :cond_24

    .line 697
    :cond_14
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;-><init>(Landroid/content/Context;)V

    .line 698
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    .line 700
    :cond_24
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eq v1, p0, :cond_53

    .line 701
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3b

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 702
    :cond_3b
    new-instance v1, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 703
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->constrain(Landroid/view/View;)V

    .line 704
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$6;

    invoke-direct {v1}, Ldev/flexy/controlcenter/NotifCenter$6;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 713
    :cond_53
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->host:Ljava/lang/ref/WeakReference;

    .line 714
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->observe(Landroid/content/Context;)V

    .line 715
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->update()V
    :try_end_64
    .catchall {:try_start_0 .. :try_end_64} :catchall_65

    .line 718
    goto :goto_6b

    .line 716
    :catchall_65
    move-exception p0

    .line 717
    const-string v0, "notification center: attach"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 719
    :goto_6b
    return-void
.end method

.method private static black(Landroid/graphics/Bitmap;)Z
    .registers 9

    .line 1065
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 1066
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 1067
    const/4 v2, 0x1

    move v3, v2

    :goto_a
    const/16 v4, 0x8

    if-ge v3, v4, :cond_2b

    .line 1068
    move v5, v2

    :goto_f
    if-ge v5, v4, :cond_28

    .line 1069
    add-int/lit8 v6, v0, -0x1

    mul-int/2addr v6, v5

    div-int/2addr v6, v4

    add-int/lit8 v7, v1, -0x1

    mul-int/2addr v7, v3

    div-int/2addr v7, v4

    invoke-virtual {p0, v6, v7}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v6

    .line 1070
    const v7, 0xf0f0f0

    and-int/2addr v6, v7

    if-eqz v6, :cond_25

    const/4 p0, 0x0

    return p0

    .line 1068
    :cond_25
    add-int/lit8 v5, v5, 0x1

    goto :goto_f

    .line 1067
    :cond_28
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 1073
    :cond_2b
    return v2
.end method

.method static blurShare(F)F
    .registers 2

    .line 531
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 532
    if-eqz v0, :cond_1c

    iget-boolean v0, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v0, :cond_1c

    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->toneBroken:Z

    if-nez v0, :cond_1c

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->mode()I

    move-result v0
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_1d

    if-eqz v0, :cond_19

    goto :goto_1c

    .line 533
    :cond_19
    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    .line 532
    :cond_1c
    :goto_1c
    return p0

    .line 534
    :catchall_1d
    move-exception v0

    .line 535
    return p0
.end method

.method private static cancel(Ljava/lang/String;)V
    .registers 2

    .line 2444
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    .line 2445
    if-nez v0, :cond_5

    return-void

    .line 2447
    :cond_5
    :try_start_5
    invoke-virtual {v0, p0}, Landroid/service/notification/NotificationListenerService;->cancelNotification(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 2450
    goto :goto_f

    .line 2448
    :catchall_9
    move-exception p0

    .line 2449
    const-string v0, "notification center: dismiss"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2451
    :goto_f
    return-void
.end method

.method private capture()V
    .registers 10

    .line 1002
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    add-int/lit8 v7, v0, 0x1

    iput v7, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    .line 1003
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;

    .line 1004
    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;

    .line 1005
    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    .line 1006
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 1007
    if-eqz v0, :cond_5c

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    if-lez v1, :cond_5c

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    if-gtz v1, :cond_1c

    goto :goto_5c

    .line 1008
    :cond_1c
    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v3

    .line 1009
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    int-to-float v0, v0

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v2, 0x2

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1010
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    int-to-float v0, v0

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 1011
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

    .line 1012
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->worker()Landroid/os/Handler;

    move-result-object v0

    new-instance v8, Ldev/flexy/controlcenter/NotifCenter$8;

    move-object v1, v8

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter$8;-><init>(Ldev/flexy/controlcenter/NotifCenter;IIIFI)V

    invoke-virtual {v0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1045
    return-void

    .line 1007
    :cond_5c
    :goto_5c
    return-void
.end method

.method private static changed()V
    .registers 4

    .line 688
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->CHANGED:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 689
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->CHANGED:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 690
    return-void
.end method

.method private static clamp(F)F
    .registers 3

    .line 1688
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
    .registers 9

    .line 2547
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    .line 2548
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2549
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

    .line 2550
    iget-boolean v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v4, :cond_33

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v5, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_33

    .line 2551
    iget-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2552
    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v3, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2554
    :cond_33
    goto :goto_d

    .line 2555
    :cond_34
    const/4 v2, 0x0

    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 2556
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 2558
    nop

    .line 2560
    :try_start_3b
    const-string v3, "android.os.ServiceManager"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 2561
    const-string v4, "getService"

    const-class v5, Ljava/lang/String;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const-string v4, "statusbar"

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 2562
    const-string v4, "com.android.internal.statusbar.IStatusBarService$Stub"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 2563
    const-string v6, "asInterface"

    const-class v7, Landroid/os/IBinder;

    filled-new-array {v7}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 2564
    const-class v4, Landroid/os/UserHandle;

    const-string v6, "myUserId"

    new-array v7, v2, [Ljava/lang/Class;

    invoke-virtual {v4, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 2565
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "onClearAllNotifications"

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v7}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v5, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a3
    .catchall {:try_start_3b .. :try_end_a3} :catchall_a6

    .line 2566
    nop

    .line 2569
    const/4 v3, 0x1

    goto :goto_ad

    .line 2567
    :catchall_a6
    move-exception v3

    .line 2568
    const-string v4, "notification center: clear all (status bar)"

    invoke-static {v4, v3}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v3, v2

    .line 2570
    :goto_ad
    if-eqz v0, :cond_cb

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_b6

    goto :goto_cb

    .line 2572
    :cond_b6
    :try_start_b6
    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/service/notification/NotificationListenerService;->cancelNotifications([Ljava/lang/String;)V
    :try_end_c1
    .catchall {:try_start_b6 .. :try_end_c1} :catchall_c2

    .line 2575
    goto :goto_ca

    .line 2573
    :catchall_c2
    move-exception v0

    .line 2574
    if-nez v3, :cond_ca

    const-string v1, "notification center: clear all"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2576
    :cond_ca
    :goto_ca
    return-void

    .line 2570
    :cond_cb
    :goto_cb
    return-void
.end method

.method private static clipped(Landroid/view/View;Z)V
    .registers 3

    .line 808
    if-nez p0, :cond_3

    return-void

    .line 809
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 810
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    .line 811
    :goto_12
    if-eqz p1, :cond_1c

    if-nez v0, :cond_1c

    .line 812
    sget-object p1, Ldev/flexy/controlcenter/NotifCenter;->NOTHING:Landroid/graphics/Rect;

    invoke-virtual {p0, p1}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    goto :goto_24

    .line 813
    :cond_1c
    if-nez p1, :cond_24

    if-eqz v0, :cond_24

    .line 814
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 816
    :cond_24
    :goto_24
    return-void
.end method

.method private static clock(J)Ljava/lang/String;
    .registers 7

    .line 2248
    const-wide/16 v0, 0x3e8

    div-long/2addr p0, v0

    .line 2249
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

    .line 722
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 723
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

    .line 726
    :cond_17
    nop

    .line 727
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

    .line 730
    :try_start_30
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_3b
    .catchall {:try_start_30 .. :try_end_3b} :catchall_3e

    .line 731
    add-int/lit8 v4, v4, 0x1

    .line 734
    goto :goto_3f

    .line 732
    :catchall_3e
    move-exception v5

    .line 727
    :goto_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    .line 736
    :cond_42
    if-lez v4, :cond_47

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 737
    :cond_47
    return-void

    .line 724
    :cond_48
    :goto_48
    return-void
.end method

.method private drawBackdrop(Landroid/graphics/Canvas;FJ)V
    .registers 12

    .line 1077
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    .line 1078
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;

    .line 1079
    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;

    .line 1080
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    if-eqz v0, :cond_12

    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->liveBlur()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 1081
    :goto_13
    if-nez v0, :cond_1c

    if-eqz v2, :cond_1b

    if-eqz v3, :cond_1b

    if-nez v4, :cond_1c

    :cond_1b
    return-void

    .line 1082
    :cond_1c
    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_22

    move p3, v1

    goto :goto_2d

    :cond_22
    iget-wide v5, p0, Ldev/flexy/controlcenter/NotifCenter;->bdAt:J

    sub-long/2addr p3, v5

    long-to-float p3, p3

    const/high16 p4, 0x42b40000    # 90.0f

    div-float/2addr p3, p4

    invoke-static {p3}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result p3

    .line 1083
    :goto_2d
    const/high16 p4, 0x43160000    # 150.0f

    div-float p4, p2, p4

    invoke-static {p4}, Ldev/flexy/controlcenter/NotifCenter;->smooth(F)F

    move-result v6

    .line 1084
    const/high16 p4, 0x42f00000    # 120.0f

    div-float/2addr p2, p4

    invoke-static {p2}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result p2

    sub-float p2, v1, p2

    .line 1085
    mul-float/2addr p2, p2

    sub-float p2, v1, p2

    .line 1086
    if-nez v0, :cond_49

    move-object v0, p0

    move-object v1, p1

    move v5, p3

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawShot(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;FF)V

    .line 1087
    :cond_49
    mul-float/2addr p2, p3

    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->drawDim(Landroid/graphics/Canvas;F)V

    .line 1088
    return-void
.end method

.method private drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V
    .registers 16

    .line 1955
    iget v0, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    .line 1956
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    add-float/2addr p5, p3

    add-float v2, p4, v0

    invoke-virtual {v1, p3, p4, p5, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1957
    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const/high16 v1, 0x41b80000    # 23.0f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v6, v2, v1

    const v8, 0x389d9d9d

    move-object v3, p0

    move-object v4, p1

    move v7, p6

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/NotifCenter;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFI)V

    .line 1958
    const v1, 0x4215999a    # 37.4f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    .line 1959
    sub-float/2addr v0, v2

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr v0, p4

    const/high16 v1, 0x3f000000    # 0.5f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v1

    add-float/2addr v0, v3

    .line 1960
    iget-object v1, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_5f

    .line 1961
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

    .line 1962
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr v1, p6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1963
    iget-object v0, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1964
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1966
    :cond_5f
    const v0, 0x4277999a    # 61.9f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float/2addr p3, v1

    .line 1967
    const/high16 v0, 0x41ec0000    # 29.5f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float/2addr v1, p4

    .line 1968
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-static {p6}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 1969
    iget-object v0, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->titleShown:Ljava/lang/String;

    if-eqz v0, :cond_7c

    iget-object v0, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->titleShown:Ljava/lang/String;

    goto :goto_7e

    :cond_7c
    const-string v0, ""

    :goto_7e
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, p3, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1970
    iget-wide v2, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->when:J

    invoke-direct {p0, v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->when(J)Ljava/lang/String;

    move-result-object v0

    .line 1971
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr v3, p6

    invoke-static {v3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 1972
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const/4 v5, 0x0

    invoke-virtual {v2, v0, v5, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1973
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

    .line 1974
    iget-object p5, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    if-eqz p5, :cond_df

    .line 1975
    iget-object p5, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    invoke-static {p6}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result p6

    invoke-virtual {p5, p6}, Landroid/text/TextPaint;->setColor(I)V

    .line 1976
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result p5

    .line 1977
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

    .line 1978
    iget-object p2, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    invoke-virtual {p2, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 1979
    invoke-virtual {p1, p5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1981
    :cond_df
    return-void
.end method

.method private drawDim(Landroid/graphics/Canvas;F)V
    .registers 12

    .line 1110
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dimShader:Landroid/graphics/LinearGradient;

    if-eqz v0, :cond_a

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dimFor:I

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    if-eq v0, v1, :cond_36

    .line 1111
    :cond_a
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->DIM_BY:[F

    array-length v0, v0

    new-array v6, v0, [I

    .line 1112
    const/4 v1, 0x0

    move v2, v1

    :goto_11
    if-ge v2, v0, :cond_20

    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->DIM_BY:[F

    aget v3, v3, v2

    invoke-static {v3, v1, v1, v1}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v3

    aput v3, v6, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 1113
    :cond_20
    new-instance v0, Landroid/graphics/LinearGradient;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    int-to-float v5, v1

    sget-object v7, Ldev/flexy/controlcenter/NotifCenter;->DIM_AT:[F

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dimShader:Landroid/graphics/LinearGradient;

    .line 1115
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dimFor:I

    .line 1117
    :cond_36
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dimAt:Landroid/graphics/Matrix;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    neg-int v1, v1

    int-to-float v1, v1

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 1118
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dimShader:Landroid/graphics/LinearGradient;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->dimAt:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 1119
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->dimShader:Landroid/graphics/LinearGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1120
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1121
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1122
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result p2

    int-to-float v3, p2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result p2

    int-to-float v4, p2

    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1123
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1124
    return-void
.end method

.method private drawEmpty(Landroid/graphics/Canvas;FF)V
    .registers 7

    .line 1833
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr p3, v1

    invoke-static {p3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/text/TextPaint;->setColor(I)V

    .line 1834
    const-string p3, "\u041d\u0435\u0442 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0439"

    const-string v0, "No Notifications"

    invoke-static {p3, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 1835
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

    .line 1836
    return-void
.end method

.method private drawHeader(Landroid/graphics/Canvas;F)V
    .registers 15

    .line 1698
    neg-float v0, p2

    const/high16 v1, 0x42e00000    # 112.0f

    div-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v0, v1, v0

    .line 1699
    const/high16 v2, 0x447a0000    # 1000.0f

    cmpl-float v2, p2, v2

    if-ltz v2, :cond_15

    move v0, v1

    .line 1700
    :cond_15
    const v3, 0x420c3d71    # 35.06f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    .line 1701
    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v5, 0x41806666    # 16.05f

    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v5

    add-float/2addr v3, v6

    .line 1702
    const/high16 v5, 0x42bc0000    # 94.0f

    invoke-direct {p0, v5}, Ldev/flexy/controlcenter/NotifCenter;->sy(F)F

    move-result v5

    .line 1706
    iget-boolean v6, p0, Ldev/flexy/controlcenter/NotifCenter;->clockFound:Z

    const/high16 v7, 0x40000000    # 2.0f

    if-eqz v6, :cond_37

    .line 1707
    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->clockSize:F

    .line 1708
    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->clockInkLeft:F

    .line 1709
    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->clockBase:F

    goto :goto_62

    .line 1711
    :cond_37
    const v6, 0x4174cccd    # 15.3f

    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v8

    .line 1712
    const/high16 v8, 0x41880000    # 17.0f

    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v9, v8

    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    int-to-float v8, v8

    sub-float v8, v9, v8

    .line 1713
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

    .line 1715
    :goto_62
    sub-float v10, v4, v6

    mul-float/2addr v10, v0

    add-float/2addr v6, v10

    .line 1716
    div-float v10, v6, v4

    .line 1717
    sub-float/2addr v3, v8

    mul-float/2addr v3, v0

    add-float/2addr v8, v3

    .line 1718
    sub-float/2addr v5, v9

    mul-float/2addr v5, v0

    add-float/2addr v9, v5

    .line 1719
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    invoke-virtual {v0, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1720
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    const/high16 v3, 0x42480000    # 50.0f

    div-float v5, p2, v3

    invoke-static {v5}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v5

    invoke-static {v5}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 1721
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->timeInkL:F

    mul-float/2addr v5, v10

    sub-float v5, v8, v5

    iget-object v6, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, v5, v9, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1722
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1723
    const/high16 v0, 0x42a00000    # 80.0f

    cmpg-float v4, p2, v0

    if-gtz v4, :cond_9c

    return-void

    .line 1724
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

    .line 1725
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeInkW:F

    mul-float/2addr p2, v10

    add-float/2addr v8, p2

    const/high16 p2, 0x41ae0000    # 21.75f

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, p2

    add-float/2addr v8, v0

    .line 1726
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeDigits:F

    mul-float/2addr p2, v10

    div-float/2addr p2, v7

    sub-float/2addr v9, p2

    .line 1727
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 1728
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

    .line 1729
    return-void
.end method

.method private drawMedia(Landroid/graphics/Canvas;FFJ)V
    .registers 35

    .line 2015
    move-object/from16 v7, p0

    move-object/from16 v15, p1

    move/from16 v14, p2

    move/from16 v13, p3

    iget v12, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    .line 2016
    iget v11, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    .line 2017
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    add-float v10, v12, v11

    const v1, 0x431cfae1    # 156.98f

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float v1, v14, v2

    invoke-virtual {v0, v12, v14, v10, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2018
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const/high16 v0, 0x41c00000    # 24.0f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v3, v1, v0

    const v5, 0x36d2d2d2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFI)V

    .line 2019
    invoke-static {}, Ldev/flexy/controlcenter/Media;->art()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 2020
    const v1, 0x426b3333    # 58.8f

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    .line 2021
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

    .line 2022
    const/high16 v16, 0x41d00000    # 26.0f

    const v1, 0x4119999a    # 9.6f

    const/4 v6, 0x0

    const/high16 v17, 0x40000000    # 2.0f

    if-eqz v0, :cond_f7

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_f7

    .line 2023
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->artFor:Landroid/graphics/Bitmap;

    if-ne v0, v3, :cond_6e

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->artShader:Landroid/graphics/BitmapShader;

    if-nez v3, :cond_7b

    .line 2024
    :cond_6e
    iput-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->artFor:Landroid/graphics/Bitmap;

    .line 2025
    new-instance v3, Landroid/graphics/BitmapShader;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, v0, v4, v5}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->artShader:Landroid/graphics/BitmapShader;

    .line 2027
    :cond_7b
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

    .line 2028
    iget-object v4, v7, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v3, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 2029
    iget-object v4, v7, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    iget-object v5, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v3

    sub-float v8, v2, v8

    div-float v8, v8, v17

    add-float/2addr v5, v8

    iget-object v8, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    .line 2030
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v3

    sub-float/2addr v2, v0

    div-float v2, v2, v17

    add-float/2addr v8, v2

    .line 2029
    invoke-virtual {v4, v5, v8}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 2031
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->artShader:Landroid/graphics/BitmapShader;

    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v2}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 2032
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->artShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2033
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-static {v13, v2, v2, v2}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2034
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

    .line 2035
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2036
    goto :goto_152

    .line 2037
    :cond_f7
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2038
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v2, 0x3e3851ec    # 0.18f

    mul-float/2addr v2, v13

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2039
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

    .line 2040
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const/high16 v0, 0x41b00000    # 22.0f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v1, v0

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v0, v16

    const v0, 0x3f333333    # 0.7f

    mul-float/2addr v0, v13

    .line 2041
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v6

    .line 2040
    const-string v1, "music.note"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 2043
    :goto_152
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v1, 0x42a10f5c    # 80.53f

    mul-float/2addr v0, v1

    add-float/2addr v0, v12

    .line 2044
    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v1, v11, v2

    const/high16 v2, 0x42480000    # 50.0f

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    sub-float/2addr v1, v3

    .line 2045
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    invoke-static/range {p3 .. p3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 2046
    invoke-static {}, Ldev/flexy/controlcenter/Media;->title()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    invoke-static {v2, v3, v1}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object v2

    .line 2047
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v5, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const/4 v9, 0x0

    invoke-virtual {v3, v2, v9, v4, v5}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2048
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

    .line 2049
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    const v3, 0x3f1eb852    # 0.62f

    mul-float v18, v13, v3

    invoke-static/range {v18 .. v18}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 2050
    invoke-static {}, Ldev/flexy/controlcenter/Media;->artist()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    invoke-static {v2, v3, v1}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object v1

    .line 2051
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2, v1, v9, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2052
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

    .line 2053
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

    .line 2054
    :cond_1ee
    invoke-static {}, Ldev/flexy/controlcenter/Media;->duration()J

    move-result-wide v0

    .line 2055
    invoke-static {}, Ldev/flexy/controlcenter/Media;->position()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 2056
    const v6, 0x425847ae    # 54.07f

    iget v8, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v8, v6

    add-float v6, v12, v8

    .line 2057
    const v8, 0x4257147b    # 53.77f

    iget v9, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v9, v8

    sub-float v20, v10, v9

    .line 2058
    const v8, 0x42ad6666    # 86.7f

    iget v9, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v9, v8

    add-float v21, v14, v9

    .line 2059
    const/high16 v8, 0x40e00000    # 7.0f

    iget v9, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v22, v9, v8

    .line 2060
    iget-object v8, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v9, 0x3e800000    # 0.25f

    mul-float/2addr v9, v13

    invoke-static {v9}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 2061
    div-float v23, v22, v17

    sub-float v24, v21, v23

    add-float v25, v21, v23

    iget-object v9, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    move-object/from16 v19, v9

    move v9, v6

    move/from16 v26, v10

    move/from16 v10, v24

    move/from16 v27, v11

    move/from16 v11, v20

    move/from16 v28, v12

    move/from16 v12, v25

    move/from16 v13, v23

    move/from16 v14, v23

    move-object/from16 v15, v19

    invoke-virtual/range {v8 .. v15}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 2062
    cmp-long v4, v0, v4

    if-lez v4, :cond_28d

    .line 2063
    sub-float v5, v20, v6

    long-to-float v8, v2

    mul-float/2addr v5, v8

    long-to-float v8, v0

    div-float/2addr v5, v8

    add-float/2addr v5, v6

    .line 2064
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v15

    .line 2065
    sub-float v8, v21, v22

    add-float v9, v21, v22

    move-object/from16 v14, p1

    invoke-virtual {v14, v6, v8, v5, v9}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 2066
    iget-object v5, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v8, 0x3f59999a    # 0.85f

    mul-float v8, v8, p3

    invoke-static {v8}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 2067
    iget-object v5, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    move v9, v6

    move/from16 v10, v24

    move/from16 v11, v20

    move/from16 v12, v25

    move/from16 v13, v23

    move-object v6, v14

    move/from16 v14, v23

    move-wide/from16 p4, v0

    move v0, v15

    move-object v15, v5

    invoke-virtual/range {v8 .. v15}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 2068
    invoke-virtual {v6, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_291

    .line 2062
    :cond_28d
    move-object/from16 v6, p1

    move-wide/from16 p4, v0

    .line 2070
    :goto_291
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    invoke-static/range {v18 .. v18}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 2071
    const-string v0, "--:--"

    if-lez v4, :cond_2a3

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->clock(J)Ljava/lang/String;

    move-result-object v1

    goto :goto_2a4

    :cond_2a3
    move-object v1, v0

    .line 2072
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

    .line 2073
    :cond_2c1
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    const/16 v3, 0xa

    iget-object v4, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const-string v5, "0123456789"

    const/4 v8, 0x0

    invoke-virtual {v2, v5, v8, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2074
    const v2, 0x42ac6666    # 86.2f

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float v2, p2, v3

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    div-float v3, v3, v17

    sub-float/2addr v2, v3

    .line 2075
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v5, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v3, v1, v8, v4, v5}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2076
    const v3, 0x4192b852    # 18.34f

    iget v4, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    add-float v12, v28, v4

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    sub-float/2addr v12, v3

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    invoke-virtual {v6, v1, v12, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2077
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1, v0, v8, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2078
    const v1, 0x41806666    # 16.05f

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v1

    sub-float v10, v26, v3

    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    sub-float/2addr v10, v1

    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    invoke-virtual {v6, v0, v10, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2079
    const v0, 0x42fd6666    # 126.7f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float v8, p2, v1

    .line 2080
    div-float v11, v27, v17

    add-float v12, v28, v11

    .line 2081
    invoke-static/range {p3 .. p3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v9

    .line 2082
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->liked()Z

    move-result v10

    .line 2083
    const v0, 0x41e95c29    # 29.17f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float v2, v28, v1

    const v0, 0x41333333    # 11.2f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v1, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v8

    move v5, v9

    move v6, v10

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->heart(Landroid/graphics/Canvas;FFFIZ)V

    .line 2084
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

    move v6, v9

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 2085
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result v0

    const v1, 0x41f0cccd    # 30.1f

    if-eqz v0, :cond_381

    .line 2086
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

    goto :goto_393

    .line 2088
    :cond_381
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

    .line 2090
    :goto_393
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

    .line 2091
    const v0, 0x41c95c29    # 25.17f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    sub-float v2, v26, v1

    const/high16 v0, 0x41a80000    # 21.0f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v1, v0

    const v0, 0x41a4cccd    # 20.6f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v1, v0

    const-string v1, "airplay.audio"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 2093
    return-void
.end method

.method private drawSeg(Landroid/graphics/Canvas;FF)V
    .registers 21

    .line 1797
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v0, p2

    move/from16 v8, p3

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v2, 0x3e2e147b    # 0.17f

    iget v3, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 1798
    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v3, 0x423eae14    # 47.67f

    iget v4, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    sub-float/2addr v2, v4

    .line 1799
    const v3, 0x41fa6666    # 31.3f

    iget v4, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    .line 1800
    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1801
    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v5, 0x3e8a3d71    # 0.27f

    mul-float/2addr v5, v8

    invoke-static {v5}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1802
    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    add-float v5, v0, v4

    invoke-virtual {v3, v1, v0, v2, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1803
    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const/high16 v9, 0x40000000    # 2.0f

    div-float v5, v4, v9

    iget-object v10, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v5, v5, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1804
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

    .line 1805
    iget v11, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v11, v10

    sub-float/2addr v2, v11

    sub-float/2addr v2, v3

    .line 1806
    iget v10, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v11, 0x40066666    # 2.1f

    mul-float/2addr v10, v11

    add-float/2addr v10, v1

    iget v12, v6, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    mul-float/2addr v12, v2

    add-float/2addr v10, v12

    .line 1807
    const v12, 0x40933333    # 4.6f

    iget v13, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v13, v12

    sub-float/2addr v4, v13

    .line 1808
    iget-object v12, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v13, 0x3f7851ec    # 0.97f

    mul-float/2addr v13, v8

    invoke-static {v13}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v13

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 1809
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

    .line 1810
    iget-object v10, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    div-float/2addr v4, v9

    iget-object v11, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v7, v10, v4, v4, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1811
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

    .line 1812
    const/4 v10, 0x0

    move v11, v10

    :goto_ab
    const/4 v12, 0x2

    if-ge v11, v12, :cond_102

    .line 1813
    iget v12, v6, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    int-to-float v13, v11

    sub-float/2addr v12, v13

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v14, v12}, Ljava/lang/Math;->min(FF)F

    move-result v12

    sub-float/2addr v14, v12

    .line 1814
    iget-object v12, v6, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    const v15, 0x3e3851ec    # 0.18f

    mul-float/2addr v14, v15

    const v15, 0x3f51eb85    # 0.82f

    add-float/2addr v14, v15

    mul-float/2addr v14, v8

    invoke-static {v14, v10, v10, v10}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v14

    invoke-virtual {v12, v14}, Landroid/text/TextPaint;->setColor(I)V

    .line 1815
    iget v12, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v14, 0x40066666    # 2.1f

    mul-float/2addr v12, v14

    add-float/2addr v12, v1

    mul-float/2addr v13, v2

    add-float/2addr v12, v13

    div-float v13, v3, v9

    add-float/2addr v12, v13

    .line 1816
    aget-object v13, v4, v11

    iget-object v15, v6, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    const/high16 v16, 0x41400000    # 12.0f

    iget v14, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v14, v14, v16

    sub-float v14, v3, v14

    invoke-static {v13, v15, v14}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object v13

    .line 1817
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

    .line 1812
    add-int/lit8 v11, v11, 0x1

    goto :goto_ab

    .line 1819
    :cond_102
    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v2, 0x418af5c3    # 17.37f

    iget v3, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    sub-float v11, v1, v3

    .line 1820
    add-float v12, v0, v5

    .line 1821
    const/high16 v0, 0x41880000    # 17.0f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v3, v1, v0

    .line 1822
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    sub-float v1, v11, v3

    sub-float v2, v12, v3

    add-float v4, v11, v3

    add-float v5, v12, v3

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1823
    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFI)V

    .line 1824
    const v0, 0x3fb0a3d7    # 1.38f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    .line 1825
    const v0, 0x41373333    # 11.45f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    sub-float/2addr v2, v1

    div-float/2addr v2, v9

    .line 1826
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1827
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-static {v8, v10, v10, v10}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1828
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

    .line 1829
    iget-object v5, v6, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    move v2, v11

    move v4, v9

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1830
    return-void
.end method

.method private drawShot(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;FF)V
    .registers 15

    .line 1091
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p5, v0

    const/high16 v1, 0x437f0000    # 255.0f

    if-gez v0, :cond_1f

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    int-to-float v5, v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v0

    int-to-float v6, v0

    mul-float/2addr p5, v1

    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->saveLayerAlpha(FFFFI)I

    move-result p5

    goto :goto_23

    .line 1092
    :cond_1f
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result p5

    .line 1093
    :goto_23
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    neg-int v0, v0

    int-to-float v0, v0

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1094
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    int-to-float v0, v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    int-to-float v2, v2

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 1095
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1096
    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v3, p6, v0

    const/high16 v4, 0x40000000    # 2.0f

    const/4 v5, 0x0

    if-gez v3, :cond_6d

    .line 1097
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, v5, v5, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1098
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    mul-float/2addr v1, p6

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1099
    cmpl-float p2, p6, v5

    if-lez p2, :cond_83

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, v5, v5, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_83

    .line 1101
    :cond_6d
    iget-object p4, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, v5, v5, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1102
    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    sub-float/2addr p6, v0

    mul-float/2addr p6, v1

    mul-float/2addr p6, v4

    invoke-static {p6}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1103
    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v5, v5, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1105
    :cond_83
    :goto_83
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1106
    invoke-virtual {p1, p5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1107
    return-void
.end method

.method private drawStack(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V
    .registers 29

    .line 1985
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    iget-object v10, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 1986
    iget-object v0, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v11, 0x1

    sub-int/2addr v0, v11

    const/4 v1, 0x3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1987
    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    invoke-direct {v7, v10}, Ldev/flexy/controlcenter/NotifCenter;->offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v2

    add-float v12, v1, v2

    .line 1988
    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    add-float v13, p3, v1

    .line 1989
    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/high16 v14, 0x40000000    # 2.0f

    div-float/2addr v2, v14

    add-float v15, v1, v2

    .line 1990
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-static/range {p3 .. p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1991
    move v6, v0

    :goto_36
    if-lt v6, v11, :cond_f8

    .line 1992
    iget-object v0, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 1993
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->STACK_SCALE:[F

    add-int/lit8 v1, v6, -0x1

    aget v4, v0, v1

    .line 1994
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    aget v0, v0, v1

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v1

    add-float v3, v13, v0

    .line 1995
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    iget-object v1, v5, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    iget v2, v5, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sub-float v2, v3, v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1996
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 1997
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 1998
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

    .line 1999
    const/4 v6, 0x1

    :goto_8a
    if-ge v6, v14, :cond_cd

    .line 2000
    iget-object v0, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 2001
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->STACK_SCALE:[F

    add-int/lit8 v2, v6, -0x1

    aget v1, v1, v2

    .line 2002
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    aget v2, v3, v2

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v3

    add-float v5, v13, v2

    .line 2003
    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    mul-float/2addr v2, v1

    .line 2004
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

    .line 1999
    add-int/lit8 v6, v18, 0x1

    goto :goto_8a

    .line 2006
    :cond_cd
    const/high16 v16, 0x40000000    # 2.0f

    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v8, v0}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 2007
    move/from16 v1, v19

    move/from16 v0, v20

    invoke-virtual {v8, v0, v0, v15, v1}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 2008
    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    move-object/from16 v2, v21

    iget v0, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sub-float v4, v1, v0

    iget v5, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v6, p4

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V

    .line 2009
    invoke-virtual {v8, v11}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1991
    add-int/lit8 v6, v14, -0x1

    move/from16 v14, v16

    const/4 v11, 0x1

    goto/16 :goto_36

    .line 2011
    :cond_f8
    iget v5, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v10

    move v3, v12

    move/from16 v4, p3

    move/from16 v6, p4

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V

    .line 2012
    return-void
.end method

.method private drawStatus(Landroid/graphics/Canvas;F)V
    .registers 22

    .line 1733
    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    const/4 v1, 0x0

    cmpg-float v2, v9, v1

    if-gtz v2, :cond_c

    return-void

    .line 1734
    :cond_c
    sget-object v10, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    .line 1735
    if-nez v10, :cond_11

    return-void

    .line 1736
    :cond_11
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    sub-int/2addr v2, v3

    int-to-float v11, v2

    .line 1737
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

    .line 1738
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1740
    const v1, 0x4220c28f    # 40.19f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v7, v11, v2

    .line 1741
    const v1, 0x41cf851f    # 25.94f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v2, v7, v2

    .line 1742
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v14, 0x4155999a    # 13.35f

    mul-float/2addr v1, v14

    .line 1743
    div-float v3, v1, v12

    sub-float v3, v13, v3

    .line 1744
    const v4, 0x4089999a    # 4.3f

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    .line 1745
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

    .line 1746
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v6, v9

    invoke-static {v6}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1747
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    add-float v6, v3, v1

    invoke-virtual {v4, v2, v3, v7, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1748
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v8, v1, v5, v5, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1749
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 1750
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 1751
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    iget-object v14, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    sget-object v12, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v14, v5, v5, v12}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 1752
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v8, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1753
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->charging:Z

    if-eqz v1, :cond_9b

    const v1, -0xcb38a7

    goto :goto_ab

    :cond_9b
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->powerSave:Z

    if-eqz v1, :cond_a2

    const/16 v1, -0x3400

    goto :goto_ab

    .line 1754
    :cond_a2
    const/16 v1, 0x14

    if-gt v15, v1, :cond_aa

    const v1, -0xc4d0

    goto :goto_ab

    :cond_aa
    const/4 v1, -0x1

    .line 1755
    :goto_ab
    iget-object v5, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-static {v1, v9}, Ldev/flexy/controlcenter/NotifCenter;->withAlpha(IF)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1756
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

    .line 1757
    invoke-virtual {v8, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1758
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

    .line 1759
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

    .line 1760
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr v2, v3

    iget v4, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v8, v1, v2, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1762
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->wifiConnected:Z

    const v14, 0x3e99999a    # 0.3f

    if-eqz v1, :cond_1a3

    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-nez v1, :cond_1a3

    .line 1763
    const v1, 0x42a69eb8    # 83.31f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v15, v11, v2

    .line 1764
    const v1, 0x4198a3d7    # 19.08f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v16, v2, v1

    .line 1765
    const v1, 0x4161c28f    # 14.11f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v17, v2, v1

    .line 1766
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

    .line 1767
    :goto_13e
    if-ge v6, v2, :cond_192

    .line 1768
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

    .line 1769
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v7

    .line 1770
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 1771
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

    .line 1773
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v8, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1774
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

    .line 1775
    invoke-virtual {v8, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1776
    goto :goto_1a3

    .line 1777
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

    .line 1781
    :cond_1a3
    :goto_1a3
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-eqz v1, :cond_1c9

    .line 1782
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

    .line 1783
    :cond_1c9
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->hasSim:Z

    if-eqz v1, :cond_233

    .line 1784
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

    .line 1785
    new-array v4, v3, [F

    fill-array-data v4, :array_234

    .line 1786
    const v5, 0x40d5c28f    # 6.68f

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v5

    add-float/2addr v13, v6

    .line 1787
    nop

    :goto_1ec
    if-ge v2, v3, :cond_233

    .line 1788
    const v5, 0x40af0a3d    # 5.47f

    int-to-float v6, v2

    mul-float/2addr v6, v5

    const v5, 0x42f0a3d7    # 120.32f

    sub-float/2addr v5, v6

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v6

    sub-float v5, v11, v5

    .line 1789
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

    .line 1790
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

    .line 1791
    iget-object v5, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v7, 0x3f800000    # 1.0f

    mul-float/2addr v6, v7

    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v10, v7

    iget-object v12, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v8, v5, v6, v10, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1787
    add-int/lit8 v2, v2, 0x1

    goto :goto_1ec

    .line 1794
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

    .line 1904
    nop

    .line 1905
    nop

    .line 1906
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1907
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v2, p4

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v3}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1908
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

    .line 1909
    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 1908
    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1910
    const v0, 0x3f19999a    # 0.6f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v0

    .line 1911
    sub-float/2addr p3, v3

    invoke-static {v2, p3}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 1912
    iget p3, p2, Landroid/graphics/RectF;->top:F

    add-float v6, p3, v3

    .line 1913
    iget p3, p2, Landroid/graphics/RectF;->bottom:F

    sub-float v8, p3, v3

    .line 1914
    sub-float p3, v8, v6

    invoke-direct {p0, p3, v9}, Ldev/flexy/controlcenter/NotifCenter;->litShader(FF)Landroid/graphics/LinearGradient;

    move-result-object p3

    .line 1915
    if-nez p3, :cond_56

    return-void

    .line 1916
    :cond_56
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v2, v6}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 1917
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {p3, v0}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 1918
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1919
    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    const v0, 0x3ed70a3d    # 0.42f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1920
    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    const/high16 v0, 0x437f0000    # 255.0f

    invoke-static {p4}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result p4

    mul-float/2addr p4, v0

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1921
    iget p3, p2, Landroid/graphics/RectF;->left:F

    add-float v5, p3, v3

    iget p2, p2, Landroid/graphics/RectF;->right:F

    sub-float v7, p2, v3

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object p2

    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1922
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1923
    return-void
.end method

.method private static ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;
    .registers 4

    .line 2253
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 2254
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

    .line 2380
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 2381
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_f

    .line 2382
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 2383
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    .line 2385
    :cond_f
    return-void
.end method

.method private static face(IF)Landroid/graphics/Typeface;
    .registers 3

    .line 1514
    nop

    .line 1516
    :try_start_1
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Symbols;->text(IF)Landroid/graphics/Typeface;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    .line 1519
    goto :goto_8

    .line 1517
    :catchall_6
    move-exception p1

    const/4 p1, 0x0

    .line 1520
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

    .line 827
    const/4 v0, 0x0

    if-eqz p1, :cond_29

    if-nez p0, :cond_6

    goto :goto_29

    .line 828
    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v1, p1, :cond_d

    return-object p0

    .line 829
    :cond_d
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_28

    .line 830
    check-cast p0, Landroid/view/ViewGroup;

    .line 831
    const/4 v1, 0x0

    :goto_14
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_28

    .line 832
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1}, Ldev/flexy/controlcenter/NotifCenter;->find(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    .line 833
    if-eqz v2, :cond_25

    return-object v2

    .line 831
    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 836
    :cond_28
    return-object v0

    .line 827
    :cond_29
    :goto_29
    return-object v0
.end method

.method private findStatusClock()V
    .registers 10

    .line 949
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clockFound:Z

    .line 951
    :try_start_3
    const-string v1, "android.view.WindowManagerGlobal"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 952
    const-string v2, "getInstance"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 953
    const-string v3, "mRoots"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 954
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 955
    new-instance v4, Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 956
    const-string v1, "clock"

    invoke-static {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->id(Landroid/view/View;Ljava/lang/String;)I

    move-result v1

    .line 957
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getRootView()Landroid/view/View;

    move-result-object v2

    .line 958
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3b
    :goto_3b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 959
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "getView"

    new-array v8, v0, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v0, [Ljava/lang/Object;

    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 960
    instance-of v6, v5, Landroid/view/View;

    if-eqz v6, :cond_3b

    if-ne v5, v2, :cond_5e

    goto :goto_3b

    .line 961
    :cond_5e
    check-cast v5, Landroid/view/View;

    .line 962
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 963
    instance-of v7, v6, Landroid/view/WindowManager$LayoutParams;

    if-eqz v7, :cond_3b

    check-cast v6, Landroid/view/WindowManager$LayoutParams;

    iget v6, v6, Landroid/view/WindowManager$LayoutParams;->type:I

    const/16 v7, 0x7d0

    if-eq v6, v7, :cond_71

    .line 965
    goto :goto_3b

    .line 967
    :cond_71
    invoke-static {v5, v1}, Ldev/flexy/controlcenter/NotifCenter;->find(Landroid/view/View;I)Landroid/view/View;

    move-result-object v5

    .line 968
    instance-of v6, v5, Landroid/widget/TextView;

    if-eqz v6, :cond_3b

    invoke-virtual {v5}, Landroid/view/View;->isShown()Z

    move-result v6

    if-nez v6, :cond_80

    goto :goto_3b

    .line 969
    :cond_80
    check-cast v5, Landroid/widget/TextView;

    .line 970
    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    .line 971
    if-eqz v6, :cond_3b

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_8f

    goto :goto_3b

    .line 972
    :cond_8f
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 973
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->getLocationOnScreen([I)V

    .line 974
    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 975
    invoke-virtual {v5}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    iget-object v7, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v4, v2, v0, v6, v7}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 976
    invoke-virtual {v5}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v2

    .line 977
    const/4 v4, 0x0

    if-eqz v2, :cond_b2

    invoke-virtual {v2, v0}, Landroid/text/Layout;->getLineLeft(I)F

    move-result v2

    goto :goto_b3

    :cond_b2
    move v2, v4

    .line 978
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

    .line 980
    aget v1, v1, v3

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    sub-int/2addr v1, v2

    invoke-virtual {v5}, Landroid/widget/TextView;->getBaseline()I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->clockBase:F

    .line 981
    invoke-virtual {v5}, Landroid/widget/TextView;->getTextSize()F

    move-result v1

    invoke-virtual {v5}, Landroid/widget/TextView;->getScaleY()F

    move-result v2

    mul-float/2addr v1, v2

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->clockSize:F

    .line 982
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->clockSize:F

    cmpl-float v1, v1, v4

    if-lez v1, :cond_e6

    move v0, v3

    :cond_e6
    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clockFound:Z
    :try_end_e8
    .catchall {:try_start_3 .. :try_end_e8} :catchall_ea

    .line 983
    return-void

    .line 987
    :cond_e9
    goto :goto_f0

    .line 985
    :catchall_ea
    move-exception v0

    .line 986
    const-string v1, "notification center: status bar clock"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 988
    :goto_f0
    return-void
.end method

.method private fonts()V
    .registers 6

    .line 1487
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsFor:F

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_9

    return-void

    .line 1488
    :cond_9
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsFor:F

    .line 1489
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    const/16 v1, 0x24e

    const v2, 0x420c3d71    # 35.06f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1490
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1491
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    const v2, 0x41bae148    # 23.36f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1492
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1493
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    const/16 v2, 0x1fe

    const/high16 v3, 0x41500000    # 13.0f

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1494
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1495
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    const v2, 0x4164cccd    # 14.3f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1496
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1497
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    const/16 v3, 0x190

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1498
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v2

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1499
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1500
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v2

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1501
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    const/high16 v2, 0x41880000    # 17.0f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1502
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1503
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1504
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1505
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    const/high16 v1, 0x41480000    # 12.5f

    invoke-static {v3, v1}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1506
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1508
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 1509
    const v1, 0x418f3333    # 17.9f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    iget v1, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v1, v0

    sub-float/2addr v2, v1

    iput v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lineExtra:F

    .line 1510
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->textAt:J

    .line 1511
    return-void
.end method

.method private glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFI)V
    .registers 13

    .line 1840
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1841
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    ushr-int/lit8 v1, p5, 0x18

    int-to-float v1, v1

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v1, v2

    mul-float/2addr v1, p4

    invoke-static {p5, v1}, Ldev/flexy/controlcenter/NotifCenter;->withAlpha(IF)I

    move-result p5

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1842
    iget v2, p2, Landroid/graphics/RectF;->left:F

    iget v3, p2, Landroid/graphics/RectF;->top:F

    iget v4, p2, Landroid/graphics/RectF;->right:F

    iget v5, p2, Landroid/graphics/RectF;->bottom:F

    move-object v1, p0

    move v6, p3

    invoke-direct/range {v1 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object p5

    .line 1843
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p5, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1844
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v1

    const v2, 0x3f99999a    # 1.2f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3c

    invoke-direct {p0, p1, p5, p2, p4}, Ldev/flexy/controlcenter/NotifCenter;->glow(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/RectF;F)V

    .line 1845
    :cond_3c
    invoke-direct {p0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/NotifCenter;->edges(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V

    .line 1846
    return-void
.end method

.method private glow(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/RectF;F)V
    .registers 22

    .line 1854
    move-object/from16 v0, p0

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->height()F

    move-result v5

    .line 1855
    const/4 v9, 0x0

    cmpg-float v1, v5, v9

    if-gtz v1, :cond_c

    return-void

    .line 1856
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

    .line 1857
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->glows:Ljava/util/HashMap;

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/LinearGradient;

    .line 1858
    if-nez v1, :cond_c3

    .line 1859
    nop

    .line 1860
    const v1, 0x400ccccd    # 2.2f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    div-float/2addr v2, v5

    .line 1861
    const v1, 0x4059999a    # 3.4f

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v1

    div-float/2addr v3, v5

    .line 1862
    const/16 v1, 0xe

    new-array v7, v1, [F

    .line 1863
    new-array v6, v1, [I

    .line 1864
    const/4 v1, 0x0

    move v4, v1

    :goto_48
    const v8, 0x3ccccccd    # 0.025f

    const/high16 v12, 0x3f400000    # 0.75f

    const v13, 0x3efae148    # 0.49f

    const/4 v14, 0x6

    if-gt v4, v14, :cond_72

    .line 1865
    int-to-float v14, v4

    mul-float/2addr v14, v2

    mul-float/2addr v14, v12

    invoke-static {v13, v14}, Ljava/lang/Math;->min(FF)F

    move-result v12

    .line 1866
    aput v12, v7, v4

    .line 1867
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

    .line 1864
    add-int/lit8 v4, v4, 0x1

    goto :goto_48

    .line 1869
    :cond_72
    nop

    :goto_73
    if-gt v1, v14, :cond_ae

    .line 1870
    rsub-int/lit8 v2, v1, 0x6

    int-to-float v2, v2

    mul-float/2addr v2, v3

    mul-float/2addr v2, v12

    invoke-static {v13, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 1871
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

    .line 1872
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

    .line 1869
    const/high16 v12, 0x3f400000    # 0.75f

    const v13, 0x3efae148    # 0.49f

    const/4 v14, 0x6

    goto :goto_73

    .line 1874
    :cond_ae
    new-instance v12, Landroid/graphics/LinearGradient;

    const/4 v4, 0x0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, v12

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 1875
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->glows:Ljava/util/HashMap;

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v12

    .line 1877
    :cond_c3
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    move-object/from16 v3, p3

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {v2, v9, v3}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 1878
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 1879
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1880
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1881
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v2, 0x437f0000    # 255.0f

    invoke-static/range {p4 .. p4}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v3

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1882
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    invoke-virtual {v2, v3, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1883
    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1884
    return-void
.end method

.method private static group(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;Landroid/service/notification/NotificationListenerService$Ranking;)I
    .registers 8

    .line 1226
    iget-object v0, p1, Landroid/app/Notification;->category:Ljava/lang/String;

    .line 1227
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1228
    const-string v1, "call"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f7

    const-string v1, "missed_call"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f7

    .line 1229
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

    .line 1232
    :cond_36
    iget v1, p1, Landroid/app/Notification;->flags:I

    const/4 v2, 0x2

    and-int/2addr v1, v2

    if-eqz v1, :cond_68

    .line 1233
    const-string v1, "progress"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_67

    .line 1234
    const-string v1, "navigation"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    .line 1235
    const-string v1, "stopwatch"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    .line 1236
    const-string v1, "workout"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    iget-object v1, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 1237
    const-string v4, "android.progressMax"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-lez v1, :cond_68

    .line 1238
    :cond_67
    return v3

    .line 1240
    :cond_68
    const-string v1, "alarm"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f6

    const-string v1, "reminder"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f6

    .line 1241
    const-string v3, "event"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f6

    const-string v3, "calendar"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_f6

    .line 1242
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f6

    const-string v1, "clockpackage"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f6

    .line 1243
    const-string v1, "deskclock"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_9f

    goto :goto_f6

    .line 1246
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

    .line 1247
    invoke-virtual {p2}, Landroid/service/notification/NotificationListenerService$Ranking;->isConversation()Z

    move-result p2

    if-nez p2, :cond_f4

    :cond_b7
    iget-object p1, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 1248
    const-string p2, "android.messages"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_f4

    .line 1249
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

    .line 1250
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

    .line 1253
    :cond_f2
    const/4 p0, 0x4

    return p0

    .line 1251
    :cond_f4
    :goto_f4
    const/4 p0, 0x3

    return p0

    .line 1244
    :cond_f6
    :goto_f6
    return v2

    .line 1230
    :cond_f7
    :goto_f7
    const/4 p0, 0x1

    return p0
.end method

.method private static guard()V
    .registers 1

    .line 786
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 787
    if-eqz v0, :cond_12

    iget-boolean v0, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->hideOneUi(Z)V

    .line 788
    :cond_12
    return-void
.end method

.method private headerText(J)V
    .registers 8

    .line 1557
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

    .line 1558
    :cond_13
    iput-wide p1, p0, Ldev/flexy/controlcenter/NotifCenter;->textAt:J

    .line 1559
    new-instance p1, Ljava/util/Date;

    invoke-direct {p1}, Ljava/util/Date;-><init>()V

    .line 1560
    new-instance p2, Ljava/text/SimpleDateFormat;

    .line 1561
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

    .line 1562
    invoke-virtual {p2, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    .line 1563
    new-instance p2, Ljava/text/SimpleDateFormat;

    .line 1564
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-string v1, "MMMdEEE"

    invoke-static {v0, v1}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1565
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {p2, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {p2, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    .line 1566
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2, v0, v1}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1567
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeInkL:F

    .line 1568
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeInkW:F

    .line 1569
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const-string v0, "0123456789"

    const/16 v1, 0xa

    invoke-virtual {p1, v0, v2, v1, p2}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1570
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    neg-int p1, p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeDigits:F

    .line 1571
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p1, p2, v2, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1572
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateInkL:F

    .line 1573
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p1, v0, v2, v1, p2}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1574
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    neg-int p1, p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateDigits:F

    .line 1575
    return-void
.end method

.method private heart(Landroid/graphics/Canvas;FFFIZ)V
    .registers 52

    .line 2115
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v9, p2

    move/from16 v10, p5

    const/high16 v2, 0x3fe00000    # 1.75f

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v11, v3, v2

    .line 2116
    if-eqz p6, :cond_13

    move/from16 v2, p4

    goto :goto_19

    :cond_13
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v11, v2

    sub-float v2, p4, v2

    .line 2117
    :goto_19
    const v3, 0x3f47ae14    # 0.78f

    mul-float/2addr v3, v2

    sub-float v3, p3, v3

    .line 2118
    const v4, 0x3f6b851f    # 0.92f

    mul-float/2addr v4, v2

    add-float v8, p3, v4

    .line 2119
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 2120
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    const v5, 0x3e6147ae    # 0.22f

    mul-float/2addr v5, v2

    add-float v12, v3, v5

    invoke-virtual {v4, v9, v12}, Landroid/graphics/Path;->moveTo(FF)V

    .line 2121
    iget-object v13, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    const v4, 0x3e3851ec    # 0.18f

    mul-float v20, v2, v4

    sub-float v5, v9, v20

    const v4, 0x3da3d70a    # 0.08f

    mul-float/2addr v4, v2

    sub-float v21, v3, v4

    const v4, 0x3f1eb852    # 0.62f

    mul-float v22, v2, v4

    sub-float v16, v9, v22

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v2

    sub-float v23, v3, v4

    const v6, 0x3f5c28f6    # 0.86f

    mul-float v24, v2, v6

    sub-float v18, v9, v24

    add-float v31, v3, v4

    move v14, v5

    move/from16 v15, v21

    move/from16 v17, v23

    move/from16 v19, v31

    invoke-virtual/range {v13 .. v19}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 2123
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    const v6, 0x3f8ccccd    # 1.1f

    mul-float v13, v2, v6

    sub-float v33, v9, v13

    const v6, 0x3eb851ec    # 0.36f

    mul-float/2addr v6, v2

    add-float v29, v3, v6

    const v3, 0x3f8a3d71    # 1.08f

    mul-float v14, v2, v3

    sub-float v35, v9, v14

    const v3, 0x3dcccccd    # 0.1f

    mul-float/2addr v3, v2

    add-float v27, p3, v3

    const v6, 0x3f4ccccd    # 0.8f

    mul-float v15, v2, v6

    sub-float v37, v9, v15

    const v6, 0x3ecccccd    # 0.4f

    mul-float/2addr v6, v2

    add-float v44, p3, v6

    move-object/from16 v32, v4

    move/from16 v34, v29

    move/from16 v36, v27

    move/from16 v38, v44

    invoke-virtual/range {v32 .. v38}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 2125
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    const v6, 0x3f0ccccd    # 0.55f

    mul-float v16, v2, v6

    sub-float v6, v9, v16

    const v7, 0x3f28f5c3    # 0.66f

    mul-float/2addr v2, v7

    add-float v42, p3, v2

    sub-float v40, v8, v3

    move-object v2, v4

    move v3, v6

    move/from16 v4, v42

    move/from16 v6, v40

    move/from16 v7, p2

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 2127
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    add-float v5, v9, v20

    add-float v41, v9, v16

    add-float v43, v9, v15

    move-object/from16 v38, v2

    move/from16 v39, v5

    invoke-virtual/range {v38 .. v44}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 2129
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    add-float v26, v9, v14

    add-float v28, v9, v13

    add-float v30, v9, v24

    move-object/from16 v25, v2

    invoke-virtual/range {v25 .. v31}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 2131
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    add-float v3, v9, v22

    move/from16 v4, v23

    move/from16 v6, v21

    move v8, v12

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 2133
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 2134
    if-eqz p6, :cond_f6

    .line 2135
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2136
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 2137
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_10e

    .line 2139
    :cond_f6
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 2140
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2141
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 2142
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2144
    :goto_10e
    return-void
.end method

.method private static hideOneUi(Z)V
    .registers 5

    .line 791
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->host:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 792
    if-nez v0, :cond_b

    return-void

    .line 793
    :cond_b
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 794
    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_30

    .line 795
    :cond_1b
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getRootView()Landroid/view/View;

    move-result-object v1

    const-string v2, "notification_stack_scroller"

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/NotifCenter;->id(Landroid/view/View;Ljava/lang/String;)I

    move-result v2

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->find(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    .line 796
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    .line 798
    :cond_30
    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->header:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 799
    if-eqz v2, :cond_40

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eq v3, v0, :cond_4b

    .line 800
    :cond_40
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->motionChild(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 801
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->header:Ljava/lang/ref/WeakReference;

    .line 803
    :cond_4b
    invoke-static {v1, p0}, Ldev/flexy/controlcenter/NotifCenter;->clipped(Landroid/view/View;Z)V

    .line 804
    invoke-static {v2, p0}, Ldev/flexy/controlcenter/NotifCenter;->clipped(Landroid/view/View;Z)V

    .line 805
    return-void
.end method

.method private icon(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 11

    .line 1272
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    .line 1273
    :cond_11
    nop

    .line 1274
    const v0, 0x4215999a    # 37.4f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    const/high16 v0, 0x3fc00000    # 1.5f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v1, 0x10

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1276
    const/4 v1, 0x0

    :try_start_26
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    .line 1277
    if-eqz v2, :cond_5e

    .line 1278
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1279
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1280
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    new-instance v6, Landroid/graphics/RectF;

    int-to-float v0, v0

    const/4 v7, 0x0

    invoke-direct {v6, v7, v7, v0, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v8, 0x3e65119d    # 0.2237f

    mul-float/2addr v8, v0

    invoke-static {v5, v6, v8}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1282
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v7, v7, v0, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {v4, v2, v1, v5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1283
    move-object v1, v3

    goto :goto_75

    .line 1284
    :cond_5e
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->oneUiIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 1285
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1286
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1287
    const/4 v5, 0x0

    invoke-virtual {v2, v5, v5, v0, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1288
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_74
    .catchall {:try_start_26 .. :try_end_74} :catchall_76

    move-object v1, v3

    .line 1292
    :goto_75
    goto :goto_78

    .line 1290
    :catchall_76
    move-exception v0

    .line 1291
    nop

    .line 1293
    :goto_78
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1294
    return-object v1
.end method

.method private static id(Landroid/view/View;Ljava/lang/String;)I
    .registers 4

    .line 820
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

    .line 821
    :catchall_13
    move-exception p0

    .line 822
    const/4 p0, 0x0

    return p0
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .registers 11

    .line 453
    const-string v0, "notification center: "

    const-string v1, "dispatchTouchEvent"

    sget-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->hooked:Z

    if-eqz v2, :cond_9

    return-void

    .line 454
    :cond_9
    const/4 v2, 0x1

    sput-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->hooked:Z

    .line 456
    const/4 v2, 0x0

    :try_start_d
    const-string v3, "com.android.systemui.statusbar.NotificationListener"

    invoke-static {v3, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 457
    new-instance v4, Ldev/flexy/controlcenter/NotifCenter$3;

    invoke-direct {v4}, Ldev/flexy/controlcenter/NotifCenter$3;-><init>()V

    .line 470
    invoke-static {v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->size()I

    move-result v5

    .line 471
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

    .line 473
    invoke-static {v3, v8, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->size()I

    move-result v8

    add-int/2addr v5, v8

    .line 471
    add-int/lit8 v7, v7, 0x1

    goto :goto_2d

    .line 475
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

    .line 478
    goto :goto_5f

    .line 476
    :catchall_59
    move-exception v3

    .line 477
    const-string v4, "notification center: no com.android.systemui.statusbar.NotificationListener"

    invoke-static {v4, v3}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 483
    :goto_5f
    :try_start_5f
    const-string v3, "com.android.systemui.shade.NotificationShadeWindowView"

    invoke-static {v3, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 484
    new-instance v4, Ldev/flexy/controlcenter/NotifCenter$4;

    invoke-direct {v4}, Ldev/flexy/controlcenter/NotifCenter$4;-><init>()V

    invoke-static {v3, v1, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v3

    .line 497
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    .line 498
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

    .line 501
    goto :goto_93

    .line 499
    :catchall_8d
    move-exception v0

    .line 500
    const-string v3, "notification center: no com.android.systemui.shade.NotificationShadeWindowView"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 505
    :goto_93
    :try_start_93
    const-string v0, "com.android.systemui.statusbar.notification.stack.NotificationStackScrollLayout"

    invoke-static {v0, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 506
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$5;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$5;-><init>()V

    .line 515
    invoke-static {p0, v1, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 516
    const-string v1, "onInterceptTouchEvent"

    invoke-static {p0, v1, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 517
    const-string v1, "onTouchEvent"

    invoke-static {p0, v1, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_ab
    .catchall {:try_start_93 .. :try_end_ab} :catchall_ac

    .line 520
    goto :goto_b2

    .line 518
    :catchall_ac
    move-exception p0

    .line 519
    const-string v0, "notification center: no com.android.systemui.statusbar.notification.stack.NotificationStackScrollLayout"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 521
    :goto_b2
    return-void
.end method

.method private label(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1258
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 1259
    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 1260
    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 1261
    if-eqz p1, :cond_18

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_19

    :cond_18
    return-object v0

    .line 1262
    :catchall_19
    move-exception p1

    .line 1263
    return-object v0
.end method

.method private layoutRows()V
    .registers 20

    .line 1353
    move-object/from16 v7, p0

    const/4 v8, 0x1

    iput-boolean v8, v7, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1354
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1355
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    .line 1356
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v9

    .line 1357
    if-lez v0, :cond_247

    if-gtz v9, :cond_18

    goto/16 :goto_247

    .line 1358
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

    .line 1359
    int-to-float v0, v0

    const/high16 v1, 0x41d80000    # 27.0f

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    .line 1360
    const/high16 v1, 0x44020000    # 520.0f

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iput v1, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    .line 1361
    const v1, 0x415547ae    # 13.33f

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr v2, v0

    iput v2, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    .line 1362
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    add-float/2addr v0, v1

    iput v0, v7, Ldev/flexy/controlcenter/NotifCenter;->right:F

    .line 1363
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->fonts()V

    .line 1364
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

    .line 1365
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

    .line 1366
    const v0, 0x43269eb8    # 166.62f

    invoke-direct {v7, v0}, Ldev/flexy/controlcenter/NotifCenter;->sy(F)F

    move-result v4

    .line 1367
    nop

    .line 1368
    nop

    .line 1369
    invoke-static {}, Ldev/flexy/controlcenter/Media;->has()Z

    move-result v0

    const/4 v10, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_af

    .line 1370
    const v0, 0x431cfae1    # 156.98f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v1, v0

    const/4 v6, 0x0

    const/4 v1, 0x2

    const-string v2, "media"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v4

    .line 1371
    const/4 v3, 0x2

    move v0, v8

    goto :goto_b0

    .line 1369
    :cond_af
    move v0, v10

    .line 1373
    :goto_b0
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 1374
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

    .line 1375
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

    .line 1376
    :cond_e9
    sget v1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    const v13, 0x41f4cccd    # 30.6f

    const/4 v14, 0x0

    if-ne v1, v8, :cond_12d

    .line 1377
    nop

    :goto_f2
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v1

    if-ge v10, v1, :cond_20f

    .line 1378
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

    .line 1379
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

    .line 1380
    nop

    .line 1377
    add-int/lit8 v10, v10, 0x1

    move v0, v8

    move v3, v15

    goto :goto_f2

    .line 1383
    :cond_12d
    move v15, v10

    :goto_12e
    const/4 v1, 0x4

    if-gt v15, v1, :cond_20f

    .line 1384
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1385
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

    .line 1386
    :cond_14e
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_156

    goto/16 :goto_20b

    .line 1387
    :cond_156
    if-ne v15, v1, :cond_1c7

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v8, :cond_1c7

    iget-boolean v2, v7, Ldev/flexy/controlcenter/NotifCenter;->stackOpen:Z

    if-nez v2, :cond_1c7

    .line 1388
    if-eqz v0, :cond_168

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v13

    goto :goto_169

    :cond_168
    move v0, v14

    :goto_169
    add-float/2addr v4, v0

    .line 1389
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$Row;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$Row;-><init>()V

    .line 1390
    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    .line 1391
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

    .line 1392
    add-int/lit8 v1, v3, 0x1

    iput v3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    .line 1393
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 1394
    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/NotifCenter$Item;

    iput-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 1395
    iput-object v6, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    .line 1396
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v8

    const/4 v3, 0x3

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1397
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

    .line 1398
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1399
    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v4, v0

    .line 1400
    nop

    .line 1401
    move v3, v1

    move v0, v8

    goto :goto_20b

    .line 1403
    :cond_1c7
    move v12, v10

    :goto_1c8
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    if-ge v12, v1, :cond_20b

    .line 1404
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

    .line 1405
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

    .line 1406
    nop

    .line 1403
    add-int/lit8 v12, v12, 0x1

    move v0, v8

    move/from16 v3, v16

    move-object/from16 v6, v18

    goto :goto_1c8

    .line 1383
    :cond_20b
    :goto_20b
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_12e

    .line 1410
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

    .line 1411
    :cond_227
    const/high16 v0, 0x42400000    # 48.0f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float/2addr v4, v1

    .line 1412
    int-to-float v0, v9

    sub-float/2addr v4, v0

    invoke-static {v14, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v7, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    .line 1413
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v14, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v7, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 1414
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->settleRows()V

    .line 1415
    return-void

    .line 1357
    :cond_247
    :goto_247
    return-void
.end method

.method private like()V
    .registers 7

    .line 2205
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Media;->controller()Landroid/media/session/MediaController;

    move-result-object v0

    .line 2206
    if-nez v0, :cond_7

    return-void

    .line 2207
    :cond_7
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->liked()Z

    move-result v1

    .line 2208
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->likeAction(Landroid/media/session/MediaController;)Landroid/media/session/PlaybackState$CustomAction;

    move-result-object v2

    .line 2209
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getRatingType()I

    move-result v3

    .line 2210
    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_20

    .line 2211
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/media/session/MediaController$TransportControls;->sendCustomAction(Landroid/media/session/PlaybackState$CustomAction;Landroid/os/Bundle;)V

    goto :goto_59

    .line 2212
    :cond_20
    if-ne v3, v5, :cond_33

    .line 2213
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    if-nez v1, :cond_2a

    move v2, v5

    goto :goto_2b

    :cond_2a
    move v2, v4

    :goto_2b
    invoke-static {v2}, Landroid/media/Rating;->newHeartRating(Z)Landroid/media/Rating;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/media/session/MediaController$TransportControls;->setRating(Landroid/media/Rating;)V

    goto :goto_59

    .line 2214
    :cond_33
    const/4 v2, 0x2

    if-ne v3, v2, :cond_49

    .line 2215
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    if-eqz v1, :cond_41

    invoke-static {v3}, Landroid/media/Rating;->newUnratedRating(I)Landroid/media/Rating;

    move-result-object v2

    goto :goto_45

    .line 2216
    :cond_41
    invoke-static {v5}, Landroid/media/Rating;->newThumbRating(Z)Landroid/media/Rating;

    move-result-object v2

    .line 2215
    :goto_45
    invoke-virtual {v0, v2}, Landroid/media/session/MediaController$TransportControls;->setRating(Landroid/media/Rating;)V

    goto :goto_59

    .line 2219
    :cond_49
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    if-nez v1, :cond_51

    move v2, v5

    goto :goto_52

    :cond_51
    move v2, v4

    :goto_52
    invoke-static {v2}, Landroid/media/Rating;->newHeartRating(Z)Landroid/media/Rating;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/media/session/MediaController$TransportControls;->setRating(Landroid/media/Rating;)V

    .line 2221
    :goto_59
    if-nez v1, :cond_5c

    move v4, v5

    :cond_5c
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->likeShown:Ljava/lang/Boolean;

    .line 2222
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/NotifCenter;->likeAt:J

    .line 2223
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z
    :try_end_6c
    .catchall {:try_start_0 .. :try_end_6c} :catchall_6d

    .line 2226
    goto :goto_73

    .line 2224
    :catchall_6d
    move-exception v0

    .line 2225
    const-string v1, "notification center: like"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2227
    :goto_73
    return-void
.end method

.method private static likeAction(Landroid/media/session/MediaController;)Landroid/media/session/PlaybackState$CustomAction;
    .registers 5

    .line 2153
    const/4 v0, 0x0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p0

    goto :goto_9

    :cond_8
    move-object p0, v0

    .line 2154
    :goto_9
    if-eqz p0, :cond_cc

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getCustomActions()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_13

    goto/16 :goto_cc

    .line 2155
    :cond_13
    nop

    .line 2156
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getCustomActions()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1c
    :goto_1c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_cb

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/PlaybackState$CustomAction;

    .line 2157
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Landroid/media/session/PlaybackState$CustomAction;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Landroid/media/session/PlaybackState$CustomAction;->getName()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 2158
    const-string v3, "dislike"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1c

    const-string v3, "thumbs_down"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1c

    const-string v3, "thumb_down"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1c

    .line 2159
    const-string v3, "thumbs down"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6e

    .line 2160
    goto :goto_1c

    .line 2162
    :cond_6e
    const-string v3, "like"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c9

    const-string v3, "heart"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c9

    const-string v3, "favo"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c9

    .line 2163
    const-string v3, "love"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c9

    const-string v3, "thumb"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c9

    const-string v3, "collection"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c9

    .line 2164
    const-string v3, "library"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c9

    const-string v3, "saved"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c9

    const-string v3, "\u043b\u0430\u0439\u043a"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c9

    .line 2165
    const-string v3, "\u043d\u0440\u0430\u0432"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c9

    const-string v3, "\u0438\u0437\u0431\u0440\u0430\u043d"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_c7

    goto :goto_c9

    .line 2169
    :cond_c7
    goto/16 :goto_1c

    .line 2166
    :cond_c9
    :goto_c9
    nop

    .line 2167
    move-object v0, v1

    .line 2170
    :cond_cb
    return-object v0

    .line 2154
    :cond_cc
    :goto_cc
    return-object v0
.end method

.method private static liked()Z
    .registers 6

    .line 2183
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->likeShown:Ljava/lang/Boolean;

    if-eqz v0, :cond_18

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Ldev/flexy/controlcenter/NotifCenter;->likeAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-gez v0, :cond_18

    .line 2184
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->likeShown:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 2186
    :cond_18
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->likeShown:Ljava/lang/Boolean;

    .line 2188
    const/4 v1, 0x0

    :try_start_1c
    invoke-static {}, Ldev/flexy/controlcenter/Media;->controller()Landroid/media/session/MediaController;

    move-result-object v2

    .line 2189
    if-nez v2, :cond_23

    return v1

    .line 2190
    :cond_23
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v3

    .line 2191
    if-eqz v3, :cond_2f

    const-string v0, "android.media.metadata.USER_RATING"

    invoke-virtual {v3, v0}, Landroid/media/MediaMetadata;->getRating(Ljava/lang/String;)Landroid/media/Rating;

    move-result-object v0

    .line 2192
    :cond_2f
    const/4 v3, 0x1

    if-eqz v0, :cond_4f

    invoke-virtual {v0}, Landroid/media/Rating;->isRated()Z

    move-result v4

    if-eqz v4, :cond_4f

    .line 2193
    invoke-virtual {v0}, Landroid/media/Rating;->getRatingStyle()I

    move-result v4

    if-ne v4, v3, :cond_43

    invoke-virtual {v0}, Landroid/media/Rating;->hasHeart()Z

    move-result v0

    return v0

    .line 2194
    :cond_43
    invoke-virtual {v0}, Landroid/media/Rating;->getRatingStyle()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_4f

    invoke-virtual {v0}, Landroid/media/Rating;->isThumbUp()Z

    move-result v0

    return v0

    .line 2196
    :cond_4f
    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->likeAction(Landroid/media/session/MediaController;)Landroid/media/session/PlaybackState$CustomAction;

    move-result-object v0

    .line 2197
    if-eqz v0, :cond_5c

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->actionSaysLiked(Landroid/media/session/PlaybackState$CustomAction;)Z

    move-result v0
    :try_end_59
    .catchall {:try_start_1c .. :try_end_59} :catchall_5d

    if-eqz v0, :cond_5c

    move v1, v3

    :cond_5c
    return v1

    .line 2198
    :catchall_5d
    move-exception v0

    .line 2199
    return v1
.end method

.method private litShader(FF)Landroid/graphics/LinearGradient;
    .registers 19

    .line 1930
    move-object/from16 v0, p0

    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_9

    const/4 v0, 0x0

    return-object v0

    .line 1931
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

    .line 1932
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/LinearGradient;

    .line 1933
    if-eqz v1, :cond_2d

    return-object v1

    .line 1934
    :cond_2d
    const/4 v1, 0x5

    new-array v2, v1, [F

    fill-array-data v2, :array_a8

    .line 1935
    new-array v3, v1, [F

    fill-array-data v3, :array_b6

    .line 1936
    new-array v4, v1, [F

    fill-array-data v4, :array_c4

    .line 1937
    nop

    .line 1938
    const/16 v5, 0xa

    new-array v6, v5, [I

    .line 1939
    new-array v7, v5, [F

    .line 1940
    nop

    .line 1941
    const/4 v8, 0x0

    :goto_46
    if-ge v8, v1, :cond_7e

    .line 1942
    aget v11, v2, v8

    mul-float v11, v11, p2

    div-float v11, v11, p1

    const/high16 v12, 0x3f000000    # 0.5f

    invoke-static {v12, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    aput v11, v7, v8

    .line 1943
    aget v11, v3, v8

    const/high16 v13, 0x3f400000    # 0.75f

    mul-float/2addr v11, v13

    invoke-static {v11}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v11

    aput v11, v6, v8

    .line 1944
    rsub-int/lit8 v11, v8, 0x9

    .line 1945
    aget v14, v2, v8

    mul-float v14, v14, p2

    div-float v14, v14, p1

    const/high16 v15, 0x3f800000    # 1.0f

    sub-float/2addr v15, v14

    invoke-static {v12, v15}, Ljava/lang/Math;->max(FF)F

    move-result v12

    aput v12, v7, v11

    .line 1946
    aget v12, v4, v8

    mul-float/2addr v12, v13

    invoke-static {v12}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v12

    aput v12, v6, v11

    .line 1941
    add-int/lit8 v8, v8, 0x1

    goto :goto_46

    .line 1948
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

    .line 1949
    :cond_90
    new-instance v11, Landroid/graphics/LinearGradient;

    const/4 v4, 0x0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, v11

    move/from16 v5, p1

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 1950
    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1951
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

.method private static liveBlur()Z
    .registers 2

    .line 619
    const/4 v0, 0x0

    :try_start_1
    sget-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->toneBroken:Z

    if-nez v1, :cond_c

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->mode()I

    move-result v1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_d

    if-nez v1, :cond_c

    const/4 v0, 0x1

    :cond_c
    return v0

    .line 620
    :catchall_d
    move-exception v1

    .line 621
    return v0
.end method

.method private loadCustom()V
    .registers 6

    .line 1324
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->customStale:Z

    if-nez v0, :cond_5

    return-void

    .line 1325
    :cond_5
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->customStale:Z

    .line 1326
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1327
    new-instance v1, Ljava/util/HashMap;

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 1328
    new-instance v2, Ljava/util/HashMap;

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->customStamps:Ljava/util/HashMap;

    invoke-direct {v2, v3}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 1329
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->worker()Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Ldev/flexy/controlcenter/NotifCenter$10;

    invoke-direct {v4, p0, v0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter$10;-><init>(Ldev/flexy/controlcenter/NotifCenter;Landroid/content/Context;Ljava/util/HashMap;Ljava/util/HashMap;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1348
    return-void
.end method

.method private locate()V
    .registers 6

    .line 927
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->place()V

    .line 928
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 929
    if-eqz v0, :cond_19

    .line 930
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 931
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 932
    iget v0, v1, Landroid/graphics/Point;->x:I

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    .line 933
    iget v0, v1, Landroid/graphics/Point;->y:I

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    .line 935
    :cond_19
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    if-gtz v0, :cond_23

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    .line 936
    :cond_23
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    if-gtz v0, :cond_2d

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    .line 937
    :cond_2d
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_55

    .line 939
    :try_start_34
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "status_bar_height"

    const-string v3, "dimen"

    const-string v4, "android"

    invoke-virtual {v0, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 940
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

    .line 943
    goto :goto_55

    .line 941
    :catchall_52
    move-exception v0

    .line 942
    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    .line 945
    :cond_55
    :goto_55
    return-void
.end method

.method private measure(Ldev/flexy/controlcenter/NotifCenter$Item;)V
    .registers 8

    .line 1524
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const v1, 0x4277999a    # 61.9f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    const v1, 0x41766666    # 15.4f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    .line 1525
    iget-wide v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->when:J

    invoke-direct {p0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->when(J)Ljava/lang/String;

    move-result-object v1

    .line 1526
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 1527
    iget-object v2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-eqz v2, :cond_29

    iget-object v2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    goto :goto_2b

    :cond_29
    const-string v2, ""

    :goto_2b
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    sub-float v1, v0, v1

    .line 1528
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 1527
    invoke-static {v2, v3, v1, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 1528
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->titleShown:Ljava/lang/String;

    .line 1529
    const/4 v1, 0x0

    iput-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    .line 1530
    nop

    .line 1531
    iget-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    const/4 v2, 0x1

    if-eqz v1, :cond_91

    .line 1532
    iget-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    iget-object v3, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    .line 1533
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v5, 0xa

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1532
    const/4 v5, 0x0

    invoke-static {v1, v5, v3, v4, v0}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 1534
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 1535
    invoke-virtual {v0, v1}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 1536
    invoke-virtual {v0, v5}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->lineExtra:F

    .line 1537
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v3}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    .line 1538
    invoke-virtual {v0, v1}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 1539
    invoke-virtual {v0}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v0

    iput-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    .line 1540
    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    invoke-virtual {v0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_92

    .line 1531
    :cond_91
    move v0, v2

    .line 1542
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

    .line 1543
    return-void
.end method

.method private static mediaOngoing(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;)Z
    .registers 6

    .line 1201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1202
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1203
    invoke-virtual {p1}, Landroid/app/Notification;->getChannelId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getGroupKey()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 1204
    invoke-virtual {p1}, Landroid/app/Notification;->getGroup()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v1, p1, Landroid/app/Notification;->category:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1205
    iget-object p0, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 1206
    if-eqz p0, :cond_75

    .line 1207
    const-string p1, "android.template"

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1208
    const-string v1, "android.title"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1209
    const-string v1, "android.text"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 1211
    :cond_75
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1212
    const-string p1, "mediaongoing"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_aa

    const-string p1, "media_ongoing"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_aa

    .line 1213
    const-string p1, "mediastyle"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_aa

    const-string p1, "ongoingactivity"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_a8

    const-string p1, "media"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_a8

    goto :goto_aa

    :cond_a8
    const/4 p0, 0x0

    goto :goto_ab

    :cond_aa
    :goto_aa
    const/4 p0, 0x1

    .line 1212
    :goto_ab
    return p0
.end method

.method private mediaTap(FF)V
    .registers 8

    .line 2579
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    .line 2580
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v0, v1

    .line 2581
    const/high16 v2, 0x42c80000    # 100.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    cmpl-float p2, p2, v3

    if-ltz p2, :cond_85

    .line 2582
    const p2, 0x41e95c29    # 29.17f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, p2

    sub-float p2, p1, v2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/high16 v2, 0x41e00000    # 28.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    cmpg-float p2, p2, v3

    if-gez p2, :cond_28

    .line 2583
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->like()V

    goto :goto_81

    .line 2584
    :cond_28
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

    if-gez p2, :cond_43

    .line 2585
    invoke-static {}, Ldev/flexy/controlcenter/Media;->previous()V

    goto :goto_81

    .line 2586
    :cond_43
    sub-float p2, p1, v1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v4

    cmpg-float p2, p2, v3

    if-gez p2, :cond_54

    .line 2587
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playPause()V

    goto :goto_81

    .line 2588
    :cond_54
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr p2, v2

    add-float/2addr v1, p2

    sub-float p2, p1, v1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v4

    cmpg-float p2, p2, v1

    if-gez p2, :cond_69

    .line 2589
    invoke-static {}, Ldev/flexy/controlcenter/Media;->next()V

    goto :goto_81

    .line 2590
    :cond_69
    const/high16 p2, 0x42500000    # 52.0f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, p2

    sub-float/2addr v0, v1

    cmpl-float p1, p1, v0

    if-lez p1, :cond_81

    .line 2592
    :try_start_73
    invoke-static {}, Ldev/flexy/controlcenter/Media;->packageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/flexy/controlcenter/Launch;->mediaOutput(Ljava/lang/String;)V
    :try_end_7a
    .catchall {:try_start_73 .. :try_end_7a} :catchall_7b

    .line 2595
    goto :goto_81

    .line 2593
    :catchall_7b
    move-exception p1

    .line 2594
    const-string p2, "notification center: output"

    invoke-static {p2, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2597
    :cond_81
    :goto_81
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 2598
    return-void

    .line 2600
    :cond_85
    invoke-static {}, Ldev/flexy/controlcenter/Media;->controller()Landroid/media/session/MediaController;

    move-result-object p1

    .line 2601
    if-eqz p1, :cond_90

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionActivity()Landroid/app/PendingIntent;

    move-result-object p1

    goto :goto_91

    :cond_90
    const/4 p1, 0x0

    .line 2602
    :goto_91
    if-eqz p1, :cond_96

    .line 2603
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->send(Landroid/app/PendingIntent;)V

    .line 2605
    :cond_96
    return-void
.end method

.method private static motionChild(Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 6

    .line 840
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_26

    .line 841
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 842
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    :goto_f
    if-eqz v2, :cond_23

    .line 843
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".MotionLayout"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1e

    return-object v1

    .line 842
    :cond_1e
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    goto :goto_f

    .line 840
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 846
    :cond_26
    const/4 p0, 0x0

    return-object p0
.end method

.method private static observe(Landroid/content/Context;)V
    .registers 6

    .line 740
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->observing:Z

    if-eqz v0, :cond_5

    return-void

    .line 741
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->observing:Z

    .line 742
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->readSetting(Landroid/content/Context;)V

    .line 744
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

    .line 755
    goto :goto_22

    .line 753
    :catchall_1c
    move-exception p0

    .line 754
    const-string v0, "notification center: settings"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 756
    :goto_22
    return-void
.end method

.method private offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F
    .registers 3

    .line 1692
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    .line 1693
    if-eqz p1, :cond_11

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    goto :goto_12

    :cond_11
    const/4 p1, 0x0

    :goto_12
    return p1
.end method

.method private oneUiIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1302
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1303
    sget-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->noTray:Z

    if-nez v1, :cond_3e

    .line 1305
    const/4 v1, 0x1

    :try_start_d
    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->trayIcon:Ljava/lang/reflect/Method;

    if-nez v2, :cond_25

    .line 1306
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "semGetApplicationIconForIconTray"

    const-class v4, Ljava/lang/String;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Ldev/flexy/controlcenter/NotifCenter;->trayIcon:Ljava/lang/reflect/Method;

    .line 1309
    :cond_25
    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->trayIcon:Ljava/lang/reflect/Method;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p1, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1310
    instance-of v3, v2, Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_3a

    check-cast v2, Landroid/graphics/drawable/Drawable;
    :try_end_39
    .catchall {:try_start_d .. :try_end_39} :catchall_3b

    return-object v2

    .line 1313
    :cond_3a
    goto :goto_3e

    .line 1311
    :catchall_3b
    move-exception v2

    .line 1312
    sput-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->noTray:Z

    .line 1315
    :cond_3e
    :goto_3e
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method private open(Ldev/flexy/controlcenter/NotifCenter$Item;)V
    .registers 3

    .line 2608
    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->intent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_a

    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->intent:Landroid/app/PendingIntent;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->send(Landroid/app/PendingIntent;)V

    goto :goto_d

    .line 2609
    :cond_a
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 2610
    :goto_d
    iget-boolean v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->autoCancel:Z

    if-eqz v0, :cond_1a

    iget-boolean v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v0, :cond_1a

    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V

    .line 2611
    :cond_1a
    return-void
.end method

.method private owns(FFF)Z
    .registers 7

    .line 683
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

    .line 684
    :cond_1d
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    cmpl-float p1, p3, p1

    if-lez p1, :cond_24

    const/4 v2, 0x1

    :cond_24
    return v2

    .line 683
    :cond_25
    :goto_25
    return v2
.end method

.method private paint(Landroid/graphics/Canvas;FJ)V
    .registers 23

    .line 1614
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-direct/range {p0 .. p4}, Ldev/flexy/controlcenter/NotifCenter;->drawBackdrop(Landroid/graphics/Canvas;FJ)V

    .line 1615
    const/high16 v9, 0x42480000    # 50.0f

    div-float v0, p2, v9

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v0

    invoke-direct {v7, v8, v0}, Ldev/flexy/controlcenter/NotifCenter;->drawStatus(Landroid/graphics/Canvas;F)V

    .line 1616
    move-wide/from16 v10, p3

    invoke-direct {v7, v10, v11}, Ldev/flexy/controlcenter/NotifCenter;->headerText(J)V

    .line 1617
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v12

    .line 1618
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

    .line 1619
    :cond_35
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    neg-float v0, v0

    invoke-virtual {v8, v13, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1620
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1621
    const/4 v14, 0x0

    move v15, v14

    :goto_42
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v15, v0, :cond_12d

    .line 1622
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 1623
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 1624
    if-eqz v1, :cond_61

    aget v2, v1, v14

    goto :goto_63

    :cond_61
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    :goto_63
    move v4, v2

    .line 1625
    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_6c

    const/4 v3, 0x2

    aget v1, v1, v3

    goto :goto_6d

    :cond_6c
    move v1, v2

    .line 1626
    :goto_6d
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-nez v3, :cond_78

    .line 1627
    invoke-direct/range {p0 .. p2}, Ldev/flexy/controlcenter/NotifCenter;->drawHeader(Landroid/graphics/Canvas;F)V

    .line 1628
    move/from16 v16, v13

    goto/16 :goto_126

    .line 1630
    :cond_78
    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    sub-float v3, v4, v3

    .line 1631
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

    .line 1632
    :cond_96
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    invoke-static {v3}, Ldev/flexy/controlcenter/NotifCenter;->start(I)F

    move-result v3

    sub-float v3, p2, v3

    .line 1633
    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_a6

    const/high16 v5, 0x428c0000    # 70.0f

    goto :goto_a7

    :cond_a6
    move v5, v9

    .line 1634
    :goto_a7
    const/high16 v6, 0x447a0000    # 1000.0f

    cmpl-float v6, p2, v6

    if-ltz v6, :cond_af

    move v13, v1

    goto :goto_c4

    .line 1635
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

    .line 1636
    :goto_c4
    const v1, 0x3b449ba6    # 0.003f

    cmpg-float v1, v13, v1

    if-gtz v1, :cond_ce

    const/16 v16, 0x0

    goto :goto_126

    .line 1637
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

    .line 1638
    :goto_da
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v14

    .line 1639
    const/4 v6, 0x0

    invoke-virtual {v8, v6, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1640
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    packed-switch v1, :pswitch_data_132

    .line 1654
    move/from16 v16, v6

    invoke-direct {v7, v8, v4, v13}, Ldev/flexy/controlcenter/NotifCenter;->drawEmpty(Landroid/graphics/Canvas;FF)V

    goto :goto_120

    .line 1651
    :pswitch_ed
    invoke-direct {v7, v8, v0, v4, v13}, Ldev/flexy/controlcenter/NotifCenter;->drawStack(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V

    .line 1652
    move/from16 v16, v6

    goto :goto_120

    .line 1648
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

    .line 1649
    goto :goto_120

    .line 1645
    :pswitch_10c
    move/from16 v16, v6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v4

    move v3, v13

    move-wide/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->drawMedia(Landroid/graphics/Canvas;FFJ)V

    .line 1646
    goto :goto_120

    .line 1642
    :pswitch_11a
    move/from16 v16, v6

    invoke-direct {v7, v8, v4, v13}, Ldev/flexy/controlcenter/NotifCenter;->drawSeg(Landroid/graphics/Canvas;FF)V

    .line 1643
    nop

    .line 1657
    :goto_120
    invoke-virtual {v8, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_126

    .line 1631
    :cond_124
    move/from16 v16, v13

    .line 1621
    :goto_126
    add-int/lit8 v15, v15, 0x1

    move/from16 v13, v16

    const/4 v14, 0x0

    goto/16 :goto_42

    .line 1659
    :cond_12d
    invoke-virtual {v8, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1660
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

    .line 917
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->loc:[I

    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->getLocationOnScreen([I)V

    .line 918
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->loc:[I

    aget v1, v1, v0

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    .line 919
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->loc:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_14

    .line 923
    goto :goto_19

    .line 920
    :catchall_14
    move-exception v1

    .line 921
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    .line 922
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    .line 924
    :goto_19
    return-void
.end method

.method private static readSetting(Landroid/content/Context;)V
    .registers 7

    .line 759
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

    .line 760
    if-eqz p0, :cond_36

    :try_start_10
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 761
    const-string v0, "notif_center"

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 762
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

    .line 759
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

    .line 764
    :cond_36
    :goto_36
    if-eqz p0, :cond_3b

    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3b
    .catchall {:try_start_32 .. :try_end_3b} :catchall_3c

    .line 766
    :cond_3b
    goto :goto_3d

    .line 764
    :catchall_3c
    move-exception p0

    .line 767
    :goto_3d
    return-void
.end method

.method private static registerSymbols()V
    .registers 3

    .line 433
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->registered:Z

    if-eqz v0, :cond_5

    return-void

    .line 434
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->registered:Z

    .line 436
    :try_start_8
    const-string v0, "nc.star"

    const-string v1, "star.fill"

    const v2, 0x1002c3

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 437
    const-string v0, "nc.xmark"

    const-string v1, "xmark"

    const v2, 0x100184

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_1d

    .line 440
    goto :goto_23

    .line 438
    :catchall_1d
    move-exception v0

    .line 439
    const-string v1, "notification center: symbols"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 441
    :goto_23
    return-void
.end method

.method private release(Ldev/flexy/controlcenter/NotifCenter$Item;FF)V
    .registers 7

    .line 2410
    iget-boolean v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v0, :cond_2d

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const v2, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_2b

    .line 2411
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

    .line 2412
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

    .line 2413
    return-void
.end method

.method private reload()V
    .registers 21

    .line 1129
    move-object/from16 v1, p0

    const/4 v2, 0x0

    iput-boolean v2, v1, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    .line 1130
    iget-object v0, v1, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1131
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    .line 1132
    if-nez v0, :cond_11

    .line 1133
    iput-boolean v2, v1, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1134
    return-void

    .line 1137
    :cond_11
    nop

    .line 1139
    :try_start_12
    invoke-virtual {v0}, Landroid/service/notification/NotificationListenerService;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v4

    .line 1140
    invoke-virtual {v0}, Landroid/service/notification/NotificationListenerService;->getCurrentRanking()Landroid/service/notification/NotificationListenerService$RankingMap;

    move-result-object v0
    :try_end_1a
    .catchall {:try_start_12 .. :try_end_1a} :catchall_20

    .line 1144
    move-object/from16 v19, v4

    move-object v4, v0

    move-object/from16 v0, v19

    goto :goto_28

    .line 1141
    :catchall_20
    move-exception v0

    .line 1142
    const-string v4, "notification center: read"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1143
    const/4 v0, 0x0

    const/4 v4, 0x0

    .line 1145
    :goto_28
    if-nez v0, :cond_2c

    new-array v0, v2, [Landroid/service/notification/StatusBarNotification;

    :cond_2c
    move-object v5, v0

    .line 1146
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 1147
    array-length v0, v5

    move v7, v2

    :goto_34
    if-ge v7, v0, :cond_4c

    aget-object v8, v5, v7

    .line 1148
    invoke-virtual {v8}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v9

    iget v9, v9, Landroid/app/Notification;->flags:I

    and-int/lit16 v9, v9, 0x200

    if-nez v9, :cond_49

    .line 1149
    invoke-virtual {v8}, Landroid/service/notification/StatusBarNotification;->getGroupKey()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1147
    :cond_49
    add-int/lit8 v7, v7, 0x1

    goto :goto_34

    .line 1152
    :cond_4c
    new-instance v7, Landroid/service/notification/NotificationListenerService$Ranking;

    invoke-direct {v7}, Landroid/service/notification/NotificationListenerService$Ranking;-><init>()V

    .line 1153
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 1154
    array-length v10, v5

    move v11, v2

    :goto_57
    if-ge v11, v10, :cond_152

    aget-object v0, v5, v11

    .line 1156
    :try_start_5b
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v12

    .line 1157
    iget-object v13, v12, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 1158
    if-eqz v13, :cond_6d

    const-string v14, "android.mediaSession"

    invoke-virtual {v13, v14}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_6d

    goto/16 :goto_14e

    .line 1159
    :cond_6d
    invoke-static {v0, v12}, Ldev/flexy/controlcenter/NotifCenter;->mediaOngoing(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;)Z

    move-result v14

    if-eqz v14, :cond_75

    goto/16 :goto_14e

    .line 1160
    :cond_75
    iget v14, v12, Landroid/app/Notification;->flags:I

    and-int/lit16 v14, v14, 0x200

    if-eqz v14, :cond_87

    .line 1161
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getGroupKey()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v6, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_87

    .line 1162
    goto/16 :goto_14e

    .line 1164
    :cond_87
    if-eqz v4, :cond_95

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v4, v15, v7}, Landroid/service/notification/NotificationListenerService$RankingMap;->getRanking(Ljava/lang/String;Landroid/service/notification/NotificationListenerService$Ranking;)Z

    move-result v15

    if-eqz v15, :cond_95

    const/4 v15, 0x1

    goto :goto_96

    :cond_95
    move v15, v2

    .line 1165
    :goto_96
    if-eqz v15, :cond_a0

    invoke-virtual {v7}, Landroid/service/notification/NotificationListenerService$Ranking;->isSuspended()Z

    move-result v16

    if-eqz v16, :cond_a0

    goto/16 :goto_14e

    .line 1166
    :cond_a0
    new-instance v3, Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v3}, Ldev/flexy/controlcenter/NotifCenter$Item;-><init>()V

    .line 1167
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    .line 1168
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    .line 1169
    const-string v14, "android.title"

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    .line 1170
    const-string v14, "android.text"

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 1171
    iget-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-nez v14, :cond_cd

    const-string v14, "android.bigText"

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 1172
    :cond_cd
    iget-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-nez v14, :cond_d9

    const-string v14, "android.subText"

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 1173
    :cond_d9
    iget-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-nez v13, :cond_e9

    iget-object v13, v12, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    if-eqz v13, :cond_e9

    iget-object v13, v12, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    invoke-interface {v13}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v13

    iput-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 1174
    :cond_e9
    iget-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-nez v13, :cond_f5

    iget-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    invoke-direct {v1, v13}, Ldev/flexy/controlcenter/NotifCenter;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    .line 1175
    :cond_f5
    iget-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-nez v13, :cond_fe

    iget-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-nez v13, :cond_fe

    goto :goto_14e

    .line 1176
    :cond_fe
    iget-wide v13, v12, Landroid/app/Notification;->when:J

    const-wide/16 v17, 0x0

    cmp-long v13, v13, v17

    if-lez v13, :cond_114

    iget-wide v13, v12, Landroid/app/Notification;->when:J

    const-wide/32 v17, 0xea60

    add-long v17, v8, v17

    cmp-long v13, v13, v17

    if-gtz v13, :cond_114

    iget-wide v13, v12, Landroid/app/Notification;->when:J

    goto :goto_118

    :cond_114
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v13

    :goto_118
    iput-wide v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->when:J

    .line 1177
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->isClearable()Z

    move-result v13

    iput-boolean v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    .line 1178
    iget v13, v12, Landroid/app/Notification;->flags:I

    and-int/lit8 v13, v13, 0x10

    if-eqz v13, :cond_128

    const/4 v14, 0x1

    goto :goto_129

    :cond_128
    move v14, v2

    :goto_129
    iput-boolean v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->autoCancel:Z

    .line 1179
    iget-object v13, v12, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    iput-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->intent:Landroid/app/PendingIntent;

    .line 1180
    if-eqz v15, :cond_133

    move-object v13, v7

    goto :goto_134

    :cond_133
    const/4 v13, 0x0

    :goto_134
    invoke-static {v0, v12, v13}, Ldev/flexy/controlcenter/NotifCenter;->group(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;Landroid/service/notification/NotificationListenerService$Ranking;)I

    move-result v0

    iput v0, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->group:I

    .line 1181
    iget-object v0, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    invoke-direct {v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->icon(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    .line 1182
    iget-object v0, v1, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_147
    .catchall {:try_start_5b .. :try_end_147} :catchall_148

    .line 1185
    goto :goto_14e

    .line 1183
    :catchall_148
    move-exception v0

    .line 1184
    const-string v3, "notification center: item"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1154
    :goto_14e
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_57

    .line 1187
    :cond_152
    iget-object v0, v1, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    new-instance v3, Ldev/flexy/controlcenter/NotifCenter$9;

    invoke-direct {v3, v1}, Ldev/flexy/controlcenter/NotifCenter$9;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    invoke-static {v0, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1193
    iput-boolean v2, v1, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1194
    return-void
.end method

.method private requestDisallow(Z)V
    .registers 3

    .line 2388
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 2389
    if-eqz v0, :cond_9

    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 2390
    :cond_9
    return-void
.end method

.method private static retone()V
    .registers 3

    .line 606
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->mode()I

    move-result v0

    if-nez v0, :cond_1b

    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->toneBroken:Z

    if-eqz v0, :cond_b

    goto :goto_1b

    .line 607
    :cond_b
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->toneFields()V

    .line 608
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->toneApplied:Ljava/lang/reflect/Field;

    const/4 v1, 0x0

    const/high16 v2, -0x40800000    # -1.0f

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 609
    const/4 v0, 0x0

    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->update(Z)V
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1c

    .line 613
    goto :goto_25

    .line 606
    :cond_1b
    :goto_1b
    return-void

    .line 610
    :catchall_1c
    move-exception v0

    .line 611
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->toneBroken:Z

    .line 612
    const-string v1, "notification center: window blur, the screen capture instead"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 614
    :goto_25
    return-void
.end method

.method private static route(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 636
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 637
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 638
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_4f

    .line 639
    sput-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 640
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

    .line 643
    :cond_25
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    invoke-virtual {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->getLocationOnScreen([I)V

    .line 644
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v4

    sget-object v5, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    aget v5, v5, v3

    int-to-float v5, v5

    sub-float/2addr v4, v5

    .line 645
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v5

    sget-object v6, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    aget v6, v6, v2

    int-to-float v6, v6

    sub-float/2addr v5, v6

    .line 646
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v6

    invoke-direct {v0, v4, v5, v6}, Ldev/flexy/controlcenter/NotifCenter;->owns(FFF)Z

    move-result v4

    if-nez v4, :cond_49

    return v3

    .line 647
    :cond_49
    sput-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 648
    iput-boolean v3, v0, Ldev/flexy/controlcenter/NotifCenter;->passOn:Z

    goto :goto_4f

    .line 641
    :cond_4e
    :goto_4e
    return v3

    .line 650
    :cond_4f
    :goto_4f
    sget-boolean v4, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    if-eqz v4, :cond_b5

    if-eqz v0, :cond_b5

    iget-boolean v4, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-nez v4, :cond_5a

    goto :goto_b5

    .line 654
    :cond_5a
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->AT_WIN:[I

    invoke-virtual {p1, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 655
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    invoke-virtual {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->getLocationOnScreen([I)V

    .line 656
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v4

    .line 657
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

    .line 659
    :try_start_7f
    invoke-virtual {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->onTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_82
    .catchall {:try_start_7f .. :try_end_82} :catchall_b0

    .line 661
    invoke-virtual {v4}, Landroid/view/MotionEvent;->recycle()V

    .line 662
    nop

    .line 663
    iget-boolean v4, v0, Ldev/flexy/controlcenter/NotifCenter;->passOn:Z

    if-eqz v4, :cond_a8

    .line 666
    iput-boolean v3, v0, Ldev/flexy/controlcenter/NotifCenter;->passOn:Z

    .line 667
    sput-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 668
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p2

    .line 669
    invoke-virtual {p2, v3}, Landroid/view/MotionEvent;->setAction(I)V

    .line 671
    :try_start_95
    iget-object p0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->method:Ljava/lang/reflect/Member;

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lde/robv/android/xposed/XposedBridge;->invokeOriginalMethod(Ljava/lang/reflect/Member;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9e
    .catchall {:try_start_95 .. :try_end_9e} :catchall_a3

    .line 673
    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    .line 674
    nop

    .line 675
    return v3

    .line 673
    :catchall_a3
    move-exception p0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    .line 674
    throw p0

    .line 677
    :cond_a8
    if-eq v1, v2, :cond_ad

    const/4 p0, 0x3

    if-ne v1, p0, :cond_af

    :cond_ad
    sput-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 678
    :cond_af
    return v2

    .line 661
    :catchall_b0
    move-exception p0

    invoke-virtual {v4}, Landroid/view/MotionEvent;->recycle()V

    .line 662
    throw p0

    .line 651
    :cond_b5
    :goto_b5
    sput-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 652
    return v3
.end method

.method private rowAt(F)Ldev/flexy/controlcenter/NotifCenter$Row;
    .registers 6

    .line 2401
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

    .line 2402
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v3, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 2403
    if-eqz v2, :cond_22

    const/4 v3, 0x0

    aget v2, v2, v3

    goto :goto_24

    :cond_22
    iget v2, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 2404
    :goto_24
    cmpl-float v3, p1, v2

    if-ltz v3, :cond_30

    iget v3, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v2, v3

    cmpg-float v2, p1, v2

    if-gtz v2, :cond_30

    return-object v1

    .line 2405
    :cond_30
    goto :goto_6

    .line 2406
    :cond_31
    const/4 p1, 0x0

    return-object p1
.end method

.method private static say(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .line 444
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->SAID:Ljava/util/Set;

    monitor-enter v0

    .line 445
    :try_start_3
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->SAID:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    monitor-exit v0

    return-void

    .line 446
    :cond_d
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_12

    .line 447
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 448
    return-void

    .line 446
    :catchall_12
    move-exception p0

    :try_start_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw p0
.end method

.method private segSpan()F
    .registers 6

    .line 2493
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v1, 0x3e2e147b    # 0.17f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    .line 2494
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v2, 0x423eae14    # 47.67f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    sub-float/2addr v1, v3

    .line 2495
    sub-float/2addr v1, v0

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v2, 0x40866666    # 4.2f

    mul-float/2addr v0, v2

    sub-float v0, v1, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    const v3, 0x3ff33333    # 1.9f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    sub-float/2addr v0, v4

    .line 2496
    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    sub-float/2addr v1, v3

    sub-float/2addr v1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method private send(Landroid/app/PendingIntent;)V
    .registers 12

    .line 2614
    nop

    .line 2615
    sget-object v0, Ldev/flexy/controlcenter/Launch;->starter:Ljava/lang/Object;

    .line 2616
    const/4 v1, 0x1

    if-eqz v0, :cond_26

    .line 2618
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "startPendingIntentDismissingKeyguard"

    const-class v4, Landroid/app/PendingIntent;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 2620
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1d
    .catchall {:try_start_6 .. :try_end_1d} :catchall_20

    .line 2621
    nop

    .line 2624
    move v0, v1

    goto :goto_27

    .line 2622
    :catchall_20
    move-exception v0

    .line 2623
    const-string v2, "notification center: starter"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2626
    :cond_26
    const/4 v0, 0x0

    :goto_27
    if-nez v0, :cond_48

    .line 2628
    :try_start_29
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 2629
    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 2631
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

    .line 2634
    goto :goto_48

    .line 2632
    :catchall_42
    move-exception p1

    .line 2633
    const-string v0, "notification center: open"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2636
    :cond_48
    :goto_48
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 2637
    return-void
.end method

.method private setTab(I)V
    .registers 8

    .line 2525
    sget v0, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    if-ne p1, v0, :cond_5

    return-void

    .line 2526
    :cond_5
    sput p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    .line 2527
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 2528
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 2529
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_16

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 2530
    :cond_16
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 2531
    int-to-float p1, p1

    .line 2532
    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_4e

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    .line 2533
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v3, 0x17c

    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 2534
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    new-instance v3, Landroid/view/animation/PathInterpolator;

    const v4, 0x3e99999a    # 0.3f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v0, v0, v5}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 2535
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    new-instance v2, Ldev/flexy/controlcenter/NotifCenter$13;

    invoke-direct {v2, p0, v1, p1}, Ldev/flexy/controlcenter/NotifCenter$13;-><init>(Ldev/flexy/controlcenter/NotifCenter;FF)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2542
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 2543
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 2544
    return-void

    :array_4e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private settle(Ljava/lang/String;FZ)V
    .registers 12

    .line 2416
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 2417
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    move v4, v0

    .line 2418
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_3c

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 2419
    if-eqz p3, :cond_20

    const-wide/16 v1, 0xdc

    goto :goto_22

    :cond_20
    const-wide/16 v1, 0x12c

    :goto_22
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 2420
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->EASE:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 2421
    new-instance v7, Ldev/flexy/controlcenter/NotifCenter$11;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p1

    move v5, p2

    move v6, p3

    invoke-direct/range {v1 .. v6}, Ldev/flexy/controlcenter/NotifCenter$11;-><init>(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/String;FFZ)V

    invoke-virtual {v0, v7}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2440
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 2441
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

    .line 1436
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

    .line 1437
    :goto_d
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 1438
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

    .line 1439
    iget-object v6, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v3, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1440
    iget-object v6, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v7, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    .line 1441
    if-eqz v6, :cond_36

    goto :goto_18

    .line 1442
    :cond_36
    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x2

    const/4 v8, 0x3

    const/4 v9, 0x0

    if-eqz v0, :cond_4f

    .line 1443
    iget-object v10, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v11, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    iget v5, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    new-array v8, v8, [F

    aput v5, v8, v2

    aput v9, v8, v1

    aput v6, v8, v7

    invoke-interface {v10, v11, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7a

    .line 1445
    :cond_4f
    iget-object v10, p0, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    iget-object v11, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Float;

    .line 1446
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

    .line 1447
    :cond_6c
    new-array v6, v8, [F

    iget v5, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    aput v5, v6, v2

    aput v9, v6, v1

    aput v9, v6, v7

    move-object v5, v6

    .line 1446
    :goto_77
    invoke-interface {v11, v12, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1449
    :goto_7a
    goto :goto_18

    .line 1450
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

    .line 1451
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_85

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_85

    .line 1453
    :cond_99
    return-void
.end method

.method private show(ZF)V
    .registers 7

    .line 850
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Ldev/flexy/controlcenter/NotifCenter;->progress:F

    .line 851
    const/4 p2, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_f1

    iget-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-nez v2, :cond_f1

    .line 852
    iput-boolean v1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    .line 853
    iput-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter;->stackOpen:Z

    .line 854
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 855
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {p1, v1}, Landroid/widget/OverScroller;->forceFinished(Z)V

    .line 856
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 857
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 858
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 859
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 860
    sget p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 861
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    .line 862
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lastFrame:J

    .line 863
    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lastStep:J

    .line 864
    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->textAt:J

    .line 865
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->reload()V

    .line 866
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->loadCustom()V

    .line 867
    nop

    .line 868
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 869
    instance-of v2, p1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_6c

    .line 870
    check-cast p1, Landroid/view/ViewGroup;

    .line 871
    move v2, p2

    :goto_55
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_6c

    .line 872
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 873
    if-eq v3, p0, :cond_69

    invoke-virtual {v3}, Landroid/view/View;->getZ()F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 871
    :cond_69
    add-int/lit8 v2, v2, 0x1

    goto :goto_55

    .line 876
    :cond_6c
    const/high16 p1, 0x40000000    # 2.0f

    add-float/2addr v0, p1

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->setTranslationZ(F)V

    .line 877
    invoke-virtual {p0, p2}, Ldev/flexy/controlcenter/NotifCenter;->setVisibility(I)V

    .line 878
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->hideOneUi(Z)V

    .line 879
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->locate()V

    .line 880
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->findStatusClock()V

    .line 881
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->liveBlur()Z

    move-result p1

    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    .line 882
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    if-eqz p1, :cond_8c

    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->retone()V

    goto :goto_8f

    .line 883
    :cond_8c
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->capture()V

    .line 884
    :goto_8f
    sget-object p1, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 885
    sget-object p1, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 886
    sget-boolean p1, Ldev/flexy/controlcenter/NotifCenter;->loggedShow:Z

    if-nez p1, :cond_129

    .line 887
    sput-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->loggedShow:Z

    .line 888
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

    .line 889
    sget-object p2, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_c9

    const-string p2, "One UI\'s list hidden"

    goto :goto_cb

    :cond_c9
    const-string p2, "no One UI list found"

    :goto_cb
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 890
    sget-object p2, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    if-nez p2, :cond_d6

    const-string p2, ", no listener yet"

    goto :goto_d8

    :cond_d6
    const-string p2, ""

    :goto_d8
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 891
    iget-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter;->clockFound:Z

    if-eqz p2, :cond_e3

    const-string p2, ", clock found"

    goto :goto_e5

    :cond_e3
    const-string p2, ", no status bar clock"

    :goto_e5
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 888
    invoke-static {p1}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto :goto_129

    .line 893
    :cond_f1
    if-nez p1, :cond_129

    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz p1, :cond_129

    .line 894
    iput-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    .line 895
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    add-int/2addr p1, v1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    .line 896
    const/4 p1, 0x0

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;

    .line 897
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;

    .line 898
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    .line 899
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->setVisibility(I)V

    .line 900
    invoke-static {p2}, Ldev/flexy/controlcenter/NotifCenter;->hideOneUi(Z)V

    .line 901
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    if-eqz v0, :cond_114

    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->retone()V

    .line 902
    :cond_114
    iput-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    .line 903
    sget-object p2, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 904
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_12a

    .line 905
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->recycle()V

    .line 906
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    goto :goto_12a

    .line 893
    :cond_129
    :goto_129
    nop

    .line 909
    :cond_12a
    :goto_12a
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz p1, :cond_131

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 910
    :cond_131
    return-void
.end method

.method private slideTab(I)V
    .registers 8

    .line 2501
    sget v0, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    const/4 v1, 0x0

    if-eq p1, v0, :cond_10

    .line 2502
    sput p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    .line 2503
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 2504
    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 2505
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z

    .line 2507
    :cond_10
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_19

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 2508
    :cond_19
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 2509
    int-to-float p1, p1

    .line 2510
    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_64

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    .line 2511
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    sub-float v3, p1, v0

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x43be0000    # 380.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/16 v4, 0x78

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 2512
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    new-instance v3, Landroid/view/animation/PathInterpolator;

    const v4, 0x3e99999a    # 0.3f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v1, v1, v5}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 2513
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    new-instance v2, Ldev/flexy/controlcenter/NotifCenter$12;

    invoke-direct {v2, p0, v0, p1}, Ldev/flexy/controlcenter/NotifCenter$12;-><init>(Ldev/flexy/controlcenter/NotifCenter;FF)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2520
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 2521
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 2522
    return-void

    nop

    :array_64
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static smooth(F)F
    .registers 3

    .line 1683
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result p0

    .line 1684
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

    .line 1048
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

    .line 1049
    :cond_11
    nop

    .line 1050
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v1, v2, :cond_28

    .line 1051
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1052
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1053
    if-nez v1, :cond_27

    return-object v0

    :cond_27
    move-object p0, v1

    .line 1055
    :cond_28
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-ne v0, p1, :cond_34

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-eq v0, p2, :cond_3f

    .line 1056
    :cond_34
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 1057
    if-eq p1, p0, :cond_3e

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1058
    :cond_3e
    move-object p0, p1

    .line 1060
    :cond_3f
    return-object p0

    .line 1048
    :cond_40
    :goto_40
    return-object v0
.end method

.method private static spring(F)F
    .registers 11

    .line 1675
    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_8

    const/high16 p0, -0x40800000    # -1.0f

    return p0

    .line 1676
    :cond_8
    float-to-double v0, p0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    .line 1677
    const-wide v2, 0x3fe051eb90000000L    # 0.5100000202655792

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    const-wide v4, 0x402eccccc0000000L    # 15.399999618530273

    mul-double/2addr v2, v4

    .line 1678
    const-wide v4, -0x3fda70a3e0000000L    # -10.779999732971191

    mul-double/2addr v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    .line 1679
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

    .line 1894
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1895
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->sq:Landroid/graphics/Path;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    invoke-static {p1, p2, p5}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    move-result-object p1

    return-object p1
.end method

.method private star(Landroid/graphics/Canvas;FFFI)V
    .registers 12

    .line 2230
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 2231
    const/4 v0, 0x0

    :goto_6
    const/16 v1, 0xa

    if-ge v0, v1, :cond_42

    .line 2232
    int-to-double v1, v0

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide/high16 v3, 0x4014000000000000L    # 5.0

    div-double/2addr v1, v3

    const-wide v3, -0x4006de04abbbd2e8L    # -1.5707963267948966

    add-double/2addr v1, v3

    .line 2233
    rem-int/lit8 v3, v0, 0x2

    if-nez v3, :cond_20

    move v3, p4

    goto :goto_24

    :cond_20
    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v3, p4

    .line 2234
    :goto_24
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v3

    add-float/2addr v4, p2

    .line 2235
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v3

    add-float/2addr v1, p3

    .line 2236
    if-nez v0, :cond_3a

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v1}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_3f

    .line 2237
    :cond_3a
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2231
    :goto_3f
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 2239
    :cond_42
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->close()V

    .line 2240
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2241
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 2242
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    new-instance p5, Landroid/graphics/CornerPathEffect;

    const v0, 0x3e3851ec    # 0.18f

    mul-float/2addr p4, v0

    invoke-direct {p5, p4}, Landroid/graphics/CornerPathEffect;-><init>(F)V

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 2243
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    iget-object p4, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2244
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 2245
    return-void
.end method

.method private static start(I)F
    .registers 3

    .line 1667
    if-gez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 1668
    :cond_4
    const/16 v0, 0x8

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 1669
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->STARTS:[F

    array-length v0, v0

    if-ge p0, v0, :cond_14

    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->STARTS:[F

    aget p0, v0, p0

    return p0

    .line 1670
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

    .line 1457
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

    .line 1458
    :goto_1a
    iput-wide p1, p0, Ldev/flexy/controlcenter/NotifCenter;->lastStep:J

    .line 1459
    nop

    .line 1460
    nop

    .line 1461
    nop

    .line 1462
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

    .line 1463
    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v6, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    .line 1464
    if-nez v5, :cond_40

    goto :goto_27

    .line 1465
    :cond_40
    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    cmpg-float v6, v6, v1

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-gez v6, :cond_53

    .line 1466
    iget v4, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    aput v4, v5, p2

    .line 1467
    aput v2, v5, v9

    .line 1468
    aput v7, v5, v8

    .line 1469
    goto :goto_27

    .line 1471
    :cond_53
    cmpl-float v6, v0, v2

    if-lez v6, :cond_88

    .line 1472
    aget v6, v5, p2

    iget v10, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    sub-float/2addr v6, v10

    const/high16 v10, -0x3c800000    # -256.0f

    mul-float/2addr v10, v6

    const v6, 0x41dc28f6    # 27.52f

    aget v11, v5, v9

    mul-float/2addr v6, v11

    sub-float/2addr v10, v6

    .line 1473
    aget v6, v5, v9

    mul-float/2addr v10, v0

    add-float/2addr v6, v10

    aput v6, v5, v9

    .line 1474
    aget v6, v5, p2

    aget v10, v5, v9

    mul-float/2addr v10, v0

    add-float/2addr v6, v10

    aput v6, v5, p2

    .line 1475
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

    .line 1477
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

    .line 1478
    iget v6, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    aput v6, v5, p2

    .line 1479
    aput v2, v5, v9

    .line 1481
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

    .line 1482
    :cond_b9
    goto/16 :goto_27

    .line 1483
    :cond_bb
    return v3
.end method

.method private static str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1217
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 1218
    :cond_4
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 1219
    if-nez p0, :cond_b

    return-object v0

    .line 1220
    :cond_b
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1221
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

    .line 1419
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr p1, v0

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    return p1
.end method

.method private tap(FF)V
    .registers 9

    .line 2454
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    add-float/2addr p2, v0

    .line 2455
    invoke-direct {p0, p2}, Ldev/flexy/controlcenter/NotifCenter;->rowAt(F)Ldev/flexy/controlcenter/NotifCenter$Row;

    move-result-object v0

    .line 2456
    if-nez v0, :cond_d

    .line 2457
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 2458
    return-void

    .line 2460
    :cond_d
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 2461
    const/4 v2, 0x0

    if-eqz v1, :cond_1d

    aget v1, v1, v2

    goto :goto_1f

    :cond_1d
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    :goto_1f
    sub-float/2addr p2, v1

    .line 2462
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v3, 0x1

    packed-switch v1, :pswitch_data_84

    .line 2487
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 2489
    return-void

    .line 2480
    :pswitch_2a
    iput-boolean v3, p0, Ldev/flexy/controlcenter/NotifCenter;->stackOpen:Z

    .line 2481
    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 2482
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 2483
    return-void

    .line 2477
    :pswitch_32
    iget-object p1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->open(Ldev/flexy/controlcenter/NotifCenter$Item;)V

    .line 2478
    return-void

    .line 2474
    :pswitch_38
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    sub-float/2addr p1, v0

    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->mediaTap(FF)V

    .line 2475
    return-void

    .line 2464
    :pswitch_3f
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v0, 0x3e2e147b    # 0.17f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float/2addr p2, v1

    .line 2465
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v1, 0x423eae14    # 47.67f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v1

    sub-float/2addr v0, v4

    .line 2466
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

    .line 2467
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->clearAll()V

    goto :goto_83

    .line 2468
    :cond_6e
    cmpl-float v1, p1, p2

    if-ltz v1, :cond_83

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_83

    .line 2469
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

    .line 2471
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

.method static tone(Ljava/lang/Object;F)V
    .registers 21

    .line 575
    move-object/from16 v0, p0

    const-string v1, ".."

    const/4 v2, 0x1

    :try_start_5
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/NotifCenter;

    .line 576
    if-eqz v0, :cond_11f

    if-eqz v3, :cond_11f

    iget-boolean v3, v3, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v3, :cond_11f

    sget-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->toneBroken:Z

    if-nez v3, :cond_11f

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->mode()I

    move-result v3

    if-eqz v3, :cond_21

    goto/16 :goto_11f

    .line 579
    :cond_21
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->toneFields()V

    .line 580
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->toneFrom:[Ljava/lang/reflect/Field;

    array-length v3, v3

    new-array v4, v3, [F

    .line 581
    const/4 v5, 0x0

    move v6, v5

    :goto_2b
    const/4 v7, 0x0

    if-ge v6, v3, :cond_3b

    sget-object v8, Ldev/flexy/controlcenter/NotifCenter;->toneFrom:[Ljava/lang/reflect/Field;

    aget-object v8, v8, v6

    invoke-virtual {v8, v7}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v7

    aput v7, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_2b

    .line 582
    :cond_3b
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->toneSnap:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v7}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v3

    .line 583
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    .line 584
    iget v7, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v6, v6, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-float v6, v6

    const v7, 0x43c48000    # 393.0f

    div-float/2addr v6, v7

    .line 585
    const/high16 v7, 0x41180000    # 9.5f

    mul-float/2addr v6, v7

    const/high16 v7, 0x3f000000    # 0.5f

    sub-float/2addr v6, v7

    const v7, 0x3f13cd36

    div-float/2addr v6, v7

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    mul-float/2addr v6, v3

    .line 586
    aget v7, v4, v2

    const/4 v8, 0x2

    aget v9, v4, v8

    const/4 v10, 0x7

    new-array v11, v10, [F

    aput v6, v11, v5

    aput v7, v11, v2

    aput v9, v11, v8

    const/4 v7, 0x3

    const/4 v9, 0x0

    aput v9, v11, v7

    const/4 v12, 0x4

    const/high16 v13, 0x437f0000    # 255.0f

    aput v13, v11, v12

    const/4 v14, 0x5

    aput v9, v11, v14

    const/4 v9, 0x6

    aput v13, v11, v9

    .line 587
    move v13, v5

    :goto_85
    if-ge v13, v10, :cond_9e

    .line 588
    sget-object v15, Ldev/flexy/controlcenter/NotifCenter;->toneTo:[Ljava/lang/reflect/Field;

    aget-object v15, v15, v13

    aget v16, v4, v13

    aget v17, v11, v13

    aget v18, v4, v13

    sub-float v17, v17, v18

    mul-float v17, v17, p1

    add-float v10, v16, v17

    invoke-virtual {v15, v0, v10}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 587
    add-int/lit8 v13, v13, 0x1

    const/4 v10, 0x7

    goto :goto_85

    .line 590
    :cond_9e
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->toneLogged:Z

    if-nez v0, :cond_11e

    .line 591
    sput-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->toneLogged:Z

    .line 592
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "notification center: One UI\'s window blur is the backdrop (radius "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 593
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " px at fraction "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "; One UI\'s curve was radius "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v3, v4, v5

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", saturation "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v3, v4, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", curve "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v3, v4, v8

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", x "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v3, v4, v7

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v3, v4, v12

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", y "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v3, v4, v14

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v1, v4, v9

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 592
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_11e
    .catchall {:try_start_5 .. :try_end_11e} :catchall_120

    .line 600
    :cond_11e
    goto :goto_128

    .line 577
    :cond_11f
    :goto_11f
    return-void

    .line 597
    :catchall_120
    move-exception v0

    .line 598
    sput-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->toneBroken:Z

    .line 599
    const-string v1, "notification center: window blur, the screen capture instead"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 601
    :goto_128
    return-void
.end method

.method private static toneFields()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 547
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->toneTo:[Ljava/lang/reflect/Field;

    if-eqz v0, :cond_5

    return-void

    .line 548
    :cond_5
    const-string v0, "dev.flexy.controlcenter.SystemBlur"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 549
    const-string v6, "MinY"

    const-string v7, "MaxY"

    const-string v1, "Radius"

    const-string v2, "Saturation"

    const-string v3, "Bias"

    const-string v4, "MinX"

    const-string v5, "MaxX"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    .line 550
    const/4 v2, 0x7

    new-array v3, v2, [Ljava/lang/reflect/Field;

    .line 551
    new-array v4, v2, [Ljava/lang/reflect/Field;

    .line 552
    const/4 v5, 0x0

    :goto_23
    const/4 v6, 0x1

    if-ge v5, v2, :cond_93

    .line 553
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "f"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v8, v1, v5

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    .line 554
    invoke-virtual {v7, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 555
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/reflect/Field;

    aput-object v7, v3, v5

    .line 556
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "s"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v8, v1, v5

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    aput-object v7, v4, v5

    .line 557
    aget-object v7, v4, v5

    invoke-virtual {v7, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 558
    aget-object v6, v3, v5

    if-eqz v6, :cond_72

    .line 552
    add-int/lit8 v5, v5, 0x1

    goto :goto_23

    .line 558
    :cond_72
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SystemBlur.f"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v1, v1, v5

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " not set"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 560
    :cond_93
    const-string v1, "snapF"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->toneSnap:Ljava/lang/reflect/Field;

    .line 561
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->toneSnap:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 562
    const-string v1, "applied"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->toneApplied:Ljava/lang/reflect/Field;

    .line 563
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->toneApplied:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 564
    sput-object v4, Ldev/flexy/controlcenter/NotifCenter;->toneFrom:[Ljava/lang/reflect/Field;

    .line 565
    sput-object v3, Ldev/flexy/controlcenter/NotifCenter;->toneTo:[Ljava/lang/reflect/Field;

    .line 566
    return-void
.end method

.method static update()V
    .registers 4

    .line 772
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 773
    if-nez v0, :cond_b

    return-void

    .line 776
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

    .line 777
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->lockScreenUp()Z

    move-result v1

    if-nez v1, :cond_28

    .line 778
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_28

    goto :goto_29

    :cond_28
    const/4 v2, 0x0

    .line 779
    :goto_29
    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    invoke-direct {v0, v2, v1}, Ldev/flexy/controlcenter/NotifCenter;->show(ZF)V
    :try_end_2e
    .catchall {:try_start_0 .. :try_end_2e} :catchall_2f

    .line 782
    goto :goto_35

    .line 780
    :catchall_2f
    move-exception v0

    .line 781
    const-string v1, "notification center: update"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 783
    :goto_35
    return-void
.end method

.method private wave(Landroid/graphics/Canvas;FFFJ)V
    .registers 16

    .line 2097
    const v0, 0x404ccccd    # 3.2f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    .line 2098
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    .line 2099
    const/high16 v3, 0x40a00000    # 5.0f

    mul-float/2addr v3, v1

    add-float/2addr v3, v0

    div-float/2addr v3, v2

    sub-float/2addr p2, v3

    .line 2100
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2101
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v4, -0x25000c

    invoke-static {v4, p4}, Ldev/flexy/controlcenter/NotifCenter;->withAlpha(IF)I

    move-result p4

    invoke-virtual {v3, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 2102
    long-to-double p4, p5

    const-wide v3, 0x408f400000000000L    # 1000.0

    div-double/2addr p4, v3

    .line 2103
    const/4 p6, 0x0

    :goto_2b
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->WAVE:[F

    array-length v3, v3

    if-ge p6, v3, :cond_7d

    .line 2104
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

    .line 2105
    sget-object v5, Ldev/flexy/controlcenter/NotifCenter;->WAVE:[F

    aget v5, v5, p6

    float-to-double v5, v5

    mul-double/2addr v5, v3

    double-to-float v3, v5

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 2106
    int-to-float v4, p6

    mul-float/2addr v4, v1

    add-float/2addr v4, p2

    .line 2107
    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    div-float/2addr v3, v2

    sub-float v6, p3, v3

    add-float v7, v4, v0

    add-float/2addr v3, p3

    invoke-virtual {v5, v4, v6, v7, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2108
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    div-float v4, v0, v2

    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2103
    add-int/lit8 p6, p6, 0x1

    goto :goto_2b

    .line 2110
    :cond_7d
    return-void
.end method

.method private when(J)Ljava/lang/String;
    .registers 9

    .line 1546
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p1

    .line 1547
    const-wide/32 v2, 0xea60

    cmp-long v4, v0, v2

    if-gez v4, :cond_15

    const-string p1, "\u0441\u0435\u0439\u0447\u0430\u0441"

    const-string p2, "now"

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1548
    :cond_15
    const-wide/32 v4, 0x36ee80

    cmp-long v4, v0, v4

    if-gez v4, :cond_48

    .line 1549
    div-long/2addr v0, v2

    .line 1550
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

    .line 1552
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

    .line 2263
    const/16 v0, 0xff

    invoke-static {p0, v0, v0, v0}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result p0

    return p0
.end method

.method private static withAlpha(IF)I
    .registers 3

    .line 2267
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

    .line 993
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->worker:Landroid/os/Handler;

    if-nez v0, :cond_1f

    .line 994
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "notification center backdrop"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->workerThread:Landroid/os/HandlerThread;

    .line 995
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->workerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 996
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->workerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->worker:Landroid/os/Handler;

    .line 998
    :cond_1f
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->worker:Landroid/os/Handler;

    return-object v0
.end method


# virtual methods
.method public computeScroll()V
    .registers 3

    .line 2394
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 2395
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

    .line 2396
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    .line 2398
    :cond_1f
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    .line 1590
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-nez v0, :cond_5

    return-void

    .line 1591
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 1592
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

    .line 1593
    :goto_1e
    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->lastFrame:J

    .line 1594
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

    .line 1595
    :goto_32
    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    add-float/2addr v4, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iput v4, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    .line 1596
    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    .line 1597
    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    if-gtz v5, :cond_4b

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->locate()V

    goto :goto_4e

    .line 1598
    :cond_4b
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->place()V

    .line 1599
    :goto_4e
    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    const/4 v6, 0x0

    if-eq v5, v4, :cond_55

    iput-boolean v6, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1600
    :cond_55
    iget-boolean v4, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    if-eqz v4, :cond_5c

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->reload()V

    .line 1601
    :cond_5c
    iget-boolean v4, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    if-nez v4, :cond_63

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->layoutRows()V

    .line 1602
    :cond_63
    invoke-direct {p0, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->stepRows(J)Z

    move-result v4

    .line 1603
    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    invoke-direct {p0, p1, v5, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->paint(Landroid/graphics/Canvas;FJ)V

    .line 1604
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

    .line 1605
    :goto_7c
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_8a

    iget-wide v7, p0, Ldev/flexy/controlcenter/NotifCenter;->bdAt:J

    sub-long/2addr v0, v7

    const-wide/16 v7, 0x78

    cmp-long v0, v0, v7

    if-gez v0, :cond_8a

    move v6, v2

    .line 1606
    :cond_8a
    if-nez p1, :cond_a3

    if-nez v4, :cond_a3

    if-eqz v6, :cond_91

    goto :goto_a3

    .line 1608
    :cond_91
    invoke-static {}, Ldev/flexy/controlcenter/Media;->has()Z

    move-result p1

    if-eqz p1, :cond_a6

    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result p1

    if-eqz p1, :cond_a6

    .line 1609
    const-wide/16 v0, 0x21

    invoke-virtual {p0, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateDelayed(J)V

    goto :goto_a6

    .line 1607
    :cond_a3
    :goto_a3
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    .line 1611
    :cond_a6
    :goto_a6
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 1581
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 1582
    const/4 p1, 0x0

    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1583
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 1584
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 1585
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_19

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->locate()V

    .line 1586
    :cond_19
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 22

    .line 2282
    move-object/from16 v0, p0

    iget-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    const/4 v2, 0x0

    if-nez v1, :cond_8

    return v2

    .line 2283
    :cond_8
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    if-nez v1, :cond_12

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v1

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    .line 2284
    :cond_12
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 2285
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    .line 2286
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    .line 2287
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    const/4 v5, 0x2

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v8, 0x1

    packed-switch v3, :pswitch_data_236

    .line 2375
    return v8

    .line 2370
    :pswitch_2d
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v1, v5, :cond_3a

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    if-eqz v1, :cond_3a

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    invoke-direct {v0, v1, v7, v2}, Ldev/flexy/controlcenter/NotifCenter;->settle(Ljava/lang/String;FZ)V

    .line 2371
    :cond_3a
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v1, v6, :cond_43

    sget v1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->slideTab(I)V

    .line 2372
    :cond_43
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 2373
    return v8

    .line 2299
    :pswitch_47
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    sub-float/2addr v1, v3

    .line 2300
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->downY:F

    sub-float v3, v4, v3

    .line 2301
    iget v9, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v9, :cond_a2

    iget-object v9, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    if-eqz v9, :cond_a2

    iget-object v9, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v9, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-ne v9, v8, :cond_a2

    .line 2302
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v9

    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v9, v9, v10

    if-lez v9, :cond_a2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v9

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v9, v9, v10

    if-lez v9, :cond_a2

    iget v9, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v11, 0x3e2e147b    # 0.17f

    iget v12, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v12, v11

    add-float/2addr v10, v12

    cmpl-float v9, v9, v10

    if-ltz v9, :cond_a2

    iget v9, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v11, 0x423eae14    # 47.67f

    iget v12, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v12, v11

    sub-float/2addr v10, v12

    cmpg-float v9, v9, v10

    if-gtz v9, :cond_a2

    .line 2305
    iput v6, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 2306
    iget-object v9, v0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    if-eqz v9, :cond_9b

    iget-object v9, v0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v9}, Landroid/animation/ValueAnimator;->cancel()V

    .line 2307
    :cond_9b
    iget v9, v0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    iput v9, v0, Ldev/flexy/controlcenter/NotifCenter;->tabFrom:F

    .line 2308
    invoke-direct {v0, v8}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    .line 2310
    :cond_a2
    iget v9, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v9, v6, :cond_be

    .line 2311
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->tabFrom:F

    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->segSpan()F

    move-result v3

    div-float/2addr v1, v3

    add-float/2addr v2, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 2312
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 2313
    return v8

    .line 2315
    :cond_be
    iget v9, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v9, :cond_14d

    .line 2316
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v9

    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v9, v9, v10

    const/4 v10, 0x3

    if-lez v9, :cond_fb

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v9

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const v12, 0x3f99999a    # 1.2f

    mul-float/2addr v11, v12

    cmpl-float v9, v9, v11

    if-lez v9, :cond_fb

    iget-object v9, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    if-eqz v9, :cond_fb

    iget-object v9, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v9, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-eq v9, v10, :cond_ed

    iget-object v9, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v9, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-ne v9, v6, :cond_fb

    .line 2319
    :cond_ed
    iput v5, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 2320
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    iput-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    .line 2321
    invoke-direct {v0, v8}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    goto :goto_143

    .line 2322
    :cond_fb
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v6

    iget v9, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v6, v6, v9

    if-lez v6, :cond_135

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v6

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpl-float v6, v6, v9

    if-ltz v6, :cond_135

    .line 2325
    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    cmpl-float v6, v6, v7

    if-lez v6, :cond_12b

    cmpg-float v3, v3, v7

    if-gez v3, :cond_124

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    cmpg-float v3, v3, v6

    if-gez v3, :cond_12b

    goto :goto_12a

    :cond_124
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    cmpl-float v3, v3, v7

    if-lez v3, :cond_12b

    :goto_12a
    move v2, v8

    .line 2327
    :cond_12b
    if-eqz v2, :cond_12f

    move v2, v8

    goto :goto_130

    :cond_12f
    move v2, v10

    :goto_130
    iput v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 2328
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    goto :goto_142

    .line 2329
    :cond_135
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_142

    .line 2331
    iput v10, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    goto :goto_143

    .line 2329
    :cond_142
    :goto_142
    nop

    .line 2333
    :goto_143
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v2, v10, :cond_14d

    .line 2334
    iput-boolean v8, v0, Ldev/flexy/controlcenter/NotifCenter;->passOn:Z

    .line 2335
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 2336
    return v8

    .line 2339
    :cond_14d
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v2, v8, :cond_16a

    .line 2340
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    sub-float v3, v4, v3

    sub-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 2341
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    .line 2342
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    goto :goto_18d

    .line 2343
    :cond_16a
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v2, v5, :cond_18d

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    if-eqz v2, :cond_18d

    .line 2344
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 2345
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    iget-boolean v2, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v2, :cond_17f

    goto :goto_183

    :cond_17f
    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v1, v2

    :goto_183
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2346
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 2348
    :cond_18d
    :goto_18d
    return v8

    .line 2351
    :pswitch_18e
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    const/16 v9, 0x3e8

    invoke-virtual {v3, v9}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 2352
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v3}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v3

    .line 2353
    iget-object v9, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v9}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v9

    .line 2354
    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v10, v8, :cond_1d1

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v10

    iget v11, v0, Ldev/flexy/controlcenter/NotifCenter;->flingMin:F

    cmpl-float v10, v10, v11

    if-lez v10, :cond_1d1

    .line 2355
    iget-object v11, v0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v13

    neg-float v1, v9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v15

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    .line 2356
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v19

    .line 2355
    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-virtual/range {v11 .. v19}, Landroid/widget/OverScroller;->fling(IIIIIIII)V

    .line 2357
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    goto :goto_20e

    .line 2358
    :cond_1d1
    iget v9, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v9, v5, :cond_1e4

    iget-object v5, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    if-eqz v5, :cond_1e4

    .line 2359
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v4, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    sub-float/2addr v1, v4

    invoke-direct {v0, v2, v1, v3}, Ldev/flexy/controlcenter/NotifCenter;->release(Ldev/flexy/controlcenter/NotifCenter$Item;FF)V

    goto :goto_20e

    .line 2360
    :cond_1e4
    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v5, v6, :cond_205

    .line 2361
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v4, 0x43960000    # 300.0f

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    cmpl-float v1, v1, v5

    if-lez v1, :cond_1fb

    cmpl-float v1, v3, v7

    if-lez v1, :cond_201

    move v2, v8

    goto :goto_201

    :cond_1fb
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 2362
    :cond_201
    :goto_201
    invoke-direct {v0, v2}, Ldev/flexy/controlcenter/NotifCenter;->slideTab(I)V

    goto :goto_20d

    .line 2363
    :cond_205
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v2, :cond_20d

    .line 2364
    invoke-direct {v0, v1, v4}, Ldev/flexy/controlcenter/NotifCenter;->tap(FF)V

    goto :goto_20e

    .line 2363
    :cond_20d
    :goto_20d
    nop

    .line 2366
    :goto_20e
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 2367
    return v8

    .line 2289
    :pswitch_212
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v3, v8}, Landroid/widget/OverScroller;->forceFinished(Z)V

    .line 2290
    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    .line 2291
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter;->downY:F

    .line 2292
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    .line 2293
    iput v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 2294
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    add-float/2addr v4, v1

    invoke-direct {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->rowAt(F)Ldev/flexy/controlcenter/NotifCenter$Row;

    move-result-object v1

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 2295
    const/4 v1, 0x0

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    .line 2296
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    cmpl-float v1, v1, v7

    if-lez v1, :cond_234

    invoke-direct {v0, v8}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    .line 2297
    :cond_234
    return v8

    nop

    :pswitch_data_236
    .packed-switch 0x0
        :pswitch_212
        :pswitch_18e
        :pswitch_47
        :pswitch_2d
    .end packed-switch
.end method
