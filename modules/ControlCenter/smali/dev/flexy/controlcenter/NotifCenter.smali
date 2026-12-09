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

.field private static final BANK_PKG:[Ljava/lang/String;

.field private static final BANK_TEXT:[Ljava/lang/String;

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

.field private static final HOME_COMMIT:F = 44.0f

.field private static final HOME_GAP:F = 8.0f

.field private static final HOME_H:F = 5.0f

.field private static final HOME_W:F = 134.0f

.field private static final HOME_ZONE:F = 34.0f

.field private static final ICON:F = 37.4f

.field private static final ICON_X:F = 14.14f

.field private static final ITEM_GAP:F = 7.3f

.field private static final LABEL_BASE:F = 20.75f

.field private static final LABEL_PT:F = 13.0f

.field private static final LENS_SHADER:Ljava/lang/String; = "uniform shader content;\nuniform float4 box;\nuniform float rad;\nuniform float lensH;\nuniform float lensA;\nhalf4 main(float2 p) {\n    float2 c = (box.xy + box.zw) * 0.5;\n    float2 hs = (box.zw - box.xy) * 0.5;\n    float2 d = p - c;\n    float2 q = abs(d) - (hs - float2(rad));\n    float2 s = float2(d.x < 0.0 ? -1.0 : 1.0, d.y < 0.0 ? -1.0 : 1.0);\n    float2 qo = max(q, float2(0.0));\n    float e = rad - length(qo) - min(max(q.x, q.y), 0.0);\n    float2 g;\n    if (q.x > 0.0 || q.y > 0.0) g = normalize(qo) * s;\n    else g = q.x > q.y ? float2(s.x, 0.0) : float2(0.0, s.y);\n    float t = 1.0 - clamp(e / lensH, 0.0, 1.0);\n    float k = lensA * (1.0 - sqrt(max(1.0 - t * t, 0.0)));\n    return content.eval(p + g * k);\n}\n"

.field private static final LINE:F = 17.9f

.field private static final LISTENER:Ljava/lang/String; = "com.android.systemui.statusbar.NotificationListener"

.field private static final MAIN:Landroid/os/Handler;

.field private static final MARGIN_L:F = 13.33f

.field private static final MARGIN_R:F = 13.67f

.field private static final MAX_COLUMN:F = 520.0f

.field private static final MEDIA_FILL:I = 0x30d2d2d2

.field private static final MEDIA_H:F = 156.98f

.field private static final MEDIA_R:F = 24.0f

.field private static final M_BAR:I = 0x6

.field private static final M_DONE:I = 0x7

.field private static final M_HOME:I = 0x8

.field private static final M_IGNORE:I = 0x3

.field private static final M_NONE:I = 0x0

.field private static final M_PAGE:I = 0x5

.field private static final M_SCROLL:I = 0x1

.field private static final M_SWIPE:I = 0x2

.field private static final M_TAB:I = 0x4

.field private static final NOTHING:Landroid/graphics/Rect;

.field private static final OPEN_LINES:I = 0xe

.field private static final PILL_SHORT:F = 1.9f

.field private static final PILL_X:F = 2.1f

.field private static final PILL_Y:F = 2.3f

.field private static final PRESS_ARM_MS:J = 0x46L

.field private static final PRESS_LIFT_PT:F = 20.0f

.field private static final PRESS_MIN_MS:J = 0xdcL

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

.field private static final TRACE_FIELDS:[Ljava/lang/String;

.field private static final TRACE_REFL:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private static final TRACK_FILL:F = 0.27f

.field private static final TUCK:F = 110.0f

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

.field private static final forcedUser:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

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

.field private static final others:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation
.end field

.field private static owning:Z

.field private static registered:Z

.field private static scannedAt:J

.field private static scannedState:I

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

.field private static traceLast:J

.field private static traceN:I

.field private static traceUntil:J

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

.field private final badgeFade:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;"
        }
    .end annotation
.end field

.field private badgeN:I

.field private badgeText:Landroid/graphics/Paint;

.field private bandAnim:Landroid/animation/ValueAnimator;

.field private barDown:Z

.field private barFrac:F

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

.field private closeAnim:Landroid/animation/ValueAnimator;

.field private closeBase:F

.field private closeLift:F

.field private closeOut:Z

.field private closeSent:Z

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

.field private downCaught:Z

.field private downEmpty:Z

.field private downRawX:F

.field private downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

.field private downX:F

.field private downY:F

.field private dragKey:Ljava/lang/String;

.field private dragScroll:F

.field private final edgeAt:Landroid/graphics/Matrix;

.field private edgeFor:F

.field private edgeLip:Landroid/graphics/LinearGradient;

.field private final edgePaint:Landroid/graphics/Paint;

.field private edgeRim:Landroid/graphics/LinearGradient;

.field private edgeShadow:Landroid/graphics/LinearGradient;

.field private final emerging:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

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

.field private final holdUntil:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private homeAnim:Landroid/animation/ValueAnimator;

.field private homeDown:Z

.field private homeLift:F

.field private final homePaint:Landroid/graphics/Paint;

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

.field private iconsOnly:Z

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

.field private lensEffect:Landroid/graphics/RenderEffect;

.field private lensKey:J

.field private final lensNodes:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/graphics/RenderNode;",
            ">;"
        }
    .end annotation
.end field

.field private lensShader:Landroid/graphics/RuntimeShader;

.field private lensUsed:I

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

.field private moveLensEffect:Landroid/graphics/RenderEffect;

.field private moveLensKey:J

.field private moveLensShader:Landroid/graphics/RuntimeShader;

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

.field private pageAnim:Landroid/animation/ValueAnimator;

.field private pageBusy:Z

.field private pageDrag:Z

.field private pageOff:F

.field private pageTx:F

.field private passOn:Z

.field private final path:Landroid/graphics/Path;

.field private pressBack:F

.field private pressDown:Z

.field private pressDownAt:J

.field private pressFwd:F

.field private pressFx:F

.field private pressFy:F

.field private pressGlow:Landroid/graphics/Paint;

.field private pressGvx:F

.field private pressGvy:F

.field private pressGx:F

.field private pressGy:F

.field private pressKey:Ljava/lang/String;

.field private pressLastNs:J

.field private pressLift:F

.field private pressLiftV:F

.field private pressSpread:F

.field private pressSpreadV:F

.field private pressUpAt:J

.field private final prevCards:Landroid/graphics/Path;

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

.field private scrubbing:Z

.field private seekFrom:J

.field private seekHold:Ljava/lang/Runnable;

.field private seekLast:J

.field private seekLetGo:J

.field private seekLevel:I

.field private seekPos:J

.field private seekSent:J

.field private seekTick:Ljava/lang/Runnable;

.field private seeking:Z

.field private final settling:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/animation/ValueAnimator;",
            ">;"
        }
    .end annotation
.end field

.field private shown:Z

.field private shownAt:J

.field private skipDown:I

.field private final slop:F

.field private final small:Landroid/text/TextPaint;

.field private final song:Landroid/text/TextPaint;

.field private final sq:Landroid/graphics/Path;

.field private final sqPart:Landroid/graphics/Path;

.field private final sqRect:Landroid/graphics/RectF;

.field private final stackPrev:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final stackPromo:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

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

.field private final staticShapes:Landroid/graphics/Path;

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

.field private swipeBase:F

.field private t:F

.field private tabAnim:Landroid/animation/ValueAnimator;

.field private tabFresh:Z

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
    .registers 109

    .line 106
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->ccBlur:Z

    .line 107
    const-string v1, "content://dev.flexy.controlcenter.settings"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->SETTINGS:Landroid/net/Uri;

    .line 108
    nop

    .line 109
    const-string v1, "content://dev.flexy.controlcenter.settings/haptic"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->VALUES:Landroid/net/Uri;

    .line 111
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    .line 112
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->NOTHING:Landroid/graphics/Rect;

    .line 113
    new-instance v1, Landroid/view/animation/PathInterpolator;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3e4ccccd    # 0.2f

    invoke-direct {v1, v4, v2, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->EASE:Landroid/view/animation/PathInterpolator;

    .line 190
    const/4 v1, 0x3

    new-array v2, v1, [F

    fill-array-data v2, :array_230

    sput-object v2, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    .line 191
    new-array v1, v1, [F

    fill-array-data v1, :array_23a

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->STACK_SCALE:[F

    .line 206
    const/4 v1, 0x6

    new-array v1, v1, [F

    fill-array-data v1, :array_244

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->WAVE:[F

    .line 242
    const/16 v1, 0x9

    new-array v2, v1, [F

    fill-array-data v2, :array_254

    sput-object v2, Ldev/flexy/controlcenter/NotifCenter;->DIM_AT:[F

    .line 243
    new-array v1, v1, [F

    fill-array-data v1, :array_26a

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->DIM_BY:[F

    .line 271
    const/4 v1, 0x7

    new-array v1, v1, [F

    fill-array-data v1, :array_280

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->STARTS:[F

    .line 287
    new-instance v1, Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    .line 288
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->host:Ljava/lang/ref/WeakReference;

    .line 289
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    .line 291
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->hidden:Ljava/util/ArrayList;

    .line 313
    const/4 v1, -0x1

    sput v1, Ldev/flexy/controlcenter/NotifCenter;->scannedState:I

    .line 320
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->others:Ljava/util/ArrayList;

    .line 322
    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->enabled:Z

    .line 327
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->SAID:Ljava/util/Set;

    .line 331
    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$1;

    invoke-direct {v1}, Ldev/flexy/controlcenter/NotifCenter$1;-><init>()V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->CHANGED:Ljava/lang/Runnable;

    .line 1034
    const/4 v1, 0x2

    new-array v2, v1, [I

    sput-object v2, Ldev/flexy/controlcenter/NotifCenter;->AT_WIN:[I

    .line 1035
    new-array v1, v1, [I

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    .line 1245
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

    .line 1253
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

    .line 1983
    const-string v107, "paylib"

    const-string v108, "wero"

    const-string v2, "bank"

    const-string v3, "sber"

    const-string v4, "tinkoff"

    const-string v5, "tbank"

    const-string v6, "alfa"

    const-string v7, "vtb"

    const-string v8, "raiffeisen"

    const-string v9, "gazprom"

    const-string v10, "sovcom"

    const-string v11, "pochta"

    const-string v12, "psb"

    const-string v13, "rosbank"

    const-string v14, "otkritie"

    const-string v15, "mkb"

    const-string v16, "revolut"

    const-string v17, "monzo"

    const-string v18, "n26"

    const-string v19, "paypal"

    const-string v20, "wallet"

    const-string v21, "gpay"

    const-string v22, "samsungpay"

    const-string v23, "samsung.android.spay"

    const-string v24, "mir.pay"

    const-string v25, "mirpay"

    const-string v26, "payment"

    const-string v27, "kaspi"

    const-string v28, "monobank"

    const-string v29, "privat24"

    const-string v30, "boursorama"

    const-string v31, "creditagricole"

    const-string v32, "societegenerale"

    const-string v33, "bnp"

    const-string v34, "bpce"

    const-string v35, "caisse"

    const-string v36, "hsbc"

    const-string v37, "barclays"

    const-string v38, "chase"

    const-string v39, "capitalone"

    const-string v40, "amex"

    const-string v41, "mastercard"

    const-string v42, "visa"

    const-string v43, "yoomoney"

    const-string v44, "qiwi"

    const-string v45, "binance"

    const-string v46, "sberbank"

    const-string v47, "sberbankmobile"

    const-string v48, "sbolonline"

    const-string v49, "ru.sber"

    const-string v50, "tcsbank"

    const-string v51, "ru.tinkoff"

    const-string v52, "tbank"

    const-string v53, "ru.tbank"

    const-string v54, "alfabank"

    const-string v55, "alfa.mobile"

    const-string v56, "ru.alfabank"

    const-string v57, "alfa-bank"

    const-string v58, "alfamobile"

    const-string v59, "labanquepostale"

    const-string v60, "banquepostale"

    const-string v61, "fr.laposte"

    const-string v62, "mabanque"

    const-string v63, "bnpparibas"

    const-string v64, "bnpp"

    const-string v65, "fr.lcl"

    const-string v66, ".lcl."

    const-string v67, "cm_cic"

    const-string v68, "creditmutuel"

    const-string v69, "fr.cic"

    const-string v70, ".cic."

    const-string v71, "credit-agricole"

    const-string v72, "ca.mobile"

    const-string v73, "fr.ca."

    const-string v74, "caissedepargne"

    const-string v75, "banquepopulaire"

    const-string v76, "banque"

    const-string v77, "fr.bred"

    const-string v78, ".bred."

    const-string v79, "hellobank"

    const-string v80, "fortuneo"

    const-string v81, "monabanq"

    const-string v82, "orangebank"

    const-string v83, "orange.bank"

    const-string v84, "nickel"

    const-string v85, "lydia"

    const-string v86, "bforbank"

    const-string v87, "boursobank"

    const-string v88, "ing.mobile"

    const-string v89, "fr.ing"

    const-string v90, "axabanque"

    const-string v91, "arkea"

    const-string v92, "creditdunord"

    const-string v93, "socgen"

    const-string v94, "sg.mobile"

    const-string v95, "cmb."

    const-string v96, "cmso"

    const-string v97, "cmmc"

    const-string v98, "cmne"

    const-string v99, "cmcic"

    const-string v100, "ccf"

    const-string v101, "qonto"

    const-string v102, "shine"

    const-string v103, "ma-banque"

    const-string v104, "cetelem"

    const-string v105, "franfinance"

    const-string v106, "younited"

    filled-new-array/range {v2 .. v108}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->BANK_PKG:[Ljava/lang/String;

    .line 2001
    const-string v24, "withdrawal"

    const-string v25, "\u0441\u043d\u044f\u0442\u0438\u0435"

    const-string v2, "\u0441\u043f\u0438\u0441\u0430\u043d"

    const-string v3, "\u0437\u0430\u0447\u0438\u0441\u043b\u0435\u043d"

    const-string v4, "\u043f\u043e\u043a\u0443\u043f\u043a"

    const-string v5, "\u043e\u043f\u043b\u0430\u0442"

    const-string v6, "\u043f\u0435\u0440\u0435\u0432\u043e\u0434"

    const-string v7, "\u043f\u043e\u043f\u043e\u043b\u043d\u0435\u043d"

    const-string v8, "\u0431\u0430\u043b\u0430\u043d\u0441"

    const-string v9, "\u043f\u043e \u043a\u0430\u0440\u0442\u0435"

    const-string v10, "\u043a\u0430\u0440\u0442\u0430 *"

    const-string v11, "\u043a\u0430\u0440\u0442\u044b *"

    const-string v12, "\u043a\u0430\u0440\u0442\u043e\u0439"

    const-string v13, "transaction"

    const-string v14, "debit"

    const-string v15, "credit card"

    const-string v16, "purchase"

    const-string v17, "payment"

    const-string v18, "paiement"

    const-string v19, "achat"

    const-string v20, "virement"

    const-string v21, "carte "

    const-string v22, "d\u00e9bit"

    const-string v23, "cr\u00e9dit"

    filled-new-array/range {v2 .. v25}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->BANK_TEXT:[Ljava/lang/String;

    .line 2122
    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->customStale:Z

    .line 4216
    const-string v10, "rowsCatch"

    const-string v11, "page"

    const-string v2, "prog"

    const-string v3, "progV"

    const-string v4, "expansion"

    const-string v5, "slide"

    const-string v6, "tracking"

    const-string v7, "catchUp"

    const-string v8, "pullNew"

    const-string v9, "presentedF"

    filled-new-array/range {v2 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->TRACE_FIELDS:[Ljava/lang/String;

    .line 4218
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->TRACE_REFL:Ljava/util/Map;

    .line 4740
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->forcedUser:Ljava/util/Map;

    return-void

    nop

    :array_230
    .array-data 4
        0x420151ec    # 32.33f
        0x42767ae1    # 61.62f
        0x42895c29    # 68.68f
    .end array-data

    :array_23a
    .array-data 4
        0x3f733333    # 0.95f
        0x3f666666    # 0.9f
        0x3f59999a    # 0.85f
    .end array-data

    :array_244
    .array-data 4
        0x40a00000    # 5.0f
        0x41500000    # 13.0f
        0x41a80000    # 21.0f
        0x412b3333    # 10.7f
        0x41880000    # 17.0f
        0x40e00000    # 7.0f
    .end array-data

    :array_254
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

    :array_26a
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

    :array_280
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

    .line 789
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 385
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    .line 386
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    .line 387
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    .line 388
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    .line 417
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->homePaint:Landroid/graphics/Paint;

    .line 499
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->edgePaint:Landroid/graphics/Paint;

    .line 502
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->edgeAt:Landroid/graphics/Matrix;

    .line 603
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->settling:Ljava/util/Map;

    .line 606
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    .line 608
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    .line 610
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->prevCards:Landroid/graphics/Path;

    .line 624
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressSpread:F

    .line 627
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->holdUntil:Ljava/util/Map;

    .line 628
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    .line 630
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->stackPrev:Ljava/util/Map;

    .line 631
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->stackPromo:Ljava/util/Map;

    .line 633
    iput-boolean v1, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    .line 636
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->openStacks:Ljava/util/Set;

    .line 638
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->expanded:Ljava/util/Set;

    .line 640
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->alsoGone:Ljava/util/Map;

    .line 641
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->labels:Ljava/util/Map;

    .line 655
    const/high16 v0, 0x40300000    # 2.75f

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    .line 660
    const/4 v0, 0x2

    new-array v2, v0, [I

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->loc:[I

    .line 689
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->dimAt:Landroid/graphics/Matrix;

    .line 712
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    .line 728
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    .line 729
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    .line 730
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    .line 731
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    .line 732
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    .line 733
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    .line 734
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    .line 735
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    .line 736
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    .line 737
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    .line 738
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    .line 739
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    .line 740
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    .line 741
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    .line 742
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    .line 743
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    .line 744
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    .line 745
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    .line 746
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;

    .line 747
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    .line 748
    const-string v1, ""

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    .line 749
    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    .line 757
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsFor:F

    .line 764
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->grow:Ljava/util/Map;

    .line 766
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->stackedScale:Ljava/util/Map;

    .line 772
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->badgeFade:Ljava/util/Map;

    .line 779
    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$4;

    invoke-direct {v1, p0}, Ldev/flexy/controlcenter/NotifCenter$4;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    .line 2120
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;

    .line 2121
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->customStamps:Ljava/util/HashMap;

    .line 2338
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->emerging:Ljava/util/Set;

    .line 2340
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->staticShapes:Landroid/graphics/Path;

    .line 2966
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->glows:Ljava/util/HashMap;

    .line 2968
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->sq:Landroid/graphics/Path;

    .line 2969
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->sqPart:Landroid/graphics/Path;

    .line 2970
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    .line 3234
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->lensNodes:Ljava/util/ArrayList;

    .line 3586
    const v1, -0x25000c

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tintFrom:I

    .line 3587
    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tintTo:I

    .line 790
    new-instance v1, Landroid/widget/OverScroller;

    invoke-direct {v1, p1}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    .line 791
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 792
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    .line 793
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->flingMin:F

    .line 794
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setVisibility(I)V

    .line 795
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setWillNotDraw(Z)V

    .line 796
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->setImportantForAccessibility(I)V

    .line 797
    sget p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 798
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 799
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 800
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 801
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 802
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->registerSymbols()V

    .line 803
    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 102
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$100(Ldev/flexy/controlcenter/NotifCenter;)Z
    .registers 1

    .line 102
    iget-boolean p0, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    return p0
.end method

.method static synthetic access$1002(Z)Z
    .registers 1

    .line 102
    sput-boolean p0, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    return p0
.end method

.method static synthetic access$1100(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 2

    .line 102
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$1200()V
    .registers 0

    .line 102
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->guard()V

    return-void
.end method

.method static synthetic access$1302(Z)Z
    .registers 1

    .line 102
    sput-boolean p0, Ldev/flexy/controlcenter/NotifCenter;->customStale:Z

    return p0
.end method

.method static synthetic access$1400(Landroid/content/Context;)V
    .registers 1

    .line 102
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->readSetting(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1500()V
    .registers 0

    .line 102
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->retone()V

    return-void
.end method

.method static synthetic access$1600(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .registers 3

    .line 102
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->software(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1700(Landroid/graphics/Bitmap;)Z
    .registers 1

    .line 102
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->black(Landroid/graphics/Bitmap;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1800(Ldev/flexy/controlcenter/NotifCenter;)I
    .registers 1

    .line 102
    iget p0, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    return p0
.end method

.method static synthetic access$1902(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .line 102
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$200(Ldev/flexy/controlcenter/NotifCenter;)V
    .registers 1

    .line 102
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->reload()V

    return-void
.end method

.method static synthetic access$2002(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .line 102
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$2102(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .line 102
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$2200(Ldev/flexy/controlcenter/NotifCenter;)J
    .registers 3

    .line 102
    iget-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bdAt:J

    return-wide v0
.end method

.method static synthetic access$2202(Ldev/flexy/controlcenter/NotifCenter;J)J
    .registers 3

    .line 102
    iput-wide p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdAt:J

    return-wide p1
.end method

.method static synthetic access$2300()Z
    .registers 1

    .line 102
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->loggedCapture:Z

    return v0
.end method

.method static synthetic access$2302(Z)Z
    .registers 1

    .line 102
    sput-boolean p0, Ldev/flexy/controlcenter/NotifCenter;->loggedCapture:Z

    return p0
.end method

.method static synthetic access$2400(Ldev/flexy/controlcenter/NotifCenter;)J
    .registers 3

    .line 102
    iget-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->shownAt:J

    return-wide v0
.end method

.method static synthetic access$2500(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/HashMap;
    .registers 1

    .line 102
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$2600(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/HashMap;
    .registers 1

    .line 102
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->customStamps:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$2700(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;
    .registers 1

    .line 102
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2800(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/List;
    .registers 1

    .line 102
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2900(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 2

    .line 102
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->icon(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3000(Ldev/flexy/controlcenter/NotifCenter;)I
    .registers 1

    .line 102
    iget p0, p0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    return p0
.end method

.method static synthetic access$302(Ldev/flexy/controlcenter/NotifCenter;Z)Z
    .registers 2

    .line 102
    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    return p1
.end method

.method static synthetic access$3100(Ldev/flexy/controlcenter/NotifCenter;)Ldev/flexy/controlcenter/NotifCenter$Row;
    .registers 1

    .line 102
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    return-object p0
.end method

.method static synthetic access$3200(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Set;
    .registers 1

    .line 102
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->expanded:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$3302(Ldev/flexy/controlcenter/NotifCenter;Z)Z
    .registers 2

    .line 102
    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->longFired:Z

    return p1
.end method

.method static synthetic access$3402(Ldev/flexy/controlcenter/NotifCenter;Z)Z
    .registers 2

    .line 102
    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    return p1
.end method

.method static synthetic access$3500(Ldev/flexy/controlcenter/NotifCenter;J)V
    .registers 3

    .line 102
    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->traceFrame(J)V

    return-void
.end method

.method static synthetic access$3600()J
    .registers 2

    .line 102
    sget-wide v0, Ldev/flexy/controlcenter/NotifCenter;->traceUntil:J

    return-wide v0
.end method

.method static synthetic access$3700()V
    .registers 0

    .line 102
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->replayControlCenter()V

    return-void
.end method

.method static synthetic access$3800(Ldev/flexy/controlcenter/NotifCenter;J)V
    .registers 3

    .line 102
    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->watchControlCenter(J)V

    return-void
.end method

.method static synthetic access$3900(Ldev/flexy/controlcenter/NotifCenter;F)V
    .registers 2

    .line 102
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setPageTx(F)V

    return-void
.end method

.method static synthetic access$400(Ldev/flexy/controlcenter/NotifCenter;F)V
    .registers 2

    .line 102
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setHomeLift(F)V

    return-void
.end method

.method static synthetic access$4000(Ldev/flexy/controlcenter/NotifCenter;)F
    .registers 1

    .line 102
    iget p0, p0, Ldev/flexy/controlcenter/NotifCenter;->pageTx:F

    return p0
.end method

.method static synthetic access$4100(Ldev/flexy/controlcenter/NotifCenter;)V
    .registers 1

    .line 102
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->switchToControlCenter()V

    return-void
.end method

.method static synthetic access$4202(Ldev/flexy/controlcenter/NotifCenter;Z)Z
    .registers 2

    .line 102
    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->pageDrag:Z

    return p1
.end method

.method static synthetic access$4302(Ldev/flexy/controlcenter/NotifCenter;Z)Z
    .registers 2

    .line 102
    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->pageBusy:Z

    return p1
.end method

.method static synthetic access$4402(Ldev/flexy/controlcenter/NotifCenter;F)F
    .registers 2

    .line 102
    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    return p1
.end method

.method static synthetic access$4500(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;
    .registers 1

    .line 102
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$4600(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;
    .registers 1

    .line 102
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->settling:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$4700(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Set;
    .registers 1

    .line 102
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$4800(Ljava/lang/String;)V
    .registers 1

    .line 102
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4900(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;
    .registers 1

    .line 102
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->alsoGone:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$500(Ldev/flexy/controlcenter/NotifCenter;F)V
    .registers 2

    .line 102
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setCloseLift(F)V

    return-void
.end method

.method static synthetic access$5002(Ldev/flexy/controlcenter/NotifCenter;F)F
    .registers 2

    .line 102
    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    return p1
.end method

.method static synthetic access$5100(Ldev/flexy/controlcenter/NotifCenter;)V
    .registers 1

    .line 102
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->startSeek()V

    return-void
.end method

.method static synthetic access$5200(Ldev/flexy/controlcenter/NotifCenter;)V
    .registers 1

    .line 102
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->stepSeek()V

    return-void
.end method

.method static synthetic access$5300(Ldev/flexy/controlcenter/NotifCenter;Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;Landroid/app/RemoteInput;Ljava/lang/CharSequence;Z)V
    .registers 6

    .line 102
    invoke-direct/range {p0 .. p5}, Ldev/flexy/controlcenter/NotifCenter;->sendReply(Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;Landroid/app/RemoteInput;Ljava/lang/CharSequence;Z)V

    return-void
.end method

.method static synthetic access$600()Landroid/os/Handler;
    .registers 1

    .line 102
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$702(Landroid/service/notification/NotificationListenerService;)Landroid/service/notification/NotificationListenerService;
    .registers 1

    .line 102
    sput-object p0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    return-object p0
.end method

.method static synthetic access$800()V
    .registers 0

    .line 102
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->changed()V

    return-void
.end method

.method static synthetic access$900(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 102
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->route(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method private act(Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;)V
    .registers 12

    .line 5448
    invoke-static {p2}, Ldev/flexy/controlcenter/NotifCenter;->freeText(Landroid/app/Notification$Action;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 5449
    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->reply(Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;)V

    .line 5450
    return-void

    .line 5452
    :cond_a
    iget-object v1, p2, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    .line 5453
    nop

    .line 5455
    :try_start_d
    invoke-virtual {v1}, Landroid/app/PendingIntent;->isActivity()Z

    move-result p2
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_12

    .line 5458
    goto :goto_14

    .line 5456
    :catchall_12
    move-exception p2

    .line 5457
    const/4 p2, 0x0

    .line 5459
    :goto_14
    const/4 v0, 0x1

    if-eqz p2, :cond_1b

    .line 5460
    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->send(Landroid/app/PendingIntent;)V

    goto :goto_39

    .line 5463
    :cond_1b
    :try_start_1b
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object p2

    .line 5464
    invoke-virtual {p2, v0}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 5466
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

    .line 5469
    goto :goto_39

    .line 5467
    :catchall_33
    move-exception p2

    .line 5468
    const-string v1, "notification center: action"

    invoke-static {v1, p2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 5471
    :goto_39
    iget-boolean p2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->autoCancel:Z

    if-eqz p2, :cond_46

    iget-boolean p2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz p2, :cond_46

    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V

    .line 5472
    :cond_46
    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    .line 5473
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 5474
    return-void
.end method

.method private static actionSaysLiked(Landroid/media/session/PlaybackState$CustomAction;)Z
    .registers 3

    .line 3789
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

    .line 3790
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

    .line 3791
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

    .line 3792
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

    .line 3793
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

    .line 3790
    :goto_81
    return p0
.end method

.method private add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F
    .registers 8

    .line 2325
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$Row;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$Row;-><init>()V

    .line 2326
    iput p1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    .line 2327
    iput-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    .line 2328
    iput p3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    .line 2329
    iput p4, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 2330
    iput p5, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    .line 2331
    iput-object p6, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 2332
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2333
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

    .line 2265
    move-object v7, p0

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 2266
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 2267
    iget-object v3, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2268
    if-nez v3, :cond_2a

    .line 2269
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 2270
    iget-object v4, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2272
    :cond_2a
    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2273
    goto :goto_a

    .line 2274
    :cond_2e
    nop

    .line 2275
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

    .line 2276
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Ljava/util/List;

    .line 2277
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

    .line 2278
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

    .line 2279
    nop

    .line 2280
    iput-boolean v9, v7, Ldev/flexy/controlcenter/NotifCenter;->lyAny:Z

    .line 2281
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    const/4 v13, 0x0

    if-le v0, v9, :cond_ef

    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->openStacks:Ljava/util/Set;

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ef

    .line 2282
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$Row;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$Row;-><init>()V

    .line 2283
    const/4 v1, 0x4

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    .line 2284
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

    .line 2285
    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    add-int/lit8 v3, v1, 0x1

    iput v3, v7, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    .line 2286
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 2287
    invoke-interface {v10, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/NotifCenter$Item;

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 2288
    iput-object v10, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    .line 2289
    iput-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackId:Ljava/lang/String;

    .line 2290
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v9

    const/4 v2, 0x3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 2291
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

    .line 2292
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2293
    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v0, v4

    .line 2294
    move v1, v13

    goto/16 :goto_3b

    .line 2296
    :cond_ef
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v9, :cond_16f

    .line 2297
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$Row;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$Row;-><init>()V

    .line 2298
    const/4 v1, 0x6

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    .line 2299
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

    .line 2300
    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    add-int/lit8 v3, v1, 0x1

    iput v3, v7, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    .line 2301
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 2302
    const/high16 v1, 0x42080000    # 34.0f

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v1

    iput v3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    .line 2303
    invoke-interface {v10, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/NotifCenter$Item;

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 2304
    iput-object v10, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    .line 2305
    iput-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackId:Ljava/lang/String;

    .line 2306
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2307
    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v4, v0

    .line 2308
    move v0, v4

    move v14, v13

    :goto_139
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v1

    if-ge v14, v1, :cond_16c

    .line 2309
    if-lez v14, :cond_145

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v12

    add-float/2addr v0, v1

    :cond_145
    move v4, v0

    .line 2310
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

    .line 2308
    add-int/lit8 v14, v14, 0x1

    goto :goto_139

    .line 2312
    :cond_16c
    move v1, v13

    goto/16 :goto_3b

    .line 2314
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

    .line 2315
    move v1, v13

    goto/16 :goto_3b

    .line 2316
    :cond_195
    return v0
.end method

.method private addSquircle(Landroid/graphics/Path;FFFFF)V
    .registers 8

    .line 2979
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2980
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->sqPart:Landroid/graphics/Path;

    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    invoke-static {p2, p3, p6}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    .line 2981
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

    .line 2260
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

    .line 2261
    :cond_22
    const/4 p0, 0x1

    return p0
.end method

.method private static approach(FFFF)F
    .registers 5

    .line 5215
    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_6

    return p0

    .line 5216
    :cond_6
    neg-float p2, p2

    div-float/2addr p2, p3

    float-to-double p2, p2

    invoke-static {p2, p3}, Ljava/lang/Math;->exp(D)D

    move-result-wide p2

    double-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    sub-float/2addr p3, p2

    .line 5217
    sub-float p2, p1, p0

    mul-float/2addr p2, p3

    add-float/2addr p0, p2

    .line 5218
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

    .line 3873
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

    .line 3874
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

    .line 3629
    move-object/from16 v0, p0

    .line 3630
    const v1, -0x25000c

    :try_start_5
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    const/4 v4, 0x0

    if-ne v2, v3, :cond_17

    .line 3631
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 3632
    if-nez v2, :cond_18

    return v1

    .line 3630
    :cond_17
    move-object v2, v0

    .line 3635
    :cond_18
    const/16 v3, 0x18

    const/4 v5, 0x1

    invoke-static {v2, v3, v3, v5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 3636
    const/16 v14, 0x240

    new-array v15, v14, [I

    .line 3637
    const/16 v12, 0x18

    const/16 v13, 0x18

    const/4 v8, 0x0

    const/16 v9, 0x18

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v6, v3

    move-object v7, v15

    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 3638
    if-eq v3, v2, :cond_36

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 3639
    :cond_36
    if-eq v2, v0, :cond_3b

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 3640
    :cond_3b
    const/4 v0, 0x3

    new-array v2, v0, [F

    .line 3641
    const/16 v3, 0x24

    new-array v6, v3, [F

    .line 3642
    new-array v7, v3, [F

    .line 3643
    new-array v8, v3, [F

    .line 3644
    new-array v9, v3, [F

    .line 3645
    nop

    .line 3646
    nop

    .line 3647
    nop

    .line 3648
    nop

    .line 3649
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

    .line 3650
    ushr-int/lit8 v14, v10, 0x18

    const/16 v0, 0x80

    if-ge v14, v0, :cond_65

    goto :goto_cc

    .line 3651
    :cond_65
    shr-int/lit8 v0, v10, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 3652
    shr-int/lit8 v14, v10, 0x8

    and-int/lit16 v14, v14, 0xff

    .line 3653
    and-int/lit16 v10, v10, 0xff

    .line 3654
    invoke-static {v0, v14, v10, v2}, Landroid/graphics/Color;->RGBToHSV(III[F)V

    .line 3655
    add-float v12, v12, v19

    .line 3656
    aget v19, v2, v20

    add-float v19, v19, v18

    .line 3657
    int-to-float v0, v0

    mul-float v18, v0, v19

    add-float v13, v13, v18

    .line 3658
    int-to-float v14, v14

    mul-float v18, v14, v19

    add-float v16, v16, v18

    .line 3659
    int-to-float v10, v10

    mul-float v19, v19, v10

    add-float v17, v17, v19

    .line 3660
    aget v18, v2, v20

    const v19, 0x3e23d70a    # 0.16f

    cmpg-float v18, v18, v19

    if-ltz v18, :cond_cc

    aget v18, v2, v5

    const v19, 0x3e0f5c29    # 0.14f

    cmpg-float v18, v18, v19

    if-gez v18, :cond_9a

    goto :goto_cc

    .line 3661
    :cond_9a
    aget v18, v2, v5

    aget v19, v2, v5

    mul-float v18, v18, v19

    aget v19, v2, v20

    mul-float v18, v18, v19

    .line 3662
    aget v19, v2, v4

    const/high16 v20, 0x41200000    # 10.0f

    div-float v4, v19, v20

    float-to-int v4, v4

    const/16 v5, 0x23

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 3663
    aget v5, v6, v4

    add-float v5, v5, v18

    aput v5, v6, v4

    .line 3664
    aget v5, v7, v4

    mul-float v0, v0, v18

    add-float/2addr v5, v0

    aput v5, v7, v4

    .line 3665
    aget v0, v8, v4

    mul-float v14, v14, v18

    add-float/2addr v0, v14

    aput v0, v8, v4

    .line 3666
    aget v0, v9, v4

    mul-float v10, v10, v18

    add-float/2addr v0, v10

    aput v0, v9, v4

    .line 3649
    :cond_cc
    :goto_cc
    add-int/lit8 v11, v11, 0x1

    const/4 v0, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/16 v14, 0x240

    goto/16 :goto_53

    .line 3668
    :cond_d5
    cmpg-float v0, v12, v19

    if-gez v0, :cond_da

    return v1

    .line 3669
    :cond_da
    nop

    .line 3670
    nop

    .line 3671
    const/4 v0, -0x1

    move v4, v0

    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_e0
    const/high16 v10, 0x3f000000    # 0.5f

    if-ge v2, v3, :cond_ff

    .line 3672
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

    .line 3673
    cmpl-float v10, v11, v5

    if-lez v10, :cond_fc

    .line 3674
    nop

    .line 3675
    move v4, v2

    move v5, v11

    .line 3671
    :cond_fc
    move/from16 v2, v21

    goto :goto_e0

    .line 3678
    :cond_ff
    const/4 v2, 0x3

    new-array v2, v2, [F

    .line 3679
    if-ltz v4, :cond_18a

    const v11, 0x3ca3d70a    # 0.02f

    mul-float/2addr v12, v11

    cmpg-float v5, v5, v12

    if-gez v5, :cond_10e

    goto/16 :goto_18a

    .line 3689
    :cond_10e
    nop

    .line 3690
    nop

    .line 3691
    nop

    .line 3692
    nop

    .line 3693
    const/4 v5, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_116
    const/4 v14, 0x1

    if-gt v0, v14, :cond_13c

    .line 3694
    add-int v14, v4, v0

    add-int/2addr v14, v3

    rem-int/2addr v14, v3

    .line 3695
    if-nez v0, :cond_122

    move/from16 v15, v19

    goto :goto_123

    :cond_122
    move v15, v10

    .line 3696
    :goto_123
    aget v16, v6, v14

    mul-float v16, v16, v15

    add-float v11, v11, v16

    .line 3697
    aget v16, v7, v14

    mul-float v16, v16, v15

    add-float v5, v5, v16

    .line 3698
    aget v16, v8, v14

    mul-float v16, v16, v15

    add-float v12, v12, v16

    .line 3699
    aget v14, v9, v14

    mul-float/2addr v14, v15

    add-float/2addr v13, v14

    .line 3693
    add-int/lit8 v0, v0, 0x1

    goto :goto_116

    .line 3701
    :cond_13c
    div-float/2addr v5, v11

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v0

    div-float/2addr v12, v11

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v3

    div-float/2addr v13, v11

    .line 3702
    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 3701
    invoke-static {v0, v3, v4, v2}, Landroid/graphics/Color;->RGBToHSV(III[F)V

    .line 3703
    const/4 v0, 0x1

    aget v3, v2, v0

    const v4, 0x3f4ccccd    # 0.8f

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    aput v3, v2, v0

    .line 3704
    aget v0, v2, v20

    const v3, 0x3f6b851f    # 0.92f

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    aput v0, v2, v20

    .line 3707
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

    .line 3708
    const/4 v0, 0x1

    aget v3, v2, v0

    const v5, 0x3f6147ae    # 0.88f

    mul-float/2addr v3, v5

    aput v3, v2, v0

    .line 3707
    add-int/lit8 v4, v4, 0x1

    goto :goto_166

    .line 3710
    :cond_185
    invoke-static {v2}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    return v0

    .line 3681
    :cond_18a
    :goto_18a
    nop

    .line 3682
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

    .line 3683
    :cond_1aa
    div-float/2addr v13, v10

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v0

    div-float v16, v16, v10

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v3

    div-float v17, v17, v10

    .line 3684
    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 3683
    invoke-static {v0, v3, v4, v2}, Landroid/graphics/Color;->RGBToHSV(III[F)V

    .line 3685
    const/4 v0, 0x1

    aget v3, v2, v0

    const v4, 0x3df5c28f    # 0.12f

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    aput v3, v2, v0

    .line 3686
    const v0, 0x3f6e147b    # 0.93f

    aput v0, v2, v20

    .line 3687
    invoke-static {v2}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0
    :try_end_1d3
    .catchall {:try_start_5 .. :try_end_1d3} :catchall_1d4

    return v0

    .line 3711
    :catchall_1d4
    move-exception v0

    .line 3712
    return v1
.end method

.method static attach(Landroid/view/ViewGroup;)V
    .registers 4

    .line 1100
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 1101
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eq v1, v2, :cond_24

    .line 1102
    :cond_14
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;-><init>(Landroid/content/Context;)V

    .line 1103
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    .line 1105
    :cond_24
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eq v1, p0, :cond_53

    .line 1106
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3b

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1107
    :cond_3b
    new-instance v1, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1108
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->constrain(Landroid/view/View;)V

    .line 1109
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$8;

    invoke-direct {v1}, Ldev/flexy/controlcenter/NotifCenter$8;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 1118
    :cond_53
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->host:Ljava/lang/ref/WeakReference;

    .line 1119
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->observe(Landroid/content/Context;)V

    .line 1120
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->update()V
    :try_end_64
    .catchall {:try_start_0 .. :try_end_64} :catchall_65

    .line 1123
    goto :goto_6b

    .line 1121
    :catchall_65
    move-exception p0

    .line 1122
    const-string v0, "notification center: attach"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1124
    :goto_6b
    return-void
.end method

.method private static away(Landroid/view/View;)F
    .registers 2

    .line 309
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

.method private bandBack(F)Z
    .registers 8

    .line 4492
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_9

    move v0, v1

    goto :goto_16

    :cond_9
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_14

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    goto :goto_16

    :cond_14
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 4493
    :goto_16
    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    cmpl-float v2, v0, v2

    if-nez v2, :cond_1e

    const/4 p1, 0x0

    return p1

    .line 4494
    :cond_1e
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->bandAnim:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_27

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->bandAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    .line 4495
    :cond_27
    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 4496
    nop

    .line 4497
    const/4 v3, 0x2

    new-array v3, v3, [F

    fill-array-data v3, :array_6c

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    iput-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->bandAnim:Landroid/animation/ValueAnimator;

    .line 4498
    sub-float v3, v0, v2

    .line 4499
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x3f000000    # 0.5f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_50

    neg-float p1, p1

    div-float/2addr p1, v3

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 v1, -0x3de00000    # -40.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 4500
    :cond_50
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bandAnim:Landroid/animation/ValueAnimator;

    const v3, 0x3eb033ac

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {p1, v3, v4, v1}, Ldev/flexy/controlcenter/Motion;->spring(Landroid/animation/ValueAnimator;FFF)V

    .line 4501
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bandAnim:Landroid/animation/ValueAnimator;

    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$19;

    invoke-direct {v1, p0, v2, v0}, Ldev/flexy/controlcenter/NotifCenter$19;-><init>(Ldev/flexy/controlcenter/NotifCenter;FF)V

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 4508
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bandAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 4509
    const/4 p1, 0x1

    return p1

    nop

    :array_6c
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private bandExtent()F
    .registers 4

    .line 4462
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float/2addr v0, v1

    const/high16 v1, 0x43480000    # 200.0f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method private bandOver()I
    .registers 3

    .line 4467
    const/high16 v0, 0x41e00000    # 28.0f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private banded(F)F
    .registers 5

    .line 4472
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->bandExtent()F

    move-result v0

    .line 4473
    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gez v1, :cond_e

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/Motion;->rubber(FF)F

    move-result p1

    return p1

    .line 4474
    :cond_e
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    cmpl-float v1, p1, v1

    if-lez v1, :cond_1f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    sub-float/2addr p1, v2

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/Motion;->rubber(FF)F

    move-result p1

    add-float/2addr v1, p1

    return v1

    .line 4475
    :cond_1f
    return p1
.end method

.method private static bank(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 9

    .line 2008
    sget-object p0, Ldev/flexy/controlcenter/NotifCenter;->BANK_PKG:[Ljava/lang/String;

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    const/4 v3, 0x1

    if-ge v2, v0, :cond_14

    aget-object v4, p0, v2

    .line 2009
    invoke-virtual {p3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_11

    return v3

    .line 2008
    :cond_11
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 2011
    :cond_14
    const-string p0, "msg"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6f

    const-string p0, "email"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6f

    iget-object p0, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 2012
    const-string p2, "android.messages"

    invoke-virtual {p0, p2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2f

    goto :goto_6f

    .line 2015
    :cond_2f
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string p3, "android.title"

    invoke-static {p2, p3}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string p2, "android.text"

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 2016
    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 2017
    sget-object p1, Ldev/flexy/controlcenter/NotifCenter;->BANK_TEXT:[Ljava/lang/String;

    array-length p2, p1

    move p3, v1

    :goto_60
    if-ge p3, p2, :cond_6e

    aget-object v0, p1, p3

    .line 2018
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6b

    return v3

    .line 2017
    :cond_6b
    add-int/lit8 p3, p3, 0x1

    goto :goto_60

    .line 2020
    :cond_6e
    return v1

    .line 2013
    :cond_6f
    :goto_6f
    return v1
.end method

.method private barAt(FF)Z
    .registers 8

    .line 5040
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    const/4 v1, 0x0

    if-eqz v0, :cond_6f

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_6f

    invoke-static {}, Ldev/flexy/controlcenter/Media;->has()Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_6f

    .line 5041
    :cond_13
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 5042
    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    add-float/2addr p2, v2

    if-eqz v0, :cond_27

    aget v0, v0, v1

    goto :goto_2b

    :cond_27
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    :goto_2b
    sub-float/2addr p2, v0

    .line 5043
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    sub-float/2addr p1, v0

    .line 5044
    const v0, 0x425847ae    # 54.07f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v0, v3

    sub-float/2addr v2, v0

    cmpl-float v0, p1, v2

    if-ltz v0, :cond_6e

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const v2, 0x4257147b    # 53.77f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v2

    sub-float/2addr v0, v4

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_6e

    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v0, 0x42ad6666    # 86.7f

    mul-float/2addr p1, v0

    const/high16 v2, 0x41800000    # 16.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    sub-float/2addr p1, v3

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_6e

    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x41600000    # 14.0f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    add-float/2addr p1, v2

    cmpg-float p1, p2, p1

    if-gtz p1, :cond_6e

    const/4 v1, 0x1

    :cond_6e
    return v1

    .line 5040
    :cond_6f
    :goto_6f
    return v1
.end method

.method private beginBar()Z
    .registers 10

    .line 5050
    invoke-static {}, Ldev/flexy/controlcenter/Media;->duration()J

    move-result-wide v0

    .line 5051
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playbackState()Landroid/media/session/PlaybackState;

    move-result-object v2

    .line 5052
    const-wide/16 v3, 0x0

    if-eqz v2, :cond_11

    invoke-virtual {v2}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v5

    goto :goto_12

    :cond_11
    move-wide v5, v3

    .line 5053
    :goto_12
    cmp-long v2, v0, v3

    if-lez v2, :cond_5f

    cmp-long v2, v5, v3

    if-eqz v2, :cond_22

    const-wide/16 v7, 0x100

    and-long/2addr v5, v7

    cmp-long v2, v5, v3

    if-nez v2, :cond_22

    goto :goto_5f

    .line 5054
    :cond_22
    invoke-direct {p0, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->shownPos(J)J

    move-result-wide v2

    long-to-float v2, v2

    long-to-float v0, v0

    div-float/2addr v2, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->barFrac:F

    .line 5055
    const/4 v1, 0x6

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 5056
    const/4 v1, 0x1

    iput-boolean v1, p0, Ldev/flexy/controlcenter/NotifCenter;->longFired:Z

    .line 5057
    iput-boolean v1, p0, Ldev/flexy/controlcenter/NotifCenter;->scrubbing:Z

    .line 5058
    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->barFrac:F

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-long v2, v0

    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    .line 5059
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->releaseSkip()V

    .line 5060
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    if-eqz v0, :cond_54

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 5061
    :cond_54
    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    .line 5062
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z

    .line 5063
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 5064
    return v1

    .line 5053
    :cond_5f
    :goto_5f
    const/4 v0, 0x0

    return v0
.end method

.method private beginPage(Landroid/view/MotionEvent;)V
    .registers 4

    .line 4198
    const-string v0, "page swipe"

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->startTrace(Ljava/lang/String;)V

    .line 4199
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pageDrag:Z

    .line 4200
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->downRawX:F

    sub-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pageOff:F

    .line 4201
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pageAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pageAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 4202
    :cond_1a
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->movePage(Landroid/view/MotionEvent;)V

    .line 4203
    return-void
.end method

.method private static black(Landroid/graphics/Bitmap;)Z
    .registers 9

    .line 1723
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 1724
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 1725
    const/4 v2, 0x1

    move v3, v2

    :goto_a
    const/16 v4, 0x8

    if-ge v3, v4, :cond_2b

    .line 1726
    move v5, v2

    :goto_f
    if-ge v5, v4, :cond_28

    .line 1727
    add-int/lit8 v6, v0, -0x1

    mul-int/2addr v6, v5

    div-int/2addr v6, v4

    add-int/lit8 v7, v1, -0x1

    mul-int/2addr v7, v3

    div-int/2addr v7, v4

    invoke-virtual {p0, v6, v7}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v6

    .line 1728
    const v7, 0xf0f0f0

    and-int/2addr v6, v7

    if-eqz v6, :cond_25

    const/4 p0, 0x0

    return p0

    .line 1726
    :cond_25
    add-int/lit8 v5, v5, 0x1

    goto :goto_f

    .line 1725
    :cond_28
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 1731
    :cond_2b
    return v2
.end method

.method static blurShare(F)F
    .registers 4

    .line 906
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 907
    if-eqz v0, :cond_2b

    iget-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v1, :cond_2b

    sget-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->toneBroken:Z

    if-nez v1, :cond_2b

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->mode()I

    move-result v1

    if-eqz v1, :cond_19

    goto :goto_2b

    .line 911
    :cond_19
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->ncShare()F

    move-result v1

    add-float/2addr v1, p0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->closeK()F

    move-result p0
    :try_end_28
    .catchall {:try_start_0 .. :try_end_28} :catchall_2c

    sub-float/2addr v2, p0

    mul-float/2addr v1, v2

    return v1

    .line 907
    :cond_2b
    :goto_2b
    return p0

    .line 912
    :catchall_2c
    move-exception v0

    .line 913
    return p0
.end method

.method private static cancel(Ljava/lang/String;)V
    .registers 3

    .line 4810
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    .line 4811
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->cancelAsShade(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    .line 4812
    :cond_9
    if-nez v0, :cond_c

    return-void

    .line 4814
    :cond_c
    :try_start_c
    invoke-virtual {v0, p0}, Landroid/service/notification/NotificationListenerService;->cancelNotification(Ljava/lang/String;)V
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_10

    .line 4817
    goto :goto_16

    .line 4815
    :catchall_10
    move-exception p0

    .line 4816
    const-string v0, "notification center: dismiss"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 4818
    :goto_16
    return-void
.end method

.method private static cancelAsShade(Ljava/lang/String;)Z
    .registers 17

    .line 4769
    move-object/from16 v1, p0

    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->forcedUser:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, [Ljava/lang/Object;

    .line 4770
    const/4 v3, 0x0

    .line 4794
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 4770
    if-nez v2, :cond_13

    return v3

    .line 4772
    :cond_13
    :try_start_13
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 4773
    const-string v5, "getService"

    const-class v6, Ljava/lang/String;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v5, "statusbar"

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v0, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 4774
    const-string v5, "com.android.internal.statusbar.IStatusBarService$Stub"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 4775
    const-string v7, "asInterface"

    const-class v8, Landroid/os/IBinder;

    filled-new-array {v8}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v5, v6, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 4776
    nop

    .line 4777
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v7, v0
    :try_end_54
    .catchall {:try_start_13 .. :try_end_54} :catchall_e1

    move v8, v3

    move-object v9, v6

    :goto_56
    const-string v10, "onNotificationClear"

    if-ge v8, v7, :cond_6a

    :try_start_5a
    aget-object v11, v0, v8

    .line 4778
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_67

    move-object v9, v11

    .line 4777
    :cond_67
    add-int/lit8 v8, v8, 0x1

    goto :goto_56

    .line 4780
    :cond_6a
    if-eqz v9, :cond_db

    .line 4781
    invoke-virtual {v9}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    .line 4782
    array-length v0, v7

    new-array v8, v0, [Ljava/lang/Object;

    .line 4783
    nop

    .line 4784
    nop

    .line 4785
    move v10, v3

    move v11, v10

    move v12, v11

    :goto_78
    array-length v0, v7

    const/4 v13, 0x1

    if-ge v10, v0, :cond_d7

    .line 4786
    aget-object v0, v7, v10

    const-class v14, Ljava/lang/String;

    if-ne v0, v14, :cond_8e

    .line 4787
    add-int/lit8 v0, v11, 0x1

    if-nez v11, :cond_89

    aget-object v11, v2, v3

    goto :goto_8a

    :cond_89
    move-object v11, v1

    :goto_8a
    aput-object v11, v8, v10

    move v11, v0

    goto :goto_d3

    .line 4788
    :cond_8e
    aget-object v0, v7, v10

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v0, v14, :cond_a8

    .line 4789
    add-int/lit8 v0, v12, 0x1

    if-nez v12, :cond_9b

    aget-object v12, v2, v13

    goto :goto_a4

    :cond_9b
    const/4 v12, 0x2

    if-ne v0, v12, :cond_9f

    goto :goto_a0

    :cond_9f
    move v13, v3

    :goto_a0
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    :goto_a4
    aput-object v12, v8, v10
    :try_end_a6
    .catchall {:try_start_5a .. :try_end_a6} :catchall_e1

    move v12, v0

    goto :goto_d3

    .line 4791
    :cond_a8
    nop

    .line 4793
    :try_start_a9
    aget-object v0, v7, v10

    const-string v13, "obtain"

    const-class v14, Ljava/lang/String;

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    :try_end_b1
    .catchall {:try_start_a9 .. :try_end_b1} :catchall_cf

    :try_start_b1
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v14, v15, v6, v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v13, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 4794
    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    filled-new-array {v1, v4, v4, v6}, [Ljava/lang/Object;

    move-result-object v3
    :try_end_c6
    .catchall {:try_start_b1 .. :try_end_c6} :catchall_cc

    const/4 v6, 0x0

    :try_start_c7
    invoke-virtual {v0, v6, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_cb
    .catchall {:try_start_c7 .. :try_end_cb} :catchall_cf

    .line 4797
    goto :goto_d1

    .line 4795
    :catchall_cc
    move-exception v0

    const/4 v6, 0x0

    goto :goto_d0

    :catchall_cf
    move-exception v0

    .line 4796
    :goto_d0
    move-object v0, v6

    .line 4798
    :goto_d1
    :try_start_d1
    aput-object v0, v8, v10

    .line 4785
    :goto_d3
    add-int/lit8 v10, v10, 0x1

    const/4 v3, 0x0

    goto :goto_78

    .line 4801
    :cond_d7
    invoke-virtual {v9, v5, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 4802
    return v13

    .line 4780
    :cond_db
    new-instance v0, Ljava/lang/NoSuchMethodException;

    invoke-direct {v0, v10}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_e1
    .catchall {:try_start_d1 .. :try_end_e1} :catchall_e1

    .line 4803
    :catchall_e1
    move-exception v0

    .line 4804
    const-string v1, "notification center: dismiss as the shade"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 4805
    const/4 v1, 0x0

    return v1
.end method

.method private capture()V
    .registers 10

    .line 1655
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    add-int/lit8 v7, v0, 0x1

    iput v7, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    .line 1656
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;

    .line 1657
    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;

    .line 1658
    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    .line 1659
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 1660
    if-eqz v0, :cond_63

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    if-lez v1, :cond_63

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    if-gtz v1, :cond_1c

    goto :goto_63

    .line 1661
    :cond_1c
    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v3

    .line 1662
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    int-to-float v0, v0

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v2, 0x2

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1663
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    int-to-float v0, v0

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 1664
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

    .line 1665
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->worker()Landroid/os/Handler;

    move-result-object v0

    new-instance v8, Ldev/flexy/controlcenter/NotifCenter$11;

    move-object v1, v8

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter$11;-><init>(Ldev/flexy/controlcenter/NotifCenter;IIIFI)V

    invoke-virtual {v0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1703
    return-void

    .line 1660
    :cond_63
    :goto_63
    return-void
.end method

.method private static ccDimUnder()F
    .registers 3

    .line 1789
    const/4 v0, 0x0

    :try_start_1
    sget v1, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_29

    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->shown()Z

    move-result v1

    if-nez v1, :cond_d

    goto :goto_29

    .line 1790
    :cond_d
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->view()Landroid/view/View;

    move-result-object v1

    .line 1791
    if-eqz v1, :cond_28

    invoke-virtual {v1}, Landroid/view/View;->isShown()Z

    move-result v1

    if-nez v1, :cond_1a

    goto :goto_28

    .line 1792
    :cond_1a
    sget v1, Ldev/flexy/controlcenter/CCView;->shownDim:F

    const v2, 0x3f7d70a4    # 0.99f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0
    :try_end_27
    .catchall {:try_start_1 .. :try_end_27} :catchall_2a

    return v0

    .line 1791
    :cond_28
    :goto_28
    return v0

    .line 1789
    :cond_29
    :goto_29
    return v0

    .line 1793
    :catchall_2a
    move-exception v1

    .line 1794
    return v0
.end method

.method private static changed()V
    .registers 4

    .line 1093
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->CHANGED:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1094
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->CHANGED:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1095
    return-void
.end method

.method private static clamp(F)F
    .registers 3

    .line 2763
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

    .line 4978
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    .line 4979
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 4980
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_38

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 4981
    iget-boolean v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v4, :cond_37

    iget-boolean v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->forced:Z

    if-nez v4, :cond_37

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v5, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_37

    .line 4982
    iget-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4983
    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v3, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4985
    :cond_37
    goto :goto_d

    .line 4986
    :cond_38
    const/4 v2, 0x0

    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 4987
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 4989
    nop

    .line 4991
    :try_start_3f
    const-string v3, "android.os.ServiceManager"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 4992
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

    .line 4993
    const-string v4, "com.android.internal.statusbar.IStatusBarService$Stub"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 4994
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

    .line 4995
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

    .line 4996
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
    :try_end_a7
    .catchall {:try_start_3f .. :try_end_a7} :catchall_aa

    .line 4997
    nop

    .line 5000
    const/4 v3, 0x1

    goto :goto_b1

    .line 4998
    :catchall_aa
    move-exception v3

    .line 4999
    const-string v4, "notification center: clear all (status bar)"

    invoke-static {v4, v3}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v3, v2

    .line 5001
    :goto_b1
    if-eqz v0, :cond_cf

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_ba

    goto :goto_cf

    .line 5003
    :cond_ba
    :try_start_ba
    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/service/notification/NotificationListenerService;->cancelNotifications([Ljava/lang/String;)V
    :try_end_c5
    .catchall {:try_start_ba .. :try_end_c5} :catchall_c6

    .line 5006
    goto :goto_ce

    .line 5004
    :catchall_c6
    move-exception v0

    .line 5005
    if-nez v3, :cond_ce

    const-string v1, "notification center: clear all"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 5007
    :cond_ce
    :goto_ce
    return-void

    .line 5001
    :cond_cf
    :goto_cf
    return-void
.end method

.method private clearStack(Ldev/flexy/controlcenter/NotifCenter$Row;)V
    .registers 5

    .line 3158
    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    if-nez v0, :cond_5

    return-void

    .line 3159
    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 3160
    iget-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v1, :cond_36

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    .line 3161
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3162
    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V

    .line 3164
    :cond_36
    goto :goto_10

    .line 3165
    :cond_37
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    const v0, 0x44898000    # 1100.0f

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    .line 3166
    const/4 p1, 0x0

    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 3167
    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z

    .line 3168
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3169
    return-void
.end method

.method private static clock(J)Ljava/lang/String;
    .registers 7

    .line 3863
    const-wide/16 v0, 0x3e8

    div-long/2addr p0, v0

    .line 3864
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

.method private closeReset()V
    .registers 2

    .line 530
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->closeAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->closeAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 531
    :cond_9
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->closeAnim:Landroid/animation/ValueAnimator;

    .line 532
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->closeOut:Z

    .line 533
    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->closeSent:Z

    .line 534
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->closeLift:F

    .line 535
    return-void
.end method

.method private closeShade()Z
    .registers 8

    .line 391
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 393
    :cond_9
    const/4 v0, 0x1

    :try_start_a
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_e

    .line 394
    return v0

    .line 395
    :catchall_e
    move-exception v1

    .line 396
    const-string v2, "nc close"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 399
    const/4 v1, 0x0

    :try_start_15
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "statusbar"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 400
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "collapsePanels"

    new-array v6, v1, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_30
    .catchall {:try_start_15 .. :try_end_30} :catchall_31

    .line 401
    return v0

    .line 402
    :catchall_31
    move-exception v0

    .line 403
    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 404
    return v1
.end method

.method private closeTo(FFZ)V
    .registers 8

    .line 539
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->closeAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->closeAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 540
    :cond_9
    iput-boolean p3, p0, Ldev/flexy/controlcenter/NotifCenter;->closeOut:Z

    .line 541
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->closeLift:F

    .line 542
    sub-float v1, p1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_29

    .line 543
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setCloseLift(F)V

    .line 544
    if-eqz p3, :cond_28

    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->closeSent:Z

    if-nez p1, :cond_28

    .line 545
    const/4 p1, 0x1

    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->closeSent:Z

    .line 546
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->closeShade()Z

    .line 548
    :cond_28
    return-void

    .line 550
    :cond_29
    const/4 p3, 0x2

    new-array p3, p3, [F

    fill-array-data p3, :array_5e

    invoke-static {p3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p3

    iput-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->closeAnim:Landroid/animation/ValueAnimator;

    .line 551
    neg-float p2, p2

    div-float/2addr p2, v1

    const/high16 p3, 0x42200000    # 40.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 p3, -0x3de00000    # -40.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 552
    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->closeAnim:Landroid/animation/ValueAnimator;

    const v1, 0x3eb033ac

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p3, v1, v2, p2}, Ldev/flexy/controlcenter/Motion;->spring(Landroid/animation/ValueAnimator;FFF)V

    .line 553
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->closeAnim:Landroid/animation/ValueAnimator;

    new-instance p3, Ldev/flexy/controlcenter/NotifCenter$3;

    invoke-direct {p3, p0, v0, p1}, Ldev/flexy/controlcenter/NotifCenter$3;-><init>(Ldev/flexy/controlcenter/NotifCenter;FF)V

    invoke-virtual {p2, p3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 560
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->closeAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 561
    return-void

    nop

    :array_5e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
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

    .line 1356
    instance-of v0, p0, Ldev/flexy/controlcenter/CCView;

    if-eqz v0, :cond_8

    .line 1357
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1358
    return-void

    .line 1360
    :cond_8
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1f

    .line 1361
    check-cast p0, Landroid/view/ViewGroup;

    .line 1362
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

    .line 1364
    :cond_1f
    return-void
.end method

.method private static constrain(Landroid/view/View;)V
    .registers 9

    .line 1127
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 1128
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

    .line 1131
    :cond_17
    nop

    .line 1132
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

    .line 1135
    :try_start_30
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_3b
    .catchall {:try_start_30 .. :try_end_3b} :catchall_3e

    .line 1136
    add-int/lit8 v4, v4, 0x1

    .line 1139
    goto :goto_3f

    .line 1137
    :catchall_3e
    move-exception v5

    .line 1132
    :goto_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    .line 1141
    :cond_42
    if-lez v4, :cond_47

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1142
    :cond_47
    return-void

    .line 1129
    :cond_48
    :goto_48
    return-void
.end method

.method private contentEnd()F
    .registers 6

    .line 4645
    nop

    .line 4646
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 4647
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v4, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 4648
    if-eqz v3, :cond_24

    const/4 v4, 0x0

    aget v3, v3, v4

    goto :goto_26

    :cond_24
    iget v3, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 4649
    :goto_26
    iget v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v3, v2

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 4650
    goto :goto_8

    .line 4651
    :cond_2e
    return v1
.end method

.method private static critical(FFFFF)[F
    .registers 14

    .line 4608
    const/4 v0, 0x0

    cmpg-float v1, p4, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-gtz v1, :cond_f

    new-array p2, v4, [F

    aput p0, p2, v3

    aput p1, p2, v2

    return-object p2

    .line 4609
    :cond_f
    const-wide v5, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v7, p3

    div-double/2addr v5, v7

    double-to-float p3, v5

    .line 4610
    sub-float/2addr p0, p2

    .line 4611
    mul-float v1, p3, p0

    add-float/2addr p1, v1

    .line 4612
    neg-float v1, p3

    mul-float/2addr v1, p4

    float-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->exp(D)D

    move-result-wide v5

    double-to-float v1, v5

    .line 4613
    mul-float/2addr p4, p1

    add-float/2addr p0, p4

    mul-float p4, p0, v1

    .line 4614
    mul-float/2addr p3, p0

    sub-float/2addr p1, p3

    mul-float/2addr p1, v1

    .line 4615
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const p3, 0x38d1b717    # 1.0E-4f

    cmpg-float p0, p0, p3

    if-gez p0, :cond_47

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const p3, 0x3a83126f    # 0.001f

    cmpg-float p0, p0, p3

    if-gez p0, :cond_47

    new-array p0, v4, [F

    aput p2, p0, v3

    aput v0, p0, v2

    return-object p0

    .line 4616
    :cond_47
    add-float/2addr p2, p4

    new-array p0, v4, [F

    aput p2, p0, v3

    aput p1, p0, v2

    return-object p0
.end method

.method static dimShare(F)F
    .registers 4

    .line 923
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_d

    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->holdCcDim()Z

    move-result v0

    if-eqz v0, :cond_d

    return v1

    .line 925
    :cond_d
    :try_start_d
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 926
    if-eqz v0, :cond_33

    iget-boolean v2, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v2, :cond_33

    sget-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->ccBlur:Z

    if-eqz v2, :cond_33

    iget-boolean v0, v0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    if-eqz v0, :cond_33

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_29

    goto :goto_33

    .line 930
    :cond_29
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->ncShare()F

    move-result v0

    add-float/2addr v0, p0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0
    :try_end_32
    .catchall {:try_start_d .. :try_end_32} :catchall_34

    return p0

    .line 928
    :cond_33
    :goto_33
    return p0

    .line 931
    :catchall_34
    move-exception v0

    .line 932
    return p0
.end method

.method private drawActs(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V
    .registers 26

    .line 3127
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    .line 3128
    const/high16 v0, 0x41200000    # 10.0f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float v10, p3, v1

    .line 3129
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

    .line 3130
    const/high16 v0, 0x42080000    # 34.0f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v13, v1, v0

    .line 3131
    const/4 v14, 0x0

    move v15, v14

    :goto_2f
    if-ge v15, v9, :cond_bb

    .line 3132
    int-to-float v0, v15

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v11

    add-float/2addr v1, v12

    mul-float/2addr v0, v1

    add-float v16, v10, v0

    .line 3133
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3134
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v1, 0x3e23d70a    # 0.16f

    mul-float v1, v1, p6

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 3135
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

    .line 3136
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

    .line 3137
    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-static/range {p6 .. p6}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 3138
    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1, v0, v14, v2, v3}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 3139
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

    .line 3140
    invoke-virtual {v3}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v3

    sub-float/2addr v2, v3

    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    .line 3139
    invoke-virtual {v7, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3131
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_2f

    .line 3142
    :cond_bb
    return-void
.end method

.method private drawBackdrop(Landroid/graphics/Canvas;FJ)V
    .registers 25

    .line 1735
    move-object/from16 v7, p0

    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v0, :cond_13

    .line 1737
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_c

    return-void

    .line 1738
    :cond_c
    invoke-static/range {p0 .. p2}, Ldev/flexy/controlcenter/NcLayout;->drawBand(Landroid/view/View;Landroid/graphics/Canvas;F)Z

    move-result v0

    if-eqz v0, :cond_13

    return-void

    .line 1740
    :cond_13
    iget-object v8, v7, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    .line 1741
    iget-object v9, v7, Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;

    .line 1742
    iget-object v10, v7, Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;

    .line 1743
    iget-boolean v0, v7, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_27

    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->liveBlur()Z

    move-result v0

    if-eqz v0, :cond_27

    move v11, v1

    goto :goto_28

    :cond_27
    move v11, v2

    .line 1744
    :goto_28
    if-eqz v8, :cond_30

    if-eqz v9, :cond_30

    if-eqz v10, :cond_30

    move v12, v1

    goto :goto_31

    :cond_30
    move v12, v2

    .line 1745
    :goto_31
    const/4 v13, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    if-eqz v11, :cond_38

    move v15, v14

    goto :goto_49

    :cond_38
    if-eqz v12, :cond_48

    iget-wide v0, v7, Ldev/flexy/controlcenter/NotifCenter;->bdAt:J

    sub-long v0, p3, v0

    long-to-float v0, v0

    const/high16 v1, 0x42b40000    # 90.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v0

    move v15, v0

    goto :goto_49

    :cond_48
    move v15, v13

    .line 1748
    :goto_49
    const/4 v6, 0x0

    if-nez v11, :cond_57

    cmpl-float v0, v15, v14

    if-ltz v0, :cond_51

    goto :goto_57

    :cond_51
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->standIn()Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v0

    move-object v5, v0

    goto :goto_58

    :cond_57
    :goto_57
    move-object v5, v6

    .line 1749
    :goto_58
    if-nez v11, :cond_5f

    if-nez v12, :cond_5f

    if-nez v5, :cond_5f

    return-void

    .line 1750
    :cond_5f
    const/high16 v0, 0x42200000    # 40.0f

    sub-float v0, p2, v0

    const/high16 v1, 0x43070000    # 135.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->smooth(F)F

    move-result v16

    .line 1751
    const/high16 v0, 0x42300000    # 44.0f

    sub-float v0, p2, v0

    const/high16 v1, 0x43040000    # 132.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v0

    sub-float v0, v14, v0

    .line 1752
    mul-float/2addr v0, v0

    sub-float v17, v14, v0

    .line 1753
    if-nez v11, :cond_ae

    .line 1754
    if-eqz v5, :cond_9c

    .line 1755
    iget-object v2, v5, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    iget-object v0, v5, Ldev/flexy/controlcenter/Backdrop$Snapshot;->soft:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_87

    iget-object v0, v5, Ldev/flexy/controlcenter/Backdrop$Snapshot;->soft:Landroid/graphics/Bitmap;

    goto :goto_89

    :cond_87
    iget-object v0, v5, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    :goto_89
    move-object v3, v0

    iget-object v4, v5, Ldev/flexy/controlcenter/Backdrop$Snapshot;->sharp:Landroid/graphics/Bitmap;

    const/high16 v18, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v19, v5

    move/from16 v5, v18

    move/from16 v6, v16

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawShot(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;FF)V

    goto :goto_9e

    .line 1754
    :cond_9c
    move-object/from16 v19, v5

    .line 1757
    :goto_9e
    if-eqz v12, :cond_b0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v8

    move-object v3, v9

    move-object v4, v10

    move v5, v15

    move/from16 v6, v16

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawShot(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;FF)V

    goto :goto_b0

    .line 1753
    :cond_ae
    move-object/from16 v19, v5

    .line 1759
    :cond_b0
    :goto_b0
    if-nez v11, :cond_b4

    if-eqz v19, :cond_b5

    :cond_b4
    move v15, v14

    :cond_b5
    mul-float v0, v17, v15

    .line 1762
    if-eqz v11, :cond_c1

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->tonePart()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1763
    :cond_c1
    sget-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->ccBlur:Z

    if-eqz v1, :cond_112

    .line 1766
    if-eqz v11, :cond_ca

    const/high16 v1, 0x3f000000    # 0.5f

    goto :goto_cd

    :cond_ca
    const v1, 0x3f0c8c8d

    :goto_cd
    mul-float/2addr v0, v1

    .line 1767
    if-eqz v11, :cond_e5

    .line 1771
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->ccDimUnder()F

    move-result v1

    .line 1772
    cmpl-float v2, v1, v13

    if-lez v2, :cond_e5

    cmpl-float v2, v1, v0

    if-ltz v2, :cond_dd

    goto :goto_e4

    :cond_dd
    sub-float v0, v14, v0

    sub-float v1, v14, v1

    div-float/2addr v0, v1

    sub-float v13, v14, v0

    :goto_e4
    move v0, v13

    .line 1774
    :cond_e5
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1775
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1776
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1777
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

    .line 1778
    goto :goto_117

    .line 1779
    :cond_112
    move-object/from16 v1, p1

    invoke-direct {v7, v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->drawDim(Landroid/graphics/Canvas;F)V

    .line 1781
    :goto_117
    return-void
.end method

.method private drawBadge(Landroid/graphics/Canvas;FFIFF)V
    .registers 29

    .line 3099
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v8, p2

    move/from16 v9, p3

    move/from16 v10, p5

    const v0, 0x3b449ba6    # 0.003f

    cmpg-float v0, v10, v0

    if-gtz v0, :cond_12

    return-void

    .line 3100
    :cond_12
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->badgeText:Landroid/graphics/Paint;

    const/4 v1, 0x1

    if-nez v0, :cond_25

    .line 3101
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->badgeText:Landroid/graphics/Paint;

    .line 3102
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->badgeText:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 3104
    :cond_25
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->badgeText:Landroid/graphics/Paint;

    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 3105
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->badgeText:Landroid/graphics/Paint;

    const/high16 v1, 0x41280000    # 10.5f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 3106
    const/16 v0, 0x63

    move/from16 v1, p4

    if-le v1, v0, :cond_47

    const-string v0, "99+"

    goto :goto_4b

    :cond_47
    invoke-static/range {p4 .. p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_4b
    move-object v11, v0

    .line 3107
    const/high16 v0, 0x41700000    # 15.0f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v12, v1, v0

    .line 3108
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->badgeText:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x40e00000    # 7.0f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    invoke-static {v12, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 3109
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v13

    .line 3110
    move/from16 v1, p6

    invoke-virtual {v7, v1, v1, v8, v9}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 3111
    const/high16 v14, 0x40000000    # 2.0f

    div-float v1, v0, v14

    sub-float v15, v8, v1

    .line 3112
    div-float v16, v12, v14

    sub-float v17, v9, v16

    .line 3113
    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3114
    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v2, v10

    const/4 v5, 0x0

    invoke-static {v2, v5, v5, v5}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 3115
    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr v1, v2

    sub-float v1, v15, v1

    const/high16 v3, 0x3f000000    # 0.5f

    iget v4, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    add-float v3, v17, v4

    add-float v18, v15, v0

    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v2

    add-float v4, v18, v0

    add-float v19, v17, v12

    const/high16 v0, 0x40200000    # 2.5f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    add-float v20, v19, v2

    const/high16 v0, 0x40400000    # 3.0f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    add-float/2addr v2, v12

    div-float v21, v2, v14

    move-object/from16 v0, p0

    move v2, v3

    move v3, v4

    move/from16 v4, v20

    move v14, v5

    move/from16 v5, v21

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 3116
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v1, 0x3e0f5c29    # 0.14f

    mul-float/2addr v1, v10

    invoke-static {v1, v14, v14, v14}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 3117
    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v1, 0x3f333333    # 0.7f

    mul-float/2addr v0, v1

    sub-float v2, v15, v0

    const v0, 0x3f4ccccd    # 0.8f

    iget v3, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v0

    add-float v3, v17, v3

    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v1

    add-float v4, v18, v0

    const v0, 0x3fe66666    # 1.8f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float v5, v19, v1

    const v0, 0x3fb33333    # 1.4f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float/2addr v12, v1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v12, v0

    move-object/from16 v0, p0

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v12

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 3118
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-static/range {p5 .. p5}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 3119
    move-object/from16 v0, p0

    move v1, v15

    move/from16 v2, v17

    move/from16 v3, v18

    move/from16 v4, v19

    move/from16 v5, v16

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 3120
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->badgeText:Landroid/graphics/Paint;

    const/16 v1, 0x1e

    const/16 v2, 0x1c

    invoke-static {v10, v2, v2, v1}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 3121
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->badgeText:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->ascent()F

    move-result v0

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->badgeText:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->descent()F

    move-result v1

    add-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sub-float v0, v9, v0

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->badgeText:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v8, v0, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3122
    invoke-virtual {v7, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 3123
    return-void
.end method

.method private drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V
    .registers 29

    .line 3035
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move/from16 v10, p3

    move/from16 v11, p4

    invoke-direct {v7, v9}, Ldev/flexy/controlcenter/NotifCenter;->hNow(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v12

    .line 3036
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    add-float v13, v10, p5

    add-float v6, v11, v12

    invoke-virtual {v0, v10, v11, v13, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3037
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const/high16 v0, 0x41b80000    # 23.0f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v3, v1, v0

    const v5, 0x329d9d9d

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p6

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFI)V

    .line 3038
    const v0, 0x4215999a    # 37.4f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    .line 3039
    iget v0, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->textH:F

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_3c

    iget v0, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->textH:F

    move v14, v0

    goto :goto_3d

    :cond_3c
    move v14, v12

    .line 3040
    :goto_3d
    invoke-static {v14, v12}, Ljava/lang/Math;->min(FF)F

    move-result v0

    sub-float/2addr v0, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    add-float/2addr v0, v11

    const/high16 v3, 0x3f000000    # 0.5f

    iget v4, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    add-float/2addr v0, v4

    .line 3041
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v15

    .line 3042
    invoke-virtual {v8, v10, v11, v13, v6}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 3043
    iget-object v3, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    const v4, 0x41623d71    # 14.14f

    if-eqz v3, :cond_88

    .line 3044
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v5, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    add-float/2addr v5, v10

    iget v6, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v4

    add-float/2addr v6, v10

    add-float/2addr v6, v1

    add-float v4, v0, v1

    invoke-virtual {v3, v5, v0, v6, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3045
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float v4, v4, p6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 3046
    iget-object v3, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    iget-object v4, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget-object v5, v7, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v8, v3, v6, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 3047
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/16 v4, 0xff

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 3049
    :cond_88
    nop

    .line 3050
    nop

    .line 3051
    nop

    .line 3052
    iget-boolean v3, v7, Ldev/flexy/controlcenter/NotifCenter;->inStack:Z

    const/4 v4, 0x1

    const/4 v6, 0x0

    const/high16 v17, 0x3f800000    # 1.0f

    if-eqz v3, :cond_9f

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->badgeN:I

    if-le v3, v4, :cond_9f

    .line 3053
    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->badgeN:I

    move/from16 v5, p6

    move v4, v2

    move/from16 v18, v17

    goto :goto_e2

    .line 3054
    :cond_9f
    iget-boolean v3, v7, Ldev/flexy/controlcenter/NotifCenter;->inStack:Z

    if-nez v3, :cond_dd

    .line 3055
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->badgeFade:Ljava/util/Map;

    iget-object v5, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [J

    .line 3056
    if-eqz v3, :cond_dd

    .line 3057
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v18

    aget-wide v20, v3, v4

    sub-long v4, v18, v20

    long-to-float v4, v4

    const/high16 v5, 0x43480000    # 200.0f

    div-float/2addr v4, v5

    .line 3058
    cmpl-float v5, v4, v17

    if-ltz v5, :cond_c7

    .line 3059
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->badgeFade:Ljava/util/Map;

    iget-object v3, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_dd

    .line 3061
    :cond_c7
    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 3062
    aget-wide v4, v3, v6

    long-to-int v3, v4

    .line 3063
    sub-float v4, v17, v2

    mul-float v5, p6, v4

    mul-float/2addr v5, v4

    .line 3064
    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, v4

    sub-float v2, v17, v2

    move/from16 v18, v2

    move v4, v3

    goto :goto_e2

    .line 3068
    :cond_dd
    :goto_dd
    move/from16 v5, p6

    move v4, v6

    move/from16 v18, v17

    :goto_e2
    const/4 v2, 0x1

    if-le v4, v2, :cond_105

    .line 3069
    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v3, 0x41623d71    # 14.14f

    mul-float/2addr v2, v3

    add-float/2addr v2, v10

    add-float/2addr v2, v1

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v1, v1, v17

    sub-float/2addr v2, v1

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v1, v1, v17

    add-float v3, v0, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v16, v12

    move v12, v6

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawBadge(Landroid/graphics/Canvas;FFIFF)V

    goto :goto_108

    .line 3068
    :cond_105
    move/from16 v16, v12

    move v12, v6

    .line 3071
    :goto_108
    iget-boolean v0, v7, Ldev/flexy/controlcenter/NotifCenter;->iconsOnly:Z

    if-eqz v0, :cond_110

    .line 3072
    invoke-virtual {v8, v15}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 3073
    return-void

    .line 3075
    :cond_110
    const v0, 0x4277999a    # 61.9f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float v0, v10, v1

    .line 3076
    const/high16 v1, 0x41ec0000    # 29.5f

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float v1, v11, v2

    .line 3077
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-static/range {p6 .. p6}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 3078
    iget-object v2, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->titleShown:Ljava/lang/String;

    if-eqz v2, :cond_12f

    iget-object v2, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->titleShown:Ljava/lang/String;

    goto :goto_131

    :cond_12f
    const-string v2, ""

    :goto_131
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-virtual {v8, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3079
    iget-wide v2, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->when:J

    invoke-direct {v7, v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->when(J)Ljava/lang/String;

    move-result-object v2

    .line 3080
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    const v4, 0x3f19999a    # 0.6f

    mul-float v4, v4, p6

    invoke-static {v4}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 3081
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v5, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v3, v2, v12, v4, v5}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 3082
    const v3, 0x41766666    # 15.4f

    iget v4, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    sub-float/2addr v13, v4

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    sub-float/2addr v13, v3

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v8, v2, v13, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3083
    iget-object v1, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    if-eqz v1, :cond_193

    .line 3084
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    invoke-static/range {p6 .. p6}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 3085
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 3086
    const v2, 0x423a999a    # 46.65f

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float v2, v11, v3

    iget-object v3, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    invoke-virtual {v3, v12}, Landroid/text/StaticLayout;->getLineBaseline(I)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    invoke-virtual {v8, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 3087
    iget-object v0, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    invoke-virtual {v0, v8}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 3088
    invoke-virtual {v8, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 3090
    :cond_193
    add-float v17, v14, v17

    cmpl-float v0, v16, v17

    if-lez v0, :cond_1c0

    iget-object v0, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1c0

    .line 3091
    sub-float v12, v16, v14

    const/high16 v0, 0x42300000    # 44.0f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    div-float/2addr v12, v1

    invoke-static {v12}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v0

    .line 3092
    add-float v4, v11, v14

    mul-float v1, p6, v0

    mul-float v6, v1, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v5, p5

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawActs(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V

    .line 3094
    :cond_1c0
    invoke-virtual {v8, v15}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 3095
    return-void
.end method

.method private drawDim(Landroid/graphics/Canvas;F)V
    .registers 12

    .line 1832
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dimShader:Landroid/graphics/LinearGradient;

    if-eqz v0, :cond_a

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dimFor:I

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    if-eq v0, v1, :cond_36

    .line 1833
    :cond_a
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->DIM_BY:[F

    array-length v0, v0

    new-array v6, v0, [I

    .line 1834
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

    .line 1835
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

    .line 1837
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dimFor:I

    .line 1839
    :cond_36
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dimAt:Landroid/graphics/Matrix;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    neg-int v1, v1

    int-to-float v1, v1

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 1840
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dimShader:Landroid/graphics/LinearGradient;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->dimAt:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 1841
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->dimShader:Landroid/graphics/LinearGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1842
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1843
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1844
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

    .line 1845
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1846
    return-void
.end method

.method private drawEmpty(Landroid/graphics/Canvas;FF)V
    .registers 7

    .line 2912
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr p3, v1

    invoke-static {p3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/text/TextPaint;->setColor(I)V

    .line 2913
    const-string p3, "\u041d\u0435\u0442 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0439"

    const-string v0, "No Notifications"

    invoke-static {p3, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 2914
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

    .line 2915
    return-void
.end method

.method private drawFold(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V
    .registers 25

    .line 3173
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    .line 3174
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter$Row;->foldTitle:Ljava/lang/String;

    if-eqz v1, :cond_11

    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter$Row;->foldTitle:Ljava/lang/String;

    goto :goto_19

    :cond_11
    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->labels:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 3175
    :goto_19
    if-nez v1, :cond_29

    .line 3176
    invoke-direct {v6, v0}, Ldev/flexy/controlcenter/NotifCenter;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3177
    if-nez v1, :cond_22

    move-object v1, v0

    .line 3178
    :cond_22
    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->labels:Ljava/util/Map;

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v9, v1

    goto :goto_2a

    .line 3175
    :cond_29
    move-object v9, v1

    .line 3180
    :goto_2a
    const/high16 v0, 0x41d00000    # 26.0f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    .line 3181
    iget v0, v8, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    sub-float/2addr v0, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    add-float v0, p3, v0

    div-float v10, v1, v2

    add-float/2addr v0, v10

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    sub-float v11, v0, v1

    .line 3182
    const-string v0, "\u0421\u0432\u0435\u0440\u043d\u0443\u0442\u044c"

    const-string v1, "Show less"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 3183
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v1

    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const/4 v13, 0x0

    invoke-virtual {v0, v12, v13, v1, v2}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 3184
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v14, 0x41e00000    # 28.0f

    mul-float/2addr v1, v14

    add-float/2addr v0, v1

    .line 3185
    iget v3, v6, Ldev/flexy/controlcenter/NotifCenter;->right:F

    .line 3186
    sub-float v15, v3, v0

    .line 3187
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3188
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v1, 0x3e3851ec    # 0.18f

    mul-float v16, p4, v1

    invoke-static/range {v16 .. v16}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 3189
    sub-float v17, v11, v10

    add-float v18, v11, v10

    move-object/from16 v0, p0

    move v1, v15

    move/from16 v2, v17

    move/from16 v4, v18

    move v5, v10

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 3190
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-static/range {p4 .. p4}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 3191
    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v19, 0x41600000    # 14.0f

    mul-float v0, v0, v19

    add-float/2addr v0, v15

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v1

    sub-float v1, v11, v1

    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v7, v12, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3192
    nop

    .line 3193
    invoke-direct {v6, v8}, Ldev/flexy/controlcenter/NotifCenter;->foldClearable(Ldev/flexy/controlcenter/NotifCenter$Row;)Z

    move-result v0

    if-eqz v0, :cond_11a

    .line 3194
    const-string v0, "\u041e\u0447\u0438\u0441\u0442\u0438\u0442\u044c"

    const-string v1, "Clear"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 3195
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v1

    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v8, v13, v1, v2}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 3196
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v14

    add-float/2addr v0, v1

    .line 3197
    const/high16 v1, 0x41000000    # 8.0f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v3, v15, v2

    .line 3198
    sub-float v15, v3, v0

    .line 3199
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-static/range {v16 .. v16}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 3200
    move-object/from16 v0, p0

    move v1, v15

    move/from16 v2, v17

    move/from16 v4, v18

    move v5, v10

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 3201
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-static/range {p4 .. p4}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 3202
    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v0, v0, v19

    add-float/2addr v0, v15

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v1

    sub-float v1, v11, v1

    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v7, v8, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3203
    nop

    .line 3205
    :cond_11a
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->left:F

    sub-float/2addr v15, v1

    const/high16 v1, 0x41800000    # 16.0f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float/2addr v15, v2

    invoke-static {v9, v0, v15}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object v0

    .line 3206
    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-static/range {p4 .. p4}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 3207
    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1, v0, v13, v2, v3}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 3208
    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const/high16 v2, 0x40c00000    # 6.0f

    iget v3, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float/2addr v1, v3

    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v2

    sub-float/2addr v11, v2

    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-virtual {v7, v0, v1, v11, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 3209
    return-void
.end method

.method private drawHeader(Landroid/graphics/Canvas;F)V
    .registers 15

    .line 2776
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

    .line 2777
    :goto_16
    const v3, 0x420c3d71    # 35.06f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    .line 2778
    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v5, 0x41806666    # 16.05f

    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v5

    add-float/2addr v3, v6

    .line 2779
    const/high16 v5, 0x42bc0000    # 94.0f

    invoke-direct {p0, v5}, Ldev/flexy/controlcenter/NotifCenter;->sy(F)F

    move-result v5

    .line 2783
    iget-boolean v6, p0, Ldev/flexy/controlcenter/NotifCenter;->clockFound:Z

    const/high16 v7, 0x40000000    # 2.0f

    if-eqz v6, :cond_38

    .line 2784
    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->clockSize:F

    .line 2785
    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->clockInkLeft:F

    .line 2786
    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->clockBase:F

    goto :goto_63

    .line 2788
    :cond_38
    const v6, 0x4174cccd    # 15.3f

    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v8

    .line 2789
    const/high16 v8, 0x41880000    # 17.0f

    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v9, v8

    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    int-to-float v8, v8

    sub-float v8, v9, v8

    .line 2790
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

    .line 2792
    :goto_63
    sub-float v10, v4, v6

    mul-float/2addr v10, v2

    add-float/2addr v6, v10

    .line 2793
    div-float v10, v6, v4

    .line 2794
    sub-float v11, v3, v8

    mul-float/2addr v11, v2

    add-float/2addr v8, v11

    .line 2795
    sub-float/2addr v5, v9

    mul-float/2addr v5, v2

    add-float/2addr v9, v5

    .line 2796
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2797
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    const/high16 v5, 0x42480000    # 50.0f

    div-float v5, p2, v5

    invoke-static {v5}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v5

    invoke-static {v5}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 2798
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->timeInkL:F

    mul-float/2addr v5, v10

    sub-float/2addr v8, v5

    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v8, v9, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2799
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2800
    const/high16 v2, 0x43070000    # 135.0f

    cmpg-float v4, p2, v2

    if-gtz v4, :cond_9d

    return-void

    .line 2801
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

    .line 2802
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeInkW:F

    add-float/2addr v3, p2

    const/high16 p2, 0x41ae0000    # 21.75f

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, p2

    add-float/2addr v3, v0

    .line 2803
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeDigits:F

    mul-float/2addr p2, v10

    div-float/2addr p2, v7

    sub-float/2addr v9, p2

    .line 2804
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 2805
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result p2

    .line 2806
    const v0, 0x3f7fbe77    # 0.999f

    cmpg-float v0, v10, v0

    if-gez v0, :cond_d9

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateInkW:F

    div-float/2addr v0, v7

    add-float/2addr v0, v3

    invoke-virtual {p1, v10, v10, v0, v9}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 2807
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

    .line 2808
    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2809
    return-void
.end method

.method private drawHomeBar(Landroid/graphics/Canvas;)V
    .registers 18

    .line 435
    move-object/from16 v0, p0

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->progress:F

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v3, 0x0

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 436
    iget v4, v0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    const v5, 0x44898000    # 1100.0f

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_19

    goto :goto_20

    :cond_19
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    div-float/2addr v2, v5

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    :goto_20
    mul-float/2addr v1, v2

    .line 437
    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_29

    return-void

    .line 438
    :cond_29
    const/high16 v2, 0x43060000    # 134.0f

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    .line 439
    const/high16 v2, 0x40a00000    # 5.0f

    iget v4, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v2

    .line 440
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v2, v5

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->pageTx:F

    add-float/2addr v2, v6

    .line 441
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->homeBottom()F

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    iget v8, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v8, v7

    sub-float/2addr v6, v8

    iget v7, v0, Ldev/flexy/controlcenter/NotifCenter;->homeLift:F

    add-float/2addr v6, v7

    iget v7, v0, Ldev/flexy/controlcenter/NotifCenter;->closeLift:F

    sub-float v12, v6, v7

    .line 442
    iget-object v6, v0, Ldev/flexy/controlcenter/NotifCenter;->homePaint:Landroid/graphics/Paint;

    const/high16 v7, 0x43250000    # 165.0f

    mul-float/2addr v1, v7

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v7, 0xff

    invoke-static {v1, v7, v7, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 443
    div-float/2addr v3, v5

    sub-float v9, v2, v3

    sub-float v10, v12, v4

    add-float v11, v2, v3

    div-float v14, v4, v5

    iget-object v15, v0, Ldev/flexy/controlcenter/NotifCenter;->homePaint:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    move v13, v14

    invoke-virtual/range {v8 .. v15}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 444
    return-void
.end method

.method private drawMedia(Landroid/graphics/Canvas;FFJ)V
    .registers 37

    .line 3469
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move/from16 v8, p2

    move/from16 v12, p3

    move-wide/from16 v13, p4

    iget v9, v10, Ldev/flexy/controlcenter/NotifCenter;->left:F

    .line 3470
    iget v15, v10, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    .line 3471
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    add-float v7, v9, v15

    const v1, 0x431cfae1    # 156.98f

    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float v1, v8, v2

    invoke-virtual {v0, v9, v8, v7, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3472
    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const/high16 v0, 0x41c00000    # 24.0f

    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v3, v1, v0

    const v5, 0x30d2d2d2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFI)V

    .line 3473
    invoke-static {}, Ldev/flexy/controlcenter/Media;->art()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 3474
    const v1, 0x426b3333    # 58.8f

    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    .line 3475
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

    .line 3476
    const/high16 v16, 0x41d00000    # 26.0f

    const v1, 0x4119999a    # 9.6f

    const/high16 v17, 0x40000000    # 2.0f

    if-eqz v0, :cond_fd

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_fd

    .line 3477
    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->artFor:Landroid/graphics/Bitmap;

    if-ne v0, v3, :cond_73

    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->artShader:Landroid/graphics/BitmapShader;

    if-nez v3, :cond_80

    .line 3478
    :cond_73
    iput-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->artFor:Landroid/graphics/Bitmap;

    .line 3479
    new-instance v3, Landroid/graphics/BitmapShader;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, v0, v4, v5}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->artShader:Landroid/graphics/BitmapShader;

    .line 3481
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

    .line 3482
    iget-object v4, v10, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v3, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 3483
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

    .line 3484
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v3

    sub-float/2addr v2, v0

    div-float v2, v2, v17

    add-float/2addr v6, v2

    .line 3483
    invoke-virtual {v4, v5, v6}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 3485
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->artShader:Landroid/graphics/BitmapShader;

    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v2}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 3486
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter;->artShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3487
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-static {v12, v2, v2, v2}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 3488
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

    .line 3489
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3490
    goto :goto_159

    .line 3476
    :cond_fd
    const/4 v2, 0x0

    .line 3491
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3492
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v2, 0x3e3851ec    # 0.18f

    mul-float/2addr v2, v12

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 3493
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

    .line 3494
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

    .line 3495
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v6

    .line 3494
    const-string v1, "music.note"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 3497
    :goto_159
    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v1, 0x42a10f5c    # 80.53f

    mul-float/2addr v0, v1

    add-float/2addr v0, v9

    .line 3498
    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v1, v15, v2

    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v5, 0x42480000    # 50.0f

    mul-float/2addr v2, v5

    sub-float/2addr v1, v2

    .line 3499
    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    invoke-static/range {p3 .. p3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 3500
    invoke-static {}, Ldev/flexy/controlcenter/Media;->title()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    invoke-static {v2, v3, v1}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object v2

    .line 3501
    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v6, v10, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    move/from16 v18, v15

    const/4 v15, 0x0

    invoke-virtual {v3, v2, v15, v4, v6}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 3502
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

    .line 3503
    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    const v19, 0x3f1eb852    # 0.62f

    mul-float v3, v12, v19

    invoke-static {v3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 3504
    invoke-static {}, Ldev/flexy/controlcenter/Media;->artist()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    invoke-static {v2, v3, v1}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object v1

    .line 3505
    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, v10, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2, v1, v15, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 3506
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

    .line 3507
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

    .line 3509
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

    .line 3510
    :goto_20e
    iput-wide v13, v10, Ldev/flexy/controlcenter/NotifCenter;->lookAt:J

    .line 3511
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

    .line 3512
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

    .line 3513
    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->scanLook:F

    iget-boolean v3, v10, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-nez v3, :cond_252

    iget-boolean v3, v10, Ldev/flexy/controlcenter/NotifCenter;->scrubbing:Z

    if-eqz v3, :cond_250

    goto :goto_252

    :cond_250
    move v3, v1

    goto :goto_253

    :cond_252
    :goto_252
    move v3, v5

    :goto_253
    iget-boolean v4, v10, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-nez v4, :cond_25f

    iget-boolean v4, v10, Ldev/flexy/controlcenter/NotifCenter;->scrubbing:Z

    if-eqz v4, :cond_25c

    goto :goto_25f

    :cond_25c
    const/high16 v4, 0x435c0000    # 220.0f

    goto :goto_261

    :cond_25f
    :goto_25f
    const/high16 v4, 0x42b40000    # 90.0f

    :goto_261
    invoke-static {v2, v3, v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->approach(FFFF)F

    move-result v0

    iput v0, v10, Ldev/flexy/controlcenter/NotifCenter;->scanLook:F

    .line 3514
    iget-boolean v0, v10, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-nez v0, :cond_293

    iget-boolean v0, v10, Ldev/flexy/controlcenter/NotifCenter;->scrubbing:Z

    if-nez v0, :cond_293

    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->pressBack:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_27b

    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->pressBack:F

    cmpg-float v0, v0, v5

    if-ltz v0, :cond_293

    :cond_27b
    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->pressFwd:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_287

    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->pressFwd:F

    cmpg-float v0, v0, v5

    if-ltz v0, :cond_293

    :cond_287
    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->scanLook:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_296

    iget v0, v10, Ldev/flexy/controlcenter/NotifCenter;->scanLook:F

    cmpg-float v0, v0, v5

    if-gez v0, :cond_296

    .line 3516
    :cond_293
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    .line 3518
    :cond_296
    invoke-static {}, Ldev/flexy/controlcenter/Media;->duration()J

    move-result-wide v3

    .line 3519
    invoke-direct {v10, v3, v4}, Ldev/flexy/controlcenter/NotifCenter;->shownPos(J)J

    move-result-wide v1

    .line 3520
    const v0, 0x425847ae    # 54.07f

    iget v6, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v0

    add-float v15, v9, v6

    .line 3521
    const v0, 0x4257147b    # 53.77f

    iget v6, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v0

    sub-float v22, v7, v6

    .line 3522
    const v0, 0x42ad6666    # 86.7f

    iget v6, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v0

    add-float v23, v8, v6

    .line 3524
    const/high16 v0, 0x40e00000    # 7.0f

    iget v6, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v0

    const v0, 0x3ee66666    # 0.45f

    move-wide/from16 v24, v1

    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter;->scanLook:F

    mul-float/2addr v1, v0

    add-float/2addr v1, v5

    mul-float v26, v6, v1

    .line 3525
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

    .line 3526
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

    .line 3527
    cmp-long v20, v8, v20

    if-lez v20, :cond_342

    .line 3528
    sub-float v0, v22, v15

    long-to-float v1, v13

    mul-float/2addr v0, v1

    long-to-float v1, v8

    div-float/2addr v0, v1

    add-float/2addr v0, v15

    .line 3529
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v7

    .line 3530
    sub-float v1, v23, v26

    add-float v2, v23, v26

    invoke-virtual {v11, v15, v1, v0, v2}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 3531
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

    .line 3532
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

    .line 3533
    invoke-virtual {v11, v8}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_344

    .line 3527
    :cond_342
    move-wide/from16 v21, v8

    .line 3535
    :goto_344
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    const v1, 0x3e99999a    # 0.3f

    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter;->scanLook:F

    mul-float/2addr v2, v1

    add-float v2, v2, v19

    mul-float/2addr v2, v12

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 3536
    const-string v0, "--:--"

    if-lez v20, :cond_35f

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->clock(J)Ljava/lang/String;

    move-result-object v1

    goto :goto_360

    :cond_35f
    move-object v1, v0

    .line 3537
    :goto_360
    if-lez v20, :cond_37b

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

    .line 3538
    :cond_37b
    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    const/16 v3, 0xa

    iget-object v4, v10, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const-string v5, "0123456789"

    const/4 v6, 0x0

    invoke-virtual {v2, v5, v6, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 3539
    const v2, 0x42ac6666    # 86.2f

    iget v3, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float v2, p2, v3

    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    div-float v3, v3, v17

    sub-float/2addr v2, v3

    .line 3540
    iget-object v3, v10, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v5, v10, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const/4 v6, 0x0

    invoke-virtual {v3, v1, v6, v4, v5}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 3541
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

    .line 3542
    iget-object v1, v10, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, v10, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const/4 v5, 0x0

    invoke-virtual {v1, v0, v5, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 3543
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

    .line 3544
    const v0, 0x42fd6666    # 126.7f

    iget v1, v10, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float v13, p2, v1

    .line 3545
    div-float v15, v18, v17

    add-float v14, v24, v15

    .line 3546
    invoke-static/range {p3 .. p3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v15

    .line 3547
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->liked()Z

    move-result v6

    .line 3548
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

    .line 3549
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

    .line 3550
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result v0

    const v1, 0x41f0cccd    # 30.1f

    if-eqz v0, :cond_438

    .line 3551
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

    goto :goto_44a

    .line 3553
    :cond_438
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

    .line 3555
    :goto_44a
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

    .line 3556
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

    .line 3558
    return-void
.end method

.method private drawPress(Landroid/graphics/Canvas;FFFFF)V
    .registers 27

    .line 4621
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v8, p5

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v9

    .line 4622
    add-float v10, p2, p4

    add-float v11, p3, v8

    const/high16 v0, 0x41b80000    # 23.0f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v1, v0

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move v3, v10

    move v4, v11

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 4623
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v12, 0x0

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 4624
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v1, 0x3dcccccd    # 0.1f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->pressLift:F

    mul-float/2addr v2, v1

    mul-float v2, v2, p6

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 4625
    iget-object v5, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 4626
    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->pressGx:F

    .line 4627
    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->pressGy:F

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    add-float/2addr v1, v2

    .line 4628
    const/high16 v2, 0x42f00000    # 120.0f

    iget v3, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    invoke-static {v8, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x3f400000    # 0.75f

    mul-float/2addr v2, v3

    iget v3, v6, Ldev/flexy/controlcenter/NotifCenter;->pressSpread:F

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 4629
    iget-wide v4, v6, Ldev/flexy/controlcenter/NotifCenter;->pressUpAt:J

    const-wide/16 v10, 0x0

    cmp-long v4, v4, v10

    if-eqz v4, :cond_75

    iget v4, v6, Ldev/flexy/controlcenter/NotifCenter;->pressSpread:F

    sub-float/2addr v4, v3

    const/high16 v5, 0x40400000    # 3.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 4630
    :cond_75
    const v4, 0x3ec28f5c    # 0.38f

    iget v5, v6, Ldev/flexy/controlcenter/NotifCenter;->pressLift:F

    mul-float/2addr v5, v4

    mul-float/2addr v5, v3

    mul-float v5, v5, p6

    .line 4631
    const v3, 0x3b449ba6    # 0.003f

    cmpl-float v3, v5, v3

    if-lez v3, :cond_c9

    .line 4632
    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->pressGlow:Landroid/graphics/Paint;

    if-nez v3, :cond_91

    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->pressGlow:Landroid/graphics/Paint;

    .line 4633
    :cond_91
    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v5, v3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 4634
    iget-object v4, v6, Ldev/flexy/controlcenter/NotifCenter;->pressGlow:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/RadialGradient;

    shl-int/lit8 v8, v3, 0x18

    const v10, 0xffffff

    or-int/2addr v8, v10

    const/4 v11, 0x3

    div-int/2addr v3, v11

    shl-int/lit8 v3, v3, 0x18

    or-int/2addr v3, v10

    filled-new-array {v8, v3, v10}, [I

    move-result-object v17

    new-array v3, v11, [F

    fill-array-data v3, :array_ce

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v13, v5

    move v14, v0

    move v15, v1

    move/from16 v16, v2

    move-object/from16 v18, v3

    invoke-direct/range {v13 .. v19}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 4637
    iget-object v3, v6, Ldev/flexy/controlcenter/NotifCenter;->pressGlow:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4638
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->pressGlow:Landroid/graphics/Paint;

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 4640
    :cond_c9
    invoke-virtual {v7, v9}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 4641
    return-void

    nop

    :array_ce
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawSeg(Landroid/graphics/Canvas;FF)V
    .registers 20

    .line 2877
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v8, p3

    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v1, 0x3e2e147b    # 0.17f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float v9, v0, v2

    .line 2878
    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v1, 0x423eae14    # 47.67f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v10, v0, v2

    .line 2879
    const v0, 0x41fa6666    # 31.3f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v11, v1, v0

    .line 2881
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2882
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v1, 0x3e8a3d71    # 0.27f

    mul-float/2addr v1, v8

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2883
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

    .line 2884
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

    .line 2885
    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v1

    sub-float/2addr v10, v0

    sub-float/2addr v10, v14

    .line 2886
    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v15, 0x40066666    # 2.1f

    mul-float/2addr v0, v15

    add-float/2addr v0, v9

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    mul-float/2addr v1, v10

    add-float/2addr v1, v0

    .line 2887
    const v0, 0x40933333    # 4.6f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    sub-float/2addr v11, v2

    .line 2888
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v2, 0x3f7851ec    # 0.97f

    mul-float/2addr v2, v8

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2889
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

    .line 2890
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

    .line 2891
    const/4 v11, 0x0

    move v1, v11

    :goto_b7
    const/4 v2, 0x2

    if-ge v1, v2, :cond_10d

    .line 2892
    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    int-to-float v3, v1

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sub-float/2addr v4, v2

    .line 2893
    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    const v5, 0x3e3851ec    # 0.18f

    mul-float/2addr v4, v5

    const v5, 0x3f51eb85    # 0.82f

    add-float/2addr v4, v5

    mul-float/2addr v4, v8

    invoke-static {v4, v11, v11, v11}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 2894
    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v15

    add-float/2addr v2, v9

    mul-float/2addr v3, v10

    add-float/2addr v2, v3

    div-float v3, v14, v12

    add-float/2addr v2, v3

    .line 2895
    aget-object v3, v0, v1

    iget-object v4, v6, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    const/high16 v5, 0x41400000    # 12.0f

    iget v15, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v15, v5

    sub-float v5, v14, v15

    invoke-static {v3, v4, v5}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object v3

    .line 2896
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

    .line 2891
    add-int/lit8 v1, v1, 0x1

    const v15, 0x40066666    # 2.1f

    goto :goto_b7

    .line 2898
    :cond_10d
    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v1, 0x418af5c3    # 17.37f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v9, v0, v2

    .line 2899
    add-float v10, p2, v13

    .line 2900
    const/high16 v0, 0x41880000    # 17.0f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v3, v1, v0

    .line 2901
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    sub-float v1, v9, v3

    sub-float v2, v10, v3

    add-float v4, v9, v3

    add-float v5, v10, v3

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2902
    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFI)V

    .line 2903
    const v0, 0x3fb0a3d7    # 1.38f

    iget v1, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    .line 2904
    const v0, 0x41373333    # 11.45f

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    sub-float/2addr v2, v1

    div-float/2addr v2, v12

    .line 2905
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2906
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-static {v8, v11, v11, v11}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2907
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

    .line 2908
    iget-object v5, v6, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    move v2, v10

    move v4, v11

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 2909
    return-void
.end method

.method private drawSheetEdge(Landroid/graphics/Canvas;F)V
    .registers 30

    .line 566
    move-object/from16 v0, p0

    move/from16 v7, p2

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v1

    int-to-float v8, v1

    .line 567
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->closeLift:F

    const/high16 v2, 0x41c00000    # 24.0f

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    div-float/2addr v1, v3

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v9

    .line 568
    const v1, 0x3b83126f    # 0.004f

    cmpg-float v1, v9, v1

    if-lez v1, :cond_134

    const/4 v10, 0x0

    cmpg-float v1, v8, v10

    if-gtz v1, :cond_23

    goto/16 :goto_134

    .line 569
    :cond_23
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeShadow:Landroid/graphics/LinearGradient;

    const/high16 v2, 0x41f00000    # 30.0f

    if-eqz v1, :cond_31

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeFor:F

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    cmpl-float v1, v1, v3

    if-eqz v1, :cond_89

    .line 570
    :cond_31
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeFor:F

    .line 571
    new-instance v1, Landroid/graphics/LinearGradient;

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v15, v3, v2

    const/16 v17, 0x0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/high16 v16, 0x5a000000

    move-object v11, v1

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeShadow:Landroid/graphics/LinearGradient;

    .line 572
    new-instance v1, Landroid/graphics/LinearGradient;

    const/high16 v3, -0x3df80000    # -34.0f

    iget v4, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v21, v4, v3

    const v25, 0x2effffff

    sget-object v26, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const v24, 0xffffff

    move-object/from16 v19, v1

    invoke-direct/range {v19 .. v26}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeLip:Landroid/graphics/LinearGradient;

    .line 573
    new-instance v1, Landroid/graphics/LinearGradient;

    const v3, -0x19000001

    const v4, 0xffffff

    const v5, -0x4c000001

    filled-new-array {v4, v5, v3, v5, v4}, [I

    move-result-object v16

    const/4 v3, 0x5

    new-array v3, v3, [F

    fill-array-data v3, :array_136

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, 0x0

    move-object v11, v1

    move-object/from16 v17, v3

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeRim:Landroid/graphics/LinearGradient;

    .line 577
    :cond_89
    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 578
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->edgePaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 580
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeAt:Landroid/graphics/Matrix;

    invoke-virtual {v3, v10, v7}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 581
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeShadow:Landroid/graphics/LinearGradient;

    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeAt:Landroid/graphics/Matrix;

    invoke-virtual {v3, v4}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 582
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->edgePaint:Landroid/graphics/Paint;

    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeShadow:Landroid/graphics/LinearGradient;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 583
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->edgePaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 584
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    add-float v5, v7, v1

    iget-object v6, v0, Ldev/flexy/controlcenter/NotifCenter;->edgePaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    move/from16 v3, p2

    move v4, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 586
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeLip:Landroid/graphics/LinearGradient;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeAt:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 587
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->edgePaint:Landroid/graphics/Paint;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeLip:Landroid/graphics/LinearGradient;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 588
    const/high16 v1, 0x42080000    # 34.0f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v3, v7, v2

    iget-object v6, v0, Ldev/flexy/controlcenter/NotifCenter;->edgePaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    move/from16 v5, p2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 590
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeAt:Landroid/graphics/Matrix;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v8, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 591
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeAt:Landroid/graphics/Matrix;

    invoke-virtual {v1, v10, v7}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 592
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeRim:Landroid/graphics/LinearGradient;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeAt:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 593
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->edgePaint:Landroid/graphics/Paint;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->edgeRim:Landroid/graphics/LinearGradient;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 594
    const v1, 0x3fa66666    # 1.3f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v3, v7, v2

    iget-object v6, v0, Ldev/flexy/controlcenter/NotifCenter;->edgePaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 596
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->edgePaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 597
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->edgePaint:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 598
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->edgePaint:Landroid/graphics/Paint;

    const/high16 v2, 0x42700000    # 60.0f

    mul-float/2addr v9, v2

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 599
    const v1, 0x3f4ccccd    # 0.8f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float v5, v7, v2

    iget-object v6, v0, Ldev/flexy/controlcenter/NotifCenter;->edgePaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    move/from16 v3, p2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 600
    return-void

    .line 568
    :cond_134
    :goto_134
    return-void

    nop

    :array_136
    .array-data 4
        0x0
        0x3e3851ec    # 0.18f
        0x3f000000    # 0.5f
        0x3f51eb85    # 0.82f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawShot(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;FF)V
    .registers 15

    .line 1813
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

    .line 1814
    :cond_1f
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result p5

    .line 1815
    :goto_23
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    neg-int v0, v0

    int-to-float v0, v0

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1816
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

    .line 1817
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1818
    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v3, p6, v0

    const/high16 v4, 0x40000000    # 2.0f

    const/4 v5, 0x0

    if-gez v3, :cond_6d

    .line 1819
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, v5, v5, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1820
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    mul-float/2addr v1, p6

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1821
    cmpl-float p2, p6, v5

    if-lez p2, :cond_83

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, v5, v5, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_83

    .line 1823
    :cond_6d
    iget-object p4, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, v5, v5, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1824
    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    sub-float/2addr p6, v0

    mul-float/2addr p6, v1

    mul-float/2addr p6, v4

    invoke-static {p6}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1825
    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v5, v5, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1827
    :cond_83
    :goto_83
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1828
    invoke-virtual {p1, p5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1829
    return-void
.end method

.method private drawStack(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V
    .registers 6

    .line 3390
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->inStack:Z

    .line 3392
    const/4 v0, 0x0

    :try_start_4
    invoke-direct {p0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/NotifCenter;->drawStack0(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_b

    .line 3394
    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->inStack:Z

    .line 3395
    nop

    .line 3396
    return-void

    .line 3394
    :catchall_b
    move-exception p1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->inStack:Z

    .line 3395
    throw p1
.end method

.method private drawStack0(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V
    .registers 33

    .line 3399
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v0, p2

    iget-object v11, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 3400
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v8, 0x1

    sub-int/2addr v1, v8

    const/4 v12, 0x3

    invoke-static {v12, v1}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 3401
    iget v1, v9, Ldev/flexy/controlcenter/NotifCenter;->left:F

    invoke-direct {v9, v11}, Ldev/flexy/controlcenter/NotifCenter;->offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v2

    add-float v14, v1, v2

    .line 3402
    iget v1, v11, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    add-float v15, p3, v1

    .line 3403
    iget v1, v9, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v2, v9, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/high16 v16, 0x40000000    # 2.0f

    div-float v2, v2, v16

    add-float v7, v1, v2

    .line 3404
    iget-object v1, v9, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    iget-object v2, v11, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-static/range {p3 .. p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3406
    nop

    .line 3408
    iget-object v1, v9, Ldev/flexy/controlcenter/NotifCenter;->stackPrev:Ljava/util/Map;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 3409
    if-lt v13, v8, :cond_4e

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    goto :goto_4f

    :cond_4e
    const/4 v2, 0x0

    .line 3410
    :goto_4f
    const/4 v6, 0x0

    if-eqz v1, :cond_7e

    iget v3, v9, Ldev/flexy/controlcenter/NotifCenter;->t:F

    const v4, 0x44898000    # 1100.0f

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_7e

    aget-object v3, v1, v6

    iget-object v4, v11, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7e

    iget-object v3, v11, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    aget-object v1, v1, v8

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7e

    .line 3411
    iget-object v1, v9, Ldev/flexy/controlcenter/NotifCenter;->stackPromo:Ljava/util/Map;

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3413
    :cond_7e
    iget-object v1, v9, Ldev/flexy/controlcenter/NotifCenter;->stackPrev:Ljava/util/Map;

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    iget-object v4, v11, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3414
    iget-object v1, v9, Ldev/flexy/controlcenter/NotifCenter;->stackPromo:Ljava/util/Map;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 3415
    const/4 v5, 0x0

    const/high16 v17, 0x3f800000    # 1.0f

    if-eqz v1, :cond_c4

    .line 3416
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v18

    sub-long v2, v2, v18

    long-to-float v1, v2

    const/high16 v2, 0x43aa0000    # 340.0f

    div-float/2addr v1, v2

    .line 3417
    cmpl-float v2, v1, v17

    if-ltz v2, :cond_b4

    .line 3418
    iget-object v1, v9, Ldev/flexy/controlcenter/NotifCenter;->stackPromo:Ljava/util/Map;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c4

    .line 3420
    :cond_b4
    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->EASE:Landroid/view/animation/PathInterpolator;

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v2, v1}, Landroid/view/animation/PathInterpolator;->getInterpolation(F)F

    move-result v1

    .line 3421
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    move/from16 v18, v1

    goto :goto_c6

    .line 3425
    :cond_c4
    :goto_c4
    move/from16 v18, v17

    :goto_c6
    move v4, v13

    :goto_c7
    if-lt v4, v8, :cond_1d4

    .line 3426
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 3427
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->STACK_SCALE:[F

    add-int/lit8 v2, v4, -0x1

    aget v1, v1, v2

    .line 3428
    sget-object v19, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    aget v19, v19, v2

    iget v5, v9, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v19, v19, v5

    add-float v19, v15, v19

    .line 3429
    cmpg-float v5, v18, v17

    if-gez v5, :cond_116

    .line 3430
    add-int/lit8 v5, v4, 0x1

    invoke-static {v12, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 3431
    sget-object v19, Ldev/flexy/controlcenter/NotifCenter;->STACK_SCALE:[F

    sub-int/2addr v5, v8

    aget v19, v19, v5

    sget-object v21, Ldev/flexy/controlcenter/NotifCenter;->STACK_SCALE:[F

    aget v21, v21, v5

    sub-float v1, v1, v21

    mul-float v1, v1, v18

    add-float v1, v19, v1

    .line 3432
    sget-object v19, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    aget v19, v19, v5

    sget-object v21, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    aget v2, v21, v2

    sget-object v21, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    aget v5, v21, v5

    sub-float/2addr v2, v5

    mul-float v2, v2, v18

    add-float v19, v19, v2

    iget v2, v9, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v19, v19, v2

    add-float v19, v15, v19

    move v5, v1

    move/from16 v2, v19

    goto :goto_119

    .line 3429
    :cond_116
    move v5, v1

    move/from16 v2, v19

    .line 3434
    :goto_119
    iget-object v1, v9, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    iget-object v6, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    iget v12, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sub-float v12, v2, v12

    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    invoke-interface {v1, v6, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3435
    iget-object v1, v9, Ldev/flexy/controlcenter/NotifCenter;->stackedScale:Ljava/util/Map;

    iget-object v6, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    invoke-interface {v1, v6, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3436
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v12

    .line 3437
    iget-object v1, v9, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 3438
    iget-object v6, v9, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    iget v1, v9, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    add-float v22, v14, v1

    iget v1, v9, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v23, 0x41b80000    # 23.0f

    mul-float v24, v1, v23

    move-object/from16 v1, p0

    move v8, v2

    move-object v2, v6

    move-object v6, v3

    move v3, v14

    move-object/from16 v25, v11

    move v11, v4

    move/from16 v4, p3

    move/from16 v26, v14

    move v14, v5

    move/from16 v5, v22

    move/from16 v20, v13

    move-object v13, v6

    move v6, v15

    move/from16 v19, v12

    move v12, v7

    move/from16 v7, v24

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter;->addSquircle(Landroid/graphics/Path;FFFFF)V

    .line 3439
    const/4 v7, 0x1

    :goto_165
    if-ge v7, v11, :cond_1a6

    .line 3440
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 3441
    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->STACK_SCALE:[F

    add-int/lit8 v3, v7, -0x1

    aget v2, v2, v3

    .line 3442
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    aget v3, v4, v3

    iget v4, v9, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v4

    add-float v6, v15, v3

    .line 3443
    iget v3, v9, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    mul-float/2addr v3, v2

    .line 3444
    iget-object v4, v9, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    div-float v3, v3, v16

    sub-float v5, v12, v3

    iget v1, v1, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    mul-float/2addr v1, v2

    sub-float v22, v6, v1

    add-float v24, v12, v3

    iget v1, v9, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v1, v1, v23

    mul-float v27, v1, v2

    move-object/from16 v1, p0

    move-object v2, v4

    move v3, v5

    move/from16 v4, v22

    move/from16 v5, v24

    move/from16 v22, v7

    move/from16 v7, v27

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter;->addSquircle(Landroid/graphics/Path;FFFFF)V

    .line 3439
    add-int/lit8 v7, v22, 0x1

    goto :goto_165

    .line 3446
    :cond_1a6
    iget-object v1, v9, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v10, v1}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 3447
    invoke-virtual {v10, v14, v14, v12, v8}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 3448
    iget v4, v9, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v1, v13, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sub-float v5, v8, v1

    iget v6, v9, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v13

    move/from16 v7, p4

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter;->drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V

    .line 3449
    move/from16 v1, v19

    invoke-virtual {v10, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 3425
    add-int/lit8 v4, v11, -0x1

    move v7, v12

    move/from16 v13, v20

    move-object/from16 v11, v25

    move/from16 v14, v26

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x1

    const/4 v12, 0x3

    goto/16 :goto_c7

    .line 3451
    :cond_1d4
    move v12, v7

    move-object/from16 v25, v11

    move/from16 v20, v13

    move/from16 v26, v14

    move/from16 v8, v20

    const/4 v1, 0x1

    if-lt v8, v1, :cond_1f0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, v26

    move/from16 v5, p3

    move v6, v15

    move/from16 v7, p4

    invoke-direct/range {v1 .. v8}, Ldev/flexy/controlcenter/NotifCenter;->seeThrough(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FFFFI)V

    .line 3452
    :cond_1f0
    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, v9, Ldev/flexy/controlcenter/NotifCenter;->badgeN:I

    .line 3453
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v8

    .line 3455
    cmpg-float v0, v18, v17

    if-gez v0, :cond_21f

    .line 3456
    :try_start_200
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F
    :try_end_202
    .catchall {:try_start_200 .. :try_end_202} :catchall_21c

    const/4 v11, 0x0

    :try_start_203
    aget v0, v0, v11

    iget v1, v9, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v1

    sub-float v1, v17, v18

    mul-float/2addr v0, v1

    .line 3457
    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->STACK_SCALE:[F

    aget v2, v2, v11

    sub-float v2, v2, v17

    mul-float/2addr v2, v1

    add-float v2, v2, v17

    .line 3458
    const/4 v1, 0x0

    invoke-virtual {v10, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 3459
    invoke-virtual {v10, v2, v2, v12, v15}, Landroid/graphics/Canvas;->scale(FFFF)V

    goto :goto_220

    .line 3463
    :catchall_21c
    move-exception v0

    const/4 v11, 0x0

    goto :goto_239

    .line 3455
    :cond_21f
    const/4 v11, 0x0

    .line 3461
    :goto_220
    iget v6, v9, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, v25

    move/from16 v4, v26

    move/from16 v5, p3

    move/from16 v7, p4

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter;->drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V
    :try_end_231
    .catchall {:try_start_203 .. :try_end_231} :catchall_238

    .line 3463
    invoke-virtual {v10, v8}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 3464
    iput v11, v9, Ldev/flexy/controlcenter/NotifCenter;->badgeN:I

    .line 3465
    nop

    .line 3466
    return-void

    .line 3463
    :catchall_238
    move-exception v0

    :goto_239
    invoke-virtual {v10, v8}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 3464
    iput v11, v9, Ldev/flexy/controlcenter/NotifCenter;->badgeN:I

    .line 3465
    throw v0
.end method

.method private drawStatus(Landroid/graphics/Canvas;F)V
    .registers 22

    .line 2813
    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    const/4 v1, 0x0

    cmpg-float v2, v9, v1

    if-gtz v2, :cond_c

    return-void

    .line 2814
    :cond_c
    sget-object v10, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    .line 2815
    if-nez v10, :cond_11

    return-void

    .line 2816
    :cond_11
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    sub-int/2addr v2, v3

    int-to-float v11, v2

    .line 2817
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

    .line 2818
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2820
    const v1, 0x4220c28f    # 40.19f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v7, v11, v2

    .line 2821
    const v1, 0x41cf851f    # 25.94f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v2, v7, v2

    .line 2822
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v14, 0x4155999a    # 13.35f

    mul-float/2addr v1, v14

    .line 2823
    div-float v3, v1, v12

    sub-float v3, v13, v3

    .line 2824
    const v4, 0x4089999a    # 4.3f

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    .line 2825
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

    .line 2826
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v6, v9

    invoke-static {v6}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 2827
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    add-float v6, v3, v1

    invoke-virtual {v4, v2, v3, v7, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2828
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v8, v1, v5, v5, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2829
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 2830
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 2831
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    iget-object v14, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    sget-object v12, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v14, v5, v5, v12}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 2832
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v8, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 2833
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->charging:Z

    if-eqz v1, :cond_9b

    const v1, -0xcb38a7

    goto :goto_ab

    :cond_9b
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->powerSave:Z

    if-eqz v1, :cond_a2

    const/16 v1, -0x3400

    goto :goto_ab

    .line 2834
    :cond_a2
    const/16 v1, 0x14

    if-gt v15, v1, :cond_aa

    const v1, -0xc4d0

    goto :goto_ab

    :cond_aa
    const/4 v1, -0x1

    .line 2835
    :goto_ab
    iget-object v5, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-static {v1, v9}, Ldev/flexy/controlcenter/NotifCenter;->withAlpha(IF)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2836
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

    .line 2837
    invoke-virtual {v8, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2838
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

    .line 2839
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

    .line 2840
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr v2, v3

    iget v4, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v8, v1, v2, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2842
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->wifiConnected:Z

    const v14, 0x3e99999a    # 0.3f

    if-eqz v1, :cond_1a3

    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-nez v1, :cond_1a3

    .line 2843
    const v1, 0x42a69eb8    # 83.31f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v15, v11, v2

    .line 2844
    const v1, 0x4198a3d7    # 19.08f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v16, v2, v1

    .line 2845
    const v1, 0x4161c28f    # 14.11f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v17, v2, v1

    .line 2846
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

    .line 2847
    :goto_13e
    if-ge v6, v2, :cond_192

    .line 2848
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

    .line 2849
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v7

    .line 2850
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 2851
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

    .line 2853
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v8, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 2854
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

    .line 2855
    invoke-virtual {v8, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2856
    goto :goto_1a3

    .line 2857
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

    .line 2861
    :cond_1a3
    :goto_1a3
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-eqz v1, :cond_1c9

    .line 2862
    const v1, 0x42dccccd    # 110.4f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v3, v11, v2

    const/high16 v1, 0x41880000    # 17.0f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v2, v1

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v2, 0x4155999a    # 13.35f

    mul-float v6, v1, v2

    invoke-static/range {p2 .. p2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v7

    const-string v2, "airplane"

    move-object/from16 v1, p1

    move v4, v13

    invoke-static/range {v1 .. v7}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    goto :goto_233

    .line 2863
    :cond_1c9
    iget-boolean v1, v10, Ldev/flexy/controlcenter/Controls$State;->hasSim:Z

    if-eqz v1, :cond_233

    .line 2864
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

    .line 2865
    new-array v4, v3, [F

    fill-array-data v4, :array_234

    .line 2866
    const v5, 0x40d5c28f    # 6.68f

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v5

    add-float/2addr v13, v6

    .line 2867
    nop

    :goto_1ec
    if-ge v2, v3, :cond_233

    .line 2868
    const v5, 0x40af0a3d    # 5.47f

    int-to-float v6, v2

    mul-float/2addr v6, v5

    const v5, 0x42f0a3d7    # 120.32f

    sub-float/2addr v5, v6

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v6

    sub-float v5, v11, v5

    .line 2869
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

    .line 2870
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

    .line 2871
    iget-object v5, v0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v7, 0x3f800000    # 1.0f

    mul-float/2addr v6, v7

    iget v10, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v10, v7

    iget-object v12, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v8, v5, v6, v10, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2867
    add-int/lit8 v2, v2, 0x1

    goto :goto_1ec

    .line 2874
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

    .line 1409
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1410
    const/4 v1, 0x0

    invoke-static {p0, p1, v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->dump(Landroid/view/View;Ljava/util/List;ILjava/lang/StringBuilder;)V

    .line 1411
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1412
    nop

    .line 1413
    const/4 p1, 0x1

    :goto_f
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v1, v0, :cond_59

    .line 1414
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit16 v2, v1, 0xdac

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1415
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_30

    .line 1416
    const/16 v2, 0xa

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v2

    .line 1417
    if-le v2, v1, :cond_30

    add-int/lit8 v2, v2, 0x1

    move v0, v2

    .line 1419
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

    .line 1420
    nop

    .line 1413
    add-int/lit8 p1, p1, 0x1

    move v1, v0

    goto :goto_f

    .line 1424
    :cond_59
    goto :goto_60

    .line 1422
    :catchall_5a
    move-exception p0

    .line 1423
    const-string p1, "notification center: dump"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1425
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

    .line 1428
    const/16 v0, 0xe

    if-gt p2, v0, :cond_135

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const v1, 0x9c40

    if-le v0, v1, :cond_f

    goto/16 :goto_135

    .line 1429
    :cond_f
    const/4 v0, 0x0

    move v1, v0

    :goto_11
    const/16 v2, 0x20

    if-ge v1, p2, :cond_1b

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 1430
    :cond_1b
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 1431
    const/16 v3, 0x2e

    invoke-virtual {v1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1432
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    const/4 v3, -0x1

    if-eq v1, v3, :cond_55

    .line 1434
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

    .line 1437
    goto :goto_55

    .line 1435
    :catchall_4f
    move-exception v1

    .line 1436
    const-string v1, " #?"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1439
    :cond_55
    :goto_55
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 1440
    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1441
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

    .line 1442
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

    .line 1443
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

    .line 1444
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

    .line 1445
    :cond_be
    invoke-virtual {p0}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 1446
    if-eqz v1, :cond_cf

    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_cf

    const-string v1, " clipped"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1447
    :cond_cf
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->isHidden(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_da

    const-string v1, " HIDDEN"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1448
    :cond_da
    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_102

    .line 1449
    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 1450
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

    .line 1452
    :cond_102
    const/16 v1, 0xa

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1453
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

    .line 1454
    :cond_11a
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_133

    .line 1455
    check-cast p0, Landroid/view/ViewGroup;

    .line 1456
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

    .line 1458
    :cond_133
    return-void

    .line 1453
    :cond_134
    :goto_134
    return-void

    .line 1428
    :cond_135
    :goto_135
    return-void
.end method

.method private edges(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V
    .registers 15

    .line 2984
    nop

    .line 2985
    nop

    .line 2986
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2987
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v2, p4

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v3}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2988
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

    .line 2989
    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 2988
    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->dark:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2990
    const v0, 0x3f19999a    # 0.6f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v0

    .line 2991
    sub-float/2addr p3, v3

    invoke-static {v2, p3}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 2992
    iget p3, p2, Landroid/graphics/RectF;->top:F

    add-float v6, p3, v3

    .line 2993
    iget p3, p2, Landroid/graphics/RectF;->bottom:F

    sub-float v8, p3, v3

    .line 2994
    sub-float p3, v8, v6

    invoke-direct {p0, p3, v9}, Ldev/flexy/controlcenter/NotifCenter;->litShader(FF)Landroid/graphics/LinearGradient;

    move-result-object p3

    .line 2995
    if-nez p3, :cond_56

    return-void

    .line 2996
    :cond_56
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v2, v6}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 2997
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {p3, v0}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 2998
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2999
    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    const v0, 0x3ed70a3d    # 0.42f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 3000
    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    const/high16 v0, 0x437f0000    # 255.0f

    invoke-static {p4}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result p4

    mul-float/2addr p4, v0

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 3001
    iget p3, p2, Landroid/graphics/RectF;->left:F

    add-float v5, p3, v3

    iget p2, p2, Landroid/graphics/RectF;->right:F

    sub-float v7, p2, v3

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object p2

    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 3002
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->lit:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3003
    return-void
.end method

.method private static ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;
    .registers 4

    .line 3868
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 3869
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

.method private emptyAt(F)Z
    .registers 6

    .line 4659
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 4660
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_e

    iget p1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v0, 0x5

    if-ne p1, v0, :cond_c

    goto :goto_d

    :cond_c
    move v1, v2

    :goto_d
    return v1

    .line 4661
    :cond_e
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    add-float/2addr v0, p1

    .line 4662
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->contentEnd()F

    move-result v3

    cmpl-float v0, v0, v3

    if-lez v0, :cond_24

    const/high16 v0, 0x42ee0000    # 119.0f

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->sy(F)F

    move-result v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_24

    goto :goto_25

    :cond_24
    move v1, v2

    :goto_25
    return v1
.end method

.method private endBar(Z)V
    .registers 6

    .line 5077
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrubbing:Z

    if-nez v0, :cond_5

    return-void

    .line 5078
    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrubbing:Z

    .line 5079
    if-eqz p1, :cond_1e

    iget-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-ltz p1, :cond_1e

    .line 5080
    iget-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Media;->seekTo(J)V

    .line 5081
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLetGo:J

    goto :goto_22

    .line 5083
    :cond_1e
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    .line 5085
    :goto_22
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 5086
    return-void
.end method

.method private endPage(Landroid/view/MotionEvent;FZ)V
    .registers 9

    .line 4371
    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->sign()F

    move-result p1

    .line 4372
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pageTx:F

    .line 4373
    neg-float v1, v0

    mul-float/2addr v1, p1

    .line 4374
    neg-float p2, p2

    mul-float/2addr p2, p1

    .line 4375
    nop

    .line 4377
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez p3, :cond_42

    :try_start_f
    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->canJump()Z

    move-result p3

    if-eqz p3, :cond_42

    .line 4378
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result p3

    int-to-float p3, p3

    const/high16 v4, 0x40400000    # 3.0f

    div-float/2addr p3, v4

    cmpl-float p3, v1, p3

    if-gtz p3, :cond_34

    iget p3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const v4, 0x44228000    # 650.0f

    mul-float/2addr p3, v4

    cmpl-float p3, p2, p3

    if-lez p3, :cond_42

    iget p3, p0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr p3, v4

    cmpl-float p3, v1, p3

    if-lez p3, :cond_42

    :cond_34
    iget p3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F
    :try_end_36
    .catchall {:try_start_f .. :try_end_36} :catchall_3f

    const/high16 v1, -0x3cb80000    # -200.0f

    mul-float/2addr p3, v1

    cmpl-float p2, p2, p3

    if-lez p2, :cond_42

    move p2, v2

    goto :goto_43

    .line 4379
    :catchall_3f
    move-exception p2

    .line 4380
    move p2, v3

    goto :goto_44

    .line 4378
    :cond_42
    move p2, v3

    .line 4381
    :goto_43
    nop

    .line 4382
    :goto_44
    nop

    .line 4383
    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->pageBusy:Z

    .line 4384
    if-eqz p2, :cond_51

    neg-float p1, p1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result p3

    int-to-float p3, p3

    mul-float/2addr p1, p3

    goto :goto_52

    :cond_51
    const/4 p1, 0x0

    .line 4385
    :goto_52
    const/4 p3, 0x2

    new-array p3, p3, [F

    aput v0, p3, v3

    aput p1, p3, v2

    invoke-static {p3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 4386
    if-eqz p2, :cond_62

    const-wide/16 v0, 0xe6

    goto :goto_64

    :cond_62
    const-wide/16 v0, 0x12c

    :goto_64
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 4387
    sget-object p3, Ldev/flexy/controlcenter/NotifCenter;->EASE:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, p3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 4388
    new-array p3, v2, [Z

    aput-boolean v3, p3, v3

    .line 4389
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$17;

    invoke-direct {v0, p0, p2, p3}, Ldev/flexy/controlcenter/NotifCenter$17;-><init>(Ldev/flexy/controlcenter/NotifCenter;Z[Z)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 4400
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$18;

    invoke-direct {v0, p0, p2, p3}, Ldev/flexy/controlcenter/NotifCenter$18;-><init>(Ldev/flexy/controlcenter/NotifCenter;Z[Z)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 4427
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->pageAnim:Landroid/animation/ValueAnimator;

    .line 4428
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 4429
    return-void
.end method

.method private endPress()V
    .registers 3

    .line 4535
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressKey:Ljava/lang/String;

    if-eqz v0, :cond_1f

    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressDown:Z

    if-nez v0, :cond_9

    goto :goto_1f

    .line 4536
    :cond_9
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressDown:Z

    .line 4537
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-eqz v0, :cond_15

    .line 4539
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressUpAt:J

    goto :goto_1b

    .line 4541
    :cond_15
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressUpAt:J

    .line 4543
    :goto_1b
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 4544
    return-void

    .line 4535
    :cond_1f
    :goto_1f
    return-void
.end method

.method private endTouch()V
    .registers 2

    .line 4432
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->endPress()V

    .line 4433
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    if-eqz v0, :cond_c

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 4434
    :cond_c
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->stopSeek()V

    .line 4435
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->endBar(Z)V

    .line 4436
    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->barDown:Z

    .line 4437
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->releaseSkip()V

    .line 4438
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 4439
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_26

    .line 4440
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 4441
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    .line 4443
    :cond_26
    return-void
.end method

.method private static face(IF)Landroid/graphics/Typeface;
    .registers 3

    .line 2498
    nop

    .line 2500
    :try_start_1
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Symbols;->text(IF)Landroid/graphics/Typeface;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    .line 2503
    goto :goto_8

    .line 2501
    :catchall_6
    move-exception p1

    const/4 p1, 0x0

    .line 2504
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

    .line 1469
    const/4 v0, 0x0

    if-eqz p1, :cond_29

    if-nez p0, :cond_6

    goto :goto_29

    .line 1470
    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v1, p1, :cond_d

    return-object p0

    .line 1471
    :cond_d
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_28

    .line 1472
    check-cast p0, Landroid/view/ViewGroup;

    .line 1473
    const/4 v1, 0x0

    :goto_14
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_28

    .line 1474
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1}, Ldev/flexy/controlcenter/NotifCenter;->find(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    .line 1475
    if-eqz v2, :cond_25

    return-object v2

    .line 1473
    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 1478
    :cond_28
    return-object v0

    .line 1469
    :cond_29
    :goto_29
    return-object v0
.end method

.method private findStatusClock()V
    .registers 10

    .line 1602
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clockFound:Z

    .line 1604
    :try_start_3
    const-string v1, "android.view.WindowManagerGlobal"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1605
    const-string v2, "getInstance"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1606
    const-string v3, "mRoots"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 1607
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1608
    new-instance v4, Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1609
    const-string v1, "clock"

    invoke-static {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->id(Landroid/view/View;Ljava/lang/String;)I

    move-result v1

    .line 1610
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getRootView()Landroid/view/View;

    move-result-object v2

    .line 1611
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3b
    :goto_3b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1612
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "getView"

    new-array v8, v0, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v0, [Ljava/lang/Object;

    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 1613
    instance-of v6, v5, Landroid/view/View;

    if-eqz v6, :cond_3b

    if-ne v5, v2, :cond_5e

    goto :goto_3b

    .line 1614
    :cond_5e
    check-cast v5, Landroid/view/View;

    .line 1615
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 1616
    instance-of v7, v6, Landroid/view/WindowManager$LayoutParams;

    if-eqz v7, :cond_3b

    check-cast v6, Landroid/view/WindowManager$LayoutParams;

    iget v6, v6, Landroid/view/WindowManager$LayoutParams;->type:I

    const/16 v7, 0x7d0

    if-eq v6, v7, :cond_71

    .line 1618
    goto :goto_3b

    .line 1620
    :cond_71
    invoke-static {v5, v1}, Ldev/flexy/controlcenter/NotifCenter;->find(Landroid/view/View;I)Landroid/view/View;

    move-result-object v5

    .line 1621
    instance-of v6, v5, Landroid/widget/TextView;

    if-eqz v6, :cond_3b

    invoke-virtual {v5}, Landroid/view/View;->isShown()Z

    move-result v6

    if-nez v6, :cond_80

    goto :goto_3b

    .line 1622
    :cond_80
    check-cast v5, Landroid/widget/TextView;

    .line 1623
    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    .line 1624
    if-eqz v6, :cond_3b

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_8f

    goto :goto_3b

    .line 1625
    :cond_8f
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 1626
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->getLocationOnScreen([I)V

    .line 1627
    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1628
    invoke-virtual {v5}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    iget-object v7, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v4, v2, v0, v6, v7}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1629
    invoke-virtual {v5}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v2

    .line 1630
    const/4 v4, 0x0

    if-eqz v2, :cond_b2

    invoke-virtual {v2, v0}, Landroid/text/Layout;->getLineLeft(I)F

    move-result v2

    goto :goto_b3

    :cond_b2
    move v2, v4

    .line 1631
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

    .line 1633
    aget v1, v1, v3

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    sub-int/2addr v1, v2

    invoke-virtual {v5}, Landroid/widget/TextView;->getBaseline()I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->clockBase:F

    .line 1634
    invoke-virtual {v5}, Landroid/widget/TextView;->getTextSize()F

    move-result v1

    invoke-virtual {v5}, Landroid/widget/TextView;->getScaleY()F

    move-result v2

    mul-float/2addr v1, v2

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->clockSize:F

    .line 1635
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->clockSize:F

    cmpl-float v1, v1, v4

    if-lez v1, :cond_e6

    move v0, v3

    :cond_e6
    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clockFound:Z
    :try_end_e8
    .catchall {:try_start_3 .. :try_end_e8} :catchall_ea

    .line 1636
    return-void

    .line 1640
    :cond_e9
    goto :goto_f0

    .line 1638
    :catchall_ea
    move-exception v0

    .line 1639
    const-string v1, "notification center: status bar clock"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1641
    :goto_f0
    return-void
.end method

.method private foldClearable(Ldev/flexy/controlcenter/NotifCenter$Row;)Z
    .registers 5

    .line 3145
    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 3146
    :cond_6
    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-boolean v2, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v2, :cond_c

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    const/4 p1, 0x1

    return p1

    .line 3147
    :cond_28
    return v1
.end method

.method private foldLessLeft(Ljava/lang/String;)F
    .registers 6

    .line 3152
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v3, v1, v2}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 3153
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->right:F

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41e00000    # 28.0f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    sub-float/2addr p1, v0

    return p1
.end method

.method private follow()V
    .registers 4

    .line 1230
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pageDrag:Z

    if-eqz v0, :cond_5

    return-void

    .line 1231
    :cond_5
    nop

    .line 1232
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v0, :cond_26

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_26

    .line 1233
    nop

    .line 1235
    const/high16 v0, 0x3f800000    # 1.0f

    :try_start_12
    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->sign()F

    move-result v1
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_17

    .line 1238
    goto :goto_19

    .line 1236
    :catchall_17
    move-exception v1

    .line 1237
    move v1, v0

    .line 1239
    :goto_19
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->ncShare()F

    move-result v2

    sub-float/2addr v2, v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v2, v0

    mul-float/2addr v2, v1

    goto :goto_27

    .line 1241
    :cond_26
    const/4 v2, 0x0

    :goto_27
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getTranslationX()F

    move-result v0

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_32

    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/NotifCenter;->setTranslationX(F)V

    .line 1242
    :cond_32
    return-void
.end method

.method private fonts()V
    .registers 6

    .line 2469
    invoke-static {}, Ldev/flexy/controlcenter/Symbols;->text()Landroid/graphics/Typeface;

    move-result-object v0

    .line 2470
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsFor:F

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    cmpl-float v1, v1, v2

    if-nez v1, :cond_11

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsTf:Landroid/graphics/Typeface;

    if-ne v1, v0, :cond_11

    return-void

    .line 2471
    :cond_11
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsFor:F

    .line 2472
    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsTf:Landroid/graphics/Typeface;

    .line 2473
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    const/16 v1, 0x24e

    const v2, 0x420c3d71    # 35.06f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2474
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2475
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    const v2, 0x41bae148    # 23.36f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2476
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2477
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    const/16 v2, 0x1fe

    const/high16 v3, 0x41500000    # 13.0f

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2478
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->labelP:Landroid/text/TextPaint;

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2479
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    const v2, 0x4164cccd    # 14.3f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2480
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2481
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    const/16 v3, 0x190

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2482
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v2

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2483
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2484
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v2

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2485
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    const/high16 v2, 0x41880000    # 17.0f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2486
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->song:Landroid/text/TextPaint;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2487
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2488
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->artist:Landroid/text/TextPaint;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2489
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    const/high16 v1, 0x41480000    # 12.5f

    invoke-static {v3, v1}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2490
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clockP:Landroid/text/TextPaint;

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2492
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 2493
    const v1, 0x418f3333    # 17.9f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    iget v1, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v1, v0

    sub-float/2addr v2, v1

    iput v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lineExtra:F

    .line 2494
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->textAt:J

    .line 2495
    return-void
.end method

.method private static freeText(Landroid/app/Notification$Action;)Z
    .registers 5

    .line 5245
    invoke-virtual {p0}, Landroid/app/Notification$Action;->getRemoteInputs()[Landroid/app/RemoteInput;

    move-result-object p0

    .line 5246
    const/4 v0, 0x0

    if-nez p0, :cond_8

    return v0

    .line 5247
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

    .line 5248
    :cond_19
    return v0
.end method

.method private glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFI)V
    .registers 13

    .line 2919
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2920
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    ushr-int/lit8 v1, p5, 0x18

    int-to-float v1, v1

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v1, v2

    mul-float/2addr v1, p4

    invoke-static {p5, v1}, Ldev/flexy/controlcenter/NotifCenter;->withAlpha(IF)I

    move-result p5

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 2921
    iget v2, p2, Landroid/graphics/RectF;->left:F

    iget v3, p2, Landroid/graphics/RectF;->top:F

    iget v4, p2, Landroid/graphics/RectF;->right:F

    iget v5, p2, Landroid/graphics/RectF;->bottom:F

    move-object v1, p0

    move v6, p3

    invoke-direct/range {v1 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object p5

    .line 2922
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p5, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2923
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->iconsOnly:Z

    if-eqz v0, :cond_2e

    return-void

    .line 2924
    :cond_2e
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v1

    const v2, 0x3f99999a    # 1.2f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_41

    invoke-direct {p0, p1, p5, p2, p4}, Ldev/flexy/controlcenter/NotifCenter;->glow(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/RectF;F)V

    .line 2925
    :cond_41
    invoke-direct {p0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/NotifCenter;->edges(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V

    .line 2926
    return-void
.end method

.method private glow(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/RectF;F)V
    .registers 22

    .line 2934
    move-object/from16 v0, p0

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->height()F

    move-result v5

    .line 2935
    const/4 v9, 0x0

    cmpg-float v1, v5, v9

    if-gtz v1, :cond_c

    return-void

    .line 2936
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

    .line 2937
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->glows:Ljava/util/HashMap;

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/LinearGradient;

    .line 2938
    if-nez v1, :cond_c3

    .line 2939
    nop

    .line 2940
    const v1, 0x400ccccd    # 2.2f

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    div-float/2addr v2, v5

    .line 2941
    const v1, 0x4059999a    # 3.4f

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v1

    div-float/2addr v3, v5

    .line 2942
    const/16 v1, 0xe

    new-array v7, v1, [F

    .line 2943
    new-array v6, v1, [I

    .line 2944
    const/4 v1, 0x0

    move v4, v1

    :goto_48
    const v8, 0x3ccccccd    # 0.025f

    const/high16 v12, 0x3f400000    # 0.75f

    const v13, 0x3efae148    # 0.49f

    const/4 v14, 0x6

    if-gt v4, v14, :cond_72

    .line 2945
    int-to-float v14, v4

    mul-float/2addr v14, v2

    mul-float/2addr v14, v12

    invoke-static {v13, v14}, Ljava/lang/Math;->min(FF)F

    move-result v12

    .line 2946
    aput v12, v7, v4

    .line 2947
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

    .line 2944
    add-int/lit8 v4, v4, 0x1

    goto :goto_48

    .line 2949
    :cond_72
    nop

    :goto_73
    if-gt v1, v14, :cond_ae

    .line 2950
    rsub-int/lit8 v2, v1, 0x6

    int-to-float v2, v2

    mul-float/2addr v2, v3

    mul-float/2addr v2, v12

    invoke-static {v13, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 2951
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

    .line 2952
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

    .line 2949
    const/high16 v12, 0x3f400000    # 0.75f

    const v13, 0x3efae148    # 0.49f

    const/4 v14, 0x6

    goto :goto_73

    .line 2954
    :cond_ae
    new-instance v12, Landroid/graphics/LinearGradient;

    const/4 v4, 0x0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, v12

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 2955
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->glows:Ljava/util/HashMap;

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v12

    .line 2957
    :cond_c3
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    move-object/from16 v3, p3

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {v2, v9, v3}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 2958
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 2959
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2960
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2961
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v2, 0x437f0000    # 255.0f

    invoke-static/range {p4 .. p4}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v3

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2962
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    invoke-virtual {v2, v3, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2963
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2964
    return-void
.end method

.method private static group(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;Landroid/service/notification/NotificationListenerService$Ranking;)I
    .registers 9

    .line 2025
    iget-object v0, p1, Landroid/app/Notification;->category:Ljava/lang/String;

    .line 2026
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 2027
    const-string v2, "call"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_fe

    const-string v2, "missed_call"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_fe

    .line 2028
    const-string v2, "dialer"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_fe

    const-string v2, "incallui"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_fe

    const-string v2, ".phone"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_36

    goto/16 :goto_fe

    .line 2031
    :cond_36
    iget v2, p1, Landroid/app/Notification;->flags:I

    const/4 v3, 0x2

    and-int/2addr v2, v3

    if-eqz v2, :cond_68

    .line 2032
    const-string v2, "progress"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x0

    if-nez v2, :cond_67

    .line 2033
    const-string v2, "navigation"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_67

    .line 2034
    const-string v2, "stopwatch"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_67

    .line 2035
    const-string v2, "workout"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_67

    iget-object v2, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 2036
    const-string v5, "android.progressMax"

    invoke-virtual {v2, v5, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-lez v2, :cond_68

    .line 2037
    :cond_67
    return v4

    .line 2039
    :cond_68
    const-string v2, "alarm"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_fd

    const-string v2, "reminder"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_fd

    .line 2040
    const-string v4, "event"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_fd

    const-string v4, "calendar"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_fd

    .line 2041
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_fd

    const-string v2, "clockpackage"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_fd

    .line 2042
    const-string v2, "deskclock"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_9f

    goto :goto_fd

    .line 2045
    :cond_9f
    invoke-static {p0, p1, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->bank(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a6

    return v3

    .line 2046
    :cond_a6
    const-string p0, "msg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_fb

    const-string p0, "email"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_fb

    if-eqz p2, :cond_be

    .line 2047
    invoke-virtual {p2}, Landroid/service/notification/NotificationListenerService$Ranking;->isConversation()Z

    move-result p0

    if-nez p0, :cond_fb

    :cond_be
    iget-object p0, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 2048
    const-string p1, "android.messages"

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_fb

    .line 2049
    const-string p0, "messag"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_fb

    const-string p0, "whatsapp"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_fb

    const-string p0, "telegram"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_fb

    .line 2050
    const-string p0, "viber"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_fb

    const-string p0, "mail"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_fb

    const-string p0, ".mms"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_f9

    goto :goto_fb

    .line 2053
    :cond_f9
    const/4 p0, 0x4

    return p0

    .line 2051
    :cond_fb
    :goto_fb
    const/4 p0, 0x3

    return p0

    .line 2043
    :cond_fd
    :goto_fd
    return v3

    .line 2029
    :cond_fe
    :goto_fe
    const/4 p0, 0x1

    return p0
.end method

.method private static guard()V
    .registers 2

    .line 1208
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 1209
    if-eqz v0, :cond_15

    iget-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v1, :cond_15

    .line 1210
    const/4 v1, 0x1

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->hideOneUi(Z)V

    .line 1211
    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter;->follow()V

    .line 1213
    :cond_15
    return-void
.end method

.method private hNow(Ldev/flexy/controlcenter/NotifCenter$Item;)F
    .registers 4

    .line 2463
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->inStack:Z

    if-eqz v0, :cond_7

    iget p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    return p1

    .line 2464
    :cond_7
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->grow:Ljava/util/Map;

    iget-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 2465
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

    .line 2544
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

    .line 2545
    :cond_13
    iput-wide p1, p0, Ldev/flexy/controlcenter/NotifCenter;->textAt:J

    .line 2546
    new-instance p1, Ljava/util/Date;

    invoke-direct {p1}, Ljava/util/Date;-><init>()V

    .line 2547
    new-instance p2, Ljava/text/SimpleDateFormat;

    .line 2548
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

    .line 2549
    invoke-virtual {p2, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    .line 2550
    new-instance p2, Ljava/text/SimpleDateFormat;

    .line 2551
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-string v1, "MMMdEEE"

    invoke-static {v0, v1}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2552
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {p2, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {p2, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    .line 2553
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->timeText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2, v0, v1}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2554
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeInkL:F

    .line 2555
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeInkW:F

    .line 2556
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeP:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    const-string v0, "0123456789"

    const/16 v1, 0xa

    invoke-virtual {p1, v0, v2, v1, p2}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2557
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    neg-int p1, p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->timeDigits:F

    .line 2558
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->dateText:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p1, p2, v2, v3, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2559
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateInkL:F

    .line 2560
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateInkW:F

    .line 2561
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateP:Landroid/text/TextPaint;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p1, v0, v2, v1, p2}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 2562
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    neg-int p1, p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->dateDigits:F

    .line 2563
    return-void
.end method

.method private heart(Landroid/graphics/Canvas;FFFIZ)V
    .registers 52

    .line 3730
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v9, p2

    move/from16 v10, p5

    const/high16 v2, 0x3fe00000    # 1.75f

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v11, v3, v2

    .line 3731
    if-eqz p6, :cond_13

    move/from16 v2, p4

    goto :goto_19

    :cond_13
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v11, v2

    sub-float v2, p4, v2

    .line 3732
    :goto_19
    const v3, 0x3f47ae14    # 0.78f

    mul-float/2addr v3, v2

    sub-float v3, p3, v3

    .line 3733
    const v4, 0x3f6b851f    # 0.92f

    mul-float/2addr v4, v2

    add-float v8, p3, v4

    .line 3734
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 3735
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    const v5, 0x3e6147ae    # 0.22f

    mul-float/2addr v5, v2

    add-float v12, v3, v5

    invoke-virtual {v4, v9, v12}, Landroid/graphics/Path;->moveTo(FF)V

    .line 3736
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

    .line 3738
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

    .line 3740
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

    .line 3742
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    add-float v5, v9, v20

    add-float v41, v9, v16

    add-float v43, v9, v15

    move-object/from16 v38, v2

    move/from16 v39, v5

    invoke-virtual/range {v38 .. v44}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 3744
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    add-float v26, v9, v14

    add-float v28, v9, v13

    add-float v30, v9, v24

    move-object/from16 v25, v2

    invoke-virtual/range {v25 .. v31}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 3746
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    add-float v3, v9, v22

    move/from16 v4, v23

    move/from16 v6, v21

    move v8, v12

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 3748
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 3749
    if-eqz p6, :cond_f6

    .line 3750
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3751
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 3752
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_10e

    .line 3754
    :cond_f6
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 3755
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 3756
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 3757
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->line:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 3759
    :goto_10e
    return-void
.end method

.method private static hideOneUi(Z)V
    .registers 10

    .line 1265
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->host:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 1266
    const-wide/16 v1, 0x0

    if-nez p0, :cond_62

    .line 1267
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

    .line 1268
    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter$Hid;->v:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 1269
    if-nez v4, :cond_2a

    goto :goto_12

    .line 1270
    :cond_2a
    invoke-virtual {v4}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v5

    .line 1271
    if-eqz v5, :cond_39

    invoke-virtual {v5}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_39

    invoke-virtual {v4, v3}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 1272
    :cond_39
    invoke-virtual {v4}, Landroid/view/View;->getTranslationX()F

    move-result v3

    invoke-static {v4}, Ldev/flexy/controlcenter/NotifCenter;->away(Landroid/view/View;)F

    move-result v5

    cmpl-float v3, v3, v5

    if-nez v3, :cond_4a

    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$Hid;->tx:F

    invoke-virtual {v4, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 1273
    :cond_4a
    goto :goto_12

    .line 1274
    :cond_4b
    sget-object p0, Ldev/flexy/controlcenter/NotifCenter;->hidden:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    .line 1275
    sget-object p0, Ldev/flexy/controlcenter/NotifCenter;->others:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    .line 1276
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    .line 1277
    sput-wide v1, Ldev/flexy/controlcenter/NotifCenter;->scannedAt:J

    .line 1278
    const/4 p0, -0x1

    sput p0, Ldev/flexy/controlcenter/NotifCenter;->scannedState:I

    .line 1279
    return-void

    .line 1281
    :cond_62
    if-nez v0, :cond_65

    return-void

    .line 1282
    :cond_65
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 1283
    sget-wide v5, Ldev/flexy/controlcenter/NotifCenter;->scannedAt:J

    cmp-long p0, v5, v1

    const/4 v1, 0x1

    if-eqz p0, :cond_80

    sget-wide v5, Ldev/flexy/controlcenter/NotifCenter;->scannedAt:J

    sub-long v5, v3, v5

    const-wide/16 v7, 0x190

    cmp-long p0, v5, v7

    if-gtz p0, :cond_80

    sget p0, Ldev/flexy/controlcenter/NotifCenter;->scannedState:I

    sget v2, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    if-eq p0, v2, :cond_14e

    .line 1284
    :cond_80
    sput-wide v3, Ldev/flexy/controlcenter/NotifCenter;->scannedAt:J

    .line 1285
    sget p0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    sput p0, Ldev/flexy/controlcenter/NotifCenter;->scannedState:I

    .line 1286
    sget-object p0, Ldev/flexy/controlcenter/NotifCenter;->others:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    .line 1287
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getRootView()Landroid/view/View;

    move-result-object p0

    .line 1288
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 1289
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->HIDE_IDS:[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_99
    if-ge v6, v4, :cond_ad

    aget-object v7, v3, v6

    .line 1290
    invoke-static {v0, v7}, Ldev/flexy/controlcenter/NotifCenter;->id(Landroid/view/View;Ljava/lang/String;)I

    move-result v7

    .line 1291
    if-eqz v7, :cond_aa

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1289
    :cond_aa
    add-int/lit8 v6, v6, 0x1

    goto :goto_99

    .line 1293
    :cond_ad
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1294
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/flexy/controlcenter/NotifCenter;

    .line 1295
    if-eqz v4, :cond_bf

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1296
    :cond_bf
    invoke-static {p0, v3}, Ldev/flexy/controlcenter/NotifCenter;->collectCc(Landroid/view/View;Ljava/util/ArrayList;)V

    .line 1297
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1298
    invoke-static {p0, v2, v3, v4}, Ldev/flexy/controlcenter/NotifCenter;->scan(Landroid/view/View;Ljava/util/Set;Ljava/util/List;Ljava/util/List;)V

    .line 1299
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->motionChild(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 1300
    if-eqz v0, :cond_f5

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f5

    .line 1301
    nop

    .line 1302
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v6, v1

    :goto_dc
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_f0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    .line 1303
    invoke-static {v0, v7}, Ldev/flexy/controlcenter/NotifCenter;->holds(Landroid/view/View;Landroid/view/View;)Z

    move-result v7

    if-eqz v7, :cond_ef

    move v6, v5

    .line 1304
    :cond_ef
    goto :goto_dc

    .line 1305
    :cond_f0
    if-eqz v6, :cond_f5

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1307
    :cond_f5
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_145

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 1308
    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->isHidden(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10c

    goto :goto_f9

    .line 1309
    :cond_10c
    invoke-virtual {v2}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v4

    .line 1310
    if-eqz v4, :cond_123

    invoke-virtual {v4}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_123

    .line 1312
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->others:Ljava/util/ArrayList;

    new-instance v5, Ljava/lang/ref/WeakReference;

    invoke-direct {v5, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1313
    goto :goto_f9

    .line 1315
    :cond_123
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->hidden:Ljava/util/ArrayList;

    new-instance v5, Ldev/flexy/controlcenter/NotifCenter$Hid;

    invoke-direct {v5, v2}, Ldev/flexy/controlcenter/NotifCenter$Hid;-><init>(Landroid/view/View;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1316
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_144

    const-string v4, "NotificationStackScroll"

    invoke-static {v2, v4}, Ldev/flexy/controlcenter/NotifCenter;->kind(Landroid/view/View;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_144

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v4, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    .line 1317
    :cond_144
    goto :goto_f9

    .line 1318
    :cond_145
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->dumped:Z

    if-nez v0, :cond_14e

    .line 1319
    sput-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->dumped:Z

    .line 1320
    invoke-static {p0, v3}, Ldev/flexy/controlcenter/NotifCenter;->dump(Landroid/view/View;Ljava/util/List;)V

    .line 1325
    :cond_14e
    sget-object p0, Ldev/flexy/controlcenter/NotifCenter;->others:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    sub-int/2addr p0, v1

    :goto_155
    if-ltz p0, :cond_192

    .line 1326
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->others:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 1327
    if-nez v0, :cond_16d

    .line 1328
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->others:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1329
    goto :goto_18f

    .line 1331
    :cond_16d
    invoke-virtual {v0}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 1332
    if-eqz v1, :cond_17a

    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_17a

    goto :goto_18f

    .line 1333
    :cond_17a
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->others:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1334
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->isHidden(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18f

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->hidden:Ljava/util/ArrayList;

    new-instance v2, Ldev/flexy/controlcenter/NotifCenter$Hid;

    invoke-direct {v2, v0}, Ldev/flexy/controlcenter/NotifCenter$Hid;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1325
    :cond_18f
    :goto_18f
    add-int/lit8 p0, p0, -0x1

    goto :goto_155

    .line 1336
    :cond_192
    sget-object p0, Ldev/flexy/controlcenter/NotifCenter;->hidden:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_198
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Hid;

    .line 1337
    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Hid;->v:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 1338
    if-nez v0, :cond_1af

    goto :goto_198

    .line 1339
    :cond_1af
    invoke-virtual {v0}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 1340
    if-eqz v1, :cond_1bb

    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1c0

    :cond_1bb
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->NOTHING:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 1341
    :cond_1c0
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->away(Landroid/view/View;)F

    move-result v1

    .line 1342
    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    move-result v2

    cmpl-float v2, v2, v1

    if-eqz v2, :cond_1cf

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 1343
    :cond_1cf
    goto :goto_198

    .line 1344
    :cond_1d0
    return-void
.end method

.method private static holds(Landroid/view/View;Landroid/view/View;)Z
    .registers 3

    .line 1367
    nop

    :goto_1
    instance-of v0, p1, Landroid/view/View;

    if-eqz v0, :cond_10

    .line 1368
    if-ne p1, p0, :cond_9

    const/4 p0, 0x1

    return p0

    .line 1367
    :cond_9
    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_1

    .line 1370
    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private homeAt(F)Z
    .registers 5

    .line 431
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->homeBottom()F

    move-result v0

    const/high16 v1, 0x42080000    # 34.0f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_10

    const/4 p1, 0x1

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    return p1
.end method

.method private homeBack(F)V
    .registers 6

    .line 453
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->homeAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->homeAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 454
    :cond_9
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->homeLift:F

    .line 455
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1a

    .line 456
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setHomeLift(F)V

    .line 457
    return-void

    .line 459
    :cond_1a
    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_4e

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->homeAnim:Landroid/animation/ValueAnimator;

    .line 460
    neg-float p1, p1

    div-float/2addr p1, v0

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 v1, -0x3de00000    # -40.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 461
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->homeAnim:Landroid/animation/ValueAnimator;

    const v2, 0x3eb033ac

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v1, v2, v3, p1}, Ldev/flexy/controlcenter/Motion;->spring(Landroid/animation/ValueAnimator;FFF)V

    .line 462
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->homeAnim:Landroid/animation/ValueAnimator;

    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$2;

    invoke-direct {v1, p0, v0}, Ldev/flexy/controlcenter/NotifCenter$2;-><init>(Ldev/flexy/controlcenter/NotifCenter;F)V

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 468
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->homeAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 469
    return-void

    :array_4e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private homeBottom()F
    .registers 3

    .line 426
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    if-lez v0, :cond_a

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    sub-int/2addr v0, v1

    goto :goto_e

    :cond_a
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v0

    :goto_e
    int-to-float v0, v0

    .line 427
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method private homeCommit()V
    .registers 4

    .line 473
    nop

    .line 474
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    .line 475
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    const/16 v2, 0x3e8

    invoke-virtual {v0, v2}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 476
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 478
    :cond_17
    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->homeCommit(F)V

    .line 479
    return-void
.end method

.method private homeCommit(F)V
    .registers 4

    .line 483
    const/4 v0, 0x7

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 484
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z

    .line 485
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->sheetH()F

    move-result v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, p1, v1}, Ldev/flexy/controlcenter/NotifCenter;->closeTo(FFZ)V

    .line 486
    return-void
.end method

.method private icon(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 11

    .line 2072
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    .line 2073
    :cond_11
    nop

    .line 2074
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

    .line 2076
    const/4 v1, 0x0

    :try_start_26
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    .line 2077
    if-eqz v2, :cond_5e

    .line 2078
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 2079
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 2080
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

    .line 2082
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v7, v7, v0, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    invoke-virtual {v4, v2, v1, v5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2083
    move-object v1, v3

    goto :goto_80

    .line 2084
    :cond_5e
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->oneUiIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 2085
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, p1, v2}, Ldev/flexy/controlcenter/NcIcons;->report(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    .line 2086
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 2087
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 2088
    const/4 v5, 0x0

    invoke-virtual {v2, v5, v5, v0, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 2089
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_7f
    .catchall {:try_start_26 .. :try_end_7f} :catchall_81

    move-object v1, v3

    .line 2093
    :goto_80
    goto :goto_83

    .line 2091
    :catchall_81
    move-exception v0

    .line 2092
    nop

    .line 2094
    :goto_83
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2095
    return-object v1
.end method

.method private static id(Landroid/view/View;Ljava/lang/String;)I
    .registers 4

    .line 1462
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

    .line 1463
    :catchall_13
    move-exception p0

    .line 1464
    const/4 p0, 0x0

    return p0
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .registers 11

    .line 827
    const-string v0, "notification center: "

    const-string v1, "dispatchTouchEvent"

    sget-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->hooked:Z

    if-eqz v2, :cond_9

    return-void

    .line 828
    :cond_9
    const/4 v2, 0x1

    sput-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->hooked:Z

    .line 830
    const/4 v2, 0x0

    :try_start_d
    const-string v3, "com.android.systemui.statusbar.NotificationListener"

    invoke-static {v3, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 831
    new-instance v4, Ldev/flexy/controlcenter/NotifCenter$5;

    invoke-direct {v4}, Ldev/flexy/controlcenter/NotifCenter$5;-><init>()V

    .line 844
    invoke-static {v3, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->size()I

    move-result v5

    .line 845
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

    .line 847
    invoke-static {v3, v8, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->size()I

    move-result v8

    add-int/2addr v5, v8

    .line 845
    add-int/lit8 v7, v7, 0x1

    goto :goto_2d

    .line 849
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

    .line 850
    invoke-static {p0}, Ldev/flexy/controlcenter/NcTapGuard;->install(Ljava/lang/ClassLoader;)V
    :try_end_5b
    .catchall {:try_start_d .. :try_end_5b} :catchall_5c

    .line 853
    goto :goto_62

    .line 851
    :catchall_5c
    move-exception v3

    .line 852
    const-string v4, "notification center: no com.android.systemui.statusbar.NotificationListener"

    invoke-static {v4, v3}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 858
    :goto_62
    :try_start_62
    const-string v3, "com.android.systemui.shade.NotificationShadeWindowView"

    invoke-static {v3, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 859
    new-instance v4, Ldev/flexy/controlcenter/NotifCenter$6;

    invoke-direct {v4}, Ldev/flexy/controlcenter/NotifCenter$6;-><init>()V

    invoke-static {v3, v1, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v3

    .line 872
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    .line 873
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
    :try_end_8f
    .catchall {:try_start_62 .. :try_end_8f} :catchall_90

    .line 876
    goto :goto_96

    .line 874
    :catchall_90
    move-exception v0

    .line 875
    const-string v3, "notification center: no com.android.systemui.shade.NotificationShadeWindowView"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 880
    :goto_96
    :try_start_96
    const-string v0, "com.android.systemui.statusbar.notification.stack.NotificationStackScrollLayout"

    invoke-static {v0, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 881
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$7;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$7;-><init>()V

    .line 890
    invoke-static {p0, v1, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 891
    const-string v1, "onInterceptTouchEvent"

    invoke-static {p0, v1, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 892
    const-string v1, "onTouchEvent"

    invoke-static {p0, v1, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_ae
    .catchall {:try_start_96 .. :try_end_ae} :catchall_af

    .line 895
    goto :goto_b5

    .line 893
    :catchall_af
    move-exception p0

    .line 894
    const-string v0, "notification center: no com.android.systemui.statusbar.notification.stack.NotificationStackScrollLayout"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 896
    :goto_b5
    return-void
.end method

.method static isHidden(Ljava/lang/Object;)Z
    .registers 4

    .line 1347
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 1348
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

    .line 1349
    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Hid;->v:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_20

    const/4 p0, 0x1

    return p0

    .line 1350
    :cond_20
    goto :goto_a

    .line 1351
    :cond_21
    return v0
.end method

.method private static kind(Landroid/view/View;Ljava/lang/String;)Z
    .registers 5

    .line 1374
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    :goto_4
    const/4 v0, 0x0

    if-eqz p0, :cond_3d

    const-class v1, Landroid/view/View;

    if-eq p0, v1, :cond_3d

    const-class v1, Landroid/view/ViewGroup;

    if-eq p0, v1, :cond_3d

    .line 1375
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 1376
    const-string v2, "android."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3c

    const-string v2, "java."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_24

    goto :goto_3c

    .line 1377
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

    .line 1374
    :cond_37
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_4

    .line 1376
    :cond_3c
    :goto_3c
    return v0

    .line 1379
    :cond_3d
    return v0
.end method

.method private label(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 2058
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 2059
    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 2060
    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 2061
    if-eqz p1, :cond_18

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_19

    :cond_18
    return-object v0

    .line 2062
    :catchall_19
    move-exception p1

    .line 2063
    return-object v0
.end method

.method private layoutRows()V
    .registers 15

    .line 2154
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 2155
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2156
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v1

    .line 2157
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v2

    .line 2158
    if-lez v1, :cond_2a1

    if-gtz v2, :cond_16

    goto/16 :goto_2a1

    .line 2159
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

    .line 2162
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 2163
    const/4 v4, 0x0

    cmpl-float v5, v3, v4

    if-lez v5, :cond_4b

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v6, 0x3fa00000    # 1.25f

    mul-float/2addr v3, v6

    invoke-static {v5, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iput v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    .line 2164
    :cond_4b
    sget-boolean v3, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v3, :cond_57

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    invoke-static {p0, v3}, Ldev/flexy/controlcenter/NcLayout;->unit(Landroid/view/View;F)F

    move-result v3

    iput v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    .line 2165
    :cond_57
    int-to-float v1, v1

    const/high16 v3, 0x41d80000    # 27.0f

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v3

    sub-float/2addr v1, v5

    .line 2166
    const/high16 v3, 0x44020000    # 520.0f

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v3

    invoke-static {v1, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iput v3, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    .line 2167
    const v3, 0x415547ae    # 13.33f

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v3

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    sub-float/2addr v1, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    add-float/2addr v5, v1

    iput v5, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    .line 2168
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    add-float/2addr v1, v3

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->right:F

    .line 2169
    sget-boolean v1, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v1, :cond_86

    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->place(Landroid/view/View;)V

    .line 2170
    :cond_86
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->fonts()V

    .line 2171
    const/high16 v1, 0x42680000    # 58.0f

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->sy(F)F

    move-result v9

    const/high16 v1, 0x42300000    # 44.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v10, v3, v1

    const/4 v11, 0x0

    const/4 v6, 0x0

    const-string v7, "header"

    const/4 v8, -0x1

    move-object v5, p0

    invoke-direct/range {v5 .. v11}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    .line 2172
    const/high16 v1, 0x42ee0000    # 119.0f

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->sy(F)F

    move-result v9

    const v1, 0x41fa6666    # 31.3f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v10, v3, v1

    const/4 v6, 0x1

    const-string v7, "seg"

    const/4 v8, 0x0

    invoke-direct/range {v5 .. v11}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    .line 2173
    const v1, 0x43269eb8    # 166.62f

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->sy(F)F

    move-result v9

    .line 2174
    nop

    .line 2175
    nop

    .line 2176
    invoke-static {}, Ldev/flexy/controlcenter/Media;->has()Z

    move-result v1

    const/4 v3, 0x0

    const/4 v8, 0x1

    if-eqz v1, :cond_d6

    .line 2177
    const v1, 0x431cfae1    # 156.98f

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v10, v5, v1

    const/4 v11, 0x0

    const/4 v6, 0x2

    const-string v7, "media"

    move-object v5, p0

    invoke-direct/range {v5 .. v11}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v9

    .line 2178
    const/4 v8, 0x2

    move v1, v0

    goto :goto_d7

    .line 2176
    :cond_d6
    move v1, v3

    .line 2180
    :goto_d7
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 2181
    iget-object v6, p0, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_e2
    :goto_e2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_fc

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v10, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v11, v7, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v10, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_e2

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e2

    .line 2182
    :cond_fc
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_100
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_110

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {p0, v7}, Ldev/flexy/controlcenter/NotifCenter;->measure(Ldev/flexy/controlcenter/NotifCenter$Item;)V

    goto :goto_100

    .line 2183
    :cond_110
    iput v8, p0, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    .line 2184
    iput-boolean v1, p0, Ldev/flexy/controlcenter/NotifCenter;->lyAny:Z

    .line 2185
    sget v1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    const/high16 v6, 0x42080000    # 34.0f

    if-ne v1, v0, :cond_122

    .line 2186
    const-string v1, "recent"

    invoke-direct {p0, v5, v1, v9}, Ldev/flexy/controlcenter/NotifCenter;->addGroup(Ljava/util/List;Ljava/lang/String;F)F

    move-result v1

    goto/16 :goto_22a

    .line 2188
    :cond_122
    move v1, v3

    :goto_123
    const/4 v7, 0x4

    if-gt v1, v7, :cond_229

    .line 2189
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 2190
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_12f
    :goto_12f
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_143

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v12, v11, Ldev/flexy/controlcenter/NotifCenter$Item;->group:I

    if-ne v12, v1, :cond_12f

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12f

    .line 2191
    :cond_143
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_14b

    goto/16 :goto_225

    .line 2192
    :cond_14b
    const-string v10, "priority"

    if-ne v1, v7, :cond_20f

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v11

    if-le v11, v0, :cond_20f

    invoke-static {v8}, Ldev/flexy/controlcenter/NotifCenter;->allOneApp(Ljava/util/List;)Z

    move-result v11

    if-nez v11, :cond_20f

    .line 2194
    iget-boolean v11, p0, Ldev/flexy/controlcenter/NotifCenter;->lyAny:Z

    if-eqz v11, :cond_166

    const v11, 0x41f4cccd    # 30.6f

    iget v12, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v12, v11

    goto :goto_167

    :cond_166
    move v12, v4

    :goto_167
    add-float/2addr v9, v12

    .line 2195
    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->lyAny:Z

    .line 2196
    iget-object v11, p0, Ldev/flexy/controlcenter/NotifCenter;->openStacks:Ljava/util/Set;

    const-string v12, "rest"

    invoke-interface {v11, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1bb

    .line 2197
    new-instance v10, Ldev/flexy/controlcenter/NotifCenter$Row;

    invoke-direct {v10}, Ldev/flexy/controlcenter/NotifCenter$Row;-><init>()V

    .line 2198
    iput v7, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    .line 2199
    const-string v7, "stack:rest"

    iput-object v7, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    .line 2200
    iget v7, p0, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    add-int/lit8 v11, v7, 0x1

    iput v11, p0, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    iput v7, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    .line 2201
    iput v9, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 2202
    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldev/flexy/controlcenter/NotifCenter$Item;

    iput-object v7, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 2203
    iput-object v8, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    .line 2204
    iput-object v12, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->stackId:Ljava/lang/String;

    .line 2205
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v0

    const/4 v11, 0x3

    invoke-static {v11, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 2206
    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v8, v8, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sget-object v11, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    sub-int/2addr v7, v0

    aget v7, v11, v7

    iget v11, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v7, v11

    add-float/2addr v8, v7

    iput v8, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    .line 2207
    iget-object v7, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2208
    iget v7, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v9, v7

    .line 2209
    goto :goto_225

    .line 2211
    :cond_1bb
    new-instance v7, Ldev/flexy/controlcenter/NotifCenter$Row;

    invoke-direct {v7}, Ldev/flexy/controlcenter/NotifCenter$Row;-><init>()V

    .line 2212
    const/4 v11, 0x6

    iput v11, v7, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    .line 2213
    const-string v11, "fold:rest"

    iput-object v11, v7, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    .line 2214
    iget v11, p0, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    add-int/lit8 v13, v11, 0x1

    iput v13, p0, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    iput v11, v7, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    .line 2215
    iput v9, v7, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 2216
    iget v11, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v11, v6

    iput v11, v7, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    .line 2217
    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldev/flexy/controlcenter/NotifCenter$Item;

    iput-object v11, v7, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 2218
    iput-object v8, v7, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    .line 2219
    iput-object v12, v7, Ldev/flexy/controlcenter/NotifCenter$Row;->stackId:Ljava/lang/String;

    .line 2220
    const-string v11, "\u0414\u0440\u0443\u0433\u0438\u0435 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u044f"

    const-string v12, "Other Notifications"

    invoke-static {v11, v12}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v7, Ldev/flexy/controlcenter/NotifCenter$Row;->foldTitle:Ljava/lang/String;

    .line 2221
    iget-object v11, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v11, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2222
    iget v7, v7, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v9, v7

    .line 2223
    iput-boolean v3, p0, Ldev/flexy/controlcenter/NotifCenter;->lyAny:Z

    .line 2224
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v8, v7, v9}, Ldev/flexy/controlcenter/NotifCenter;->addGroup(Ljava/util/List;Ljava/lang/String;F)F

    move-result v7

    .line 2225
    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->lyAny:Z

    .line 2226
    move v9, v7

    goto :goto_225

    .line 2228
    :cond_20f
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v8, v7, v9}, Ldev/flexy/controlcenter/NotifCenter;->addGroup(Ljava/util/List;Ljava/lang/String;F)F

    move-result v7

    move v9, v7

    .line 2188
    :goto_225
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_123

    :cond_229
    move v1, v9

    .line 2231
    :goto_22a
    iget v10, p0, Ldev/flexy/controlcenter/NotifCenter;->lyOrder:I

    .line 2232
    iget-boolean v3, p0, Ldev/flexy/controlcenter/NotifCenter;->lyAny:Z

    .line 2233
    if-nez v3, :cond_244

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v6

    add-float v11, v1, v3

    const/high16 v1, 0x42200000    # 40.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v12, v3, v1

    const/4 v13, 0x0

    const/4 v8, 0x5

    const-string v9, "empty"

    move-object v7, p0

    invoke-direct/range {v7 .. v13}, Ldev/flexy/controlcenter/NotifCenter;->add(ILjava/lang/String;IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v1

    .line 2234
    :cond_244
    const/high16 v3, 0x42400000    # 48.0f

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v3

    add-float/2addr v1, v5

    .line 2235
    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    .line 2236
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v1, v0, :cond_25f

    .line 2240
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->dragScroll:F

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->banded(F)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    goto :goto_29d

    .line 2241
    :cond_25f
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_268

    goto :goto_29d

    .line 2243
    :cond_268
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_283

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    const v1, 0x44898000    # 1100.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_283

    invoke-static {}, Ldev/flexy/controlcenter/Motion;->reduced()Z

    move-result v0

    if-nez v0, :cond_283

    .line 2246
    invoke-direct {p0, v4}, Ldev/flexy/controlcenter/NotifCenter;->bandBack(F)Z

    goto :goto_29d

    .line 2247
    :cond_283
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bandAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_28f

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->bandAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_29d

    .line 2248
    :cond_28f
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 2250
    :cond_29d
    :goto_29d
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->settleRows()V

    .line 2251
    return-void

    .line 2158
    :cond_2a1
    :goto_2a1
    return-void
.end method

.method private lensOver(Landroid/graphics/Canvas;IFFF)V
    .registers 31

    .line 3314
    move-object/from16 v8, p0

    move-object/from16 v0, p1

    move/from16 v9, p2

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_249

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v1

    if-eqz v1, :cond_249

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v1, p5, v1

    if-gtz v1, :cond_1b

    goto/16 :goto_249

    .line 3315
    :cond_1b
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 3316
    iget-object v2, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    if-nez v2, :cond_28

    return-void

    .line 3317
    :cond_28
    iget-object v2, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v8, v2}, Ldev/flexy/controlcenter/NotifCenter;->hNow(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v2

    .line 3318
    add-float v10, p3, v2

    .line 3319
    nop

    .line 3320
    add-int/lit8 v3, v9, 0x1

    move v4, v9

    :goto_34
    iget-object v5, v8, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    const/4 v11, 0x0

    if-ge v3, v5, :cond_7d

    .line 3321
    iget-object v5, v8, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 3322
    iget v6, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v7, 0x3

    if-ne v6, v7, :cond_7d

    iget-object v6, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    if-nez v6, :cond_4f

    goto :goto_7d

    .line 3323
    :cond_4f
    iget-object v6, v8, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v7, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    .line 3324
    if-eqz v6, :cond_5e

    aget v6, v6, v11

    goto :goto_60

    :cond_5e
    iget v6, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 3325
    :goto_60
    const/high16 v7, 0x3f000000    # 0.5f

    sub-float v12, v10, v7

    cmpl-float v12, v6, v12

    if-gez v12, :cond_7d

    iget v5, v5, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    sub-float/2addr v6, v5

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpg-float v5, v5, v7

    if-gtz v5, :cond_74

    goto :goto_7d

    .line 3326
    :cond_74
    nop

    .line 3320
    add-int/lit8 v4, v3, 0x1

    move/from16 v24, v4

    move v4, v3

    move/from16 v3, v24

    goto :goto_34

    .line 3328
    :cond_7d
    :goto_7d
    if-ne v4, v9, :cond_80

    return-void

    .line 3330
    :cond_80
    :try_start_80
    iget v3, v8, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v5, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float v12, v3, v5

    .line 3331
    iget v3, v8, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v8, v1}, Ldev/flexy/controlcenter/NotifCenter;->offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v1

    add-float/2addr v3, v1

    .line 3333
    sub-float v1, v3, v12

    mul-float v1, v1, p4

    add-float v13, v12, v1

    .line 3334
    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    add-float/2addr v3, v1

    sub-float/2addr v3, v12

    mul-float v3, v3, p4

    add-float v14, v12, v3

    .line 3335
    mul-float v2, v2, p4

    sub-float v15, v10, v2

    .line 3336
    sub-float v1, v14, v13

    .line 3337
    sub-float v2, v10, v15

    .line 3338
    iget v3, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v5, 0x41c00000    # 24.0f

    mul-float v22, v3, v5

    .line 3339
    mul-float v6, v6, v22

    add-float v3, v1, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 3340
    add-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 3341
    if-lez v3, :cond_241

    if-gtz v5, :cond_c1

    goto/16 :goto_241

    .line 3342
    :cond_c1
    iget-object v6, v8, Ldev/flexy/controlcenter/NotifCenter;->moveLensShader:Landroid/graphics/RuntimeShader;

    if-nez v6, :cond_ce

    new-instance v6, Landroid/graphics/RuntimeShader;

    const-string v7, "uniform shader content;\nuniform float4 box;\nuniform float rad;\nuniform float lensH;\nuniform float lensA;\nhalf4 main(float2 p) {\n    float2 c = (box.xy + box.zw) * 0.5;\n    float2 hs = (box.zw - box.xy) * 0.5;\n    float2 d = p - c;\n    float2 q = abs(d) - (hs - float2(rad));\n    float2 s = float2(d.x < 0.0 ? -1.0 : 1.0, d.y < 0.0 ? -1.0 : 1.0);\n    float2 qo = max(q, float2(0.0));\n    float e = rad - length(qo) - min(max(q.x, q.y), 0.0);\n    float2 g;\n    if (q.x > 0.0 || q.y > 0.0) g = normalize(qo) * s;\n    else g = q.x > q.y ? float2(s.x, 0.0) : float2(0.0, s.y);\n    float t = 1.0 - clamp(e / lensH, 0.0, 1.0);\n    float k = lensA * (1.0 - sqrt(max(1.0 - t * t, 0.0)));\n    return content.eval(p + g * k);\n}\n"

    invoke-direct {v6, v7}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    iput-object v6, v8, Ldev/flexy/controlcenter/NotifCenter;->moveLensShader:Landroid/graphics/RuntimeShader;

    .line 3343
    :cond_ce
    int-to-long v6, v3

    const/16 v16, 0x28

    shl-long v6, v6, v16

    move/from16 v23, v12

    int-to-long v11, v5

    const/16 v16, 0x14

    shl-long v11, v11, v16

    xor-long/2addr v6, v11

    iget v11, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v12, 0x42c80000    # 100.0f

    mul-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    int-to-long v11, v11

    xor-long/2addr v6, v11

    .line 3344
    iget-object v11, v8, Ldev/flexy/controlcenter/NotifCenter;->moveLensEffect:Landroid/graphics/RenderEffect;

    if-eqz v11, :cond_f2

    move v11, v13

    iget-wide v12, v8, Ldev/flexy/controlcenter/NotifCenter;->moveLensKey:J

    cmp-long v12, v6, v12

    if-eqz v12, :cond_146

    goto :goto_f3

    :cond_f2
    move v11, v13

    .line 3345
    :goto_f3
    iput-wide v6, v8, Ldev/flexy/controlcenter/NotifCenter;->moveLensKey:J

    .line 3346
    iget-object v6, v8, Ldev/flexy/controlcenter/NotifCenter;->moveLensShader:Landroid/graphics/RuntimeShader;

    const-string v17, "box"

    add-float v20, v22, v1

    add-float v21, v22, v2

    move-object/from16 v16, v6

    move/from16 v18, v22

    move/from16 v19, v22

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    .line 3347
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->moveLensShader:Landroid/graphics/RuntimeShader;

    const-string v2, "rad"

    iget v6, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v7, 0x41b80000    # 23.0f

    mul-float/2addr v6, v7

    mul-float v6, v6, p4

    invoke-virtual {v1, v2, v6}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 3348
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->moveLensShader:Landroid/graphics/RuntimeShader;

    const-string v2, "lensH"

    iget v6, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v7, 0x41200000    # 10.0f

    mul-float/2addr v6, v7

    invoke-virtual {v1, v2, v6}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 3349
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->moveLensShader:Landroid/graphics/RuntimeShader;

    const-string v2, "lensA"

    iget v6, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v7, 0x40800000    # 4.0f

    mul-float/2addr v6, v7

    invoke-virtual {v1, v2, v6}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 3350
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->moveLensShader:Landroid/graphics/RuntimeShader;

    const-string v2, "content"

    .line 3351
    invoke-static {v1, v2}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object v1

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v7

    iget v6, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v7

    sget-object v7, Landroid/graphics/Shader$TileMode;->DECAL:Landroid/graphics/Shader$TileMode;

    .line 3352
    invoke-static {v2, v6, v7}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v2

    .line 3350
    invoke-static {v1, v2}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object v1

    iput-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->moveLensEffect:Landroid/graphics/RenderEffect;

    .line 3354
    :cond_146
    :goto_146
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->lensNodes:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->lensUsed:I

    if-gt v1, v2, :cond_15d

    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->lensNodes:Ljava/util/ArrayList;

    new-instance v2, Landroid/graphics/RenderNode;

    const-string v6, "ncLens"

    invoke-direct {v2, v6}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_146

    .line 3355
    :cond_15d
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->lensNodes:Ljava/util/ArrayList;

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->lensUsed:I

    add-int/lit8 v6, v2, 0x1

    iput v6, v8, Ldev/flexy/controlcenter/NotifCenter;->lensUsed:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Landroid/graphics/RenderNode;

    .line 3356
    const/4 v1, 0x0

    invoke-virtual {v12, v1, v1, v3, v5}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 3357
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->moveLensEffect:Landroid/graphics/RenderEffect;

    invoke-virtual {v12, v1}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 3358
    invoke-static/range {p5 .. p5}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v1

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v1, v2

    invoke-virtual {v12, v1}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    .line 3359
    invoke-virtual {v12, v3, v5}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v13
    :try_end_184
    .catchall {:try_start_80 .. :try_end_184} :catchall_242

    .line 3361
    sub-float v1, v22, v11

    sub-float v2, v22, v15

    :try_start_188
    invoke-virtual {v13, v1, v2}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 3362
    const/4 v1, 0x1

    iput-boolean v1, v8, Ldev/flexy/controlcenter/NotifCenter;->iconsOnly:Z

    .line 3364
    move v7, v4

    :goto_18f
    if-le v7, v9, :cond_20c

    .line 3365
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 3366
    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v3, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 3367
    if-eqz v2, :cond_1a9

    const/4 v3, 0x0

    aget v2, v2, v3

    goto :goto_1ab

    :cond_1a9
    iget v2, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    :goto_1ab
    move v5, v2

    .line 3368
    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->grow:Ljava/util/Map;

    iget-object v3, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 3369
    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v2, :cond_1be

    const/4 v4, 0x2

    aget v2, v2, v4

    goto :goto_1bf

    :cond_1be
    move v2, v3

    .line 3370
    :goto_1bf
    invoke-virtual {v13}, Landroid/graphics/RecordingCanvas;->save()I

    move-result v6

    .line 3371
    sub-float v3, v2, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3a83126f    # 0.001f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_1dd

    iget-object v3, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v8, v3}, Ldev/flexy/controlcenter/NotifCenter;->hNow(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v3

    add-float/2addr v3, v5

    move/from16 v4, v23

    invoke-virtual {v13, v2, v2, v4, v3}, Landroid/graphics/RecordingCanvas;->scale(FFFF)V

    goto :goto_1df

    :cond_1dd
    move/from16 v4, v23

    .line 3372
    :goto_1df
    iget-object v3, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v8, v1}, Ldev/flexy/controlcenter/NotifCenter;->offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v1

    add-float v16, v2, v1

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/high16 v17, 0x3f800000    # 1.0f

    move-object/from16 v1, p0

    move/from16 v18, v2

    move-object v2, v13

    move/from16 v19, v4

    move/from16 v4, v16

    move v9, v6

    move/from16 v6, v18

    move/from16 v16, v7

    move/from16 v7, v17

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter;->drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V

    .line 3373
    invoke-virtual {v13, v9}, Landroid/graphics/RecordingCanvas;->restoreToCount(I)V
    :try_end_205
    .catchall {:try_start_188 .. :try_end_205} :catchall_239

    .line 3364
    add-int/lit8 v7, v16, -0x1

    move/from16 v9, p2

    move/from16 v23, v19

    goto :goto_18f

    .line 3376
    :cond_20c
    const/4 v1, 0x0

    :try_start_20d
    iput-boolean v1, v8, Ldev/flexy/controlcenter/NotifCenter;->iconsOnly:Z

    .line 3377
    invoke-virtual {v12}, Landroid/graphics/RenderNode;->endRecording()V

    .line 3378
    nop

    .line 3379
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v7

    .line 3380
    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v2, 0x41b80000    # 23.0f

    mul-float/2addr v1, v2

    mul-float v6, v1, p4

    move-object/from16 v1, p0

    move v2, v11

    move v3, v15

    move v4, v14

    move v5, v10

    invoke-direct/range {v1 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->squircle(FFFFF)Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 3381
    sub-float v13, v11, v22

    sub-float v15, v15, v22

    invoke-virtual {v0, v13, v15}, Landroid/graphics/Canvas;->translate(FF)V

    .line 3382
    invoke-virtual {v0, v12}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 3383
    invoke-virtual {v0, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 3386
    goto :goto_248

    .line 3376
    :catchall_239
    move-exception v0

    const/4 v1, 0x0

    iput-boolean v1, v8, Ldev/flexy/controlcenter/NotifCenter;->iconsOnly:Z

    .line 3377
    invoke-virtual {v12}, Landroid/graphics/RenderNode;->endRecording()V

    .line 3378
    throw v0
    :try_end_241
    .catchall {:try_start_20d .. :try_end_241} :catchall_242

    .line 3341
    :cond_241
    :goto_241
    return-void

    .line 3384
    :catchall_242
    move-exception v0

    .line 3385
    const-string v1, "stack glass moving"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3387
    :goto_248
    return-void

    .line 3314
    :cond_249
    :goto_249
    return-void
.end method

.method private like()V
    .registers 7

    .line 3820
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Media;->controller()Landroid/media/session/MediaController;

    move-result-object v0

    .line 3821
    if-nez v0, :cond_7

    return-void

    .line 3822
    :cond_7
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->liked()Z

    move-result v1

    .line 3823
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->likeAction(Landroid/media/session/MediaController;)Landroid/media/session/PlaybackState$CustomAction;

    move-result-object v2

    .line 3824
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getRatingType()I

    move-result v3

    .line 3825
    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_20

    .line 3826
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/media/session/MediaController$TransportControls;->sendCustomAction(Landroid/media/session/PlaybackState$CustomAction;Landroid/os/Bundle;)V

    goto :goto_59

    .line 3827
    :cond_20
    if-ne v3, v5, :cond_33

    .line 3828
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

    .line 3829
    :cond_33
    const/4 v2, 0x2

    if-ne v3, v2, :cond_49

    .line 3830
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    if-eqz v1, :cond_41

    invoke-static {v3}, Landroid/media/Rating;->newUnratedRating(I)Landroid/media/Rating;

    move-result-object v2

    goto :goto_45

    .line 3831
    :cond_41
    invoke-static {v5}, Landroid/media/Rating;->newThumbRating(Z)Landroid/media/Rating;

    move-result-object v2

    .line 3830
    :goto_45
    invoke-virtual {v0, v2}, Landroid/media/session/MediaController$TransportControls;->setRating(Landroid/media/Rating;)V

    goto :goto_59

    .line 3834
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

    .line 3836
    :goto_59
    if-nez v1, :cond_5c

    move v4, v5

    :cond_5c
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->likeShown:Ljava/lang/Boolean;

    .line 3837
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/NotifCenter;->likeAt:J

    .line 3838
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z
    :try_end_6c
    .catchall {:try_start_0 .. :try_end_6c} :catchall_6d

    .line 3841
    goto :goto_73

    .line 3839
    :catchall_6d
    move-exception v0

    .line 3840
    const-string v1, "notification center: like"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3842
    :goto_73
    return-void
.end method

.method private static likeAction(Landroid/media/session/MediaController;)Landroid/media/session/PlaybackState$CustomAction;
    .registers 5

    .line 3768
    const/4 v0, 0x0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p0

    goto :goto_9

    :cond_8
    move-object p0, v0

    .line 3769
    :goto_9
    if-eqz p0, :cond_cc

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getCustomActions()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_13

    goto/16 :goto_cc

    .line 3770
    :cond_13
    nop

    .line 3771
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

    .line 3772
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

    .line 3773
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

    .line 3774
    const-string v3, "thumbs down"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6e

    .line 3775
    goto :goto_1c

    .line 3777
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

    .line 3778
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

    .line 3779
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

    .line 3780
    const-string v3, "\u043d\u0440\u0430\u0432"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c9

    const-string v3, "\u0438\u0437\u0431\u0440\u0430\u043d"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_c7

    goto :goto_c9

    .line 3784
    :cond_c7
    goto/16 :goto_1c

    .line 3781
    :cond_c9
    :goto_c9
    nop

    .line 3782
    move-object v0, v1

    .line 3785
    :cond_cb
    return-object v0

    .line 3769
    :cond_cc
    :goto_cc
    return-object v0
.end method

.method private static liked()Z
    .registers 6

    .line 3798
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->likeShown:Ljava/lang/Boolean;

    if-eqz v0, :cond_18

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Ldev/flexy/controlcenter/NotifCenter;->likeAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-gez v0, :cond_18

    .line 3799
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->likeShown:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 3801
    :cond_18
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->likeShown:Ljava/lang/Boolean;

    .line 3803
    const/4 v1, 0x0

    :try_start_1c
    invoke-static {}, Ldev/flexy/controlcenter/Media;->controller()Landroid/media/session/MediaController;

    move-result-object v2

    .line 3804
    if-nez v2, :cond_23

    return v1

    .line 3805
    :cond_23
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v3

    .line 3806
    if-eqz v3, :cond_2f

    const-string v0, "android.media.metadata.USER_RATING"

    invoke-virtual {v3, v0}, Landroid/media/MediaMetadata;->getRating(Ljava/lang/String;)Landroid/media/Rating;

    move-result-object v0

    .line 3807
    :cond_2f
    const/4 v3, 0x1

    if-eqz v0, :cond_4f

    invoke-virtual {v0}, Landroid/media/Rating;->isRated()Z

    move-result v4

    if-eqz v4, :cond_4f

    .line 3808
    invoke-virtual {v0}, Landroid/media/Rating;->getRatingStyle()I

    move-result v4

    if-ne v4, v3, :cond_43

    invoke-virtual {v0}, Landroid/media/Rating;->hasHeart()Z

    move-result v0

    return v0

    .line 3809
    :cond_43
    invoke-virtual {v0}, Landroid/media/Rating;->getRatingStyle()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_4f

    invoke-virtual {v0}, Landroid/media/Rating;->isThumbUp()Z

    move-result v0

    return v0

    .line 3811
    :cond_4f
    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->likeAction(Landroid/media/session/MediaController;)Landroid/media/session/PlaybackState$CustomAction;

    move-result-object v0

    .line 3812
    if-eqz v0, :cond_5c

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->actionSaysLiked(Landroid/media/session/PlaybackState$CustomAction;)Z

    move-result v0
    :try_end_59
    .catchall {:try_start_1c .. :try_end_59} :catchall_5d

    if-eqz v0, :cond_5c

    move v1, v3

    :cond_5c
    return v1

    .line 3813
    :catchall_5d
    move-exception v0

    .line 3814
    return v1
.end method

.method private static lin(I)F
    .registers 5

    .line 3723
    int-to-float p0, p0

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p0, v0

    .line 3724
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

    .line 3010
    move-object/from16 v0, p0

    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_9

    const/4 v1, 0x0

    return-object v1

    .line 3011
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

    .line 3012
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/LinearGradient;

    .line 3013
    if-eqz v1, :cond_2d

    return-object v1

    .line 3014
    :cond_2d
    const/4 v1, 0x5

    new-array v2, v1, [F

    fill-array-data v2, :array_a8

    .line 3015
    new-array v3, v1, [F

    fill-array-data v3, :array_b6

    .line 3016
    new-array v4, v1, [F

    fill-array-data v4, :array_c4

    .line 3017
    nop

    .line 3018
    const/16 v5, 0xa

    new-array v6, v5, [I

    .line 3019
    new-array v7, v5, [F

    .line 3020
    nop

    .line 3021
    const/4 v8, 0x0

    :goto_46
    if-ge v8, v1, :cond_7e

    .line 3022
    aget v11, v2, v8

    mul-float v11, v11, p2

    div-float v11, v11, p1

    const/high16 v12, 0x3f000000    # 0.5f

    invoke-static {v12, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    aput v11, v7, v8

    .line 3023
    aget v11, v3, v8

    const/high16 v13, 0x3f400000    # 0.75f

    mul-float/2addr v11, v13

    invoke-static {v11}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v11

    aput v11, v6, v8

    .line 3024
    rsub-int/lit8 v11, v8, 0x9

    .line 3025
    aget v14, v2, v8

    mul-float v14, v14, p2

    div-float v14, v14, p1

    const/high16 v15, 0x3f800000    # 1.0f

    sub-float/2addr v15, v14

    invoke-static {v12, v15}, Ljava/lang/Math;->max(FF)F

    move-result v12

    aput v12, v7, v11

    .line 3026
    aget v12, v4, v8

    mul-float/2addr v12, v13

    invoke-static {v12}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v12

    aput v12, v6, v11

    .line 3021
    add-int/lit8 v8, v8, 0x1

    goto :goto_46

    .line 3028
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

    .line 3029
    :cond_90
    new-instance v11, Landroid/graphics/LinearGradient;

    const/4 v4, 0x0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, v11

    move/from16 v5, p1

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 3030
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3031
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

    .line 1023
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

    .line 1024
    :catchall_d
    move-exception v1

    .line 1025
    return v0
.end method

.method private loadCustom()V
    .registers 6

    .line 2125
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->customStale:Z

    if-nez v0, :cond_5

    return-void

    .line 2126
    :cond_5
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->customStale:Z

    .line 2127
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 2128
    new-instance v1, Ljava/util/HashMap;

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 2129
    new-instance v2, Ljava/util/HashMap;

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->customStamps:Ljava/util/HashMap;

    invoke-direct {v2, v3}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 2130
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->worker()Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Ldev/flexy/controlcenter/NotifCenter$13;

    invoke-direct {v4, p0, v0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter$13;-><init>(Ldev/flexy/controlcenter/NotifCenter;Landroid/content/Context;Ljava/util/HashMap;Ljava/util/HashMap;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2149
    return-void
.end method

.method private locate()V
    .registers 6

    .line 1580
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->place()V

    .line 1581
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 1582
    if-eqz v0, :cond_19

    .line 1583
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 1584
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 1585
    iget v0, v1, Landroid/graphics/Point;->x:I

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    .line 1586
    iget v0, v1, Landroid/graphics/Point;->y:I

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    .line 1588
    :cond_19
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    if-gtz v0, :cond_23

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    .line 1589
    :cond_23
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    if-gtz v0, :cond_2d

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    .line 1590
    :cond_2d
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_55

    .line 1592
    :try_start_34
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "status_bar_height"

    const-string v3, "dimen"

    const-string v4, "android"

    invoke-virtual {v0, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1593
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

    .line 1596
    goto :goto_55

    .line 1594
    :catchall_52
    move-exception v0

    .line 1595
    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    .line 1598
    :cond_55
    :goto_55
    return-void
.end method

.method private static luma(I)F
    .registers 4

    .line 3718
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

    .line 3719
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->lin(I)F

    move-result p0

    const v1, 0x3d93dd98    # 0.0722f

    mul-float/2addr p0, v1

    add-float/2addr v0, p0

    .line 3718
    return v0
.end method

.method private measure(Ldev/flexy/controlcenter/NotifCenter$Item;)V
    .registers 9

    .line 2508
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const v1, 0x4277999a    # 61.9f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    const v1, 0x41766666    # 15.4f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    .line 2509
    iget-wide v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->when:J

    invoke-direct {p0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->when(J)Ljava/lang/String;

    move-result-object v1

    .line 2510
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 2511
    iget-object v2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-eqz v2, :cond_29

    iget-object v2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    goto :goto_2b

    :cond_29
    const-string v2, ""

    :goto_2b
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    sub-float v1, v0, v1

    .line 2512
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 2511
    invoke-static {v2, v3, v1, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 2512
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->titleShown:Ljava/lang/String;

    .line 2513
    const/4 v1, 0x0

    iput-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    .line 2514
    nop

    .line 2515
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->expanded:Ljava/util/Set;

    iget-object v2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    .line 2516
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

    .line 2517
    :goto_60
    const/4 v3, 0x1

    if-eqz v2, :cond_ab

    .line 2518
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    .line 2519
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v6, 0xa

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 2518
    const/4 v6, 0x0

    invoke-static {v2, v6, v4, v5, v0}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 2520
    if-eqz v1, :cond_7d

    const/16 v2, 0xe

    goto :goto_7e

    :cond_7d
    const/4 v2, 0x2

    :goto_7e
    invoke-virtual {v0, v2}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 2521
    invoke-virtual {v0, v2}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 2522
    invoke-virtual {v0, v6}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lineExtra:F

    .line 2523
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v4}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    .line 2524
    invoke-virtual {v0, v2}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 2525
    invoke-virtual {v0}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v0

    iput-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    .line 2526
    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    invoke-virtual {v0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_ac

    .line 2517
    :cond_ab
    move v0, v3

    .line 2528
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

    .line 2529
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

    .line 2530
    return-void
.end method

.method private static mediaOngoing(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;)Z
    .registers 6

    .line 1959
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1960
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

    .line 1961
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

    .line 1962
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

    .line 1963
    iget-object p0, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 1964
    if-eqz p0, :cond_75

    .line 1965
    const-string p1, "android.template"

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1966
    const-string v1, "android.title"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1967
    const-string v1, "android.text"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 1969
    :cond_75
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1970
    const-string p1, "mediaongoing"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_aa

    const-string p1, "media_ongoing"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_aa

    .line 1971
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

    .line 1970
    :goto_ab
    return p0
.end method

.method private mediaTap(FF)V
    .registers 8

    .line 5010
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    .line 5011
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v0, v1

    .line 5012
    const/high16 v2, 0x42c80000    # 100.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    cmpl-float p2, p2, v3

    if-ltz p2, :cond_85

    .line 5013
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

    .line 5014
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->like()V

    goto :goto_81

    .line 5015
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

    .line 5016
    invoke-static {}, Ldev/flexy/controlcenter/Media;->previous()V

    goto :goto_81

    .line 5017
    :cond_43
    sub-float p2, p1, v1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v4

    cmpg-float p2, p2, v3

    if-gez p2, :cond_54

    .line 5018
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playPause()V

    goto :goto_81

    .line 5019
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

    .line 5020
    invoke-static {}, Ldev/flexy/controlcenter/Media;->next()V

    goto :goto_81

    .line 5021
    :cond_69
    const/high16 p2, 0x42500000    # 52.0f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, p2

    sub-float/2addr v0, v1

    cmpl-float p1, p1, v0

    if-lez p1, :cond_81

    .line 5023
    :try_start_73
    invoke-static {}, Ldev/flexy/controlcenter/Media;->packageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/flexy/controlcenter/Launch;->mediaOutput(Ljava/lang/String;)V
    :try_end_7a
    .catchall {:try_start_73 .. :try_end_7a} :catchall_7b

    .line 5026
    goto :goto_81

    .line 5024
    :catchall_7b
    move-exception p1

    .line 5025
    const-string p2, "notification center: output"

    invoke-static {p2, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 5028
    :cond_81
    :goto_81
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 5029
    return-void

    .line 5031
    :cond_85
    invoke-static {}, Ldev/flexy/controlcenter/Media;->controller()Landroid/media/session/MediaController;

    move-result-object p1

    .line 5032
    if-eqz p1, :cond_90

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionActivity()Landroid/app/PendingIntent;

    move-result-object p1

    goto :goto_91

    :cond_90
    const/4 p1, 0x0

    .line 5033
    :goto_91
    if-eqz p1, :cond_96

    .line 5034
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->send(Landroid/app/PendingIntent;)V

    .line 5036
    :cond_96
    return-void
.end method

.method private static mix(IIF)I
    .registers 7

    .line 3612
    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_6

    return p0

    .line 3613
    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_d

    return p1

    .line 3614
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

    .line 3615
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

    .line 3616
    and-int/lit16 p0, p0, 0xff

    int-to-float v2, p0

    and-int/lit16 p1, p1, 0xff

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 3617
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

    .line 1482
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_26

    .line 1483
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1484
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    :goto_f
    if-eqz v2, :cond_23

    .line 1485
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".MotionLayout"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1e

    return-object v1

    .line 1484
    :cond_1e
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    goto :goto_f

    .line 1482
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1488
    :cond_26
    const/4 p0, 0x0

    return-object p0
.end method

.method private moveBar(F)V
    .registers 8

    .line 5068
    invoke-static {}, Ldev/flexy/controlcenter/Media;->duration()J

    move-result-wide v0

    .line 5069
    iget-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->scrubbing:Z

    if-eqz v2, :cond_3b

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_f

    goto :goto_3b

    .line 5070
    :cond_f
    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const v3, 0x42d7ae14    # 107.84f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    sub-float/2addr v2, v4

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 5071
    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->barFrac:F

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    sub-float/2addr p1, v5

    div-float/2addr p1, v2

    add-float/2addr v4, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v2, 0x0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 5072
    long-to-float v0, v0

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-long v0, p1

    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    .line 5073
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 5074
    return-void

    .line 5069
    :cond_3b
    :goto_3b
    return-void
.end method

.method private movePage(Landroid/view/MotionEvent;)V
    .registers 4

    .line 4206
    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->sign()F

    move-result v0

    .line 4207
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->downRawX:F

    sub-float/2addr p1, v1

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->pageOff:F

    sub-float/2addr p1, v1

    .line 4208
    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_18

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    goto :goto_1c

    :cond_18
    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 4209
    :goto_1c
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 4210
    neg-float v1, v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 4211
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setPageTx(F)V

    .line 4212
    return-void
.end method

.method static ncShare()F
    .registers 3

    .line 1217
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x2

    const/high16 v2, 0x3f800000    # 1.0f

    if-eq v0, v1, :cond_8

    return v2

    .line 1220
    :cond_8
    :try_start_8
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 1221
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->pageShare()F

    move-result v0

    goto :goto_17

    :cond_13
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->slide:F
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_18

    sub-float v0, v2, v0

    .line 1224
    :goto_17
    goto :goto_1d

    .line 1222
    :catchall_18
    move-exception v0

    .line 1223
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->slide:F

    sub-float v0, v2, v0

    .line 1225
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

    .line 1145
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->observing:Z

    if-eqz v0, :cond_5

    return-void

    .line 1146
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->observing:Z

    .line 1147
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->readSetting(Landroid/content/Context;)V

    .line 1149
    :try_start_b
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->SETTINGS:Landroid/net/Uri;

    new-instance v3, Ldev/flexy/controlcenter/NotifCenter$9;

    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    invoke-direct {v3, v4, p0}, Ldev/flexy/controlcenter/NotifCenter$9;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_1b
    .catchall {:try_start_b .. :try_end_1b} :catchall_1c

    .line 1160
    goto :goto_22

    .line 1158
    :catchall_1c
    move-exception p0

    .line 1159
    const-string v0, "notification center: settings"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1161
    :goto_22
    return-void
.end method

.method private offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F
    .registers 3

    .line 2767
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    .line 2768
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

    .line 2103
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 2104
    sget-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->noTray:Z

    if-nez v1, :cond_3e

    .line 2106
    const/4 v1, 0x1

    :try_start_d
    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->trayIcon:Ljava/lang/reflect/Method;

    if-nez v2, :cond_25

    .line 2107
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

    .line 2110
    :cond_25
    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->trayIcon:Ljava/lang/reflect/Method;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p1, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 2111
    instance-of v3, v2, Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_3a

    check-cast v2, Landroid/graphics/drawable/Drawable;
    :try_end_39
    .catchall {:try_start_d .. :try_end_39} :catchall_3b

    return-object v2

    .line 2114
    :cond_3a
    goto :goto_3e

    .line 2112
    :catchall_3b
    move-exception v2

    .line 2113
    sput-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->noTray:Z

    .line 2116
    :cond_3e
    :goto_3e
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method private open(Ldev/flexy/controlcenter/NotifCenter$Item;)V
    .registers 3

    .line 5477
    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->intent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_a

    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->intent:Landroid/app/PendingIntent;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->send(Landroid/app/PendingIntent;)V

    goto :goto_d

    .line 5478
    :cond_a
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 5479
    :goto_d
    iget-boolean v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->autoCancel:Z

    if-eqz v0, :cond_1a

    iget-boolean v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v0, :cond_1a

    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V

    .line 5480
    :cond_1a
    return-void
.end method

.method private owns(FFF)Z
    .registers 7

    .line 1088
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

    .line 1089
    :cond_1d
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    cmpl-float p1, p3, p1

    if-lez p1, :cond_24

    const/4 v2, 0x1

    :cond_24
    return v2

    .line 1088
    :cond_25
    :goto_25
    return v2
.end method

.method private paint(Landroid/graphics/Canvas;FJ)V
    .registers 38

    .line 2606
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    const/4 v9, 0x0

    iput v9, v7, Ldev/flexy/controlcenter/NotifCenter;->lensUsed:I

    .line 2607
    iget v10, v7, Ldev/flexy/controlcenter/NotifCenter;->closeLift:F

    .line 2608
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->sheetH()F

    move-result v0

    sub-float v11, v0, v10

    .line 2609
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v12

    .line 2610
    const/high16 v13, 0x3f000000    # 0.5f

    cmpl-float v14, v10, v13

    const/4 v15, 0x0

    if-lez v14, :cond_28

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v8, v15, v0, v1, v11}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 2611
    :cond_28
    invoke-direct/range {p0 .. p4}, Ldev/flexy/controlcenter/NotifCenter;->drawBackdrop(Landroid/graphics/Canvas;FJ)V

    .line 2612
    move-wide/from16 v5, p3

    invoke-direct {v7, v5, v6}, Ldev/flexy/controlcenter/NotifCenter;->headerText(J)V

    .line 2613
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 2615
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->pageTx:F

    cmpl-float v0, v0, v15

    if-eqz v0, :cond_3f

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->pageTx:F

    invoke-virtual {v8, v0, v15}, Landroid/graphics/Canvas;->translate(FF)V

    .line 2616
    :cond_3f
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    cmpl-float v0, v0, v15

    if-lez v0, :cond_58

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

    invoke-virtual {v8, v15, v0, v1, v2}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 2617
    :cond_58
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    neg-float v0, v0

    sub-float/2addr v0, v10

    invoke-virtual {v8, v15, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 2618
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2619
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->stackedScale:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2622
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->prevCards:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 2623
    nop

    .line 2626
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->staticShapes:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 2627
    nop

    .line 2628
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    move/from16 v17, v9

    :goto_7d
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/high16 v18, 0x41b80000    # 23.0f

    const/4 v2, 0x4

    const/4 v1, 0x3

    if-eqz v0, :cond_126

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 2629
    iget-object v15, v7, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v15, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 2630
    if-eqz v3, :cond_9c

    aget v3, v3, v9

    goto :goto_9e

    :cond_9c
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 2631
    :goto_9e
    iget-object v15, v7, Ldev/flexy/controlcenter/NotifCenter;->emerging:Ljava/util/Set;

    iget-object v9, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v15, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_cd

    .line 2632
    iget v9, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    sub-float v9, v3, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpl-float v9, v9, v13

    if-gtz v9, :cond_c7

    iget-object v9, v7, Ldev/flexy/controlcenter/NotifCenter;->holdUntil:Ljava/util/Map;

    iget-object v15, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v9, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_bf

    goto :goto_c7

    .line 2636
    :cond_bf
    iget-object v9, v7, Ldev/flexy/controlcenter/NotifCenter;->emerging:Ljava/util/Set;

    iget-object v15, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v9, v15}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_cd

    .line 2633
    :cond_c7
    :goto_c7
    nop

    .line 2634
    const/4 v9, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x1

    goto :goto_7d

    .line 2638
    :cond_cd
    :goto_cd
    iget v9, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-ne v9, v1, :cond_fb

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    if-eqz v1, :cond_fb

    .line 2639
    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v7, v2}, Ldev/flexy/controlcenter/NotifCenter;->offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v2

    add-float/2addr v2, v1

    .line 2640
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->staticShapes:Landroid/graphics/Path;

    iget v9, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    add-float/2addr v9, v2

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v7, v0}, Ldev/flexy/controlcenter/NotifCenter;->hNow(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v0

    add-float v15, v3, v0

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v18, v18, v0

    move-object/from16 v0, p0

    move/from16 v22, v4

    move v4, v9

    move v5, v15

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->addSquircle(Landroid/graphics/Path;FFFFF)V

    goto :goto_107

    .line 2638
    :cond_fb
    move/from16 v22, v4

    .line 2641
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-eq v1, v2, :cond_108

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_107

    goto :goto_108

    :cond_107
    :goto_107
    goto :goto_11e

    .line 2642
    :cond_108
    :goto_108
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->staticShapes:Landroid/graphics/Path;

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v4, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v5, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    add-float/2addr v4, v5

    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float v5, v3, v0

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v6, v0, v18

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->addSquircle(Landroid/graphics/Path;FFFFF)V

    .line 2644
    :goto_11e
    move-wide/from16 v5, p3

    move/from16 v4, v22

    const/4 v9, 0x0

    const/4 v15, 0x0

    goto/16 :goto_7d

    .line 2645
    :cond_126
    move/from16 v22, v4

    const/high16 v0, 0x7fc00000    # Float.NaN

    const/4 v15, 0x0

    :goto_12b
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v15, v3, :cond_4a6

    .line 2646
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v3, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 2647
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v4, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 2648
    if-eqz v3, :cond_14d

    const/16 v16, 0x0

    aget v4, v3, v16

    goto :goto_151

    :cond_14d
    const/16 v16, 0x0

    iget v4, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    :goto_151
    move v5, v4

    .line 2649
    if-eqz v3, :cond_159

    const/16 v21, 0x2

    aget v3, v3, v21

    goto :goto_15b

    :cond_159
    const/high16 v3, 0x3f800000    # 1.0f

    .line 2650
    :goto_15b
    iget v9, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-eq v9, v1, :cond_168

    .line 2651
    nop

    .line 2652
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->prevCards:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    const/high16 v9, 0x7fc00000    # Float.NaN

    goto :goto_169

    .line 2650
    :cond_168
    move v9, v0

    .line 2654
    :goto_169
    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-nez v0, :cond_182

    .line 2655
    invoke-direct/range {p0 .. p2}, Ldev/flexy/controlcenter/NotifCenter;->drawHeader(Landroid/graphics/Canvas;F)V

    .line 2656
    move/from16 v26, v1

    move/from16 v20, v2

    move/from16 v31, v10

    move/from16 v27, v11

    move/from16 v21, v13

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v30, 0x2

    goto/16 :goto_497

    .line 2658
    :cond_182
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    sub-float v0, v5, v0

    sub-float/2addr v0, v10

    .line 2659
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v13

    int-to-float v13, v13

    cmpl-float v13, v0, v13

    if-gtz v13, :cond_487

    iget v13, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v13, v0

    const/high16 v24, 0x42a00000    # 80.0f

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v2, v2, v24

    add-float/2addr v13, v2

    const/4 v2, 0x0

    cmpg-float v13, v13, v2

    if-gez v13, :cond_1b1

    move/from16 v26, v1

    move/from16 v31, v10

    move/from16 v27, v11

    const/16 v20, 0x4

    const/high16 v21, 0x3f000000    # 0.5f

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v30, 0x2

    goto/16 :goto_497

    .line 2660
    :cond_1b1
    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->order:I

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->start(I)F

    move-result v2

    sub-float v2, p2, v2

    .line 2661
    iget v13, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/high16 v24, 0x41d80000    # 27.0f

    const/4 v1, 0x1

    if-ne v13, v1, :cond_1c3

    const/high16 v13, 0x42000000    # 32.0f

    goto :goto_1c5

    :cond_1c3
    move/from16 v13, v24

    .line 2662
    :goto_1c5
    const v19, 0x44898000    # 1100.0f

    cmpl-float v19, p2, v19

    if-ltz v19, :cond_1ce

    move v13, v5

    goto :goto_1e5

    .line 2663
    :cond_1ce
    cmpg-float v27, v2, v24

    if-gtz v27, :cond_1d5

    move v13, v5

    const/4 v1, 0x0

    goto :goto_1e4

    :cond_1d5
    sub-float v1, v2, v24

    neg-float v1, v1

    div-float/2addr v1, v13

    move v13, v5

    float-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    double-to-float v1, v4

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v1, v4, v1

    :goto_1e4
    mul-float/2addr v3, v1

    .line 2665
    :goto_1e5
    if-lez v14, :cond_1ff

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    iget v4, v7, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    int-to-float v4, v4

    sub-float/2addr v1, v4

    const/high16 v4, 0x41000000    # 8.0f

    iget v5, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    add-float/2addr v1, v5

    sub-float/2addr v1, v0

    const/high16 v0, 0x42dc0000    # 110.0f

    iget v4, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v0

    div-float/2addr v1, v4

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v0

    goto :goto_200

    :cond_1ff
    const/4 v0, 0x0

    .line 2666
    :goto_200
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v4, v1, v0

    mul-float v5, v3, v4

    .line 2667
    const v1, 0x3b449ba6    # 0.003f

    cmpg-float v1, v5, v1

    if-gtz v1, :cond_21f

    move/from16 v31, v10

    move/from16 v27, v11

    const/16 v20, 0x4

    const/high16 v21, 0x3f000000    # 0.5f

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v26, 0x3

    const/16 v30, 0x2

    goto/16 :goto_497

    .line 2668
    :cond_21f
    if-ltz v19, :cond_223

    const/4 v1, 0x0

    goto :goto_233

    :cond_223
    const v1, 0x3f333333    # 0.7f

    const/high16 v3, 0x41780000    # 15.5f

    invoke-static {v2, v1, v3}, Ldev/flexy/controlcenter/NotifCenter;->spring(FFF)F

    move-result v1

    const v3, 0x42473333    # 49.8f

    mul-float/2addr v1, v3

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v3

    .line 2669
    :goto_233
    if-ltz v19, :cond_23a

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v24, 0x3f800000    # 1.0f

    goto :goto_24b

    :cond_23a
    const v3, 0x3f59999a    # 0.85f

    const/high16 v4, 0x41140000    # 9.25f

    invoke-static {v2, v3, v4}, Ldev/flexy/controlcenter/NotifCenter;->spring(FFF)F

    move-result v2

    const v3, 0x3de353f8    # 0.111f

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    add-float v24, v2, v3

    :goto_24b
    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v0, v2

    sub-float v4, v3, v0

    mul-float v0, v24, v4

    .line 2670
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 2671
    const/4 v2, 0x0

    invoke-virtual {v8, v2, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 2672
    sub-float v1, v0, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v3, 0x3a03126f    # 5.0E-4f

    cmpl-float v1, v1, v3

    const/high16 v19, 0x40000000    # 2.0f

    if-lez v1, :cond_279

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->right:F

    add-float/2addr v1, v2

    div-float v1, v1, v19

    iget v2, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    div-float v2, v2, v19

    add-float/2addr v2, v13

    invoke-virtual {v8, v0, v0, v1, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 2673
    :cond_279
    if-eqz v17, :cond_294

    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->emerging:Ljava/util/Set;

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_294

    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_28f

    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_294

    .line 2674
    :cond_28f
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->staticShapes:Landroid/graphics/Path;

    invoke-virtual {v8, v0}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 2676
    :cond_294
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->pressKey:Ljava/lang/String;

    if-eqz v0, :cond_2bb

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->pressLift:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_2bb

    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->pressKey:Ljava/lang/String;

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2bb

    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2b3

    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_2bc

    goto :goto_2b4

    :cond_2b3
    const/4 v2, 0x4

    :goto_2b4
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    if-eqz v0, :cond_2bc

    const/16 v25, 0x1

    goto :goto_2be

    :cond_2bb
    const/4 v2, 0x4

    :cond_2bc
    move/from16 v25, v16

    .line 2678
    :goto_2be
    nop

    .line 2679
    if-eqz v25, :cond_2f6

    .line 2680
    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2cd

    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v7, v0}, Ldev/flexy/controlcenter/NotifCenter;->hNow(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v0

    goto :goto_2d1

    :cond_2cd
    iget-object v0, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    .line 2681
    :goto_2d1
    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->pressLift:F

    const/high16 v26, 0x41a00000    # 20.0f

    mul-float v3, v3, v26

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v1

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    move/from16 v28, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v3, v1

    add-float/2addr v3, v4

    .line 2682
    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    div-float v2, v2, v19

    add-float/2addr v1, v2

    div-float v2, v0, v19

    add-float/2addr v2, v13

    invoke-virtual {v8, v3, v3, v1, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    move/from16 v29, v0

    goto :goto_2fc

    .line 2679
    :cond_2f6
    move/from16 v28, v4

    const/high16 v4, 0x3f800000    # 1.0f

    const/16 v29, 0x0

    .line 2684
    :goto_2fc
    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    packed-switch v0, :pswitch_data_4bc

    .line 2725
    :pswitch_301
    move/from16 v31, v10

    move/from16 v27, v11

    move/from16 v10, v28

    const/16 v20, 0x4

    const/high16 v21, 0x3f000000    # 0.5f

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v26, 0x3

    const/16 v30, 0x2

    move-object v11, v6

    move v6, v5

    invoke-direct {v7, v8, v13, v6}, Ldev/flexy/controlcenter/NotifCenter;->drawEmpty(Landroid/graphics/Canvas;FF)V

    goto/16 :goto_46a

    .line 2722
    :pswitch_31a
    invoke-direct {v7, v8, v6, v13, v5}, Ldev/flexy/controlcenter/NotifCenter;->drawFold(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V

    .line 2723
    move/from16 v31, v10

    move/from16 v27, v11

    move/from16 v10, v28

    const/16 v20, 0x4

    const/high16 v21, 0x3f000000    # 0.5f

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v26, 0x3

    const/16 v30, 0x2

    move-object v11, v6

    move v6, v5

    goto/16 :goto_46a

    .line 2719
    :pswitch_333
    invoke-direct {v7, v8, v6, v13, v5}, Ldev/flexy/controlcenter/NotifCenter;->drawStack(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V

    .line 2720
    move/from16 v31, v10

    move/from16 v27, v11

    move/from16 v10, v28

    const/16 v20, 0x4

    const/high16 v21, 0x3f000000    # 0.5f

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v26, 0x3

    const/16 v30, 0x2

    move-object v11, v6

    move v6, v5

    goto/16 :goto_46a

    .line 2692
    :pswitch_34c
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->grow:Ljava/util/Map;

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 2693
    if-eqz v0, :cond_35d

    const/4 v3, 0x2

    aget v0, v0, v3

    move v2, v0

    goto :goto_35f

    :cond_35d
    const/4 v3, 0x2

    move v2, v4

    .line 2694
    :goto_35f
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 2695
    invoke-static {v9}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_383

    const/high16 v21, 0x3f000000    # 0.5f

    sub-float v9, v9, v21

    cmpg-float v0, v13, v9

    if-gez v0, :cond_385

    iget v0, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    sub-float v0, v13, v0

    .line 2696
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v21

    if-lez v0, :cond_385

    .line 2698
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->prevCards:Landroid/graphics/Path;

    invoke-virtual {v8, v0}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    goto :goto_385

    .line 2695
    :cond_383
    const/high16 v21, 0x3f000000    # 0.5f

    .line 2701
    :cond_385
    :goto_385
    move-object/from16 v0, p0

    move v9, v1

    const/16 v23, 0x1

    const/16 v26, 0x3

    move-object/from16 v1, p1

    move/from16 v27, v2

    const/16 v20, 0x4

    const/16 v24, 0x0

    move v2, v15

    move/from16 v30, v3

    move v3, v13

    move/from16 v31, v10

    move/from16 v10, v28

    move/from16 v28, v4

    move/from16 v4, v27

    move/from16 v32, v5

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->lensOver(Landroid/graphics/Canvas;IFFF)V

    .line 2702
    move/from16 v5, v27

    sub-float v2, v5, v28

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3a83126f    # 0.001f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3c5

    .line 2703
    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    div-float v1, v1, v19

    add-float/2addr v0, v1

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v7, v1}, Ldev/flexy/controlcenter/NotifCenter;->hNow(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v1

    add-float/2addr v1, v13

    invoke-virtual {v8, v5, v5, v0, v1}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 2705
    :cond_3c5
    iget-object v2, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget-object v1, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v7, v1}, Ldev/flexy/controlcenter/NotifCenter;->offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v1

    add-float v3, v0, v1

    iget v4, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v27, v4

    move v4, v13

    move/from16 v28, v5

    move/from16 v5, v27

    move/from16 v27, v11

    move-object v11, v6

    move/from16 v6, v32

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V

    .line 2706
    invoke-virtual {v8, v9}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2707
    iget-object v0, v11, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v7, v0}, Ldev/flexy/controlcenter/NotifCenter;->hNow(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v0

    add-float v9, v13, v0

    .line 2709
    iget-object v0, v11, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v7, v0}, Ldev/flexy/controlcenter/NotifCenter;->hNow(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v0

    .line 2710
    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    div-float v2, v2, v19

    add-float/2addr v1, v2

    .line 2711
    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget-object v3, v11, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v7, v3}, Ldev/flexy/controlcenter/NotifCenter;->offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v3

    add-float/2addr v2, v3

    .line 2712
    sub-float v3, v2, v1

    mul-float v3, v3, v28

    add-float/2addr v3, v1

    .line 2713
    iget v4, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    add-float/2addr v2, v4

    sub-float/2addr v2, v1

    mul-float v2, v2, v28

    add-float v4, v1, v2

    .line 2714
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->prevCards:Landroid/graphics/Path;

    mul-float v0, v0, v28

    sub-float v5, v9, v0

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v0, v0, v18

    mul-float v6, v0, v28

    move-object/from16 v0, p0

    move v2, v3

    move v3, v5

    move v5, v9

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->addSquircle(Landroid/graphics/Path;FFFFF)V

    .line 2716
    move/from16 v6, v32

    goto :goto_46a

    .line 2689
    :pswitch_42b
    move/from16 v32, v5

    move/from16 v31, v10

    move/from16 v27, v11

    move/from16 v10, v28

    const/16 v20, 0x4

    const/high16 v21, 0x3f000000    # 0.5f

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v26, 0x3

    const/16 v30, 0x2

    move-object v11, v6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v13

    move/from16 v3, v32

    move-wide/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->drawMedia(Landroid/graphics/Canvas;FFJ)V

    .line 2690
    move/from16 v6, v32

    goto :goto_46a

    .line 2686
    :pswitch_44f
    move/from16 v32, v5

    move/from16 v31, v10

    move/from16 v27, v11

    move/from16 v10, v28

    const/16 v20, 0x4

    const/high16 v21, 0x3f000000    # 0.5f

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v26, 0x3

    const/16 v30, 0x2

    move-object v11, v6

    move/from16 v6, v32

    invoke-direct {v7, v8, v13, v6}, Ldev/flexy/controlcenter/NotifCenter;->drawSeg(Landroid/graphics/Canvas;FF)V

    .line 2687
    nop

    .line 2728
    :goto_46a
    if-eqz v25, :cond_482

    iget v0, v7, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget-object v1, v11, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v7, v1}, Ldev/flexy/controlcenter/NotifCenter;->offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v1

    add-float v2, v0, v1

    iget v4, v7, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v13

    move/from16 v5, v29

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->drawPress(Landroid/graphics/Canvas;FFFFF)V

    .line 2729
    :cond_482
    invoke-virtual {v8, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    move v0, v9

    goto :goto_498

    .line 2659
    :cond_487
    move/from16 v26, v1

    move/from16 v20, v2

    move/from16 v31, v10

    move/from16 v27, v11

    const/high16 v21, 0x3f000000    # 0.5f

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v30, 0x2

    .line 2645
    :goto_497
    move v0, v9

    :goto_498
    add-int/lit8 v15, v15, 0x1

    move/from16 v2, v20

    move/from16 v13, v21

    move/from16 v1, v26

    move/from16 v11, v27

    move/from16 v10, v31

    goto/16 :goto_12b

    .line 2731
    :cond_4a6
    move/from16 v27, v11

    move/from16 v0, v22

    invoke-virtual {v8, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2732
    invoke-virtual {v8, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2733
    if-lez v14, :cond_4b7

    move/from16 v0, v27

    invoke-direct {v7, v8, v0}, Ldev/flexy/controlcenter/NotifCenter;->drawSheetEdge(Landroid/graphics/Canvas;F)V

    .line 2734
    :cond_4b7
    invoke-direct/range {p0 .. p1}, Ldev/flexy/controlcenter/NotifCenter;->drawHomeBar(Landroid/graphics/Canvas;)V

    .line 2735
    return-void

    nop

    :pswitch_data_4bc
    .packed-switch 0x1
        :pswitch_44f
        :pswitch_42b
        :pswitch_34c
        :pswitch_333
        :pswitch_301
        :pswitch_31a
    .end packed-switch
.end method

.method private place()V
    .registers 4

    .line 1570
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->loc:[I

    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->getLocationOnScreen([I)V

    .line 1571
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->loc:[I

    aget v1, v1, v0

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    .line 1572
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->loc:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_14

    .line 1576
    goto :goto_19

    .line 1573
    :catchall_14
    move-exception v1

    .line 1574
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenX:I

    .line 1575
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    .line 1577
    :goto_19
    return-void
.end method

.method private pressSkip(FF)V
    .registers 6

    .line 5099
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    .line 5100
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

    .line 5101
    :cond_15
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 5102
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

    .line 5103
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    if-nez p1, :cond_3c

    return-void

    .line 5104
    :cond_3c
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->seekHold:Ljava/lang/Runnable;

    if-nez p1, :cond_47

    .line 5105
    new-instance p1, Ldev/flexy/controlcenter/NotifCenter$23;

    invoke-direct {p1, p0}, Ldev/flexy/controlcenter/NotifCenter$23;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->seekHold:Ljava/lang/Runnable;

    .line 5112
    :cond_47
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->seekHold:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 5113
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->seekHold:Ljava/lang/Runnable;

    const-wide/16 v0, 0x1a4

    invoke-virtual {p0, p1, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 5114
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 5115
    return-void

    .line 5100
    :cond_57
    :goto_57
    return-void
.end method

.method private static readSetting(Landroid/content/Context;)V
    .registers 7

    .line 1164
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

    .line 1165
    if-eqz p0, :cond_6c

    :try_start_10
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 1166
    const-string v0, "notif_center"

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 1167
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

    .line 1168
    :cond_2b
    const-string v0, "nc_blur"

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 1169
    sget-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->ccBlur:Z

    .line 1170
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

    .line 1171
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->ccBlur:Z

    if-eq v3, v0, :cond_6c

    .line 1172
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 1173
    if-eqz v0, :cond_6c

    iget-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v1, :cond_6c

    iget-boolean v0, v0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    if-eqz v0, :cond_6c

    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$10;

    invoke-direct {v1}, Ldev/flexy/controlcenter/NotifCenter$10;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_5f
    .catchall {:try_start_10 .. :try_end_5f} :catchall_60

    goto :goto_6c

    .line 1164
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

    .line 1181
    :cond_6c
    :goto_6c
    if-eqz p0, :cond_71

    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_71
    .catchall {:try_start_68 .. :try_end_71} :catchall_72

    .line 1183
    :cond_71
    goto :goto_73

    .line 1181
    :catchall_72
    move-exception p0

    .line 1184
    :goto_73
    return-void
.end method

.method private static registerSymbols()V
    .registers 3

    .line 807
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->registered:Z

    if-eqz v0, :cond_5

    return-void

    .line 808
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->registered:Z

    .line 810
    :try_start_8
    const-string v0, "nc.star"

    const-string v1, "star.fill"

    const v2, 0x1002c3

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 811
    const-string v0, "nc.xmark"

    const-string v1, "xmark"

    const v2, 0x100184

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_1d

    .line 814
    goto :goto_23

    .line 812
    :catchall_1d
    move-exception v0

    .line 813
    const-string v1, "notification center: symbols"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 815
    :goto_23
    return-void
.end method

.method private release(Ldev/flexy/controlcenter/NotifCenter$Item;FF)V
    .registers 12

    .line 4676
    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    const/high16 v1, 0x42200000    # 40.0f

    const/4 v2, 0x1

    const v3, 0x3eb33333    # 0.35f

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-nez v0, :cond_5b

    .line 4679
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    if-lez v0, :cond_18

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    int-to-float v0, v0

    goto :goto_1a

    :cond_18
    const/high16 v0, 0x44870000    # 1080.0f

    .line 4680
    :goto_1a
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v6

    div-float/2addr v6, v0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    sub-float/2addr v7, v6

    mul-float/2addr v7, v3

    .line 4681
    mul-float/2addr v7, p3

    add-float/2addr p2, v7

    .line 4682
    iget-boolean v3, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v3, :cond_43

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v6, 0x433b8000    # 187.5f

    iget v7, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v7, v6

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v0, v6

    invoke-static {v7, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    cmpl-float v0, v3, v0

    if-lez v0, :cond_43

    goto :goto_44

    :cond_43
    move v2, v4

    .line 4683
    :goto_44
    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    if-eqz v2, :cond_57

    invoke-static {p2}, Ljava/lang/Math;->signum(F)F

    move-result p2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v1

    add-float/2addr v0, v3

    mul-float v5, p2, v0

    :cond_57
    invoke-direct {p0, p1, v5, v2, p3}, Ldev/flexy/controlcenter/NotifCenter;->settle(Ljava/lang/String;FZF)V

    .line 4684
    return-void

    .line 4686
    :cond_5b
    iget-boolean v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v0, :cond_84

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    mul-float/2addr v6, v3

    cmpl-float v0, v0, v6

    if-gtz v0, :cond_83

    .line 4687
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v3, 0x44610000    # 900.0f

    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v3

    cmpl-float v0, v0, v6

    if-lez v0, :cond_84

    invoke-static {p3}, Ljava/lang/Math;->signum(F)F

    move-result v0

    invoke-static {p2}, Ljava/lang/Math;->signum(F)F

    move-result v3

    cmpl-float v0, v0, v3

    if-nez v0, :cond_84

    :cond_83
    goto :goto_85

    :cond_84
    move v2, v4

    .line 4688
    :goto_85
    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    if-eqz v2, :cond_9d

    cmpl-float v0, p2, v5

    if-nez v0, :cond_8e

    move p2, p3

    :cond_8e
    invoke-static {p2}, Ljava/lang/Math;->signum(F)F

    move-result p2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result p3

    int-to-float p3, p3

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v1

    add-float/2addr p3, v0

    mul-float v5, p2, p3

    :cond_9d
    invoke-direct {p0, p1, v5, v2}, Ldev/flexy/controlcenter/NotifCenter;->settle(Ljava/lang/String;FZ)V

    .line 4689
    return-void
.end method

.method private releaseSkip()V
    .registers 2

    .line 5118
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekHold:Ljava/lang/Runnable;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekHold:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 5119
    :cond_9
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    if-eqz v0, :cond_13

    .line 5120
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    .line 5121
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 5123
    :cond_13
    return-void
.end method

.method private reload()V
    .registers 25

    .line 1851
    move-object/from16 v1, p0

    const-string v2, "INSIGNIFICANT"

    const/4 v3, 0x0

    iput-boolean v3, v1, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    .line 1852
    iget-object v0, v1, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1853
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    .line 1854
    if-nez v0, :cond_13

    .line 1855
    iput-boolean v3, v1, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1856
    return-void

    .line 1859
    :cond_13
    nop

    .line 1861
    :try_start_14
    invoke-virtual {v0}, Landroid/service/notification/NotificationListenerService;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v5

    .line 1862
    invoke-virtual {v0}, Landroid/service/notification/NotificationListenerService;->getCurrentRanking()Landroid/service/notification/NotificationListenerService$RankingMap;

    move-result-object v0
    :try_end_1c
    .catchall {:try_start_14 .. :try_end_1c} :catchall_22

    .line 1866
    move-object/from16 v23, v5

    move-object v5, v0

    move-object/from16 v0, v23

    goto :goto_2a

    .line 1863
    :catchall_22
    move-exception v0

    .line 1864
    const-string v5, "notification center: read"

    invoke-static {v5, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1865
    const/4 v0, 0x0

    const/4 v5, 0x0

    .line 1867
    :goto_2a
    if-nez v0, :cond_2e

    new-array v0, v3, [Landroid/service/notification/StatusBarNotification;

    :cond_2e
    move-object v6, v0

    .line 1868
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 1869
    array-length v0, v6

    move v8, v3

    :goto_36
    if-ge v8, v0, :cond_4e

    aget-object v9, v6, v8

    .line 1870
    invoke-virtual {v9}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v10

    iget v10, v10, Landroid/app/Notification;->flags:I

    and-int/lit16 v10, v10, 0x200

    if-nez v10, :cond_4b

    .line 1871
    invoke-virtual {v9}, Landroid/service/notification/StatusBarNotification;->getGroupKey()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v7, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1869
    :cond_4b
    add-int/lit8 v8, v8, 0x1

    goto :goto_36

    .line 1874
    :cond_4e
    new-instance v8, Landroid/service/notification/NotificationListenerService$Ranking;

    invoke-direct {v8}, Landroid/service/notification/NotificationListenerService$Ranking;-><init>()V

    .line 1875
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 1876
    array-length v11, v6

    move v12, v3

    :goto_59
    if-ge v12, v11, :cond_276

    aget-object v0, v6, v12

    .line 1878
    :try_start_5d
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v13

    .line 1879
    iget-object v14, v13, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 1880
    if-eqz v14, :cond_77

    const-string v15, "android.mediaSession"

    invoke-virtual {v14, v15}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_77

    move-object/from16 v18, v2

    move-object/from16 v19, v5

    move-object/from16 v20, v6

    move-object/from16 v22, v7

    goto/16 :goto_269

    .line 1881
    :cond_77
    invoke-static {v0, v13}, Ldev/flexy/controlcenter/NotifCenter;->mediaOngoing(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;)Z

    move-result v15

    if-eqz v15, :cond_87

    move-object/from16 v18, v2

    move-object/from16 v19, v5

    move-object/from16 v20, v6

    move-object/from16 v22, v7

    goto/16 :goto_269

    .line 1884
    :cond_87
    const-string v15, "com.android.systemui"

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b1

    .line 1885
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getTag()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a7

    .line 1886
    invoke-virtual {v13}, Landroid/app/Notification;->getChannelId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b1

    .line 1887
    :cond_a7
    move-object/from16 v18, v2

    move-object/from16 v19, v5

    move-object/from16 v20, v6

    move-object/from16 v22, v7

    goto/16 :goto_269

    .line 1889
    :cond_b1
    iget v4, v13, Landroid/app/Notification;->flags:I

    and-int/lit16 v4, v4, 0x200

    if-eqz v4, :cond_cb

    .line 1890
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getGroupKey()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v7, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_cb

    .line 1891
    move-object/from16 v18, v2

    move-object/from16 v19, v5

    move-object/from16 v20, v6

    move-object/from16 v22, v7

    goto/16 :goto_269

    .line 1893
    :cond_cb
    if-eqz v5, :cond_d9

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v5, v15, v8}, Landroid/service/notification/NotificationListenerService$RankingMap;->getRanking(Ljava/lang/String;Landroid/service/notification/NotificationListenerService$Ranking;)Z

    move-result v15

    if-eqz v15, :cond_d9

    const/4 v15, 0x1

    goto :goto_da

    :cond_d9
    move v15, v3

    .line 1894
    :goto_da
    if-eqz v15, :cond_ec

    invoke-virtual {v8}, Landroid/service/notification/NotificationListenerService$Ranking;->isSuspended()Z

    move-result v16

    if-eqz v16, :cond_ec

    move-object/from16 v18, v2

    move-object/from16 v19, v5

    move-object/from16 v20, v6

    move-object/from16 v22, v7

    goto/16 :goto_269

    .line 1895
    :cond_ec
    new-instance v3, Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v3}, Ldev/flexy/controlcenter/NotifCenter$Item;-><init>()V

    .line 1896
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    .line 1897
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    .line 1898
    const-string v4, "android.title"

    invoke-static {v14, v4}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    .line 1899
    const-string v4, "android.text"

    invoke-static {v14, v4}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 1900
    iget-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;
    :try_end_10f
    .catchall {:try_start_5d .. :try_end_10f} :catchall_25b

    move-object/from16 v18, v2

    const-string v2, "android.bigText"

    if-nez v4, :cond_11b

    :try_start_115
    invoke-static {v14, v2}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 1901
    :cond_11b
    iget-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-nez v4, :cond_127

    const-string v4, "android.subText"

    invoke-static {v14, v4}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 1902
    :cond_127
    iget-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-nez v4, :cond_137

    iget-object v4, v13, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    if-eqz v4, :cond_137

    iget-object v4, v13, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 1903
    :cond_137
    iget-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-nez v4, :cond_143

    iget-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    invoke-direct {v1, v4}, Ldev/flexy/controlcenter/NotifCenter;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    .line 1904
    :cond_143
    iget-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-nez v4, :cond_153

    iget-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;
    :try_end_149
    .catchall {:try_start_115 .. :try_end_149} :catchall_259

    if-nez v4, :cond_153

    move-object/from16 v19, v5

    move-object/from16 v20, v6

    move-object/from16 v22, v7

    goto/16 :goto_269

    .line 1905
    :cond_153
    move-object/from16 v19, v5

    :try_start_155
    iget-wide v4, v13, Landroid/app/Notification;->when:J

    const-wide/16 v20, 0x0

    cmp-long v4, v4, v20

    if-lez v4, :cond_16b

    iget-wide v4, v13, Landroid/app/Notification;->when:J

    const-wide/32 v20, 0xea60

    add-long v20, v9, v20

    cmp-long v4, v4, v20

    if-gtz v4, :cond_16b

    iget-wide v4, v13, Landroid/app/Notification;->when:J

    goto :goto_16f

    :cond_16b
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v4

    :goto_16f
    iput-wide v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->when:J

    .line 1906
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->isClearable()Z

    move-result v4

    iput-boolean v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    .line 1907
    iget-boolean v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-nez v4, :cond_1a3

    invoke-static {v0, v13}, Ldev/flexy/controlcenter/NotifCenter;->swipeable(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;)Z

    move-result v4

    if-eqz v4, :cond_1a3

    .line 1909
    const/4 v4, 0x1

    iput-boolean v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    .line 1910
    iput-boolean v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->forced:Z

    .line 1911
    sget-object v5, Ldev/flexy/controlcenter/NotifCenter;->forcedUser:Ljava/util/Map;

    iget-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;
    :try_end_18a
    .catchall {:try_start_155 .. :try_end_18a} :catchall_257

    move-object/from16 v20, v6

    :try_start_18c
    iget-object v6, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->userOf(Landroid/service/notification/StatusBarNotification;)I

    move-result v21
    :try_end_192
    .catchall {:try_start_18c .. :try_end_192} :catchall_1a0

    move-object/from16 v22, v7

    :try_start_194
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v5, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1ae

    .line 1941
    :catchall_1a0
    move-exception v0

    goto/16 :goto_262

    .line 1907
    :cond_1a3
    move-object/from16 v20, v6

    move-object/from16 v22, v7

    .line 1913
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->forcedUser:Ljava/util/Map;

    iget-object v5, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1915
    :goto_1ae
    iget v4, v13, Landroid/app/Notification;->flags:I

    and-int/lit8 v4, v4, 0x10

    if-eqz v4, :cond_1b6

    const/4 v4, 0x1

    goto :goto_1b7

    :cond_1b6
    const/4 v4, 0x0

    :goto_1b7
    iput-boolean v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->autoCancel:Z

    .line 1916
    iget-object v4, v13, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    iput-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->intent:Landroid/app/PendingIntent;

    .line 1917
    invoke-static {v14, v2}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->big:Ljava/lang/String;

    .line 1918
    iget-object v2, v13, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    if-eqz v2, :cond_23c

    .line 1919
    iget-object v2, v13, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    array-length v4, v2

    const/4 v5, 0x0

    :goto_1cb
    if-ge v5, v4, :cond_23c

    aget-object v6, v2, v5

    .line 1920
    if-eqz v6, :cond_239

    iget-object v7, v6, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    if-eqz v7, :cond_239

    iget-object v7, v6, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    if-eqz v7, :cond_239

    iget-object v7, v6, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    .line 1921
    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_1e2

    .line 1922
    goto :goto_239

    .line 1924
    :cond_1e2
    invoke-virtual {v6}, Landroid/app/Notification$Action;->getRemoteInputs()[Landroid/app/RemoteInput;

    move-result-object v7

    if-eqz v7, :cond_22a

    invoke-virtual {v6}, Landroid/app/Notification$Action;->getRemoteInputs()[Landroid/app/RemoteInput;

    move-result-object v7

    array-length v7, v7

    if-lez v7, :cond_22a

    .line 1926
    invoke-static {v6}, Ldev/flexy/controlcenter/NotifCenter;->freeText(Landroid/app/Notification$Action;)Z

    move-result v7

    if-nez v7, :cond_1f6

    goto :goto_239

    .line 1927
    :cond_1f6
    nop

    .line 1928
    iget-object v7, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/16 v17, 0x0

    :goto_1ff
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_212

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Landroid/app/Notification$Action;

    invoke-static/range {v21 .. v21}, Ldev/flexy/controlcenter/NotifCenter;->freeText(Landroid/app/Notification$Action;)Z

    move-result v21

    or-int v17, v17, v21

    goto :goto_1ff

    .line 1929
    :cond_212
    if-eqz v17, :cond_215

    goto :goto_239

    .line 1930
    :cond_215
    iget-object v7, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    const/4 v14, 0x0

    invoke-interface {v7, v14, v6}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1931
    iget-object v6, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x3

    if-le v6, v7, :cond_239

    iget-object v6, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {v6, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_239

    .line 1934
    :cond_22a
    iget-object v7, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1935
    iget-object v6, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x3

    if-ne v6, v7, :cond_239

    goto :goto_23c

    .line 1919
    :cond_239
    :goto_239
    add-int/lit8 v5, v5, 0x1

    goto :goto_1cb

    .line 1938
    :cond_23c
    :goto_23c
    if-eqz v15, :cond_240

    move-object v2, v8

    goto :goto_241

    :cond_240
    const/4 v2, 0x0

    :goto_241
    invoke-static {v0, v13, v2}, Ldev/flexy/controlcenter/NotifCenter;->group(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;Landroid/service/notification/NotificationListenerService$Ranking;)I

    move-result v0

    iput v0, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->group:I

    .line 1939
    iget-object v0, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    invoke-direct {v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->icon(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    .line 1940
    iget-object v0, v1, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_254
    .catchall {:try_start_194 .. :try_end_254} :catchall_255

    .line 1943
    goto :goto_269

    .line 1941
    :catchall_255
    move-exception v0

    goto :goto_264

    :catchall_257
    move-exception v0

    goto :goto_260

    :catchall_259
    move-exception v0

    goto :goto_25e

    :catchall_25b
    move-exception v0

    move-object/from16 v18, v2

    :goto_25e
    move-object/from16 v19, v5

    :goto_260
    move-object/from16 v20, v6

    :goto_262
    move-object/from16 v22, v7

    .line 1942
    :goto_264
    const-string v2, "notification center: item"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1876
    :goto_269
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v2, v18

    move-object/from16 v5, v19

    move-object/from16 v6, v20

    move-object/from16 v7, v22

    const/4 v3, 0x0

    goto/16 :goto_59

    .line 1945
    :cond_276
    iget-object v0, v1, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    new-instance v2, Ldev/flexy/controlcenter/NotifCenter$12;

    invoke-direct {v2, v1}, Ldev/flexy/controlcenter/NotifCenter$12;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1951
    const/4 v2, 0x0

    iput-boolean v2, v1, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1952
    return-void
.end method

.method private static replayControlCenter()V
    .registers 6

    .line 4352
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 4353
    if-nez v0, :cond_7

    return-void

    .line 4354
    :cond_7
    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    .line 4355
    sget v2, Ldev/flexy/controlcenter/ControlCenter;->slide:F

    .line 4356
    const/4 v3, 0x0

    cmpg-float v4, v1, v3

    if-gtz v4, :cond_11

    return-void

    .line 4357
    :cond_11
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "replay: setExpansion(0) then ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "), slide="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " tracking was "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-boolean v5, Ldev/flexy/controlcenter/ControlCenter;->tracking:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldev/flexy/controlcenter/NotifCenter;->trace(Ljava/lang/String;)V

    .line 4361
    const/4 v4, 0x0

    sput-boolean v4, Ldev/flexy/controlcenter/ControlCenter;->tracking:Z

    .line 4362
    invoke-virtual {v0, v3, v2, v4}, Ldev/flexy/controlcenter/CCView;->setExpansion(FFZ)V

    .line 4363
    invoke-virtual {v0, v1, v2, v4}, Ldev/flexy/controlcenter/CCView;->setExpansion(FFZ)V
    :try_end_46
    .catchall {:try_start_0 .. :try_end_46} :catchall_47

    .line 4366
    goto :goto_4d

    .line 4364
    :catchall_47
    move-exception v0

    .line 4365
    const-string v1, "notification center: replay Control Center"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 4367
    :goto_4d
    return-void
.end method

.method private reply(Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;)V
    .registers 32

    .line 5257
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v10

    .line 5258
    invoke-virtual {v10}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 5259
    new-instance v11, Landroid/app/Dialog;

    const v1, 0x1030130

    invoke-direct {v11, v10, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 5261
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 5262
    const/4 v13, 0x1

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 5263
    const/high16 v1, 0x41400000    # 12.0f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 5264
    invoke-virtual {v12, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 5265
    nop

    .line 5266
    invoke-virtual/range {p2 .. p2}, Landroid/app/Notification$Action;->getRemoteInputs()[Landroid/app/RemoteInput;

    move-result-object v1

    array-length v2, v1

    const/4 v14, 0x0

    move v3, v14

    :goto_35
    if-ge v3, v2, :cond_46

    aget-object v4, v1, v3

    .line 5267
    invoke-virtual {v4}, Landroid/app/RemoteInput;->getAllowFreeFormInput()Z

    move-result v5

    if-eqz v5, :cond_43

    .line 5268
    nop

    .line 5269
    move-object/from16 v16, v4

    goto :goto_48

    .line 5266
    :cond_43
    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    :cond_46
    const/16 v16, 0x0

    .line 5272
    :goto_48
    nop

    .line 5273
    if-eqz v16, :cond_51

    invoke-virtual/range {v16 .. v16}, Landroid/app/RemoteInput;->getChoices()[Ljava/lang/CharSequence;

    move-result-object v1

    move-object v7, v1

    goto :goto_52

    :cond_51
    const/4 v7, 0x0

    .line 5274
    :goto_52
    const/16 v6, 0x190

    const/4 v5, 0x5

    const/high16 v17, 0x41000000    # 8.0f

    const/4 v3, -0x1

    if-eqz v7, :cond_117

    array-length v1, v7

    if-lez v1, :cond_117

    .line 5275
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 5276
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 5277
    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, v10}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 5278
    invoke-virtual {v1, v14}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 5279
    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 5280
    move v15, v14

    :goto_71
    array-length v4, v7

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge v15, v4, :cond_100

    .line 5281
    aget-object v4, v7, v15

    .line 5282
    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 5283
    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5284
    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5285
    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 5286
    invoke-static {v6, v3}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 5287
    invoke-virtual {v14, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 5288
    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v5

    mul-float v19, v0, v17

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 5289
    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v13

    .line 5288
    invoke-virtual {v14, v5, v6, v3, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 5290
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 5292
    const v5, -0x19c5c5c4

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 5293
    const/high16 v5, 0x41900000    # 18.0f

    mul-float/2addr v5, v0

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 5294
    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 5295
    new-instance v13, Ldev/flexy/controlcenter/NotifCenter$25;

    move-object v6, v1

    move-object v1, v13

    move-object v5, v2

    move-object/from16 v2, p0

    const/4 v8, -0x1

    move-object/from16 v3, p1

    move-object/from16 v18, v4

    const/4 v8, -0x2

    move-object/from16 v4, p2

    move-object/from16 v20, v5

    move-object/from16 v5, v16

    move-object/from16 v21, v6

    move-object/from16 v6, v18

    move-object/from16 v18, v7

    move-object v7, v11

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter$25;-><init>(Ldev/flexy/controlcenter/NotifCenter;Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;Landroid/app/RemoteInput;Ljava/lang/CharSequence;Landroid/app/Dialog;)V

    invoke-virtual {v14, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5302
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 5306
    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 5307
    move-object/from16 v2, v20

    invoke-virtual {v2, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 5280
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v8, p0

    move-object/from16 v7, v18

    move-object/from16 v1, v21

    const/4 v3, -0x1

    const/4 v5, 0x5

    const/16 v6, 0x190

    const/4 v13, 0x1

    const/4 v14, 0x0

    goto/16 :goto_71

    .line 5309
    :cond_100
    move-object/from16 v21, v1

    const/4 v8, -0x2

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 5313
    mul-float v2, v0, v17

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 5314
    move-object/from16 v2, v21

    invoke-virtual {v12, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_118

    .line 5274
    :cond_117
    const/4 v8, -0x2

    .line 5316
    :goto_118
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 5317
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 5318
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 5319
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 5321
    const v3, -0xfd3d3d2

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 5322
    const/high16 v3, 0x41c00000    # 24.0f

    mul-float/2addr v3, v0

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 5323
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 5324
    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, 0x40a00000    # 5.0f

    mul-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 5325
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 5324
    invoke-virtual {v1, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 5326
    new-instance v13, Landroid/widget/EditText;

    invoke-direct {v13, v10}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 5327
    const/4 v2, 0x0

    invoke-virtual {v13, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 5330
    const v3, 0x800013

    invoke-virtual {v13, v3}, Landroid/widget/EditText;->setGravity(I)V

    .line 5331
    const/4 v3, 0x0

    invoke-virtual {v13, v3}, Landroid/widget/EditText;->setIncludeFontPadding(Z)V

    .line 5332
    mul-float v17, v17, v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v13, v3, v4, v3, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 5333
    const/high16 v3, 0x42100000    # 36.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setMinHeight(I)V

    .line 5335
    :try_start_180
    const-string v22, ""

    const-string v23, "ru"

    const-string v24, "en"

    const-string v25, "es"

    const-string v26, "pt"

    const-string v27, "id"

    const-string v28, "ar"

    filled-new-array/range {v22 .. v28}, [Ljava/lang/String;

    move-result-object v0

    .line 5336
    invoke-static {}, Ldev/flexy/controlcenter/Lang;->lang()I

    move-result v4

    .line 5337
    if-lez v4, :cond_1a2

    const/4 v5, 0x7

    if-ge v4, v5, :cond_1a2

    .line 5338
    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v0

    goto :goto_1a6

    :cond_1a2
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 5339
    :goto_1a6
    new-instance v4, Landroid/os/LocaleList;

    filled-new-array {v0}, [Ljava/util/Locale;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/LocaleList;-><init>([Ljava/util/Locale;)V

    invoke-virtual {v13, v4}, Landroid/widget/EditText;->setImeHintLocales(Landroid/os/LocaleList;)V

    .line 5340
    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setTextLocale(Ljava/util/Locale;)V
    :try_end_1b5
    .catchall {:try_start_180 .. :try_end_1b5} :catchall_1b6

    .line 5343
    goto :goto_1b7

    .line 5341
    :catchall_1b6
    move-exception v0

    .line 5344
    :goto_1b7
    const/4 v4, -0x1

    invoke-virtual {v13, v4}, Landroid/widget/EditText;->setTextColor(I)V

    .line 5345
    const v0, -0x73000001

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 5346
    const/high16 v0, 0x41880000    # 17.0f

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setTextSize(F)V

    .line 5347
    const/16 v4, 0x190

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 5348
    if-eqz v16, :cond_1d6

    invoke-virtual/range {v16 .. v16}, Landroid/app/RemoteInput;->getLabel()Ljava/lang/CharSequence;

    move-result-object v15

    goto :goto_1d7

    :cond_1d6
    move-object v15, v2

    .line 5349
    :goto_1d7
    if-eqz v15, :cond_1e0

    invoke-interface {v15}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_1e0

    goto :goto_215

    .line 5350
    :cond_1e0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041e\u0442\u0432\u0435\u0442\u0438\u0442\u044c"

    const-string v4, "Reply"

    invoke-static {v2, v4}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-eqz v2, :cond_20b

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " \u00b7 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_20d

    :cond_20b
    const-string v2, ""

    :goto_20d
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 5349
    :goto_215
    invoke-virtual {v13, v15}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 5351
    const v0, 0x2c001

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 5355
    const/4 v2, 0x5

    invoke-virtual {v13, v2}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 5356
    const/4 v0, 0x4

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 5357
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {v0, v4, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 5359
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 5360
    const-string v2, "\u2191"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5361
    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5362
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 5363
    const/16 v4, 0x2bc

    invoke-static {v4, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 5364
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 5365
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 5367
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 5368
    const v4, -0xf57b01

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 5369
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 5370
    const-string v2, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c"

    const-string v4, "Send"

    invoke-static {v2, v4}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 5371
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 5372
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 5373
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v2, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 5375
    new-instance v14, Ldev/flexy/controlcenter/NotifCenter$26;

    move-object v1, v14

    move-object/from16 v2, p0

    move-object v3, v13

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move-object/from16 v6, v16

    move-object v7, v11

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter$26;-><init>(Ldev/flexy/controlcenter/NotifCenter;Landroid/widget/EditText;Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;Landroid/app/RemoteInput;Landroid/app/Dialog;)V

    .line 5384
    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$27;

    move v3, v10

    invoke-direct {v1, v2, v14}, Ldev/flexy/controlcenter/NotifCenter$27;-><init>(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5390
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$28;

    invoke-direct {v0, v2, v14}, Ldev/flexy/controlcenter/NotifCenter$28;-><init>(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/Runnable;)V

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 5401
    invoke-virtual {v11, v12}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 5402
    invoke-virtual {v11}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 5403
    if-eqz v0, :cond_2d5

    .line 5404
    const/16 v1, 0x7de

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    .line 5405
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v4, 0x0

    invoke-direct {v1, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 5406
    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 5407
    invoke-virtual {v0, v3, v8}, Landroid/view/Window;->setLayout(II)V

    .line 5408
    const v1, 0x3eb33333    # 0.35f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    .line 5409
    const v1, 0x80002

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 5411
    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 5414
    :cond_2d5
    const/4 v1, 0x1

    invoke-virtual {v11, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 5416
    :try_start_2d9
    invoke-virtual {v11}, Landroid/app/Dialog;->show()V

    .line 5417
    invoke-virtual {v13}, Landroid/widget/EditText;->requestFocus()Z
    :try_end_2df
    .catchall {:try_start_2d9 .. :try_end_2df} :catchall_2e0

    .line 5420
    goto :goto_2e6

    .line 5418
    :catchall_2e0
    move-exception v0

    .line 5419
    const-string v1, "notification center: reply"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 5421
    :goto_2e6
    return-void
.end method

.method private requestDisallow(Z)V
    .registers 3

    .line 4446
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 4447
    if-eqz v0, :cond_9

    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 4448
    :cond_9
    return-void
.end method

.method private static retone()V
    .registers 3

    .line 1010
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->mode()I

    move-result v0

    if-nez v0, :cond_1b

    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->toneBroken:Z

    if-eqz v0, :cond_b

    goto :goto_1b

    .line 1011
    :cond_b
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->toneFields()V

    .line 1012
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->toneApplied:Ljava/lang/reflect/Field;

    const/4 v1, 0x0

    const/high16 v2, -0x40800000    # -1.0f

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 1013
    const/4 v0, 0x0

    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->update(Z)V
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1c

    .line 1017
    goto :goto_25

    .line 1010
    :cond_1b
    :goto_1b
    return-void

    .line 1014
    :catchall_1c
    move-exception v0

    .line 1015
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->toneBroken:Z

    .line 1016
    const-string v1, "notification center: window blur, the screen capture instead"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1018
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

    .line 1040
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/NcFollow;->route(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_c

    return v1

    .line 1041
    :cond_c
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 1042
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 1043
    const/4 v3, 0x0

    if-nez v2, :cond_5a

    .line 1044
    sput-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 1045
    if-eqz v0, :cond_59

    iget-boolean v4, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v4, :cond_59

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->isAttachedToWindow()Z

    move-result v4

    if-eqz v4, :cond_59

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getRootView()Landroid/view/View;

    move-result-object v4

    if-eq v4, p1, :cond_30

    goto :goto_59

    .line 1048
    :cond_30
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    invoke-virtual {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->getLocationOnScreen([I)V

    .line 1049
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v4

    sget-object v5, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    aget v5, v5, v3

    int-to-float v5, v5

    sub-float/2addr v4, v5

    .line 1050
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v5

    sget-object v6, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    aget v6, v6, v1

    int-to-float v6, v6

    sub-float/2addr v5, v6

    .line 1051
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v6

    invoke-direct {v0, v4, v5, v6}, Ldev/flexy/controlcenter/NotifCenter;->owns(FFF)Z

    move-result v4

    if-nez v4, :cond_54

    return v3

    .line 1052
    :cond_54
    sput-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 1053
    iput-boolean v3, v0, Ldev/flexy/controlcenter/NotifCenter;->passOn:Z

    goto :goto_5a

    .line 1046
    :cond_59
    :goto_59
    return v3

    .line 1055
    :cond_5a
    :goto_5a
    sget-boolean v4, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    if-eqz v4, :cond_c0

    if-eqz v0, :cond_c0

    iget-boolean v4, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-nez v4, :cond_65

    goto :goto_c0

    .line 1059
    :cond_65
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->AT_WIN:[I

    invoke-virtual {p1, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1060
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    invoke-virtual {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->getLocationOnScreen([I)V

    .line 1061
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v4

    .line 1062
    sget-object v5, Ldev/flexy/controlcenter/NotifCenter;->AT_WIN:[I

    aget v5, v5, v3

    sget-object v6, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    aget v6, v6, v3

    sub-int/2addr v5, v6

    int-to-float v5, v5

    sget-object v6, Ldev/flexy/controlcenter/NotifCenter;->AT_WIN:[I

    aget v6, v6, v1

    sget-object v7, Ldev/flexy/controlcenter/NotifCenter;->AT_ME:[I

    aget v7, v7, v1

    sub-int/2addr v6, v7

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 1064
    :try_start_8a
    invoke-virtual {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->onTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_8d
    .catchall {:try_start_8a .. :try_end_8d} :catchall_bb

    .line 1066
    invoke-virtual {v4}, Landroid/view/MotionEvent;->recycle()V

    .line 1067
    nop

    .line 1068
    iget-boolean v4, v0, Ldev/flexy/controlcenter/NotifCenter;->passOn:Z

    if-eqz v4, :cond_b3

    .line 1071
    iput-boolean v3, v0, Ldev/flexy/controlcenter/NotifCenter;->passOn:Z

    .line 1072
    sput-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 1073
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p2

    .line 1074
    invoke-virtual {p2, v3}, Landroid/view/MotionEvent;->setAction(I)V

    .line 1076
    :try_start_a0
    iget-object p0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->method:Ljava/lang/reflect/Member;

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lde/robv/android/xposed/XposedBridge;->invokeOriginalMethod(Ljava/lang/reflect/Member;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a9
    .catchall {:try_start_a0 .. :try_end_a9} :catchall_ae

    .line 1078
    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    .line 1079
    nop

    .line 1080
    return v3

    .line 1078
    :catchall_ae
    move-exception p0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    .line 1079
    throw p0

    .line 1082
    :cond_b3
    if-eq v2, v1, :cond_b8

    const/4 p0, 0x3

    if-ne v2, p0, :cond_ba

    :cond_b8
    sput-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 1083
    :cond_ba
    return v1

    .line 1066
    :catchall_bb
    move-exception p0

    invoke-virtual {v4}, Landroid/view/MotionEvent;->recycle()V

    .line 1067
    throw p0

    .line 1056
    :cond_c0
    :goto_c0
    sput-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->owning:Z

    .line 1057
    return v3
.end method

.method private rowAt(F)Ldev/flexy/controlcenter/NotifCenter$Row;
    .registers 7

    .line 4666
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->outside()Z

    move-result v0

    if-eqz v0, :cond_c

    return-object v1

    .line 4667
    :cond_c
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 4668
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v4, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 4669
    if-eqz v3, :cond_2e

    const/4 v4, 0x0

    aget v3, v3, v4

    goto :goto_30

    :cond_2e
    iget v3, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 4670
    :goto_30
    cmpl-float v4, p1, v3

    if-ltz v4, :cond_3c

    iget v4, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v3, v4

    cmpg-float v3, p1, v3

    if-gtz v3, :cond_3c

    return-object v2

    .line 4671
    :cond_3c
    goto :goto_12

    .line 4672
    :cond_3d
    return-object v1
.end method

.method private static rubberBand(FF)F
    .registers 4

    .line 4905
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_6

    return v0

    .line 4906
    :cond_6
    mul-float v0, p0, p1

    const v1, 0x3f0ccccd    # 0.55f

    mul-float/2addr v0, v1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    mul-float/2addr p0, v1

    add-float/2addr p1, p0

    div-float/2addr v0, p1

    return v0
.end method

.method private static say(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .line 818
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->SAID:Ljava/util/Set;

    monitor-enter v0

    .line 819
    :try_start_3
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->SAID:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    monitor-exit v0

    return-void

    .line 820
    :cond_d
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_12

    .line 821
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 822
    return-void

    .line 820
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

    .line 1391
    nop

    .line 1392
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

    .line 1393
    if-ne v3, p0, :cond_16

    return-void

    .line 1394
    :cond_16
    invoke-static {p0, v3}, Ldev/flexy/controlcenter/NotifCenter;->holds(Landroid/view/View;Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_1d

    const/4 v2, 0x1

    .line 1395
    :cond_1d
    goto :goto_7

    .line 1396
    :cond_1e
    if-nez v2, :cond_30

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_30

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->wanted(Landroid/view/View;Ljava/util/Set;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 1397
    invoke-interface {p3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1398
    return-void

    .line 1400
    :cond_30
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_47

    .line 1401
    check-cast p0, Landroid/view/ViewGroup;

    .line 1402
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

    .line 1404
    :cond_47
    return-void
.end method

.method private seeThrough(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FFFFI)V
    .registers 27

    .line 3247
    move-object/from16 v8, p0

    move-object/from16 v0, p1

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->t:F

    const/high16 v2, 0x42c80000    # 100.0f

    sub-float/2addr v1, v2

    const/high16 v3, 0x430c0000    # 140.0f

    div-float/2addr v1, v3

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v1

    mul-float v1, v1, p6

    .line 3248
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-lt v3, v4, :cond_1a4

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v3

    if-eqz v3, :cond_1a4

    const v3, 0x3c23d70a    # 0.01f

    cmpg-float v3, v1, v3

    if-gtz v3, :cond_27

    goto/16 :goto_1a4

    .line 3250
    :cond_27
    :try_start_27
    iget v3, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v4, 0x41c00000    # 24.0f

    mul-float v15, v3, v4

    .line 3251
    sub-float v3, p5, p4

    .line 3252
    iget v4, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v6, v15, v5

    add-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 3253
    sget-object v7, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    add-int/lit8 v9, p7, -0x1

    aget v7, v7, v9

    iget v9, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v7, v9

    add-float/2addr v7, v3

    add-float/2addr v7, v6

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 3254
    iget-object v7, v8, Ldev/flexy/controlcenter/NotifCenter;->lensShader:Landroid/graphics/RuntimeShader;

    if-nez v7, :cond_56

    new-instance v7, Landroid/graphics/RuntimeShader;

    const-string v9, "uniform shader content;\nuniform float4 box;\nuniform float rad;\nuniform float lensH;\nuniform float lensA;\nhalf4 main(float2 p) {\n    float2 c = (box.xy + box.zw) * 0.5;\n    float2 hs = (box.zw - box.xy) * 0.5;\n    float2 d = p - c;\n    float2 q = abs(d) - (hs - float2(rad));\n    float2 s = float2(d.x < 0.0 ? -1.0 : 1.0, d.y < 0.0 ? -1.0 : 1.0);\n    float2 qo = max(q, float2(0.0));\n    float e = rad - length(qo) - min(max(q.x, q.y), 0.0);\n    float2 g;\n    if (q.x > 0.0 || q.y > 0.0) g = normalize(qo) * s;\n    else g = q.x > q.y ? float2(s.x, 0.0) : float2(0.0, s.y);\n    float t = 1.0 - clamp(e / lensH, 0.0, 1.0);\n    float k = lensA * (1.0 - sqrt(max(1.0 - t * t, 0.0)));\n    return content.eval(p + g * k);\n}\n"

    invoke-direct {v7, v9}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    iput-object v7, v8, Ldev/flexy/controlcenter/NotifCenter;->lensShader:Landroid/graphics/RuntimeShader;

    .line 3255
    :cond_56
    int-to-long v9, v4

    const/16 v7, 0x28

    shl-long/2addr v9, v7

    int-to-long v11, v6

    const/16 v7, 0x14

    shl-long/2addr v11, v7

    xor-long/2addr v9, v11

    iget v7, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v7, v2

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-long v11, v2

    xor-long/2addr v9, v11

    const/high16 v2, 0x40800000    # 4.0f

    mul-float v7, v3, v2

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    int-to-long v11, v7

    const/16 v7, 0x8

    shl-long/2addr v11, v7

    xor-long/2addr v9, v11

    .line 3256
    iget-object v7, v8, Ldev/flexy/controlcenter/NotifCenter;->lensEffect:Landroid/graphics/RenderEffect;

    const/high16 v16, 0x41b80000    # 23.0f

    if-eqz v7, :cond_81

    iget-wide v11, v8, Ldev/flexy/controlcenter/NotifCenter;->lensKey:J

    cmp-long v7, v9, v11

    if-eqz v7, :cond_cd

    .line 3257
    :cond_81
    iput-wide v9, v8, Ldev/flexy/controlcenter/NotifCenter;->lensKey:J

    .line 3258
    iget-object v9, v8, Ldev/flexy/controlcenter/NotifCenter;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v10, "box"

    iget v7, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    add-float v13, v15, v7

    add-float v14, v15, v3

    move v11, v15

    move v12, v15

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    .line 3259
    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v7, "rad"

    iget v9, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v9, v9, v16

    invoke-virtual {v3, v7, v9}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 3260
    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v7, "lensH"

    iget v9, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v10, 0x41200000    # 10.0f

    mul-float/2addr v9, v10

    invoke-virtual {v3, v7, v9}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 3261
    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v7, "lensA"

    iget v9, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v9, v2

    invoke-virtual {v3, v7, v9}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 3262
    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v7, "content"

    .line 3263
    invoke-static {v3, v7}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object v3

    iget v7, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v7, v2

    iget v9, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v9, v2

    sget-object v2, Landroid/graphics/Shader$TileMode;->DECAL:Landroid/graphics/Shader$TileMode;

    .line 3264
    invoke-static {v7, v9, v2}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v2

    .line 3262
    invoke-static {v3, v2}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object v2

    iput-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->lensEffect:Landroid/graphics/RenderEffect;

    .line 3266
    :cond_cd
    :goto_cd
    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->lensNodes:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    iget v3, v8, Ldev/flexy/controlcenter/NotifCenter;->lensUsed:I

    if-gt v2, v3, :cond_e4

    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->lensNodes:Ljava/util/ArrayList;

    new-instance v3, Landroid/graphics/RenderNode;

    const-string v7, "ncLens"

    invoke-direct {v3, v7}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_cd

    .line 3267
    :cond_e4
    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->lensNodes:Ljava/util/ArrayList;

    iget v3, v8, Ldev/flexy/controlcenter/NotifCenter;->lensUsed:I

    add-int/lit8 v7, v3, 0x1

    iput v7, v8, Ldev/flexy/controlcenter/NotifCenter;->lensUsed:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Landroid/graphics/RenderNode;

    .line 3268
    const/4 v10, 0x0

    invoke-virtual {v9, v10, v10, v4, v6}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 3269
    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->lensEffect:Landroid/graphics/RenderEffect;

    invoke-virtual {v9, v2}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 3270
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v1

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v1, v2

    invoke-virtual {v9, v1}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    .line 3271
    invoke-virtual {v9, v4, v6}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v11
    :try_end_10b
    .catchall {:try_start_27 .. :try_end_10b} :catchall_19d

    .line 3276
    sub-float v1, v15, p3

    sub-float v2, v15, p4

    :try_start_10f
    invoke-virtual {v11, v1, v2}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 3277
    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    div-float/2addr v2, v5

    add-float v12, v1, v2

    .line 3278
    const/4 v13, 0x1

    iput-boolean v13, v8, Ldev/flexy/controlcenter/NotifCenter;->iconsOnly:Z

    .line 3279
    move/from16 v14, p7

    :goto_11e
    if-lt v14, v13, :cond_15f

    .line 3280
    move-object/from16 v7, p2

    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 3281
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->STACK_SCALE:[F

    add-int/lit8 v2, v14, -0x1

    aget v1, v1, v2

    .line 3282
    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->STACK_DY:[F

    aget v2, v4, v2

    iget v4, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v4

    add-float v2, p5, v2

    .line 3283
    invoke-virtual {v11}, Landroid/graphics/RecordingCanvas;->save()I

    move-result v6

    .line 3284
    invoke-virtual {v11, v1, v1, v12, v2}, Landroid/graphics/RecordingCanvas;->scale(FFFF)V

    .line 3285
    iget v4, v8, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v1, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sub-float v5, v2, v1

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/high16 v17, 0x3f800000    # 1.0f

    move-object/from16 v1, p0

    move/from16 v18, v2

    move-object v2, v11

    move v13, v6

    move/from16 v6, v18

    move/from16 v7, v17

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter;->drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFF)V

    .line 3286
    invoke-virtual {v11, v13}, Landroid/graphics/RecordingCanvas;->restoreToCount(I)V
    :try_end_15b
    .catchall {:try_start_10f .. :try_end_15b} :catchall_196

    .line 3279
    add-int/lit8 v14, v14, -0x1

    const/4 v13, 0x1

    goto :goto_11e

    .line 3289
    :cond_15f
    :try_start_15f
    iput-boolean v10, v8, Ldev/flexy/controlcenter/NotifCenter;->iconsOnly:Z

    .line 3290
    invoke-virtual {v9}, Landroid/graphics/RenderNode;->endRecording()V

    .line 3291
    nop

    .line 3292
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v10

    .line 3293
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 3294
    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    add-float v5, p3, v1

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v7, v1, v16

    move-object/from16 v1, p0

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v6, p5

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter;->addSquircle(Landroid/graphics/Path;FFFFF)V

    .line 3295
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 3296
    sub-float v1, p3, v15

    sub-float v2, p4, v15

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 3297
    invoke-virtual {v0, v9}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 3298
    invoke-virtual {v0, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 3301
    goto :goto_1a3

    .line 3289
    :catchall_196
    move-exception v0

    iput-boolean v10, v8, Ldev/flexy/controlcenter/NotifCenter;->iconsOnly:Z

    .line 3290
    invoke-virtual {v9}, Landroid/graphics/RenderNode;->endRecording()V

    .line 3291
    throw v0
    :try_end_19d
    .catchall {:try_start_15f .. :try_end_19d} :catchall_19d

    .line 3299
    :catchall_19d
    move-exception v0

    .line 3300
    const-string v1, "stack glass"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3302
    :goto_1a3
    return-void

    .line 3248
    :cond_1a4
    :goto_1a4
    return-void
.end method

.method private segSpan()F
    .registers 6

    .line 4910
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v1, 0x3e2e147b    # 0.17f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    .line 4911
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v2, 0x423eae14    # 47.67f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    sub-float/2addr v1, v3

    .line 4912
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

    .line 4913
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

    .line 5483
    nop

    .line 5484
    sget-object v0, Ldev/flexy/controlcenter/Launch;->starter:Ljava/lang/Object;

    .line 5485
    const/4 v1, 0x1

    if-eqz v0, :cond_26

    .line 5487
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "startPendingIntentDismissingKeyguard"

    const-class v4, Landroid/app/PendingIntent;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 5489
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1d
    .catchall {:try_start_6 .. :try_end_1d} :catchall_20

    .line 5490
    nop

    .line 5493
    move v0, v1

    goto :goto_27

    .line 5491
    :catchall_20
    move-exception v0

    .line 5492
    const-string v2, "notification center: starter"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 5495
    :cond_26
    const/4 v0, 0x0

    :goto_27
    if-nez v0, :cond_48

    .line 5497
    :try_start_29
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 5498
    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 5500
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

    .line 5503
    goto :goto_48

    .line 5501
    :catchall_42
    move-exception p1

    .line 5502
    const-string v0, "notification center: open"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 5505
    :cond_48
    :goto_48
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 5506
    return-void
.end method

.method private sendReply(Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;Landroid/app/RemoteInput;Ljava/lang/CharSequence;Z)V
    .registers 16

    .line 5426
    const/4 p1, 0x1

    :try_start_1
    invoke-virtual {p2}, Landroid/app/Notification$Action;->getRemoteInputs()[Landroid/app/RemoteInput;

    move-result-object v0

    .line 5427
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 5428
    if-eqz p3, :cond_13

    invoke-virtual {p3}, Landroid/app/RemoteInput;->getResultKey()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3, p4}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 5429
    :cond_13
    new-instance p3, Landroid/content/Intent;

    invoke-direct {p3}, Landroid/content/Intent;-><init>()V

    const/high16 p4, 0x10000000

    invoke-virtual {p3, p4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v5

    .line 5430
    invoke-static {v0, v5, v1}, Landroid/app/RemoteInput;->addResultsToIntent([Landroid/app/RemoteInput;Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 5431
    if-eqz p5, :cond_25

    .line 5432
    move p3, p1

    goto :goto_26

    .line 5433
    :cond_25
    const/4 p3, 0x0

    .line 5431
    :goto_26
    invoke-static {v5, p3}, Landroid/app/RemoteInput;->setResultsSource(Landroid/content/Intent;I)V

    .line 5434
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object p3

    .line 5435
    invoke-virtual {p3, p1}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 5437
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

    .line 5438
    const/16 p2, 0x10

    invoke-virtual {p0, p2}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z
    :try_end_46
    .catchall {:try_start_1 .. :try_end_46} :catchall_47

    .line 5441
    goto :goto_4d

    .line 5439
    :catchall_47
    move-exception p2

    .line 5440
    const-string p3, "notification center: send reply"

    invoke-static {p3, p2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 5442
    :goto_4d
    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    .line 5443
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 5444
    return-void
.end method

.method private setCloseLift(F)V
    .registers 4

    .line 515
    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->closeLift:F

    .line 516
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->closeOut:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_1b

    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->closeSent:Z

    if-nez p1, :cond_1b

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->closeK()F

    move-result p1

    const v1, 0x3f70a3d7    # 0.94f

    cmpl-float p1, p1, v1

    if-lez p1, :cond_1b

    .line 518
    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->closeSent:Z

    .line 519
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->closeShade()Z

    .line 521
    :cond_1b
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 523
    :try_start_1e
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->update(Z)V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_22

    .line 526
    goto :goto_23

    .line 524
    :catchall_22
    move-exception p1

    .line 527
    :goto_23
    return-void
.end method

.method private setHomeLift(F)V
    .registers 2

    .line 447
    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->homeLift:F

    .line 448
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 449
    return-void
.end method

.method private setPageTx(F)V
    .registers 2

    .line 3909
    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->pageTx:F

    .line 3910
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3911
    return-void
.end method

.method private setTab(I)V
    .registers 8

    .line 4954
    sget v0, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    if-ne p1, v0, :cond_5

    return-void

    .line 4955
    :cond_5
    sput p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    .line 4956
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabFresh:Z

    .line 4957
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 4958
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 4959
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_19

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 4960
    :cond_19
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 4961
    int-to-float p1, p1

    .line 4962
    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_56

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    .line 4963
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v3, 0x17c

    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 4964
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    new-instance v3, Landroid/view/animation/PathInterpolator;

    const v4, 0x3e99999a    # 0.3f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v0, v0, v5}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 4965
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Ldev/flexy/controlcenter/Motion;->segment(Landroid/animation/ValueAnimator;)V

    .line 4966
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    new-instance v2, Ldev/flexy/controlcenter/NotifCenter$22;

    invoke-direct {v2, p0, v1, p1}, Ldev/flexy/controlcenter/NotifCenter$22;-><init>(Ldev/flexy/controlcenter/NotifCenter;FF)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 4973
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 4974
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 4975
    return-void

    :array_56
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private settle(Ljava/lang/String;FZ)V
    .registers 5

    .line 4692
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Ldev/flexy/controlcenter/NotifCenter;->settle(Ljava/lang/String;FZF)V

    .line 4693
    return-void
.end method

.method private settle(Ljava/lang/String;FZF)V
    .registers 13

    .line 4696
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 4697
    const/4 v1, 0x0

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    move v5, v0

    goto :goto_12

    :cond_11
    move v5, v1

    .line 4698
    :goto_12
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_82

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 4699
    if-eqz p3, :cond_21

    const-wide/16 v2, 0xdc

    goto :goto_23

    :cond_21
    const-wide/16 v2, 0x12c

    :goto_23
    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 4700
    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->EASE:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 4701
    sget-boolean v2, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-nez v2, :cond_5a

    .line 4703
    sub-float v2, p2, v5

    .line 4704
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x3f000000    # 0.5f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_48

    const/high16 v1, 0x42200000    # 40.0f

    div-float/2addr p4, v2

    invoke-static {v1, p4}, Ljava/lang/Math;->min(FF)F

    move-result p4

    const/high16 v1, -0x3de00000    # -40.0f

    invoke-static {v1, p4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 4705
    :cond_48
    invoke-static {}, Ldev/flexy/controlcenter/Motion;->reduced()Z

    move-result p4

    if-eqz p4, :cond_51

    const/high16 p4, 0x3f800000    # 1.0f

    goto :goto_54

    :cond_51
    const p4, 0x3f59999a    # 0.85f

    :goto_54
    const v2, 0x3e99999a    # 0.3f

    invoke-static {v0, v2, p4, v1}, Ldev/flexy/controlcenter/Motion;->spring(Landroid/animation/ValueAnimator;FFF)V

    .line 4707
    :cond_5a
    new-instance p4, Ldev/flexy/controlcenter/NotifCenter$20;

    move-object v2, p4

    move-object v3, p0

    move-object v4, p1

    move v6, p2

    move v7, p3

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/NotifCenter$20;-><init>(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/String;FFZ)V

    invoke-virtual {v0, p4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 4734
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->settling:Ljava/util/Map;

    if-eqz p3, :cond_70

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_74

    :cond_70
    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_74
    check-cast p1, Landroid/animation/ValueAnimator;

    .line 4735
    if-eqz p1, :cond_7d

    if-eq p1, v0, :cond_7d

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 4736
    :cond_7d
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 4737
    return-void

    nop

    :array_82
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private settleRows()V
    .registers 21

    .line 2346
    move-object/from16 v0, p0

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    const v2, 0x44898000    # 1100.0f

    cmpg-float v1, v1, v2

    const/4 v3, 0x0

    if-gez v1, :cond_e

    const/4 v1, 0x1

    goto :goto_f

    :cond_e
    move v1, v3

    .line 2347
    :goto_f
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 2348
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 2349
    iget-boolean v7, v0, Ldev/flexy/controlcenter/NotifCenter;->tabFresh:Z

    if-eqz v7, :cond_20

    if-nez v1, :cond_20

    const/4 v7, 0x1

    goto :goto_21

    :cond_20
    move v7, v3

    .line 2350
    :goto_21
    iput-boolean v3, v0, Ldev/flexy/controlcenter/NotifCenter;->tabFresh:Z

    .line 2351
    nop

    .line 2352
    iget-object v8, v0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v9, v3

    :goto_2b
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_173

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 2353
    iget-object v11, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v4, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2354
    iget-object v11, v0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v12, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [F

    .line 2355
    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x2

    const/4 v15, 0x3

    const/16 v16, 0x0

    if-eqz v7, :cond_dc

    .line 2359
    if-eqz v11, :cond_69

    aget v17, v11, v3

    iget v12, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    sub-float v17, v17, v12

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->abs(F)F

    move-result v12

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v13

    cmpg-float v2, v12, v2

    if-gtz v2, :cond_69

    aget v2, v11, v14

    cmpl-float v2, v2, v13

    if-ltz v2, :cond_69

    const/4 v10, 0x1

    goto :goto_2b

    .line 2360
    :cond_69
    invoke-static {}, Ldev/flexy/controlcenter/Motion;->reduced()Z

    move-result v2

    .line 2361
    iget-object v11, v0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v12, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    iget v13, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    if-eqz v2, :cond_76

    goto :goto_7d

    :cond_76
    const/high16 v19, 0x41400000    # 12.0f

    iget v14, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v14, v14, v19

    add-float/2addr v13, v14

    :goto_7d
    new-array v14, v15, [F

    aput v13, v14, v3

    const/4 v13, 0x1

    aput v16, v14, v13

    const/4 v13, 0x2

    aput v16, v14, v13

    invoke-interface {v11, v12, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2362
    iget-object v11, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    if-eqz v11, :cond_b4

    iget v11, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-ne v11, v15, :cond_b4

    .line 2364
    iget-object v11, v0, Ldev/flexy/controlcenter/NotifCenter;->grow:Ljava/util/Map;

    iget-object v12, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    iget-object v13, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v13, v13, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    if-eqz v2, :cond_9f

    const/high16 v18, 0x3f800000    # 1.0f

    goto :goto_a4

    :cond_9f
    const v14, 0x3f75c28f    # 0.96f

    move/from16 v18, v14

    :goto_a4
    const/4 v14, 0x4

    new-array v14, v14, [F

    aput v13, v14, v3

    const/4 v13, 0x1

    aput v16, v14, v13

    const/4 v13, 0x2

    aput v18, v14, v13

    aput v16, v14, v15

    invoke-interface {v11, v12, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2366
    :cond_b4
    add-int/lit8 v11, v9, 0x1

    const/16 v12, 0x8

    invoke-static {v9, v12}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 2367
    if-lez v9, :cond_d1

    if-nez v2, :cond_d1

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->holdUntil:Ljava/util/Map;

    iget-object v10, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    const-wide/16 v12, 0x16

    int-to-long v14, v9

    mul-long/2addr v14, v12

    add-long/2addr v14, v5

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v2, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d9

    .line 2368
    :cond_d1
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->holdUntil:Ljava/util/Map;

    iget-object v9, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v2, v9}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2369
    nop

    .line 2352
    :goto_d9
    move v9, v11

    goto/16 :goto_2b

    .line 2371
    :cond_dc
    if-eqz v11, :cond_e1

    const/4 v10, 0x1

    goto/16 :goto_2b

    .line 2372
    :cond_e1
    if-eqz v1, :cond_fb

    .line 2373
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v11, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    iget v10, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    new-array v12, v15, [F

    aput v10, v12, v3

    const/4 v10, 0x1

    aput v16, v12, v10

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v13, 0x2

    aput v10, v12, v13

    invoke-interface {v2, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v10, 0x1

    goto/16 :goto_171

    .line 2375
    :cond_fb
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    iget-object v11, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v2, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    .line 2376
    iget-object v11, v0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v12, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    if-eqz v2, :cond_11d

    new-array v13, v15, [F

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v14

    aput v14, v13, v3

    const/4 v14, 0x1

    aput v16, v13, v14

    const/high16 v18, 0x3f800000    # 1.0f

    const/16 v19, 0x2

    aput v18, v13, v19

    goto :goto_12c

    .line 2377
    :cond_11d
    const/4 v14, 0x1

    const/high16 v18, 0x3f800000    # 1.0f

    const/16 v19, 0x2

    new-array v13, v15, [F

    iget v15, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    aput v15, v13, v3

    aput v16, v13, v14

    aput v16, v13, v19

    .line 2376
    :goto_12c
    invoke-interface {v11, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2378
    iget-object v11, v0, Ldev/flexy/controlcenter/NotifCenter;->stackedScale:Ljava/util/Map;

    iget-object v12, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Float;

    .line 2379
    if-eqz v2, :cond_142

    iget-object v12, v0, Ldev/flexy/controlcenter/NotifCenter;->emerging:Ljava/util/Set;

    iget-object v13, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v12, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2380
    :cond_142
    if-eqz v2, :cond_170

    iget-object v2, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    if-eqz v2, :cond_170

    iget v2, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v12, 0x3

    if-ne v2, v12, :cond_170

    .line 2381
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->grow:Ljava/util/Map;

    iget-object v12, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    iget-object v10, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v10, v10, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    if-eqz v11, :cond_15c

    invoke-virtual {v11}, Ljava/lang/Float;->floatValue()F

    move-result v13

    goto :goto_15e

    :cond_15c
    move/from16 v13, v18

    :goto_15e
    const/4 v11, 0x4

    new-array v11, v11, [F

    aput v10, v11, v3

    const/4 v10, 0x1

    aput v16, v11, v10

    const/4 v14, 0x2

    aput v13, v11, v14

    const/4 v13, 0x3

    aput v16, v11, v13

    invoke-interface {v2, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_171

    .line 2380
    :cond_170
    const/4 v10, 0x1

    .line 2384
    :goto_171
    goto/16 :goto_2b

    .line 2385
    :cond_173
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_17d
    :goto_17d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_191

    .line 2386
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_17d

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_17d

    .line 2388
    :cond_191
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->grow:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v4}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 2389
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->holdUntil:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v4}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 2390
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->emerging:Ljava/util/Set;

    invoke-interface {v1, v4}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 2391
    return-void
.end method

.method private sheetH()F
    .registers 3

    .line 505
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    if-lez v0, :cond_a

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenH:I

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    sub-int/2addr v0, v1

    goto :goto_e

    :cond_a
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v0

    :goto_e
    int-to-float v0, v0

    .line 506
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method private show(ZF)V
    .registers 7

    .line 1492
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Ldev/flexy/controlcenter/NotifCenter;->progress:F

    .line 1493
    const/4 p2, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_110

    iget-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-nez v2, :cond_110

    .line 1494
    iput-boolean v1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    .line 1495
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->shownAt:J

    .line 1496
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->closeReset()V

    .line 1497
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldev/flexy/controlcenter/NavHint;->hide(Landroid/content/Context;)V

    .line 1498
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->openStacks:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 1499
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->expanded:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 1500
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 1501
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {p1, v1}, Landroid/widget/OverScroller;->forceFinished(Z)V

    .line 1502
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 1503
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 1504
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 1505
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->stackedAt:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 1506
    sget p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 1507
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    .line 1508
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lastFrame:J

    .line 1509
    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->lastStep:J

    .line 1510
    iput-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->textAt:J

    .line 1511
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->reload()V

    .line 1512
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->loadCustom()V

    .line 1513
    nop

    .line 1514
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 1515
    instance-of v2, p1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_84

    .line 1516
    check-cast p1, Landroid/view/ViewGroup;

    .line 1517
    move v2, p2

    :goto_6d
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_84

    .line 1518
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 1519
    if-eq v3, p0, :cond_81

    invoke-virtual {v3}, Landroid/view/View;->getZ()F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1517
    :cond_81
    add-int/lit8 v2, v2, 0x1

    goto :goto_6d

    .line 1522
    :cond_84
    const/high16 p1, 0x40000000    # 2.0f

    add-float/2addr v0, p1

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->setTranslationZ(F)V

    .line 1523
    invoke-virtual {p0, p2}, Ldev/flexy/controlcenter/NotifCenter;->setVisibility(I)V

    .line 1524
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->hideOneUi(Z)V

    .line 1525
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->locate()V

    .line 1526
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->findStatusClock()V

    .line 1527
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->liveBlur()Z

    move-result p1

    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    .line 1528
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    if-eqz p1, :cond_ab

    .line 1529
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->retone()V

    .line 1530
    sget-boolean p1, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz p1, :cond_ae

    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->onShow(Landroid/view/View;)V

    goto :goto_ae

    .line 1532
    :cond_ab
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->capture()V

    .line 1534
    :cond_ae
    :goto_ae
    sget-object p1, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1535
    sget-object p1, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1536
    sget-boolean p1, Ldev/flexy/controlcenter/NotifCenter;->loggedShow:Z

    if-nez p1, :cond_151

    .line 1537
    sput-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->loggedShow:Z

    .line 1538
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

    .line 1539
    sget-object p2, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_e8

    const-string p2, "One UI\'s list hidden"

    goto :goto_ea

    :cond_e8
    const-string p2, "no One UI list found"

    :goto_ea
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1540
    sget-object p2, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    if-nez p2, :cond_f5

    const-string p2, ", no listener yet"

    goto :goto_f7

    :cond_f5
    const-string p2, ""

    :goto_f7
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1541
    iget-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter;->clockFound:Z

    if-eqz p2, :cond_102

    const-string p2, ", clock found"

    goto :goto_104

    :cond_102
    const-string p2, ", no status bar clock"

    :goto_104
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1538
    invoke-static {p1}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto :goto_151

    .line 1543
    :cond_110
    if-nez p1, :cond_151

    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz p1, :cond_151

    .line 1544
    iput-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    .line 1545
    invoke-static {}, Ldev/flexy/controlcenter/NavHint;->restore()V

    .line 1546
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    add-int/2addr p1, v1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->gen:I

    .line 1547
    const/4 p1, 0x0

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;

    .line 1548
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;

    .line 1549
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    .line 1550
    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/NotifCenter;->setVisibility(I)V

    .line 1551
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->setTranslationX(F)V

    .line 1552
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->closeReset()V

    .line 1553
    invoke-static {p2}, Ldev/flexy/controlcenter/NotifCenter;->hideOneUi(Z)V

    .line 1554
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    if-eqz v0, :cond_13c

    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->retone()V

    .line 1555
    :cond_13c
    iput-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter;->live:Z

    .line 1556
    sget-object p2, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1557
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    if-eqz p2, :cond_152

    .line 1558
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p2}, Landroid/view/VelocityTracker;->recycle()V

    .line 1559
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    goto :goto_152

    .line 1543
    :cond_151
    :goto_151
    nop

    .line 1562
    :cond_152
    :goto_152
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz p1, :cond_159

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 1563
    :cond_159
    return-void
.end method

.method private shownPos(J)J
    .registers 14

    .line 5199
    invoke-static {}, Ldev/flexy/controlcenter/Media;->position()J

    move-result-wide v0

    .line 5200
    iget-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    const-wide/16 v3, 0x0

    if-nez v2, :cond_45

    iget-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->scrubbing:Z

    if-eqz v2, :cond_f

    goto :goto_45

    .line 5202
    :cond_f
    iget-wide v5, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    cmp-long v2, v5, v3

    if-ltz v2, :cond_47

    .line 5203
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 5204
    iget-wide v7, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result v2

    if-eqz v2, :cond_26

    iget-wide v9, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLetGo:J

    sub-long v9, v5, v9

    goto :goto_27

    :cond_26
    move-wide v9, v3

    :goto_27
    add-long/2addr v7, v9

    .line 5205
    iget-wide v9, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLetGo:J

    sub-long/2addr v5, v9

    const-wide/16 v9, 0x7d0

    cmp-long v2, v5, v9

    if-gtz v2, :cond_40

    sub-long v5, v0, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    const-wide/16 v9, 0x4b0

    cmp-long v2, v5, v9

    if-gez v2, :cond_3e

    goto :goto_40

    .line 5208
    :cond_3e
    move-wide v0, v7

    goto :goto_47

    .line 5206
    :cond_40
    :goto_40
    const-wide/16 v5, -0x1

    iput-wide v5, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    goto :goto_47

    .line 5201
    :cond_45
    :goto_45
    iget-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    .line 5211
    :cond_47
    :goto_47
    cmp-long v2, p1, v3

    if-lez v2, :cond_4f

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    :cond_4f
    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method private skipAt(FF)I
    .registers 8

    .line 5090
    const/high16 v0, 0x42c80000    # 100.0f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    cmpg-float p2, p2, v1

    const/4 v0, 0x0

    if-gez p2, :cond_b

    return v0

    .line 5091
    :cond_b
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p2, v1

    .line 5092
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

    .line 5093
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

    .line 5094
    :cond_3b
    return v0
.end method

.method private skipButton(Landroid/graphics/Canvas;Ljava/lang/String;FFFIFJ)V
    .registers 20

    .line 5227
    move-object v0, p0

    move-object v8, p1

    move v3, p3

    move v4, p4

    const v1, 0x3b83126f    # 0.004f

    cmpl-float v1, p5, v1

    if-lez v1, :cond_2e

    .line 5228
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 5229
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v2, 0x3e19999a    # 0.15f

    mul-float/2addr v2, p5

    mul-float v2, v2, p7

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 5230
    const/high16 v1, 0x40c00000    # 6.0f

    mul-float/2addr v1, p5

    const/high16 v2, 0x41900000    # 18.0f

    add-float/2addr v1, v2

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 5232
    :cond_2e
    nop

    .line 5233
    iget-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-eqz v1, :cond_67

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    move/from16 v2, p6

    if-ne v1, v2, :cond_67

    .line 5234
    iget-wide v1, v0, Ldev/flexy/controlcenter/NotifCenter;->seekFrom:J

    sub-long v1, p8, v1

    long-to-double v1, v1

    const-wide v5, 0x408f400000000000L    # 1000.0

    div-double/2addr v1, v5

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v5

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    mul-double/2addr v1, v5

    const-wide v5, 0x3ff999999999999aL    # 1.6

    mul-double/2addr v1, v5

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    add-float/2addr v1, v2

    .line 5235
    const v2, 0x3ea3d70a    # 0.32f

    mul-float/2addr v1, v2

    const v2, 0x3f2e147b    # 0.68f

    add-float/2addr v1, v2

    mul-float v1, v1, p7

    goto :goto_69

    .line 5237
    :cond_67
    move/from16 v1, p7

    :goto_69
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v9

    .line 5238
    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, p5

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v2

    .line 5239
    const v2, 0x3f7fbe77    # 0.999f

    cmpg-float v2, v5, v2

    if-gez v2, :cond_7e

    invoke-virtual {p1, v5, v5, p3, p4}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 5240
    :cond_7e
    const/high16 v2, 0x420a0000    # 34.5f

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v2

    const/high16 v2, 0x41a00000    # 20.0f

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v2

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v7

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    invoke-static/range {v1 .. v7}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 5241
    invoke-virtual {p1, v9}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 5242
    return-void
.end method

.method private slideTab(I)V
    .registers 3

    .line 4918
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldev/flexy/controlcenter/NotifCenter;->slideTab(IF)V

    .line 4919
    return-void
.end method

.method private slideTab(IF)V
    .registers 10

    .line 4923
    sget v0, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    const/4 v1, 0x0

    if-eq p1, v0, :cond_13

    .line 4924
    sput p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    .line 4925
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabFresh:Z

    .line 4926
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 4927
    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 4928
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z

    .line 4930
    :cond_13
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 4931
    :cond_1c
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 4932
    int-to-float p1, p1

    .line 4933
    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_8a

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    .line 4934
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    sub-float v3, p1, v0

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x43be0000    # 380.0f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/16 v5, 0x78

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v2, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 4935
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    new-instance v4, Landroid/view/animation/PathInterpolator;

    const v5, 0x3e99999a    # 0.3f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v1, v1, v6}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 4936
    sget-boolean v2, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-nez v2, :cond_77

    .line 4938
    nop

    .line 4939
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v4, 0x3c23d70a    # 0.01f

    cmpl-float v2, v2, v4

    if-lez v2, :cond_70

    const/high16 v1, 0x42200000    # 40.0f

    div-float/2addr p2, v3

    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 v1, -0x3de00000    # -40.0f

    invoke-static {v1, p2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 4940
    :cond_70
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    const/high16 v2, 0x3e800000    # 0.25f

    invoke-static {p2, v2, v6, v1}, Ldev/flexy/controlcenter/Motion;->spring(Landroid/animation/ValueAnimator;FFF)V

    .line 4942
    :cond_77
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$21;

    invoke-direct {v1, p0, v0, p1}, Ldev/flexy/controlcenter/NotifCenter$21;-><init>(Ldev/flexy/controlcenter/NotifCenter;FF)V

    invoke-virtual {p2, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 4949
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 4950
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 4951
    return-void

    :array_8a
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static smooth(F)F
    .registers 3

    .line 2758
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result p0

    .line 2759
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

    .line 1706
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

    .line 1707
    :cond_11
    nop

    .line 1708
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v1, v2, :cond_28

    .line 1709
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1710
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1711
    if-nez v1, :cond_27

    return-object v0

    :cond_27
    move-object p0, v1

    .line 1713
    :cond_28
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-ne v0, p1, :cond_34

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-eq v0, p2, :cond_3f

    .line 1714
    :cond_34
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 1715
    if-eq p1, p0, :cond_3e

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1716
    :cond_3e
    move-object p0, p1

    .line 1718
    :cond_3f
    return-object p0

    .line 1706
    :cond_40
    :goto_40
    return-object v0
.end method

.method private static spring(FFF)F
    .registers 11

    .line 2750
    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_8

    const/high16 p0, -0x40800000    # -1.0f

    return p0

    .line 2751
    :cond_8
    float-to-double v0, p0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    .line 2752
    float-to-double v2, p2

    mul-float p0, p1, p1

    float-to-double v4, p0

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double/2addr v2, v4

    .line 2753
    neg-float p0, p1

    mul-float/2addr p0, p2

    float-to-double v4, p0

    mul-double/2addr v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    .line 2754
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

    .line 2974
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2975
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->sq:Landroid/graphics/Path;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->sqRect:Landroid/graphics/RectF;

    invoke-static {p1, p2, p5}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    move-result-object p1

    return-object p1
.end method

.method private standIn()Ldev/flexy/controlcenter/Backdrop$Snapshot;
    .registers 9

    .line 1801
    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Ldev/flexy/controlcenter/Backdrop;->current()Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v1

    .line 1802
    if-eqz v1, :cond_2c

    iget-object v2, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->sharp:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_2c

    iget-object v2, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_2c

    iget-object v2, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->sharp:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_2c

    iget-object v2, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    .line 1803
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_2c

    iget-wide v2, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->uptime:J

    iget-wide v4, p0, Ldev/flexy/controlcenter/NotifCenter;->shownAt:J
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_2d

    const-wide/16 v6, 0x5dc

    sub-long/2addr v4, v6

    cmp-long v2, v2, v4

    if-gez v2, :cond_2b

    goto :goto_2c

    .line 1806
    :cond_2b
    return-object v1

    .line 1804
    :cond_2c
    :goto_2c
    return-object v0

    .line 1807
    :catchall_2d
    move-exception v1

    .line 1808
    return-object v0
.end method

.method private star(Landroid/graphics/Canvas;FFFI)V
    .registers 12

    .line 3845
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 3846
    const/4 v0, 0x0

    :goto_6
    const/16 v1, 0xa

    if-ge v0, v1, :cond_42

    .line 3847
    int-to-double v1, v0

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide/high16 v3, 0x4014000000000000L    # 5.0

    div-double/2addr v1, v3

    const-wide v3, -0x4006de04abbbd2e8L    # -1.5707963267948966

    add-double/2addr v1, v3

    .line 3848
    rem-int/lit8 v3, v0, 0x2

    if-nez v3, :cond_20

    move v3, p4

    goto :goto_24

    :cond_20
    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v3, p4

    .line 3849
    :goto_24
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v3

    add-float/2addr v4, p2

    .line 3850
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v3

    add-float/2addr v1, p3

    .line 3851
    if-nez v0, :cond_3a

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v1}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_3f

    .line 3852
    :cond_3a
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 3846
    :goto_3f
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 3854
    :cond_42
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->close()V

    .line 3855
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3856
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 3857
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    new-instance p5, Landroid/graphics/CornerPathEffect;

    const v0, 0x3e3851ec    # 0.18f

    mul-float/2addr p4, v0

    invoke-direct {p5, p4}, Landroid/graphics/CornerPathEffect;-><init>(F)V

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 3858
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    iget-object p4, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 3859
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 3860
    return-void
.end method

.method private static start(I)F
    .registers 3

    .line 2742
    if-gez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 2743
    :cond_4
    const/16 v0, 0x8

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 2744
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->STARTS:[F

    array-length v0, v0

    if-ge p0, v0, :cond_14

    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->STARTS:[F

    aget p0, v0, p0

    return p0

    .line 2745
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

.method private startPress(FF)V
    .registers 6

    .line 4514
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressKey:Ljava/lang/String;

    .line 4515
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressDown:Z

    .line 4516
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 4517
    if-eqz v0, :cond_54

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    if-eqz v1, :cond_54

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_19

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v2, 0x4

    if-eq v1, v2, :cond_19

    goto :goto_54

    .line 4518
    :cond_19
    invoke-static {}, Ldev/flexy/controlcenter/Motion;->reduced()Z

    move-result v1

    if-eqz v1, :cond_20

    return-void

    .line 4519
    :cond_20
    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressKey:Ljava/lang/String;

    .line 4520
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressDown:Z

    .line 4521
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressDownAt:J

    .line 4522
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressUpAt:J

    .line 4523
    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLastNs:J

    .line 4524
    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGx:F

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->pressFx:F

    .line 4525
    iput p2, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGy:F

    iput p2, p0, Ldev/flexy/controlcenter/NotifCenter;->pressFy:F

    .line 4526
    const/4 p1, 0x0

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGvy:F

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGvx:F

    .line 4527
    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLiftV:F

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLift:F

    .line 4528
    const/high16 p2, 0x3f800000    # 1.0f

    iput p2, p0, Ldev/flexy/controlcenter/NotifCenter;->pressSpread:F

    .line 4529
    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->pressSpreadV:F

    .line 4530
    sget-boolean p1, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz p1, :cond_50

    const-wide/16 v0, 0x46

    :cond_50
    invoke-virtual {p0, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateDelayed(J)V

    .line 4531
    return-void

    .line 4517
    :cond_54
    :goto_54
    return-void
.end method

.method private startSeek()V
    .registers 10

    .line 5126
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    if-eqz v0, :cond_73

    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v0, :cond_73

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v0, :cond_73

    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-eqz v0, :cond_11

    goto :goto_73

    .line 5127
    :cond_11
    invoke-static {}, Ldev/flexy/controlcenter/Media;->duration()J

    move-result-wide v0

    .line 5128
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playbackState()Landroid/media/session/PlaybackState;

    move-result-object v2

    .line 5129
    const-wide/16 v3, 0x0

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v5

    goto :goto_23

    :cond_22
    move-wide v5, v3

    .line 5131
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

    .line 5132
    :cond_33
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 5133
    const/4 v2, 0x1

    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    .line 5134
    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->longFired:Z

    .line 5135
    iput-wide v5, p0, Ldev/flexy/controlcenter/NotifCenter;->seekFrom:J

    .line 5136
    iput-wide v5, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLast:J

    .line 5137
    iput-wide v3, p0, Ldev/flexy/controlcenter/NotifCenter;->seekSent:J

    .line 5138
    const/4 v5, 0x0

    iput v5, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLevel:I

    .line 5139
    invoke-static {}, Ldev/flexy/controlcenter/Media;->position()J

    move-result-wide v6

    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    .line 5140
    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    .line 5141
    invoke-virtual {p0, v5}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z

    .line 5142
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekTick:Ljava/lang/Runnable;

    if-nez v0, :cond_64

    .line 5143
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$24;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/NotifCenter$24;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekTick:Ljava/lang/Runnable;

    .line 5150
    :cond_64
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekTick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 5151
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekTick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->post(Ljava/lang/Runnable;)Z

    .line 5152
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 5153
    return-void

    .line 5131
    :cond_72
    :goto_72
    return-void

    .line 5126
    :cond_73
    :goto_73
    return-void
.end method

.method private startTrace(Ljava/lang/String;)V
    .registers 6

    .line 4244
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "start "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " sign="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->sign()F

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " canJump="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->canJump()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->trace(Ljava/lang/String;)V

    .line 4245
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0xc80

    add-long/2addr v0, v2

    sput-wide v0, Ldev/flexy/controlcenter/NotifCenter;->traceUntil:J

    .line 4246
    const-wide/16 v0, 0x0

    sput-wide v0, Ldev/flexy/controlcenter/NotifCenter;->traceLast:J

    .line 4247
    const/4 p1, 0x0

    sput p1, Ldev/flexy/controlcenter/NotifCenter;->traceN:I

    .line 4248
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$15;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/NotifCenter$15;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    invoke-virtual {p1, v0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 4263
    return-void
.end method

.method private stepPress()Z
    .registers 15

    .line 4548
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressKey:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 4549
    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 4550
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    .line 4551
    iget-wide v6, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLastNs:J

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    const/4 v6, 0x0

    if-nez v0, :cond_19

    move v0, v6

    goto :goto_29

    :cond_19
    iget-wide v10, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLastNs:J

    sub-long v10, v4, v10

    long-to-float v0, v10

    const v7, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v0, v7

    const v7, 0x3d4ccccd    # 0.05f

    invoke-static {v7, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 4552
    :goto_29
    iput-wide v4, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLastNs:J

    .line 4553
    iget-wide v4, p0, Ldev/flexy/controlcenter/NotifCenter;->pressDownAt:J

    sub-long v4, v2, v4

    sget-boolean v7, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v7, :cond_36

    const-wide/16 v10, 0x46

    goto :goto_37

    :cond_36
    move-wide v10, v8

    :goto_37
    cmp-long v4, v4, v10

    const/4 v5, 0x1

    if-ltz v4, :cond_3e

    move v4, v5

    goto :goto_3f

    :cond_3e
    move v4, v1

    .line 4554
    :goto_3f
    iget-boolean v7, p0, Ldev/flexy/controlcenter/NotifCenter;->pressDown:Z

    const/4 v10, 0x0

    if-eqz v7, :cond_5a

    iget v7, p0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-eqz v7, :cond_5a

    .line 4555
    iput-boolean v1, p0, Ldev/flexy/controlcenter/NotifCenter;->pressDown:Z

    .line 4556
    iput-wide v8, p0, Ldev/flexy/controlcenter/NotifCenter;->pressUpAt:J

    .line 4557
    if-eqz v4, :cond_57

    iget v7, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLift:F

    const v11, 0x3ca3d70a    # 0.02f

    cmpg-float v7, v7, v11

    if-gez v7, :cond_5a

    .line 4558
    :cond_57
    iput-object v10, p0, Ldev/flexy/controlcenter/NotifCenter;->pressKey:Ljava/lang/String;

    .line 4559
    return v1

    .line 4562
    :cond_5a
    iget-boolean v7, p0, Ldev/flexy/controlcenter/NotifCenter;->pressDown:Z

    if-eqz v7, :cond_61

    if-nez v4, :cond_61

    return v5

    .line 4563
    :cond_61
    iget-boolean v4, p0, Ldev/flexy/controlcenter/NotifCenter;->pressDown:Z

    if-nez v4, :cond_7d

    iget-wide v11, p0, Ldev/flexy/controlcenter/NotifCenter;->pressUpAt:J

    cmp-long v4, v11, v8

    if-eqz v4, :cond_7b

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLift:F

    cmpl-float v4, v4, v6

    if-lez v4, :cond_7b

    iget-wide v11, p0, Ldev/flexy/controlcenter/NotifCenter;->pressDownAt:J

    sub-long/2addr v2, v11

    const-wide/16 v11, 0xdc

    cmp-long v2, v2, v11

    if-gez v2, :cond_7b

    goto :goto_7d

    :cond_7b
    move v2, v1

    goto :goto_7e

    :cond_7d
    :goto_7d
    move v2, v5

    .line 4565
    :goto_7e
    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v2, :cond_96

    .line 4566
    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLift:F

    iget v7, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLiftV:F

    const v8, 0x3dcccccd    # 0.1f

    invoke-static {v4, v7, v3, v8, v0}, Ldev/flexy/controlcenter/NotifCenter;->critical(FFFFF)[F

    move-result-object v4

    .line 4567
    aget v7, v4, v1

    iput v7, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLift:F

    .line 4568
    aget v4, v4, v5

    iput v4, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLiftV:F

    .line 4569
    goto :goto_c0

    .line 4570
    :cond_96
    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLift:F

    iget v7, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLiftV:F

    const/high16 v11, 0x3f000000    # 0.5f

    invoke-static {v4, v7, v6, v11, v0}, Ldev/flexy/controlcenter/NotifCenter;->critical(FFFFF)[F

    move-result-object v4

    .line 4571
    aget v7, v4, v1

    iput v7, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLift:F

    .line 4572
    aget v4, v4, v5

    iput v4, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLiftV:F

    .line 4573
    iget-wide v12, p0, Ldev/flexy/controlcenter/NotifCenter;->pressUpAt:J

    cmp-long v4, v12, v8

    if-eqz v4, :cond_c0

    .line 4574
    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->pressSpread:F

    iget v7, p0, Ldev/flexy/controlcenter/NotifCenter;->pressSpreadV:F

    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {v4, v7, v8, v11, v0}, Ldev/flexy/controlcenter/NotifCenter;->critical(FFFFF)[F

    move-result-object v4

    .line 4575
    aget v7, v4, v1

    iput v7, p0, Ldev/flexy/controlcenter/NotifCenter;->pressSpread:F

    .line 4576
    aget v4, v4, v5

    iput v4, p0, Ldev/flexy/controlcenter/NotifCenter;->pressSpreadV:F

    .line 4579
    :cond_c0
    :goto_c0
    sget-boolean v4, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v4, :cond_ec

    .line 4580
    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGx:F

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGvx:F

    iget v7, p0, Ldev/flexy/controlcenter/NotifCenter;->pressFx:F

    const v8, 0x3e19999a    # 0.15f

    invoke-static {v3, v4, v7, v8, v0}, Ldev/flexy/controlcenter/NotifCenter;->critical(FFFFF)[F

    move-result-object v3

    .line 4581
    aget v4, v3, v1

    iput v4, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGx:F

    .line 4582
    aget v3, v3, v5

    iput v3, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGvx:F

    .line 4583
    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGy:F

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGvy:F

    iget v7, p0, Ldev/flexy/controlcenter/NotifCenter;->pressFy:F

    invoke-static {v3, v4, v7, v8, v0}, Ldev/flexy/controlcenter/NotifCenter;->critical(FFFFF)[F

    move-result-object v0

    .line 4584
    aget v3, v0, v1

    iput v3, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGy:F

    .line 4585
    aget v0, v0, v5

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGvy:F

    goto :goto_144

    .line 4586
    :cond_ec
    cmpl-float v4, v0, v6

    if-lez v4, :cond_144

    .line 4588
    const-wide v7, 0x4072c00000000000L    # 300.0

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    double-to-float v4, v7

    mul-float/2addr v4, v3

    .line 4589
    const v3, 0x3b83126f    # 0.004f

    div-float v3, v0, v3

    float-to-double v7, v3

    invoke-static {v7, v8}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v7

    double-to-int v3, v7

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 4590
    int-to-float v7, v3

    div-float/2addr v0, v7

    .line 4591
    move v7, v1

    :goto_10d
    if-ge v7, v3, :cond_145

    .line 4592
    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGvx:F

    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGx:F

    iget v11, p0, Ldev/flexy/controlcenter/NotifCenter;->pressFx:F

    sub-float/2addr v9, v11

    const/high16 v11, -0x3c6a0000    # -300.0f

    mul-float/2addr v9, v11

    iget v12, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGvx:F

    mul-float/2addr v12, v4

    sub-float/2addr v9, v12

    mul-float/2addr v9, v0

    add-float/2addr v8, v9

    iput v8, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGvx:F

    .line 4593
    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGx:F

    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGvx:F

    mul-float/2addr v9, v0

    add-float/2addr v8, v9

    iput v8, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGx:F

    .line 4594
    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGvy:F

    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGy:F

    iget v12, p0, Ldev/flexy/controlcenter/NotifCenter;->pressFy:F

    sub-float/2addr v9, v12

    mul-float/2addr v9, v11

    iget v11, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGvy:F

    mul-float/2addr v11, v4

    sub-float/2addr v9, v11

    mul-float/2addr v9, v0

    add-float/2addr v8, v9

    iput v8, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGvy:F

    .line 4595
    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGy:F

    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGvy:F

    mul-float/2addr v9, v0

    add-float/2addr v8, v9

    iput v8, p0, Ldev/flexy/controlcenter/NotifCenter;->pressGy:F

    .line 4591
    add-int/lit8 v7, v7, 0x1

    goto :goto_10d

    .line 4586
    :cond_144
    :goto_144
    nop

    .line 4598
    :cond_145
    if-nez v2, :cond_162

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLift:F

    const v2, 0x3b03126f    # 0.002f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_162

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLiftV:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_162

    .line 4599
    iput v6, p0, Ldev/flexy/controlcenter/NotifCenter;->pressLift:F

    .line 4600
    iput-object v10, p0, Ldev/flexy/controlcenter/NotifCenter;->pressKey:Ljava/lang/String;

    .line 4601
    return v1

    .line 4603
    :cond_162
    return v5
.end method

.method private stepRows(J)Z
    .registers 24

    .line 2395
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

    .line 2396
    :goto_1e
    iput-wide v1, v0, Ldev/flexy/controlcenter/NotifCenter;->lastStep:J

    .line 2397
    nop

    .line 2402
    invoke-static {}, Ldev/flexy/controlcenter/Motion;->rowK()F

    move-result v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    .line 2403
    invoke-static {}, Ldev/flexy/controlcenter/Motion;->rowC()F

    move-result v2

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v6, v1, v5

    div-float/2addr v2, v6

    .line 2404
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 2405
    iget-object v8, v0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v9, 0x0

    move v10, v9

    :goto_40
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const v14, 0x44898000    # 1100.0f

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 v16, 0x2

    const/16 v17, 0x1

    if-eqz v11, :cond_108

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 2406
    iget-object v12, v0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v13, v11, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v12, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [F

    .line 2407
    if-nez v12, :cond_62

    goto :goto_98

    .line 2408
    :cond_62
    iget-object v13, v0, Ldev/flexy/controlcenter/NotifCenter;->holdUntil:Ljava/util/Map;

    iget-object v5, v11, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v13, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    .line 2409
    if-eqz v5, :cond_89

    .line 2410
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v19

    cmp-long v5, v6, v19

    if-gez v5, :cond_82

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    cmpl-float v5, v5, v14

    if-ltz v5, :cond_82

    .line 2411
    nop

    .line 2412
    move/from16 v10, v17

    const/high16 v5, 0x40000000    # 2.0f

    goto :goto_40

    .line 2414
    :cond_82
    iget-object v5, v0, Ldev/flexy/controlcenter/NotifCenter;->holdUntil:Ljava/util/Map;

    iget-object v13, v11, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v5, v13}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2416
    :cond_89
    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    cmpg-float v5, v5, v14

    if-gez v5, :cond_9b

    .line 2417
    iget v5, v11, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    aput v5, v12, v9

    .line 2418
    aput v4, v12, v17

    .line 2419
    aput v15, v12, v16

    .line 2420
    nop

    .line 2405
    :goto_98
    const/high16 v5, 0x40000000    # 2.0f

    goto :goto_40

    .line 2422
    :cond_9b
    cmpl-float v5, v3, v4

    if-lez v5, :cond_d2

    .line 2423
    neg-float v5, v1

    mul-float/2addr v5, v1

    aget v13, v12, v9

    iget v14, v11, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    sub-float/2addr v13, v14

    mul-float/2addr v5, v13

    const/high16 v13, 0x40000000    # 2.0f

    mul-float v14, v2, v13

    mul-float/2addr v14, v1

    aget v13, v12, v17

    mul-float/2addr v14, v13

    sub-float/2addr v5, v14

    .line 2424
    aget v13, v12, v17

    mul-float/2addr v5, v3

    add-float/2addr v13, v5

    aput v13, v12, v17

    .line 2425
    aget v5, v12, v9

    aget v13, v12, v17

    mul-float/2addr v13, v3

    add-float/2addr v5, v13

    aput v5, v12, v9

    .line 2426
    aget v5, v12, v16

    cmpg-float v5, v5, v15

    if-gez v5, :cond_d2

    aget v5, v12, v16

    const v13, 0x3e6147ae    # 0.22f

    div-float v13, v3, v13

    add-float/2addr v5, v13

    invoke-static {v15, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    aput v5, v12, v16

    .line 2428
    :cond_d2
    aget v5, v12, v9

    iget v13, v11, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    sub-float/2addr v5, v13

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v13, 0x3ecccccd    # 0.4f

    cmpg-float v5, v5, v13

    if-gez v5, :cond_f4

    aget v5, v12, v17

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/high16 v13, 0x40c00000    # 6.0f

    cmpg-float v5, v5, v13

    if-gez v5, :cond_f4

    .line 2429
    iget v5, v11, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    aput v5, v12, v9

    .line 2430
    aput v4, v12, v17

    .line 2432
    :cond_f4
    aget v5, v12, v9

    iget v11, v11, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    cmpl-float v5, v5, v11

    if-nez v5, :cond_102

    aget v5, v12, v16

    cmpg-float v5, v5, v15

    if-gez v5, :cond_104

    :cond_102
    move/from16 v10, v17

    .line 2433
    :cond_104
    const/high16 v5, 0x40000000    # 2.0f

    goto/16 :goto_40

    .line 2434
    :cond_108
    iget-object v5, v0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_10e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_21d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 2435
    iget v7, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v8, 0x3

    if-ne v7, v8, :cond_214

    iget-object v7, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    if-nez v7, :cond_129

    const/high16 v13, 0x40c00000    # 6.0f

    const/high16 v14, 0x40000000    # 2.0f

    goto/16 :goto_218

    .line 2436
    :cond_129
    iget-object v7, v0, Ldev/flexy/controlcenter/NotifCenter;->grow:Ljava/util/Map;

    iget-object v11, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v7, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [F

    .line 2437
    if-eqz v7, :cond_1f6

    iget v11, v0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    cmpg-float v11, v11, v14

    if-gez v11, :cond_144

    const v12, 0x3ecccccd    # 0.4f

    const/high16 v13, 0x40c00000    # 6.0f

    const/high16 v14, 0x40000000    # 2.0f

    goto/16 :goto_1fd

    .line 2441
    :cond_144
    iget-object v11, v0, Ldev/flexy/controlcenter/NotifCenter;->holdUntil:Ljava/util/Map;

    iget-object v12, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v11, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_154

    const/high16 v13, 0x40c00000    # 6.0f

    const/high16 v14, 0x40000000    # 2.0f

    goto/16 :goto_218

    .line 2442
    :cond_154
    cmpl-float v11, v3, v4

    if-lez v11, :cond_195

    .line 2443
    aget v11, v7, v17

    neg-float v12, v1

    mul-float/2addr v12, v1

    aget v13, v7, v9

    iget-object v14, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v14, v14, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sub-float/2addr v13, v14

    mul-float/2addr v13, v12

    const/high16 v14, 0x40000000    # 2.0f

    mul-float v18, v2, v14

    mul-float v18, v18, v1

    aget v20, v7, v17

    mul-float v20, v20, v18

    sub-float v13, v13, v20

    mul-float/2addr v13, v3

    add-float/2addr v11, v13

    aput v11, v7, v17

    .line 2444
    aget v11, v7, v9

    aget v13, v7, v17

    mul-float/2addr v13, v3

    add-float/2addr v11, v13

    aput v11, v7, v9

    .line 2445
    aget v11, v7, v8

    aget v13, v7, v16

    sub-float/2addr v13, v15

    mul-float/2addr v12, v13

    aget v13, v7, v8

    mul-float v18, v18, v13

    sub-float v12, v12, v18

    mul-float/2addr v12, v3

    add-float/2addr v11, v12

    aput v11, v7, v8

    .line 2446
    aget v11, v7, v16

    aget v12, v7, v8

    mul-float/2addr v12, v3

    add-float/2addr v11, v12

    aput v11, v7, v16

    goto :goto_197

    .line 2442
    :cond_195
    const/high16 v14, 0x40000000    # 2.0f

    .line 2448
    :goto_197
    aget v11, v7, v9

    iget-object v12, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v12, v12, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sub-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const v12, 0x3ecccccd    # 0.4f

    cmpg-float v11, v11, v12

    if-gez v11, :cond_1be

    aget v11, v7, v17

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const/high16 v13, 0x40c00000    # 6.0f

    cmpg-float v11, v11, v13

    if-gez v11, :cond_1c0

    .line 2449
    iget-object v11, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v11, v11, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    aput v11, v7, v9

    .line 2450
    aput v4, v7, v17

    goto :goto_1c0

    .line 2448
    :cond_1be
    const/high16 v13, 0x40c00000    # 6.0f

    .line 2452
    :cond_1c0
    :goto_1c0
    aget v11, v7, v16

    sub-float/2addr v11, v15

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const v18, 0x3b03126f    # 0.002f

    cmpg-float v11, v11, v18

    if-gez v11, :cond_1df

    aget v11, v7, v8

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const v18, 0x3ca3d70a    # 0.02f

    cmpg-float v11, v11, v18

    if-gez v11, :cond_1df

    .line 2453
    aput v15, v7, v16

    .line 2454
    aput v4, v7, v8

    .line 2456
    :cond_1df
    aget v8, v7, v9

    iget-object v6, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v6, v6, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    cmpl-float v6, v8, v6

    if-nez v6, :cond_1ef

    aget v6, v7, v16

    cmpl-float v6, v6, v15

    if-eqz v6, :cond_1f1

    :cond_1ef
    move/from16 v10, v17

    .line 2457
    :cond_1f1
    const v14, 0x44898000    # 1100.0f

    goto/16 :goto_10e

    .line 2437
    :cond_1f6
    const v12, 0x3ecccccd    # 0.4f

    const/high16 v13, 0x40c00000    # 6.0f

    const/high16 v14, 0x40000000    # 2.0f

    .line 2438
    :goto_1fd
    iget-object v7, v0, Ldev/flexy/controlcenter/NotifCenter;->grow:Ljava/util/Map;

    iget-object v11, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    iget-object v6, v6, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v6, v6, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    const/4 v12, 0x4

    new-array v12, v12, [F

    aput v6, v12, v9

    aput v4, v12, v17

    aput v15, v12, v16

    aput v4, v12, v8

    invoke-interface {v7, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2439
    goto :goto_218

    .line 2435
    :cond_214
    const/high16 v13, 0x40c00000    # 6.0f

    const/high16 v14, 0x40000000    # 2.0f

    .line 2434
    :goto_218
    const v14, 0x44898000    # 1100.0f

    goto/16 :goto_10e

    .line 2458
    :cond_21d
    return v10
.end method

.method private stepSeek()V
    .registers 11

    .line 5160
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-nez v0, :cond_5

    return-void

    .line 5161
    :cond_5
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v0, :cond_9f

    invoke-static {}, Ldev/flexy/controlcenter/Media;->has()Z

    move-result v0

    if-nez v0, :cond_11

    goto/16 :goto_9f

    .line 5165
    :cond_11
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 5166
    iget-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLast:J

    sub-long v2, v0, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    const v4, 0x3d4ccccd    # 0.05f

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 5167
    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLast:J

    .line 5168
    iget-wide v4, p0, Ldev/flexy/controlcenter/NotifCenter;->seekFrom:J

    sub-long v4, v0, v4

    long-to-float v4, v4

    div-float/2addr v4, v3

    .line 5169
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

    .line 5170
    :goto_3e
    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLevel:I

    if-eq v4, v5, :cond_48

    .line 5171
    iput v4, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLevel:I

    .line 5172
    const/4 v5, 0x4

    invoke-virtual {p0, v5}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z

    .line 5174
    :cond_48
    if-nez v4, :cond_4b

    goto :goto_52

    :cond_4b
    if-ne v4, v6, :cond_50

    const/high16 v7, 0x41000000    # 8.0f

    goto :goto_52

    :cond_50
    const/high16 v7, 0x41800000    # 16.0f

    .line 5175
    :goto_52
    invoke-static {}, Ldev/flexy/controlcenter/Media;->duration()J

    move-result-wide v4

    .line 5176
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

    .line 5178
    iget-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    const-wide/16 v6, 0x0

    cmp-long v2, v2, v6

    if-gez v2, :cond_70

    iput-wide v6, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    .line 5179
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

    .line 5180
    :cond_83
    iget-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->seekSent:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xc8

    cmp-long v2, v2, v4

    if-ltz v2, :cond_94

    .line 5181
    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekSent:J

    .line 5182
    iget-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Media;->seekTo(J)V

    .line 5184
    :cond_94
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 5185
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekTick:Ljava/lang/Runnable;

    const-wide/16 v1, 0x10

    invoke-virtual {p0, v0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 5186
    return-void

    .line 5162
    :cond_9f
    :goto_9f
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->stopSeek()V

    .line 5163
    return-void
.end method

.method private stopSeek()V
    .registers 3

    .line 5189
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-nez v0, :cond_5

    return-void

    .line 5190
    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    .line 5191
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekTick:Ljava/lang/Runnable;

    if-eqz v0, :cond_11

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekTick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 5192
    :cond_11
    iget-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekPos:J

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Media;->seekTo(J)V

    .line 5193
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->seekLetGo:J

    .line 5194
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 5195
    return-void
.end method

.method private static str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1975
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 1976
    :cond_4
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 1977
    if-nez p0, :cond_b

    return-object v0

    .line 1978
    :cond_b
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1979
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1a

    goto :goto_1b

    :cond_1a
    move-object v0, p0

    :goto_1b
    return-object v0
.end method

.method private static swipeable(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;)Z
    .registers 4

    .line 4755
    nop

    .line 4756
    nop

    .line 4757
    nop

    .line 4758
    iget p0, p1, Landroid/app/Notification;->flags:I

    and-int/lit16 p0, p0, 0x2020

    const/4 v0, 0x0

    if-nez p0, :cond_3d

    iget p0, p1, Landroid/app/Notification;->flags:I

    and-int/lit8 p0, p0, 0x40

    if-nez p0, :cond_11

    goto :goto_3d

    .line 4759
    :cond_11
    iget-object p0, p1, Landroid/app/Notification;->category:Ljava/lang/String;

    .line 4760
    const-string v1, "call"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3c

    const-string v1, "transport"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3c

    .line 4761
    const-string v1, "navigation"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2c

    goto :goto_3c

    .line 4764
    :cond_2c
    iget-object p0, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    if-eqz p0, :cond_3a

    iget-object p0, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string p1, "android.mediaSession"

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3b

    :cond_3a
    const/4 v0, 0x1

    :cond_3b
    return v0

    .line 4762
    :cond_3c
    :goto_3c
    return v0

    .line 4758
    :cond_3d
    :goto_3d
    return v0
.end method

.method private switchToControlCenter()V
    .registers 5

    .line 4297
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "jumpTo(0) now, pageTx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->pageTx:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->trace(Ljava/lang/String;)V

    .line 4302
    :try_start_1c
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 4303
    if-eqz v0, :cond_60

    .line 4304
    const-class v1, Ldev/flexy/controlcenter/CCView;

    const-string v2, "prog"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 4305
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 4306
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v1

    .line 4307
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Control Center before the switch: prog="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " shown="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->isShown()Z

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->trace(Ljava/lang/String;)V

    .line 4308
    const v0, 0x3f666666    # 0.9f

    cmpl-float v0, v1, v0

    if-lez v0, :cond_60

    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->replayControlCenter()V
    :try_end_60
    .catchall {:try_start_1c .. :try_end_60} :catchall_61

    .line 4312
    :cond_60
    goto :goto_67

    .line 4310
    :catchall_61
    move-exception v0

    .line 4311
    const-string v1, "notification center: prepare Control Center"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 4314
    :goto_67
    const/4 v0, 0x0

    :try_start_68
    invoke-static {v0}, Ldev/flexy/controlcenter/PanelSwitch;->jumpTo(I)Z
    :try_end_6b
    .catchall {:try_start_68 .. :try_end_6b} :catchall_6c

    .line 4317
    goto :goto_72

    .line 4315
    :catchall_6c
    move-exception v0

    .line 4316
    const-string v1, "notification center: panel switch jump"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 4318
    :goto_72
    return-void
.end method

.method private sy(F)F
    .registers 3

    .line 2321
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr p1, v0

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    return p1
.end method

.method private tap(FF)V
    .registers 14

    .line 4821
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    add-float/2addr p2, v0

    .line 4822
    invoke-direct {p0, p2}, Ldev/flexy/controlcenter/NotifCenter;->rowAt(F)Ldev/flexy/controlcenter/NotifCenter$Row;

    move-result-object v0

    .line 4823
    if-nez v0, :cond_d

    .line 4824
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 4825
    return-void

    .line 4827
    :cond_d
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 4828
    const/4 v2, 0x0

    if-eqz v1, :cond_1d

    aget v1, v1, v2

    goto :goto_1f

    :cond_1d
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    :goto_1f
    sub-float/2addr p2, v1

    .line 4829
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/high16 v3, 0x40000000    # 2.0f

    const/4 v4, 0x2

    const v5, 0x44898000    # 1100.0f

    const/4 v6, 0x1

    const/high16 v7, 0x3f800000    # 1.0f

    packed-switch v1, :pswitch_data_1f2

    .line 4895
    :pswitch_2e
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 4897
    return-void

    .line 4865
    :pswitch_32
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->foldClearable(Ldev/flexy/controlcenter/NotifCenter$Row;)Z

    move-result p2

    if-eqz p2, :cond_86

    .line 4866
    const-string p2, "\u0421\u0432\u0435\u0440\u043d\u0443\u0442\u044c"

    const-string v1, "Show less"

    invoke-static {p2, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 4867
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    const-string v8, "\u041e\u0447\u0438\u0441\u0442\u0438\u0442\u044c"

    const-string v9, "Clear"

    invoke-static {v8, v9}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 4868
    invoke-static {v8, v9}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    iget-object v9, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    .line 4867
    invoke-virtual {v1, v10, v2, v8, v9}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 4869
    invoke-direct {p0, p2}, Ldev/flexy/controlcenter/NotifCenter;->foldLessLeft(Ljava/lang/String;)F

    move-result p2

    .line 4870
    const/high16 v1, 0x41000000    # 8.0f

    iget v8, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v8, v1

    sub-float v1, p2, v8

    iget-object v8, p0, Ldev/flexy/controlcenter/NotifCenter;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v8

    int-to-float v8, v8

    const/high16 v9, 0x41e00000    # 28.0f

    iget v10, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v10, v9

    add-float/2addr v8, v10

    sub-float/2addr v1, v8

    .line 4871
    const/high16 v8, 0x40800000    # 4.0f

    iget v9, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v9, v8

    sub-float/2addr v1, v9

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_86

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v3

    sub-float/2addr p2, v1

    cmpg-float p1, p1, p2

    if-gez p1, :cond_86

    .line 4872
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->clearStack(Ldev/flexy/controlcenter/NotifCenter$Row;)V

    .line 4873
    return-void

    .line 4877
    :cond_86
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    invoke-static {p1, v5}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    .line 4878
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    iget-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->key:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    .line 4879
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->moving:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "stack:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackId:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4880
    if-eqz p1, :cond_b4

    aget p1, p1, v2

    goto :goto_b6

    :cond_b4
    iget p1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    :goto_b6
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr p1, v3

    const/4 v3, 0x3

    new-array v3, v3, [F

    aput p1, v3, v2

    const/4 p1, 0x0

    aput p1, v3, v6

    aput v7, v3, v4

    .line 4879
    invoke-interface {p2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4882
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->openStacks:Ljava/util/Set;

    iget-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackId:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 4883
    const-string p1, "rest"

    iget-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f5

    .line 4884
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->openStacks:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_dd
    :goto_dd
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_f5

    .line 4885
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    const-string v1, "priority4:"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_dd

    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_dd

    .line 4888
    :cond_f5
    iget-object p1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_fb
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_10f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->expanded:Ljava/util/Set;

    iget-object p2, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v0, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_fb

    .line 4889
    :cond_10f
    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 4890
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 4891
    return-void

    .line 4857
    :pswitch_115
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    invoke-static {p1, v5}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    .line 4858
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->badgeFade:Ljava/util/Map;

    iget-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object p2, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    int-to-long v7, v1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    new-array v1, v4, [J

    aput-wide v7, v1, v2

    aput-wide v9, v1, v6

    invoke-interface {p1, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4859
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->openStacks:Ljava/util/Set;

    iget-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->stackId:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4860
    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 4861
    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z

    .line 4862
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 4863
    return-void

    .line 4844
    :pswitch_148
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v1, v1, Ldev/flexy/controlcenter/NotifCenter$Item;->textH:F

    add-float/2addr v1, v7

    cmpl-float p2, p2, v1

    if-lez p2, :cond_1a2

    iget-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget p2, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v1, v1, Ldev/flexy/controlcenter/NotifCenter$Item;->textH:F

    add-float/2addr v1, v7

    cmpl-float p2, p2, v1

    if-lez p2, :cond_1a2

    iget-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object p2, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    .line 4845
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1a2

    .line 4846
    iget-object p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object p2, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    .line 4847
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/high16 v3, 0x41a00000    # 20.0f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    sub-float/2addr v1, v4

    .line 4848
    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    sub-float/2addr p1, v3

    const/high16 v3, 0x41200000    # 10.0f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    sub-float/2addr p1, v4

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr p1, v1

    int-to-float v1, p2

    mul-float/2addr p1, v1

    float-to-int p1, p1

    .line 4849
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    sub-int/2addr p2, v6

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Notification$Action;

    invoke-direct {p0, v1, p1}, Ldev/flexy/controlcenter/NotifCenter;->act(Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;)V

    .line 4850
    goto :goto_1a7

    .line 4851
    :cond_1a2
    iget-object p1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->open(Ldev/flexy/controlcenter/NotifCenter$Item;)V

    .line 4853
    :goto_1a7
    return-void

    .line 4841
    :pswitch_1a8
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    sub-float/2addr p1, v0

    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->mediaTap(FF)V

    .line 4842
    return-void

    .line 4831
    :pswitch_1af
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v0, 0x3e2e147b    # 0.17f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float/2addr p2, v1

    .line 4832
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v1, 0x423eae14    # 47.67f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v1

    sub-float/2addr v0, v4

    .line 4833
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

    if-ltz v1, :cond_1de

    .line 4834
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->clearAll()V

    goto :goto_1f1

    .line 4835
    :cond_1de
    cmpl-float v1, p1, p2

    if-ltz v1, :cond_1f1

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_1f1

    .line 4836
    add-float/2addr p2, v0

    div-float/2addr p2, v3

    cmpg-float p1, p1, p2

    if-gez p1, :cond_1ed

    goto :goto_1ee

    :cond_1ed
    move v2, v6

    :goto_1ee
    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/NotifCenter;->setTab(I)V

    .line 4838
    :cond_1f1
    :goto_1f1
    return-void

    :pswitch_data_1f2
    .packed-switch 0x1
        :pswitch_1af
        :pswitch_1a8
        :pswitch_148
        :pswitch_115
        :pswitch_2e
        :pswitch_32
    .end packed-switch
.end method

.method static tone(Ljava/lang/Object;F)V
    .registers 20

    .line 972
    move-object/from16 v0, p0

    const-string v1, ".."

    const/4 v2, 0x1

    :try_start_5
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/NotifCenter;

    .line 973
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

    .line 977
    :cond_21
    sget-boolean v3, Ldev/flexy/controlcenter/NotifCenter;->ccBlur:Z

    if-eqz v3, :cond_26

    return-void

    .line 978
    :cond_26
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->toneFields()V

    .line 979
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->toneFrom:[Ljava/lang/reflect/Field;

    array-length v3, v3

    new-array v4, v3, [F

    .line 980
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

    .line 981
    :cond_40
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->toneSnap:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v7}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v3

    .line 982
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    .line 983
    iget v7, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v6, v6, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-float v6, v6

    const v7, 0x43c48000    # 393.0f

    div-float/2addr v6, v7

    .line 984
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

    .line 985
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

    .line 987
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->ncShare()F

    move-result v14

    .line 988
    sub-float/2addr v7, v14

    add-float/2addr v7, v14

    const v10, 0x3a83126f    # 0.001f

    invoke-static {v10, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    div-float/2addr v14, v7

    .line 989
    move v7, v5

    :goto_98
    if-ge v7, v11, :cond_bd

    .line 990
    aget v10, v4, v7

    aget v16, v12, v7

    aget v17, v4, v7

    sub-float v16, v16, v17

    mul-float v16, v16, p1

    add-float v10, v10, v16

    .line 991
    sget-object v16, Ldev/flexy/controlcenter/NotifCenter;->toneTo:[Ljava/lang/reflect/Field;

    aget-object v11, v16, v7

    invoke-virtual {v11, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v11

    .line 992
    sget-object v16, Ldev/flexy/controlcenter/NotifCenter;->toneTo:[Ljava/lang/reflect/Field;

    aget-object v15, v16, v7

    sub-float/2addr v10, v11

    mul-float/2addr v10, v14

    add-float/2addr v11, v10

    invoke-virtual {v15, v0, v11}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 989
    add-int/lit8 v7, v7, 0x1

    const/4 v11, 0x7

    const/4 v15, 0x5

    goto :goto_98

    .line 994
    :cond_bd
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->toneLogged:Z

    if-nez v0, :cond_13f

    .line 995
    sput-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->toneLogged:Z

    .line 996
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "notification center: One UI\'s window blur is the backdrop (radius "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 997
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

    .line 996
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_13f
    .catchall {:try_start_5 .. :try_end_13f} :catchall_141

    .line 1004
    :cond_13f
    goto :goto_149

    .line 974
    :cond_140
    :goto_140
    return-void

    .line 1001
    :catchall_141
    move-exception v0

    .line 1002
    sput-boolean v2, Ldev/flexy/controlcenter/NotifCenter;->toneBroken:Z

    .line 1003
    const-string v1, "notification center: window blur, the screen capture instead"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1005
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

    .line 944
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->toneTo:[Ljava/lang/reflect/Field;

    if-eqz v0, :cond_5

    return-void

    .line 945
    :cond_5
    const-string v0, "dev.flexy.controlcenter.SystemBlur"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 946
    const-string v6, "MinY"

    const-string v7, "MaxY"

    const-string v1, "Radius"

    const-string v2, "Saturation"

    const-string v3, "Bias"

    const-string v4, "MinX"

    const-string v5, "MaxX"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    .line 947
    const/4 v2, 0x7

    new-array v3, v2, [Ljava/lang/reflect/Field;

    .line 948
    new-array v4, v2, [Ljava/lang/reflect/Field;

    .line 949
    const/4 v5, 0x0

    :goto_23
    const/4 v6, 0x1

    if-ge v5, v2, :cond_93

    .line 950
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

    .line 951
    invoke-virtual {v7, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 952
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/reflect/Field;

    aput-object v7, v3, v5

    .line 953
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

    .line 954
    aget-object v7, v4, v5

    invoke-virtual {v7, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 955
    aget-object v6, v3, v5

    if-eqz v6, :cond_72

    .line 949
    add-int/lit8 v5, v5, 0x1

    goto :goto_23

    .line 955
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

    .line 957
    :cond_93
    const-string v1, "snapF"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->toneSnap:Ljava/lang/reflect/Field;

    .line 958
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->toneSnap:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 959
    const-string v1, "applied"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->toneApplied:Ljava/lang/reflect/Field;

    .line 960
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->toneApplied:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 961
    sput-object v4, Ldev/flexy/controlcenter/NotifCenter;->toneFrom:[Ljava/lang/reflect/Field;

    .line 962
    sput-object v3, Ldev/flexy/controlcenter/NotifCenter;->toneTo:[Ljava/lang/reflect/Field;

    .line 963
    return-void
.end method

.method static trace(Ljava/lang/String;)V
    .registers 4

    .line 4240
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CCTRACE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 4241
    return-void
.end method

.method private static traceField(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 4225
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->TRACE_REFL:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Field;

    .line 4226
    if-nez v0, :cond_19

    .line 4227
    const-class v0, Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 4228
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 4229
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->TRACE_REFL:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4231
    :cond_19
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 4232
    instance-of p1, p0, Ljava/lang/Float;

    if-eqz p1, :cond_30

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v0, "%.3f"

    check-cast p0, Ljava/lang/Float;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, v0, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 4233
    :cond_30
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_34
    .catchall {:try_start_0 .. :try_end_34} :catchall_35

    return-object p0

    .line 4234
    :catchall_35
    move-exception p0

    .line 4235
    const-string p0, "?"

    return-object p0
.end method

.method private traceFrame(J)V
    .registers 11

    .line 4266
    sget-wide v0, Ldev/flexy/controlcenter/NotifCenter;->traceLast:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_a

    const/4 v0, 0x0

    goto :goto_13

    :cond_a
    sget-wide v0, Ldev/flexy/controlcenter/NotifCenter;->traceLast:J

    sub-long v0, p1, v0

    long-to-float v0, v0

    const v1, 0x49742400    # 1000000.0f

    div-float/2addr v0, v1

    .line 4267
    :goto_13
    sput-wide p1, Ldev/flexy/controlcenter/NotifCenter;->traceLast:J

    .line 4268
    nop

    .line 4270
    :try_start_16
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object p1
    :try_end_1a
    .catchall {:try_start_16 .. :try_end_1a} :catchall_1b

    .line 4273
    goto :goto_1d

    .line 4271
    :catchall_1b
    move-exception p1

    .line 4272
    const/4 p1, 0x0

    .line 4274
    :goto_1d
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 4275
    const-string v1, "f"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Ldev/flexy/controlcenter/NotifCenter;->traceN:I

    add-int/lit8 v3, v2, 0x1

    sput v3, Ldev/flexy/controlcenter/NotifCenter;->traceN:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " dt="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%.1f"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4276
    const/high16 v1, 0x41a00000    # 20.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_56

    const-string v0, " JANK"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4277
    :cond_56
    const-string v0, " nc="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v1, :cond_63

    const-string v1, "Y"

    goto :goto_65

    :cond_63
    const-string v1, "n"

    :goto_65
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " tx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->pageTx:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 4278
    const-string v2, " drag="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->pageDrag:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 4279
    const-string v2, " split="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 4280
    const-string v2, " gexp="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    sget v3, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%.2f"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 4281
    const-string v2, " gslide="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    sget v3, Ldev/flexy/controlcenter/ControlCenter;->slide:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 4282
    const-string v2, " gtrk="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v2, Ldev/flexy/controlcenter/ControlCenter;->tracking:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 4283
    if-nez p1, :cond_da

    .line 4284
    const-string p1, " cc=none"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_152

    .line 4286
    :cond_da
    const-string v0, " cc["

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4287
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->TRACE_FIELDS:[Ljava/lang/String;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_e3
    if-ge v3, v2, :cond_101

    aget-object v5, v0, v3

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0x3d

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {p1, v5}, Ldev/flexy/controlcenter/NotifCenter;->traceField(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0x20

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_e3

    .line 4288
    :cond_101
    const-string v0, "shown="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->isShown()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 4289
    const-string v2, " alpha="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getAlpha()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 4290
    const-string v2, " ty="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getTranslationY()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 4291
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getTranslationX()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0x5d

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 4293
    :goto_152
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CCTRACE "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 4294
    return-void
.end method

.method private unbanded(F)F
    .registers 6

    .line 4480
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->bandExtent()F

    move-result v0

    .line 4481
    const/4 v1, 0x0

    cmpg-float v2, p1, v1

    if-gez v2, :cond_b

    neg-float v3, p1

    goto :goto_17

    :cond_b
    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    cmpl-float v3, p1, v3

    if-lez v3, :cond_16

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    sub-float v3, p1, v3

    goto :goto_17

    :cond_16
    move v3, v1

    .line 4482
    :goto_17
    cmpg-float v1, v3, v1

    if-gtz v1, :cond_1c

    return p1

    .line 4483
    :cond_1c
    const p1, 0x3f7fbe77    # 0.999f

    mul-float/2addr p1, v0

    invoke-static {v3, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 4484
    div-float/2addr p1, v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float p1, v1, p1

    div-float p1, v1, p1

    sub-float/2addr p1, v1

    mul-float/2addr v0, p1

    const p1, 0x3f0ccccd    # 0.55f

    div-float/2addr v0, p1

    .line 4485
    if-gez v2, :cond_35

    neg-float p1, v0

    goto :goto_38

    :cond_35
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    add-float/2addr p1, v0

    :goto_38
    return p1
.end method

.method static update()V
    .registers 4

    .line 1188
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v0, :cond_b

    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->ncUpdate()Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 1190
    :cond_b
    :try_start_b
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 1191
    if-nez v0, :cond_16

    return-void

    .line 1196
    :cond_16
    sget-boolean v1, Ldev/flexy/controlcenter/NotifCenter;->enabled:Z

    if-eqz v1, :cond_38

    sget v1, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_24

    sget v1, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_38

    :cond_24
    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_38

    .line 1198
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->lockScreenUp()Z

    move-result v1

    if-nez v1, :cond_38

    .line 1199
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_38

    goto :goto_39

    :cond_38
    const/4 v2, 0x0

    .line 1200
    :goto_39
    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    invoke-direct {v0, v2, v1}, Ldev/flexy/controlcenter/NotifCenter;->show(ZF)V

    .line 1201
    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter;->follow()V
    :try_end_41
    .catchall {:try_start_b .. :try_end_41} :catchall_42

    .line 1204
    goto :goto_48

    .line 1202
    :catchall_42
    move-exception v0

    .line 1203
    const-string v1, "notification center: update"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1205
    :goto_48
    return-void
.end method

.method private static userOf(Landroid/service/notification/StatusBarNotification;)I
    .registers 1

    .line 4744
    :try_start_0
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getUserId()I

    move-result p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return p0

    .line 4745
    :catchall_5
    move-exception p0

    .line 4746
    const/4 p0, 0x0

    return p0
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

    .line 1383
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

    .line 1384
    :cond_17
    sget-object p1, Ldev/flexy/controlcenter/NotifCenter;->HIDE_CLASSES:[Ljava/lang/String;

    array-length v0, p1

    const/4 v1, 0x0

    move v3, v1

    :goto_1c
    if-ge v3, v0, :cond_2a

    aget-object v4, p1, v3

    .line 1385
    invoke-static {p0, v4}, Ldev/flexy/controlcenter/NotifCenter;->kind(Landroid/view/View;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_27

    return v2

    .line 1384
    :cond_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    .line 1387
    :cond_2a
    return v1
.end method

.method private watchControlCenter(J)V
    .registers 4

    .line 4322
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$16;

    invoke-direct {v0, p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter$16;-><init>(Ldev/flexy/controlcenter/NotifCenter;J)V

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 4347
    return-void
.end method

.method private wave(Landroid/graphics/Canvas;FFFJ)V
    .registers 16

    .line 3562
    const v0, 0x404ccccd    # 3.2f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    .line 3563
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    .line 3564
    const/high16 v3, 0x40a00000    # 5.0f

    mul-float/2addr v3, v1

    add-float/2addr v3, v0

    div-float/2addr v3, v2

    sub-float/2addr p2, v3

    .line 3565
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3566
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-direct {p0, p5, p6}, Ldev/flexy/controlcenter/NotifCenter;->waveColor(J)I

    move-result v4

    invoke-static {v4, p4}, Ldev/flexy/controlcenter/NotifCenter;->withAlpha(IF)I

    move-result p4

    invoke-virtual {v3, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 3568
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

    .line 3569
    const/4 p6, 0x0

    :goto_36
    sget-object v3, Ldev/flexy/controlcenter/NotifCenter;->WAVE:[F

    array-length v3, v3

    if-ge p6, v3, :cond_88

    .line 3570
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

    .line 3571
    sget-object v5, Ldev/flexy/controlcenter/NotifCenter;->WAVE:[F

    aget v5, v5, p6

    float-to-double v5, v5

    mul-double/2addr v5, v3

    double-to-float v3, v5

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 3572
    int-to-float v4, p6

    mul-float/2addr v4, v1

    add-float/2addr v4, p2

    .line 3573
    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    div-float/2addr v3, v2

    sub-float v6, p3, v3

    add-float v7, v4, v0

    add-float/2addr v3, p3

    invoke-virtual {v5, v4, v6, v7, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3574
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    div-float v4, v0, v2

    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3569
    add-int/lit8 p6, p6, 0x1

    goto :goto_36

    .line 3576
    :cond_88
    return-void
.end method

.method private waveColor(J)I
    .registers 10

    .line 3591
    invoke-static {}, Ldev/flexy/controlcenter/Media;->art()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 3592
    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_d

    const/4 v0, 0x0

    .line 3593
    :cond_d
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tintArt:Landroid/graphics/Bitmap;

    const/high16 v2, 0x43e10000    # 450.0f

    if-ne v0, v1, :cond_17

    iget-boolean v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tintSet:Z

    if-nez v1, :cond_45

    .line 3594
    :cond_17
    if-eqz v0, :cond_1e

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->artTint(Landroid/graphics/Bitmap;)I

    move-result v1

    goto :goto_21

    :cond_1e
    const v1, -0x25000c

    .line 3595
    :goto_21
    iget-boolean v3, p0, Ldev/flexy/controlcenter/NotifCenter;->tintSet:Z

    if-nez v3, :cond_28

    .line 3597
    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tintFrom:I

    goto :goto_3c

    .line 3599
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

    .line 3601
    :goto_3c
    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tintTo:I

    .line 3602
    iput-wide p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tintAt:J

    .line 3603
    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tintArt:Landroid/graphics/Bitmap;

    .line 3604
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tintSet:Z

    .line 3606
    :cond_45
    iget-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tintAt:J

    sub-long/2addr p1, v0

    long-to-float p1, p1

    div-float/2addr p1, v2

    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->smooth(F)F

    move-result p1

    .line 3607
    const/high16 p2, 0x3f800000    # 1.0f

    cmpg-float p2, p1, p2

    if-gez p2, :cond_57

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    .line 3608
    :cond_57
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->tintFrom:I

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tintTo:I

    invoke-static {p2, v0, p1}, Ldev/flexy/controlcenter/NotifCenter;->mix(IIF)I

    move-result p1

    return p1
.end method

.method private when(J)Ljava/lang/String;
    .registers 9

    .line 2533
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p1

    .line 2534
    const-wide/32 v2, 0xea60

    cmp-long v4, v0, v2

    if-gez v4, :cond_15

    const-string p1, "\u0441\u0435\u0439\u0447\u0430\u0441"

    const-string p2, "now"

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2535
    :cond_15
    const-wide/32 v4, 0x36ee80

    cmp-long v4, v0, v4

    if-gez v4, :cond_48

    .line 2536
    div-long/2addr v0, v2

    .line 2537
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

    .line 2539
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

    .line 3878
    const/16 v0, 0xff

    invoke-static {p0, v0, v0, v0}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result p0

    return p0
.end method

.method private static withAlpha(IF)I
    .registers 3

    .line 3882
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

    .line 1646
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->worker:Landroid/os/Handler;

    if-nez v0, :cond_1f

    .line 1647
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "notification center backdrop"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->workerThread:Landroid/os/HandlerThread;

    .line 1648
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->workerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 1649
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->workerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->worker:Landroid/os/Handler;

    .line 1651
    :cond_1f
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->worker:Landroid/os/Handler;

    return-object v0
.end method


# virtual methods
.method closeK()F
    .registers 3

    .line 511
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->closeLift:F

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->sheetH()F

    move-result v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->clamp(F)F

    move-result v0

    return v0
.end method

.method public computeScroll()V
    .registers 4

    .line 4452
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 4454
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->bandOver()I

    move-result v0

    int-to-float v0, v0

    .line 4455
    neg-float v1, v0

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    add-float/2addr v2, v0

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrY()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 4456
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    .line 4458
    :cond_25
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10

    .line 2578
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-nez v0, :cond_5

    return-void

    .line 2579
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 2580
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

    .line 2581
    :goto_1e
    iput-wide v0, p0, Ldev/flexy/controlcenter/NotifCenter;->lastFrame:J

    .line 2582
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

    .line 2583
    :goto_32
    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    add-float/2addr v4, v2

    const v2, 0x44898000    # 1100.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iput v4, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    .line 2584
    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    .line 2585
    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->screenW:I

    if-gtz v5, :cond_4c

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->locate()V

    goto :goto_4f

    .line 2586
    :cond_4c
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->place()V

    .line 2587
    :goto_4f
    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->screenY:I

    const/4 v6, 0x0

    if-eq v5, v4, :cond_56

    iput-boolean v6, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 2588
    :cond_56
    iget-boolean v4, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    if-eqz v4, :cond_5d

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->reload()V

    .line 2590
    :cond_5d
    iget-boolean v4, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    if-eqz v4, :cond_6b

    invoke-static {}, Ldev/flexy/controlcenter/Symbols;->text()Landroid/graphics/Typeface;

    move-result-object v4

    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter;->fontsTf:Landroid/graphics/Typeface;

    if-eq v4, v5, :cond_6b

    iput-boolean v6, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 2591
    :cond_6b
    iget-boolean v4, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    if-nez v4, :cond_72

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->layoutRows()V

    .line 2592
    :cond_72
    invoke-direct {p0, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->stepRows(J)Z

    move-result v4

    .line 2593
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->stepPress()Z

    move-result v5

    const/4 v7, 0x1

    if-eqz v5, :cond_7e

    move v4, v7

    .line 2594
    :cond_7e
    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    invoke-direct {p0, p1, v5, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->paint(Landroid/graphics/Canvas;FJ)V

    .line 2595
    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    cmpg-float p1, p1, v2

    if-gez p1, :cond_91

    iget p1, p0, Ldev/flexy/controlcenter/NotifCenter;->t:F

    cmpg-float p1, p1, v3

    if-gez p1, :cond_91

    move p1, v7

    goto :goto_92

    :cond_91
    move p1, v6

    .line 2596
    :goto_92
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_a0

    iget-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter;->bdAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x78

    cmp-long v0, v0, v2

    if-gez v0, :cond_a0

    move v6, v7

    .line 2597
    :cond_a0
    if-nez p1, :cond_c1

    if-nez v4, :cond_c1

    if-nez v6, :cond_c1

    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->badgeFade:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_af

    goto :goto_c1

    .line 2600
    :cond_af
    invoke-static {}, Ldev/flexy/controlcenter/Media;->has()Z

    move-result p1

    if-eqz p1, :cond_c7

    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result p1

    if-eqz p1, :cond_c7

    .line 2601
    const-wide/16 v0, 0x21

    invoke-virtual {p0, v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateDelayed(J)V

    goto :goto_c7

    .line 2598
    :cond_c1
    :goto_c1
    invoke-static {p0}, Ldev/flexy/controlcenter/HiFps;->on(Landroid/view/View;)V

    .line 2599
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    .line 2603
    :cond_c7
    :goto_c7
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 2569
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 2570
    const/4 p1, 0x0

    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 2571
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 2572
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 2573
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_19

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->locate()V

    .line 2574
    :cond_19
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 29

    .line 3919
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-boolean v2, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    const/4 v3, 0x0

    if-nez v2, :cond_a

    return v3

    .line 3920
    :cond_a
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    if-nez v2, :cond_14

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v2

    iput-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    .line 3921
    :cond_14
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v2, v1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 3922
    sget-boolean v2, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    const/4 v4, 0x1

    if-eqz v2, :cond_28

    .line 3924
    invoke-static/range {p0 .. p1}, Ldev/flexy/controlcenter/NcLayout;->touch(Landroid/view/View;Landroid/view/MotionEvent;)V

    .line 3925
    invoke-static/range {p0 .. p1}, Ldev/flexy/controlcenter/NcFollow;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v2

    if-eqz v2, :cond_28

    return v4

    .line 3927
    :cond_28
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    .line 3928
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    .line 3929
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v6

    const/4 v7, 0x6

    const/4 v8, 0x2

    const/4 v9, 0x5

    const/high16 v10, 0x3f800000    # 1.0f

    const/16 v11, 0x8

    const/4 v13, 0x4

    const/4 v14, 0x0

    packed-switch v6, :pswitch_data_5ac

    .line 4192
    return v4

    .line 4180
    :pswitch_41
    invoke-direct {v0, v3}, Ldev/flexy/controlcenter/NotifCenter;->endBar(Z)V

    .line 4181
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v2, v9, :cond_4b

    invoke-direct {v0, v1, v14, v4}, Ldev/flexy/controlcenter/NotifCenter;->endPage(Landroid/view/MotionEvent;FZ)V

    .line 4182
    :cond_4b
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v1, v8, :cond_59

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    if-eqz v1, :cond_59

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    invoke-direct {v0, v1, v14, v3}, Ldev/flexy/controlcenter/NotifCenter;->settle(Ljava/lang/String;FZ)V

    goto :goto_72

    .line 4183
    :cond_59
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->swipeBase:F

    cmpl-float v1, v1, v14

    if-eqz v1, :cond_72

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    if-eqz v1, :cond_72

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    if-eqz v1, :cond_72

    .line 4184
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-direct {v0, v1, v14, v3}, Ldev/flexy/controlcenter/NotifCenter;->settle(Ljava/lang/String;FZ)V

    .line 4186
    :cond_72
    :goto_72
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v1, v13, :cond_7b

    sget v1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->slideTab(I)V

    .line 4187
    :cond_7b
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v1, v4, :cond_82

    invoke-direct {v0, v14}, Ldev/flexy/controlcenter/NotifCenter;->bandBack(F)Z

    .line 4188
    :cond_82
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v1, v11, :cond_89

    invoke-direct {v0, v14, v14, v3}, Ldev/flexy/controlcenter/NotifCenter;->closeTo(FFZ)V

    .line 4189
    :cond_89
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 4190
    return v4

    .line 3993
    :pswitch_8d
    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/HiFps;->on(Landroid/view/View;)V

    .line 3994
    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    sub-float v6, v2, v6

    .line 3995
    iget v15, v0, Ldev/flexy/controlcenter/NotifCenter;->downY:F

    sub-float v15, v5, v15

    .line 3996
    iput v2, v0, Ldev/flexy/controlcenter/NotifCenter;->pressFx:F

    .line 3997
    iput v5, v0, Ldev/flexy/controlcenter/NotifCenter;->pressFy:F

    .line 3998
    iget-boolean v8, v0, Ldev/flexy/controlcenter/NotifCenter;->pageBusy:Z

    if-eqz v8, :cond_a1

    return v4

    .line 3999
    :cond_a1
    iget v8, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    const/4 v12, 0x7

    if-ne v8, v12, :cond_a7

    return v4

    .line 4000
    :cond_a7
    iget v8, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v8, v9, :cond_af

    .line 4001
    invoke-direct/range {p0 .. p1}, Ldev/flexy/controlcenter/NotifCenter;->movePage(Landroid/view/MotionEvent;)V

    .line 4002
    return v4

    .line 4005
    :cond_af
    iget-boolean v8, v0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-eqz v8, :cond_b4

    return v4

    .line 4006
    :cond_b4
    iget v8, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v8, v7, :cond_bc

    .line 4007
    invoke-direct {v0, v2}, Ldev/flexy/controlcenter/NotifCenter;->moveBar(F)V

    .line 4008
    return v4

    .line 4010
    :cond_bc
    iget-boolean v7, v0, Ldev/flexy/controlcenter/NotifCenter;->homeDown:Z

    if-eqz v7, :cond_e5

    iget v7, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v7, :cond_e5

    iget v7, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    neg-float v7, v7

    cmpg-float v7, v15, v7

    if-gez v7, :cond_e5

    neg-float v7, v15

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpl-float v7, v7, v8

    if-ltz v7, :cond_e5

    .line 4012
    iput v11, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 4013
    iget-object v7, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    if-eqz v7, :cond_df

    iget-object v7, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    invoke-virtual {v0, v7}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 4014
    :cond_df
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->releaseSkip()V

    .line 4015
    invoke-direct {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    .line 4017
    :cond_e5
    iget v7, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v7, v11, :cond_103

    .line 4019
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->closeBase:F

    sub-float/2addr v1, v15

    .line 4020
    cmpl-float v2, v1, v14

    if-ltz v2, :cond_f1

    goto :goto_fc

    :cond_f1
    neg-float v1, v1

    const/high16 v2, 0x42200000    # 40.0f

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    invoke-static {v1, v3}, Ldev/flexy/controlcenter/NotifCenter;->rubberBand(FF)F

    move-result v1

    neg-float v1, v1

    :goto_fc
    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->setCloseLift(F)V

    .line 4021
    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/HiFps;->on(Landroid/view/View;)V

    .line 4022
    return v4

    .line 4024
    :cond_103
    iget-boolean v7, v0, Ldev/flexy/controlcenter/NotifCenter;->barDown:Z

    if-eqz v7, :cond_12d

    iget v7, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v7, :cond_12d

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v7

    iget v8, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v7, v7, v8

    if-lez v7, :cond_12d

    .line 4025
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v7

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpl-float v7, v7, v8

    if-lez v7, :cond_12d

    .line 4026
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->beginBar()Z

    move-result v7

    if-eqz v7, :cond_12b

    .line 4027
    invoke-direct {v0, v2}, Ldev/flexy/controlcenter/NotifCenter;->moveBar(F)V

    .line 4028
    return v4

    .line 4030
    :cond_12b
    iput-boolean v3, v0, Ldev/flexy/controlcenter/NotifCenter;->barDown:Z

    .line 4032
    :cond_12d
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->skipDown:I

    if-eqz v2, :cond_148

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v7, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v2, v2, v7

    if-gtz v2, :cond_145

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v7, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v2, v2, v7

    if-lez v2, :cond_148

    .line 4033
    :cond_145
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->releaseSkip()V

    .line 4035
    :cond_148
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v2, :cond_19c

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    if-eqz v2, :cond_19c

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-ne v2, v4, :cond_19c

    .line 4036
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v7, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v2, v2, v7

    if-lez v2, :cond_19c

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v7

    cmpl-float v2, v2, v7

    if-lez v2, :cond_19c

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    iget v7, v0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const v8, 0x3e2e147b    # 0.17f

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v8

    add-float/2addr v7, v3

    cmpl-float v2, v2, v7

    if-ltz v2, :cond_19c

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->right:F

    const v7, 0x423eae14    # 47.67f

    iget v8, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v8, v7

    sub-float/2addr v3, v8

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_19c

    .line 4039
    iput v13, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 4040
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_195

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    .line 4041
    :cond_195
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    iput v2, v0, Ldev/flexy/controlcenter/NotifCenter;->tabFrom:F

    .line 4042
    invoke-direct {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    .line 4044
    :cond_19c
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    if-eqz v2, :cond_1b9

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v2, v2, v3

    if-gtz v2, :cond_1b4

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1b9

    .line 4045
    :cond_1b4
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 4047
    :cond_1b9
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v2, v13, :cond_1e1

    .line 4048
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->tabFrom:F

    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->segSpan()F

    move-result v2

    div-float/2addr v6, v2

    add-float/2addr v1, v6

    .line 4050
    cmpg-float v2, v1, v14

    const v3, 0x3e19999a    # 0.15f

    if-gez v2, :cond_1d1

    invoke-static {v1, v3}, Ldev/flexy/controlcenter/NotifCenter;->rubberBand(FF)F

    move-result v1

    goto :goto_1db

    .line 4051
    :cond_1d1
    cmpl-float v2, v1, v10

    if-lez v2, :cond_1db

    sub-float/2addr v1, v10

    invoke-static {v1, v3}, Ldev/flexy/controlcenter/NotifCenter;->rubberBand(FF)F

    move-result v1

    add-float/2addr v1, v10

    :cond_1db
    :goto_1db
    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 4052
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 4053
    return v4

    .line 4055
    :cond_1e1
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v2, :cond_216

    sget-boolean v2, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v2, :cond_216

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_216

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_216

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    if-eqz v2, :cond_210

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v3, 0x3

    if-eq v2, v3, :cond_216

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-eq v2, v13, :cond_216

    .line 4058
    :cond_210
    iput v12, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 4059
    invoke-static/range {p0 .. p1}, Ldev/flexy/controlcenter/NcFollow;->start(Landroid/view/View;Landroid/view/MotionEvent;)V

    .line 4060
    return v4

    .line 4062
    :cond_216
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v2, :cond_30f

    .line 4063
    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->canJump()Z

    move-result v2

    if-eqz v2, :cond_22e

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downY:F

    const/high16 v3, 0x42ee0000    # 119.0f

    invoke-direct {v0, v3}, Ldev/flexy/controlcenter/NotifCenter;->sy(F)F

    move-result v3

    cmpg-float v2, v2, v3

    if-gez v2, :cond_22e

    move v2, v4

    goto :goto_22f

    :cond_22e
    const/4 v2, 0x0

    .line 4064
    :goto_22f
    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->sign()F

    move-result v3

    mul-float/2addr v3, v6

    cmpg-float v3, v3, v14

    if-gez v3, :cond_23a

    move v3, v4

    goto :goto_23b

    :cond_23a
    const/4 v3, 0x0

    .line 4065
    :goto_23b
    if-eqz v2, :cond_264

    if-eqz v3, :cond_264

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_264

    .line 4066
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v7, 0x3f99999a    # 1.2f

    mul-float/2addr v3, v7

    cmpl-float v2, v2, v3

    if-lez v2, :cond_264

    .line 4069
    iput v9, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 4070
    invoke-direct {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    .line 4071
    invoke-direct/range {p0 .. p1}, Ldev/flexy/controlcenter/NotifCenter;->beginPage(Landroid/view/MotionEvent;)V

    const/4 v1, 0x3

    goto/16 :goto_305

    .line 4072
    :cond_264
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_29c

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_29c

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    if-eqz v1, :cond_29c

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v1, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_28b

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v1, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-ne v1, v13, :cond_29c

    .line 4075
    :cond_28b
    const/4 v1, 0x2

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 4076
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    .line 4077
    invoke-direct {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    const/4 v1, 0x3

    goto/16 :goto_305

    .line 4078
    :cond_29c
    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2f6

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_2f6

    .line 4084
    cmpg-float v1, v15, v14

    if-gez v1, :cond_2d2

    iget-boolean v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downEmpty:Z

    if-eqz v2, :cond_2d2

    .line 4087
    iput v11, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 4088
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    if-eqz v1, :cond_2c5

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 4089
    :cond_2c5
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->releaseSkip()V

    .line 4090
    invoke-direct {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    .line 4091
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->closeBase:F

    sub-float/2addr v1, v15

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->setCloseLift(F)V

    .line 4092
    return v4

    .line 4094
    :cond_2d2
    if-ltz v1, :cond_2dd

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    cmpl-float v1, v1, v14

    if-lez v1, :cond_2db

    goto :goto_2dd

    :cond_2db
    const/4 v3, 0x0

    goto :goto_2de

    :cond_2dd
    :goto_2dd
    move v3, v4

    .line 4095
    :goto_2de
    if-eqz v3, :cond_2e2

    move v1, v4

    goto :goto_2e3

    :cond_2e2
    const/4 v1, 0x3

    :goto_2e3
    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 4096
    if-eqz v3, :cond_2ea

    invoke-direct {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    .line 4097
    :cond_2ea
    iput v5, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    .line 4098
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->unbanded(F)F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragScroll:F

    .line 4099
    const/4 v1, 0x3

    goto :goto_305

    :cond_2f6
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_304

    .line 4101
    const/4 v1, 0x3

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    goto :goto_305

    .line 4099
    :cond_304
    const/4 v1, 0x3

    .line 4103
    :goto_305
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v2, v1, :cond_30f

    .line 4104
    iput-boolean v4, v0, Ldev/flexy/controlcenter/NotifCenter;->passOn:Z

    .line 4105
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 4106
    return v4

    .line 4109
    :cond_30f
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v1, v4, :cond_32a

    .line 4111
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragScroll:F

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    sub-float v2, v5, v2

    sub-float/2addr v1, v2

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragScroll:F

    .line 4112
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragScroll:F

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->banded(F)F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 4113
    iput v5, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    .line 4114
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    goto :goto_35f

    .line 4115
    :cond_32a
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_35f

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    if-eqz v1, :cond_35f

    .line 4116
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 4119
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->swipeBase:F

    add-float/2addr v2, v6

    .line 4120
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    iget-object v5, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    iget-boolean v1, v1, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v1, :cond_343

    goto :goto_355

    .line 4121
    :cond_343
    sget-boolean v1, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v1, :cond_34c

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr v2, v1

    goto :goto_355

    :cond_34c
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/NotifCenter;->rubberBand(FF)F

    move-result v2

    .line 4120
    :goto_355
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v3, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4122
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 4124
    :cond_35f
    :goto_35f
    return v4

    .line 4127
    :pswitch_360
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    const/16 v6, 0x3e8

    if-ne v3, v11, :cond_3ad

    .line 4128
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v1, v6}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 4129
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v1

    .line 4132
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->closeLift:F

    const v3, 0x3dcac083    # 0.099f

    mul-float/2addr v3, v1

    sub-float/2addr v2, v3

    .line 4133
    const/high16 v3, 0x42b00000    # 88.0f

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v3

    cmpl-float v2, v2, v5

    if-gez v2, :cond_3a2

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->flingMin:F

    const/high16 v3, 0x43fa0000    # 500.0f

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v3

    .line 4134
    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    neg-float v2, v2

    cmpg-float v2, v1, v2

    if-gez v2, :cond_39d

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->closeLift:F

    const/high16 v3, 0x41000000    # 8.0f

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v3

    cmpl-float v2, v2, v5

    if-lez v2, :cond_39d

    goto :goto_3a2

    .line 4137
    :cond_39d
    const/4 v2, 0x0

    invoke-direct {v0, v14, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->closeTo(FFZ)V

    goto :goto_3a9

    .line 4135
    :cond_3a2
    :goto_3a2
    invoke-static {v14, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->homeCommit(F)V

    .line 4139
    :goto_3a9
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 4140
    return v4

    .line 4142
    :cond_3ad
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v3, v7, :cond_3b8

    .line 4143
    invoke-direct {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->endBar(Z)V

    .line 4144
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 4145
    return v4

    .line 4147
    :cond_3b8
    iget-boolean v3, v0, Ldev/flexy/controlcenter/NotifCenter;->seeking:Z

    if-eqz v3, :cond_3c3

    .line 4148
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->stopSeek()V

    .line 4149
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 4150
    return v4

    .line 4152
    :cond_3c3
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v3, v6}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 4153
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v3}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v3

    .line 4154
    iget-object v6, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v6}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v6

    .line 4155
    iget v7, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v7, v9, :cond_3de

    .line 4156
    const/4 v2, 0x0

    invoke-direct {v0, v1, v3, v2}, Ldev/flexy/controlcenter/NotifCenter;->endPage(Landroid/view/MotionEvent;FZ)V

    goto/16 :goto_49b

    .line 4157
    :cond_3de
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v1, v4, :cond_3ea

    invoke-direct {v0, v6}, Ldev/flexy/controlcenter/NotifCenter;->bandBack(F)Z

    move-result v1

    if-eqz v1, :cond_3ea

    goto/16 :goto_49b

    .line 4159
    :cond_3ea
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v1, v4, :cond_425

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v7, v0, Ldev/flexy/controlcenter/NotifCenter;->flingMin:F

    cmpl-float v1, v1, v7

    if-lez v1, :cond_425

    .line 4160
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v18

    neg-float v2, v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v20

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    .line 4161
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v24

    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->bandOver()I

    move-result v26

    .line 4160
    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v25, 0x0

    move-object/from16 v16, v1

    invoke-virtual/range {v16 .. v26}, Landroid/widget/OverScroller;->fling(IIIIIIIIII)V

    .line 4162
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    goto/16 :goto_49b

    .line 4163
    :cond_425
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    const/4 v6, 0x2

    if-ne v1, v6, :cond_439

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    if-eqz v1, :cond_439

    .line 4164
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    sub-float/2addr v2, v5

    invoke-direct {v0, v1, v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->release(Ldev/flexy/controlcenter/NotifCenter$Item;FF)V

    goto :goto_49b

    .line 4165
    :cond_439
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v1, v13, :cond_46d

    .line 4166
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x43960000    # 300.0f

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v2

    cmpl-float v1, v1, v5

    if-lez v1, :cond_452

    cmpl-float v1, v3, v14

    if-lez v1, :cond_450

    move v1, v4

    goto :goto_460

    :cond_450
    const/4 v1, 0x0

    goto :goto_460

    .line 4167
    :cond_452
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    invoke-static {v10, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v14, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 4168
    :goto_460
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->segSpan()F

    move-result v2

    invoke-static {v10, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v3, v2

    invoke-direct {v0, v1, v3}, Ldev/flexy/controlcenter/NotifCenter;->slideTab(IF)V

    .line 4169
    goto :goto_49b

    :cond_46d
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v1, :cond_48c

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->swipeBase:F

    cmpl-float v1, v1, v14

    if-eqz v1, :cond_48c

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    if-eqz v1, :cond_48c

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    if-eqz v1, :cond_48c

    .line 4172
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v14, v2}, Ldev/flexy/controlcenter/NotifCenter;->settle(Ljava/lang/String;FZ)V

    goto :goto_49b

    .line 4173
    :cond_48c
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v1, :cond_49b

    iget-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->longFired:Z

    if-nez v1, :cond_49b

    iget-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downCaught:Z

    if-nez v1, :cond_49b

    .line 4174
    invoke-direct {v0, v2, v5}, Ldev/flexy/controlcenter/NotifCenter;->tap(FF)V

    .line 4176
    :cond_49b
    :goto_49b
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 4177
    return v4

    .line 3931
    :pswitch_49f
    iget-boolean v3, v0, Ldev/flexy/controlcenter/NotifCenter;->pageBusy:Z

    if-eqz v3, :cond_4a4

    return v4

    .line 3932
    :cond_4a4
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v3}, Landroid/widget/OverScroller;->isFinished()Z

    move-result v3

    if-eqz v3, :cond_4bb

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->bandAnim:Landroid/animation/ValueAnimator;

    if-eqz v3, :cond_4b9

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->bandAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v3

    if-eqz v3, :cond_4b9

    goto :goto_4bb

    :cond_4b9
    const/4 v3, 0x0

    goto :goto_4bc

    :cond_4bb
    :goto_4bb
    move v3, v4

    :goto_4bc
    iput-boolean v3, v0, Ldev/flexy/controlcenter/NotifCenter;->downCaught:Z

    .line 3933
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v3, v4}, Landroid/widget/OverScroller;->forceFinished(Z)V

    .line 3934
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->bandAnim:Landroid/animation/ValueAnimator;

    if-eqz v3, :cond_4cc

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->bandAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->cancel()V

    .line 3935
    :cond_4cc
    iput v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    .line 3936
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRawX:F

    .line 3937
    iput v5, v0, Ldev/flexy/controlcenter/NotifCenter;->downY:F

    .line 3938
    iput v5, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    .line 3939
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 3940
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    add-float/2addr v3, v5

    invoke-direct {v0, v3}, Ldev/flexy/controlcenter/NotifCenter;->rowAt(F)Ldev/flexy/controlcenter/NotifCenter$Row;

    move-result-object v3

    iput-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 3941
    const/4 v3, 0x0

    iput-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    .line 3942
    iput-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->longFired:Z

    .line 3943
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    if-nez v1, :cond_4f4

    .line 3944
    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$14;

    invoke-direct {v1, v0}, Ldev/flexy/controlcenter/NotifCenter$14;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    .line 3957
    :cond_4f4
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 3958
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    if-eqz v1, :cond_50e

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v1, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v3, 0x3

    if-ne v1, v3, :cond_50e

    .line 3959
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v3

    int-to-long v6, v3

    invoke-virtual {v0, v1, v6, v7}, Ldev/flexy/controlcenter/NotifCenter;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3961
    :cond_50e
    iput v14, v0, Ldev/flexy/controlcenter/NotifCenter;->swipeBase:F

    .line 3962
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    if-eqz v1, :cond_552

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    if-eqz v1, :cond_552

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v1, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v3, 0x3

    if-eq v1, v3, :cond_527

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v1, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-ne v1, v13, :cond_552

    .line 3965
    :cond_527
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->settling:Ljava/util/Map;

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v3, v3, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v3, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/animation/ValueAnimator;

    .line 3966
    if-eqz v1, :cond_552

    .line 3967
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 3968
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v3, v3, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v3, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    .line 3969
    if-eqz v1, :cond_54f

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    goto :goto_550

    :cond_54f
    move v1, v14

    :goto_550
    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->swipeBase:F

    .line 3972
    :cond_552
    invoke-direct {v0, v2, v5}, Ldev/flexy/controlcenter/NotifCenter;->startPress(FF)V

    .line 3973
    invoke-direct {v0, v2, v5}, Ldev/flexy/controlcenter/NotifCenter;->pressSkip(FF)V

    .line 3974
    invoke-direct {v0, v2, v5}, Ldev/flexy/controlcenter/NotifCenter;->barAt(FF)Z

    move-result v1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->barDown:Z

    .line 3975
    invoke-direct {v0, v5}, Ldev/flexy/controlcenter/NotifCenter;->homeAt(F)Z

    move-result v1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->homeDown:Z

    .line 3976
    invoke-direct {v0, v5}, Ldev/flexy/controlcenter/NotifCenter;->emptyAt(F)Z

    move-result v1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downEmpty:Z

    .line 3977
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->homeAnim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_573

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->homeAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 3979
    :cond_573
    iput v14, v0, Ldev/flexy/controlcenter/NotifCenter;->closeBase:F

    .line 3980
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->closeAnim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_5a1

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->closeAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_5a1

    iget-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->closeOut:Z

    if-nez v1, :cond_5a1

    .line 3981
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->closeAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 3982
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->closeLift:F

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->closeBase:F

    .line 3983
    iput-boolean v4, v0, Ldev/flexy/controlcenter/NotifCenter;->homeDown:Z

    .line 3985
    iput v11, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 3986
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    if-eqz v1, :cond_59b

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->longPress:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 3987
    :cond_59b
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->releaseSkip()V

    .line 3988
    invoke-direct {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    .line 3990
    :cond_5a1
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    cmpl-float v1, v1, v14

    if-lez v1, :cond_5aa

    invoke-direct {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    .line 3991
    :cond_5aa
    return v4

    nop

    :pswitch_data_5ac
    .packed-switch 0x0
        :pswitch_49f
        :pswitch_360
        :pswitch_8d
        :pswitch_41
    .end packed-switch
.end method
