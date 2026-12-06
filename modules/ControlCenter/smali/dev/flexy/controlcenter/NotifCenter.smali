.class final Ldev/flexy/controlcenter/NotifCenter;
.super Landroid/view/View;
.source "NotifCenter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/NotifCenter$Item;,
        Ldev/flexy/controlcenter/NotifCenter$Row;,
        Ldev/flexy/controlcenter/NotifCenter$Hid;
    }
.end annotation


# static fields
.field private static final ACT_GAP:F = 8.0f

.field private static final ACT_H:F = 34.0f

.field private static final ACT_PAD:F = 10.0f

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

.field private static final BLUR_AT:F = 40.0f

.field static final BLUR_COLUMN:Ljava/lang/String; = "nc_blur"

.field private static final BLUR_MS:F = 135.0f

.field private static final BLUR_PT:F = 9.5f

.field private static final BODY_BASE:F = 46.65f

.field private static final CAP:F = 800.0f

.field private static final CARD_FILL:I = 0x329d9d9d

.field private static final CARD_H:F = 65.27f

.field private static final CARD_R:F = 23.0f

.field private static final CC_BLUR_PT:F = 6.5f

.field private static final CHANGED:Ljava/lang/Runnable;

.field private static final CLOCK_L:F = 18.34f

.field private static final CLOCK_PT:F = 12.5f

.field private static final CLOCK_R:F = 16.05f

.field private static final CLOCK_W:F = 12.4f

.field private static final CLOCK_Y:F = 86.2f

.field private static final CLOCK_Z:F = 0.98f

.field static final COLUMN:Ljava/lang/String; = "notif_center"

.field private static final CONTENT_TOP:F = 166.62f

.field private static final CONTROLS_Y:F = 126.7f

.field private static final DARK_AT:F = 44.0f

.field private static final DARK_MS:F = 132.0f

.field private static final DATE_ALPHA:F = 0.9f

.field private static final DATE_AT:F = 135.0f

.field private static final DATE_GAP:F = 21.75f

.field private static final DATE_PT:F = 23.36f

.field private static final DATE_TAU:F = 28.0f

.field private static final DIM_AT:[F

.field private static final DIM_BY:[F

.field private static final DROP:F = 49.8f

.field private static final EASE:Landroid/view/animation/PathInterpolator;

.field private static final EDGE_DARK:F = 0.85f

.field private static final EDGE_IN:F = 0.6f

.field private static final EDGE_LIT:F = 0.75f

.field private static final END:F = 1100.0f

.field private static final FADE:F = 27.0f

.field private static final FADE_SEG:F = 32.0f

.field private static final FOLD_H:F = 34.0f

.field private static final FOLD_PILL_H:F = 26.0f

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

.field private static final HIDDEN:F = 27.0f

.field private static final HIDE_CLASSES:[Ljava/lang/String;

.field private static final HIDE_IDS:[Ljava/lang/String;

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

.field private static final MEDIA_FILL:I = 0x30d2d2d2

.field private static final MEDIA_H:F = 156.98f

.field private static final MEDIA_R:F = 24.0f

.field private static final M_IGNORE:I = 0x3

.field private static final M_NONE:I = 0x0

.field private static final M_SCROLL:I = 0x1

.field private static final M_SWIPE:I = 0x2

.field private static final M_TAB:I = 0x4

.field private static final NOTHING:Landroid/graphics/Rect;

.field private static final OPEN_LINES:I = 0xe

.field private static final PILL_SHORT:F = 1.9f

.field private static final PILL_X:F = 2.1f

.field private static final PILL_Y:F = 2.3f

.field private static final REST:Ljava/lang/String; = "rest"

.field private static final R_CARD:I = 0x3

.field private static final R_EMPTY:I = 0x5

.field private static final R_FOLD:I = 0x6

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

.field private static final SEEK_HOLD_MS:J = 0x1a4L

.field private static final SEG_END:F = 47.67f

.field private static final SEG_H:F = 31.3f

.field private static final SEG_TOP:F = 119.0f

.field private static final SEG_X:F = 0.17f

.field private static final SETTINGS:Landroid/net/Uri;

.field private static final SHADE_STATE:I = 0x1

.field private static final SHADE_WINDOW:Ljava/lang/String; = "com.android.systemui.shade.NotificationShadeWindowView"

.field private static final SKIP_DX:F = 73.6f

.field private static final SLIDING:I = 0x2

.field private static final SONG_BASE:F = 37.58f

.field private static final SONG_PT:F = 17.0f

.field private static final SONG_X:F = 80.53f

.field private static final SPRING_W:F = 15.5f

.field private static final SPRING_Z:F = 0.7f

.field private static final STACK_DY:[F

.field private static final STACK_SCALE:[F

.field private static final STACK_VIEW:Ljava/lang/String; = "com.android.systemui.statusbar.notification.stack.NotificationStackScrollLayout"

.field private static final STAGGER:F = 20.0f

.field private static final STARTS:[F

.field private static final STAR_X:F = 29.17f

.field private static final TEXT_PT:F = 14.3f

.field private static final TEXT_X:F = 61.9f

.field private static final TIME_BASE:F = 94.0f

.field private static final TIME_INK_X:F = 16.05f

.field private static final TIME_PT:F = 35.06f

.field private static final TINT_MS:F = 450.0f

.field private static final TITLE_BASE:F = 29.5f

.field private static final TRACK_FILL:F = 0.27f

.field private static final TYPE_STATUS_BAR:I = 0x7d0

.field private static final VALUES:Landroid/net/Uri;

.field private static final WAVE:[F

.field private static final WAVE_PLAIN:I = -0x25000c

.field private static final WAVE_RIGHT:F = 24.69f

.field private static final WAVE_Y:F = 26.74f

.field private static final WHEN_RIGHT:F = 15.4f

.field private static final X_CX:F = 17.37f

.field private static final X_FILL:F = 0.5f

.field private static final X_INK:F = 11.45f

.field private static final X_RADIUS:F = 17.0f

.field private static final X_STROKE:F = 1.38f

.field private static final ZOOM_FROM:F = 0.889f

.field private static final ZOOM_W:F = 9.25f

.field private static final ZOOM_Z:F = 0.85f

.field private static volatile ccBlur:Z

.field private static volatile customStale:Z

.field private static dumped:Z

.field private static enabled:Z

.field private static final hidden:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldev/flexy/controlcenter/NotifCenter$Hid;",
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

.field private static loggedCapture:Z

.field private static loggedShow:Z

.field private static noTray:Z

.field private static observing:Z

.field private static owning:Z

.field private static registered:Z

.field private static scannedAt:J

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
.field private final alsoGone:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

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

.field private dateInkW:F

.field private final dateP:Landroid/text/TextPaint;

.field private dateText:Ljava/lang/String;

.field private final dimAt:Landroid/graphics/Matrix;

.field private dimFor:I

.field private dimShader:Landroid/graphics/LinearGradient;

.field private downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

.field private downX:F

.field private downY:F

.field private dragKey:Ljava/lang/String;

.field private final expanded:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final fill:Landroid/graphics/Paint;

.field private final flingMin:F

.field private fontsFor:F

.field private fontsTf:Landroid/graphics/Typeface;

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

.field private final grow:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;"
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

.field private inStack:Z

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

.field private final labels:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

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

.field private longFired:Z

.field private longPress:Ljava/lang/Runnable;

.field private lookAt:J

.field private lyAny:Z

.field private lyOrder:I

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

.field private final openStacks:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private passOn:Z

.field private final path:Landroid/graphics/Path;

.field private pressBack:F

.field private pressFwd:F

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

.field private scanLook:F

.field private screenH:I

.field private screenW:I

.field private screenX:I

.field private screenY:I

.field private scrollY:F

.field private final scroller:Landroid/widget/OverScroller;

.field private seekFrom:J

.field private seekHold:Ljava/lang/Runnable;

.field private seekLast:J

.field private seekLetGo:J

.field private seekLevel:I

.field private seekPos:J

.field private seekSent:J

.field private seekTick:Ljava/lang/Runnable;

.field private seeking:Z

.field private shown:Z

.field private shownAt:J

.field private skipDown:I

.field private final slop:F

.field private final small:Landroid/text/TextPaint;

.field private final song:Landroid/text/TextPaint;

.field private final sq:Landroid/graphics/Path;

.field private final sqPart:Landroid/graphics/Path;

.field private final sqRect:Landroid/graphics/RectF;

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

.field private final stackedScale:Ljava/util/Map;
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

.field private tintArt:Landroid/graphics/Bitmap;

.field private tintAt:J

.field private tintFrom:I

.field private tintSet:Z

.field private tintTo:I

.field private final title:Landroid/text/TextPaint;

.field private u:F

.field private velocity:Landroid/view/VelocityTracker;


# direct methods
.method static constructor <clinit>()V
    .registers 22

    .line 102
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->ccBlur:Z

    .line 103
    const-string v1, "content://dev.flexy.controlcenter.settings"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->SETTINGS:Landroid/net/Uri;

    .line 104
    nop

    .line 105
    const-string v1, "content://dev.flexy.controlcenter.settings/haptic"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->VALUES:Landroid/net/Uri;

    .line 107
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    .line 108
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->NOTHING:Landroid/graphics/Rect;

    .line 109
    new-instance v1, Landroid/view/animation/PathInterpolator;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3e4ccccd    # 0.2f

    invoke-direct {v1, v4, v2, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->EASE:Landroid/view/animation/PathInterpolator;

    .line 186
    const/4 v1, 0x3

    new-array v2, v1, [F

    fill-array-data v2, :array_ec

    sput-object v2, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    .line 187
    new-array v1, v1, [F

    fill-array-data v1, :array_f6

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->STACK_SCALE:[F

    .line 202
    const/4 v1, 0x6

    new-array v1, v1, [F

    fill-array-data v1, :array_100

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->WAVE:[F

    .line 238
    const/16 v1, 0x9

    new-array v2, v1, [F

    fill-array-data v2, :array_110

    sput-object v2, Ldev/flexy/controlcenter/NotifCenter;->DIM_AT:[F

    .line 239
    new-array v1, v1, [F

    fill-array-data v1, :array_126

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->DIM_BY:[F

    .line 267
    const/4 v1, 0x7

    new-array v1, v1, [F

    fill-array-data v1, :array_13c

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->STARTS:[F

    .line 283
    new-instance v1, Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    .line 284
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->host:Ljava/lang/ref/WeakReference;

    .line 285
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    .line 287
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->hidden:Ljava/util/ArrayList;

    .line 309
    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->enabled:Z

    .line 314
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->SAID:Ljava/util/Set;

    .line 318
    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$1;

    invoke-direct {v1}, Ldev/flexy/controlcenter/NotifCenter$1;-><init>()V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->CHANGED:Ljava/lang/Runnable;

    .line 768
    const/4 v1, 0x2

    new-array v2, v1, [I

    sput-object v2, Ldev/flexy/controlcenter/NotifCenter;->AT_WIN:[I

    .line 769
    new-array v1, v1, [I

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    .line 976
    const-string v20, "privacy_container"

    const-string v21, "carrier_group"

    const-string v2, "notification_stack_scroller"

    const-string v3, "shade_header"

    const-string v4, "shade_header_root"

    const-string v5, "split_shade_status_bar"

    const-string v6, "qs_header"

    const-string v7, "header_clock"

    const-string v8, "header_date"

    const-string v9, "clock"

    const-string v10, "date"

    const-string v11, "date_view"

    const-string v12, "date_clock"

    const-string v13, "scrim_notifications"

    const-string v14, "notification_shelf"

    const-string v15, "now_bar"

    const-string v16, "nowbar"

    const-string v17, "notification_panel_header"

    const-string v18, "quick_qs_status_icons"

    const-string v19, "shade_header_system_icons"

    filled-new-array/range {v2 .. v21}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->HIDE_IDS:[Ljava/lang/String;

    .line 984
    const-string v14, "Nowbar"

    const-string v15, "HeadsUp"

    const-string v2, "NotificationStackScroll"

    const-string v3, "NotificationShelf"

    const-string v4, "ExpandableNotificationRow"

    const-string v5, "NotificationSection"

    const-string v6, "NotificationBackground"

    const-string v7, "NotificationsScrim"

    const-string v8, "ShadeHeader"

    const-string v9, "StatusBarHeader"

    const-string v10, "QSHeader"

    const-string v11, "Clock"

    const-string v12, "DateView"

    const-string v13, "NowBar"

    filled-new-array/range {v2 .. v15}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->HIDE_CLASSES:[Ljava/lang/String;

    .line 1739
    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->customStale:Z

    return-void

    nop

    :array_ec
    .array-data 4
        0x420151ec    # 32.33f
        0x42767ae1    # 61.62f
        0x42895c29    # 68.68f
    .end array-data

    :array_f6
    .array-data 4
        0x3f733333    # 0.95f
        0x3f666666    # 0.9f
        0x3f59999a    # 0.85f
    .end array-data

    :array_100
    .array-data 4
        0x40a00000    # 5.0f
        0x41500000    # 13.0f
        0x41a80000    # 21.0f
        0x412b3333    # 10.7f
        0x41880000    # 17.0f
        0x40e00000    # 7.0f
    .end array-data

    :array_110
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

    :array_126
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

    :array_13c
    .array-data 4
        0x42cd0000    # 102.5f
        0x4308cccd    # 136.8f
        0x43298000    # 169.5f
        0x434b0000    # 203.0f
        0x43614ccd    # 225.3f
        0x43764ccd    # 246.3f
        0x4384c000    # 265.5f
    .end array-data
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 526
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 370
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    .line 371
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    .line 372
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    .line 373
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    .line 374
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    .line 376
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    .line 378
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    .line 380
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    .line 383
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->openStacks:Ljava/util/Set;

    .line 385
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->expanded:Ljava/util/Set;

    .line 387
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->alsoGone:Ljava/util/Map;

    .line 388
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->labels:Ljava/util/Map;

    .line 398
    const/high16 v1, 0x40300000    # 2.75f

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    .line 403
    const/4 v1, 0x2

    new-array v2, v1, [I

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->loc:[I

    .line 432
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->dimAt:Landroid/graphics/Matrix;

    .line 455
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    .line 471
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    .line 472
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    .line 473
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    .line 474
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    .line 475
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    .line 476
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    .line 477
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    .line 478
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    .line 479
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    .line 480
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    .line 481
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    .line 482
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    .line 483
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    .line 484
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    .line 485
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    .line 486
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    .line 487
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    .line 488
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    .line 489
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;

    .line 490
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    .line 491
    const-string v0, ""

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    .line 492
    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    .line 500
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsFor:F

    .line 507
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->grow:Ljava/util/Map;

    .line 509
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->stackedScale:Ljava/util/Map;

    .line 516
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$2;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/NotifCenter$2;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    .line 1737
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;

    .line 1738
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->customStamps:Ljava/util/HashMap;

    .line 2447
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->glows:Ljava/util/HashMap;

    .line 2449
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sq:Landroid/graphics/Path;

    .line 2450
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sqPart:Landroid/graphics/Path;

    .line 2451
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    .line 2757
    const v0, -0x25000c

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tintFrom:I

    .line 2758
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tintTo:I

    .line 527
    new-instance v0, Landroid/widget/OverScroller;

    invoke-direct {v0, p1}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    .line 528
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 529
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    .line 530
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->flingMin:F

    .line 531
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setVisibility(I)V

    .line 532
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setWillNotDraw(Z)V

    .line 533
    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->setImportantForAccessibility(I)V

    .line 534
    sget p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 535
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 536
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 537
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 538
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 539
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->registerSymbols()V

    .line 540
    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 98
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$100(Ldev/flexy/controlcenter/NotifCenter;)Z
    .registers 1

    .line 98
    iget-boolean p0, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    return p0
.end method

.method static synthetic access$1000()V
    .registers 0

    .line 98
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->guard()V

    return-void
.end method

.method static synthetic access$1102(Z)Z
    .registers 1

    .line 98
    sput-boolean p0, Ldev/flexy/controlcenter/NotifCenter;->customStale:Z

    return p0
.end method

.method static synthetic access$1200(Landroid/content/Context;)V
    .registers 1

    .line 98
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->readSetting(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1300()V
    .registers 0

    .line 98
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->retone()V

    return-void
.end method

.method static synthetic access$1400(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .registers 3

    .line 98
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->software(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1500(Landroid/graphics/Bitmap;)Z
    .registers 1

    .line 98
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->black(Landroid/graphics/Bitmap;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1600(Ldev/flexy/controlcenter/NotifCenter;)I
    .registers 1

    .line 98
    iget p0, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    return p0
.end method

.method static synthetic access$1702(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .line 98
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$1802(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .line 98
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$1902(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .line 98
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$200(Ldev/flexy/controlcenter/NotifCenter;)V
    .registers 1

    .line 98
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->reload()V

    return-void
.end method

.method static synthetic access$2000(Ldev/flexy/controlcenter/NotifCenter;)J
    .registers 3

    .line 98
    iget-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bdAt:J

    return-wide v0
.end method

.method static synthetic access$2002(Ldev/flexy/controlcenter/NotifCenter;J)J
    .registers 3

    .line 98
    iput-wide p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdAt:J

    return-wide p1
.end method

.method static synthetic access$2100()Z
    .registers 1

    .line 98
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->loggedCapture:Z

    return v0
.end method

.method static synthetic access$2102(Z)Z
    .registers 1

    .line 98
    sput-boolean p0, Ldev/flexy/controlcenter/NotifCenter;->loggedCapture:Z

    return p0
.end method

.method static synthetic access$2200(Ldev/flexy/controlcenter/NotifCenter;)J
    .registers 3

    .line 98
    iget-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->shownAt:J

    return-wide v0
.end method

.method static synthetic access$2300(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/HashMap;
    .registers 1

    .line 98
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$2400(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/HashMap;
    .registers 1

    .line 98
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->customStamps:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$2500(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;
    .registers 1

    .line 98
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2600(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/List;
    .registers 1

    .line 98
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2700(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 2

    .line 98
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->icon(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2800(Ldev/flexy/controlcenter/NotifCenter;)I
    .registers 1

    .line 98
    iget p0, p0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    return p0
.end method

.method static synthetic access$2900(Ldev/flexy/controlcenter/NotifCenter;)Ldev/flexy/controlcenter/NotifCenter$Row;
    .registers 1

    .line 98
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    return-object p0
.end method

.method static synthetic access$3000(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Set;
    .registers 1

    .line 98
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->expanded:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$302(Ldev/flexy/controlcenter/NotifCenter;Z)Z
    .registers 2

    .line 98
    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    return p1
.end method

.method static synthetic access$3102(Ldev/flexy/controlcenter/NotifCenter;Z)Z
    .registers 2

    .line 98
    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->longFired:Z

    return p1
.end method

.method static synthetic access$3202(Ldev/flexy/controlcenter/NotifCenter;Z)Z
    .registers 2

    .line 98
    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    return p1
.end method

.method static synthetic access$3300(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;
    .registers 1

    .line 98
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$3400(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Set;
    .registers 1

    .line 98
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$3500(Ljava/lang/String;)V
    .registers 1

    .line 98
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3600(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;
    .registers 1

    .line 98
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->alsoGone:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$3702(Ldev/flexy/controlcenter/NotifCenter;F)F
    .registers 2

    .line 98
    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    return p1
.end method

.method static synthetic access$3800(Ldev/flexy/controlcenter/NotifCenter;)V
    .registers 1

    .line 98
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->startSeek()V

    return-void
.end method

.method static synthetic access$3900(Ldev/flexy/controlcenter/NotifCenter;)V
    .registers 1

    .line 98
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->stepSeek()V

    return-void
.end method

.method static synthetic access$400()Landroid/os/Handler;
    .registers 1

    .line 98
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$4000(Ldev/flexy/controlcenter/NotifCenter;Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;Landroid/app/RemoteInput;Ljava/lang/CharSequence;Z)V
    .registers 6

    .line 98
    invoke-direct/range {p0 .. p5}, Ldev/flexy/controlcenter/NotifCenter;->sendReply(Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;Landroid/app/RemoteInput;Ljava/lang/CharSequence;Z)V

    return-void
.end method

.method static synthetic access$502(Landroid/service/notification/NotificationListenerService;)Landroid/service/notification/NotificationListenerService;
    .registers 1

    .line 98
    sput-object p0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    return-object p0
.end method

.method static synthetic access$600()V
    .registers 0

    .line 98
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

    .line 98
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->route(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$802(Z)Z
    .registers 1

    .line 98
    sput-boolean p0, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    return p0
.end method

.method static synthetic access$900(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 2

    .line 98
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private act(Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;)V
    .registers 12

    .line 3812
    invoke-static {p2}, Ldev/flexy/controlcenter/NotifCenter;->freeText(Landroid/app/Notification$Action;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 3813
    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->reply(Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;)V

    .line 3814
    return-void

    .line 3816
    :cond_a
    iget-object v1, p2, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    .line 3817
    nop

    .line 3819
    :try_start_d
    invoke-virtual {v1}, Landroid/app/PendingIntent;->isActivity()Z

    move-result p2
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_12

    .line 3822
    goto :goto_14

    .line 3820
    :catchall_12
    move-exception p2

    .line 3821
    const/4 p2, 0x0

    .line 3823
    :goto_14
    const/4 v0, 0x1

    if-eqz p2, :cond_1b

    .line 3824
    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->send(Landroid/app/PendingIntent;)V

    goto :goto_39

    .line 3827
    :cond_1b
    :try_start_1b
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object p2

    .line 3828
    invoke-virtual {p2, v0}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 3830
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p2}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v8

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_32
    .catchall {:try_start_1b .. :try_end_32} :catchall_33

    .line 3833
    goto :goto_39

    .line 3831
    :catchall_33
    move-exception p2

    .line 3832
    const-string v1, "notification center: action"

    invoke-static {v1, p2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3835
    :goto_39
    iget-boolean p2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->autoCancel:Z

    if-eqz p2, :cond_46

    iget-boolean p2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz p2, :cond_46

    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V

    .line 3836
    :cond_46
    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    .line 3837
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3838
    return-void
.end method

.method private static actionSaysLiked(Landroid/media/session/PlaybackState$CustomAction;)Z
    .registers 3

    .line 2960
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

    .line 2961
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

    .line 2962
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

    .line 2963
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

    .line 2964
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

    .line 2961
    :goto_81
    return p0
.end method

.method private add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F
    .registers 8

    .line 1923
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$Row;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$Row;-><init>()V

    .line 1924
    iput p1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    .line 1925
    iput-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    .line 1926
    iput p3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    .line 1927
    iput p4, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 1928
    iput p5, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    .line 1929
    iput-object p6, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 1930
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1931
    add-float/2addr p4, p5

    return p4
.end method

.method private addGroup(Ljava/util/List;Ljava/lang/String;F)F
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/NotifCenter$Item;",
            ">;",
            "Ljava/lang/String;",
            "F)F"
        }
    .end annotation

    .line 1863
    move-object v7, p0

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1864
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 1865
    iget-object v3, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 1866
    if-nez v3, :cond_2a

    .line 1867
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1868
    iget-object v4, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1870
    :cond_2a
    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1871
    goto :goto_a

    .line 1872
    :cond_2e
    nop

    .line 1873
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v9, 0x1

    move/from16 v0, p3

    move v1, v9

    :goto_3b
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_195

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1874
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Ljava/util/List;

    .line 1875
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v11, p2

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1876
    iget-boolean v3, v7, Ldev/flexy/controlcenter/NotifCenter;->lyAny:Z

    const v12, 0x40e9999a    # 7.3f

    if-eqz v3, :cond_7f

    if-eqz v1, :cond_7a

    const v1, 0x41f4cccd    # 30.6f

    goto :goto_7b

    :cond_7a
    move v1, v12

    :goto_7b
    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v3

    goto :goto_80

    :cond_7f
    const/4 v1, 0x0

    :goto_80
    add-float v4, v0, v1

    .line 1877
    nop

    .line 1878
    iput-boolean v9, v7, Ldev/flexy/controlcenter/NotifCenter;->lyAny:Z

    .line 1879
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    const/4 v13, 0x0

    if-le v0, v9, :cond_ef

    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->openStacks:Ljava/util/Set;

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ef

    .line 1880
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$Row;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$Row;-><init>()V

    .line 1881
    const/4 v1, 0x4

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    .line 1882
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "stack:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    .line 1883
    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    add-int/lit8 v3, v1, 0x1

    iput v3, v7, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    .line 1884
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 1885
    invoke-interface {v10, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/NotifCenter$Item;

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 1886
    iput-object v10, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    .line 1887
    iput-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackId:Ljava/lang/String;

    .line 1888
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v9

    const/4 v2, 0x3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 1889
    invoke-interface {v10, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v2, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    sub-int/2addr v1, v9

    aget v1, v3, v1

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v3

    add-float/2addr v2, v1

    iput v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    .line 1890
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1891
    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v0, v4

    .line 1892
    move v1, v13

    goto/16 :goto_3b

    .line 1894
    :cond_ef
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v9, :cond_16f

    .line 1895
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$Row;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$Row;-><init>()V

    .line 1896
    const/4 v1, 0x6

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    .line 1897
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fold:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    .line 1898
    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    add-int/lit8 v3, v1, 0x1

    iput v3, v7, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    .line 1899
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 1900
    const/high16 v1, 0x42080000    # 34.0f

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v1

    iput v3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    .line 1901
    invoke-interface {v10, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/NotifCenter$Item;

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 1902
    iput-object v10, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    .line 1903
    iput-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackId:Ljava/lang/String;

    .line 1904
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1905
    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v4, v0

    .line 1906
    move v0, v4

    move v14, v13

    :goto_139
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v1

    if-ge v14, v1, :cond_16c

    .line 1907
    if-lez v14, :cond_145

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v12

    add-float/2addr v0, v1

    :cond_145
    move v4, v0

    .line 1908
    invoke-interface {v10, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    add-int/lit8 v0, v3, 0x1

    iput v0, v7, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    invoke-interface {v10, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    invoke-interface {v10, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ldev/flexy/controlcenter/NotifCenter$Item;

    const/4 v1, 0x3

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v0

    .line 1906
    add-int/lit8 v14, v14, 0x1

    goto :goto_139

    .line 1910
    :cond_16c
    move v1, v13

    goto/16 :goto_3b

    .line 1912
    :cond_16f
    invoke-interface {v10, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    add-int/lit8 v0, v3, 0x1

    iput v0, v7, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    invoke-interface {v10, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    invoke-interface {v10, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ldev/flexy/controlcenter/NotifCenter$Item;

    const/4 v1, 0x3

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v0

    .line 1913
    move v1, v13

    goto/16 :goto_3b

    .line 1914
    :cond_195
    return v0
.end method

.method private addSquircle(Landroid/graphics/Path;FFFFF)V
    .registers 8

    .line 2460
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2461
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->sqPart:Landroid/graphics/Path;

    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    invoke-static {p2, p3, p6}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    .line 2462
    return-void
.end method

.method private static allOneApp(Ljava/util/List;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/NotifCenter$Item;",
            ">;)Z"
        }
    .end annotation

    .line 1858
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v3, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    .line 1859
    :cond_22
    const/4 p0, 0x1

    return p0
.end method

.method private static approach(FFFF)F
    .registers 5

    .line 3595
    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_6

    return p0

    .line 3596
    :cond_6
    neg-float p2, p2

    div-float/2addr p2, p3

    float-to-double p2, p2

    invoke-static {p2, p3}, Ljava/lang/Math;->exp(D)D

    move-result-wide p2

    double-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    sub-float/2addr p3, p2

    .line 3597
    sub-float p2, p1, p0

    mul-float/2addr p2, p3

    add-float/2addr p0, p2

    .line 3598
    sub-float p2, p0, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const p3, 0x3b03126f    # 0.002f

    cmpg-float p2, p2, p3

    if-gez p2, :cond_23

    goto :goto_24

    :cond_23
    move p1, p0

    :goto_24
    return p1
.end method

.method private static argb(FIII)I
    .registers 5

    .line 3044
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

    .line 3045
    shl-int/lit8 p0, p0, 0x18

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    shl-int/lit8 p1, p2, 0x8

    or-int/2addr p0, p1

    or-int/2addr p0, p3

    return p0
.end method

.method static artTint(Landroid/graphics/Bitmap;)I
    .registers 24

    .line 2800
    move-object/from16 v0, p0

    .line 2801
    const v1, -0x25000c

    :try_start_5
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    const/4 v4, 0x0

    if-ne v2, v3, :cond_17

    .line 2802
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 2803
    if-nez v2, :cond_18

    return v1

    .line 2801
    :cond_17
    move-object v2, v0

    .line 2806
    :cond_18
    const/16 v3, 0x18

    const/4 v5, 0x1

    invoke-static {v2, v3, v3, v5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 2807
    const/16 v14, 0x240

    new-array v15, v14, [I

    .line 2808
    const/16 v12, 0x18

    const/16 v13, 0x18

    const/4 v8, 0x0

    const/16 v9, 0x18

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v6, v3

    move-object v7, v15

    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 2809
    if-eq v3, v2, :cond_36

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 2810
    :cond_36
    if-eq v2, v0, :cond_3b

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 2811
    :cond_3b
    const/4 v0, 0x3

    new-array v2, v0, [F

    .line 2812
    const/16 v3, 0x24

    new-array v6, v3, [F

    .line 2813
    new-array v7, v3, [F

    .line 2814
    new-array v8, v3, [F

    .line 2815
    new-array v9, v3, [F

    .line 2816
    nop

    .line 2817
    nop

    .line 2818
    nop

    .line 2819
    nop

    .line 2820
    move v11, v4

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    :goto_53
    const v18, 0x3e4ccccd    # 0.2f

    const/high16 v19, 0x3f800000    # 1.0f

    const/16 v20, 0x2

    if-ge v11, v14, :cond_d5

    aget v10, v15, v11

    .line 2821
    ushr-int/lit8 v14, v10, 0x18

    const/16 v0, 0x80

    if-ge v14, v0, :cond_65

    goto :goto_cc

    .line 2822
    :cond_65
    shr-int/lit8 v0, v10, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 2823
    shr-int/lit8 v14, v10, 0x8

    and-int/lit16 v14, v14, 0xff

    .line 2824
    and-int/lit16 v10, v10, 0xff

    .line 2825
    invoke-static {v0, v14, v10, v2}, Landroid/graphics/Color;->RGBToHSV(III[F)V

    .line 2826
    add-float v12, v12, v19

    .line 2827
    aget v19, v2, v20

    add-float v19, v19, v18

    .line 2828
    int-to-float v0, v0

    mul-float v18, v0, v19

    add-float v13, v13, v18

    .line 2829
    int-to-float v14, v14

    mul-float v18, v14, v19

    add-float v16, v16, v18

    .line 2830
    int-to-float v10, v10

    mul-float v19, v19, v10

    add-float v17, v17, v19

    .line 2831
    aget v18, v2, v20

    const v19, 0x3e23d70a    # 0.16f

    cmpg-float v18, v18, v19

    if-ltz v18, :cond_cc

    aget v18, v2, v5

    const v19, 0x3e0f5c29    # 0.14f

    cmpg-float v18, v18, v19

    if-gez v18, :cond_9a

    goto :goto_cc

    .line 2832
    :cond_9a
    aget v18, v2, v5

    aget v19, v2, v5

    mul-float v18, v18, v19

    aget v19, v2, v20

    mul-float v18, v18, v19

    .line 2833
    aget v19, v2, v4

    const/high16 v20, 0x41200000    # 10.0f

    div-float v4, v19, v20

    float-to-int v4, v4

    const/16 v5, 0x23

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 2834
    aget v5, v6, v4

    add-float v5, v5, v18

    aput v5, v6, v4

    .line 2835
    aget v5, v7, v4

    mul-float v0, v0, v18

    add-float/2addr v5, v0

    aput v5, v7, v4

    .line 2836
    aget v0, v8, v4

    mul-float v14, v14, v18

    add-float/2addr v0, v14

    aput v0, v8, v4

    .line 2837
    aget v0, v9, v4

    mul-float v10, v10, v18

    add-float/2addr v0, v10

    aput v0, v9, v4

    .line 2820
    :cond_cc
    :goto_cc
    add-int/lit8 v11, v11, 0x1

    const/4 v0, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/16 v14, 0x240

    goto/16 :goto_53

    .line 2839
    :cond_d5
    cmpg-float v0, v12, v19

    if-gez v0, :cond_da

    return v1

    .line 2840
    :cond_da
    nop

    .line 2841
    nop

    .line 2842
    const/4 v0, -0x1

    move v4, v0

    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_e0
    const/high16 v10, 0x3f000000    # 0.5f

    if-ge v2, v3, :cond_ff

    .line 2843
    aget v11, v6, v2

    add-int/lit8 v14, v2, 0x23

    rem-int/2addr v14, v3

    aget v14, v6, v14

    add-int/lit8 v21, v2, 0x1

    rem-int/lit8 v22, v21, 0x24

    aget v22, v6, v22

    add-float v14, v14, v22

    mul-float/2addr v14, v10

    add-float/2addr v11, v14

    .line 2844
    cmpl-float v10, v11, v5

    if-lez v10, :cond_fc

    .line 2845
    nop

    .line 2846
    move v4, v2

    move v5, v11

    .line 2842
    :cond_fc
    move/from16 v2, v21

    goto :goto_e0

    .line 2849
    :cond_ff
    const/4 v2, 0x3

    new-array v2, v2, [F

    .line 2850
    if-ltz v4, :cond_18a

    const v11, 0x3ca3d70a    # 0.02f

    mul-float/2addr v12, v11

    cmpg-float v5, v5, v12

    if-gez v5, :cond_10e

    goto/16 :goto_18a

    .line 2860
    :cond_10e
    nop

    .line 2861
    nop

    .line 2862
    nop

    .line 2863
    nop

    .line 2864
    const/4 v5, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_116
    const/4 v14, 0x1

    if-gt v0, v14, :cond_13c

    .line 2865
    add-int v14, v4, v0

    add-int/2addr v14, v3

    rem-int/2addr v14, v3

    .line 2866
    if-nez v0, :cond_122

    move/from16 v15, v19

    goto :goto_123

    :cond_122
    move v15, v10

    .line 2867
    :goto_123
    aget v16, v6, v14

    mul-float v16, v16, v15

    add-float v11, v11, v16

    .line 2868
    aget v16, v7, v14

    mul-float v16, v16, v15

    add-float v5, v5, v16

    .line 2869
    aget v16, v8, v14

    mul-float v16, v16, v15

    add-float v12, v12, v16

    .line 2870
    aget v14, v9, v14

    mul-float/2addr v14, v15

    add-float/2addr v13, v14

    .line 2864
    add-int/lit8 v0, v0, 0x1

    goto :goto_116

    .line 2872
    :cond_13c
    div-float/2addr v5, v11

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v0

    div-float/2addr v12, v11

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v3

    div-float/2addr v13, v11

    .line 2873
    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 2872
    invoke-static {v0, v3, v4, v2}, Landroid/graphics/Color;->RGBToHSV(III[F)V

    .line 2874
    const/4 v0, 0x1

    aget v3, v2, v0

    const v4, 0x3f4ccccd    # 0.8f

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    aput v3, v2, v0

    .line 2875
    aget v0, v2, v20

    const v3, 0x3f6b851f    # 0.92f

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    aput v0, v2, v20

    .line 2878
    const/4 v4, 0x0

    :goto_166
    const/16 v0, 0xe

    if-ge v4, v0, :cond_185

    invoke-static {v2}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->luma(I)F

    move-result v0

    const v3, 0x3e8f5c29    # 0.28f

    cmpg-float v0, v0, v3

    if-gez v0, :cond_185

    .line 2879
    const/4 v0, 0x1

    aget v3, v2, v0

    const v5, 0x3f6147ae    # 0.88f

    mul-float/2addr v3, v5

    aput v3, v2, v0

    .line 2878
    add-int/lit8 v4, v4, 0x1

    goto :goto_166

    .line 2881
    :cond_185
    invoke-static {v2}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    return v0

    .line 2852
    :cond_18a
    :goto_18a
    nop

    .line 2853
    const/4 v4, 0x0

    const/4 v10, 0x0

    :goto_18d
    const/16 v0, 0x240

    if-ge v4, v0, :cond_1aa

    aget v3, v15, v4

    shr-int/lit8 v5, v3, 0x10

    and-int/lit16 v5, v5, 0xff

    shr-int/lit8 v6, v3, 0x8

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v5, v6

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v5, v3

    int-to-float v3, v5

    const v5, 0x443f4000    # 765.0f

    div-float/2addr v3, v5

    add-float v3, v3, v18

    add-float/2addr v10, v3

    add-int/lit8 v4, v4, 0x1

    goto :goto_18d

    .line 2854
    :cond_1aa
    div-float/2addr v13, v10

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v0

    div-float v16, v16, v10

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v3

    div-float v17, v17, v10

    .line 2855
    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 2854
    invoke-static {v0, v3, v4, v2}, Landroid/graphics/Color;->RGBToHSV(III[F)V

    .line 2856
    const/4 v0, 0x1

    aget v3, v2, v0

    const v4, 0x3df5c28f    # 0.12f

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    aput v3, v2, v0

    .line 2857
    const v0, 0x3f6e147b    # 0.93f

    aput v0, v2, v20

    .line 2858
    invoke-static {v2}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0
    :try_end_1d3
    .catchall {:try_start_5 .. :try_end_1d3} :catchall_1d4

    return v0

    .line 2882
    :catchall_1d4
    move-exception v0

    .line 2883
    return v1
.end method

.method static attach(Landroid/view/ViewGroup;)V
    .registers 4

    .line 833
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 834
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eq v1, v2, :cond_24

    .line 835
    :cond_14
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;-><init>(Landroid/content/Context;)V

    .line 836
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    .line 838
    :cond_24
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eq v1, p0, :cond_53

    .line 839
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3b

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 840
    :cond_3b
    new-instance v1, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 841
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->constrain(Landroid/view/View;)V

    .line 842
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$6;

    invoke-direct {v1}, Ldev/flexy/controlcenter/NotifCenter$6;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 851
    :cond_53
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->host:Ljava/lang/ref/WeakReference;

    .line 852
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->observe(Landroid/content/Context;)V

    .line 853
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->update()V
    :try_end_64
    .catchall {:try_start_0 .. :try_end_64} :catchall_65

    .line 856
    goto :goto_6b

    .line 854
    :catchall_65
    move-exception p0

    .line 855
    const-string v0, "notification center: attach"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 857
    :goto_6b
    return-void
.end method

.method private static away(Landroid/view/View;)F
    .registers 2

    .line 305
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p0, p0

    const/high16 v0, 0x40800000    # 4.0f

    mul-float/2addr p0, v0

    const/high16 v0, 0x457a0000    # 4000.0f

    add-float/2addr p0, v0

    return p0
.end method

.method private static black(Landroid/graphics/Bitmap;)Z
    .registers 9

    .line 1425
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 1426
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 1427
    const/4 v2, 0x1

    move v3, v2

    :goto_a
    const/16 v4, 0x8

    if-ge v3, v4, :cond_2b

    .line 1428
    move v5, v2

    :goto_f
    if-ge v5, v4, :cond_28

    .line 1429
    add-int/lit8 v6, v0, -0x1

    mul-int/2addr v6, v5

    div-int/2addr v6, v4

    add-int/lit8 v7, v1, -0x1

    mul-int/2addr v7, v3

    div-int/2addr v7, v4

    invoke-virtual {p0, v6, v7}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v6

    .line 1430
    const v7, 0xf0f0f0

    and-int/2addr v6, v7

    if-eqz v6, :cond_25

    const/4 p0, 0x0

    return p0

    .line 1428
    :cond_25
    add-int/lit8 v5, v5, 0x1

    goto :goto_f

    .line 1427
    :cond_28
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 1433
    :cond_2b
    return v2
.end method

.method static blurShare(F)F
    .registers 3

    .line 642
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 643
    if-eqz v0, :cond_25

    iget-boolean v0, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v0, :cond_25

    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->toneBroken:Z

    if-nez v0, :cond_25

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->mode()I

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_25

    .line 646
    :cond_19
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->ncShare()F

    move-result v0

    add-float/2addr v0, p0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0
    :try_end_24
    .catchall {:try_start_0 .. :try_end_24} :catchall_26

    return p0

    .line 643
    :cond_25
    :goto_25
    return p0

    .line 647
    :catchall_26
    move-exception v0

    .line 648
    return p0
.end method

.method private static cancel(Ljava/lang/String;)V
    .registers 2

    .line 3280
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    .line 3281
    if-nez v0, :cond_5

    return-void

    .line 3283
    :cond_5
    :try_start_5
    invoke-virtual {v0, p0}, Landroid/service/notification/NotificationListenerService;->cancelNotification(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 3286
    goto :goto_f

    .line 3284
    :catchall_9
    move-exception p0

    .line 3285
    const-string v0, "notification center: dismiss"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3287
    :goto_f
    return-void
.end method

.method private capture()V
    .registers 10

    .line 1357
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    add-int/lit8 v7, v0, 0x1

    iput v7, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    .line 1358
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;

    .line 1359
    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;

    .line 1360
    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    .line 1361
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 1362
    if-eqz v0, :cond_63

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    if-lez v1, :cond_63

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    if-gtz v1, :cond_1c

    goto :goto_63

    .line 1363
    :cond_1c
    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v3

    .line 1364
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    int-to-float v0, v0

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v2, 0x2

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1365
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    int-to-float v0, v0

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 1366
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->ccBlur:Z

    if-eqz v0, :cond_42

    const/high16 v0, 0x40d00000    # 6.5f

    goto :goto_44

    :cond_42
    const/high16 v0, 0x41180000    # 9.5f

    :goto_44
    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v0, v2

    const v2, 0x43c48000    # 393.0f

    div-float/2addr v0, v2

    mul-float v6, v0, v1

    .line 1367
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->worker()Landroid/os/Handler;

    move-result-object v0

    new-instance v8, Ldev/flexy/controlcenter/NotifCenter$9;

    move-object v1, v8

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter$9;-><init>(Ldev/flexy/controlcenter/NotifCenter;IIIFI)V

    invoke-virtual {v0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1405
    return-void

    .line 1362
    :cond_63
    :goto_63
    return-void
.end method

.method private static changed()V
    .registers 4

    .line 826
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->CHANGED:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 827
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->CHANGED:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 828
    return-void
.end method

.method private static clamp(F)F
    .registers 3

    .line 2245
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

    .line 3408
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    .line 3409
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3410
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

    .line 3411
    iget-boolean v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v4, :cond_33

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v5, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_33

    .line 3412
    iget-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3413
    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v3, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3415
    :cond_33
    goto :goto_d

    .line 3416
    :cond_34
    const/4 v2, 0x0

    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 3417
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3419
    nop

    .line 3421
    :try_start_3b
    const-string v3, "android.os.ServiceManager"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 3422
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

    .line 3423
    const-string v4, "com.android.internal.statusbar.IStatusBarService$Stub"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 3424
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

    .line 3425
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

    .line 3426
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

    .line 3427
    nop

    .line 3430
    const/4 v3, 0x1

    goto :goto_ad

    .line 3428
    :catchall_a6
    move-exception v3

    .line 3429
    const-string v4, "notification center: clear all (status bar)"

    invoke-static {v4, v3}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v3, v2

    .line 3431
    :goto_ad
    if-eqz v0, :cond_cb

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_b6

    goto :goto_cb

    .line 3433
    :cond_b6
    :try_start_b6
    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/service/notification/NotificationListenerService;->cancelNotifications([Ljava/lang/String;)V
    :try_end_c1
    .catchall {:try_start_b6 .. :try_end_c1} :catchall_c2

    .line 3436
    goto :goto_ca

    .line 3434
    :catchall_c2
    move-exception v0

    .line 3435
    if-nez v3, :cond_ca

    const-string v1, "notification center: clear all"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3437
    :cond_ca
    :goto_ca
    return-void

    .line 3431
    :cond_cb
    :goto_cb
    return-void
.end method

.method private static clock(J)Ljava/lang/String;
    .registers 7

    .line 3034
    const-wide/16 v0, 0x3e8

    div-long/2addr p0, v0

    .line 3035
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

.method private static collectCc(Landroid/view/View;Ljava/util/ArrayList;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 1066
    instance-of v0, p0, Ldev/flexy/controlcenter/CCView;

    if-eqz v0, :cond_8

    .line 1067
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1068
    return-void

    .line 1070
    :cond_8
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1f

    .line 1071
    check-cast p0, Landroid/view/ViewGroup;

    .line 1072
    const/4 v0, 0x0

    :goto_f
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1f

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Ldev/flexy/controlcenter/NotifCenter;->collectCc(Landroid/view/View;Ljava/util/ArrayList;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    .line 1074
    :cond_1f
    return-void
.end method

.method private static constrain(Landroid/view/View;)V
    .registers 9

    .line 860
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 861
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

    .line 864
    :cond_17
    nop

    .line 865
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

    .line 868
    :try_start_30
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_3b
    .catchall {:try_start_30 .. :try_end_3b} :catchall_3e

    .line 869
    add-int/lit8 v4, v4, 0x1

    .line 872
    goto :goto_3f

    .line 870
    :catchall_3e
    move-exception v5

    .line 865
    :goto_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    .line 874
    :cond_42
    if-lez v4, :cond_47

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 875
    :cond_47
    return-void

    .line 862
    :cond_48
    :goto_48
    return-void
.end method

.method static dimShare(F)F
    .registers 3

    .line 659
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 660
    if-eqz v0, :cond_28

    iget-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v1, :cond_28

    sget-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->ccBlur:Z

    if-eqz v1, :cond_28

    iget-boolean v0, v0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    if-eqz v0, :cond_28

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1c

    goto :goto_28

    .line 664
    :cond_1c
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->ncShare()F

    move-result v0

    add-float/2addr v0, p0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0
    :try_end_27
    .catchall {:try_start_0 .. :try_end_27} :catchall_29

    return p0

    .line 662
    :cond_28
    :goto_28
    return p0

    .line 665
    :catchall_29
    move-exception v0

    .line 666
    return p0
.end method

.method private drawActs(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V
    .registers 26

    .line 2554
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    .line 2555
    const/high16 v0, 0x41200000    # 10.0f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float v10, p3, v1

    .line 2556
    const/high16 v0, 0x41a00000    # 20.0f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    sub-float v0, p5, v1

    add-int/lit8 v1, v9, -0x1

    int-to-float v1, v1

    const/high16 v11, 0x41000000    # 8.0f

    mul-float/2addr v1, v11

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    int-to-float v1, v9

    div-float v12, v0, v1

    .line 2557
    const/high16 v0, 0x42080000    # 34.0f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v13, v1, v0

    .line 2558
    const/4 v14, 0x0

    move v15, v14

    :goto_2f
    if-ge v15, v9, :cond_bb

    .line 2559
    int-to-float v0, v15

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v11

    add-float/2addr v1, v12

    mul-float/2addr v0, v1

    add-float v16, v10, v0

    .line 2560
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2561
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v1, 0x3e23d70a    # 0.16f

    mul-float v1, v1, p6

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2562
    add-float v3, v16, v12

    add-float v4, p4, v13

    const/high16 v17, 0x40000000    # 2.0f

    div-float v18, v13, v17

    move-object/from16 v0, p0

    move/from16 v1, v16

    move/from16 v2, p4

    move/from16 v5, v18

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2563
    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Notification$Action;

    iget-object v0, v0, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    const/high16 v2, 0x41800000    # 16.0f

    iget v3, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    sub-float v2, v12, v3

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object v0

    .line 2564
    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-static/range {p6 .. p6}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 2565
    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1, v0, v14, v2, v3}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2566
    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v12, v1

    div-float v1, v1, v17

    add-float v16, v16, v1

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    sub-float v1, v16, v1

    add-float v2, p4, v18

    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    .line 2567
    invoke-virtual {v3}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v3

    sub-float/2addr v2, v3

    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    .line 2566
    invoke-virtual {v7, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2558
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_2f

    .line 2569
    :cond_bb
    return-void
.end method

.method private drawBackdrop(Landroid/graphics/Canvas;FJ)V
    .registers 24

    .line 1437
    move-object/from16 v7, p0

    iget-object v8, v7, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    .line 1438
    iget-object v9, v7, Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;

    .line 1439
    iget-object v10, v7, Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;

    .line 1440
    iget-boolean v0, v7, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_16

    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->liveBlur()Z

    move-result v0

    if-eqz v0, :cond_16

    move v11, v1

    goto :goto_17

    :cond_16
    move v11, v2

    .line 1441
    :goto_17
    if-eqz v8, :cond_1f

    if-eqz v9, :cond_1f

    if-eqz v10, :cond_1f

    move v12, v1

    goto :goto_20

    :cond_1f
    move v12, v2

    .line 1442
    :goto_20
    const/high16 v13, 0x3f800000    # 1.0f

    if-eqz v11, :cond_26

    move v14, v13

    goto :goto_37

    :cond_26
    if-eqz v12, :cond_35

    iget-wide v0, v7, Ldev/flexy/controlcenter/NotifCenter;->bdAt:J

    sub-long v0, p3, v0

    long-to-float v0, v0

    const/high16 v1, 0x42b40000    # 90.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v0

    goto :goto_36

    :cond_35
    const/4 v0, 0x0

    :goto_36
    move v14, v0

    .line 1445
    :goto_37
    const/4 v15, 0x0

    if-nez v11, :cond_45

    cmpl-float v0, v14, v13

    if-ltz v0, :cond_3f

    goto :goto_45

    :cond_3f
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->standIn()Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v0

    move-object v6, v0

    goto :goto_46

    :cond_45
    :goto_45
    move-object v6, v15

    .line 1446
    :goto_46
    if-nez v11, :cond_4d

    if-nez v12, :cond_4d

    if-nez v6, :cond_4d

    return-void

    .line 1447
    :cond_4d
    const/high16 v0, 0x42200000    # 40.0f

    sub-float v0, p2, v0

    const/high16 v1, 0x43070000    # 135.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->smooth(F)F

    move-result v16

    .line 1448
    const/high16 v0, 0x42300000    # 44.0f

    sub-float v0, p2, v0

    const/high16 v1, 0x43040000    # 132.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v0

    sub-float v0, v13, v0

    .line 1449
    mul-float/2addr v0, v0

    sub-float v17, v13, v0

    .line 1450
    if-nez v11, :cond_9a

    .line 1451
    if-eqz v6, :cond_88

    .line 1452
    iget-object v2, v6, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    iget-object v0, v6, Ldev/flexy/controlcenter/Backdrop$Snapshot;->soft:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_75

    iget-object v0, v6, Ldev/flexy/controlcenter/Backdrop$Snapshot;->soft:Landroid/graphics/Bitmap;

    goto :goto_77

    :cond_75
    iget-object v0, v6, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    :goto_77
    move-object v3, v0

    iget-object v4, v6, Ldev/flexy/controlcenter/Backdrop$Snapshot;->sharp:Landroid/graphics/Bitmap;

    const/high16 v5, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v18, v6

    move/from16 v6, v16

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawShot(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;FF)V

    goto :goto_8a

    .line 1451
    :cond_88
    move-object/from16 v18, v6

    .line 1454
    :goto_8a
    if-eqz v12, :cond_9c

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v8

    move-object v3, v9

    move-object v4, v10

    move v5, v14

    move/from16 v6, v16

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawShot(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;FF)V

    goto :goto_9c

    .line 1450
    :cond_9a
    move-object/from16 v18, v6

    .line 1456
    :cond_9c
    :goto_9c
    if-nez v11, :cond_a2

    if-eqz v18, :cond_a1

    goto :goto_a2

    :cond_a1
    move v13, v14

    :cond_a2
    :goto_a2
    mul-float v0, v17, v13

    .line 1459
    if-eqz v11, :cond_ae

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->tonePart()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1460
    :cond_ae
    sget-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->ccBlur:Z

    if-eqz v1, :cond_e7

    .line 1463
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1464
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1465
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v0, v2

    if-eqz v11, :cond_c8

    const/high16 v2, 0x3f000000    # 0.5f

    goto :goto_cb

    :cond_c8
    const v2, 0x3f0c8c8d

    :goto_cb
    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1466
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v6, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_ec

    .line 1468
    :cond_e7
    move-object/from16 v1, p1

    invoke-direct {v7, v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->drawDim(Landroid/graphics/Canvas;F)V

    .line 1470
    :goto_ec
    return-void
.end method

.method private drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V
    .registers 23

    .line 2516
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move/from16 v9, p3

    move/from16 v10, p4

    invoke-direct {v6, v8}, Ldev/flexy/controlcenter/NotifCenter;->hNow(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v11

    .line 2517
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    add-float v12, v9, p5

    add-float v13, v10, v11

    invoke-virtual {v0, v9, v10, v12, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2518
    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const/high16 v0, 0x41b80000    # 23.0f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v3, v1, v0

    const v5, 0x329d9d9d

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p6

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFI)V

    .line 2519
    const v0, 0x4215999a    # 37.4f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    .line 2520
    iget v0, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->textH:F

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_3b

    iget v0, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->textH:F

    goto :goto_3c

    :cond_3b
    move v0, v11

    .line 2521
    :goto_3c
    invoke-static {v0, v11}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sub-float/2addr v2, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v2, v10

    const/high16 v3, 0x3f000000    # 0.5f

    iget v4, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    add-float/2addr v2, v4

    .line 2522
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v14

    .line 2523
    invoke-virtual {v7, v9, v10, v12, v13}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 2524
    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_87

    .line 2525
    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v4, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v5, 0x41623d71    # 14.14f

    mul-float/2addr v4, v5

    add-float/2addr v4, v9

    iget v13, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v13, v5

    add-float v5, v9, v13

    add-float/2addr v5, v1

    add-float/2addr v1, v2

    invoke-virtual {v3, v4, v2, v5, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2526
    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float v2, v2, p6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2527
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v7, v1, v4, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2528
    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2530
    :cond_87
    const v1, 0x4277999a    # 61.9f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float v1, v9, v2

    .line 2531
    const/high16 v2, 0x41ec0000    # 29.5f

    iget v3, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float v2, v10, v3

    .line 2532
    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-static/range {p6 .. p6}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 2533
    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->titleShown:Ljava/lang/String;

    if-eqz v3, :cond_a6

    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->titleShown:Ljava/lang/String;

    goto :goto_a8

    :cond_a6
    const-string v3, ""

    :goto_a8
    iget-object v4, v6, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-virtual {v7, v3, v1, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2534
    iget-wide v3, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->when:J

    invoke-direct {v6, v3, v4}, Ldev/flexy/controlcenter/NotifCenter;->when(J)Ljava/lang/String;

    move-result-object v3

    .line 2535
    iget-object v4, v6, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    const v5, 0x3f19999a    # 0.6f

    mul-float v5, v5, p6

    invoke-static {v5}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 2536
    iget-object v4, v6, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    iget-object v13, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const/4 v15, 0x0

    invoke-virtual {v4, v3, v15, v5, v13}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2537
    const v4, 0x41766666    # 15.4f

    iget v5, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    sub-float/2addr v12, v5

    iget-object v4, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    sub-float/2addr v12, v4

    iget-object v4, v6, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v7, v3, v12, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2538
    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    if-eqz v2, :cond_10b

    .line 2539
    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    invoke-static/range {p6 .. p6}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 2540
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 2541
    const v3, 0x423a999a    # 46.65f

    iget v4, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    add-float v3, v10, v4

    iget-object v4, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    invoke-virtual {v4, v15}, Landroid/text/StaticLayout;->getLineBaseline(I)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v3, v4

    invoke-virtual {v7, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 2542
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    invoke-virtual {v1, v7}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 2543
    invoke-virtual {v7, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2545
    :cond_10b
    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v1, v0

    cmpl-float v1, v11, v1

    if-lez v1, :cond_139

    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_139

    .line 2546
    sub-float/2addr v11, v0

    const/high16 v1, 0x42300000    # 44.0f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    div-float/2addr v11, v2

    invoke-static {v11}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v1

    .line 2547
    add-float v4, v10, v0

    mul-float v0, p6, v1

    mul-float v10, v0, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v5, p5

    move v6, v10

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawActs(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V

    .line 2549
    :cond_139
    invoke-virtual {v7, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2550
    return-void
.end method

.method private drawDim(Landroid/graphics/Canvas;F)V
    .registers 12

    .line 1506
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dimShader:Landroid/graphics/LinearGradient;

    if-eqz v0, :cond_a

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dimFor:I

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    if-eq v0, v1, :cond_36

    .line 1507
    :cond_a
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->DIM_BY:[F

    array-length v0, v0

    new-array v6, v0, [I

    .line 1508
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

    .line 1509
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

    .line 1511
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dimFor:I

    .line 1513
    :cond_36
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dimAt:Landroid/graphics/Matrix;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    neg-int v1, v1

    int-to-float v1, v1

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 1514
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dimShader:Landroid/graphics/LinearGradient;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->dimAt:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 1515
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->dimShader:Landroid/graphics/LinearGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1516
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1517
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1518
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

    .line 1519
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1520
    return-void
.end method

.method private drawEmpty(Landroid/graphics/Canvas;FF)V
    .registers 7

    .line 2394
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr p3, v1

    invoke-static {p3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/text/TextPaint;->setColor(I)V

    .line 2395
    const-string p3, "\u041d\u0435\u0442 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0439"

    const-string v0, "No Notifications"

    invoke-static {p3, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 2396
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

    .line 2397
    return-void
.end method

.method private drawFold(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V
    .registers 15

    .line 2573
    iget-object v0, p2, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    .line 2574
    iget-object v1, p2, Ldev/flexy/controlcenter/NotifCenter$Row;->foldTitle:Ljava/lang/String;

    if-eqz v1, :cond_b

    iget-object v1, p2, Ldev/flexy/controlcenter/NotifCenter$Row;->foldTitle:Ljava/lang/String;

    goto :goto_13

    :cond_b
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->labels:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 2575
    :goto_13
    if-nez v1, :cond_21

    .line 2576
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2577
    if-nez v1, :cond_1c

    move-object v1, v0

    .line 2578
    :cond_1c
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->labels:Ljava/util/Map;

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2580
    :cond_21
    const/high16 v0, 0x41d00000    # 26.0f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    .line 2581
    iget p2, p2, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    sub-float/2addr p2, v2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    add-float/2addr p3, p2

    div-float v8, v2, v0

    add-float/2addr p3, v8

    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr p2, v0

    sub-float/2addr p3, p2

    .line 2582
    const-string p2, "\u0421\u0432\u0435\u0440\u043d\u0443\u0442\u044c"

    const-string v0, "Show less"

    invoke-static {p2, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 2583
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const/4 v9, 0x0

    invoke-virtual {v0, p2, v9, v2, v3}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2584
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x41e00000    # 28.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float/2addr v0, v3

    .line 2585
    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->right:F

    .line 2586
    sub-float v0, v6, v0

    .line 2587
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2588
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v3, 0x3e3851ec    # 0.18f

    mul-float/2addr v3, p4

    invoke-static {v3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2589
    sub-float v5, p3, v8

    add-float v7, p3, v8

    move-object v3, p0

    move v4, v0

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v2

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2590
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-static {p4}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 2591
    const/high16 v2, 0x41600000    # 14.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float/2addr v3, v0

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    sub-float/2addr v3, v2

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v2

    sub-float v2, p3, v2

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {p1, p2, v3, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2592
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    sub-float/2addr v0, v2

    const/high16 v2, 0x41800000    # 16.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    sub-float/2addr v0, v3

    invoke-static {v1, p2, v0}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object p2

    .line 2593
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-static {p4}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result p4

    invoke-virtual {v0, p4}, Landroid/text/TextPaint;->setColor(I)V

    .line 2594
    iget-object p4, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p4, p2, v9, v0, v1}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2595
    iget p4, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const/high16 v0, 0x40c00000    # 6.0f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float/2addr p4, v1

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    sub-float/2addr p4, v0

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    sub-float/2addr p3, v0

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-virtual {p1, p2, p4, p3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2596
    return-void
.end method

.method private drawHeader(Landroid/graphics/Canvas;F)V
    .registers 15

    .line 2258
    const v0, 0x44898000    # 1100.0f

    cmpl-float v0, p2, v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-ltz v0, :cond_b

    move v2, v1

    goto :goto_16

    :cond_b
    const v2, 0x3f7ae148    # 0.98f

    const v3, 0x41466666    # 12.4f

    invoke-static {p2, v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->spring(FFF)F

    move-result v2

    add-float/2addr v2, v1

    .line 2259
    :goto_16
    const v3, 0x420c3d71    # 35.06f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    .line 2260
    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v5, 0x41806666    # 16.05f

    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v5

    add-float/2addr v3, v6

    .line 2261
    const/high16 v5, 0x42bc0000    # 94.0f

    invoke-direct {p0, v5}, Ldev/flexy/controlcenter/NotifCenter;->sy(F)F

    move-result v5

    .line 2265
    iget-boolean v6, p0, Ldev/flexy/controlcenter/NotifCenter;->clockFound:Z

    const/high16 v7, 0x40000000    # 2.0f

    if-eqz v6, :cond_38

    .line 2266
    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->clockSize:F

    .line 2267
    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->clockInkLeft:F

    .line 2268
    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->clockBase:F

    goto :goto_63

    .line 2270
    :cond_38
    const v6, 0x4174cccd    # 15.3f

    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v8

    .line 2271
    const/high16 v8, 0x41880000    # 17.0f

    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v9, v8

    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    int-to-float v8, v8

    sub-float v8, v9, v8

    .line 2272
    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    const/4 v10, 0x0

    cmpl-float v9, v9, v10

    if-lez v9, :cond_53

    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    div-float/2addr v9, v7

    goto :goto_58

    :cond_53
    const/high16 v9, 0x41700000    # 15.0f

    iget v10, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v9, v10

    :goto_58
    const v10, 0x40accccd    # 5.4f

    iget v11, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v11, v10

    add-float/2addr v9, v11

    iget v10, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    int-to-float v10, v10

    sub-float/2addr v9, v10

    .line 2274
    :goto_63
    sub-float v10, v4, v6

    mul-float/2addr v10, v2

    add-float/2addr v6, v10

    .line 2275
    div-float v10, v6, v4

    .line 2276
    sub-float v11, v3, v8

    mul-float/2addr v11, v2

    add-float/2addr v8, v11

    .line 2277
    sub-float/2addr v5, v9

    mul-float/2addr v5, v2

    add-float/2addr v9, v5

    .line 2278
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2279
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    const/high16 v5, 0x42480000    # 50.0f

    div-float v5, p2, v5

    invoke-static {v5}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v5

    invoke-static {v5}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 2280
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->timeInkL:F

    mul-float/2addr v5, v10

    sub-float/2addr v8, v5

    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v8, v9, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2281
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2282
    const/high16 v2, 0x43070000    # 135.0f

    cmpg-float v4, p2, v2

    if-gtz v4, :cond_9d

    return-void

    .line 2283
    :cond_9d
    if-ltz v0, :cond_a0

    goto :goto_ac

    :cond_a0
    sub-float/2addr p2, v2

    neg-float p2, p2

    const/high16 v0, 0x41e00000    # 28.0f

    div-float/2addr p2, v0

    float-to-double v4, p2

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    double-to-float p2, v4

    sub-float/2addr v1, p2

    :goto_ac
    const p2, 0x3f666666    # 0.9f

    mul-float/2addr v1, p2

    .line 2284
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeInkW:F

    add-float/2addr v3, p2

    const/high16 p2, 0x41ae0000    # 21.75f

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, p2

    add-float/2addr v3, v0

    .line 2285
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeDigits:F

    mul-float/2addr p2, v10

    div-float/2addr p2, v7

    sub-float/2addr v9, p2

    .line 2286
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 2287
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result p2

    .line 2288
    const v0, 0x3f7fbe77    # 0.999f

    cmpg-float v0, v10, v0

    if-gez v0, :cond_d9

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateInkW:F

    div-float/2addr v0, v7

    add-float/2addr v0, v3

    invoke-virtual {p1, v10, v10, v0, v9}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 2289
    :cond_d9
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateInkL:F

    sub-float/2addr v3, v1

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateDigits:F

    div-float/2addr v1, v7

    add-float/2addr v9, v1

    const v1, 0x3e99999a    # 0.3f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float/2addr v9, v2

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, v3, v9, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2290
    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2291
    return-void
.end method

.method private drawMedia(Landroid/graphics/Canvas;FFJ)V
    .registers 37

    .line 2640
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move/from16 v8, p2

    move/from16 v12, p3

    move-wide/from16 v13, p4

    iget v9, v10, Ldev/flexy/controlcenter/NotifCenter;->left:F

    .line 2641
    iget v15, v10, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    .line 2642
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    add-float v7, v9, v15

    const v1, 0x431cfae1    # 156.98f

    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float v1, v8, v2

    invoke-virtual {v0, v9, v8, v7, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2643
    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const/high16 v0, 0x41c00000    # 24.0f

    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v3, v1, v0

    const v5, 0x30d2d2d2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFI)V

    .line 2644
    invoke-static {}, Ldev/flexy/controlcenter/Media;->art()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 2645
    const v1, 0x426b3333    # 58.8f

    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    .line 2646
    iget-object v1, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v3, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v4, 0x414deb85    # 12.87f

    mul-float/2addr v3, v4

    add-float/2addr v3, v9

    iget v5, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v6, 0x414e147b    # 12.88f

    mul-float/2addr v5, v6

    add-float/2addr v5, v8

    iget v6, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v4

    add-float/2addr v6, v9

    add-float/2addr v6, v2

    iget v4, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v16, 0x414e147b    # 12.88f

    mul-float v4, v4, v16

    add-float/2addr v4, v8

    add-float/2addr v4, v2

    invoke-virtual {v1, v3, v5, v6, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2647
    const/high16 v16, 0x41d00000    # 26.0f

    const v1, 0x4119999a    # 9.6f

    const/high16 v17, 0x40000000    # 2.0f

    if-eqz v0, :cond_fd

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_fd

    .line 2648
    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->artFor:Landroid/graphics/Bitmap;

    if-ne v0, v3, :cond_73

    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->artShader:Landroid/graphics/BitmapShader;

    if-nez v3, :cond_80

    .line 2649
    :cond_73
    iput-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->artFor:Landroid/graphics/Bitmap;

    .line 2650
    new-instance v3, Landroid/graphics/BitmapShader;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, v0, v4, v5}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->artShader:Landroid/graphics/BitmapShader;

    .line 2652
    :cond_80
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

    .line 2653
    iget-object v4, v10, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v3, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 2654
    iget-object v4, v10, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    iget-object v5, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v3

    sub-float v6, v2, v6

    div-float v6, v6, v17

    add-float/2addr v5, v6

    iget-object v6, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    .line 2655
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v3

    sub-float/2addr v2, v0

    div-float v2, v2, v17

    add-float/2addr v6, v2

    .line 2654
    invoke-virtual {v4, v5, v6}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 2656
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->artShader:Landroid/graphics/BitmapShader;

    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v2}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 2657
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter;->artShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2658
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-static {v12, v2, v2, v2}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2659
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v3, v0, Landroid/graphics/RectF;->top:F

    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v4, v0, Landroid/graphics/RectF;->right:F

    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v5, v0, Landroid/graphics/RectF;->bottom:F

    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v6, v0, v1

    move-object/from16 v0, p0

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, v10, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v11, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2660
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2661
    goto :goto_159

    .line 2647
    :cond_fd
    const/4 v2, 0x0

    .line 2662
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2663
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v2, 0x3e3851ec    # 0.18f

    mul-float/2addr v2, v12

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2664
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v3, v0, Landroid/graphics/RectF;->top:F

    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v4, v0, Landroid/graphics/RectF;->right:F

    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v5, v0, Landroid/graphics/RectF;->bottom:F

    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v6, v0, v1

    move-object/from16 v0, p0

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, v10, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v11, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2665
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const/high16 v0, 0x41b00000    # 22.0f

    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v1, v0

    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v0, v16

    const v0, 0x3f333333    # 0.7f

    mul-float/2addr v0, v12

    .line 2666
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v6

    .line 2665
    const-string v1, "music.note"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 2668
    :goto_159
    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v1, 0x42a10f5c    # 80.53f

    mul-float/2addr v0, v1

    add-float/2addr v0, v9

    .line 2669
    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v1, v15, v2

    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v5, 0x42480000    # 50.0f

    mul-float/2addr v2, v5

    sub-float/2addr v1, v2

    .line 2670
    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    invoke-static/range {p3 .. p3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 2671
    invoke-static {}, Ldev/flexy/controlcenter/Media;->title()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    invoke-static {v2, v3, v1}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object v2

    .line 2672
    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v6, v10, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    move/from16 v18, v15

    const/4 v15, 0x0

    invoke-virtual {v3, v2, v15, v4, v6}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2673
    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    sub-float v3, v0, v3

    const v4, 0x421651ec    # 37.58f

    iget v6, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v4

    add-float v4, v8, v6

    iget-object v6, v10, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    invoke-virtual {v11, v2, v3, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2674
    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    const v19, 0x3f1eb852    # 0.62f

    mul-float v3, v12, v19

    invoke-static {v3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 2675
    invoke-static {}, Ldev/flexy/controlcenter/Media;->artist()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    invoke-static {v2, v3, v1}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object v1

    .line 2676
    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, v10, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2, v1, v15, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2677
    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    sub-float/2addr v0, v2

    const v2, 0x426beb85    # 58.98f

    iget v3, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float v2, v8, v3

    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    invoke-virtual {v11, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2678
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result v0

    if-eqz v0, :cond_1f9

    const v0, 0x41c5851f    # 24.69f

    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    sub-float v2, v7, v1

    const v0, 0x41d5eb85    # 26.74f

    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float v3, v8, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p3

    move v15, v5

    move-wide/from16 v5, p4

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->wave(Landroid/graphics/Canvas;FFFJ)V

    goto :goto_1fa

    :cond_1f9
    move v15, v5

    .line 2680
    :goto_1fa
    iget-wide v0, v10, Ldev/flexy/controlcenter/NotifCenter;->lookAt:J

    const-wide/16 v20, 0x0

    cmp-long v0, v0, v20

    const/4 v1, 0x0

    if-nez v0, :cond_205

    move v0, v1

    goto :goto_20e

    :cond_205
    iget-wide v2, v10, Ldev/flexy/controlcenter/NotifCenter;->lookAt:J

    sub-long v2, v13, v2

    long-to-float v0, v2

    invoke-static {v15, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 2681
    :goto_20e
    iput-wide v13, v10, Ldev/flexy/controlcenter/NotifCenter;->lookAt:J

    .line 2682
    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->pressBack:F

    iget v3, v10, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    const/4 v4, -0x1

    const/high16 v5, 0x3f800000    # 1.0f

    if-ne v3, v4, :cond_21b

    move v3, v5

    goto :goto_21c

    :cond_21b
    move v3, v1

    :goto_21c
    iget v6, v10, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    const/high16 v15, 0x42340000    # 45.0f

    const/high16 v22, 0x430c0000    # 140.0f

    if-ne v6, v4, :cond_226

    move v4, v15

    goto :goto_228

    :cond_226
    move/from16 v4, v22

    :goto_228
    invoke-static {v2, v3, v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->approach(FFFF)F

    move-result v2

    iput v2, v10, Ldev/flexy/controlcenter/NotifCenter;->pressBack:F

    .line 2683
    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->pressFwd:F

    iget v3, v10, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_237

    move v3, v5

    goto :goto_238

    :cond_237
    move v3, v1

    :goto_238
    iget v6, v10, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    if-ne v6, v4, :cond_23d

    goto :goto_23f

    :cond_23d
    move/from16 v15, v22

    :goto_23f
    invoke-static {v2, v3, v0, v15}, Ldev/flexy/controlcenter/NotifCenter;->approach(FFFF)F

    move-result v2

    iput v2, v10, Ldev/flexy/controlcenter/NotifCenter;->pressFwd:F

    .line 2684
    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->scanLook:F

    iget-boolean v3, v10, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-eqz v3, :cond_24d

    move v3, v5

    goto :goto_24e

    :cond_24d
    move v3, v1

    :goto_24e
    iget-boolean v4, v10, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-eqz v4, :cond_255

    const/high16 v4, 0x42b40000    # 90.0f

    goto :goto_257

    :cond_255
    const/high16 v4, 0x435c0000    # 220.0f

    :goto_257
    invoke-static {v2, v3, v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->approach(FFFF)F

    move-result v0

    iput v0, v10, Ldev/flexy/controlcenter/NotifCenter;->scanLook:F

    .line 2685
    iget-boolean v0, v10, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-nez v0, :cond_285

    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->pressBack:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_26d

    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->pressBack:F

    cmpg-float v0, v0, v5

    if-ltz v0, :cond_285

    :cond_26d
    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->pressFwd:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_279

    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->pressFwd:F

    cmpg-float v0, v0, v5

    if-ltz v0, :cond_285

    :cond_279
    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->scanLook:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_288

    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->scanLook:F

    cmpg-float v0, v0, v5

    if-gez v0, :cond_288

    .line 2687
    :cond_285
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    .line 2689
    :cond_288
    invoke-static {}, Ldev/flexy/controlcenter/Media;->duration()J

    move-result-wide v3

    .line 2690
    invoke-direct {v10, v3, v4}, Ldev/flexy/controlcenter/NotifCenter;->shownPos(J)J

    move-result-wide v1

    .line 2691
    const v0, 0x425847ae    # 54.07f

    iget v6, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v0

    add-float v15, v9, v6

    .line 2692
    const v0, 0x4257147b    # 53.77f

    iget v6, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v0

    sub-float v22, v7, v6

    .line 2693
    const v0, 0x42ad6666    # 86.7f

    iget v6, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v0

    add-float v23, v8, v6

    .line 2695
    const/high16 v0, 0x40e00000    # 7.0f

    iget v6, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v0

    const v0, 0x3ee66666    # 0.45f

    move-wide/from16 v24, v1

    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter;->scanLook:F

    mul-float/2addr v1, v0

    add-float/2addr v1, v5

    mul-float v26, v6, v1

    .line 2696
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v1, 0x3d8f5c29    # 0.07f

    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->scanLook:F

    mul-float/2addr v2, v1

    const/high16 v1, 0x3e800000    # 0.25f

    add-float/2addr v2, v1

    mul-float/2addr v2, v12

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2697
    div-float v27, v26, v17

    sub-float v28, v23, v27

    add-float v29, v23, v27

    iget-object v6, v10, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move-wide/from16 v13, v24

    move v1, v15

    move/from16 v2, v28

    move-wide v4, v3

    move/from16 v3, v22

    move/from16 v24, v9

    move-wide v8, v4

    move/from16 v4, v29

    move/from16 v5, v27

    move-object/from16 v25, v6

    move/from16 v6, v27

    move/from16 v30, v7

    move-object/from16 v7, v25

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 2698
    cmp-long v20, v8, v20

    if-lez v20, :cond_334

    .line 2699
    sub-float v0, v22, v15

    long-to-float v1, v13

    mul-float/2addr v0, v1

    long-to-float v1, v8

    div-float/2addr v0, v1

    add-float/2addr v0, v15

    .line 2700
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v7

    .line 2701
    sub-float v1, v23, v26

    add-float v2, v23, v26

    invoke-virtual {v11, v15, v1, v0, v2}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 2702
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v1, 0x3e19999a    # 0.15f

    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->scanLook:F

    mul-float/2addr v2, v1

    const v1, 0x3f59999a    # 0.85f

    add-float/2addr v2, v1

    mul-float/2addr v2, v12

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2703
    iget-object v6, v10, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v15

    move/from16 v2, v28

    move/from16 v3, v22

    move/from16 v4, v29

    move/from16 v5, v27

    move-object v15, v6

    move/from16 v6, v27

    move-wide/from16 v21, v8

    move v8, v7

    move-object v7, v15

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 2704
    invoke-virtual {v11, v8}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_336

    .line 2698
    :cond_334
    move-wide/from16 v21, v8

    .line 2706
    :goto_336
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    const v1, 0x3e99999a    # 0.3f

    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->scanLook:F

    mul-float/2addr v2, v1

    add-float v2, v2, v19

    mul-float/2addr v2, v12

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 2707
    const-string v0, "--:--"

    if-lez v20, :cond_351

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->clock(J)Ljava/lang/String;

    move-result-object v1

    goto :goto_352

    :cond_351
    move-object v1, v0

    .line 2708
    :goto_352
    if-lez v20, :cond_36d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "-"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sub-long v3, v21, v13

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/NotifCenter;->clock(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2709
    :cond_36d
    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    const/16 v3, 0xa

    iget-object v4, v10, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const-string v5, "0123456789"

    const/4 v6, 0x0

    invoke-virtual {v2, v5, v6, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2710
    const v2, 0x42ac6666    # 86.2f

    iget v3, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float v2, p2, v3

    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    div-float v3, v3, v17

    sub-float/2addr v2, v3

    .line 2711
    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v5, v10, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const/4 v6, 0x0

    invoke-virtual {v3, v1, v6, v4, v5}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2712
    const v3, 0x4192b852    # 18.34f

    iget v4, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    add-float v9, v24, v4

    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    sub-float/2addr v9, v3

    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    invoke-virtual {v11, v1, v9, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2713
    iget-object v1, v10, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, v10, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const/4 v5, 0x0

    invoke-virtual {v1, v0, v5, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2714
    const v1, 0x41806666    # 16.05f

    iget v3, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v1

    sub-float v7, v30, v3

    iget-object v1, v10, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    sub-float/2addr v7, v1

    iget-object v1, v10, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    invoke-virtual {v11, v0, v7, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2715
    const v0, 0x42fd6666    # 126.7f

    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float v13, p2, v1

    .line 2716
    div-float v15, v18, v17

    add-float v14, v24, v15

    .line 2717
    invoke-static/range {p3 .. p3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v15

    .line 2718
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->liked()Z

    move-result v6

    .line 2719
    const v0, 0x41e95c29    # 29.17f

    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float v2, v24, v1

    const v0, 0x41333333    # 11.2f

    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v1, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v13

    move v5, v15

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->heart(Landroid/graphics/Canvas;FFFIZ)V

    .line 2720
    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v17, 0x42933333    # 73.6f

    mul-float v0, v0, v17

    sub-float v3, v14, v0

    iget v5, v10, Ldev/flexy/controlcenter/NotifCenter;->pressBack:F

    const/4 v6, -0x1

    const-string v2, "backward"

    move-object/from16 v0, p0

    move v4, v13

    move/from16 v7, p3

    move-wide/from16 v8, p4

    invoke-direct/range {v0 .. v9}, Ldev/flexy/controlcenter/NotifCenter;->skipButton(Landroid/graphics/Canvas;Ljava/lang/String;FFFIFJ)V

    .line 2721
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result v0

    const v1, 0x41f0cccd    # 30.1f

    if-eqz v0, :cond_42a

    .line 2722
    const v0, 0x41b26666    # 22.3f

    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v2, v0

    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v0, v1

    const-string v1, "pause"

    move-object/from16 v0, p1

    move v2, v14

    move v3, v13

    move v6, v15

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    goto :goto_43c

    .line 2724
    :cond_42a
    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v0, v16

    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v0, v1

    const-string v1, "play"

    move-object/from16 v0, p1

    move v2, v14

    move v3, v13

    move v6, v15

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 2726
    :goto_43c
    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v0, v0, v17

    add-float v3, v14, v0

    iget v5, v10, Ldev/flexy/controlcenter/NotifCenter;->pressFwd:F

    const/4 v6, 0x1

    const-string v2, "forward"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v13

    move/from16 v7, p3

    move-wide/from16 v8, p4

    invoke-direct/range {v0 .. v9}, Ldev/flexy/controlcenter/NotifCenter;->skipButton(Landroid/graphics/Canvas;Ljava/lang/String;FFFIFJ)V

    .line 2727
    const v0, 0x41c95c29    # 25.17f

    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    sub-float v2, v30, v1

    const/high16 v0, 0x41a80000    # 21.0f

    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v1, v0

    const v0, 0x41a4cccd    # 20.6f

    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v1, v0

    const-string v1, "airplay.audio"

    move-object/from16 v0, p1

    move v3, v13

    move v6, v15

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 2729
    return-void
.end method

.method private drawSeg(Landroid/graphics/Canvas;FF)V
    .registers 20

    .line 2359
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v8, p3

    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v1, 0x3e2e147b    # 0.17f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float v9, v0, v2

    .line 2360
    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v1, 0x423eae14    # 47.67f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v10, v0, v2

    .line 2361
    const v0, 0x41fa6666    # 31.3f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v11, v1, v0

    .line 2363
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2364
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v1, 0x3e8a3d71    # 0.27f

    mul-float/2addr v1, v8

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2365
    add-float v4, p2, v11

    const/high16 v12, 0x40000000    # 2.0f

    div-float v13, v11, v12

    move-object/from16 v0, p0

    move v1, v9

    move/from16 v2, p2

    move v3, v10

    move v5, v13

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2366
    sub-float/2addr v10, v9

    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v1, 0x40866666    # 4.2f

    mul-float/2addr v0, v1

    sub-float v0, v10, v0

    div-float/2addr v0, v12

    const v2, 0x3ff33333    # 1.9f

    iget v3, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    sub-float v14, v0, v3

    .line 2367
    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v1

    sub-float/2addr v10, v0

    sub-float/2addr v10, v14

    .line 2368
    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v15, 0x40066666    # 2.1f

    mul-float/2addr v0, v15

    add-float/2addr v0, v9

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    mul-float/2addr v1, v10

    add-float/2addr v1, v0

    .line 2369
    const v0, 0x40933333    # 4.6f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    sub-float/2addr v11, v2

    .line 2370
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v2, 0x3f7851ec    # 0.97f

    mul-float/2addr v2, v8

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2371
    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v2, 0x40133333    # 2.3f

    mul-float/2addr v0, v2

    add-float v3, p2, v0

    add-float v4, v1, v14

    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v2

    add-float v0, p2, v0

    add-float v5, v0, v11

    div-float/2addr v11, v12

    move-object/from16 v0, p0

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v11

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2372
    const-string v0, "\u041f\u0440\u0438\u043e\u0440\u0438\u0442\u0435\u0442"

    const-string v1, "Priority"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u041d\u0435\u0434\u0430\u0432\u043d\u0438\u0435"

    const-string v2, "Recent"

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 2373
    const/4 v11, 0x0

    move v1, v11

    :goto_b7
    const/4 v2, 0x2

    if-ge v1, v2, :cond_10d

    .line 2374
    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    int-to-float v3, v1

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sub-float/2addr v4, v2

    .line 2375
    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    const v5, 0x3e3851ec    # 0.18f

    mul-float/2addr v4, v5

    const v5, 0x3f51eb85    # 0.82f

    add-float/2addr v4, v5

    mul-float/2addr v4, v8

    invoke-static {v4, v11, v11, v11}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 2376
    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v15

    add-float/2addr v2, v9

    mul-float/2addr v3, v10

    add-float/2addr v2, v3

    div-float v3, v14, v12

    add-float/2addr v2, v3

    .line 2377
    aget-object v3, v0, v1

    iget-object v4, v6, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    const/high16 v5, 0x41400000    # 12.0f

    iget v15, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v15, v5

    sub-float v5, v14, v15

    invoke-static {v3, v4, v5}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object v3

    .line 2378
    iget-object v4, v6, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    div-float/2addr v4, v12

    sub-float/2addr v2, v4

    const/high16 v4, 0x41a60000    # 20.75f

    iget v5, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    add-float v4, p2, v5

    iget-object v5, v6, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    invoke-virtual {v7, v3, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2373
    add-int/lit8 v1, v1, 0x1

    const v15, 0x40066666    # 2.1f

    goto :goto_b7

    .line 2380
    :cond_10d
    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v1, 0x418af5c3    # 17.37f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v9, v0, v2

    .line 2381
    add-float v10, p2, v13

    .line 2382
    const/high16 v0, 0x41880000    # 17.0f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v3, v1, v0

    .line 2383
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    sub-float v1, v9, v3

    sub-float v2, v10, v3

    add-float v4, v9, v3

    add-float v5, v10, v3

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2384
    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFI)V

    .line 2385
    const v0, 0x3fb0a3d7    # 1.38f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    .line 2386
    const v0, 0x41373333    # 11.45f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    sub-float/2addr v2, v1

    div-float/2addr v2, v12

    .line 2387
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2388
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-static {v8, v11, v11, v11}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2389
    sub-float v8, v9, v2

    sub-float v11, v10, v2

    add-float/2addr v9, v2

    add-float/2addr v10, v2

    iget-object v5, v6, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v8

    move v2, v11

    move v3, v9

    move v4, v10

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 2390
    iget-object v5, v6, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    move v2, v10

    move v4, v11

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 2391
    return-void
.end method

.method private drawShot(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;FF)V
    .registers 15

    .line 1487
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

    .line 1488
    :cond_1f
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result p5

    .line 1489
    :goto_23
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    neg-int v0, v0

    int-to-float v0, v0

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1490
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

    .line 1491
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1492
    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v3, p6, v0

    const/high16 v4, 0x40000000    # 2.0f

    const/4 v5, 0x0

    if-gez v3, :cond_6d

    .line 1493
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, v5, v5, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1494
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    mul-float/2addr v1, p6

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1495
    cmpl-float p2, p6, v5

    if-lez p2, :cond_83

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, v5, v5, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_83

    .line 1497
    :cond_6d
    iget-object p4, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, v5, v5, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1498
    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    sub-float/2addr p6, v0

    mul-float/2addr p6, v1

    mul-float/2addr p6, v4

    invoke-static {p6}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1499
    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v5, v5, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1501
    :cond_83
    :goto_83
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1502
    invoke-virtual {p1, p5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1503
    return-void
.end method

.method private drawStack(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V
    .registers 6

    .line 2600
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->inStack:Z

    .line 2602
    const/4 v0, 0x0

    :try_start_4
    invoke-direct {p0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/NotifCenter;->drawStack0(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_b

    .line 2604
    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->inStack:Z

    .line 2605
    nop

    .line 2606
    return-void

    .line 2604
    :catchall_b
    move-exception p1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->inStack:Z

    .line 2605
    throw p1
.end method

.method private drawStack0(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V
    .registers 29

    .line 2609
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    iget-object v10, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 2610
    iget-object v0, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v11, 0x1

    sub-int/2addr v0, v11

    const/4 v1, 0x3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 2611
    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    invoke-direct {v7, v10}, Ldev/flexy/controlcenter/NotifCenter;->offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v2

    add-float v12, v1, v2

    .line 2612
    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    add-float v13, p3, v1

    .line 2613
    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/high16 v14, 0x40000000    # 2.0f

    div-float/2addr v2, v14

    add-float v15, v1, v2

    .line 2614
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-static/range {p3 .. p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2615
    move v6, v0

    :goto_36
    if-lt v6, v11, :cond_103

    .line 2616
    iget-object v0, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 2617
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->STACK_SCALE:[F

    add-int/lit8 v1, v6, -0x1

    aget v4, v0, v1

    .line 2618
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    aget v0, v0, v1

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v1

    add-float v3, v13, v0

    .line 2619
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    iget-object v1, v5, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    iget v2, v5, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sub-float v2, v3, v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2620
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->stackedScale:Ljava/util/Map;

    iget-object v1, v5, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2621
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 2622
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 2623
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

    .line 2624
    const/4 v6, 0x1

    :goto_95
    if-ge v6, v14, :cond_d8

    .line 2625
    iget-object v0, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 2626
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->STACK_SCALE:[F

    add-int/lit8 v2, v6, -0x1

    aget v1, v1, v2

    .line 2627
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    aget v2, v3, v2

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v3

    add-float v5, v13, v2

    .line 2628
    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    mul-float/2addr v2, v1

    .line 2629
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

    .line 2624
    add-int/lit8 v6, v18, 0x1

    goto :goto_95

    .line 2631
    :cond_d8
    const/high16 v16, 0x40000000    # 2.0f

    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v8, v0}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 2632
    move/from16 v1, v19

    move/from16 v0, v20

    invoke-virtual {v8, v0, v0, v15, v1}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 2633
    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    move-object/from16 v2, v21

    iget v0, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sub-float v4, v1, v0

    iget v5, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v6, p4

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V

    .line 2634
    invoke-virtual {v8, v11}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2615
    add-int/lit8 v6, v14, -0x1

    move/from16 v14, v16

    const/4 v11, 0x1

    goto/16 :goto_36

    .line 2636
    :cond_103
    iget v5, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v10

    move v3, v12

    move/from16 v4, p3

    move/from16 v6, p4

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V

    .line 2637
    return-void
.end method

.method private drawStatus(Landroid/graphics/Canvas;F)V
    .registers 22

    .line 2295
    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    const/4 v1, 0x0

    cmpg-float v2, v9, v1

    if-gtz v2, :cond_c

    return-void

    .line 2296
    :cond_c
    sget-object v10, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    .line 2297
    if-nez v10, :cond_11

    return-void

    .line 2298
    :cond_11
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    sub-int/2addr v2, v3

    int-to-float v11, v2

    .line 2299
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

    .line 2300
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2302
    const v1, 0x4220c28f    # 40.19f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v7, v11, v2

    .line 2303
    const v1, 0x41cf851f    # 25.94f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v2, v7, v2

    .line 2304
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v14, 0x4155999a    # 13.35f

    mul-float/2addr v1, v14

    .line 2305
    div-float v3, v1, v12

    sub-float v3, v13, v3

    .line 2306
    const v4, 0x4089999a    # 4.3f

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    .line 2307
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

    .line 2308
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v6, v9

    invoke-static {v6}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 2309
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    add-float v6, v3, v1

    invoke-virtual {v4, v2, v3, v7, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2310
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v8, v1, v5, v5, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2311
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 2312
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 2313
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    iget-object v14, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    sget-object v12, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v14, v5, v5, v12}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 2314
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v8, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 2315
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->charging:Z

    if-eqz v1, :cond_9b

    const v1, -0xcb38a7

    goto :goto_ab

    :cond_9b
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->powerSave:Z

    if-eqz v1, :cond_a2

    const/16 v1, -0x3400

    goto :goto_ab

    .line 2316
    :cond_a2
    const/16 v1, 0x14

    if-gt v15, v1, :cond_aa

    const v1, -0xc4d0

    goto :goto_ab

    :cond_aa
    const/4 v1, -0x1

    .line 2317
    :goto_ab
    iget-object v5, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-static {v1, v9}, Ldev/flexy/controlcenter/NotifCenter;->withAlpha(IF)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2318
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

    .line 2319
    invoke-virtual {v8, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2320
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

    .line 2321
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

    .line 2322
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr v2, v3

    iget v4, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v8, v1, v2, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2324
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->wifiConnected:Z

    const v14, 0x3e99999a    # 0.3f

    if-eqz v1, :cond_1a3

    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-nez v1, :cond_1a3

    .line 2325
    const v1, 0x42a69eb8    # 83.31f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v15, v11, v2

    .line 2326
    const v1, 0x4198a3d7    # 19.08f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v16, v2, v1

    .line 2327
    const v1, 0x4161c28f    # 14.11f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v17, v2, v1

    .line 2328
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

    .line 2329
    :goto_13e
    if-ge v6, v2, :cond_192

    .line 2330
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

    .line 2331
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v7

    .line 2332
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 2333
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

    .line 2335
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v8, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 2336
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

    .line 2337
    invoke-virtual {v8, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2338
    goto :goto_1a3

    .line 2339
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

    .line 2343
    :cond_1a3
    :goto_1a3
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-eqz v1, :cond_1c9

    .line 2344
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

    .line 2345
    :cond_1c9
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->hasSim:Z

    if-eqz v1, :cond_233

    .line 2346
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

    .line 2347
    new-array v4, v3, [F

    fill-array-data v4, :array_234

    .line 2348
    const v5, 0x40d5c28f    # 6.68f

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v5

    add-float/2addr v13, v6

    .line 2349
    nop

    :goto_1ec
    if-ge v2, v3, :cond_233

    .line 2350
    const v5, 0x40af0a3d    # 5.47f

    int-to-float v6, v2

    mul-float/2addr v6, v5

    const v5, 0x42f0a3d7    # 120.32f

    sub-float/2addr v5, v6

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v6

    sub-float v5, v11, v5

    .line 2351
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

    .line 2352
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

    .line 2353
    iget-object v5, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v7, 0x3f800000    # 1.0f

    mul-float/2addr v6, v7

    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v10, v7

    iget-object v12, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v8, v5, v6, v10, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2349
    add-int/lit8 v2, v2, 0x1

    goto :goto_1ec

    .line 2356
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

.method private static dump(Landroid/view/View;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 1119
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1120
    const/4 v1, 0x0

    invoke-static {p0, p1, v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->dump(Landroid/view/View;Ljava/util/List;ILjava/lang/StringBuilder;)V

    .line 1121
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1122
    nop

    .line 1123
    const/4 p1, 0x1

    :goto_f
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v1, v0, :cond_59

    .line 1124
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit16 v2, v1, 0xdac

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1125
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_30

    .line 1126
    const/16 v2, 0xa

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v2

    .line 1127
    if-le v2, v1, :cond_30

    add-int/lit8 v2, v2, 0x1

    move v0, v2

    .line 1129
    :cond_30
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "notification center: shade views "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_54
    .catchall {:try_start_0 .. :try_end_54} :catchall_5a

    .line 1130
    nop

    .line 1123
    add-int/lit8 p1, p1, 0x1

    move v1, v0

    goto :goto_f

    .line 1134
    :cond_59
    goto :goto_60

    .line 1132
    :catchall_5a
    move-exception p0

    .line 1133
    const-string p1, "notification center: dump"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1135
    :goto_60
    return-void
.end method

.method private static dump(Landroid/view/View;Ljava/util/List;ILjava/lang/StringBuilder;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;I",
            "Ljava/lang/StringBuilder;",
            ")V"
        }
    .end annotation

    .line 1138
    const/16 v0, 0xe

    if-gt p2, v0, :cond_135

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const v1, 0x9c40

    if-le v0, v1, :cond_f

    goto/16 :goto_135

    .line 1139
    :cond_f
    const/4 v0, 0x0

    move v1, v0

    :goto_11
    const/16 v2, 0x20

    if-ge v1, p2, :cond_1b

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 1140
    :cond_1b
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 1141
    const/16 v3, 0x2e

    invoke-virtual {v1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1142
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    const/4 v3, -0x1

    if-eq v1, v3, :cond_55

    .line 1144
    :try_start_39
    const-string v1, " #"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_4e
    .catchall {:try_start_39 .. :try_end_4e} :catchall_4f

    .line 1147
    goto :goto_55

    .line 1145
    :catchall_4f
    move-exception v1

    .line 1146
    const-string v1, " #?"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1149
    :cond_55
    :goto_55
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 1150
    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1151
    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v5, v1, v0

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v5, 0x2c

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v1, v1, v4

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1152
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x78

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1153
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-eqz v1, :cond_a0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-ne v1, v2, :cond_9b

    const-string v1, " gone"

    goto :goto_9d

    :cond_9b
    const-string v1, " invisible"

    :goto_9d
    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1154
    :cond_a0
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v1, v1, v3

    if-gez v1, :cond_be

    const-string v1, " a"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v3

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1155
    :cond_be
    invoke-virtual {p0}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 1156
    if-eqz v1, :cond_cf

    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_cf

    const-string v1, " clipped"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1157
    :cond_cf
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->isHidden(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_da

    const-string v1, " HIDDEN"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1158
    :cond_da
    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_102

    .line 1159
    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 1160
    if-eqz v1, :cond_102

    const-string v3, " \""

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/16 v6, 0x18

    if-le v5, v6, :cond_f9

    invoke-interface {v1, v0, v6}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    :cond_f9
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v3, 0x22

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1162
    :cond_102
    const/16 v1, 0xa

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1163
    invoke-interface {p1, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_134

    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->isHidden(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_134

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-ne v1, v2, :cond_11a

    goto :goto_134

    .line 1164
    :cond_11a
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_133

    .line 1165
    check-cast p0, Landroid/view/ViewGroup;

    .line 1166
    nop

    :goto_121
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_133

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    add-int/lit8 v2, p2, 0x1

    invoke-static {v1, p1, v2, p3}, Ldev/flexy/controlcenter/NotifCenter;->dump(Landroid/view/View;Ljava/util/List;ILjava/lang/StringBuilder;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_121

    .line 1168
    :cond_133
    return-void

    .line 1163
    :cond_134
    :goto_134
    return-void

    .line 1138
    :cond_135
    :goto_135
    return-void
.end method

.method private edges(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V
    .registers 15

    .line 2465
    nop

    .line 2466
    nop

    .line 2467
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2468
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v2, p4

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v3}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2469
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

    .line 2470
    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 2469
    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2471
    const v0, 0x3f19999a    # 0.6f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v0

    .line 2472
    sub-float/2addr p3, v3

    invoke-static {v2, p3}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 2473
    iget p3, p2, Landroid/graphics/RectF;->top:F

    add-float v6, p3, v3

    .line 2474
    iget p3, p2, Landroid/graphics/RectF;->bottom:F

    sub-float v8, p3, v3

    .line 2475
    sub-float p3, v8, v6

    invoke-direct {p0, p3, v9}, Ldev/flexy/controlcenter/NotifCenter;->litShader(FF)Landroid/graphics/LinearGradient;

    move-result-object p3

    .line 2476
    if-nez p3, :cond_56

    return-void

    .line 2477
    :cond_56
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v2, v6}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 2478
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {p3, v0}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 2479
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2480
    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    const v0, 0x3ed70a3d    # 0.42f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2481
    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    const/high16 v0, 0x437f0000    # 255.0f

    invoke-static {p4}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result p4

    mul-float/2addr p4, v0

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2482
    iget p3, p2, Landroid/graphics/RectF;->left:F

    add-float v5, p3, v3

    iget p2, p2, Landroid/graphics/RectF;->right:F

    sub-float v7, p2, v3

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object p2

    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2483
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2484
    return-void
.end method

.method private static ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;
    .registers 4

    .line 3039
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 3040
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

    .line 3206
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 3207
    :cond_9
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->stopSeek()V

    .line 3208
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->releaseSkip()V

    .line 3209
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 3210
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_1e

    .line 3211
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 3212
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    .line 3214
    :cond_1e
    return-void
.end method

.method private static face(IF)Landroid/graphics/Typeface;
    .registers 3

    .line 2051
    nop

    .line 2053
    :try_start_1
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Symbols;->text(IF)Landroid/graphics/Typeface;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    .line 2056
    goto :goto_8

    .line 2054
    :catchall_6
    move-exception p1

    const/4 p1, 0x0

    .line 2057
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

    .line 1179
    const/4 v0, 0x0

    if-eqz p1, :cond_29

    if-nez p0, :cond_6

    goto :goto_29

    .line 1180
    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v1, p1, :cond_d

    return-object p0

    .line 1181
    :cond_d
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_28

    .line 1182
    check-cast p0, Landroid/view/ViewGroup;

    .line 1183
    const/4 v1, 0x0

    :goto_14
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_28

    .line 1184
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1}, Ldev/flexy/controlcenter/NotifCenter;->find(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    .line 1185
    if-eqz v2, :cond_25

    return-object v2

    .line 1183
    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 1188
    :cond_28
    return-object v0

    .line 1179
    :cond_29
    :goto_29
    return-object v0
.end method

.method private findStatusClock()V
    .registers 10

    .line 1304
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clockFound:Z

    .line 1306
    :try_start_3
    const-string v1, "android.view.WindowManagerGlobal"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1307
    const-string v2, "getInstance"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1308
    const-string v3, "mRoots"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 1309
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1310
    new-instance v4, Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1311
    const-string v1, "clock"

    invoke-static {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->id(Landroid/view/View;Ljava/lang/String;)I

    move-result v1

    .line 1312
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getRootView()Landroid/view/View;

    move-result-object v2

    .line 1313
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3b
    :goto_3b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1314
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "getView"

    new-array v8, v0, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v0, [Ljava/lang/Object;

    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 1315
    instance-of v6, v5, Landroid/view/View;

    if-eqz v6, :cond_3b

    if-ne v5, v2, :cond_5e

    goto :goto_3b

    .line 1316
    :cond_5e
    check-cast v5, Landroid/view/View;

    .line 1317
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 1318
    instance-of v7, v6, Landroid/view/WindowManager$LayoutParams;

    if-eqz v7, :cond_3b

    check-cast v6, Landroid/view/WindowManager$LayoutParams;

    iget v6, v6, Landroid/view/WindowManager$LayoutParams;->type:I

    const/16 v7, 0x7d0

    if-eq v6, v7, :cond_71

    .line 1320
    goto :goto_3b

    .line 1322
    :cond_71
    invoke-static {v5, v1}, Ldev/flexy/controlcenter/NotifCenter;->find(Landroid/view/View;I)Landroid/view/View;

    move-result-object v5

    .line 1323
    instance-of v6, v5, Landroid/widget/TextView;

    if-eqz v6, :cond_3b

    invoke-virtual {v5}, Landroid/view/View;->isShown()Z

    move-result v6

    if-nez v6, :cond_80

    goto :goto_3b

    .line 1324
    :cond_80
    check-cast v5, Landroid/widget/TextView;

    .line 1325
    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    .line 1326
    if-eqz v6, :cond_3b

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_8f

    goto :goto_3b

    .line 1327
    :cond_8f
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 1328
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->getLocationOnScreen([I)V

    .line 1329
    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1330
    invoke-virtual {v5}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    iget-object v7, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v4, v2, v0, v6, v7}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1331
    invoke-virtual {v5}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v2

    .line 1332
    const/4 v4, 0x0

    if-eqz v2, :cond_b2

    invoke-virtual {v2, v0}, Landroid/text/Layout;->getLineLeft(I)F

    move-result v2

    goto :goto_b3

    :cond_b2
    move v2, v4

    .line 1333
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

    .line 1335
    aget v1, v1, v3

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    sub-int/2addr v1, v2

    invoke-virtual {v5}, Landroid/widget/TextView;->getBaseline()I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->clockBase:F

    .line 1336
    invoke-virtual {v5}, Landroid/widget/TextView;->getTextSize()F

    move-result v1

    invoke-virtual {v5}, Landroid/widget/TextView;->getScaleY()F

    move-result v2

    mul-float/2addr v1, v2

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->clockSize:F

    .line 1337
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->clockSize:F

    cmpl-float v1, v1, v4

    if-lez v1, :cond_e6

    move v0, v3

    :cond_e6
    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clockFound:Z
    :try_end_e8
    .catchall {:try_start_3 .. :try_end_e8} :catchall_ea

    .line 1338
    return-void

    .line 1342
    :cond_e9
    goto :goto_f0

    .line 1340
    :catchall_ea
    move-exception v0

    .line 1341
    const-string v1, "notification center: status bar clock"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1343
    :goto_f0
    return-void
.end method

.method private follow()V
    .registers 4

    .line 962
    nop

    .line 963
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v0, :cond_21

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_21

    .line 964
    nop

    .line 966
    const/high16 v0, 0x3f800000    # 1.0f

    :try_start_d
    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->sign()F

    move-result v1
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_12

    .line 969
    goto :goto_14

    .line 967
    :catchall_12
    move-exception v1

    .line 968
    move v1, v0

    .line 970
    :goto_14
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->ncShare()F

    move-result v2

    sub-float/2addr v2, v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v2, v0

    mul-float/2addr v2, v1

    goto :goto_22

    .line 972
    :cond_21
    const/4 v2, 0x0

    :goto_22
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getTranslationX()F

    move-result v0

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_2d

    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/NotifCenter;->setTranslationX(F)V

    .line 973
    :cond_2d
    return-void
.end method

.method private fonts()V
    .registers 6

    .line 2022
    invoke-static {}, Ldev/flexy/controlcenter/Symbols;->text()Landroid/graphics/Typeface;

    move-result-object v0

    .line 2023
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsFor:F

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    cmpl-float v1, v1, v2

    if-nez v1, :cond_11

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsTf:Landroid/graphics/Typeface;

    if-ne v1, v0, :cond_11

    return-void

    .line 2024
    :cond_11
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsFor:F

    .line 2025
    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsTf:Landroid/graphics/Typeface;

    .line 2026
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    const/16 v1, 0x24e

    const v2, 0x420c3d71    # 35.06f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2027
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2028
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    const v2, 0x41bae148    # 23.36f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2029
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2030
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    const/16 v2, 0x1fe

    const/high16 v3, 0x41500000    # 13.0f

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2031
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2032
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    const v2, 0x4164cccd    # 14.3f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2033
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2034
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    const/16 v3, 0x190

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2035
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v2

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2036
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2037
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v2

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2038
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    const/high16 v2, 0x41880000    # 17.0f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2039
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2040
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2041
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2042
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    const/high16 v1, 0x41480000    # 12.5f

    invoke-static {v3, v1}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2043
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2045
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 2046
    const v1, 0x418f3333    # 17.9f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    iget v1, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v1, v0

    sub-float/2addr v2, v1

    iput v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lineExtra:F

    .line 2047
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->textAt:J

    .line 2048
    return-void
.end method

.method private static freeText(Landroid/app/Notification$Action;)Z
    .registers 5

    .line 3625
    invoke-virtual {p0}, Landroid/app/Notification$Action;->getRemoteInputs()[Landroid/app/RemoteInput;

    move-result-object p0

    .line 3626
    const/4 v0, 0x0

    if-nez p0, :cond_8

    return v0

    .line 3627
    :cond_8
    array-length v1, p0

    move v2, v0

    :goto_a
    if-ge v2, v1, :cond_19

    aget-object v3, p0, v2

    invoke-virtual {v3}, Landroid/app/RemoteInput;->getAllowFreeFormInput()Z

    move-result v3

    if-eqz v3, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 3628
    :cond_19
    return v0
.end method

.method private glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFI)V
    .registers 13

    .line 2401
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2402
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    ushr-int/lit8 v1, p5, 0x18

    int-to-float v1, v1

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v1, v2

    mul-float/2addr v1, p4

    invoke-static {p5, v1}, Ldev/flexy/controlcenter/NotifCenter;->withAlpha(IF)I

    move-result p5

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 2403
    iget v2, p2, Landroid/graphics/RectF;->left:F

    iget v3, p2, Landroid/graphics/RectF;->top:F

    iget v4, p2, Landroid/graphics/RectF;->right:F

    iget v5, p2, Landroid/graphics/RectF;->bottom:F

    move-object v1, p0

    move v6, p3

    invoke-direct/range {v1 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object p5

    .line 2404
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p5, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2405
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v1

    const v2, 0x3f99999a    # 1.2f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3c

    invoke-direct {p0, p1, p5, p2, p4}, Ldev/flexy/controlcenter/NotifCenter;->glow(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/RectF;F)V

    .line 2406
    :cond_3c
    invoke-direct {p0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/NotifCenter;->edges(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V

    .line 2407
    return-void
.end method

.method private glow(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/RectF;F)V
    .registers 22

    .line 2415
    move-object/from16 v0, p0

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->height()F

    move-result v5

    .line 2416
    const/4 v9, 0x0

    cmpg-float v1, v5, v9

    if-gtz v1, :cond_c

    return-void

    .line 2417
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

    .line 2418
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->glows:Ljava/util/HashMap;

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/LinearGradient;

    .line 2419
    if-nez v1, :cond_c3

    .line 2420
    nop

    .line 2421
    const v1, 0x400ccccd    # 2.2f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    div-float/2addr v2, v5

    .line 2422
    const v1, 0x4059999a    # 3.4f

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v1

    div-float/2addr v3, v5

    .line 2423
    const/16 v1, 0xe

    new-array v7, v1, [F

    .line 2424
    new-array v6, v1, [I

    .line 2425
    const/4 v1, 0x0

    move v4, v1

    :goto_48
    const v8, 0x3ccccccd    # 0.025f

    const/high16 v12, 0x3f400000    # 0.75f

    const v13, 0x3efae148    # 0.49f

    const/4 v14, 0x6

    if-gt v4, v14, :cond_72

    .line 2426
    int-to-float v14, v4

    mul-float/2addr v14, v2

    mul-float/2addr v14, v12

    invoke-static {v13, v14}, Ljava/lang/Math;->min(FF)F

    move-result v12

    .line 2427
    aput v12, v7, v4

    .line 2428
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

    .line 2425
    add-int/lit8 v4, v4, 0x1

    goto :goto_48

    .line 2430
    :cond_72
    nop

    :goto_73
    if-gt v1, v14, :cond_ae

    .line 2431
    rsub-int/lit8 v2, v1, 0x6

    int-to-float v2, v2

    mul-float/2addr v2, v3

    mul-float/2addr v2, v12

    invoke-static {v13, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 2432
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

    .line 2433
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

    .line 2430
    const/high16 v12, 0x3f400000    # 0.75f

    const v13, 0x3efae148    # 0.49f

    const/4 v14, 0x6

    goto :goto_73

    .line 2435
    :cond_ae
    new-instance v12, Landroid/graphics/LinearGradient;

    const/4 v4, 0x0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, v12

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 2436
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->glows:Ljava/util/HashMap;

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v12

    .line 2438
    :cond_c3
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    move-object/from16 v3, p3

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {v2, v9, v3}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 2439
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 2440
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2441
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2442
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v2, 0x437f0000    # 255.0f

    invoke-static/range {p4 .. p4}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v3

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2443
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    invoke-virtual {v2, v3, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2444
    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2445
    return-void
.end method

.method private static group(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;Landroid/service/notification/NotificationListenerService$Ranking;)I
    .registers 8

    .line 1643
    iget-object v0, p1, Landroid/app/Notification;->category:Ljava/lang/String;

    .line 1644
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1645
    const-string v1, "call"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f7

    const-string v1, "missed_call"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f7

    .line 1646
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

    .line 1649
    :cond_36
    iget v1, p1, Landroid/app/Notification;->flags:I

    const/4 v2, 0x2

    and-int/2addr v1, v2

    if-eqz v1, :cond_68

    .line 1650
    const-string v1, "progress"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_67

    .line 1651
    const-string v1, "navigation"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    .line 1652
    const-string v1, "stopwatch"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    .line 1653
    const-string v1, "workout"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    iget-object v1, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 1654
    const-string v4, "android.progressMax"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-lez v1, :cond_68

    .line 1655
    :cond_67
    return v3

    .line 1657
    :cond_68
    const-string v1, "alarm"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f6

    const-string v1, "reminder"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f6

    .line 1658
    const-string v3, "event"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f6

    const-string v3, "calendar"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_f6

    .line 1659
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f6

    const-string v1, "clockpackage"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f6

    .line 1660
    const-string v1, "deskclock"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_9f

    goto :goto_f6

    .line 1663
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

    .line 1664
    invoke-virtual {p2}, Landroid/service/notification/NotificationListenerService$Ranking;->isConversation()Z

    move-result p2

    if-nez p2, :cond_f4

    :cond_b7
    iget-object p1, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 1665
    const-string p2, "android.messages"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_f4

    .line 1666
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

    .line 1667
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

    .line 1670
    :cond_f2
    const/4 p0, 0x4

    return p0

    .line 1668
    :cond_f4
    :goto_f4
    const/4 p0, 0x3

    return p0

    .line 1661
    :cond_f6
    :goto_f6
    return v2

    .line 1647
    :cond_f7
    :goto_f7
    const/4 p0, 0x1

    return p0
.end method

.method private static guard()V
    .registers 2

    .line 940
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 941
    if-eqz v0, :cond_15

    iget-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v1, :cond_15

    .line 942
    const/4 v1, 0x1

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->hideOneUi(Z)V

    .line 943
    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter;->follow()V

    .line 945
    :cond_15
    return-void
.end method

.method private hNow(Ldev/flexy/controlcenter/NotifCenter$Item;)F
    .registers 4

    .line 2016
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->inStack:Z

    if-eqz v0, :cond_7

    iget p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    return p1

    .line 2017
    :cond_7
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->grow:Ljava/util/Map;

    iget-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 2018
    if-eqz v0, :cond_17

    const/4 p1, 0x0

    aget p1, v0, p1

    goto :goto_19

    :cond_17
    iget p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    :goto_19
    return p1
.end method

.method private headerText(J)V
    .registers 8

    .line 2097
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

    .line 2098
    :cond_13
    iput-wide p1, p0, Ldev/flexy/controlcenter/NotifCenter;->textAt:J

    .line 2099
    new-instance p1, Ljava/util/Date;

    invoke-direct {p1}, Ljava/util/Date;-><init>()V

    .line 2100
    new-instance p2, Ljava/text/SimpleDateFormat;

    .line 2101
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

    .line 2102
    invoke-virtual {p2, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    .line 2103
    new-instance p2, Ljava/text/SimpleDateFormat;

    .line 2104
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-string v1, "MMMdEEE"

    invoke-static {v0, v1}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2105
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {p2, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {p2, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    .line 2106
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2, v0, v1}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2107
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeInkL:F

    .line 2108
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeInkW:F

    .line 2109
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const-string v0, "0123456789"

    const/16 v1, 0xa

    invoke-virtual {p1, v0, v2, v1, p2}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2110
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    neg-int p1, p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeDigits:F

    .line 2111
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p1, p2, v2, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2112
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateInkL:F

    .line 2113
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateInkW:F

    .line 2114
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p1, v0, v2, v1, p2}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2115
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    neg-int p1, p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateDigits:F

    .line 2116
    return-void
.end method

.method private heart(Landroid/graphics/Canvas;FFFIZ)V
    .registers 52

    .line 2901
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v9, p2

    move/from16 v10, p5

    const/high16 v2, 0x3fe00000    # 1.75f

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v11, v3, v2

    .line 2902
    if-eqz p6, :cond_13

    move/from16 v2, p4

    goto :goto_19

    :cond_13
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v11, v2

    sub-float v2, p4, v2

    .line 2903
    :goto_19
    const v3, 0x3f47ae14    # 0.78f

    mul-float/2addr v3, v2

    sub-float v3, p3, v3

    .line 2904
    const v4, 0x3f6b851f    # 0.92f

    mul-float/2addr v4, v2

    add-float v8, p3, v4

    .line 2905
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 2906
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    const v5, 0x3e6147ae    # 0.22f

    mul-float/2addr v5, v2

    add-float v12, v3, v5

    invoke-virtual {v4, v9, v12}, Landroid/graphics/Path;->moveTo(FF)V

    .line 2907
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

    .line 2909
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

    .line 2911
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

    .line 2913
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    add-float v5, v9, v20

    add-float v41, v9, v16

    add-float v43, v9, v15

    move-object/from16 v38, v2

    move/from16 v39, v5

    invoke-virtual/range {v38 .. v44}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 2915
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    add-float v26, v9, v14

    add-float v28, v9, v13

    add-float v30, v9, v24

    move-object/from16 v25, v2

    invoke-virtual/range {v25 .. v31}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 2917
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    add-float v3, v9, v22

    move/from16 v4, v23

    move/from16 v6, v21

    move v8, v12

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 2919
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 2920
    if-eqz p6, :cond_f6

    .line 2921
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2922
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 2923
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_10e

    .line 2925
    :cond_f6
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 2926
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2927
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 2928
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2930
    :goto_10e
    return-void
.end method

.method private static hideOneUi(Z)V
    .registers 9

    .line 996
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->host:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 997
    const-wide/16 v1, 0x0

    if-nez p0, :cond_5a

    .line 998
    sget-object p0, Ldev/flexy/controlcenter/NotifCenter;->hidden:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_12
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_4b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Hid;

    .line 999
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter$Hid;->v:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 1000
    if-nez v4, :cond_2a

    goto :goto_12

    .line 1001
    :cond_2a
    invoke-virtual {v4}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v5

    .line 1002
    if-eqz v5, :cond_39

    invoke-virtual {v5}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_39

    invoke-virtual {v4, v3}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 1003
    :cond_39
    invoke-virtual {v4}, Landroid/view/View;->getTranslationX()F

    move-result v3

    invoke-static {v4}, Ldev/flexy/controlcenter/NotifCenter;->away(Landroid/view/View;)F

    move-result v5

    cmpl-float v3, v3, v5

    if-nez v3, :cond_4a

    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$Hid;->tx:F

    invoke-virtual {v4, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 1004
    :cond_4a
    goto :goto_12

    .line 1005
    :cond_4b
    sget-object p0, Ldev/flexy/controlcenter/NotifCenter;->hidden:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    .line 1006
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    .line 1007
    sput-wide v1, Ldev/flexy/controlcenter/NotifCenter;->scannedAt:J

    .line 1008
    return-void

    .line 1010
    :cond_5a
    if-nez v0, :cond_5d

    return-void

    .line 1011
    :cond_5d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 1012
    sget-wide v5, Ldev/flexy/controlcenter/NotifCenter;->scannedAt:J

    cmp-long p0, v5, v1

    if-eqz p0, :cond_71

    sget-wide v1, Ldev/flexy/controlcenter/NotifCenter;->scannedAt:J

    sub-long v1, v3, v1

    const-wide/16 v5, 0x190

    cmp-long p0, v1, v5

    if-lez p0, :cond_12d

    .line 1013
    :cond_71
    sput-wide v3, Ldev/flexy/controlcenter/NotifCenter;->scannedAt:J

    .line 1014
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getRootView()Landroid/view/View;

    move-result-object p0

    .line 1015
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1016
    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->HIDE_IDS:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_81
    if-ge v5, v3, :cond_95

    aget-object v6, v2, v5

    .line 1017
    invoke-static {v0, v6}, Ldev/flexy/controlcenter/NotifCenter;->id(Landroid/view/View;Ljava/lang/String;)I

    move-result v6

    .line 1018
    if-eqz v6, :cond_92

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1016
    :cond_92
    add-int/lit8 v5, v5, 0x1

    goto :goto_81

    .line 1020
    :cond_95
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1021
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/NotifCenter;

    .line 1022
    if-eqz v3, :cond_a7

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1023
    :cond_a7
    invoke-static {p0, v2}, Ldev/flexy/controlcenter/NotifCenter;->collectCc(Landroid/view/View;Ljava/util/ArrayList;)V

    .line 1024
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1025
    invoke-static {p0, v1, v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->scan(Landroid/view/View;Ljava/util/Set;Ljava/util/List;Ljava/util/List;)V

    .line 1026
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->motionChild(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 1027
    const/4 v1, 0x1

    if-eqz v0, :cond_de

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_de

    .line 1028
    nop

    .line 1029
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v6, v1

    :goto_c5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d9

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    .line 1030
    invoke-static {v0, v7}, Ldev/flexy/controlcenter/NotifCenter;->holds(Landroid/view/View;Landroid/view/View;)Z

    move-result v7

    if-eqz v7, :cond_d8

    move v6, v4

    .line 1031
    :cond_d8
    goto :goto_c5

    .line 1032
    :cond_d9
    if-eqz v6, :cond_de

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1034
    :cond_de
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_124

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 1035
    invoke-static {v3}, Ldev/flexy/controlcenter/NotifCenter;->isHidden(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f5

    goto :goto_e2

    .line 1036
    :cond_f5
    invoke-virtual {v3}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v4

    .line 1037
    if-eqz v4, :cond_102

    invoke-virtual {v4}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_102

    goto :goto_e2

    .line 1038
    :cond_102
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->hidden:Ljava/util/ArrayList;

    new-instance v5, Ldev/flexy/controlcenter/NotifCenter$Hid;

    invoke-direct {v5, v3}, Ldev/flexy/controlcenter/NotifCenter$Hid;-><init>(Landroid/view/View;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1039
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_123

    const-string v4, "NotificationStackScroll"

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/NotifCenter;->kind(Landroid/view/View;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_123

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v4, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    .line 1040
    :cond_123
    goto :goto_e2

    .line 1041
    :cond_124
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->dumped:Z

    if-nez v0, :cond_12d

    .line 1042
    sput-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->dumped:Z

    .line 1043
    invoke-static {p0, v2}, Ldev/flexy/controlcenter/NotifCenter;->dump(Landroid/view/View;Ljava/util/List;)V

    .line 1046
    :cond_12d
    sget-object p0, Ldev/flexy/controlcenter/NotifCenter;->hidden:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_133
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Hid;

    .line 1047
    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Hid;->v:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 1048
    if-nez v0, :cond_14a

    goto :goto_133

    .line 1049
    :cond_14a
    invoke-virtual {v0}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 1050
    if-eqz v1, :cond_156

    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15b

    :cond_156
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->NOTHING:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 1051
    :cond_15b
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->away(Landroid/view/View;)F

    move-result v1

    .line 1052
    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    move-result v2

    cmpl-float v2, v2, v1

    if-eqz v2, :cond_16a

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 1053
    :cond_16a
    goto :goto_133

    .line 1054
    :cond_16b
    return-void
.end method

.method private static holds(Landroid/view/View;Landroid/view/View;)Z
    .registers 3

    .line 1077
    nop

    :goto_1
    instance-of v0, p1, Landroid/view/View;

    if-eqz v0, :cond_10

    .line 1078
    if-ne p1, p0, :cond_9

    const/4 p0, 0x1

    return p0

    .line 1077
    :cond_9
    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_1

    .line 1080
    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private icon(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 11

    .line 1689
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    .line 1690
    :cond_11
    nop

    .line 1691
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

    .line 1693
    const/4 v1, 0x0

    :try_start_26
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    .line 1694
    if-eqz v2, :cond_5e

    .line 1695
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1696
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1697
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

    .line 1699
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v7, v7, v0, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {v4, v2, v1, v5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1700
    move-object v1, v3

    goto :goto_80

    .line 1701
    :cond_5e
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->oneUiIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 1702
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, p1, v2}, Ldev/flexy/controlcenter/NcIcons;->report(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    .line 1703
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1704
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1705
    const/4 v5, 0x0

    invoke-virtual {v2, v5, v5, v0, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1706
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_7f
    .catchall {:try_start_26 .. :try_end_7f} :catchall_81

    move-object v1, v3

    .line 1710
    :goto_80
    goto :goto_83

    .line 1708
    :catchall_81
    move-exception v0

    .line 1709
    nop

    .line 1711
    :goto_83
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1712
    return-object v1
.end method

.method private static id(Landroid/view/View;Ljava/lang/String;)I
    .registers 4

    .line 1172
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

    .line 1173
    :catchall_13
    move-exception p0

    .line 1174
    const/4 p0, 0x0

    return p0
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .registers 11

    .line 564
    const-string v0, "notification center: "

    const-string v1, "dispatchTouchEvent"

    sget-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->hooked:Z

    if-eqz v2, :cond_9

    return-void

    .line 565
    :cond_9
    const/4 v2, 0x1

    sput-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->hooked:Z

    .line 567
    const/4 v2, 0x0

    :try_start_d
    const-string v3, "com.android.systemui.statusbar.NotificationListener"

    invoke-static {v3, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 568
    new-instance v4, Ldev/flexy/controlcenter/NotifCenter$3;

    invoke-direct {v4}, Ldev/flexy/controlcenter/NotifCenter$3;-><init>()V

    .line 581
    invoke-static {v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->size()I

    move-result v5

    .line 582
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

    .line 584
    invoke-static {v3, v8, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->size()I

    move-result v8

    add-int/2addr v5, v8

    .line 582
    add-int/lit8 v7, v7, 0x1

    goto :goto_2d

    .line 586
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

    .line 589
    goto :goto_5f

    .line 587
    :catchall_59
    move-exception v3

    .line 588
    const-string v4, "notification center: no com.android.systemui.statusbar.NotificationListener"

    invoke-static {v4, v3}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 594
    :goto_5f
    :try_start_5f
    const-string v3, "com.android.systemui.shade.NotificationShadeWindowView"

    invoke-static {v3, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 595
    new-instance v4, Ldev/flexy/controlcenter/NotifCenter$4;

    invoke-direct {v4}, Ldev/flexy/controlcenter/NotifCenter$4;-><init>()V

    invoke-static {v3, v1, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v3

    .line 608
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    .line 609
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

    .line 612
    goto :goto_93

    .line 610
    :catchall_8d
    move-exception v0

    .line 611
    const-string v3, "notification center: no com.android.systemui.shade.NotificationShadeWindowView"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 616
    :goto_93
    :try_start_93
    const-string v0, "com.android.systemui.statusbar.notification.stack.NotificationStackScrollLayout"

    invoke-static {v0, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 617
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$5;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$5;-><init>()V

    .line 626
    invoke-static {p0, v1, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 627
    const-string v1, "onInterceptTouchEvent"

    invoke-static {p0, v1, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 628
    const-string v1, "onTouchEvent"

    invoke-static {p0, v1, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_ab
    .catchall {:try_start_93 .. :try_end_ab} :catchall_ac

    .line 631
    goto :goto_b2

    .line 629
    :catchall_ac
    move-exception p0

    .line 630
    const-string v0, "notification center: no com.android.systemui.statusbar.notification.stack.NotificationStackScrollLayout"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 632
    :goto_b2
    return-void
.end method

.method static isHidden(Ljava/lang/Object;)Z
    .registers 4

    .line 1057
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 1058
    :cond_4
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->hidden:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/NotifCenter$Hid;

    .line 1059
    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Hid;->v:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_20

    const/4 p0, 0x1

    return p0

    .line 1060
    :cond_20
    goto :goto_a

    .line 1061
    :cond_21
    return v0
.end method

.method private static kind(Landroid/view/View;Ljava/lang/String;)Z
    .registers 5

    .line 1084
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    :goto_4
    const/4 v0, 0x0

    if-eqz p0, :cond_3d

    const-class v1, Landroid/view/View;

    if-eq p0, v1, :cond_3d

    const-class v1, Landroid/view/ViewGroup;

    if-eq p0, v1, :cond_3d

    .line 1085
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 1086
    const-string v2, "android."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3c

    const-string v2, "java."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_24

    goto :goto_3c

    .line 1087
    :cond_24
    const/16 v0, 0x2e

    invoke-virtual {v1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v2, 0x1

    add-int/2addr v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_37

    return v2

    .line 1084
    :cond_37
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_4

    .line 1086
    :cond_3c
    :goto_3c
    return v0

    .line 1089
    :cond_3d
    return v0
.end method

.method private label(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1675
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 1676
    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 1677
    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 1678
    if-eqz p1, :cond_18

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_19

    :cond_18
    return-object v0

    .line 1679
    :catchall_19
    move-exception p1

    .line 1680
    return-object v0
.end method

.method private layoutRows()V
    .registers 15

    .line 1771
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1772
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 1773
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v1

    .line 1774
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v2

    .line 1775
    if-lez v1, :cond_239

    if-gtz v2, :cond_16

    goto/16 :goto_239

    .line 1776
    :cond_16
    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    if-lez v3, :cond_1d

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    goto :goto_1e

    :cond_1d
    move v3, v1

    :goto_1e
    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    if-lez v4, :cond_25

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    goto :goto_26

    :cond_25
    move v4, v2

    :goto_26
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v3, v3

    const v4, 0x43c48000    # 393.0f

    div-float/2addr v3, v4

    iput v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    .line 1777
    int-to-float v1, v1

    const/high16 v3, 0x41d80000    # 27.0f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    sub-float/2addr v1, v4

    .line 1778
    const/high16 v3, 0x44020000    # 520.0f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iput v3, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    .line 1779
    const v3, 0x415547ae    # 13.33f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    sub-float/2addr v1, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    add-float/2addr v4, v1

    iput v4, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    .line 1780
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    add-float/2addr v1, v3

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->right:F

    .line 1781
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->fonts()V

    .line 1782
    const/high16 v1, 0x42680000    # 58.0f

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->sy(F)F

    move-result v7

    const/high16 v1, 0x42300000    # 44.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v8, v3, v1

    const/4 v9, 0x0

    const/4 v4, 0x0

    const-string v5, "header"

    const/4 v6, -0x1

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    .line 1783
    const/high16 v1, 0x42ee0000    # 119.0f

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->sy(F)F

    move-result v7

    const v1, 0x41fa6666    # 31.3f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v8, v3, v1

    const/4 v4, 0x1

    const-string v5, "seg"

    const/4 v6, 0x0

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    .line 1784
    const v1, 0x43269eb8    # 166.62f

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->sy(F)F

    move-result v7

    .line 1785
    nop

    .line 1786
    nop

    .line 1787
    invoke-static {}, Ldev/flexy/controlcenter/Media;->has()Z

    move-result v1

    const/4 v10, 0x0

    const/4 v6, 0x1

    if-eqz v1, :cond_aa

    .line 1788
    const v1, 0x431cfae1    # 156.98f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v8, v3, v1

    const/4 v9, 0x0

    const/4 v4, 0x2

    const-string v5, "media"

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v7

    .line 1789
    const/4 v6, 0x2

    move v1, v0

    goto :goto_ab

    .line 1787
    :cond_aa
    move v1, v10

    .line 1791
    :goto_ab
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1792
    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_b6
    :goto_b6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_d0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v8, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v9, v5, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_b6

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b6

    .line 1793
    :cond_d0
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_d4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {p0, v5}, Ldev/flexy/controlcenter/NotifCenter;->measure(Ldev/flexy/controlcenter/NotifCenter$Item;)V

    goto :goto_d4

    .line 1794
    :cond_e4
    iput v6, p0, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    .line 1795
    iput-boolean v1, p0, Ldev/flexy/controlcenter/NotifCenter;->lyAny:Z

    .line 1796
    sget v1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    const/high16 v4, 0x42080000    # 34.0f

    const/4 v5, 0x0

    if-ne v1, v0, :cond_f7

    .line 1797
    const-string v0, "recent"

    invoke-direct {p0, v3, v0, v7}, Ldev/flexy/controlcenter/NotifCenter;->addGroup(Ljava/util/List;Ljava/lang/String;F)F

    move-result v0

    goto/16 :goto_1ff

    .line 1799
    :cond_f7
    move v1, v10

    :goto_f8
    const/4 v6, 0x4

    if-gt v1, v6, :cond_1fe

    .line 1800
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 1801
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_104
    :goto_104
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_118

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v12, v11, Ldev/flexy/controlcenter/NotifCenter$Item;->group:I

    if-ne v12, v1, :cond_104

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_104

    .line 1802
    :cond_118
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_120

    goto/16 :goto_1fa

    .line 1803
    :cond_120
    const-string v9, "priority"

    if-ne v1, v6, :cond_1e4

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v11

    if-le v11, v0, :cond_1e4

    invoke-static {v8}, Ldev/flexy/controlcenter/NotifCenter;->allOneApp(Ljava/util/List;)Z

    move-result v11

    if-nez v11, :cond_1e4

    .line 1805
    iget-boolean v11, p0, Ldev/flexy/controlcenter/NotifCenter;->lyAny:Z

    if-eqz v11, :cond_13b

    const v11, 0x41f4cccd    # 30.6f

    iget v12, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v12, v11

    goto :goto_13c

    :cond_13b
    move v12, v5

    :goto_13c
    add-float/2addr v7, v12

    .line 1806
    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->lyAny:Z

    .line 1807
    iget-object v11, p0, Ldev/flexy/controlcenter/NotifCenter;->openStacks:Ljava/util/Set;

    const-string v12, "rest"

    invoke-interface {v11, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_190

    .line 1808
    new-instance v9, Ldev/flexy/controlcenter/NotifCenter$Row;

    invoke-direct {v9}, Ldev/flexy/controlcenter/NotifCenter$Row;-><init>()V

    .line 1809
    iput v6, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    .line 1810
    const-string v6, "stack:rest"

    iput-object v6, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    .line 1811
    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    add-int/lit8 v11, v6, 0x1

    iput v11, p0, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    iput v6, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    .line 1812
    iput v7, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 1813
    invoke-interface {v8, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/flexy/controlcenter/NotifCenter$Item;

    iput-object v6, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 1814
    iput-object v8, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    .line 1815
    iput-object v12, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->stackId:Ljava/lang/String;

    .line 1816
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v0

    const/4 v11, 0x3

    invoke-static {v11, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 1817
    invoke-interface {v8, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v8, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sget-object v11, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    sub-int/2addr v6, v0

    aget v6, v11, v6

    iget v11, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v11

    add-float/2addr v8, v6

    iput v8, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    .line 1818
    iget-object v6, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1819
    iget v6, v9, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v7, v6

    .line 1820
    goto :goto_1fa

    .line 1822
    :cond_190
    new-instance v6, Ldev/flexy/controlcenter/NotifCenter$Row;

    invoke-direct {v6}, Ldev/flexy/controlcenter/NotifCenter$Row;-><init>()V

    .line 1823
    const/4 v11, 0x6

    iput v11, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    .line 1824
    const-string v11, "fold:rest"

    iput-object v11, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    .line 1825
    iget v11, p0, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    add-int/lit8 v13, v11, 0x1

    iput v13, p0, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    iput v11, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    .line 1826
    iput v7, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 1827
    iget v11, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v11, v4

    iput v11, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    .line 1828
    invoke-interface {v8, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldev/flexy/controlcenter/NotifCenter$Item;

    iput-object v11, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 1829
    iput-object v8, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    .line 1830
    iput-object v12, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->stackId:Ljava/lang/String;

    .line 1831
    const-string v11, "\u0414\u0440\u0443\u0433\u0438\u0435 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u044f"

    const-string v12, "Other Notifications"

    invoke-static {v11, v12}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->foldTitle:Ljava/lang/String;

    .line 1832
    iget-object v11, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v11, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1833
    iget v6, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v7, v6

    .line 1834
    iput-boolean v10, p0, Ldev/flexy/controlcenter/NotifCenter;->lyAny:Z

    .line 1835
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v8, v6, v7}, Ldev/flexy/controlcenter/NotifCenter;->addGroup(Ljava/util/List;Ljava/lang/String;F)F

    move-result v6

    .line 1836
    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->lyAny:Z

    .line 1837
    move v7, v6

    goto :goto_1fa

    .line 1839
    :cond_1e4
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v8, v6, v7}, Ldev/flexy/controlcenter/NotifCenter;->addGroup(Ljava/util/List;Ljava/lang/String;F)F

    move-result v6

    move v7, v6

    .line 1799
    :goto_1fa
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_f8

    :cond_1fe
    move v0, v7

    .line 1842
    :goto_1ff
    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    .line 1843
    iget-boolean v1, p0, Ldev/flexy/controlcenter/NotifCenter;->lyAny:Z

    .line 1844
    if-nez v1, :cond_219

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v4

    add-float v10, v0, v1

    const/high16 v0, 0x42200000    # 40.0f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v11, v1, v0

    const/4 v12, 0x0

    const/4 v7, 0x5

    const-string v8, "empty"

    move-object v6, p0

    invoke-direct/range {v6 .. v12}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v0

    .line 1845
    :cond_219
    const/high16 v1, 0x42400000    # 48.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v1

    add-float/2addr v0, v3

    .line 1846
    int-to-float v1, v2

    sub-float/2addr v0, v1

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    .line 1847
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 1848
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->settleRows()V

    .line 1849
    return-void

    .line 1775
    :cond_239
    :goto_239
    return-void
.end method

.method private like()V
    .registers 7

    .line 2991
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Media;->controller()Landroid/media/session/MediaController;

    move-result-object v0

    .line 2992
    if-nez v0, :cond_7

    return-void

    .line 2993
    :cond_7
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->liked()Z

    move-result v1

    .line 2994
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->likeAction(Landroid/media/session/MediaController;)Landroid/media/session/PlaybackState$CustomAction;

    move-result-object v2

    .line 2995
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getRatingType()I

    move-result v3

    .line 2996
    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_20

    .line 2997
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/media/session/MediaController$TransportControls;->sendCustomAction(Landroid/media/session/PlaybackState$CustomAction;Landroid/os/Bundle;)V

    goto :goto_59

    .line 2998
    :cond_20
    if-ne v3, v5, :cond_33

    .line 2999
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

    .line 3000
    :cond_33
    const/4 v2, 0x2

    if-ne v3, v2, :cond_49

    .line 3001
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    if-eqz v1, :cond_41

    invoke-static {v3}, Landroid/media/Rating;->newUnratedRating(I)Landroid/media/Rating;

    move-result-object v2

    goto :goto_45

    .line 3002
    :cond_41
    invoke-static {v5}, Landroid/media/Rating;->newThumbRating(Z)Landroid/media/Rating;

    move-result-object v2

    .line 3001
    :goto_45
    invoke-virtual {v0, v2}, Landroid/media/session/MediaController$TransportControls;->setRating(Landroid/media/Rating;)V

    goto :goto_59

    .line 3005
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

    .line 3007
    :goto_59
    if-nez v1, :cond_5c

    move v4, v5

    :cond_5c
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->likeShown:Ljava/lang/Boolean;

    .line 3008
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/NotifCenter;->likeAt:J

    .line 3009
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z
    :try_end_6c
    .catchall {:try_start_0 .. :try_end_6c} :catchall_6d

    .line 3012
    goto :goto_73

    .line 3010
    :catchall_6d
    move-exception v0

    .line 3011
    const-string v1, "notification center: like"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3013
    :goto_73
    return-void
.end method

.method private static likeAction(Landroid/media/session/MediaController;)Landroid/media/session/PlaybackState$CustomAction;
    .registers 5

    .line 2939
    const/4 v0, 0x0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p0

    goto :goto_9

    :cond_8
    move-object p0, v0

    .line 2940
    :goto_9
    if-eqz p0, :cond_cc

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getCustomActions()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_13

    goto/16 :goto_cc

    .line 2941
    :cond_13
    nop

    .line 2942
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

    .line 2943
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

    .line 2944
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

    .line 2945
    const-string v3, "thumbs down"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6e

    .line 2946
    goto :goto_1c

    .line 2948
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

    .line 2949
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

    .line 2950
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

    .line 2951
    const-string v3, "\u043d\u0440\u0430\u0432"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c9

    const-string v3, "\u0438\u0437\u0431\u0440\u0430\u043d"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_c7

    goto :goto_c9

    .line 2955
    :cond_c7
    goto/16 :goto_1c

    .line 2952
    :cond_c9
    :goto_c9
    nop

    .line 2953
    move-object v0, v1

    .line 2956
    :cond_cb
    return-object v0

    .line 2940
    :cond_cc
    :goto_cc
    return-object v0
.end method

.method private static liked()Z
    .registers 6

    .line 2969
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->likeShown:Ljava/lang/Boolean;

    if-eqz v0, :cond_18

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Ldev/flexy/controlcenter/NotifCenter;->likeAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-gez v0, :cond_18

    .line 2970
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->likeShown:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 2972
    :cond_18
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->likeShown:Ljava/lang/Boolean;

    .line 2974
    const/4 v1, 0x0

    :try_start_1c
    invoke-static {}, Ldev/flexy/controlcenter/Media;->controller()Landroid/media/session/MediaController;

    move-result-object v2

    .line 2975
    if-nez v2, :cond_23

    return v1

    .line 2976
    :cond_23
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v3

    .line 2977
    if-eqz v3, :cond_2f

    const-string v0, "android.media.metadata.USER_RATING"

    invoke-virtual {v3, v0}, Landroid/media/MediaMetadata;->getRating(Ljava/lang/String;)Landroid/media/Rating;

    move-result-object v0

    .line 2978
    :cond_2f
    const/4 v3, 0x1

    if-eqz v0, :cond_4f

    invoke-virtual {v0}, Landroid/media/Rating;->isRated()Z

    move-result v4

    if-eqz v4, :cond_4f

    .line 2979
    invoke-virtual {v0}, Landroid/media/Rating;->getRatingStyle()I

    move-result v4

    if-ne v4, v3, :cond_43

    invoke-virtual {v0}, Landroid/media/Rating;->hasHeart()Z

    move-result v0

    return v0

    .line 2980
    :cond_43
    invoke-virtual {v0}, Landroid/media/Rating;->getRatingStyle()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_4f

    invoke-virtual {v0}, Landroid/media/Rating;->isThumbUp()Z

    move-result v0

    return v0

    .line 2982
    :cond_4f
    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->likeAction(Landroid/media/session/MediaController;)Landroid/media/session/PlaybackState$CustomAction;

    move-result-object v0

    .line 2983
    if-eqz v0, :cond_5c

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->actionSaysLiked(Landroid/media/session/PlaybackState$CustomAction;)Z

    move-result v0
    :try_end_59
    .catchall {:try_start_1c .. :try_end_59} :catchall_5d

    if-eqz v0, :cond_5c

    move v1, v3

    :cond_5c
    return v1

    .line 2984
    :catchall_5d
    move-exception v0

    .line 2985
    return v1
.end method

.method private static lin(I)F
    .registers 5

    .line 2894
    int-to-float p0, p0

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p0, v0

    .line 2895
    const v0, 0x3d25aee6    # 0.04045f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_10

    const v0, 0x414eb852    # 12.92f

    div-float/2addr p0, v0

    goto :goto_23

    :cond_10
    const v0, 0x3d6147ae    # 0.055f

    add-float/2addr p0, v0

    const v0, 0x3f870a3d    # 1.055f

    div-float/2addr p0, v0

    float-to-double v0, p0

    const-wide v2, 0x4003333340000000L    # 2.4000000953674316

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float p0, v0

    :goto_23
    return p0
.end method

.method private litShader(FF)Landroid/graphics/LinearGradient;
    .registers 19

    .line 2491
    move-object/from16 v0, p0

    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_9

    const/4 v0, 0x0

    return-object v0

    .line 2492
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

    .line 2493
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/LinearGradient;

    .line 2494
    if-eqz v1, :cond_2d

    return-object v1

    .line 2495
    :cond_2d
    const/4 v1, 0x5

    new-array v2, v1, [F

    fill-array-data v2, :array_a8

    .line 2496
    new-array v3, v1, [F

    fill-array-data v3, :array_b6

    .line 2497
    new-array v4, v1, [F

    fill-array-data v4, :array_c4

    .line 2498
    nop

    .line 2499
    const/16 v5, 0xa

    new-array v6, v5, [I

    .line 2500
    new-array v7, v5, [F

    .line 2501
    nop

    .line 2502
    const/4 v8, 0x0

    :goto_46
    if-ge v8, v1, :cond_7e

    .line 2503
    aget v11, v2, v8

    mul-float v11, v11, p2

    div-float v11, v11, p1

    const/high16 v12, 0x3f000000    # 0.5f

    invoke-static {v12, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    aput v11, v7, v8

    .line 2504
    aget v11, v3, v8

    const/high16 v13, 0x3f400000    # 0.75f

    mul-float/2addr v11, v13

    invoke-static {v11}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v11

    aput v11, v6, v8

    .line 2505
    rsub-int/lit8 v11, v8, 0x9

    .line 2506
    aget v14, v2, v8

    mul-float v14, v14, p2

    div-float v14, v14, p1

    const/high16 v15, 0x3f800000    # 1.0f

    sub-float/2addr v15, v14

    invoke-static {v12, v15}, Ljava/lang/Math;->max(FF)F

    move-result v12

    aput v12, v7, v11

    .line 2507
    aget v12, v4, v8

    mul-float/2addr v12, v13

    invoke-static {v12}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v12

    aput v12, v6, v11

    .line 2502
    add-int/lit8 v8, v8, 0x1

    goto :goto_46

    .line 2509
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

    .line 2510
    :cond_90
    new-instance v11, Landroid/graphics/LinearGradient;

    const/4 v4, 0x0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, v11

    move/from16 v5, p1

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 2511
    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2512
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

    .line 757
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

    .line 758
    :catchall_d
    move-exception v1

    .line 759
    return v0
.end method

.method private loadCustom()V
    .registers 6

    .line 1742
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->customStale:Z

    if-nez v0, :cond_5

    return-void

    .line 1743
    :cond_5
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->customStale:Z

    .line 1744
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1745
    new-instance v1, Ljava/util/HashMap;

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 1746
    new-instance v2, Ljava/util/HashMap;

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->customStamps:Ljava/util/HashMap;

    invoke-direct {v2, v3}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 1747
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->worker()Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Ldev/flexy/controlcenter/NotifCenter$11;

    invoke-direct {v4, p0, v0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter$11;-><init>(Ldev/flexy/controlcenter/NotifCenter;Landroid/content/Context;Ljava/util/HashMap;Ljava/util/HashMap;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1766
    return-void
.end method

.method private locate()V
    .registers 6

    .line 1282
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->place()V

    .line 1283
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 1284
    if-eqz v0, :cond_19

    .line 1285
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 1286
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 1287
    iget v0, v1, Landroid/graphics/Point;->x:I

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    .line 1288
    iget v0, v1, Landroid/graphics/Point;->y:I

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    .line 1290
    :cond_19
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    if-gtz v0, :cond_23

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    .line 1291
    :cond_23
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    if-gtz v0, :cond_2d

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    .line 1292
    :cond_2d
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_55

    .line 1294
    :try_start_34
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "status_bar_height"

    const-string v3, "dimen"

    const-string v4, "android"

    invoke-virtual {v0, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1295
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

    .line 1298
    goto :goto_55

    .line 1296
    :catchall_52
    move-exception v0

    .line 1297
    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    .line 1300
    :cond_55
    :goto_55
    return-void
.end method

.method private static luma(I)F
    .registers 4

    .line 2889
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->lin(I)F

    move-result v0

    const v1, 0x3e59b3d0    # 0.2126f

    mul-float/2addr v0, v1

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->lin(I)F

    move-result v1

    const v2, 0x3f371759    # 0.7152f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    and-int/lit16 p0, p0, 0xff

    .line 2890
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->lin(I)F

    move-result p0

    const v1, 0x3d93dd98    # 0.0722f

    mul-float/2addr p0, v1

    add-float/2addr v0, p0

    .line 2889
    return v0
.end method

.method private measure(Ldev/flexy/controlcenter/NotifCenter$Item;)V
    .registers 9

    .line 2061
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const v1, 0x4277999a    # 61.9f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    const v1, 0x41766666    # 15.4f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    .line 2062
    iget-wide v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->when:J

    invoke-direct {p0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->when(J)Ljava/lang/String;

    move-result-object v1

    .line 2063
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 2064
    iget-object v2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-eqz v2, :cond_29

    iget-object v2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    goto :goto_2b

    :cond_29
    const-string v2, ""

    :goto_2b
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    sub-float v1, v0, v1

    .line 2065
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 2064
    invoke-static {v2, v3, v1, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 2065
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->titleShown:Ljava/lang/String;

    .line 2066
    const/4 v1, 0x0

    iput-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    .line 2067
    nop

    .line 2068
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->expanded:Ljava/util/Set;

    iget-object v2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    .line 2069
    if-eqz v1, :cond_5e

    iget-object v2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->big:Ljava/lang/String;

    if-eqz v2, :cond_5e

    iget-object v2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->big:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_5e

    iget-object v2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->big:Ljava/lang/String;

    goto :goto_60

    :cond_5e
    iget-object v2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 2070
    :goto_60
    const/4 v3, 0x1

    if-eqz v2, :cond_ab

    .line 2071
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    .line 2072
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v6, 0xa

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 2071
    const/4 v6, 0x0

    invoke-static {v2, v6, v4, v5, v0}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 2073
    if-eqz v1, :cond_7d

    const/16 v2, 0xe

    goto :goto_7e

    :cond_7d
    const/4 v2, 0x2

    :goto_7e
    invoke-virtual {v0, v2}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 2074
    invoke-virtual {v0, v2}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 2075
    invoke-virtual {v0, v6}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lineExtra:F

    .line 2076
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v4}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    .line 2077
    invoke-virtual {v0, v2}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 2078
    invoke-virtual {v0}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v0

    iput-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    .line 2079
    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    invoke-virtual {v0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_ac

    .line 2070
    :cond_ab
    move v0, v3

    .line 2081
    :goto_ac
    sub-int/2addr v0, v3

    int-to-float v0, v0

    const v2, 0x418f3333    # 17.9f

    mul-float/2addr v0, v2

    const v2, 0x42828a3d    # 65.27f

    add-float/2addr v0, v2

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v2

    iput v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->textH:F

    .line 2082
    iget v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->textH:F

    if-eqz v1, :cond_cd

    iget-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_cd

    const/high16 v1, 0x42300000    # 44.0f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    goto :goto_ce

    :cond_cd
    const/4 v2, 0x0

    :goto_ce
    add-float/2addr v0, v2

    iput v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    .line 2083
    return-void
.end method

.method private static mediaOngoing(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;)Z
    .registers 6

    .line 1618
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1619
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

    .line 1620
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

    .line 1621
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

    .line 1622
    iget-object p0, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 1623
    if-eqz p0, :cond_75

    .line 1624
    const-string p1, "android.template"

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1625
    const-string v1, "android.title"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1626
    const-string v1, "android.text"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 1628
    :cond_75
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1629
    const-string p1, "mediaongoing"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_aa

    const-string p1, "media_ongoing"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_aa

    .line 1630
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

    .line 1629
    :goto_ab
    return p0
.end method

.method private mediaTap(FF)V
    .registers 8

    .line 3440
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    .line 3441
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v0, v1

    .line 3442
    const/high16 v2, 0x42c80000    # 100.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    cmpl-float p2, p2, v3

    if-ltz p2, :cond_85

    .line 3443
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

    .line 3444
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->like()V

    goto :goto_81

    .line 3445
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

    .line 3446
    invoke-static {}, Ldev/flexy/controlcenter/Media;->previous()V

    goto :goto_81

    .line 3447
    :cond_43
    sub-float p2, p1, v1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v4

    cmpg-float p2, p2, v3

    if-gez p2, :cond_54

    .line 3448
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playPause()V

    goto :goto_81

    .line 3449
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

    .line 3450
    invoke-static {}, Ldev/flexy/controlcenter/Media;->next()V

    goto :goto_81

    .line 3451
    :cond_69
    const/high16 p2, 0x42500000    # 52.0f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, p2

    sub-float/2addr v0, v1

    cmpl-float p1, p1, v0

    if-lez p1, :cond_81

    .line 3453
    :try_start_73
    invoke-static {}, Ldev/flexy/controlcenter/Media;->packageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/flexy/controlcenter/Launch;->mediaOutput(Ljava/lang/String;)V
    :try_end_7a
    .catchall {:try_start_73 .. :try_end_7a} :catchall_7b

    .line 3456
    goto :goto_81

    .line 3454
    :catchall_7b
    move-exception p1

    .line 3455
    const-string p2, "notification center: output"

    invoke-static {p2, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3458
    :cond_81
    :goto_81
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3459
    return-void

    .line 3461
    :cond_85
    invoke-static {}, Ldev/flexy/controlcenter/Media;->controller()Landroid/media/session/MediaController;

    move-result-object p1

    .line 3462
    if-eqz p1, :cond_90

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionActivity()Landroid/app/PendingIntent;

    move-result-object p1

    goto :goto_91

    :cond_90
    const/4 p1, 0x0

    .line 3463
    :goto_91
    if-eqz p1, :cond_96

    .line 3464
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->send(Landroid/app/PendingIntent;)V

    .line 3466
    :cond_96
    return-void
.end method

.method private static mix(IIF)I
    .registers 7

    .line 2783
    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_6

    return p0

    .line 2784
    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_d

    return p1

    .line 2785
    :cond_d
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v1, v0

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    sub-int/2addr v2, v0

    int-to-float v0, v2

    mul-float/2addr v0, p2

    add-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 2786
    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-float v2, v1

    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    sub-int/2addr v3, v1

    int-to-float v1, v3

    mul-float/2addr v1, p2

    add-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 2787
    and-int/lit16 p0, p0, 0xff

    int-to-float v2, p0

    and-int/lit16 p1, p1, 0xff

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 2788
    const/high16 p1, -0x1000000

    shl-int/lit8 p2, v0, 0x10

    or-int/2addr p1, p2

    shl-int/lit8 p2, v1, 0x8

    or-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method

.method private static motionChild(Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 6

    .line 1192
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_26

    .line 1193
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1194
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    :goto_f
    if-eqz v2, :cond_23

    .line 1195
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".MotionLayout"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1e

    return-object v1

    .line 1194
    :cond_1e
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    goto :goto_f

    .line 1192
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1198
    :cond_26
    const/4 p0, 0x0

    return-object p0
.end method

.method static ncShare()F
    .registers 3

    .line 949
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x2

    const/high16 v2, 0x3f800000    # 1.0f

    if-eq v0, v1, :cond_8

    return v2

    .line 952
    :cond_8
    :try_start_8
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 953
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->pageShare()F

    move-result v0

    goto :goto_17

    :cond_13
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->slide:F
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_18

    sub-float v0, v2, v0

    .line 956
    :goto_17
    goto :goto_1d

    .line 954
    :catchall_18
    move-exception v0

    .line 955
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->slide:F

    sub-float v0, v2, v0

    .line 957
    :goto_1d
    sub-float v0, v2, v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method private static observe(Landroid/content/Context;)V
    .registers 6

    .line 878
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->observing:Z

    if-eqz v0, :cond_5

    return-void

    .line 879
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->observing:Z

    .line 880
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->readSetting(Landroid/content/Context;)V

    .line 882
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

    .line 893
    goto :goto_22

    .line 891
    :catchall_1c
    move-exception p0

    .line 892
    const-string v0, "notification center: settings"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 894
    :goto_22
    return-void
.end method

.method private offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F
    .registers 3

    .line 2249
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    .line 2250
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

    .line 1720
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1721
    sget-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->noTray:Z

    if-nez v1, :cond_3e

    .line 1723
    const/4 v1, 0x1

    :try_start_d
    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->trayIcon:Ljava/lang/reflect/Method;

    if-nez v2, :cond_25

    .line 1724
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

    .line 1727
    :cond_25
    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->trayIcon:Ljava/lang/reflect/Method;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p1, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1728
    instance-of v3, v2, Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_3a

    check-cast v2, Landroid/graphics/drawable/Drawable;
    :try_end_39
    .catchall {:try_start_d .. :try_end_39} :catchall_3b

    return-object v2

    .line 1731
    :cond_3a
    goto :goto_3e

    .line 1729
    :catchall_3b
    move-exception v2

    .line 1730
    sput-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->noTray:Z

    .line 1733
    :cond_3e
    :goto_3e
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method private open(Ldev/flexy/controlcenter/NotifCenter$Item;)V
    .registers 3

    .line 3841
    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->intent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_a

    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->intent:Landroid/app/PendingIntent;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->send(Landroid/app/PendingIntent;)V

    goto :goto_d

    .line 3842
    :cond_a
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 3843
    :goto_d
    iget-boolean v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->autoCancel:Z

    if-eqz v0, :cond_1a

    iget-boolean v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v0, :cond_1a

    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V

    .line 3844
    :cond_1a
    return-void
.end method

.method private owns(FFF)Z
    .registers 7

    .line 821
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

    .line 822
    :cond_1d
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    cmpl-float p1, p3, p1

    if-lez p1, :cond_24

    const/4 v2, 0x1

    :cond_24
    return v2

    .line 821
    :cond_25
    :goto_25
    return v2
.end method

.method private paint(Landroid/graphics/Canvas;FJ)V
    .registers 23

    .line 2157
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-direct/range {p0 .. p4}, Ldev/flexy/controlcenter/NotifCenter;->drawBackdrop(Landroid/graphics/Canvas;FJ)V

    .line 2158
    const/high16 v0, 0x42480000    # 50.0f

    div-float v0, p2, v0

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v0

    invoke-direct {v7, v8, v0}, Ldev/flexy/controlcenter/NotifCenter;->drawStatus(Landroid/graphics/Canvas;F)V

    .line 2159
    move-wide/from16 v9, p3

    invoke-direct {v7, v9, v10}, Ldev/flexy/controlcenter/NotifCenter;->headerText(J)V

    .line 2160
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v11

    .line 2161
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    const/4 v12, 0x0

    cmpl-float v0, v0, v12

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

    invoke-virtual {v8, v12, v0, v1, v2}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 2162
    :cond_35
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    neg-float v0, v0

    invoke-virtual {v8, v12, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 2163
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2164
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->stackedScale:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2165
    const/4 v13, 0x0

    move v14, v13

    :goto_47
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v14, v0, :cond_18f

    .line 2166
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 2167
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 2168
    if-eqz v1, :cond_66

    aget v2, v1, v13

    goto :goto_68

    :cond_66
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    :goto_68
    move v4, v2

    .line 2169
    const/4 v2, 0x2

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v1, :cond_71

    aget v1, v1, v2

    goto :goto_72

    :cond_71
    move v1, v3

    .line 2170
    :goto_72
    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-nez v5, :cond_7b

    .line 2171
    invoke-direct/range {p0 .. p2}, Ldev/flexy/controlcenter/NotifCenter;->drawHeader(Landroid/graphics/Canvas;F)V

    .line 2172
    goto/16 :goto_189

    .line 2174
    :cond_7b
    iget v5, v7, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    sub-float v5, v4, v5

    .line 2175
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v6

    int-to-float v6, v6

    cmpl-float v6, v5, v6

    if-gtz v6, :cond_189

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v5, v6

    const/high16 v6, 0x42a00000    # 80.0f

    iget v15, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v15, v6

    add-float/2addr v5, v15

    cmpg-float v5, v5, v12

    if-gez v5, :cond_97

    goto/16 :goto_189

    .line 2176
    :cond_97
    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    invoke-static {v5}, Ldev/flexy/controlcenter/NotifCenter;->start(I)F

    move-result v5

    sub-float v5, p2, v5

    .line 2177
    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v15, 0x1

    const/high16 v16, 0x41d80000    # 27.0f

    if-ne v6, v15, :cond_a9

    const/high16 v6, 0x42000000    # 32.0f

    goto :goto_ab

    :cond_a9
    move/from16 v6, v16

    .line 2178
    :goto_ab
    const v15, 0x44898000    # 1100.0f

    cmpl-float v15, p2, v15

    if-ltz v15, :cond_b4

    move v6, v1

    goto :goto_c8

    .line 2179
    :cond_b4
    cmpg-float v17, v5, v16

    if-gtz v17, :cond_ba

    move v6, v12

    goto :goto_c6

    :cond_ba
    sub-float v13, v5, v16

    neg-float v13, v13

    div-float/2addr v13, v6

    float-to-double v12, v13

    invoke-static {v12, v13}, Ljava/lang/Math;->exp(D)D

    move-result-wide v12

    double-to-float v6, v12

    sub-float v6, v3, v6

    :goto_c6
    mul-float/2addr v1, v6

    move v6, v1

    .line 2180
    :goto_c8
    const v1, 0x3b449ba6    # 0.003f

    cmpg-float v1, v6, v1

    if-gtz v1, :cond_d1

    goto/16 :goto_189

    .line 2181
    :cond_d1
    if-ltz v15, :cond_d5

    const/4 v1, 0x0

    goto :goto_e5

    :cond_d5
    const v1, 0x3f333333    # 0.7f

    const/high16 v12, 0x41780000    # 15.5f

    invoke-static {v5, v1, v12}, Ldev/flexy/controlcenter/NotifCenter;->spring(FFF)F

    move-result v1

    const v12, 0x42473333    # 49.8f

    mul-float/2addr v1, v12

    iget v12, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v12

    .line 2182
    :goto_e5
    if-ltz v15, :cond_e9

    move v5, v3

    goto :goto_f7

    :cond_e9
    const v12, 0x3f59999a    # 0.85f

    const/high16 v13, 0x41140000    # 9.25f

    invoke-static {v5, v12, v13}, Ldev/flexy/controlcenter/NotifCenter;->spring(FFF)F

    move-result v5

    const v12, 0x3de353f8    # 0.111f

    mul-float/2addr v5, v12

    add-float/2addr v5, v3

    .line 2183
    :goto_f7
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v12

    .line 2184
    const/4 v13, 0x0

    invoke-virtual {v8, v13, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 2185
    sub-float v1, v5, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v15, 0x3a03126f    # 5.0E-4f

    cmpl-float v1, v1, v15

    const/high16 v15, 0x40000000    # 2.0f

    if-lez v1, :cond_11b

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v13, v7, Ldev/flexy/controlcenter/NotifCenter;->right:F

    add-float/2addr v1, v13

    div-float/2addr v1, v15

    iget v13, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    div-float/2addr v13, v15

    add-float/2addr v13, v4

    invoke-virtual {v8, v5, v5, v1, v13}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 2186
    :cond_11b
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    packed-switch v1, :pswitch_data_194

    .line 2211
    :pswitch_120
    invoke-direct {v7, v8, v4, v6}, Ldev/flexy/controlcenter/NotifCenter;->drawEmpty(Landroid/graphics/Canvas;FF)V

    goto :goto_186

    .line 2208
    :pswitch_124
    invoke-direct {v7, v8, v0, v4, v6}, Ldev/flexy/controlcenter/NotifCenter;->drawFold(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V

    .line 2209
    goto :goto_186

    .line 2205
    :pswitch_128
    invoke-direct {v7, v8, v0, v4, v6}, Ldev/flexy/controlcenter/NotifCenter;->drawStack(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V

    .line 2206
    goto :goto_186

    .line 2194
    :pswitch_12c
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->grow:Ljava/util/Map;

    iget-object v5, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 2195
    if-eqz v1, :cond_13b

    aget v1, v1, v2

    goto :goto_13c

    :cond_13b
    move v1, v3

    .line 2196
    :goto_13c
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v13

    .line 2197
    sub-float v2, v1, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3a83126f    # 0.001f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_15d

    .line 2198
    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    div-float/2addr v3, v15

    add-float/2addr v2, v3

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v7, v3}, Ldev/flexy/controlcenter/NotifCenter;->hNow(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v3

    add-float/2addr v3, v4

    invoke-virtual {v8, v1, v1, v2, v3}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 2200
    :cond_15d
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v7, v0}, Ldev/flexy/controlcenter/NotifCenter;->offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v0

    add-float v3, v1, v0

    iget v5, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V

    .line 2201
    invoke-virtual {v8, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2202
    goto :goto_186

    .line 2191
    :pswitch_176
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v4

    move v3, v6

    move-wide/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->drawMedia(Landroid/graphics/Canvas;FFJ)V

    .line 2192
    goto :goto_186

    .line 2188
    :pswitch_182
    invoke-direct {v7, v8, v4, v6}, Ldev/flexy/controlcenter/NotifCenter;->drawSeg(Landroid/graphics/Canvas;FF)V

    .line 2189
    nop

    .line 2214
    :goto_186
    invoke-virtual {v8, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2165
    :cond_189
    :goto_189
    add-int/lit8 v14, v14, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    goto/16 :goto_47

    .line 2216
    :cond_18f
    invoke-virtual {v8, v11}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2217
    return-void

    nop

    :pswitch_data_194
    .packed-switch 0x1
        :pswitch_182
        :pswitch_176
        :pswitch_12c
        :pswitch_128
        :pswitch_120
        :pswitch_124
    .end packed-switch
.end method

.method private place()V
    .registers 4

    .line 1272
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->loc:[I

    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->getLocationOnScreen([I)V

    .line 1273
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->loc:[I

    aget v1, v1, v0

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    .line 1274
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->loc:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_14

    .line 1278
    goto :goto_19

    .line 1275
    :catchall_14
    move-exception v1

    .line 1276
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    .line 1277
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    .line 1279
    :goto_19
    return-void
.end method

.method private pressSkip(FF)V
    .registers 6

    .line 3479
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    .line 3480
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    if-eqz v1, :cond_57

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v1, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_57

    invoke-static {}, Ldev/flexy/controlcenter/Media;->has()Z

    move-result v1

    if-nez v1, :cond_15

    goto :goto_57

    .line 3481
    :cond_15
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 3482
    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    sub-float/2addr p1, v2

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    add-float/2addr p2, v2

    if-eqz v1, :cond_2c

    aget v0, v1, v0

    goto :goto_30

    :cond_2c
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    :goto_30
    sub-float/2addr p2, v0

    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->skipAt(FF)I

    move-result p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    .line 3483
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    if-nez p1, :cond_3c

    return-void

    .line 3484
    :cond_3c
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->seekHold:Ljava/lang/Runnable;

    if-nez p1, :cond_47

    .line 3485
    new-instance p1, Ldev/flexy/controlcenter/NotifCenter$16;

    invoke-direct {p1, p0}, Ldev/flexy/controlcenter/NotifCenter$16;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->seekHold:Ljava/lang/Runnable;

    .line 3492
    :cond_47
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->seekHold:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 3493
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->seekHold:Ljava/lang/Runnable;

    const-wide/16 v0, 0x1a4

    invoke-virtual {p0, p1, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3494
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3495
    return-void

    .line 3480
    :cond_57
    :goto_57
    return-void
.end method

.method private static readSetting(Landroid/content/Context;)V
    .registers 7

    .line 897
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
    .catchall {:try_start_0 .. :try_end_e} :catchall_72

    .line 898
    if-eqz p0, :cond_6c

    :try_start_10
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 899
    const-string v0, "notif_center"

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 900
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_2b

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-eqz v0, :cond_28

    move v0, v1

    goto :goto_29

    :cond_28
    move v0, v2

    :goto_29
    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->enabled:Z

    .line 901
    :cond_2b
    const-string v0, "nc_blur"

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 902
    sget-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->ccBlur:Z

    .line 903
    if-ltz v0, :cond_3d

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-eqz v0, :cond_3c

    goto :goto_3d

    :cond_3c
    move v1, v2

    :cond_3d
    :goto_3d
    sput-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->ccBlur:Z

    .line 904
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->ccBlur:Z

    if-eq v3, v0, :cond_6c

    .line 905
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 906
    if-eqz v0, :cond_6c

    iget-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v1, :cond_6c

    iget-boolean v0, v0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    if-eqz v0, :cond_6c

    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$8;

    invoke-direct {v1}, Ldev/flexy/controlcenter/NotifCenter$8;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_5f
    .catchall {:try_start_10 .. :try_end_5f} :catchall_60

    goto :goto_6c

    .line 897
    :catchall_60
    move-exception v0

    if-eqz p0, :cond_6b

    :try_start_63
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_67

    goto :goto_6b

    :catchall_67
    move-exception p0

    :try_start_68
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6b
    :goto_6b
    throw v0

    .line 914
    :cond_6c
    :goto_6c
    if-eqz p0, :cond_71

    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_71
    .catchall {:try_start_68 .. :try_end_71} :catchall_72

    .line 916
    :cond_71
    goto :goto_73

    .line 914
    :catchall_72
    move-exception p0

    .line 917
    :goto_73
    return-void
.end method

.method private static registerSymbols()V
    .registers 3

    .line 544
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->registered:Z

    if-eqz v0, :cond_5

    return-void

    .line 545
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->registered:Z

    .line 547
    :try_start_8
    const-string v0, "nc.star"

    const-string v1, "star.fill"

    const v2, 0x1002c3

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 548
    const-string v0, "nc.xmark"

    const-string v1, "xmark"

    const v2, 0x100184

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_1d

    .line 551
    goto :goto_23

    .line 549
    :catchall_1d
    move-exception v0

    .line 550
    const-string v1, "notification center: symbols"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 552
    :goto_23
    return-void
.end method

.method private release(Ldev/flexy/controlcenter/NotifCenter$Item;FF)V
    .registers 7

    .line 3239
    iget-boolean v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v0, :cond_2d

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const v2, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_2b

    .line 3240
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

    .line 3241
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

    .line 3242
    return-void
.end method

.method private releaseSkip()V
    .registers 2

    .line 3498
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekHold:Ljava/lang/Runnable;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekHold:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 3499
    :cond_9
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    if-eqz v0, :cond_13

    .line 3500
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    .line 3501
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3503
    :cond_13
    return-void
.end method

.method private reload()V
    .registers 24

    .line 1525
    move-object/from16 v1, p0

    const/4 v2, 0x0

    iput-boolean v2, v1, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    .line 1526
    iget-object v0, v1, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1527
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    .line 1528
    if-nez v0, :cond_11

    .line 1529
    iput-boolean v2, v1, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1530
    return-void

    .line 1533
    :cond_11
    nop

    .line 1535
    :try_start_12
    invoke-virtual {v0}, Landroid/service/notification/NotificationListenerService;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v4

    .line 1536
    invoke-virtual {v0}, Landroid/service/notification/NotificationListenerService;->getCurrentRanking()Landroid/service/notification/NotificationListenerService$RankingMap;

    move-result-object v0
    :try_end_1a
    .catchall {:try_start_12 .. :try_end_1a} :catchall_20

    .line 1540
    move-object/from16 v22, v4

    move-object v4, v0

    move-object/from16 v0, v22

    goto :goto_28

    .line 1537
    :catchall_20
    move-exception v0

    .line 1538
    const-string v4, "notification center: read"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1539
    const/4 v0, 0x0

    const/4 v4, 0x0

    .line 1541
    :goto_28
    if-nez v0, :cond_2c

    new-array v0, v2, [Landroid/service/notification/StatusBarNotification;

    :cond_2c
    move-object v5, v0

    .line 1542
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 1543
    array-length v0, v5

    move v7, v2

    :goto_34
    if-ge v7, v0, :cond_4c

    aget-object v8, v5, v7

    .line 1544
    invoke-virtual {v8}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v9

    iget v9, v9, Landroid/app/Notification;->flags:I

    and-int/lit16 v9, v9, 0x200

    if-nez v9, :cond_49

    .line 1545
    invoke-virtual {v8}, Landroid/service/notification/StatusBarNotification;->getGroupKey()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1543
    :cond_49
    add-int/lit8 v7, v7, 0x1

    goto :goto_34

    .line 1548
    :cond_4c
    new-instance v7, Landroid/service/notification/NotificationListenerService$Ranking;

    invoke-direct {v7}, Landroid/service/notification/NotificationListenerService$Ranking;-><init>()V

    .line 1549
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 1550
    array-length v10, v5

    move v11, v2

    :goto_57
    if-ge v11, v10, :cond_1fb

    aget-object v0, v5, v11

    .line 1552
    :try_start_5b
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v12

    .line 1553
    iget-object v13, v12, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 1554
    if-eqz v13, :cond_70

    const-string v14, "android.mediaSession"

    invoke-virtual {v13, v14}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_70

    move-object v14, v4

    move-object/from16 v18, v5

    goto/16 :goto_1f3

    .line 1555
    :cond_70
    invoke-static {v0, v12}, Ldev/flexy/controlcenter/NotifCenter;->mediaOngoing(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;)Z

    move-result v14

    if-eqz v14, :cond_7b

    move-object v14, v4

    move-object/from16 v18, v5

    goto/16 :goto_1f3

    .line 1556
    :cond_7b
    iget v14, v12, Landroid/app/Notification;->flags:I

    and-int/lit16 v14, v14, 0x200

    if-eqz v14, :cond_90

    .line 1557
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getGroupKey()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v6, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_90

    .line 1558
    move-object v14, v4

    move-object/from16 v18, v5

    goto/16 :goto_1f3

    .line 1560
    :cond_90
    if-eqz v4, :cond_9e

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v4, v15, v7}, Landroid/service/notification/NotificationListenerService$RankingMap;->getRanking(Ljava/lang/String;Landroid/service/notification/NotificationListenerService$Ranking;)Z

    move-result v15

    if-eqz v15, :cond_9e

    const/4 v15, 0x1

    goto :goto_9f

    :cond_9e
    move v15, v2

    .line 1561
    :goto_9f
    if-eqz v15, :cond_ac

    invoke-virtual {v7}, Landroid/service/notification/NotificationListenerService$Ranking;->isSuspended()Z

    move-result v16

    if-eqz v16, :cond_ac

    move-object v14, v4

    move-object/from16 v18, v5

    goto/16 :goto_1f3

    .line 1562
    :cond_ac
    new-instance v3, Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v3}, Ldev/flexy/controlcenter/NotifCenter$Item;-><init>()V

    .line 1563
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    .line 1564
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    .line 1565
    const-string v14, "android.title"

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    .line 1566
    const-string v14, "android.text"

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 1567
    iget-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;
    :try_end_cf
    .catchall {:try_start_5b .. :try_end_cf} :catchall_1ea

    const-string v2, "android.bigText"

    if-nez v14, :cond_d9

    :try_start_d3
    invoke-static {v13, v2}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 1568
    :cond_d9
    iget-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-nez v14, :cond_e5

    const-string v14, "android.subText"

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 1569
    :cond_e5
    iget-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-nez v14, :cond_f5

    iget-object v14, v12, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    if-eqz v14, :cond_f5

    iget-object v14, v12, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    invoke-interface {v14}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 1570
    :cond_f5
    iget-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-nez v14, :cond_101

    iget-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    invoke-direct {v1, v14}, Ldev/flexy/controlcenter/NotifCenter;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    .line 1571
    :cond_101
    iget-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-nez v14, :cond_10e

    iget-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;
    :try_end_107
    .catchall {:try_start_d3 .. :try_end_107} :catchall_1ea

    if-nez v14, :cond_10e

    move-object v14, v4

    move-object/from16 v18, v5

    goto/16 :goto_1f3

    .line 1572
    :cond_10e
    move-object v14, v4

    move-object/from16 v18, v5

    :try_start_111
    iget-wide v4, v12, Landroid/app/Notification;->when:J

    const-wide/16 v19, 0x0

    cmp-long v4, v4, v19

    if-lez v4, :cond_127

    iget-wide v4, v12, Landroid/app/Notification;->when:J

    const-wide/32 v19, 0xea60

    add-long v19, v8, v19

    cmp-long v4, v4, v19

    if-gtz v4, :cond_127

    iget-wide v4, v12, Landroid/app/Notification;->when:J

    goto :goto_12b

    :cond_127
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v4

    :goto_12b
    iput-wide v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->when:J

    .line 1573
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->isClearable()Z

    move-result v4

    iput-boolean v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    .line 1574
    iget v4, v12, Landroid/app/Notification;->flags:I

    and-int/lit8 v4, v4, 0x10

    if-eqz v4, :cond_13b

    const/4 v4, 0x1

    goto :goto_13c

    :cond_13b
    const/4 v4, 0x0

    :goto_13c
    iput-boolean v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->autoCancel:Z

    .line 1575
    iget-object v4, v12, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    iput-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->intent:Landroid/app/PendingIntent;

    .line 1576
    invoke-static {v13, v2}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->big:Ljava/lang/String;

    .line 1577
    iget-object v2, v12, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    if-eqz v2, :cond_1cf

    .line 1578
    iget-object v2, v12, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    array-length v4, v2

    const/4 v5, 0x0

    :goto_150
    if-ge v5, v4, :cond_1cf

    aget-object v13, v2, v5

    .line 1579
    if-eqz v13, :cond_1c4

    move-object/from16 v17, v2

    iget-object v2, v13, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    if-eqz v2, :cond_1c6

    iget-object v2, v13, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    if-eqz v2, :cond_1c6

    iget-object v2, v13, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    .line 1580
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_16b

    .line 1581
    move/from16 v19, v4

    goto :goto_1c8

    .line 1583
    :cond_16b
    invoke-virtual {v13}, Landroid/app/Notification$Action;->getRemoteInputs()[Landroid/app/RemoteInput;

    move-result-object v2

    move/from16 v19, v4

    if-eqz v2, :cond_1b5

    invoke-virtual {v13}, Landroid/app/Notification$Action;->getRemoteInputs()[Landroid/app/RemoteInput;

    move-result-object v2

    array-length v2, v2

    if-lez v2, :cond_1b5

    .line 1585
    invoke-static {v13}, Ldev/flexy/controlcenter/NotifCenter;->freeText(Landroid/app/Notification$Action;)Z

    move-result v2

    if-nez v2, :cond_181

    goto :goto_1c8

    .line 1586
    :cond_181
    nop

    .line 1587
    iget-object v2, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/16 v20, 0x0

    :goto_18a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_19d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Landroid/app/Notification$Action;

    invoke-static/range {v21 .. v21}, Ldev/flexy/controlcenter/NotifCenter;->freeText(Landroid/app/Notification$Action;)Z

    move-result v21

    or-int v20, v20, v21

    goto :goto_18a

    .line 1588
    :cond_19d
    if-eqz v20, :cond_1a0

    goto :goto_1c8

    .line 1589
    :cond_1a0
    iget-object v2, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    const/4 v4, 0x0

    invoke-interface {v2, v4, v13}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1590
    iget-object v2, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x3

    if-le v2, v4, :cond_1c8

    iget-object v2, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {v2, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_1c8

    .line 1593
    :cond_1b5
    iget-object v2, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {v2, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1594
    iget-object v2, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x3

    if-ne v2, v4, :cond_1c8

    goto :goto_1cf

    .line 1579
    :cond_1c4
    move-object/from16 v17, v2

    :cond_1c6
    move/from16 v19, v4

    .line 1578
    :cond_1c8
    :goto_1c8
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v2, v17

    move/from16 v4, v19

    goto :goto_150

    .line 1597
    :cond_1cf
    :goto_1cf
    if-eqz v15, :cond_1d3

    move-object v2, v7

    goto :goto_1d4

    :cond_1d3
    const/4 v2, 0x0

    :goto_1d4
    invoke-static {v0, v12, v2}, Ldev/flexy/controlcenter/NotifCenter;->group(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;Landroid/service/notification/NotificationListenerService$Ranking;)I

    move-result v0

    iput v0, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->group:I

    .line 1598
    iget-object v0, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    invoke-direct {v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->icon(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    .line 1599
    iget-object v0, v1, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1e7
    .catchall {:try_start_111 .. :try_end_1e7} :catchall_1e8

    .line 1602
    goto :goto_1f3

    .line 1600
    :catchall_1e8
    move-exception v0

    goto :goto_1ee

    :catchall_1ea
    move-exception v0

    move-object v14, v4

    move-object/from16 v18, v5

    .line 1601
    :goto_1ee
    const-string v2, "notification center: item"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1550
    :goto_1f3
    add-int/lit8 v11, v11, 0x1

    move-object v4, v14

    move-object/from16 v5, v18

    const/4 v2, 0x0

    goto/16 :goto_57

    .line 1604
    :cond_1fb
    iget-object v0, v1, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    new-instance v2, Ldev/flexy/controlcenter/NotifCenter$10;

    invoke-direct {v2, v1}, Ldev/flexy/controlcenter/NotifCenter$10;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1610
    const/4 v2, 0x0

    iput-boolean v2, v1, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1611
    return-void
.end method

.method private reply(Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;)V
    .registers 24

    .line 3637
    move-object/from16 v0, p0

    move-object/from16 v8, p1

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v9

    .line 3638
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v10, v1, Landroid/util/DisplayMetrics;->density:F

    .line 3639
    new-instance v11, Landroid/app/Dialog;

    const v1, 0x1030130

    invoke-direct {v11, v9, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 3641
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3642
    const/4 v13, 0x1

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3643
    const/high16 v1, 0x41400000    # 12.0f

    mul-float/2addr v1, v10

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 3644
    invoke-virtual {v12, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3645
    nop

    .line 3646
    invoke-virtual/range {p2 .. p2}, Landroid/app/Notification$Action;->getRemoteInputs()[Landroid/app/RemoteInput;

    move-result-object v1

    array-length v2, v1

    const/4 v14, 0x0

    move v3, v14

    :goto_35
    if-ge v3, v2, :cond_46

    aget-object v4, v1, v3

    .line 3647
    invoke-virtual {v4}, Landroid/app/RemoteInput;->getAllowFreeFormInput()Z

    move-result v5

    if-eqz v5, :cond_43

    .line 3648
    nop

    .line 3649
    move-object/from16 v16, v4

    goto :goto_48

    .line 3646
    :cond_43
    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    :cond_46
    const/16 v16, 0x0

    .line 3652
    :goto_48
    nop

    .line 3653
    if-eqz v16, :cond_51

    invoke-virtual/range {v16 .. v16}, Landroid/app/RemoteInput;->getChoices()[Ljava/lang/CharSequence;

    move-result-object v1

    move-object v7, v1

    goto :goto_52

    :cond_51
    const/4 v7, 0x0

    .line 3654
    :goto_52
    const/4 v6, 0x5

    const/16 v5, 0x190

    const/4 v3, -0x1

    if-eqz v7, :cond_117

    array-length v1, v7

    if-lez v1, :cond_117

    .line 3655
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3656
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3657
    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, v9}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 3658
    invoke-virtual {v1, v14}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 3659
    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 3660
    move v15, v14

    :goto_6f
    array-length v4, v7

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/high16 v18, 0x41000000    # 8.0f

    if-ge v15, v4, :cond_100

    .line 3661
    aget-object v4, v7, v15

    .line 3662
    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3663
    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3664
    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3665
    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3666
    invoke-static {v5, v3}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 3667
    invoke-virtual {v14, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 3668
    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v3, v10

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v5

    mul-float v18, v18, v10

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 3669
    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    move-result v13

    .line 3668
    invoke-virtual {v14, v5, v6, v3, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 3670
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 3672
    const v5, -0x19c5c5c4

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 3673
    const/high16 v5, 0x41900000    # 18.0f

    mul-float/2addr v5, v10

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 3674
    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3675
    new-instance v13, Ldev/flexy/controlcenter/NotifCenter$18;

    move-object v6, v1

    move-object v1, v13

    move-object v5, v2

    move-object/from16 v2, p0

    const/4 v0, -0x1

    move-object/from16 v3, p1

    move-object/from16 v17, v4

    const/4 v0, -0x2

    move-object/from16 v4, p2

    move-object/from16 v19, v5

    move-object/from16 v5, v16

    move-object/from16 v20, v6

    move-object/from16 v6, v17

    move-object/from16 v17, v7

    move-object v7, v11

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter$18;-><init>(Ldev/flexy/controlcenter/NotifCenter;Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;Landroid/app/RemoteInput;Ljava/lang/CharSequence;Landroid/app/Dialog;)V

    invoke-virtual {v14, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3682
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3686
    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 3687
    move-object/from16 v2, v19

    invoke-virtual {v2, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3660
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p0

    move-object/from16 v7, v17

    move-object/from16 v1, v20

    const/4 v3, -0x1

    const/16 v5, 0x190

    const/4 v6, 0x5

    const/4 v13, 0x1

    const/4 v14, 0x0

    goto/16 :goto_6f

    .line 3689
    :cond_100
    move-object/from16 v20, v1

    const/4 v0, -0x2

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3693
    mul-float v18, v18, v10

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 3694
    move-object/from16 v2, v20

    invoke-virtual {v12, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_118

    .line 3654
    :cond_117
    const/4 v0, -0x2

    .line 3696
    :goto_118
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3697
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3698
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3699
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 3701
    const v3, -0xfd3d3d2

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 3702
    const/high16 v3, 0x41c00000    # 24.0f

    mul-float/2addr v3, v10

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 3703
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3704
    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v2, v10

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v3, v10

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, 0x40a00000    # 5.0f

    mul-float/2addr v5, v10

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 3705
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 3704
    invoke-virtual {v1, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3706
    new-instance v13, Landroid/widget/EditText;

    invoke-direct {v13, v9}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 3707
    const/4 v2, 0x0

    invoke-virtual {v13, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3708
    const/4 v3, -0x1

    invoke-virtual {v13, v3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 3709
    const v3, -0x73000001

    invoke-virtual {v13, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 3710
    const/high16 v3, 0x41880000    # 17.0f

    invoke-virtual {v13, v3}, Landroid/widget/EditText;->setTextSize(F)V

    .line 3711
    const/16 v4, 0x190

    invoke-static {v4, v3}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 3712
    if-eqz v16, :cond_17e

    invoke-virtual/range {v16 .. v16}, Landroid/app/RemoteInput;->getLabel()Ljava/lang/CharSequence;

    move-result-object v15

    goto :goto_17f

    :cond_17e
    move-object v15, v2

    .line 3713
    :goto_17f
    if-eqz v15, :cond_188

    invoke-interface {v15}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_188

    goto :goto_1bd

    .line 3714
    :cond_188
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041e\u0442\u0432\u0435\u0442\u0438\u0442\u044c"

    const-string v4, "Reply"

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-eqz v3, :cond_1b3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1b5

    :cond_1b3
    const-string v3, ""

    :goto_1b5
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 3713
    :goto_1bd
    invoke-virtual {v13, v15}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 3715
    const v2, 0x2c001

    invoke-virtual {v13, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 3719
    const/4 v2, 0x5

    invoke-virtual {v13, v2}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 3720
    const/4 v2, 0x4

    invoke-virtual {v13, v2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 3721
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {v2, v4, v0, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3723
    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3724
    const-string v2, "\u2191"

    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3725
    const/4 v2, -0x1

    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3726
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3727
    const/16 v3, 0x2bc

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 3728
    const/16 v2, 0x11

    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 3729
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 3731
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 3732
    const v3, -0xf57b01

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 3733
    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3734
    const-string v2, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c"

    const-string v3, "Send"

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 3735
    const/high16 v2, 0x42100000    # 36.0f

    mul-float/2addr v10, v2

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 3736
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3737
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v2, v9, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3739
    new-instance v10, Ldev/flexy/controlcenter/NotifCenter$19;

    move-object v1, v10

    move-object/from16 v2, p0

    move-object v3, v13

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move-object/from16 v6, v16

    move-object v7, v11

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter$19;-><init>(Ldev/flexy/controlcenter/NotifCenter;Landroid/widget/EditText;Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;Landroid/app/RemoteInput;Landroid/app/Dialog;)V

    .line 3748
    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$20;

    move v3, v9

    invoke-direct {v1, v2, v10}, Ldev/flexy/controlcenter/NotifCenter$20;-><init>(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/Runnable;)V

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3754
    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$21;

    invoke-direct {v1, v2, v10}, Ldev/flexy/controlcenter/NotifCenter$21;-><init>(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/Runnable;)V

    invoke-virtual {v13, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 3765
    invoke-virtual {v11, v12}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 3766
    invoke-virtual {v11}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 3767
    if-eqz v1, :cond_280

    .line 3768
    const/16 v2, 0x7de

    invoke-virtual {v1, v2}, Landroid/view/Window;->setType(I)V

    .line 3769
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v4, 0x0

    invoke-direct {v2, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3770
    const/16 v2, 0x50

    invoke-virtual {v1, v2}, Landroid/view/Window;->setGravity(I)V

    .line 3771
    invoke-virtual {v1, v3, v0}, Landroid/view/Window;->setLayout(II)V

    .line 3772
    const v0, 0x3eb33333    # 0.35f

    invoke-virtual {v1, v0}, Landroid/view/Window;->setDimAmount(F)V

    .line 3773
    const v0, 0x80002

    invoke-virtual {v1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 3775
    const/16 v0, 0x15

    invoke-virtual {v1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 3778
    :cond_280
    const/4 v0, 0x1

    invoke-virtual {v11, v0}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 3780
    :try_start_284
    invoke-virtual {v11}, Landroid/app/Dialog;->show()V

    .line 3781
    invoke-virtual {v13}, Landroid/widget/EditText;->requestFocus()Z
    :try_end_28a
    .catchall {:try_start_284 .. :try_end_28a} :catchall_28b

    .line 3784
    goto :goto_291

    .line 3782
    :catchall_28b
    move-exception v0

    .line 3783
    const-string v1, "notification center: reply"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3785
    :goto_291
    return-void
.end method

.method private requestDisallow(Z)V
    .registers 3

    .line 3217
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 3218
    if-eqz v0, :cond_9

    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 3219
    :cond_9
    return-void
.end method

.method private static retone()V
    .registers 3

    .line 744
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->mode()I

    move-result v0

    if-nez v0, :cond_1b

    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->toneBroken:Z

    if-eqz v0, :cond_b

    goto :goto_1b

    .line 745
    :cond_b
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->toneFields()V

    .line 746
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->toneApplied:Ljava/lang/reflect/Field;

    const/4 v1, 0x0

    const/high16 v2, -0x40800000    # -1.0f

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 747
    const/4 v0, 0x0

    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->update(Z)V
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1c

    .line 751
    goto :goto_25

    .line 744
    :cond_1b
    :goto_1b
    return-void

    .line 748
    :catchall_1c
    move-exception v0

    .line 749
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->toneBroken:Z

    .line 750
    const-string v1, "notification center: window blur, the screen capture instead"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 752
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

    .line 774
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 775
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 776
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_4f

    .line 777
    sput-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 778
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

    .line 781
    :cond_25
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    invoke-virtual {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->getLocationOnScreen([I)V

    .line 782
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v4

    sget-object v5, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    aget v5, v5, v3

    int-to-float v5, v5

    sub-float/2addr v4, v5

    .line 783
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v5

    sget-object v6, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    aget v6, v6, v2

    int-to-float v6, v6

    sub-float/2addr v5, v6

    .line 784
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v6

    invoke-direct {v0, v4, v5, v6}, Ldev/flexy/controlcenter/NotifCenter;->owns(FFF)Z

    move-result v4

    if-nez v4, :cond_49

    return v3

    .line 785
    :cond_49
    sput-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 786
    iput-boolean v3, v0, Ldev/flexy/controlcenter/NotifCenter;->passOn:Z

    goto :goto_4f

    .line 779
    :cond_4e
    :goto_4e
    return v3

    .line 788
    :cond_4f
    :goto_4f
    sget-boolean v4, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    if-eqz v4, :cond_b5

    if-eqz v0, :cond_b5

    iget-boolean v4, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-nez v4, :cond_5a

    goto :goto_b5

    .line 792
    :cond_5a
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->AT_WIN:[I

    invoke-virtual {p1, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 793
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    invoke-virtual {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->getLocationOnScreen([I)V

    .line 794
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v4

    .line 795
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

    .line 797
    :try_start_7f
    invoke-virtual {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->onTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_82
    .catchall {:try_start_7f .. :try_end_82} :catchall_b0

    .line 799
    invoke-virtual {v4}, Landroid/view/MotionEvent;->recycle()V

    .line 800
    nop

    .line 801
    iget-boolean v4, v0, Ldev/flexy/controlcenter/NotifCenter;->passOn:Z

    if-eqz v4, :cond_a8

    .line 804
    iput-boolean v3, v0, Ldev/flexy/controlcenter/NotifCenter;->passOn:Z

    .line 805
    sput-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 806
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p2

    .line 807
    invoke-virtual {p2, v3}, Landroid/view/MotionEvent;->setAction(I)V

    .line 809
    :try_start_95
    iget-object p0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->method:Ljava/lang/reflect/Member;

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lde/robv/android/xposed/XposedBridge;->invokeOriginalMethod(Ljava/lang/reflect/Member;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9e
    .catchall {:try_start_95 .. :try_end_9e} :catchall_a3

    .line 811
    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    .line 812
    nop

    .line 813
    return v3

    .line 811
    :catchall_a3
    move-exception p0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    .line 812
    throw p0

    .line 815
    :cond_a8
    if-eq v1, v2, :cond_ad

    const/4 p0, 0x3

    if-ne v1, p0, :cond_af

    :cond_ad
    sput-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 816
    :cond_af
    return v2

    .line 799
    :catchall_b0
    move-exception p0

    invoke-virtual {v4}, Landroid/view/MotionEvent;->recycle()V

    .line 800
    throw p0

    .line 789
    :cond_b5
    :goto_b5
    sput-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 790
    return v3
.end method

.method private rowAt(F)Ldev/flexy/controlcenter/NotifCenter$Row;
    .registers 6

    .line 3230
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

    .line 3231
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v3, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 3232
    if-eqz v2, :cond_22

    const/4 v3, 0x0

    aget v2, v2, v3

    goto :goto_24

    :cond_22
    iget v2, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 3233
    :goto_24
    cmpl-float v3, p1, v2

    if-ltz v3, :cond_30

    iget v3, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v2, v3

    cmpg-float v2, p1, v2

    if-gtz v2, :cond_30

    return-object v1

    .line 3234
    :cond_30
    goto :goto_6

    .line 3235
    :cond_31
    const/4 p1, 0x0

    return-object p1
.end method

.method private static say(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .line 555
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->SAID:Ljava/util/Set;

    monitor-enter v0

    .line 556
    :try_start_3
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->SAID:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    monitor-exit v0

    return-void

    .line 557
    :cond_d
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_12

    .line 558
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 559
    return-void

    .line 557
    :catchall_12
    move-exception p0

    :try_start_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw p0
.end method

.method private static scan(Landroid/view/View;Ljava/util/Set;Ljava/util/List;Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 1101
    nop

    .line 1102
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 1103
    if-ne v3, p0, :cond_16

    return-void

    .line 1104
    :cond_16
    invoke-static {p0, v3}, Ldev/flexy/controlcenter/NotifCenter;->holds(Landroid/view/View;Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_1d

    const/4 v2, 0x1

    .line 1105
    :cond_1d
    goto :goto_7

    .line 1106
    :cond_1e
    if-nez v2, :cond_30

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_30

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->wanted(Landroid/view/View;Ljava/util/Set;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 1107
    invoke-interface {p3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1108
    return-void

    .line 1110
    :cond_30
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_47

    .line 1111
    check-cast p0, Landroid/view/ViewGroup;

    .line 1112
    nop

    :goto_37
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_47

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1, p2, p3}, Ldev/flexy/controlcenter/NotifCenter;->scan(Landroid/view/View;Ljava/util/Set;Ljava/util/List;Ljava/util/List;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_37

    .line 1114
    :cond_47
    return-void
.end method

.method private segSpan()F
    .registers 6

    .line 3354
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v1, 0x3e2e147b    # 0.17f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    .line 3355
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v2, 0x423eae14    # 47.67f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    sub-float/2addr v1, v3

    .line 3356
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

    .line 3357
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

    .line 3847
    nop

    .line 3848
    sget-object v0, Ldev/flexy/controlcenter/Launch;->starter:Ljava/lang/Object;

    .line 3849
    const/4 v1, 0x1

    if-eqz v0, :cond_26

    .line 3851
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "startPendingIntentDismissingKeyguard"

    const-class v4, Landroid/app/PendingIntent;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 3853
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1d
    .catchall {:try_start_6 .. :try_end_1d} :catchall_20

    .line 3854
    nop

    .line 3857
    move v0, v1

    goto :goto_27

    .line 3855
    :catchall_20
    move-exception v0

    .line 3856
    const-string v2, "notification center: starter"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3859
    :cond_26
    const/4 v0, 0x0

    :goto_27
    if-nez v0, :cond_48

    .line 3861
    :try_start_29
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 3862
    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 3864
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

    .line 3867
    goto :goto_48

    .line 3865
    :catchall_42
    move-exception p1

    .line 3866
    const-string v0, "notification center: open"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3869
    :cond_48
    :goto_48
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 3870
    return-void
.end method

.method private sendReply(Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;Landroid/app/RemoteInput;Ljava/lang/CharSequence;Z)V
    .registers 16

    .line 3790
    const/4 p1, 0x1

    :try_start_1
    invoke-virtual {p2}, Landroid/app/Notification$Action;->getRemoteInputs()[Landroid/app/RemoteInput;

    move-result-object v0

    .line 3791
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 3792
    if-eqz p3, :cond_13

    invoke-virtual {p3}, Landroid/app/RemoteInput;->getResultKey()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3, p4}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 3793
    :cond_13
    new-instance p3, Landroid/content/Intent;

    invoke-direct {p3}, Landroid/content/Intent;-><init>()V

    const/high16 p4, 0x10000000

    invoke-virtual {p3, p4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v5

    .line 3794
    invoke-static {v0, v5, v1}, Landroid/app/RemoteInput;->addResultsToIntent([Landroid/app/RemoteInput;Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 3795
    if-eqz p5, :cond_25

    .line 3796
    move p3, p1

    goto :goto_26

    .line 3797
    :cond_25
    const/4 p3, 0x0

    .line 3795
    :goto_26
    invoke-static {v5, p3}, Landroid/app/RemoteInput;->setResultsSource(Landroid/content/Intent;I)V

    .line 3798
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object p3

    .line 3799
    invoke-virtual {p3, p1}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 3801
    iget-object v2, p2, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p3}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v9

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 3802
    const/16 p2, 0x10

    invoke-virtual {p0, p2}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z
    :try_end_46
    .catchall {:try_start_1 .. :try_end_46} :catchall_47

    .line 3805
    goto :goto_4d

    .line 3803
    :catchall_47
    move-exception p2

    .line 3804
    const-string p3, "notification center: send reply"

    invoke-static {p3, p2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3806
    :goto_4d
    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    .line 3807
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3808
    return-void
.end method

.method private setTab(I)V
    .registers 8

    .line 3386
    sget v0, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    if-ne p1, v0, :cond_5

    return-void

    .line 3387
    :cond_5
    sput p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    .line 3388
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 3389
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 3390
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_16

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 3391
    :cond_16
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 3392
    int-to-float p1, p1

    .line 3393
    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_4e

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    .line 3394
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v3, 0x17c

    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 3395
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    new-instance v3, Landroid/view/animation/PathInterpolator;

    const v4, 0x3e99999a    # 0.3f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v0, v0, v5}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 3396
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    new-instance v2, Ldev/flexy/controlcenter/NotifCenter$15;

    invoke-direct {v2, p0, v1, p1}, Ldev/flexy/controlcenter/NotifCenter$15;-><init>(Ldev/flexy/controlcenter/NotifCenter;FF)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 3403
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 3404
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3405
    return-void

    :array_4e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private settle(Ljava/lang/String;FZ)V
    .registers 12

    .line 3245
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 3246
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    move v4, v0

    .line 3247
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_3c

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 3248
    if-eqz p3, :cond_20

    const-wide/16 v1, 0xdc

    goto :goto_22

    :cond_20
    const-wide/16 v1, 0x12c

    :goto_22
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 3249
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->EASE:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 3250
    new-instance v7, Ldev/flexy/controlcenter/NotifCenter$13;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p1

    move v5, p2

    move v6, p3

    invoke-direct/range {v1 .. v6}, Ldev/flexy/controlcenter/NotifCenter$13;-><init>(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/String;FFZ)V

    invoke-virtual {v0, v7}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 3276
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 3277
    return-void

    nop

    :array_3c
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private settleRows()V
    .registers 16

    .line 1936
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    const v1, 0x44898000    # 1100.0f

    cmpg-float v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gez v0, :cond_d

    move v0, v1

    goto :goto_e

    :cond_d
    move v0, v2

    .line 1937
    :goto_e
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 1938
    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_19
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_ac

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 1939
    iget-object v6, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v3, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1940
    iget-object v6, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v7, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    .line 1941
    if-eqz v6, :cond_37

    goto :goto_19

    .line 1942
    :cond_37
    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x2

    const/4 v8, 0x3

    const/4 v9, 0x0

    if-eqz v0, :cond_50

    .line 1943
    iget-object v10, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v11, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    iget v5, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    new-array v8, v8, [F

    aput v5, v8, v2

    aput v9, v8, v1

    aput v6, v8, v7

    invoke-interface {v10, v11, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_aa

    .line 1945
    :cond_50
    iget-object v10, p0, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    iget-object v11, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Float;

    .line 1946
    iget-object v11, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v12, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    if-eqz v10, :cond_6d

    new-array v13, v8, [F

    invoke-virtual {v10}, Ljava/lang/Float;->floatValue()F

    move-result v14

    aput v14, v13, v2

    aput v9, v13, v1

    aput v6, v13, v7

    goto :goto_77

    .line 1947
    :cond_6d
    new-array v13, v8, [F

    iget v14, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    aput v14, v13, v2

    aput v9, v13, v1

    aput v9, v13, v7

    .line 1946
    :goto_77
    invoke-interface {v11, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1948
    iget-object v11, p0, Ldev/flexy/controlcenter/NotifCenter;->stackedScale:Ljava/util/Map;

    iget-object v12, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Float;

    .line 1949
    if-eqz v10, :cond_aa

    iget-object v10, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    if-eqz v10, :cond_aa

    iget v10, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-ne v10, v8, :cond_aa

    .line 1950
    iget-object v10, p0, Ldev/flexy/controlcenter/NotifCenter;->grow:Ljava/util/Map;

    iget-object v12, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    iget-object v5, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v5, v5, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    if-eqz v11, :cond_9c

    invoke-virtual {v11}, Ljava/lang/Float;->floatValue()F

    move-result v6

    :cond_9c
    const/4 v11, 0x4

    new-array v11, v11, [F

    aput v5, v11, v2

    aput v9, v11, v1

    aput v6, v11, v7

    aput v9, v11, v8

    invoke-interface {v10, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1953
    :cond_aa
    :goto_aa
    goto/16 :goto_19

    .line 1954
    :cond_ac
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b6
    :goto_b6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_ca

    .line 1955
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b6

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_b6

    .line 1957
    :cond_ca
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->grow:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 1958
    return-void
.end method

.method private show(ZF)V
    .registers 7

    .line 1202
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Ldev/flexy/controlcenter/NotifCenter;->progress:F

    .line 1203
    const/4 p2, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_ff

    iget-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-nez v2, :cond_ff

    .line 1204
    iput-boolean v1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    .line 1205
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->shownAt:J

    .line 1206
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->openStacks:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 1207
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->expanded:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 1208
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 1209
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {p1, v1}, Landroid/widget/OverScroller;->forceFinished(Z)V

    .line 1210
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 1211
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 1212
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 1213
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 1214
    sget p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 1215
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    .line 1216
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lastFrame:J

    .line 1217
    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lastStep:J

    .line 1218
    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->textAt:J

    .line 1219
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->reload()V

    .line 1220
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->loadCustom()V

    .line 1221
    nop

    .line 1222
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 1223
    instance-of v2, p1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_7a

    .line 1224
    check-cast p1, Landroid/view/ViewGroup;

    .line 1225
    move v2, p2

    :goto_63
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_7a

    .line 1226
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 1227
    if-eq v3, p0, :cond_77

    invoke-virtual {v3}, Landroid/view/View;->getZ()F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1225
    :cond_77
    add-int/lit8 v2, v2, 0x1

    goto :goto_63

    .line 1230
    :cond_7a
    const/high16 p1, 0x40000000    # 2.0f

    add-float/2addr v0, p1

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->setTranslationZ(F)V

    .line 1231
    invoke-virtual {p0, p2}, Ldev/flexy/controlcenter/NotifCenter;->setVisibility(I)V

    .line 1232
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->hideOneUi(Z)V

    .line 1233
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->locate()V

    .line 1234
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->findStatusClock()V

    .line 1235
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->liveBlur()Z

    move-result p1

    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    .line 1236
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    if-eqz p1, :cond_9a

    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->retone()V

    goto :goto_9d

    .line 1237
    :cond_9a
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->capture()V

    .line 1238
    :goto_9d
    sget-object p1, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1239
    sget-object p1, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1240
    sget-boolean p1, Ldev/flexy/controlcenter/NotifCenter;->loggedShow:Z

    if-nez p1, :cond_13a

    .line 1241
    sput-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->loggedShow:Z

    .line 1242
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

    .line 1243
    sget-object p2, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_d7

    const-string p2, "One UI\'s list hidden"

    goto :goto_d9

    :cond_d7
    const-string p2, "no One UI list found"

    :goto_d9
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1244
    sget-object p2, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    if-nez p2, :cond_e4

    const-string p2, ", no listener yet"

    goto :goto_e6

    :cond_e4
    const-string p2, ""

    :goto_e6
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1245
    iget-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter;->clockFound:Z

    if-eqz p2, :cond_f1

    const-string p2, ", clock found"

    goto :goto_f3

    :cond_f1
    const-string p2, ", no status bar clock"

    :goto_f3
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1242
    invoke-static {p1}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto :goto_13a

    .line 1247
    :cond_ff
    if-nez p1, :cond_13a

    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz p1, :cond_13a

    .line 1248
    iput-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    .line 1249
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    add-int/2addr p1, v1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    .line 1250
    const/4 p1, 0x0

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;

    .line 1251
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;

    .line 1252
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    .line 1253
    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->setVisibility(I)V

    .line 1254
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->setTranslationX(F)V

    .line 1255
    invoke-static {p2}, Ldev/flexy/controlcenter/NotifCenter;->hideOneUi(Z)V

    .line 1256
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    if-eqz v0, :cond_125

    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->retone()V

    .line 1257
    :cond_125
    iput-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    .line 1258
    sget-object p2, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1259
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_13b

    .line 1260
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->recycle()V

    .line 1261
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    goto :goto_13b

    .line 1247
    :cond_13a
    :goto_13a
    nop

    .line 1264
    :cond_13b
    :goto_13b
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz p1, :cond_142

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 1265
    :cond_142
    return-void
.end method

.method private shownPos(J)J
    .registers 14

    .line 3579
    invoke-static {}, Ldev/flexy/controlcenter/Media;->position()J

    move-result-wide v0

    .line 3580
    iget-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_d

    .line 3581
    iget-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    goto :goto_42

    .line 3582
    :cond_d
    iget-wide v5, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    cmp-long v2, v5, v3

    if-ltz v2, :cond_42

    .line 3583
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 3584
    iget-wide v7, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result v2

    if-eqz v2, :cond_24

    iget-wide v9, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLetGo:J

    sub-long v9, v5, v9

    goto :goto_25

    :cond_24
    move-wide v9, v3

    :goto_25
    add-long/2addr v7, v9

    .line 3585
    iget-wide v9, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLetGo:J

    sub-long/2addr v5, v9

    const-wide/16 v9, 0x7d0

    cmp-long v2, v5, v9

    if-gtz v2, :cond_3e

    sub-long v5, v0, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    const-wide/16 v9, 0x4b0

    cmp-long v2, v5, v9

    if-gez v2, :cond_3c

    goto :goto_3e

    .line 3588
    :cond_3c
    move-wide v0, v7

    goto :goto_42

    .line 3586
    :cond_3e
    :goto_3e
    const-wide/16 v5, -0x1

    iput-wide v5, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    .line 3591
    :cond_42
    :goto_42
    cmp-long v2, p1, v3

    if-lez v2, :cond_4a

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    :cond_4a
    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method private skipAt(FF)I
    .registers 8

    .line 3470
    const/high16 v0, 0x42c80000    # 100.0f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    cmpg-float p2, p2, v1

    const/4 v0, 0x0

    if-gez p2, :cond_b

    return v0

    .line 3471
    :cond_b
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p2, v1

    .line 3472
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v2, 0x42933333    # 73.6f

    mul-float/2addr v1, v2

    sub-float v1, p2, v1

    sub-float v1, p1, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v4, 0x41f00000    # 30.0f

    mul-float/2addr v3, v4

    cmpg-float v1, v1, v3

    if-gez v1, :cond_29

    const/4 p1, -0x1

    return p1

    .line 3473
    :cond_29
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    add-float/2addr p2, v1

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr p2, v4

    cmpg-float p1, p1, p2

    if-gez p1, :cond_3b

    const/4 p1, 0x1

    return p1

    .line 3474
    :cond_3b
    return v0
.end method

.method private skipButton(Landroid/graphics/Canvas;Ljava/lang/String;FFFIFJ)V
    .registers 20

    .line 3607
    move-object v0, p0

    move-object v7, p1

    move v2, p3

    move v3, p4

    const v1, 0x3b83126f    # 0.004f

    cmpl-float v1, p5, v1

    if-lez v1, :cond_2e

    .line 3608
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3609
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v4, 0x3e19999a    # 0.15f

    mul-float/2addr v4, p5

    mul-float v4, v4, p7

    invoke-static {v4}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 3610
    const/high16 v1, 0x40c00000    # 6.0f

    mul-float/2addr v1, p5

    const/high16 v4, 0x41900000    # 18.0f

    add-float/2addr v1, v4

    iget v4, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v4

    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 3612
    :cond_2e
    nop

    .line 3613
    iget-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-eqz v1, :cond_67

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    move/from16 v4, p6

    if-ne v1, v4, :cond_67

    .line 3614
    iget-wide v4, v0, Ldev/flexy/controlcenter/NotifCenter;->seekFrom:J

    sub-long v4, p8, v4

    long-to-double v4, v4

    const-wide v8, 0x408f400000000000L    # 1000.0

    div-double/2addr v4, v8

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v4, v8

    const-wide v8, 0x3ff999999999999aL    # 1.6

    mul-double/2addr v4, v8

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v1, v4

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v1, v4

    add-float/2addr v1, v4

    .line 3615
    const v4, 0x3ea3d70a    # 0.32f

    mul-float/2addr v1, v4

    const v4, 0x3f2e147b    # 0.68f

    add-float/2addr v1, v4

    mul-float v1, v1, p7

    goto :goto_69

    .line 3617
    :cond_67
    move/from16 v1, p7

    :goto_69
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v8

    .line 3618
    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, p5

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v4

    .line 3619
    const v4, 0x3f7fbe77    # 0.999f

    cmpg-float v4, v5, v4

    if-gez v4, :cond_7e

    invoke-virtual {p1, v5, v5, p3, p4}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 3620
    :cond_7e
    const/high16 v4, 0x420a0000    # 34.5f

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v5

    const/high16 v5, 0x41a00000    # 20.0f

    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v0

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v6

    move-object v0, p1

    move-object v1, p2

    move v2, p3

    move v3, p4

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 3621
    invoke-virtual {p1, v8}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 3622
    return-void
.end method

.method private slideTab(I)V
    .registers 8

    .line 3362
    sget v0, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    const/4 v1, 0x0

    if-eq p1, v0, :cond_10

    .line 3363
    sput p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    .line 3364
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 3365
    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 3366
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z

    .line 3368
    :cond_10
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_19

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 3369
    :cond_19
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 3370
    int-to-float p1, p1

    .line 3371
    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_64

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    .line 3372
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

    .line 3373
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    new-instance v3, Landroid/view/animation/PathInterpolator;

    const v4, 0x3e99999a    # 0.3f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v1, v1, v5}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 3374
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    new-instance v2, Ldev/flexy/controlcenter/NotifCenter$14;

    invoke-direct {v2, p0, v0, p1}, Ldev/flexy/controlcenter/NotifCenter$14;-><init>(Ldev/flexy/controlcenter/NotifCenter;FF)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 3381
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 3382
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3383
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

    .line 2240
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result p0

    .line 2241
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

    .line 1408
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

    .line 1409
    :cond_11
    nop

    .line 1410
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v1, v2, :cond_28

    .line 1411
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1412
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1413
    if-nez v1, :cond_27

    return-object v0

    :cond_27
    move-object p0, v1

    .line 1415
    :cond_28
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-ne v0, p1, :cond_34

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-eq v0, p2, :cond_3f

    .line 1416
    :cond_34
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 1417
    if-eq p1, p0, :cond_3e

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1418
    :cond_3e
    move-object p0, p1

    .line 1420
    :cond_3f
    return-object p0

    .line 1408
    :cond_40
    :goto_40
    return-object v0
.end method

.method private static spring(FFF)F
    .registers 11

    .line 2232
    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_8

    const/high16 p0, -0x40800000    # -1.0f

    return p0

    .line 2233
    :cond_8
    float-to-double v0, p0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    .line 2234
    float-to-double v2, p2

    mul-float p0, p1, p1

    float-to-double v4, p0

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double/2addr v2, v4

    .line 2235
    neg-float p0, p1

    mul-float/2addr p0, p2

    float-to-double v4, p0

    mul-double/2addr v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    .line 2236
    neg-double v4, v4

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    mul-float/2addr p1, p2

    float-to-double p0, p1

    div-double/2addr p0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double/2addr p0, v0

    add-double/2addr v6, p0

    mul-double/2addr v4, v6

    double-to-float p0, v4

    return p0
.end method

.method private squircle(FFFFF)Landroid/graphics/Path;
    .registers 7

    .line 2455
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2456
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->sq:Landroid/graphics/Path;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    invoke-static {p1, p2, p5}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    move-result-object p1

    return-object p1
.end method

.method private standIn()Ldev/flexy/controlcenter/Backdrop$Snapshot;
    .registers 7

    .line 1475
    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Ldev/flexy/controlcenter/Backdrop;->current()Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v1

    .line 1476
    if-eqz v1, :cond_2f

    iget-object v2, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->sharp:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_2f

    iget-object v2, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_2f

    iget-object v2, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->sharp:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_2f

    iget-object v2, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    .line 1477
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_2f

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->shownAt:J
    :try_end_24
    .catchall {:try_start_1 .. :try_end_24} :catchall_30

    const-wide/16 v4, 0x5dc

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v4, v2

    if-gez v2, :cond_2e

    goto :goto_2f

    .line 1480
    :cond_2e
    return-object v1

    .line 1478
    :cond_2f
    :goto_2f
    return-object v0

    .line 1481
    :catchall_30
    move-exception v1

    .line 1482
    return-object v0
.end method

.method private star(Landroid/graphics/Canvas;FFFI)V
    .registers 12

    .line 3016
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 3017
    const/4 v0, 0x0

    :goto_6
    const/16 v1, 0xa

    if-ge v0, v1, :cond_42

    .line 3018
    int-to-double v1, v0

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide/high16 v3, 0x4014000000000000L    # 5.0

    div-double/2addr v1, v3

    const-wide v3, -0x4006de04abbbd2e8L    # -1.5707963267948966

    add-double/2addr v1, v3

    .line 3019
    rem-int/lit8 v3, v0, 0x2

    if-nez v3, :cond_20

    move v3, p4

    goto :goto_24

    :cond_20
    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v3, p4

    .line 3020
    :goto_24
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v3

    add-float/2addr v4, p2

    .line 3021
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v3

    add-float/2addr v1, p3

    .line 3022
    if-nez v0, :cond_3a

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v1}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_3f

    .line 3023
    :cond_3a
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 3017
    :goto_3f
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 3025
    :cond_42
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->close()V

    .line 3026
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3027
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 3028
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    new-instance p5, Landroid/graphics/CornerPathEffect;

    const v0, 0x3e3851ec    # 0.18f

    mul-float/2addr p4, v0

    invoke-direct {p5, p4}, Landroid/graphics/CornerPathEffect;-><init>(F)V

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 3029
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    iget-object p4, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 3030
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 3031
    return-void
.end method

.method private static start(I)F
    .registers 3

    .line 2224
    if-gez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 2225
    :cond_4
    const/16 v0, 0x8

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 2226
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->STARTS:[F

    array-length v0, v0

    if-ge p0, v0, :cond_14

    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->STARTS:[F

    aget p0, v0, p0

    return p0

    .line 2227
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

    const/high16 v1, 0x41a00000    # 20.0f

    mul-float/2addr p0, v1

    add-float/2addr v0, p0

    return v0
.end method

.method private startSeek()V
    .registers 10

    .line 3506
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    if-eqz v0, :cond_73

    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v0, :cond_73

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v0, :cond_73

    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-eqz v0, :cond_11

    goto :goto_73

    .line 3507
    :cond_11
    invoke-static {}, Ldev/flexy/controlcenter/Media;->duration()J

    move-result-wide v0

    .line 3508
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playbackState()Landroid/media/session/PlaybackState;

    move-result-object v2

    .line 3509
    const-wide/16 v3, 0x0

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v5

    goto :goto_23

    :cond_22
    move-wide v5, v3

    .line 3511
    :goto_23
    cmp-long v2, v0, v3

    if-lez v2, :cond_72

    cmp-long v2, v5, v3

    if-eqz v2, :cond_33

    const-wide/16 v7, 0x100

    and-long/2addr v5, v7

    cmp-long v2, v5, v3

    if-nez v2, :cond_33

    goto :goto_72

    .line 3512
    :cond_33
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 3513
    const/4 v2, 0x1

    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    .line 3514
    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->longFired:Z

    .line 3515
    iput-wide v5, p0, Ldev/flexy/controlcenter/NotifCenter;->seekFrom:J

    .line 3516
    iput-wide v5, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLast:J

    .line 3517
    iput-wide v3, p0, Ldev/flexy/controlcenter/NotifCenter;->seekSent:J

    .line 3518
    const/4 v5, 0x0

    iput v5, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLevel:I

    .line 3519
    invoke-static {}, Ldev/flexy/controlcenter/Media;->position()J

    move-result-wide v6

    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    .line 3520
    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    .line 3521
    invoke-virtual {p0, v5}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z

    .line 3522
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekTick:Ljava/lang/Runnable;

    if-nez v0, :cond_64

    .line 3523
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$17;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/NotifCenter$17;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekTick:Ljava/lang/Runnable;

    .line 3530
    :cond_64
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekTick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 3531
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekTick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->post(Ljava/lang/Runnable;)Z

    .line 3532
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3533
    return-void

    .line 3511
    :cond_72
    :goto_72
    return-void

    .line 3506
    :cond_73
    :goto_73
    return-void
.end method

.method private stepRows(J)Z
    .registers 21

    .line 1962
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    iget-wide v3, v0, Ldev/flexy/controlcenter/NotifCenter;->lastStep:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    const/4 v4, 0x0

    if-nez v3, :cond_f

    move v3, v4

    goto :goto_1e

    :cond_f
    iget-wide v5, v0, Ldev/flexy/controlcenter/NotifCenter;->lastStep:J

    sub-long v5, v1, v5

    long-to-float v3, v5

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v3, v5

    const v5, 0x3d03126f    # 0.032f

    invoke-static {v5, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 1963
    :goto_1e
    iput-wide v1, v0, Ldev/flexy/controlcenter/NotifCenter;->lastStep:J

    .line 1964
    nop

    .line 1965
    nop

    .line 1966
    nop

    .line 1967
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v5, v2

    :goto_2b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const v8, 0x41dc28f6    # 27.52f

    const/high16 v9, -0x3c800000    # -256.0f

    const v10, 0x3ecccccd    # 0.4f

    const v11, 0x44898000    # 1100.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x2

    const/4 v14, 0x1

    if-eqz v6, :cond_c2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 1968
    iget-object v15, v0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v7, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v15, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [F

    .line 1969
    if-nez v7, :cond_53

    goto :goto_2b

    .line 1970
    :cond_53
    iget v15, v0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    cmpg-float v11, v15, v11

    if-gez v11, :cond_62

    .line 1971
    iget v6, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    aput v6, v7, v2

    .line 1972
    aput v4, v7, v14

    .line 1973
    aput v12, v7, v13

    .line 1974
    goto :goto_2b

    .line 1976
    :cond_62
    cmpl-float v11, v3, v4

    if-lez v11, :cond_92

    .line 1977
    aget v11, v7, v2

    iget v15, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    sub-float/2addr v11, v15

    mul-float/2addr v9, v11

    aget v11, v7, v14

    mul-float/2addr v8, v11

    sub-float/2addr v9, v8

    .line 1978
    aget v8, v7, v14

    mul-float/2addr v9, v3

    add-float/2addr v8, v9

    aput v8, v7, v14

    .line 1979
    aget v8, v7, v2

    aget v9, v7, v14

    mul-float/2addr v9, v3

    add-float/2addr v8, v9

    aput v8, v7, v2

    .line 1980
    aget v8, v7, v13

    cmpg-float v8, v8, v12

    if-gez v8, :cond_92

    aget v8, v7, v13

    const v9, 0x3e6147ae    # 0.22f

    div-float v9, v3, v9

    add-float/2addr v8, v9

    invoke-static {v12, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    aput v8, v7, v13

    .line 1982
    :cond_92
    aget v8, v7, v2

    iget v9, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    sub-float/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v10

    if-gez v8, :cond_b1

    aget v8, v7, v14

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const/high16 v9, 0x40c00000    # 6.0f

    cmpg-float v8, v8, v9

    if-gez v8, :cond_b1

    .line 1983
    iget v8, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    aput v8, v7, v2

    .line 1984
    aput v4, v7, v14

    .line 1986
    :cond_b1
    aget v8, v7, v2

    iget v6, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    cmpl-float v6, v8, v6

    if-nez v6, :cond_bf

    aget v6, v7, v13

    cmpg-float v6, v6, v12

    if-gez v6, :cond_c0

    :cond_bf
    move v5, v14

    .line 1987
    :cond_c0
    goto/16 :goto_2b

    .line 1988
    :cond_c2
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1bd

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 1989
    iget v7, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v15, 0x3

    if-ne v7, v15, :cond_1b1

    iget-object v7, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    if-nez v7, :cond_e2

    move v11, v10

    const/high16 v16, 0x40c00000    # 6.0f

    goto/16 :goto_1b4

    .line 1990
    :cond_e2
    iget-object v7, v0, Ldev/flexy/controlcenter/NotifCenter;->grow:Ljava/util/Map;

    iget-object v10, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v7, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [F

    .line 1991
    if-eqz v7, :cond_195

    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    cmpg-float v10, v10, v11

    if-gez v10, :cond_fb

    const v11, 0x3ecccccd    # 0.4f

    const/high16 v16, 0x40c00000    # 6.0f

    goto/16 :goto_19a

    .line 1995
    :cond_fb
    cmpl-float v10, v3, v4

    if-lez v10, :cond_136

    .line 1996
    aget v10, v7, v14

    aget v16, v7, v2

    iget-object v11, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v11, v11, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sub-float v16, v16, v11

    mul-float v16, v16, v9

    aget v11, v7, v14

    mul-float/2addr v11, v8

    sub-float v16, v16, v11

    mul-float v16, v16, v3

    add-float v10, v10, v16

    aput v10, v7, v14

    .line 1997
    aget v10, v7, v2

    aget v11, v7, v14

    mul-float/2addr v11, v3

    add-float/2addr v10, v11

    aput v10, v7, v2

    .line 1998
    aget v10, v7, v15

    aget v11, v7, v13

    sub-float/2addr v11, v12

    mul-float/2addr v11, v9

    aget v16, v7, v15

    mul-float v16, v16, v8

    sub-float v11, v11, v16

    mul-float/2addr v11, v3

    add-float/2addr v10, v11

    aput v10, v7, v15

    .line 1999
    aget v10, v7, v13

    aget v11, v7, v15

    mul-float/2addr v11, v3

    add-float/2addr v10, v11

    aput v10, v7, v13

    .line 2001
    :cond_136
    aget v10, v7, v2

    iget-object v11, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v11, v11, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sub-float/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const v11, 0x3ecccccd    # 0.4f

    cmpg-float v10, v10, v11

    if-gez v10, :cond_15d

    aget v10, v7, v14

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const/high16 v16, 0x40c00000    # 6.0f

    cmpg-float v10, v10, v16

    if-gez v10, :cond_15f

    .line 2002
    iget-object v10, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v10, v10, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    aput v10, v7, v2

    .line 2003
    aput v4, v7, v14

    goto :goto_15f

    .line 2001
    :cond_15d
    const/high16 v16, 0x40c00000    # 6.0f

    .line 2005
    :cond_15f
    :goto_15f
    aget v10, v7, v13

    sub-float/2addr v10, v12

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const v17, 0x3b03126f    # 0.002f

    cmpg-float v10, v10, v17

    if-gez v10, :cond_17e

    aget v10, v7, v15

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const v17, 0x3ca3d70a    # 0.02f

    cmpg-float v10, v10, v17

    if-gez v10, :cond_17e

    .line 2006
    aput v12, v7, v13

    .line 2007
    aput v4, v7, v15

    .line 2009
    :cond_17e
    aget v10, v7, v2

    iget-object v6, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v6, v6, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    cmpl-float v6, v10, v6

    if-nez v6, :cond_18e

    aget v6, v7, v13

    cmpl-float v6, v6, v12

    if-eqz v6, :cond_18f

    :cond_18e
    move v5, v14

    .line 2010
    :cond_18f
    move v10, v11

    const v11, 0x44898000    # 1100.0f

    goto/16 :goto_c8

    .line 1991
    :cond_195
    const v11, 0x3ecccccd    # 0.4f

    const/high16 v16, 0x40c00000    # 6.0f

    .line 1992
    :goto_19a
    iget-object v7, v0, Ldev/flexy/controlcenter/NotifCenter;->grow:Ljava/util/Map;

    iget-object v10, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    iget-object v6, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v6, v6, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    const/4 v8, 0x4

    new-array v8, v8, [F

    aput v6, v8, v2

    aput v4, v8, v14

    aput v12, v8, v13

    aput v4, v8, v15

    invoke-interface {v7, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1993
    goto :goto_1b4

    .line 1989
    :cond_1b1
    move v11, v10

    const/high16 v16, 0x40c00000    # 6.0f

    .line 1988
    :goto_1b4
    move v10, v11

    const v8, 0x41dc28f6    # 27.52f

    const v11, 0x44898000    # 1100.0f

    goto/16 :goto_c8

    .line 2011
    :cond_1bd
    return v5
.end method

.method private stepSeek()V
    .registers 11

    .line 3540
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-nez v0, :cond_5

    return-void

    .line 3541
    :cond_5
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v0, :cond_9f

    invoke-static {}, Ldev/flexy/controlcenter/Media;->has()Z

    move-result v0

    if-nez v0, :cond_11

    goto/16 :goto_9f

    .line 3545
    :cond_11
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 3546
    iget-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLast:J

    sub-long v2, v0, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    const v4, 0x3d4ccccd    # 0.05f

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 3547
    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLast:J

    .line 3548
    iget-wide v4, p0, Ldev/flexy/controlcenter/NotifCenter;->seekFrom:J

    sub-long v4, v0, v4

    long-to-float v4, v4

    div-float/2addr v4, v3

    .line 3549
    const/high16 v5, 0x3fc00000    # 1.5f

    cmpg-float v5, v4, v5

    const/4 v6, 0x1

    const/high16 v7, 0x40800000    # 4.0f

    if-gez v5, :cond_37

    const/4 v4, 0x0

    goto :goto_3e

    :cond_37
    cmpg-float v4, v4, v7

    if-gez v4, :cond_3d

    move v4, v6

    goto :goto_3e

    :cond_3d
    const/4 v4, 0x2

    .line 3550
    :goto_3e
    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLevel:I

    if-eq v4, v5, :cond_48

    .line 3551
    iput v4, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLevel:I

    .line 3552
    const/4 v5, 0x4

    invoke-virtual {p0, v5}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z

    .line 3554
    :cond_48
    if-nez v4, :cond_4b

    goto :goto_52

    :cond_4b
    if-ne v4, v6, :cond_50

    const/high16 v7, 0x41000000    # 8.0f

    goto :goto_52

    :cond_50
    const/high16 v7, 0x41800000    # 16.0f

    .line 3555
    :goto_52
    invoke-static {}, Ldev/flexy/controlcenter/Media;->duration()J

    move-result-wide v4

    .line 3556
    iget-wide v8, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    int-to-float v6, v6

    mul-float/2addr v6, v7

    mul-float/2addr v6, v2

    mul-float/2addr v6, v3

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v8, v2

    iput-wide v8, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    .line 3558
    iget-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    const-wide/16 v6, 0x0

    cmp-long v2, v2, v6

    if-gez v2, :cond_70

    iput-wide v6, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    .line 3559
    :cond_70
    cmp-long v2, v4, v6

    if-lez v2, :cond_83

    iget-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    const-wide/16 v8, 0x3e8

    sub-long/2addr v4, v8

    cmp-long v2, v2, v4

    if-lez v2, :cond_83

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    .line 3560
    :cond_83
    iget-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->seekSent:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xc8

    cmp-long v2, v2, v4

    if-ltz v2, :cond_94

    .line 3561
    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekSent:J

    .line 3562
    iget-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Media;->seekTo(J)V

    .line 3564
    :cond_94
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3565
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekTick:Ljava/lang/Runnable;

    const-wide/16 v1, 0x10

    invoke-virtual {p0, v0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3566
    return-void

    .line 3542
    :cond_9f
    :goto_9f
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->stopSeek()V

    .line 3543
    return-void
.end method

.method private stopSeek()V
    .registers 3

    .line 3569
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-nez v0, :cond_5

    return-void

    .line 3570
    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    .line 3571
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekTick:Ljava/lang/Runnable;

    if-eqz v0, :cond_11

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekTick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 3572
    :cond_11
    iget-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Media;->seekTo(J)V

    .line 3573
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLetGo:J

    .line 3574
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3575
    return-void
.end method

.method private static str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1634
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 1635
    :cond_4
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 1636
    if-nez p0, :cond_b

    return-object v0

    .line 1637
    :cond_b
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1638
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

    .line 1919
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr p1, v0

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    return p1
.end method

.method private tap(FF)V
    .registers 10

    .line 3290
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    add-float/2addr p2, v0

    .line 3291
    invoke-direct {p0, p2}, Ldev/flexy/controlcenter/NotifCenter;->rowAt(F)Ldev/flexy/controlcenter/NotifCenter$Row;

    move-result-object v0

    .line 3292
    if-nez v0, :cond_d

    .line 3293
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 3294
    return-void

    .line 3296
    :cond_d
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 3297
    const/4 v2, 0x0

    if-eqz v1, :cond_1d

    aget v1, v1, v2

    goto :goto_1f

    :cond_1d
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    :goto_1f
    sub-float/2addr p2, v1

    .line 3298
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v3, 0x1

    const/high16 v4, 0x3f800000    # 1.0f

    packed-switch v1, :pswitch_data_172

    .line 3348
    :pswitch_28
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 3350
    return-void

    .line 3331
    :pswitch_2c
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    .line 3332
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "stack:"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackId:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3333
    if-eqz p1, :cond_52

    aget p1, p1, v2

    goto :goto_54

    :cond_52
    iget p1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    :goto_54
    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr p1, v5

    const/4 v5, 0x3

    new-array v5, v5, [F

    aput p1, v5, v2

    const/4 p1, 0x0

    aput p1, v5, v3

    const/4 p1, 0x2

    aput v4, v5, p1

    .line 3332
    invoke-interface {p2, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3335
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->openStacks:Ljava/util/Set;

    iget-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackId:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 3336
    const-string p1, "rest"

    iget-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_94

    .line 3337
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->openStacks:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_7c
    :goto_7c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_94

    .line 3338
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    const-string v1, "priority4:"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_7c

    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_7c

    .line 3341
    :cond_94
    iget-object p1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_ae

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->expanded:Ljava/util/Set;

    iget-object p2, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v0, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_9a

    .line 3342
    :cond_ae
    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 3343
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3344
    return-void

    .line 3324
    :pswitch_b4
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->openStacks:Ljava/util/Set;

    iget-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackId:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3325
    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 3326
    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z

    .line 3327
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3328
    return-void

    .line 3313
    :pswitch_c5
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v1, v1, Ldev/flexy/controlcenter/NotifCenter$Item;->textH:F

    add-float/2addr v1, v4

    cmpl-float p2, p2, v1

    if-lez p2, :cond_11f

    iget-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget p2, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v1, v1, Ldev/flexy/controlcenter/NotifCenter$Item;->textH:F

    add-float/2addr v1, v4

    cmpl-float p2, p2, v1

    if-lez p2, :cond_11f

    iget-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object p2, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    .line 3314
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_11f

    .line 3315
    iget-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object p2, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    .line 3316
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/high16 v5, 0x41a00000    # 20.0f

    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v5

    sub-float/2addr v1, v6

    .line 3317
    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    sub-float/2addr p1, v5

    const/high16 v5, 0x41200000    # 10.0f

    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v5

    sub-float/2addr p1, v6

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr p1, v1

    int-to-float v1, p2

    mul-float/2addr p1, v1

    float-to-int p1, p1

    .line 3318
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    sub-int/2addr p2, v3

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Notification$Action;

    invoke-direct {p0, v1, p1}, Ldev/flexy/controlcenter/NotifCenter;->act(Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;)V

    .line 3319
    goto :goto_124

    .line 3320
    :cond_11f
    iget-object p1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->open(Ldev/flexy/controlcenter/NotifCenter$Item;)V

    .line 3322
    :goto_124
    return-void

    .line 3310
    :pswitch_125
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    sub-float/2addr p1, v0

    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->mediaTap(FF)V

    .line 3311
    return-void

    .line 3300
    :pswitch_12c
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v0, 0x3e2e147b    # 0.17f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float/2addr p2, v1

    .line 3301
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v1, 0x423eae14    # 47.67f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v1

    sub-float/2addr v0, v4

    .line 3302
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

    if-ltz v1, :cond_15b

    .line 3303
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->clearAll()V

    goto :goto_170

    .line 3304
    :cond_15b
    cmpl-float v1, p1, p2

    if-ltz v1, :cond_170

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_170

    .line 3305
    add-float/2addr p2, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    cmpg-float p1, p1, p2

    if-gez p1, :cond_16c

    goto :goto_16d

    :cond_16c
    move v2, v3

    :goto_16d
    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/NotifCenter;->setTab(I)V

    .line 3307
    :cond_170
    :goto_170
    return-void

    nop

    :pswitch_data_172
    .packed-switch 0x1
        :pswitch_12c
        :pswitch_125
        :pswitch_c5
        :pswitch_b4
        :pswitch_28
        :pswitch_2c
    .end packed-switch
.end method

.method static tone(Ljava/lang/Object;F)V
    .registers 20

    .line 706
    move-object/from16 v0, p0

    const-string v1, ".."

    const/4 v2, 0x1

    :try_start_5
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/NotifCenter;

    .line 707
    if-eqz v0, :cond_140

    if-eqz v3, :cond_140

    iget-boolean v3, v3, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v3, :cond_140

    sget-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->toneBroken:Z

    if-nez v3, :cond_140

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->mode()I

    move-result v3

    if-eqz v3, :cond_21

    goto/16 :goto_140

    .line 711
    :cond_21
    sget-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->ccBlur:Z

    if-eqz v3, :cond_26

    return-void

    .line 712
    :cond_26
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->toneFields()V

    .line 713
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->toneFrom:[Ljava/lang/reflect/Field;

    array-length v3, v3

    new-array v4, v3, [F

    .line 714
    const/4 v5, 0x0

    move v6, v5

    :goto_30
    const/4 v7, 0x0

    if-ge v6, v3, :cond_40

    sget-object v8, Ldev/flexy/controlcenter/NotifCenter;->toneFrom:[Ljava/lang/reflect/Field;

    aget-object v8, v8, v6

    invoke-virtual {v8, v7}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v7

    aput v7, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_30

    .line 715
    :cond_40
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->toneSnap:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v7}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v3

    .line 716
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    .line 717
    iget v7, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v6, v6, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-float v6, v6

    const v7, 0x43c48000    # 393.0f

    div-float/2addr v6, v7

    .line 718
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

    .line 719
    aget v8, v4, v2

    const/4 v9, 0x2

    aget v10, v4, v9

    const/4 v11, 0x7

    new-array v12, v11, [F

    aput v6, v12, v5

    aput v8, v12, v2

    aput v10, v12, v9

    const/4 v8, 0x3

    const/4 v10, 0x0

    aput v10, v12, v8

    const/4 v13, 0x4

    const/high16 v14, 0x437f0000    # 255.0f

    aput v14, v12, v13

    const/4 v15, 0x5

    aput v10, v12, v15

    const/4 v10, 0x6

    aput v14, v12, v10

    .line 721
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->ncShare()F

    move-result v14

    .line 722
    sub-float/2addr v7, v14

    add-float/2addr v7, v14

    const v10, 0x3a83126f    # 0.001f

    invoke-static {v10, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    div-float/2addr v14, v7

    .line 723
    move v7, v5

    :goto_98
    if-ge v7, v11, :cond_bd

    .line 724
    aget v10, v4, v7

    aget v16, v12, v7

    aget v17, v4, v7

    sub-float v16, v16, v17

    mul-float v16, v16, p1

    add-float v10, v10, v16

    .line 725
    sget-object v16, Ldev/flexy/controlcenter/NotifCenter;->toneTo:[Ljava/lang/reflect/Field;

    aget-object v11, v16, v7

    invoke-virtual {v11, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v11

    .line 726
    sget-object v16, Ldev/flexy/controlcenter/NotifCenter;->toneTo:[Ljava/lang/reflect/Field;

    aget-object v15, v16, v7

    sub-float/2addr v10, v11

    mul-float/2addr v10, v14

    add-float/2addr v11, v10

    invoke-virtual {v15, v0, v11}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 723
    add-int/lit8 v7, v7, 0x1

    const/4 v11, 0x7

    const/4 v15, 0x5

    goto :goto_98

    .line 728
    :cond_bd
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->toneLogged:Z

    if-nez v0, :cond_13f

    .line 729
    sput-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->toneLogged:Z

    .line 730
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "notification center: One UI\'s window blur is the backdrop (radius "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 731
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

    aget v3, v4, v9

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", x "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v3, v4, v8

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v3, v4, v13

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", y "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v3, 0x5

    aget v3, v4, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x6

    aget v1, v4, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 730
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_13f
    .catchall {:try_start_5 .. :try_end_13f} :catchall_141

    .line 738
    :cond_13f
    goto :goto_149

    .line 708
    :cond_140
    :goto_140
    return-void

    .line 735
    :catchall_141
    move-exception v0

    .line 736
    sput-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->toneBroken:Z

    .line 737
    const-string v1, "notification center: window blur, the screen capture instead"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 739
    :goto_149
    return-void
.end method

.method private static toneFields()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 678
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->toneTo:[Ljava/lang/reflect/Field;

    if-eqz v0, :cond_5

    return-void

    .line 679
    :cond_5
    const-string v0, "dev.flexy.controlcenter.SystemBlur"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 680
    const-string v6, "MinY"

    const-string v7, "MaxY"

    const-string v1, "Radius"

    const-string v2, "Saturation"

    const-string v3, "Bias"

    const-string v4, "MinX"

    const-string v5, "MaxX"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    .line 681
    const/4 v2, 0x7

    new-array v3, v2, [Ljava/lang/reflect/Field;

    .line 682
    new-array v4, v2, [Ljava/lang/reflect/Field;

    .line 683
    const/4 v5, 0x0

    :goto_23
    const/4 v6, 0x1

    if-ge v5, v2, :cond_93

    .line 684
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

    .line 685
    invoke-virtual {v7, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 686
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/reflect/Field;

    aput-object v7, v3, v5

    .line 687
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

    .line 688
    aget-object v7, v4, v5

    invoke-virtual {v7, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 689
    aget-object v6, v3, v5

    if-eqz v6, :cond_72

    .line 683
    add-int/lit8 v5, v5, 0x1

    goto :goto_23

    .line 689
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

    .line 691
    :cond_93
    const-string v1, "snapF"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->toneSnap:Ljava/lang/reflect/Field;

    .line 692
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->toneSnap:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 693
    const-string v1, "applied"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->toneApplied:Ljava/lang/reflect/Field;

    .line 694
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->toneApplied:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 695
    sput-object v4, Ldev/flexy/controlcenter/NotifCenter;->toneFrom:[Ljava/lang/reflect/Field;

    .line 696
    sput-object v3, Ldev/flexy/controlcenter/NotifCenter;->toneTo:[Ljava/lang/reflect/Field;

    .line 697
    return-void
.end method

.method static update()V
    .registers 4

    .line 922
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 923
    if-nez v0, :cond_b

    return-void

    .line 928
    :cond_b
    sget-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->enabled:Z

    if-eqz v1, :cond_2d

    sget v1, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_19

    sget v1, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_2d

    :cond_19
    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_2d

    .line 930
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->lockScreenUp()Z

    move-result v1

    if-nez v1, :cond_2d

    .line 931
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_2d

    goto :goto_2e

    :cond_2d
    const/4 v2, 0x0

    .line 932
    :goto_2e
    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    invoke-direct {v0, v2, v1}, Ldev/flexy/controlcenter/NotifCenter;->show(ZF)V

    .line 933
    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter;->follow()V
    :try_end_36
    .catchall {:try_start_0 .. :try_end_36} :catchall_37

    .line 936
    goto :goto_3d

    .line 934
    :catchall_37
    move-exception v0

    .line 935
    const-string v1, "notification center: update"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 937
    :goto_3d
    return-void
.end method

.method private static wanted(Landroid/view/View;Ljava/util/Set;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 1093
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eq v0, v1, :cond_17

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_17

    return v2

    .line 1094
    :cond_17
    sget-object p1, Ldev/flexy/controlcenter/NotifCenter;->HIDE_CLASSES:[Ljava/lang/String;

    array-length v0, p1

    const/4 v1, 0x0

    move v3, v1

    :goto_1c
    if-ge v3, v0, :cond_2a

    aget-object v4, p1, v3

    .line 1095
    invoke-static {p0, v4}, Ldev/flexy/controlcenter/NotifCenter;->kind(Landroid/view/View;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_27

    return v2

    .line 1094
    :cond_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    .line 1097
    :cond_2a
    return v1
.end method

.method private wave(Landroid/graphics/Canvas;FFFJ)V
    .registers 16

    .line 2733
    const v0, 0x404ccccd    # 3.2f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    .line 2734
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    .line 2735
    const/high16 v3, 0x40a00000    # 5.0f

    mul-float/2addr v3, v1

    add-float/2addr v3, v0

    div-float/2addr v3, v2

    sub-float/2addr p2, v3

    .line 2736
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2737
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-direct {p0, p5, p6}, Ldev/flexy/controlcenter/NotifCenter;->waveColor(J)I

    move-result v4

    invoke-static {v4, p4}, Ldev/flexy/controlcenter/NotifCenter;->withAlpha(IF)I

    move-result p4

    invoke-virtual {v3, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 2739
    long-to-double p4, p5

    const-wide v3, 0x408f400000000000L    # 1000.0

    div-double/2addr p4, v3

    iget-boolean p6, p0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-eqz p6, :cond_32

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    goto :goto_34

    :cond_32
    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    :goto_34
    mul-double/2addr p4, v3

    .line 2740
    const/4 p6, 0x0

    :goto_36
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->WAVE:[F

    array-length v3, v3

    if-ge p6, v3, :cond_88

    .line 2741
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

    .line 2742
    sget-object v5, Ldev/flexy/controlcenter/NotifCenter;->WAVE:[F

    aget v5, v5, p6

    float-to-double v5, v5

    mul-double/2addr v5, v3

    double-to-float v3, v5

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 2743
    int-to-float v4, p6

    mul-float/2addr v4, v1

    add-float/2addr v4, p2

    .line 2744
    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    div-float/2addr v3, v2

    sub-float v6, p3, v3

    add-float v7, v4, v0

    add-float/2addr v3, p3

    invoke-virtual {v5, v4, v6, v7, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2745
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    div-float v4, v0, v2

    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2740
    add-int/lit8 p6, p6, 0x1

    goto :goto_36

    .line 2747
    :cond_88
    return-void
.end method

.method private waveColor(J)I
    .registers 10

    .line 2762
    invoke-static {}, Ldev/flexy/controlcenter/Media;->art()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 2763
    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_d

    const/4 v0, 0x0

    .line 2764
    :cond_d
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tintArt:Landroid/graphics/Bitmap;

    const/high16 v2, 0x43e10000    # 450.0f

    if-ne v0, v1, :cond_17

    iget-boolean v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tintSet:Z

    if-nez v1, :cond_45

    .line 2765
    :cond_17
    if-eqz v0, :cond_1e

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->artTint(Landroid/graphics/Bitmap;)I

    move-result v1

    goto :goto_21

    :cond_1e
    const v1, -0x25000c

    .line 2766
    :goto_21
    iget-boolean v3, p0, Ldev/flexy/controlcenter/NotifCenter;->tintSet:Z

    if-nez v3, :cond_28

    .line 2768
    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tintFrom:I

    goto :goto_3c

    .line 2770
    :cond_28
    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->tintFrom:I

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->tintTo:I

    iget-wide v5, p0, Ldev/flexy/controlcenter/NotifCenter;->tintAt:J

    sub-long v5, p1, v5

    long-to-float v5, v5

    div-float/2addr v5, v2

    invoke-static {v5}, Ldev/flexy/controlcenter/NotifCenter;->smooth(F)F

    move-result v5

    invoke-static {v3, v4, v5}, Ldev/flexy/controlcenter/NotifCenter;->mix(IIF)I

    move-result v3

    iput v3, p0, Ldev/flexy/controlcenter/NotifCenter;->tintFrom:I

    .line 2772
    :goto_3c
    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tintTo:I

    .line 2773
    iput-wide p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tintAt:J

    .line 2774
    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tintArt:Landroid/graphics/Bitmap;

    .line 2775
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tintSet:Z

    .line 2777
    :cond_45
    iget-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tintAt:J

    sub-long/2addr p1, v0

    long-to-float p1, p1

    div-float/2addr p1, v2

    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->smooth(F)F

    move-result p1

    .line 2778
    const/high16 p2, 0x3f800000    # 1.0f

    cmpg-float p2, p1, p2

    if-gez p2, :cond_57

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    .line 2779
    :cond_57
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->tintFrom:I

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tintTo:I

    invoke-static {p2, v0, p1}, Ldev/flexy/controlcenter/NotifCenter;->mix(IIF)I

    move-result p1

    return p1
.end method

.method private when(J)Ljava/lang/String;
    .registers 9

    .line 2086
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p1

    .line 2087
    const-wide/32 v2, 0xea60

    cmp-long v4, v0, v2

    if-gez v4, :cond_15

    const-string p1, "\u0441\u0435\u0439\u0447\u0430\u0441"

    const-string p2, "now"

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2088
    :cond_15
    const-wide/32 v4, 0x36ee80

    cmp-long v4, v0, v4

    if-gez v4, :cond_48

    .line 2089
    div-long/2addr v0, v2

    .line 2090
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

    .line 2092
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

    .line 3049
    const/16 v0, 0xff

    invoke-static {p0, v0, v0, v0}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result p0

    return p0
.end method

.method private static withAlpha(IF)I
    .registers 3

    .line 3053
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

    .line 1348
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->worker:Landroid/os/Handler;

    if-nez v0, :cond_1f

    .line 1349
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "notification center backdrop"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->workerThread:Landroid/os/HandlerThread;

    .line 1350
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->workerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 1351
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->workerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->worker:Landroid/os/Handler;

    .line 1353
    :cond_1f
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->worker:Landroid/os/Handler;

    return-object v0
.end method


# virtual methods
.method public computeScroll()V
    .registers 3

    .line 3223
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 3224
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

    .line 3225
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    .line 3227
    :cond_1f
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    .line 2131
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-nez v0, :cond_5

    return-void

    .line 2132
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 2133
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

    .line 2134
    :goto_1e
    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->lastFrame:J

    .line 2135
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

    .line 2136
    :goto_32
    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    add-float/2addr v4, v2

    const v2, 0x44898000    # 1100.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iput v4, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    .line 2137
    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    .line 2138
    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    if-gtz v5, :cond_4c

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->locate()V

    goto :goto_4f

    .line 2139
    :cond_4c
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->place()V

    .line 2140
    :goto_4f
    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    const/4 v6, 0x0

    if-eq v5, v4, :cond_56

    iput-boolean v6, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 2141
    :cond_56
    iget-boolean v4, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    if-eqz v4, :cond_5d

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->reload()V

    .line 2143
    :cond_5d
    iget-boolean v4, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    if-eqz v4, :cond_6b

    invoke-static {}, Ldev/flexy/controlcenter/Symbols;->text()Landroid/graphics/Typeface;

    move-result-object v4

    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsTf:Landroid/graphics/Typeface;

    if-eq v4, v5, :cond_6b

    iput-boolean v6, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 2144
    :cond_6b
    iget-boolean v4, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    if-nez v4, :cond_72

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->layoutRows()V

    .line 2145
    :cond_72
    invoke-direct {p0, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->stepRows(J)Z

    move-result v4

    .line 2146
    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    invoke-direct {p0, p1, v5, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->paint(Landroid/graphics/Canvas;FJ)V

    .line 2147
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    cmpg-float p1, p1, v2

    const/4 v2, 0x1

    if-gez p1, :cond_8a

    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    cmpg-float p1, p1, v3

    if-gez p1, :cond_8a

    move p1, v2

    goto :goto_8b

    :cond_8a
    move p1, v6

    .line 2148
    :goto_8b
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_99

    iget-wide v7, p0, Ldev/flexy/controlcenter/NotifCenter;->bdAt:J

    sub-long/2addr v0, v7

    const-wide/16 v7, 0x78

    cmp-long v0, v0, v7

    if-gez v0, :cond_99

    move v6, v2

    .line 2149
    :cond_99
    if-nez p1, :cond_b2

    if-nez v4, :cond_b2

    if-eqz v6, :cond_a0

    goto :goto_b2

    .line 2151
    :cond_a0
    invoke-static {}, Ldev/flexy/controlcenter/Media;->has()Z

    move-result p1

    if-eqz p1, :cond_b5

    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result p1

    if-eqz p1, :cond_b5

    .line 2152
    const-wide/16 v0, 0x21

    invoke-virtual {p0, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateDelayed(J)V

    goto :goto_b5

    .line 2150
    :cond_b2
    :goto_b2
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    .line 2154
    :cond_b5
    :goto_b5
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 2122
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 2123
    const/4 p1, 0x0

    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 2124
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 2125
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 2126
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_19

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->locate()V

    .line 2127
    :cond_19
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 22

    .line 3068
    move-object/from16 v0, p0

    iget-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    const/4 v2, 0x0

    if-nez v1, :cond_8

    return v2

    .line 3069
    :cond_8
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    if-nez v1, :cond_12

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v1

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    .line 3070
    :cond_12
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 3071
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    .line 3072
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    .line 3073
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    const/4 v5, 0x2

    const/4 v6, 0x3

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v9, 0x1

    packed-switch v3, :pswitch_data_2ec

    .line 3201
    return v9

    .line 3196
    :pswitch_2e
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v1, v5, :cond_3b

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    if-eqz v1, :cond_3b

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    invoke-direct {v0, v1, v8, v2}, Ldev/flexy/controlcenter/NotifCenter;->settle(Ljava/lang/String;FZ)V

    .line 3197
    :cond_3b
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v1, v7, :cond_44

    sget v1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->slideTab(I)V

    .line 3198
    :cond_44
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 3199
    return v9

    .line 3105
    :pswitch_48
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    sub-float/2addr v1, v3

    .line 3106
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->downY:F

    sub-float v3, v4, v3

    .line 3108
    iget-boolean v10, v0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-eqz v10, :cond_54

    return v9

    .line 3109
    :cond_54
    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    if-eqz v10, :cond_6f

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v10

    iget v11, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v10, v10, v11

    if-gtz v10, :cond_6c

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v10

    iget v11, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v10, v10, v11

    if-lez v10, :cond_6f

    .line 3110
    :cond_6c
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->releaseSkip()V

    .line 3112
    :cond_6f
    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v10, :cond_c3

    iget-object v10, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    if-eqz v10, :cond_c3

    iget-object v10, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v10, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-ne v10, v9, :cond_c3

    .line 3113
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v10

    iget v11, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v10, v10, v11

    if-lez v10, :cond_c3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v10

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v11

    cmpl-float v10, v10, v11

    if-lez v10, :cond_c3

    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    iget v11, v0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v12, 0x3e2e147b    # 0.17f

    iget v13, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v13, v12

    add-float/2addr v11, v13

    cmpl-float v10, v10, v11

    if-ltz v10, :cond_c3

    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    iget v11, v0, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v12, 0x423eae14    # 47.67f

    iget v13, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v13, v12

    sub-float/2addr v11, v13

    cmpg-float v10, v10, v11

    if-gtz v10, :cond_c3

    .line 3116
    iput v7, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 3117
    iget-object v10, v0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    if-eqz v10, :cond_bc

    iget-object v10, v0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v10}, Landroid/animation/ValueAnimator;->cancel()V

    .line 3118
    :cond_bc
    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    iput v10, v0, Ldev/flexy/controlcenter/NotifCenter;->tabFrom:F

    .line 3119
    invoke-direct {v0, v9}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    .line 3121
    :cond_c3
    iget-object v10, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    if-eqz v10, :cond_e0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v10

    iget v11, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v10, v10, v11

    if-gtz v10, :cond_db

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v10

    iget v11, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v10, v10, v11

    if-lez v10, :cond_e0

    .line 3122
    :cond_db
    iget-object v10, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    invoke-virtual {v0, v10}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 3124
    :cond_e0
    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v10, v7, :cond_fc

    .line 3125
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->tabFrom:F

    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->segSpan()F

    move-result v3

    div-float/2addr v1, v3

    add-float/2addr v2, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v8, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 3126
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3127
    return v9

    .line 3129
    :cond_fc
    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v10, :cond_18a

    .line 3130
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v10

    iget v11, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v10, v10, v11

    if-lez v10, :cond_138

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v10

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const v12, 0x3f99999a    # 1.2f

    mul-float/2addr v11, v12

    cmpl-float v10, v10, v11

    if-lez v10, :cond_138

    iget-object v10, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    if-eqz v10, :cond_138

    iget-object v10, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v10, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-eq v10, v6, :cond_12a

    iget-object v10, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v10, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-ne v10, v7, :cond_138

    .line 3133
    :cond_12a
    iput v5, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 3134
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    iput-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    .line 3135
    invoke-direct {v0, v9}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    goto :goto_180

    .line 3136
    :cond_138
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v7

    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v7, v7, v10

    if-lez v7, :cond_172

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v7

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v7, v7, v10

    if-ltz v7, :cond_172

    .line 3139
    iget v7, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    cmpl-float v7, v7, v8

    if-lez v7, :cond_168

    cmpg-float v3, v3, v8

    if-gez v3, :cond_161

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    iget v7, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    cmpg-float v3, v3, v7

    if-gez v3, :cond_168

    goto :goto_167

    :cond_161
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    cmpl-float v3, v3, v8

    if-lez v3, :cond_168

    :goto_167
    move v2, v9

    .line 3141
    :cond_168
    if-eqz v2, :cond_16c

    move v2, v9

    goto :goto_16d

    :cond_16c
    move v2, v6

    :goto_16d
    iput v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 3142
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    goto :goto_17f

    .line 3143
    :cond_172
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_17f

    .line 3145
    iput v6, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    goto :goto_180

    .line 3143
    :cond_17f
    :goto_17f
    nop

    .line 3147
    :goto_180
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v2, v6, :cond_18a

    .line 3148
    iput-boolean v9, v0, Ldev/flexy/controlcenter/NotifCenter;->passOn:Z

    .line 3149
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 3150
    return v9

    .line 3153
    :cond_18a
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v2, v9, :cond_1a7

    .line 3154
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    sub-float v3, v4, v3

    sub-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v8, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 3155
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    .line 3156
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    goto :goto_1ca

    .line 3157
    :cond_1a7
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v2, v5, :cond_1ca

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    if-eqz v2, :cond_1ca

    .line 3158
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 3159
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    iget-boolean v2, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v2, :cond_1bc

    goto :goto_1c0

    :cond_1bc
    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v1, v2

    :goto_1c0
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3160
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3162
    :cond_1ca
    :goto_1ca
    return v9

    .line 3165
    :pswitch_1cb
    iget-boolean v3, v0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-eqz v3, :cond_1d6

    .line 3166
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->stopSeek()V

    .line 3167
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 3168
    return v9

    .line 3170
    :cond_1d6
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    const/16 v6, 0x3e8

    invoke-virtual {v3, v6}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 3171
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v3}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v3

    .line 3172
    iget-object v6, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v6}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v6

    .line 3173
    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v10, v9, :cond_21a

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v10

    iget v11, v0, Ldev/flexy/controlcenter/NotifCenter;->flingMin:F

    cmpl-float v10, v10, v11

    if-lez v10, :cond_21a

    .line 3174
    iget-object v11, v0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v13

    neg-float v1, v6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v15

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    .line 3175
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v19

    .line 3174
    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-virtual/range {v11 .. v19}, Landroid/widget/OverScroller;->fling(IIIIIIII)V

    .line 3176
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    goto/16 :goto_29b

    .line 3177
    :cond_21a
    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v6, v5, :cond_26d

    iget-object v5, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    if-eqz v5, :cond_26d

    .line 3178
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-ne v2, v7, :cond_262

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    if-eqz v2, :cond_262

    .line 3179
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 3180
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v4, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_23b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_257

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 3181
    iget-object v6, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v6, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    if-eq v5, v6, :cond_256

    iget-boolean v6, v5, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v6, :cond_256

    iget-object v5, v5, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3182
    :cond_256
    goto :goto_23b

    .line 3183
    :cond_257
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->alsoGone:Ljava/util/Map;

    iget-object v5, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v5, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v5, v5, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v4, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3185
    :cond_262
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v4, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    sub-float/2addr v1, v4

    invoke-direct {v0, v2, v1, v3}, Ldev/flexy/controlcenter/NotifCenter;->release(Ldev/flexy/controlcenter/NotifCenter$Item;FF)V

    goto :goto_29b

    .line 3186
    :cond_26d
    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v5, v7, :cond_28e

    .line 3187
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v4, 0x43960000    # 300.0f

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    cmpl-float v1, v1, v5

    if-lez v1, :cond_284

    cmpl-float v1, v3, v8

    if-lez v1, :cond_28a

    move v2, v9

    goto :goto_28a

    :cond_284
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 3188
    :cond_28a
    :goto_28a
    invoke-direct {v0, v2}, Ldev/flexy/controlcenter/NotifCenter;->slideTab(I)V

    goto :goto_29a

    .line 3189
    :cond_28e
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v2, :cond_29a

    iget-boolean v2, v0, Ldev/flexy/controlcenter/NotifCenter;->longFired:Z

    if-nez v2, :cond_29a

    .line 3190
    invoke-direct {v0, v1, v4}, Ldev/flexy/controlcenter/NotifCenter;->tap(FF)V

    goto :goto_29b

    .line 3189
    :cond_29a
    :goto_29a
    nop

    .line 3192
    :goto_29b
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 3193
    return v9

    .line 3075
    :pswitch_29f
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v3, v9}, Landroid/widget/OverScroller;->forceFinished(Z)V

    .line 3076
    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    .line 3077
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter;->downY:F

    .line 3078
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    .line 3079
    iput v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 3080
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    add-float/2addr v3, v4

    invoke-direct {v0, v3}, Ldev/flexy/controlcenter/NotifCenter;->rowAt(F)Ldev/flexy/controlcenter/NotifCenter$Row;

    move-result-object v3

    iput-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 3081
    const/4 v3, 0x0

    iput-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    .line 3082
    iput-boolean v2, v0, Ldev/flexy/controlcenter/NotifCenter;->longFired:Z

    .line 3083
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    if-nez v2, :cond_2c5

    .line 3084
    new-instance v2, Ldev/flexy/controlcenter/NotifCenter$12;

    invoke-direct {v2, v0}, Ldev/flexy/controlcenter/NotifCenter$12;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    iput-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    .line 3097
    :cond_2c5
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 3098
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    if-eqz v2, :cond_2de

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-ne v2, v6, :cond_2de

    .line 3099
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v3

    int-to-long v5, v3

    invoke-virtual {v0, v2, v5, v6}, Ldev/flexy/controlcenter/NotifCenter;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3101
    :cond_2de
    invoke-direct {v0, v1, v4}, Ldev/flexy/controlcenter/NotifCenter;->pressSkip(FF)V

    .line 3102
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    cmpl-float v1, v1, v8

    if-lez v1, :cond_2ea

    invoke-direct {v0, v9}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    .line 3103
    :cond_2ea
    return v9

    nop

    :pswitch_data_2ec
    .packed-switch 0x0
        :pswitch_29f
        :pswitch_1cb
        :pswitch_48
        :pswitch_2e
    .end packed-switch
.end method
