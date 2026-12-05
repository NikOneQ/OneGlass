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
.field private static final CHANGED:Ljava/lang/Runnable;

.field static final COLUMN:Ljava/lang/String; = "notif_center"

.field private static final EASE:Landroid/view/animation/PathInterpolator;

.field private static final G_CALL:I = 0x1

.field private static final G_LIVE:I = 0x0

.field private static final G_REST:I = 0x4

.field private static final G_TALK:I = 0x3

.field private static final G_TIME:I = 0x2

.field private static final LISTENER:Ljava/lang/String; = "com.android.systemui.statusbar.NotificationListener"

.field private static final MAIN:Landroid/os/Handler;

.field private static final M_IGNORE:I = 0x3

.field private static final M_NONE:I = 0x0

.field private static final M_SCROLL:I = 0x1

.field private static final M_SWIPE:I = 0x2

.field private static final NOTHING:Landroid/graphics/Rect;

.field private static final R_CARD:I = 0x3

.field private static final R_EMPTY:I = 0x5

.field private static final R_HEADER:I = 0x0

.field private static final R_MEDIA:I = 0x2

.field private static final R_SEG:I = 0x1

.field private static final R_STACK:I = 0x4

.field private static final SETTINGS:Landroid/net/Uri;

.field private static final SHADE_STATE:I = 0x1

.field private static final VALUES:Landroid/net/Uri;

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


# instance fields
.field private final big:Landroid/text/TextPaint;

.field private final bmp:Landroid/graphics/Paint;

.field private final body:Landroid/text/TextPaint;

.field private final clip:Landroid/graphics/Path;

.field private contentTop:F

.field private cw:F

.field private downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

.field private downX:F

.field private downY:F

.field private dragKey:Ljava/lang/String;

.field private final fill:Landroid/graphics/Paint;

.field private final flingMin:F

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

.field private laidOut:Z

.field private lastY:F

.field private left:F

.field private maxScroll:F

.field private mode:I

.field private final path:Landroid/graphics/Path;

.field private progress:F

.field private final rect:Landroid/graphics/RectF;

.field private final rim:Landroid/graphics/Paint;

.field private rimFor:F

.field private rimH:F

.field private final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/NotifCenter$Row;",
            ">;"
        }
    .end annotation
.end field

.field private scrollY:F

.field private final scroller:Landroid/widget/OverScroller;

.field private final shadow:Landroid/graphics/Paint;

.field private shadowFor:F

.field private final sheen:Landroid/graphics/Paint;

.field private shown:Z

.field private final slop:F

.field private final small:Landroid/text/TextPaint;

.field private stackOpen:Z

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

.field private tabAnim:Landroid/animation/ValueAnimator;

.field private tabPos:F

.field private final tick:Ljava/lang/Runnable;

.field private final title:Landroid/text/TextPaint;

.field private u:F

.field private velocity:Landroid/view/VelocityTracker;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 76
    const-string v0, "content://dev.flexy.controlcenter.settings"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->SETTINGS:Landroid/net/Uri;

    .line 77
    nop

    .line 78
    const-string v0, "content://dev.flexy.controlcenter.settings/haptic"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->VALUES:Landroid/net/Uri;

    .line 80
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    .line 81
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->NOTHING:Landroid/graphics/Rect;

    .line 82
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e4ccccd    # 0.2f

    invoke-direct {v0, v3, v1, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->EASE:Landroid/view/animation/PathInterpolator;

    .line 100
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    .line 101
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->host:Ljava/lang/ref/WeakReference;

    .line 102
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    .line 103
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->header:Ljava/lang/ref/WeakReference;

    .line 104
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->enabled:Z

    .line 109
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$1;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$1;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->CHANGED:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 206
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 149
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    .line 150
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    .line 151
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    .line 152
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    .line 153
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    .line 155
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    .line 163
    const/high16 v1, 0x40300000    # 2.75f

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    .line 180
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    .line 181
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->sheen:Landroid/graphics/Paint;

    .line 182
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->rim:Landroid/graphics/Paint;

    .line 183
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->shadow:Landroid/graphics/Paint;

    .line 184
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    .line 185
    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    .line 186
    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    .line 187
    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    .line 188
    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    .line 189
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    .line 190
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    .line 191
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    .line 192
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->shadowFor:F

    .line 193
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->rimFor:F

    .line 194
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->rimH:F

    .line 196
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$2;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/NotifCenter$2;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    .line 207
    new-instance v0, Landroid/widget/OverScroller;

    invoke-direct {v0, p1}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    .line 208
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 209
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    .line 210
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->flingMin:F

    .line 211
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setVisibility(I)V

    .line 212
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setWillNotDraw(Z)V

    .line 213
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setImportantForAccessibility(I)V

    .line 214
    sget p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    int-to-float p1, p1

    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 215
    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 74
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$100(Ldev/flexy/controlcenter/NotifCenter;)Z
    .registers 1

    .line 74
    iget-boolean p0, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    return p0
.end method

.method static synthetic access$1000(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Set;
    .registers 1

    .line 74
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$1102(Ldev/flexy/controlcenter/NotifCenter;Z)Z
    .registers 2

    .line 74
    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    return p1
.end method

.method static synthetic access$1200(Ljava/lang/String;)V
    .registers 1

    .line 74
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1302(Ldev/flexy/controlcenter/NotifCenter;F)F
    .registers 2

    .line 74
    iput p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    return p1
.end method

.method static synthetic access$200(Ldev/flexy/controlcenter/NotifCenter;)V
    .registers 1

    .line 74
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->reload()V

    return-void
.end method

.method static synthetic access$302(Ldev/flexy/controlcenter/NotifCenter;Z)Z
    .registers 2

    .line 74
    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    return p1
.end method

.method static synthetic access$400()Landroid/os/Handler;
    .registers 1

    .line 74
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$502(Landroid/service/notification/NotificationListenerService;)Landroid/service/notification/NotificationListenerService;
    .registers 1

    .line 74
    sput-object p0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    return-object p0
.end method

.method static synthetic access$600()V
    .registers 0

    .line 74
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->changed()V

    return-void
.end method

.method static synthetic access$700()V
    .registers 0

    .line 74
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->guard()V

    return-void
.end method

.method static synthetic access$800(Landroid/content/Context;)V
    .registers 1

    .line 74
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->readSetting(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$900(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;
    .registers 1

    .line 74
    iget-object p0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    return-object p0
.end method

.method private add(IFFLdev/flexy/controlcenter/NotifCenter$Item;)F
    .registers 6

    .line 664
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$Row;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$Row;-><init>()V

    .line 665
    iput p1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    .line 666
    iput p2, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 667
    iput p3, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    .line 668
    iput-object p4, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 669
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 670
    add-float/2addr p2, p3

    return p2
.end method

.method private static argb(FIII)I
    .registers 5

    .line 1030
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

    .line 1031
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

    .line 256
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 257
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eq v1, v2, :cond_24

    .line 258
    :cond_14
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;-><init>(Landroid/content/Context;)V

    .line 259
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    .line 261
    :cond_24
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eq v1, p0, :cond_53

    .line 262
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3b

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 263
    :cond_3b
    new-instance v1, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 264
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->constrain(Landroid/view/View;)V

    .line 265
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$4;

    invoke-direct {v1}, Ldev/flexy/controlcenter/NotifCenter$4;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 274
    :cond_53
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->host:Ljava/lang/ref/WeakReference;

    .line 275
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->observe(Landroid/content/Context;)V

    .line 276
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->update()V
    :try_end_64
    .catchall {:try_start_0 .. :try_end_64} :catchall_65

    .line 279
    goto :goto_6b

    .line 277
    :catchall_65
    move-exception p0

    .line 278
    const-string v0, "notification center: attach"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 280
    :goto_6b
    return-void
.end method

.method private static blend(IIF)I
    .registers 8

    .line 1043
    nop

    .line 1044
    const/4 v0, 0x0

    move v1, v0

    :goto_3
    const/16 v2, 0x10

    if-gt v0, v2, :cond_1d

    .line 1045
    ushr-int v2, p0, v0

    and-int/lit16 v2, v2, 0xff

    .line 1046
    ushr-int v3, p1, v0

    and-int/lit16 v3, v3, 0xff

    .line 1047
    int-to-float v4, v2

    sub-int/2addr v3, v2

    int-to-float v2, v3

    mul-float/2addr v2, p2

    add-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/2addr v2, v0

    or-int/2addr v1, v2

    .line 1044
    add-int/lit8 v0, v0, 0x8

    goto :goto_3

    .line 1049
    :cond_1d
    const/high16 p0, -0x1000000

    or-int/2addr p0, v1

    return p0
.end method

.method private static cancel(Ljava/lang/String;)V
    .registers 2

    .line 1191
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    .line 1192
    if-nez v0, :cond_5

    return-void

    .line 1194
    :cond_5
    :try_start_5
    invoke-virtual {v0, p0}, Landroid/service/notification/NotificationListenerService;->cancelNotification(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 1197
    goto :goto_f

    .line 1195
    :catchall_9
    move-exception p0

    .line 1196
    const-string v0, "notification center: dismiss"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1198
    :goto_f
    return-void
.end method

.method private static changed()V
    .registers 4

    .line 249
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->CHANGED:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 250
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->CHANGED:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 251
    return-void
.end method

.method private clearAll()V
    .registers 7

    .line 1265
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    .line 1266
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1267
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

    .line 1268
    iget-boolean v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v4, :cond_33

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v5, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_33

    .line 1269
    iget-object v4, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1270
    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v3, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1272
    :cond_33
    goto :goto_d

    .line 1273
    :cond_34
    const/4 v2, 0x0

    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1274
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 1275
    if-eqz v0, :cond_56

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_43

    goto :goto_56

    .line 1277
    :cond_43
    :try_start_43
    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/service/notification/NotificationListenerService;->cancelNotifications([Ljava/lang/String;)V
    :try_end_4e
    .catchall {:try_start_43 .. :try_end_4e} :catchall_4f

    .line 1280
    goto :goto_55

    .line 1278
    :catchall_4f
    move-exception v0

    .line 1279
    const-string v1, "notification center: clear all"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1281
    :goto_55
    return-void

    .line 1275
    :cond_56
    :goto_56
    return-void
.end method

.method private static clipped(Landroid/view/View;Z)V
    .registers 3

    .line 368
    if-nez p0, :cond_3

    return-void

    .line 369
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 370
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    .line 371
    :goto_12
    if-eqz p1, :cond_1c

    if-nez v0, :cond_1c

    .line 372
    sget-object p1, Ldev/flexy/controlcenter/NotifCenter;->NOTHING:Landroid/graphics/Rect;

    invoke-virtual {p0, p1}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    goto :goto_24

    .line 373
    :cond_1c
    if-nez p1, :cond_24

    if-eqz v0, :cond_24

    .line 374
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 376
    :cond_24
    :goto_24
    return-void
.end method

.method private static clock(J)Ljava/lang/String;
    .registers 7

    .line 1020
    const-wide/16 v0, 0x3e8

    div-long/2addr p0, v0

    .line 1021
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

    .line 283
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 284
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

    .line 287
    :cond_17
    nop

    .line 288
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

    .line 291
    :try_start_30
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_3b
    .catchall {:try_start_30 .. :try_end_3b} :catchall_3e

    .line 292
    add-int/lit8 v4, v4, 0x1

    .line 295
    goto :goto_3f

    .line 293
    :catchall_3e
    move-exception v5

    .line 288
    :goto_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    .line 297
    :cond_42
    if-lez v4, :cond_47

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 298
    :cond_47
    return-void

    .line 285
    :cond_48
    :goto_48
    return-void
.end method

.method private drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFFZ)V
    .registers 22

    .line 874
    move-object v7, p0

    move-object v8, p1

    move-object/from16 v9, p2

    move/from16 v10, p3

    move/from16 v11, p4

    iget v12, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    .line 875
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    add-float v13, v10, p5

    add-float v1, v11, v12

    invoke-virtual {v0, v10, v11, v13, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 876
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const/high16 v0, 0x41c00000    # 24.0f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v3, v1, v0

    const v5, 0x3e4ccccd    # 0.2f

    move-object v0, p0

    move-object v1, p1

    move/from16 v4, p6

    move/from16 v6, p7

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFFZ)V

    .line 877
    const/high16 v0, 0x42180000    # 38.0f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    .line 878
    const/high16 v0, 0x42800000    # 64.0f

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    cmpg-float v0, v12, v2

    if-gtz v0, :cond_3c

    sub-float/2addr v12, v1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v12, v0

    add-float v0, v11, v12

    goto :goto_43

    :cond_3c
    const/high16 v0, 0x41480000    # 12.5f

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v0

    add-float v0, v11, v2

    .line 879
    :goto_43
    iget-object v2, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_70

    .line 880
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v4, 0x41500000    # 13.0f

    mul-float/2addr v3, v4

    add-float/2addr v3, v10

    iget v5, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    add-float v4, v10, v5

    add-float/2addr v4, v1

    add-float/2addr v1, v0

    invoke-virtual {v2, v3, v0, v4, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 881
    iget-object v0, v7, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float v1, v1, p6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 882
    iget-object v0, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->bmp:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 884
    :cond_70
    const/high16 v0, 0x42740000    # 61.0f

    iget v1, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float v0, v10, v1

    .line 885
    const/high16 v1, 0x41dc0000    # 27.5f

    iget v2, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float v1, v11, v2

    .line 886
    iget-object v2, v7, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-static/range {p6 .. p6}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 887
    iget-object v2, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->titleShown:Ljava/lang/String;

    if-eqz v2, :cond_8e

    iget-object v2, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->titleShown:Ljava/lang/String;

    goto :goto_90

    :cond_8e
    const-string v2, ""

    :goto_90
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 888
    iget-wide v2, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->when:J

    invoke-direct {p0, v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->when(J)Ljava/lang/String;

    move-result-object v2

    .line 889
    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    const v4, 0x3f19999a    # 0.6f

    mul-float v4, v4, p6

    invoke-static {v4}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 890
    const/high16 v3, 0x41600000    # 14.0f

    iget v4, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    sub-float/2addr v13, v4

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v3, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    sub-float/2addr v13, v3

    iget-object v3, v7, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v13, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 891
    iget-object v1, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    if-eqz v1, :cond_ec

    .line 892
    iget-object v1, v7, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    const v2, 0x3f6b851f    # 0.92f

    mul-float v2, v2, p6

    invoke-static {v2}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 893
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 894
    const/high16 v2, 0x42360000    # 45.5f

    iget v3, v7, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float v2, v11, v3

    iget-object v3, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/text/StaticLayout;->getLineBaseline(I)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 895
    iget-object v0, v9, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    invoke-virtual {v0, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 896
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 898
    :cond_ec
    return-void
.end method

.method private drawEmpty(Landroid/graphics/Canvas;FF)V
    .registers 7

    .line 833
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    const/16 v1, 0x1f4

    const/high16 v2, 0x41880000    # 17.0f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 834
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 835
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr p3, v1

    invoke-static {p3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/text/TextPaint;->setColor(I)V

    .line 836
    const-string p3, "\u041d\u0435\u0442 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0439"

    const-string v0, "No Notifications"

    invoke-static {p3, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 837
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    invoke-virtual {v2, p3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    div-float/2addr v2, v1

    sub-float/2addr v0, v2

    const/high16 v1, 0x41c00000    # 24.0f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float/2addr p2, v2

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    invoke-virtual {p1, p3, v0, p2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 838
    return-void
.end method

.method private drawHeader(Landroid/graphics/Canvas;FF)V
    .registers 9

    .line 777
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 778
    new-instance v1, Ljava/text/SimpleDateFormat;

    .line 779
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_14

    const-string v2, "H:mm"

    goto :goto_16

    :cond_14
    const-string v2, "h:mm"

    :goto_16
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 780
    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 781
    new-instance v2, Ljava/text/SimpleDateFormat;

    .line 782
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    const-string v4, "MMMdEEE"

    invoke-static {v3, v4}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 783
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v2, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 784
    const/high16 v2, 0x42200000    # 40.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float/2addr p2, v3

    .line 785
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    const/16 v3, 0x2bc

    const/high16 v4, 0x42080000    # 34.0f

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 786
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v4

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 787
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    invoke-static {p3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 788
    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const/high16 v3, 0x41600000    # 14.0f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    add-float/2addr v2, v4

    .line 789
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v2, p2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 790
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    invoke-virtual {v3, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v3, 0x41800000    # 16.0f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    add-float/2addr v1, v4

    add-float/2addr v2, v1

    .line 791
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    const/16 v3, 0x258

    const/high16 v4, 0x41c80000    # 25.0f

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 792
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v4

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 793
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    const v3, 0x3f5c28f6    # 0.86f

    mul-float/2addr p3, v3

    invoke-static {p3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result p3

    invoke-virtual {v1, p3}, Landroid/text/TextPaint;->setColor(I)V

    .line 794
    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, v2, p2, p3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 795
    return-void
.end method

.method private drawMedia(Landroid/graphics/Canvas;FF)V
    .registers 35

    .line 927
    move-object/from16 v8, p0

    move-object/from16 v15, p1

    move/from16 v14, p2

    move/from16 v13, p3

    iget v12, v8, Ldev/flexy/controlcenter/NotifCenter;->left:F

    .line 928
    iget v11, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    .line 929
    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    add-float v10, v12, v11

    const/high16 v1, 0x431c0000    # 156.0f

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float v1, v14, v2

    invoke-virtual {v0, v12, v14, v10, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 930
    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v0, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v17, 0x41c00000    # 24.0f

    mul-float v4, v0, v17

    const v6, 0x3e4ccccd    # 0.2f

    const/4 v7, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v5, p3

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFFZ)V

    .line 931
    invoke-static {}, Ldev/flexy/controlcenter/Media;->art()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 932
    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v2, 0x426c0000    # 59.0f

    mul-float/2addr v1, v2

    .line 933
    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v4, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v7, 0x41400000    # 12.0f

    mul-float/2addr v4, v7

    add-float/2addr v4, v12

    iget v5, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v7

    add-float/2addr v5, v14

    iget v6, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v7

    add-float/2addr v6, v12

    add-float/2addr v6, v1

    iget v9, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v9, v7

    add-float/2addr v9, v14

    add-float/2addr v9, v1

    invoke-virtual {v3, v4, v5, v6, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 934
    const/high16 v18, 0x40000000    # 2.0f

    const/16 v9, 0xff

    if-eqz v0, :cond_c5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_c5

    .line 935
    new-instance v4, Landroid/graphics/BitmapShader;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v4, v0, v5, v6}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 936
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 937
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float v6, v1, v6

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v1, v2

    invoke-static {v6, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 938
    invoke-virtual {v5, v2, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 939
    iget-object v6, v8, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    sub-float v3, v1, v3

    div-float v3, v3, v18

    add-float/2addr v6, v3

    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    .line 940
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v2

    sub-float/2addr v1, v0

    div-float v1, v1, v18

    add-float/2addr v3, v1

    .line 939
    invoke-virtual {v5, v6, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 941
    invoke-virtual {v4, v5}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 942
    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 943
    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-static {v13, v9, v9, v9}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 944
    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v7

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v7

    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v15, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 945
    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 946
    goto :goto_e5

    .line 934
    :cond_c5
    const/4 v1, 0x0

    .line 947
    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 948
    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v1, 0x3e3851ec    # 0.18f

    mul-float/2addr v1, v13

    invoke-static {v1, v9, v9, v9}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 949
    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v7

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v7

    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v15, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 951
    :goto_e5
    iget v0, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v1, 0x429e0000    # 79.0f

    mul-float/2addr v0, v1

    add-float/2addr v0, v12

    .line 952
    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float v1, v11, v2

    const/high16 v2, 0x42380000    # 46.0f

    iget v3, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    sub-float/2addr v1, v3

    .line 953
    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    const/16 v3, 0x258

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v3, v6}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 954
    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    iget v3, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v6

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 955
    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    invoke-static/range {p3 .. p3}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 956
    invoke-static {}, Ldev/flexy/controlcenter/Media;->title()Ljava/lang/String;

    move-result-object v2

    .line 957
    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    invoke-static {v2, v3, v1}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x42140000    # 37.0f

    iget v4, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    add-float v3, v14, v4

    iget-object v4, v8, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    invoke-virtual {v15, v2, v0, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 958
    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    const/16 v3, 0x190

    invoke-static {v3, v6}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 959
    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    const v3, 0x3f19999a    # 0.6f

    mul-float v19, v13, v3

    invoke-static/range {v19 .. v19}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 960
    invoke-static {}, Ldev/flexy/controlcenter/Media;->artist()Ljava/lang/String;

    move-result-object v2

    .line 961
    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    invoke-static {v2, v3, v1}, Ldev/flexy/controlcenter/NotifCenter;->ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;

    move-result-object v1

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v3, 0x426c0000    # 59.0f

    mul-float/2addr v2, v3

    add-float/2addr v2, v14

    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    invoke-virtual {v15, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 962
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result v0

    const/high16 v20, 0x41d00000    # 26.0f

    if-eqz v0, :cond_191

    .line 964
    :try_start_160
    const-string v2, "waveform"

    iget v0, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v0, v0, v20

    sub-float v3, v10, v0

    iget v0, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v1, 0x41d80000    # 27.0f

    mul-float/2addr v0, v1

    add-float v4, v14, v0

    iget v0, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F
    :try_end_171
    .catchall {:try_start_160 .. :try_end_171} :catchall_18d

    const/high16 v1, 0x41b00000    # 22.0f

    mul-float v5, v0, v1

    .line 965
    const/16 v0, 0x30

    const/16 v1, 0xd1

    const/16 v6, 0x58

    :try_start_17b
    invoke-static {v13, v0, v1, v6}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v6
    :try_end_17f
    .catchall {:try_start_17b .. :try_end_17f} :catchall_189

    .line 964
    move-object/from16 v1, p1

    const/high16 v21, 0x41800000    # 16.0f

    :try_start_183
    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    :try_end_186
    .catchall {:try_start_183 .. :try_end_186} :catchall_187

    .line 968
    goto :goto_193

    .line 966
    :catchall_187
    move-exception v0

    goto :goto_193

    :catchall_189
    move-exception v0

    const/high16 v21, 0x41800000    # 16.0f

    goto :goto_193

    :catchall_18d
    move-exception v0

    move/from16 v21, v6

    goto :goto_193

    .line 962
    :cond_191
    move/from16 v21, v6

    .line 970
    :goto_193
    invoke-static {}, Ldev/flexy/controlcenter/Media;->duration()J

    move-result-wide v0

    .line 971
    invoke-static {}, Ldev/flexy/controlcenter/Media;->position()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 972
    iget v6, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v16, 0x42580000    # 54.0f

    mul-float v6, v6, v16

    add-float/2addr v6, v12

    .line 973
    iget v7, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v7, v7, v16

    sub-float v7, v10, v7

    .line 974
    const/high16 v16, 0x42ac0000    # 86.0f

    iget v4, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v4, v16

    add-float/2addr v4, v14

    .line 975
    iget-object v5, v8, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/high16 v16, 0x3e800000    # 0.25f

    move/from16 v24, v10

    mul-float v10, v13, v16

    invoke-static {v10, v9, v9, v9}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v10

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 976
    iget v5, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v25, 0x40400000    # 3.0f

    mul-float v5, v5, v25

    sub-float v5, v4, v5

    iget v10, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v10, v10, v25

    add-float v16, v4, v10

    iget v10, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v26, v10, v25

    iget v10, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v27, v10, v25

    iget-object v10, v8, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    move-wide/from16 v28, v2

    move v2, v9

    move-object/from16 v9, p1

    move-object v3, v10

    move v10, v6

    move/from16 v30, v11

    move v11, v5

    move v5, v12

    move v12, v7

    move/from16 v13, v16

    move/from16 v14, v26

    move/from16 v15, v27

    move-object/from16 v16, v3

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 977
    const-wide/16 v9, 0x0

    cmp-long v3, v0, v9

    if-lez v3, :cond_237

    .line 978
    iget-object v9, v8, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v10, 0x3f1eb852    # 0.62f

    mul-float v10, v10, p3

    invoke-static {v10, v2, v2, v2}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v2

    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 979
    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v2, v2, v25

    sub-float v11, v4, v2

    sub-float/2addr v7, v6

    move-wide/from16 v14, v28

    long-to-float v2, v14

    mul-float/2addr v7, v2

    long-to-float v2, v0

    div-float/2addr v7, v2

    add-float v12, v6, v7

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v2, v2, v25

    add-float v13, v4, v2

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v2, v2, v25

    iget v7, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v7, v7, v25

    iget-object v10, v8, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    move-object/from16 v9, p1

    move-object/from16 v16, v10

    move v10, v6

    move-wide/from16 v22, v14

    move v14, v2

    move v15, v7

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto :goto_239

    .line 977
    :cond_237
    move-wide/from16 v22, v28

    .line 982
    :goto_239
    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    iget v6, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v7, 0x41400000    # 12.0f

    mul-float/2addr v6, v7

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 983
    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-static/range {v19 .. v19}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 984
    const-string v2, ""

    if-lez v3, :cond_255

    invoke-static/range {v22 .. v23}, Ldev/flexy/controlcenter/NotifCenter;->clock(J)Ljava/lang/String;

    move-result-object v6

    goto :goto_256

    :cond_255
    move-object v6, v2

    .line 985
    :goto_256
    if-lez v3, :cond_271

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sub-long v0, v0, v22

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->clock(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 986
    :cond_271
    iget v0, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v0, v0, v21

    add-float v12, v5, v0

    iget v0, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v1, 0x40900000    # 4.5f

    mul-float/2addr v0, v1

    add-float/2addr v0, v4

    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    move-object/from16 v7, p1

    invoke-virtual {v7, v6, v12, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 987
    iget v0, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v0, v3

    sub-float v10, v24, v0

    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    sub-float/2addr v10, v0

    iget v0, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v1

    add-float/2addr v4, v0

    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v7, v2, v10, v4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 988
    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 989
    const/high16 v0, 0x42fa0000    # 125.0f

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    add-float v0, p2, v1

    .line 990
    div-float v11, v30, v18

    add-float v12, v5, v11

    .line 991
    const v1, 0x3f733333    # 0.95f

    mul-float v1, v1, p3

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v9

    .line 992
    const/high16 v1, 0x41e80000    # 29.0f

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float v3, v5, v2

    const/high16 v1, 0x41300000    # 11.0f

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v2, v1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move v4, v0

    move v6, v9

    invoke-direct/range {v1 .. v6}, Ldev/flexy/controlcenter/NotifCenter;->star(Landroid/graphics/Canvas;FFFI)V

    .line 994
    :try_start_2cd
    const-string v2, "backward.fill"

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v10, 0x42920000    # 73.0f

    mul-float/2addr v1, v10

    sub-float v3, v12, v1

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v11, 0x41f00000    # 30.0f

    mul-float v5, v1, v11

    move-object/from16 v1, p1

    move v4, v0

    move v6, v9

    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 995
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result v1

    if-eqz v1, :cond_2ec

    const-string v1, "pause.fill"

    goto :goto_2ee

    :cond_2ec
    const-string v1, "play.fill"

    :goto_2ee
    move-object v2, v1

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v1, v11

    move-object/from16 v1, p1

    move v3, v12

    move v4, v0

    move v6, v9

    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 996
    const-string v2, "forward.fill"

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v10

    add-float v3, v12, v1

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v1, v11

    move-object/from16 v1, p1

    move v4, v0

    move v6, v9

    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 997
    const-string v2, "airplay.audio"

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v1, v1, v20

    sub-float v3, v24, v1

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v5, v1, v17

    move-object/from16 v1, p1

    move v4, v0

    move v6, v9

    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    :try_end_320
    .catchall {:try_start_2cd .. :try_end_320} :catchall_321

    .line 1000
    goto :goto_322

    .line 998
    :catchall_321
    move-exception v0

    .line 1001
    :goto_322
    return-void
.end method

.method private drawSeg(Landroid/graphics/Canvas;FF)V
    .registers 19

    .line 798
    move-object v8, p0

    move-object/from16 v0, p1

    move/from16 v9, p2

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/high16 v2, 0x42380000    # 46.0f

    iget v3, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    sub-float v10, v1, v3

    .line 799
    const/high16 v1, 0x41f00000    # 30.0f

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    .line 800
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v3, v8, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v4, v8, Ldev/flexy/controlcenter/NotifCenter;->left:F

    add-float/2addr v4, v10

    add-float v11, v9, v2

    invoke-virtual {v1, v3, v9, v4, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 801
    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const/high16 v12, 0x40000000    # 2.0f

    div-float v13, v2, v12

    const v6, 0x3e75c28f    # 0.24f

    const/4 v7, 0x0

    move-object v1, p0

    move-object/from16 v2, p1

    move v4, v13

    move/from16 v5, p3

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFFZ)V

    .line 802
    const/high16 v1, 0x40800000    # 4.0f

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float/2addr v10, v2

    div-float/2addr v10, v12

    .line 803
    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v12

    add-float/2addr v1, v2

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    mul-float/2addr v2, v10

    add-float/2addr v1, v2

    .line 804
    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget v3, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v12

    add-float/2addr v3, v9

    add-float v4, v1, v10

    iget v5, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v12

    sub-float/2addr v11, v5

    invoke-virtual {v2, v1, v3, v4, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 805
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v11, 0x0

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 806
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const v2, 0x3f733333    # 0.95f

    mul-float v2, v2, p3

    const/16 v3, 0xff

    invoke-static {v2, v3, v3, v3}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 807
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v13, v13, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 808
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    const/16 v2, 0x258

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 809
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 810
    const-string v1, "\u041f\u0440\u0438\u043e\u0440\u0438\u0442\u0435\u0442"

    const-string v2, "Priority"

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041d\u0435\u0434\u0430\u0432\u043d\u0438\u0435"

    const-string v3, "Recent"

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 811
    const/4 v2, 0x0

    :goto_99
    const/4 v3, 0x2

    const v14, 0x3f6b851f    # 0.92f

    if-ge v2, v3, :cond_f2

    .line 812
    iget v3, v8, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    int-to-float v4, v2

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    sub-float/2addr v5, v3

    .line 813
    nop

    .line 814
    nop

    .line 815
    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    const/4 v6, -0x1

    const/high16 v7, -0x1000000

    invoke-static {v6, v7, v5}, Ldev/flexy/controlcenter/NotifCenter;->blend(IIF)I

    move-result v6

    const/high16 v7, 0x3f000000    # 0.5f

    cmpl-float v5, v5, v7

    if-lez v5, :cond_c2

    const v14, 0x3f6147ae    # 0.88f

    :cond_c2
    mul-float v14, v14, p3

    invoke-static {v6, v14}, Ldev/flexy/controlcenter/NotifCenter;->withAlpha(IF)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 816
    iget v3, v8, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v5, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v12

    add-float/2addr v3, v5

    mul-float/2addr v4, v10

    add-float/2addr v3, v4

    div-float v4, v10, v12

    add-float/2addr v3, v4

    .line 817
    iget-object v4, v8, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    aget-object v5, v1, v2

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    .line 818
    aget-object v5, v1, v2

    div-float/2addr v4, v12

    sub-float/2addr v3, v4

    add-float v4, v9, v13

    const/high16 v6, 0x40a00000    # 5.0f

    iget v7, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v7, v6

    add-float/2addr v4, v7

    iget-object v6, v8, Ldev/flexy/controlcenter/NotifCenter;->big:Landroid/text/TextPaint;

    invoke-virtual {v0, v5, v3, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 811
    add-int/lit8 v2, v2, 0x1

    goto :goto_99

    .line 820
    :cond_f2
    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    add-float/2addr v1, v2

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v2, v3

    sub-float v10, v1, v2

    .line 821
    add-float/2addr v9, v13

    .line 822
    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v4, v1, v3

    .line 823
    iget-object v1, v8, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    sub-float v2, v10, v4

    sub-float v3, v9, v4

    add-float v5, v10, v4

    add-float v6, v9, v4

    invoke-virtual {v1, v2, v3, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 824
    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->rect:Landroid/graphics/RectF;

    const v6, 0x3e851eb8    # 0.26f

    const/4 v7, 0x0

    move-object v1, p0

    move-object/from16 v2, p1

    move/from16 v5, p3

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/NotifCenter;->glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFFZ)V

    .line 826
    :try_start_11e
    const-string v2, "xmark"

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v3, 0x41500000    # 13.0f

    mul-float v5, v1, v3

    mul-float v1, p3, v14

    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->white(F)I

    move-result v6

    move-object/from16 v1, p1

    move v3, v10

    move v4, v9

    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    :try_end_133
    .catchall {:try_start_11e .. :try_end_133} :catchall_134

    .line 829
    goto :goto_13a

    .line 827
    :catchall_134
    move-exception v0

    .line 828
    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter;->rim:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 830
    :goto_13a
    return-void
.end method

.method private drawStack(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V
    .registers 33

    .line 901
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    iget-object v11, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 902
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v12, 0x1

    sub-int/2addr v0, v12

    const/4 v13, 0x2

    invoke-static {v13, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 903
    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->left:F

    invoke-direct {v8, v11}, Ldev/flexy/controlcenter/NotifCenter;->offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v2

    add-float v14, v1, v2

    .line 904
    move v15, v0

    :goto_1e
    if-lt v15, v12, :cond_d9

    .line 905
    iget-object v0, v10, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 906
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v6

    .line 907
    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 908
    iget-object v0, v8, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    add-float v3, v14, v1

    iget v1, v11, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    add-float v4, p3, v1

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v16, 0x41c00000    # 24.0f

    mul-float v5, v1, v16

    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v17, v1, v16

    sget-object v18, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move v1, v14

    move/from16 v2, p3

    move/from16 v19, v6

    move/from16 v6, v17

    move-object v12, v7

    move-object/from16 v7, v18

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 910
    const/high16 v0, 0x40000000    # 2.0f

    const/high16 v1, 0x41f80000    # 31.0f

    if-ne v15, v13, :cond_91

    .line 911
    nop

    .line 912
    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const v3, 0x3f733333    # 0.95f

    mul-float/2addr v2, v3

    .line 913
    iget-object v3, v8, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    iget v4, v8, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v5, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    sub-float/2addr v5, v2

    div-float/2addr v5, v0

    add-float v21, v4, v5

    iget v4, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v1

    add-float v22, p3, v4

    iget v4, v8, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v5, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    add-float/2addr v5, v2

    div-float/2addr v5, v0

    add-float v23, v4, v5

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    add-float v2, p3, v2

    iget v4, v11, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    add-float v24, v2, v4

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v25, v2, v16

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float v26, v2, v16

    sget-object v27, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object/from16 v20, v3

    invoke-virtual/range {v20 .. v27}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 916
    :cond_91
    iget-object v2, v8, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v9, v2}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 917
    int-to-float v2, v15

    const v3, 0x3d4ccccd    # 0.05f

    mul-float/2addr v3, v2

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v4, v3

    .line 918
    iget v3, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    mul-float v5, v3, v4

    .line 919
    iget v3, v8, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v1

    mul-float/2addr v3, v2

    add-float v1, p3, v3

    iget v2, v11, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    add-float/2addr v1, v2

    iget v2, v12, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    sub-float v4, v1, v2

    .line 920
    iget v1, v8, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v2, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    sub-float/2addr v2, v5

    div-float/2addr v2, v0

    add-float v3, v1, v2

    const/4 v7, 0x1

    if-ne v15, v7, :cond_be

    const v0, 0x3f59999a    # 0.85f

    goto :goto_c1

    :cond_be
    const v0, 0x3f333333    # 0.7f

    :goto_c1
    mul-float v6, p4, v0

    const/16 v16, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v12

    move v12, v7

    move/from16 v7, v16

    invoke-direct/range {v0 .. v7}, Ldev/flexy/controlcenter/NotifCenter;->drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFFZ)V

    .line 921
    move/from16 v0, v19

    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 904
    add-int/lit8 v15, v15, -0x1

    goto/16 :goto_1e

    .line 923
    :cond_d9
    iget v5, v8, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/4 v7, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v11

    move v3, v14

    move/from16 v4, p3

    move/from16 v6, p4

    invoke-direct/range {v0 .. v7}, Ldev/flexy/controlcenter/NotifCenter;->drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFFZ)V

    .line 924
    return-void
.end method

.method private static ell(Ljava/lang/String;Landroid/text/TextPaint;F)Ljava/lang/String;
    .registers 4

    .line 1025
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 1026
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

    .line 1129
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 1130
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_f

    .line 1131
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 1132
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    .line 1134
    :cond_f
    return-void
.end method

.method private static face(IF)Landroid/graphics/Typeface;
    .registers 3

    .line 683
    nop

    .line 685
    :try_start_1
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Symbols;->text(IF)Landroid/graphics/Typeface;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    .line 688
    goto :goto_8

    .line 686
    :catchall_6
    move-exception p1

    const/4 p1, 0x0

    .line 689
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

    .line 387
    const/4 v0, 0x0

    if-eqz p1, :cond_29

    if-nez p0, :cond_6

    goto :goto_29

    .line 388
    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v1, p1, :cond_d

    return-object p0

    .line 389
    :cond_d
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_28

    .line 390
    check-cast p0, Landroid/view/ViewGroup;

    .line 391
    const/4 v1, 0x0

    :goto_14
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_28

    .line 392
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1}, Ldev/flexy/controlcenter/NotifCenter;->find(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    .line 393
    if-eqz v2, :cond_25

    return-object v2

    .line 391
    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 396
    :cond_28
    return-object v0

    .line 387
    :cond_29
    :goto_29
    return-object v0
.end method

.method private fonts()V
    .registers 5

    .line 674
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    const/16 v1, 0x258

    const/high16 v2, 0x41700000    # 15.0f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 675
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 676
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    const/16 v1, 0x190

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 677
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 678
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->face(IF)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 679
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 680
    return-void
.end method

.method private glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFFZ)V
    .registers 27

    .line 842
    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move/from16 v11, p3

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 843
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v10, v11, v11, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 844
    if-eqz p6, :cond_6d

    .line 845
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->shadowFor:F

    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_33

    .line 846
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->shadowFor:F

    .line 847
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->shadow:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/BlurMaskFilter;

    const/high16 v3, 0x41600000    # 14.0f

    iget v4, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v3

    sget-object v3, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v2, v4, v3}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 849
    :cond_33
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v12

    .line 850
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    invoke-virtual {v9, v1}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 851
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->shadow:Landroid/graphics/Paint;

    const v2, 0x3e6147ae    # 0.22f

    mul-float v2, v2, p4

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v3}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 852
    iget v2, v10, Landroid/graphics/RectF;->left:F

    iget v1, v10, Landroid/graphics/RectF;->top:F

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v4, 0x40a00000    # 5.0f

    mul-float/2addr v3, v4

    add-float/2addr v3, v1

    iget v5, v10, Landroid/graphics/RectF;->right:F

    iget v1, v10, Landroid/graphics/RectF;->bottom:F

    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v4

    add-float/2addr v6, v1

    iget-object v8, v0, Ldev/flexy/controlcenter/NotifCenter;->shadow:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v4, v5

    move v5, v6

    move/from16 v6, p3

    move/from16 v7, p3

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 854
    invoke-virtual {v9, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 856
    :cond_6d
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 857
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    mul-float v2, p5, p4

    const/16 v3, 0xff

    invoke-static {v2, v3, v3, v3}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 858
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {v9, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 859
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->sheen:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    iget v14, v10, Landroid/graphics/RectF;->top:F

    iget v4, v10, Landroid/graphics/RectF;->top:F

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/high16 v6, 0x42200000    # 40.0f

    iget v7, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v7, v6

    invoke-static {v5, v7}, Ljava/lang/Math;->min(FF)F

    move-result v5

    add-float v16, v4, v5

    const v4, 0x3dcccccd    # 0.1f

    mul-float v4, v4, p4

    .line 860
    invoke-static {v4, v3, v3, v3}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v17

    const/16 v18, 0x0

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v13, 0x0

    const/4 v15, 0x0

    move-object v12, v2

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 859
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 861
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->path:Landroid/graphics/Path;

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->sheen:Landroid/graphics/Paint;

    invoke-virtual {v9, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 862
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->rim:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 863
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->rim:Landroid/graphics/Paint;

    const v2, 0x3f8ccccd    # 1.1f

    iget v5, v0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 864
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->rim:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    iget v13, v10, Landroid/graphics/RectF;->left:F

    iget v14, v10, Landroid/graphics/RectF;->top:F

    iget v15, v10, Landroid/graphics/RectF;->right:F

    iget v5, v10, Landroid/graphics/RectF;->bottom:F

    const v6, 0x3f1eb852    # 0.62f

    mul-float v6, v6, p4

    .line 865
    invoke-static {v6, v3, v3, v3}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v6

    invoke-static {v4, v3, v3, v3}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v4

    const v7, 0x3d75c28f    # 0.06f

    mul-float v7, v7, p4

    .line 866
    invoke-static {v7, v3, v3, v3}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v7

    const v8, 0x3ecccccd    # 0.4f

    mul-float v8, v8, p4

    invoke-static {v8, v3, v3, v3}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result v3

    filled-new-array {v6, v4, v7, v3}, [I

    move-result-object v17

    const/4 v3, 0x4

    new-array v3, v3, [F

    fill-array-data v3, :array_13a

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v12, v2

    move/from16 v16, v5

    move-object/from16 v18, v3

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 864
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 868
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->rim:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 869
    iget v2, v10, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v1

    iget v3, v10, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, v1

    iget v4, v10, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v1

    iget v5, v10, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v5, v1

    sub-float v6, v11, v1

    iget-object v7, v0, Ldev/flexy/controlcenter/NotifCenter;->rim:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 871
    return-void

    nop

    :array_13a
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f266666    # 0.65f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static group(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;Landroid/service/notification/NotificationListenerService$Ranking;)I
    .registers 8

    .line 532
    iget-object v0, p1, Landroid/app/Notification;->category:Ljava/lang/String;

    .line 533
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 534
    const-string v1, "call"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f7

    const-string v1, "missed_call"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f7

    .line 535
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

    .line 538
    :cond_36
    iget v1, p1, Landroid/app/Notification;->flags:I

    const/4 v2, 0x2

    and-int/2addr v1, v2

    if-eqz v1, :cond_68

    .line 539
    const-string v1, "progress"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_67

    .line 540
    const-string v1, "navigation"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    .line 541
    const-string v1, "stopwatch"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    .line 542
    const-string v1, "workout"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    iget-object v1, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 543
    const-string v4, "android.progressMax"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-lez v1, :cond_68

    .line 544
    :cond_67
    return v3

    .line 546
    :cond_68
    const-string v1, "alarm"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f6

    const-string v1, "reminder"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f6

    .line 547
    const-string v3, "event"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f6

    const-string v3, "calendar"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_f6

    .line 548
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f6

    const-string v1, "clockpackage"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f6

    .line 549
    const-string v1, "deskclock"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_9f

    goto :goto_f6

    .line 552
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

    .line 553
    invoke-virtual {p2}, Landroid/service/notification/NotificationListenerService$Ranking;->isConversation()Z

    move-result p2

    if-nez p2, :cond_f4

    :cond_b7
    iget-object p1, p1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 554
    const-string p2, "android.messages"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_f4

    .line 555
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

    .line 556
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

    .line 559
    :cond_f2
    const/4 p0, 0x4

    return p0

    .line 557
    :cond_f4
    :goto_f4
    const/4 p0, 0x3

    return p0

    .line 550
    :cond_f6
    :goto_f6
    return v2

    .line 536
    :cond_f7
    :goto_f7
    const/4 p0, 0x1

    return p0
.end method

.method private static guard()V
    .registers 1

    .line 346
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 347
    if-eqz v0, :cond_12

    iget-boolean v0, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->hideOneUi(Z)V

    .line 348
    :cond_12
    return-void
.end method

.method private static hideOneUi(Z)V
    .registers 5

    .line 351
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->host:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 352
    if-nez v0, :cond_b

    return-void

    .line 353
    :cond_b
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 354
    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_30

    .line 355
    :cond_1b
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getRootView()Landroid/view/View;

    move-result-object v1

    const-string v2, "notification_stack_scroller"

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/NotifCenter;->id(Landroid/view/View;Ljava/lang/String;)I

    move-result v2

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->find(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    .line 356
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    .line 358
    :cond_30
    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->header:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 359
    if-eqz v2, :cond_40

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eq v3, v0, :cond_4b

    .line 360
    :cond_40
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->motionChild(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 361
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NotifCenter;->header:Ljava/lang/ref/WeakReference;

    .line 363
    :cond_4b
    invoke-static {v1, p0}, Ldev/flexy/controlcenter/NotifCenter;->clipped(Landroid/view/View;Z)V

    .line 364
    invoke-static {v2, p0}, Ldev/flexy/controlcenter/NotifCenter;->clipped(Landroid/view/View;Z)V

    .line 365
    return-void
.end method

.method private icon(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 15

    .line 574
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    .line 575
    :cond_11
    nop

    .line 577
    :try_start_12
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 578
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v2, 0x42180000    # 38.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v2, 0x10

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 579
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 580
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 581
    new-instance v12, Landroid/graphics/Path;

    invoke-direct {v12}, Landroid/graphics/Path;-><init>()V

    .line 582
    int-to-float v8, v1

    const v4, 0x3e666666    # 0.225f

    mul-float v10, v8, v4

    sget-object v11, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, v12

    move v7, v8

    move v9, v10

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 583
    invoke-virtual {v3, v12}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 584
    const/4 v4, 0x0

    invoke-virtual {v0, v4, v4, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 585
    invoke-virtual {v0, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_5a
    .catchall {:try_start_12 .. :try_end_5a} :catchall_5b

    .line 588
    goto :goto_5d

    .line 586
    :catchall_5b
    move-exception v0

    .line 587
    const/4 v2, 0x0

    .line 589
    :goto_5d
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 590
    return-object v2
.end method

.method private static id(Landroid/view/View;Ljava/lang/String;)I
    .registers 4

    .line 380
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

    .line 381
    :catchall_13
    move-exception p0

    .line 382
    const/4 p0, 0x0

    return p0
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .registers 8

    .line 220
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->hooked:Z

    if-eqz v0, :cond_5

    return-void

    .line 221
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->hooked:Z

    .line 223
    :try_start_8
    const-string v0, "com.android.systemui.statusbar.NotificationListener"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 224
    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$3;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NotifCenter$3;-><init>()V

    .line 237
    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    .line 238
    const-string v3, "onListenerConnected"

    const-string v4, "onNotificationPosted"

    const-string v5, "onNotificationRemoved"

    const-string v6, "onNotificationRankingUpdate"

    filled-new-array {v3, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v3

    :goto_28
    const/4 v4, 0x4

    if-ge v1, v4, :cond_39

    aget-object v4, v3, v1

    .line 240
    invoke-static {p0, v4, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v4

    add-int/2addr v2, v4

    .line 238
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 242
    :cond_39
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "notification center: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " listener hooks"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_55
    .catchall {:try_start_8 .. :try_end_55} :catchall_56

    .line 245
    goto :goto_5c

    .line 243
    :catchall_56
    move-exception p0

    .line 244
    const-string v0, "notification center: no com.android.systemui.statusbar.NotificationListener"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 246
    :goto_5c
    return-void
.end method

.method private label(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 564
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 565
    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 566
    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 567
    if-eqz p1, :cond_18

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_19

    :cond_18
    return-object v0

    .line 568
    :catchall_19
    move-exception p1

    .line 569
    return-object v0
.end method

.method private layoutRows()V
    .registers 19

    .line 596
    move-object/from16 v1, p0

    const/4 v2, 0x1

    iput-boolean v2, v1, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 597
    iget-object v0, v1, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 598
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v0

    .line 599
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v3

    .line 600
    if-lez v0, :cond_1f3

    if-gtz v3, :cond_18

    goto/16 :goto_1f3

    .line 601
    :cond_18
    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    .line 602
    const v5, 0x43c48000    # 393.0f

    div-float/2addr v4, v5

    iput v4, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    .line 603
    int-to-float v0, v0

    const/high16 v4, 0x41e00000    # 28.0f

    iget v5, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    sub-float v4, v0, v5

    const/high16 v5, 0x44020000    # 520.0f

    iget v6, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v5

    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iput v4, v1, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    .line 604
    iget v4, v1, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    sub-float/2addr v0, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v0, v4

    iput v0, v1, Ldev/flexy/controlcenter/NotifCenter;->left:F

    .line 605
    iget v0, v1, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    const/4 v4, 0x0

    cmpg-float v0, v0, v4

    if-gtz v0, :cond_6d

    .line 607
    const/high16 v5, 0x41c00000    # 24.0f

    :try_start_47
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v6, "status_bar_height"

    const-string v7, "dimen"

    const-string v8, "android"

    invoke-virtual {v0, v6, v7, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 608
    if-eqz v0, :cond_61

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    goto :goto_64

    :cond_61
    iget v0, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v5

    :goto_64
    iput v0, v1, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F
    :try_end_66
    .catchall {:try_start_47 .. :try_end_66} :catchall_67

    .line 611
    goto :goto_6d

    .line 609
    :catchall_67
    move-exception v0

    .line 610
    iget v0, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v5

    iput v0, v1, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    .line 613
    :cond_6d
    :goto_6d
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->fonts()V

    .line 614
    iget v0, v1, Ldev/flexy/controlcenter/NotifCenter;->statusBar:F

    const/high16 v5, 0x40c00000    # 6.0f

    iget v6, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v5

    add-float/2addr v0, v6

    .line 615
    const/high16 v5, 0x42380000    # 46.0f

    iget v6, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v6, v5

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-direct {v1, v5, v0, v6, v7}, Ldev/flexy/controlcenter/NotifCenter;->add(IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v0

    const/high16 v6, 0x41a80000    # 21.0f

    iget v8, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v8, v6

    add-float/2addr v0, v8

    .line 616
    const/high16 v6, 0x41f00000    # 30.0f

    iget v8, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v8, v6

    invoke-direct {v1, v2, v0, v8, v7}, Ldev/flexy/controlcenter/NotifCenter;->add(IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v0

    const/high16 v6, 0x41900000    # 18.0f

    iget v8, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v8, v6

    add-float/2addr v0, v8

    .line 617
    iput v0, v1, Ldev/flexy/controlcenter/NotifCenter;->contentTop:F

    .line 618
    nop

    .line 619
    invoke-static {}, Ldev/flexy/controlcenter/Media;->has()Z

    move-result v6

    const/4 v8, 0x2

    if-eqz v6, :cond_ad

    .line 620
    const/high16 v6, 0x431c0000    # 156.0f

    iget v9, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v9, v6

    invoke-direct {v1, v8, v0, v9, v7}, Ldev/flexy/controlcenter/NotifCenter;->add(IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v0

    .line 621
    move v6, v2

    goto :goto_ae

    .line 619
    :cond_ad
    move v6, v5

    .line 623
    :goto_ae
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 624
    iget-object v10, v1, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_b9
    :goto_b9
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_d3

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v12, v1, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    iget-object v13, v11, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v12, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_b9

    invoke-interface {v9, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b9

    .line 625
    :cond_d3
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_d7
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_e7

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v1, v11}, Ldev/flexy/controlcenter/NotifCenter;->measure(Ldev/flexy/controlcenter/NotifCenter$Item;)V

    goto :goto_d7

    .line 626
    :cond_e7
    sget v10, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    const/high16 v11, 0x41080000    # 8.5f

    const/4 v12, 0x3

    const/high16 v13, 0x42000000    # 32.0f

    if-ne v10, v2, :cond_11a

    .line 627
    nop

    :goto_f1
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v8

    if-ge v5, v8, :cond_1c4

    .line 628
    if-eqz v6, :cond_101

    iget v6, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    if-nez v5, :cond_ff

    mul-float/2addr v6, v13

    goto :goto_102

    :cond_ff
    mul-float/2addr v6, v11

    goto :goto_102

    :cond_101
    move v6, v4

    :goto_102
    add-float/2addr v0, v6

    .line 629
    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v6, v6, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v1, v12, v0, v6, v8}, Ldev/flexy/controlcenter/NotifCenter;->add(IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v0

    .line 630
    nop

    .line 627
    add-int/lit8 v5, v5, 0x1

    move v6, v2

    goto :goto_f1

    .line 633
    :cond_11a
    move v10, v5

    :goto_11b
    const/4 v14, 0x4

    if-gt v10, v14, :cond_1c4

    .line 634
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 635
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_127
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_13f

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v4, v17

    check-cast v4, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v7, v4, Ldev/flexy/controlcenter/NotifCenter$Item;->group:I

    if-ne v7, v10, :cond_13c

    invoke-interface {v15, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_13c
    const/4 v4, 0x0

    const/4 v7, 0x0

    goto :goto_127

    .line 636
    :cond_13f
    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_147

    goto/16 :goto_1be

    .line 637
    :cond_147
    if-ne v10, v14, :cond_194

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v4

    if-le v4, v2, :cond_194

    iget-boolean v4, v1, Ldev/flexy/controlcenter/NotifCenter;->stackOpen:Z

    if-nez v4, :cond_194

    .line 638
    if-eqz v6, :cond_159

    iget v4, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v13

    goto :goto_15a

    :cond_159
    const/4 v4, 0x0

    :goto_15a
    add-float/2addr v0, v4

    .line 639
    new-instance v4, Ldev/flexy/controlcenter/NotifCenter$Row;

    invoke-direct {v4}, Ldev/flexy/controlcenter/NotifCenter$Row;-><init>()V

    .line 640
    iput v14, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    .line 641
    iput v0, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    .line 642
    invoke-interface {v15, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/flexy/controlcenter/NotifCenter$Item;

    iput-object v6, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 643
    iput-object v15, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->stackItems:Ljava/util/List;

    .line 644
    invoke-interface {v15, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v6, v6, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v2

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    int-to-float v7, v7

    const/high16 v14, 0x41f80000    # 31.0f

    mul-float/2addr v7, v14

    iget v14, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v7, v14

    add-float/2addr v6, v7

    iput v6, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    .line 645
    iget-object v6, v1, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 646
    iget v4, v4, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v0, v4

    .line 647
    nop

    .line 648
    move v6, v2

    goto :goto_1be

    .line 650
    :cond_194
    move v4, v5

    :goto_195
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v7

    if-ge v4, v7, :cond_1be

    .line 651
    if-eqz v6, :cond_1a5

    iget v6, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    if-nez v4, :cond_1a3

    mul-float/2addr v6, v13

    goto :goto_1a6

    :cond_1a3
    mul-float/2addr v6, v11

    goto :goto_1a6

    :cond_1a5
    const/4 v6, 0x0

    :goto_1a6
    add-float/2addr v0, v6

    .line 652
    invoke-interface {v15, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v6, v6, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    invoke-interface {v15, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v1, v12, v0, v6, v7}, Ldev/flexy/controlcenter/NotifCenter;->add(IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v0

    .line 653
    nop

    .line 650
    add-int/lit8 v4, v4, 0x1

    move v6, v2

    goto :goto_195

    .line 633
    :cond_1be
    :goto_1be
    add-int/lit8 v10, v10, 0x1

    const/4 v4, 0x0

    const/4 v7, 0x0

    goto/16 :goto_11b

    .line 657
    :cond_1c4
    if-nez v6, :cond_1d5

    iget v2, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v4, 0x42200000    # 40.0f

    mul-float/2addr v2, v4

    add-float/2addr v0, v2

    iget v2, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v4

    const/4 v4, 0x5

    const/4 v5, 0x0

    invoke-direct {v1, v4, v0, v2, v5}, Ldev/flexy/controlcenter/NotifCenter;->add(IFFLdev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v0

    .line 658
    :cond_1d5
    const/high16 v2, 0x42400000    # 48.0f

    iget v4, v1, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v2

    add-float/2addr v0, v4

    .line 659
    int-to-float v2, v3

    sub-float/2addr v0, v2

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v1, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    .line 660
    iget v0, v1, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    iget v3, v1, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v1, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 661
    return-void

    .line 600
    :cond_1f3
    :goto_1f3
    return-void
.end method

.method private measure(Ldev/flexy/controlcenter/NotifCenter$Item;)V
    .registers 8

    .line 693
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/high16 v1, 0x42740000    # 61.0f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    const/high16 v1, 0x41600000    # 14.0f

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    .line 694
    iget-wide v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->when:J

    invoke-direct {p0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->when(J)Ljava/lang/String;

    move-result-object v1

    .line 695
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->small:Landroid/text/TextPaint;

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 696
    iget-object v2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-eqz v2, :cond_27

    iget-object v2, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    goto :goto_29

    :cond_27
    const-string v2, ""

    :goto_29
    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter;->title:Landroid/text/TextPaint;

    sub-float v1, v0, v1

    .line 697
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 696
    invoke-static {v2, v3, v1, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 697
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->titleShown:Ljava/lang/String;

    .line 698
    const/4 v1, 0x0

    iput-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    .line 699
    nop

    .line 700
    iget-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    const/4 v2, 0x1

    if-eqz v1, :cond_87

    .line 701
    iget-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    iget-object v3, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter;->body:Landroid/text/TextPaint;

    .line 702
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v5, 0xa

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 701
    const/4 v5, 0x0

    invoke-static {v1, v5, v3, v4, v0}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 703
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 704
    invoke-virtual {v0, v1}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 705
    invoke-virtual {v0, v5}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    .line 706
    invoke-virtual {v0, v1}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 707
    invoke-virtual {v0}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v0

    iput-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    .line 708
    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->body:Landroid/text/StaticLayout;

    invoke-virtual {v0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_88

    .line 700
    :cond_87
    move v0, v2

    .line 710
    :goto_88
    const/high16 v1, 0x427c0000    # 63.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v1

    iget-object v1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-eqz v1, :cond_9a

    sub-int/2addr v0, v2

    int-to-float v0, v0

    const/high16 v1, 0x41900000    # 18.0f

    mul-float/2addr v0, v1

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v0, v1

    goto :goto_9b

    :cond_9a
    const/4 v0, 0x0

    :goto_9b
    add-float/2addr v3, v0

    iput v3, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    .line 711
    return-void
.end method

.method private mediaTap(FF)V
    .registers 8

    .line 1284
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    .line 1285
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v0, v1

    .line 1286
    const/high16 v2, 0x42c80000    # 100.0f

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v2

    cmpl-float p2, p2, v3

    if-ltz p2, :cond_6b

    .line 1287
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v2, 0x42920000    # 73.0f

    mul-float/2addr p2, v2

    sub-float p2, v1, p2

    sub-float p2, p1, p2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    const/high16 v4, 0x41f00000    # 30.0f

    mul-float/2addr v3, v4

    cmpg-float p2, p2, v3

    if-gez p2, :cond_29

    .line 1288
    invoke-static {}, Ldev/flexy/controlcenter/Media;->previous()V

    goto :goto_67

    .line 1289
    :cond_29
    sub-float p2, p1, v1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v3, v4

    cmpg-float p2, p2, v3

    if-gez p2, :cond_3a

    .line 1290
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playPause()V

    goto :goto_67

    .line 1291
    :cond_3a
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr p2, v2

    add-float/2addr v1, p2

    sub-float p2, p1, v1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v4

    cmpg-float p2, p2, v1

    if-gez p2, :cond_4f

    .line 1292
    invoke-static {}, Ldev/flexy/controlcenter/Media;->next()V

    goto :goto_67

    .line 1293
    :cond_4f
    const/high16 p2, 0x42600000    # 56.0f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, p2

    sub-float/2addr v0, v1

    cmpl-float p1, p1, v0

    if-lez p1, :cond_67

    .line 1295
    :try_start_59
    invoke-static {}, Ldev/flexy/controlcenter/Media;->packageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/flexy/controlcenter/Launch;->mediaOutput(Ljava/lang/String;)V
    :try_end_60
    .catchall {:try_start_59 .. :try_end_60} :catchall_61

    .line 1298
    goto :goto_67

    .line 1296
    :catchall_61
    move-exception p1

    .line 1297
    const-string p2, "notification center: output"

    invoke-static {p2, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1300
    :cond_67
    :goto_67
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 1301
    return-void

    .line 1303
    :cond_6b
    invoke-static {}, Ldev/flexy/controlcenter/Media;->controller()Landroid/media/session/MediaController;

    move-result-object p1

    .line 1304
    if-eqz p1, :cond_76

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionActivity()Landroid/app/PendingIntent;

    move-result-object p1

    goto :goto_77

    :cond_76
    const/4 p1, 0x0

    .line 1305
    :goto_77
    if-eqz p1, :cond_7c

    .line 1306
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->send(Landroid/app/PendingIntent;)V

    .line 1308
    :cond_7c
    return-void
.end method

.method private static motionChild(Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 6

    .line 400
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_26

    .line 401
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 402
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    :goto_f
    if-eqz v2, :cond_23

    .line 403
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".MotionLayout"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1e

    return-object v1

    .line 402
    :cond_1e
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    goto :goto_f

    .line 400
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 406
    :cond_26
    const/4 p0, 0x0

    return-object p0
.end method

.method private static observe(Landroid/content/Context;)V
    .registers 6

    .line 301
    sget-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->observing:Z

    if-eqz v0, :cond_5

    return-void

    .line 302
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NotifCenter;->observing:Z

    .line 303
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->readSetting(Landroid/content/Context;)V

    .line 305
    :try_start_b
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->SETTINGS:Landroid/net/Uri;

    new-instance v3, Ldev/flexy/controlcenter/NotifCenter$5;

    sget-object v4, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    invoke-direct {v3, v4, p0}, Ldev/flexy/controlcenter/NotifCenter$5;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_1b
    .catchall {:try_start_b .. :try_end_1b} :catchall_1c

    .line 315
    goto :goto_22

    .line 313
    :catchall_1c
    move-exception p0

    .line 314
    const-string v0, "notification center: settings"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 316
    :goto_22
    return-void
.end method

.method private offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F
    .registers 3

    .line 772
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    .line 773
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

    .line 1311
    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->intent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_a

    iget-object v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->intent:Landroid/app/PendingIntent;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->send(Landroid/app/PendingIntent;)V

    goto :goto_d

    .line 1312
    :cond_a
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 1313
    :goto_d
    iget-boolean v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->autoCancel:Z

    if-eqz v0, :cond_1a

    iget-boolean v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v0, :cond_1a

    iget-object p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V

    .line 1314
    :cond_1a
    return-void
.end method

.method private static readSetting(Landroid/content/Context;)V
    .registers 7

    .line 319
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

    .line 320
    if-eqz p0, :cond_36

    :try_start_10
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 321
    const-string v0, "notif_center"

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 322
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

    .line 319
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

    .line 324
    :cond_36
    :goto_36
    if-eqz p0, :cond_3b

    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3b
    .catchall {:try_start_32 .. :try_end_3b} :catchall_3c

    .line 326
    :cond_3b
    goto :goto_3d

    .line 324
    :catchall_3c
    move-exception p0

    .line 327
    :goto_3d
    return-void
.end method

.method private release(Ldev/flexy/controlcenter/NotifCenter$Item;FF)V
    .registers 7

    .line 1157
    iget-boolean v0, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v0, :cond_2d

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const v2, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_2b

    .line 1158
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

    .line 1159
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

    .line 1160
    return-void
.end method

.method private reload()V
    .registers 21

    .line 456
    move-object/from16 v1, p0

    const/4 v2, 0x0

    iput-boolean v2, v1, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    .line 457
    iget-object v0, v1, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 458
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    .line 459
    if-nez v0, :cond_11

    .line 460
    iput-boolean v2, v1, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 461
    return-void

    .line 464
    :cond_11
    nop

    .line 466
    :try_start_12
    invoke-virtual {v0}, Landroid/service/notification/NotificationListenerService;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v4

    .line 467
    invoke-virtual {v0}, Landroid/service/notification/NotificationListenerService;->getCurrentRanking()Landroid/service/notification/NotificationListenerService$RankingMap;

    move-result-object v0
    :try_end_1a
    .catchall {:try_start_12 .. :try_end_1a} :catchall_20

    .line 471
    move-object/from16 v19, v4

    move-object v4, v0

    move-object/from16 v0, v19

    goto :goto_28

    .line 468
    :catchall_20
    move-exception v0

    .line 469
    const-string v4, "notification center: read"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 470
    const/4 v0, 0x0

    const/4 v4, 0x0

    .line 472
    :goto_28
    if-nez v0, :cond_2c

    new-array v0, v2, [Landroid/service/notification/StatusBarNotification;

    :cond_2c
    move-object v5, v0

    .line 473
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 474
    array-length v0, v5

    move v7, v2

    :goto_34
    if-ge v7, v0, :cond_4c

    aget-object v8, v5, v7

    .line 475
    invoke-virtual {v8}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v9

    iget v9, v9, Landroid/app/Notification;->flags:I

    and-int/lit16 v9, v9, 0x200

    if-nez v9, :cond_49

    .line 476
    invoke-virtual {v8}, Landroid/service/notification/StatusBarNotification;->getGroupKey()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 474
    :cond_49
    add-int/lit8 v7, v7, 0x1

    goto :goto_34

    .line 479
    :cond_4c
    new-instance v7, Landroid/service/notification/NotificationListenerService$Ranking;

    invoke-direct {v7}, Landroid/service/notification/NotificationListenerService$Ranking;-><init>()V

    .line 480
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 481
    array-length v10, v5

    move v11, v2

    :goto_57
    if-ge v11, v10, :cond_14a

    aget-object v0, v5, v11

    .line 483
    :try_start_5b
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v12

    .line 484
    iget-object v13, v12, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 485
    if-eqz v13, :cond_6d

    const-string v14, "android.mediaSession"

    invoke-virtual {v13, v14}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_6d

    goto/16 :goto_146

    .line 486
    :cond_6d
    iget v14, v12, Landroid/app/Notification;->flags:I

    and-int/lit16 v14, v14, 0x200

    if-eqz v14, :cond_7f

    .line 487
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getGroupKey()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v6, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_7f

    .line 488
    goto/16 :goto_146

    .line 490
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

    .line 491
    :goto_8e
    if-eqz v15, :cond_98

    invoke-virtual {v7}, Landroid/service/notification/NotificationListenerService$Ranking;->isSuspended()Z

    move-result v16

    if-eqz v16, :cond_98

    goto/16 :goto_146

    .line 492
    :cond_98
    new-instance v3, Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {v3}, Ldev/flexy/controlcenter/NotifCenter$Item;-><init>()V

    .line 493
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    .line 494
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    .line 495
    const-string v14, "android.title"

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    .line 496
    const-string v14, "android.text"

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 497
    iget-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-nez v14, :cond_c5

    const-string v14, "android.bigText"

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 498
    :cond_c5
    iget-object v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-nez v14, :cond_d1

    const-string v14, "android.subText"

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/NotifCenter;->str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 499
    :cond_d1
    iget-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-nez v13, :cond_e1

    iget-object v13, v12, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    if-eqz v13, :cond_e1

    iget-object v13, v12, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    invoke-interface {v13}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v13

    iput-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    .line 500
    :cond_e1
    iget-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-nez v13, :cond_ed

    iget-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    invoke-direct {v1, v13}, Ldev/flexy/controlcenter/NotifCenter;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    .line 501
    :cond_ed
    iget-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->title:Ljava/lang/String;

    if-nez v13, :cond_f6

    iget-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->text:Ljava/lang/String;

    if-nez v13, :cond_f6

    goto :goto_146

    .line 502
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

    .line 503
    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->isClearable()Z

    move-result v13

    iput-boolean v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    .line 504
    iget v13, v12, Landroid/app/Notification;->flags:I

    and-int/lit8 v13, v13, 0x10

    if-eqz v13, :cond_120

    const/4 v14, 0x1

    goto :goto_121

    :cond_120
    move v14, v2

    :goto_121
    iput-boolean v14, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->autoCancel:Z

    .line 505
    iget-object v13, v12, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    iput-object v13, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->intent:Landroid/app/PendingIntent;

    .line 506
    if-eqz v15, :cond_12b

    move-object v13, v7

    goto :goto_12c

    :cond_12b
    const/4 v13, 0x0

    :goto_12c
    invoke-static {v0, v12, v13}, Ldev/flexy/controlcenter/NotifCenter;->group(Landroid/service/notification/StatusBarNotification;Landroid/app/Notification;Landroid/service/notification/NotificationListenerService$Ranking;)I

    move-result v0

    iput v0, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->group:I

    .line 507
    iget-object v0, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    invoke-direct {v1, v0}, Ldev/flexy/controlcenter/NotifCenter;->icon(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v3, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    .line 508
    iget-object v0, v1, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_13f
    .catchall {:try_start_5b .. :try_end_13f} :catchall_140

    .line 511
    goto :goto_146

    .line 509
    :catchall_140
    move-exception v0

    .line 510
    const-string v3, "notification center: item"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 481
    :goto_146
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_57

    .line 513
    :cond_14a
    iget-object v0, v1, Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;

    new-instance v3, Ldev/flexy/controlcenter/NotifCenter$6;

    invoke-direct {v3, v1}, Ldev/flexy/controlcenter/NotifCenter$6;-><init>(Ldev/flexy/controlcenter/NotifCenter;)V

    invoke-static {v0, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 519
    iput-boolean v2, v1, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 520
    return-void
.end method

.method private requestDisallow(Z)V
    .registers 3

    .line 1137
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 1138
    if-eqz v0, :cond_9

    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 1139
    :cond_9
    return-void
.end method

.method private rowAt(F)Ldev/flexy/controlcenter/NotifCenter$Row;
    .registers 6

    .line 1150
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 1151
    iget v2, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_22

    iget v2, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    iget v3, v1, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v2, v3

    cmpg-float v2, p1, v2

    if-gtz v2, :cond_22

    return-object v1

    .line 1152
    :cond_22
    goto :goto_6

    .line 1153
    :cond_23
    const/4 p1, 0x0

    return-object p1
.end method

.method private send(Landroid/app/PendingIntent;)V
    .registers 12

    .line 1317
    nop

    .line 1318
    sget-object v0, Ldev/flexy/controlcenter/Launch;->starter:Ljava/lang/Object;

    .line 1319
    const/4 v1, 0x1

    if-eqz v0, :cond_26

    .line 1321
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "startPendingIntentDismissingKeyguard"

    const-class v4, Landroid/app/PendingIntent;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 1323
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1d
    .catchall {:try_start_6 .. :try_end_1d} :catchall_20

    .line 1324
    nop

    .line 1327
    move v0, v1

    goto :goto_27

    .line 1325
    :catchall_20
    move-exception v0

    .line 1326
    const-string v2, "notification center: starter"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1329
    :cond_26
    const/4 v0, 0x0

    :goto_27
    if-nez v0, :cond_48

    .line 1331
    :try_start_29
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 1332
    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 1334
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

    .line 1337
    goto :goto_48

    .line 1335
    :catchall_42
    move-exception p1

    .line 1336
    const-string v0, "notification center: open"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1339
    :cond_48
    :goto_48
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 1340
    return-void
.end method

.method private setTab(I)V
    .registers 6

    .line 1243
    sget v0, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    if-ne p1, v0, :cond_5

    return-void

    .line 1244
    :cond_5
    sput p1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    .line 1245
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1246
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 1247
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_16

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1248
    :cond_16
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 1249
    int-to-float p1, p1

    .line 1250
    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_46

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    .line 1251
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x140

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1252
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    sget-object v2, Ldev/flexy/controlcenter/NotifCenter;->EASE:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1253
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    new-instance v2, Ldev/flexy/controlcenter/NotifCenter$8;

    invoke-direct {v2, p0, v0, p1}, Ldev/flexy/controlcenter/NotifCenter$8;-><init>(Ldev/flexy/controlcenter/NotifCenter;FF)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1260
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 1261
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 1262
    return-void

    :array_46
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private settle(Ljava/lang/String;FZ)V
    .registers 12

    .line 1163
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 1164
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    move v4, v0

    .line 1165
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_3c

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 1166
    if-eqz p3, :cond_20

    const-wide/16 v1, 0xdc

    goto :goto_22

    :cond_20
    const-wide/16 v1, 0x12c

    :goto_22
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1167
    sget-object v1, Ldev/flexy/controlcenter/NotifCenter;->EASE:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1168
    new-instance v7, Ldev/flexy/controlcenter/NotifCenter$7;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p1

    move v5, p2

    move v6, p3

    invoke-direct/range {v1 .. v6}, Ldev/flexy/controlcenter/NotifCenter$7;-><init>(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/String;FFZ)V

    invoke-virtual {v0, v7}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1187
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 1188
    return-void

    nop

    :array_3c
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private show(ZF)V
    .registers 7

    .line 410
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Ldev/flexy/controlcenter/NotifCenter;->progress:F

    .line 411
    const/4 p2, 0x0

    if-eqz p1, :cond_b6

    iget-boolean v1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-nez v1, :cond_b6

    .line 412
    const/4 p1, 0x1

    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    .line 413
    iput-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter;->stackOpen:Z

    .line 414
    iput v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    .line 415
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v1, p1}, Landroid/widget/OverScroller;->forceFinished(Z)V

    .line 416
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 417
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 418
    sget v1, Ldev/flexy/controlcenter/NotifCenter;->tab:I

    int-to-float v1, v1

    iput v1, p0, Ldev/flexy/controlcenter/NotifCenter;->tabPos:F

    .line 419
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->reload()V

    .line 420
    nop

    .line 421
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 422
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_55

    .line 423
    check-cast v1, Landroid/view/ViewGroup;

    .line 424
    move v2, p2

    :goto_3e
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_55

    .line 425
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 426
    if-eq v3, p0, :cond_52

    invoke-virtual {v3}, Landroid/view/View;->getZ()F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 424
    :cond_52
    add-int/lit8 v2, v2, 0x1

    goto :goto_3e

    .line 429
    :cond_55
    const/high16 v1, 0x40000000    # 2.0f

    add-float/2addr v0, v1

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter;->setTranslationZ(F)V

    .line 430
    invoke-virtual {p0, p2}, Ldev/flexy/controlcenter/NotifCenter;->setVisibility(I)V

    .line 431
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->hideOneUi(Z)V

    .line 432
    sget-object p2, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 433
    sget-object p2, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 434
    sget-boolean p2, Ldev/flexy/controlcenter/NotifCenter;->loggedShow:Z

    if-nez p2, :cond_da

    .line 435
    sput-boolean p1, Ldev/flexy/controlcenter/NotifCenter;->loggedShow:Z

    .line 436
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

    .line 437
    sget-object p2, Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_9b

    const-string p2, "One UI\'s list hidden"

    goto :goto_9d

    :cond_9b
    const-string p2, "no One UI list found"

    :goto_9d
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 438
    sget-object p2, Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;

    if-nez p2, :cond_a8

    const-string p2, ", no listener yet"

    goto :goto_aa

    :cond_a8
    const-string p2, ""

    :goto_aa
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 436
    invoke-static {p1}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto :goto_da

    .line 440
    :cond_b6
    if-nez p1, :cond_da

    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz p1, :cond_da

    .line 441
    iput-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    .line 442
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->setVisibility(I)V

    .line 443
    invoke-static {p2}, Ldev/flexy/controlcenter/NotifCenter;->hideOneUi(Z)V

    .line 444
    sget-object p1, Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;

    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 445
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_db

    .line 446
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->recycle()V

    .line 447
    const/4 p1, 0x0

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    goto :goto_db

    .line 440
    :cond_da
    :goto_da
    nop

    .line 450
    :cond_db
    :goto_db
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-eqz p1, :cond_e2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 451
    :cond_e2
    return-void
.end method

.method private star(Landroid/graphics/Canvas;FFFI)V
    .registers 12

    .line 1004
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 1005
    const/4 v0, 0x0

    :goto_6
    const/16 v1, 0xa

    if-ge v0, v1, :cond_42

    .line 1006
    int-to-double v1, v0

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide/high16 v3, 0x4014000000000000L    # 5.0

    div-double/2addr v1, v3

    const-wide v3, -0x4006de04abbbd2e8L    # -1.5707963267948966

    add-double/2addr v1, v3

    .line 1007
    rem-int/lit8 v3, v0, 0x2

    if-nez v3, :cond_20

    move v3, p4

    goto :goto_24

    :cond_20
    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v3, p4

    .line 1008
    :goto_24
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v3

    add-float/2addr v4, p2

    .line 1009
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v3

    add-float/2addr v1, p3

    .line 1010
    if-nez v0, :cond_3a

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v1}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_3f

    .line 1011
    :cond_3a
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1005
    :goto_3f
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 1013
    :cond_42
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->close()V

    .line 1014
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1015
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1016
    iget-object p2, p0, Ldev/flexy/controlcenter/NotifCenter;->clip:Landroid/graphics/Path;

    iget-object p3, p0, Ldev/flexy/controlcenter/NotifCenter;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1017
    return-void
.end method

.method private static str(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 523
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 524
    :cond_4
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 525
    if-nez p0, :cond_b

    return-object v0

    .line 526
    :cond_b
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 527
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1a

    goto :goto_1b

    :cond_1a
    move-object v0, p0

    :goto_1b
    return-object v0
.end method

.method private tap(FF)V
    .registers 8

    .line 1201
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    add-float/2addr p2, v0

    .line 1202
    invoke-direct {p0, p2}, Ldev/flexy/controlcenter/NotifCenter;->rowAt(F)Ldev/flexy/controlcenter/NotifCenter$Row;

    move-result-object v0

    .line 1203
    if-nez v0, :cond_d

    .line 1204
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 1205
    return-void

    .line 1207
    :cond_d
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    sub-float/2addr p2, v1

    .line 1208
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v1, :pswitch_data_78

    .line 1238
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 1240
    return-void

    .line 1225
    :pswitch_1b
    iget-object p1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->h:F

    cmpg-float p1, p2, p1

    if-gtz p1, :cond_2b

    .line 1226
    iput-boolean v3, p0, Ldev/flexy/controlcenter/NotifCenter;->stackOpen:Z

    .line 1227
    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1228
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    goto :goto_32

    .line 1230
    :cond_2b
    iput-boolean v3, p0, Ldev/flexy/controlcenter/NotifCenter;->stackOpen:Z

    .line 1231
    iput-boolean v2, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 1232
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 1234
    :goto_32
    return-void

    .line 1222
    :pswitch_33
    iget-object p1, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NotifCenter;->open(Ldev/flexy/controlcenter/NotifCenter$Item;)V

    .line 1223
    return-void

    .line 1219
    :pswitch_39
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    sub-float/2addr p1, v0

    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->mediaTap(FF)V

    .line 1220
    return-void

    .line 1210
    :pswitch_40
    iget p2, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/high16 v0, 0x42380000    # 46.0f

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v1, v0

    sub-float/2addr p2, v1

    .line 1211
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    add-float/2addr v0, v1

    const/high16 v1, 0x42080000    # 34.0f

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v4, v1

    sub-float/2addr v0, v4

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_5b

    .line 1212
    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->clearAll()V

    goto :goto_77

    .line 1213
    :cond_5b
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_77

    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    add-float/2addr v0, p2

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_77

    .line 1214
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p2, v1

    add-float/2addr v0, p2

    cmpg-float p1, p1, v0

    if-gez p1, :cond_73

    goto :goto_74

    :cond_73
    move v2, v3

    :goto_74
    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/NotifCenter;->setTab(I)V

    .line 1216
    :cond_77
    :goto_77
    return-void

    :pswitch_data_78
    .packed-switch 0x1
        :pswitch_40
        :pswitch_39
        :pswitch_33
        :pswitch_1b
    .end packed-switch
.end method

.method static update()V
    .registers 4

    .line 332
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 333
    if-nez v0, :cond_b

    return-void

    .line 336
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

    .line 337
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->lockScreenUp()Z

    move-result v1

    if-nez v1, :cond_28

    .line 338
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_28

    goto :goto_29

    :cond_28
    const/4 v2, 0x0

    .line 339
    :goto_29
    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    invoke-direct {v0, v2, v1}, Ldev/flexy/controlcenter/NotifCenter;->show(ZF)V
    :try_end_2e
    .catchall {:try_start_0 .. :try_end_2e} :catchall_2f

    .line 342
    goto :goto_35

    .line 340
    :catchall_2f
    move-exception v0

    .line 341
    const-string v1, "notification center: update"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 343
    :goto_35
    return-void
.end method

.method private when(J)Ljava/lang/String;
    .registers 9

    .line 714
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p1

    .line 715
    const-wide/32 v2, 0xea60

    cmp-long v4, v0, v2

    if-gez v4, :cond_15

    const-string p1, "\u0441\u0435\u0439\u0447\u0430\u0441"

    const-string p2, "now"

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 716
    :cond_15
    const-wide/32 v4, 0x36ee80

    cmp-long v4, v0, v4

    if-gez v4, :cond_48

    .line 717
    div-long/2addr v0, v2

    .line 718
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

    .line 720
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

    .line 1035
    const/16 v0, 0xff

    invoke-static {p0, v0, v0, v0}, Ldev/flexy/controlcenter/NotifCenter;->argb(FIII)I

    move-result p0

    return p0
.end method

.method private static withAlpha(IF)I
    .registers 3

    .line 1039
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


# virtual methods
.method public computeScroll()V
    .registers 3

    .line 1143
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 1144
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

    .line 1145
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    .line 1147
    :cond_1f
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 15

    .line 734
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    if-nez v0, :cond_5

    return-void

    .line 735
    :cond_5
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->stale:Z

    if-eqz v0, :cond_c

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->reload()V

    .line 736
    :cond_c
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    if-nez v0, :cond_13

    invoke-direct {p0}, Ldev/flexy/controlcenter/NotifCenter;->layoutRows()V

    .line 737
    :cond_13
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter;->progress:F

    .line 738
    const/4 v1, 0x0

    :goto_16
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_af

    .line 739
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter;->rows:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 740
    iget v3, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->y:F

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    sub-float v9, v3, v4

    .line 741
    invoke-virtual {p0}, Ldev/flexy/controlcenter/NotifCenter;->getHeight()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, v9, v3

    if-gtz v3, :cond_ab

    iget v3, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->h:F

    add-float/2addr v3, v9

    const/high16 v4, 0x42200000    # 40.0f

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v4

    add-float/2addr v3, v5

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gez v3, :cond_44

    goto :goto_ab

    .line 742
    :cond_44
    const v3, 0x3fa66666    # 1.3f

    mul-float/2addr v3, v0

    const/16 v5, 0x8

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3d23d70a    # 0.04f

    mul-float/2addr v5, v6

    sub-float/2addr v3, v5

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 743
    sget-object v6, Ldev/flexy/controlcenter/NotifCenter;->EASE:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v6, v3}, Landroid/view/animation/PathInterpolator;->getInterpolation(F)F

    move-result v11

    .line 744
    const v3, 0x3b449ba6    # 0.003f

    cmpg-float v3, v11, v3

    if-gtz v3, :cond_6c

    goto :goto_ab

    .line 745
    :cond_6c
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v3

    .line 746
    sub-float/2addr v5, v11

    const/high16 v6, 0x42080000    # 34.0f

    mul-float/2addr v5, v6

    iget v6, p0, Ldev/flexy/controlcenter/NotifCenter;->u:F

    mul-float/2addr v5, v6

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 747
    iget v4, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    packed-switch v4, :pswitch_data_b0

    .line 764
    invoke-direct {p0, p1, v9, v11}, Ldev/flexy/controlcenter/NotifCenter;->drawEmpty(Landroid/graphics/Canvas;FF)V

    goto :goto_a8

    .line 761
    :pswitch_83
    invoke-direct {p0, p1, v2, v9, v11}, Ldev/flexy/controlcenter/NotifCenter;->drawStack(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Row;FF)V

    .line 762
    goto :goto_a8

    .line 758
    :pswitch_87
    iget-object v7, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter;->left:F

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/NotifCenter;->offset(Ldev/flexy/controlcenter/NotifCenter$Item;)F

    move-result v2

    add-float v8, v4, v2

    iget v10, p0, Ldev/flexy/controlcenter/NotifCenter;->cw:F

    const/4 v12, 0x1

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v5 .. v12}, Ldev/flexy/controlcenter/NotifCenter;->drawCard(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/NotifCenter$Item;FFFFZ)V

    .line 759
    goto :goto_a8

    .line 755
    :pswitch_9c
    invoke-direct {p0, p1, v9, v11}, Ldev/flexy/controlcenter/NotifCenter;->drawMedia(Landroid/graphics/Canvas;FF)V

    .line 756
    goto :goto_a8

    .line 752
    :pswitch_a0
    invoke-direct {p0, p1, v9, v11}, Ldev/flexy/controlcenter/NotifCenter;->drawSeg(Landroid/graphics/Canvas;FF)V

    .line 753
    goto :goto_a8

    .line 749
    :pswitch_a4
    invoke-direct {p0, p1, v9, v11}, Ldev/flexy/controlcenter/NotifCenter;->drawHeader(Landroid/graphics/Canvas;FF)V

    .line 750
    nop

    .line 767
    :goto_a8
    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 738
    :cond_ab
    :goto_ab
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_16

    .line 769
    :cond_af
    return-void

    :pswitch_data_b0
    .packed-switch 0x0
        :pswitch_a4
        :pswitch_a0
        :pswitch_9c
        :pswitch_87
        :pswitch_83
    .end packed-switch
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 727
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 728
    const/4 p1, 0x0

    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z

    .line 729
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 730
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 19

    .line 1061
    move-object/from16 v0, p0

    iget-boolean v1, v0, Ldev/flexy/controlcenter/NotifCenter;->shown:Z

    const/4 v2, 0x0

    if-nez v1, :cond_8

    return v2

    .line 1062
    :cond_8
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    if-nez v1, :cond_12

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v1

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    .line 1063
    :cond_12
    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 1064
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    .line 1065
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    .line 1066
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    packed-switch v3, :pswitch_data_15a

    .line 1124
    return v7

    .line 1120
    :pswitch_2c
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v1, v5, :cond_39

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    if-eqz v1, :cond_39

    iget-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    invoke-direct {v0, v1, v6, v2}, Ldev/flexy/controlcenter/NotifCenter;->settle(Ljava/lang/String;FZ)V

    .line 1121
    :cond_39
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 1122
    return v7

    .line 1078
    :pswitch_3d
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    sub-float/2addr v1, v2

    .line 1079
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downY:F

    sub-float v2, v4, v2

    .line 1080
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v3, :cond_97

    .line 1081
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    iget v8, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v3, v3, v8

    const/4 v8, 0x3

    if-lez v3, :cond_82

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const v10, 0x3f99999a    # 1.2f

    mul-float/2addr v9, v10

    cmpl-float v3, v3, v9

    if-lez v3, :cond_82

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    if-eqz v3, :cond_82

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v3, v3, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    if-eq v3, v8, :cond_74

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget v3, v3, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v9, 0x4

    if-ne v3, v9, :cond_82

    .line 1084
    :cond_74
    iput v5, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 1085
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    iput-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    .line 1086
    invoke-direct {v0, v7}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    goto :goto_97

    .line 1087
    :cond_82
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->slop:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_97

    .line 1088
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    cmpl-float v2, v2, v6

    if-lez v2, :cond_93

    move v8, v7

    :cond_93
    iput v8, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 1089
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    .line 1092
    :cond_97
    :goto_97
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v2, v7, :cond_b4

    .line 1093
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

    .line 1094
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    .line 1095
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    goto :goto_d7

    .line 1096
    :cond_b4
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v2, v5, :cond_d7

    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    if-eqz v2, :cond_d7

    .line 1097
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    .line 1098
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;

    iget-object v4, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    iget-boolean v2, v2, Ldev/flexy/controlcenter/NotifCenter$Item;->clearable:Z

    if-eqz v2, :cond_c9

    goto :goto_cd

    :cond_c9
    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v1, v2

    :goto_cd
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1099
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 1101
    :cond_d7
    :goto_d7
    return v7

    .line 1104
    :pswitch_d8
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    const/16 v3, 0x3e8

    invoke-virtual {v2, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 1105
    iget-object v2, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v2}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v2

    .line 1106
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v3}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v3

    .line 1107
    iget v6, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v6, v7, :cond_118

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v6

    iget v8, v0, Ldev/flexy/controlcenter/NotifCenter;->flingMin:F

    cmpl-float v6, v6, v8

    if-lez v6, :cond_118

    .line 1108
    iget-object v8, v0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v10

    neg-float v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v12

    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    .line 1109
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v16

    .line 1108
    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-virtual/range {v8 .. v16}, Landroid/widget/OverScroller;->fling(IIIIIIII)V

    .line 1110
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->postInvalidateOnAnimation()V

    goto :goto_132

    .line 1111
    :cond_118
    iget v3, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-ne v3, v5, :cond_12b

    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    if-eqz v3, :cond_12b

    .line 1112
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    iget-object v3, v3, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget v4, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    sub-float/2addr v1, v4

    invoke-direct {v0, v3, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->release(Ldev/flexy/controlcenter/NotifCenter$Item;FF)V

    goto :goto_132

    .line 1113
    :cond_12b
    iget v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    if-nez v2, :cond_132

    .line 1114
    invoke-direct {v0, v1, v4}, Ldev/flexy/controlcenter/NotifCenter;->tap(FF)V

    .line 1116
    :cond_132
    :goto_132
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/NotifCenter;->endTouch()V

    .line 1117
    return v7

    .line 1068
    :pswitch_136
    iget-object v3, v0, Ldev/flexy/controlcenter/NotifCenter;->scroller:Landroid/widget/OverScroller;

    invoke-virtual {v3, v7}, Landroid/widget/OverScroller;->forceFinished(Z)V

    .line 1069
    iput v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downX:F

    .line 1070
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter;->downY:F

    .line 1071
    iput v4, v0, Ldev/flexy/controlcenter/NotifCenter;->lastY:F

    .line 1072
    iput v2, v0, Ldev/flexy/controlcenter/NotifCenter;->mode:I

    .line 1073
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->scrollY:F

    add-float/2addr v4, v1

    invoke-direct {v0, v4}, Ldev/flexy/controlcenter/NotifCenter;->rowAt(F)Ldev/flexy/controlcenter/NotifCenter$Row;

    move-result-object v1

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;

    .line 1074
    const/4 v1, 0x0

    iput-object v1, v0, Ldev/flexy/controlcenter/NotifCenter;->dragKey:Ljava/lang/String;

    .line 1075
    iget v1, v0, Ldev/flexy/controlcenter/NotifCenter;->maxScroll:F

    cmpl-float v1, v1, v6

    if-lez v1, :cond_158

    invoke-direct {v0, v7}, Ldev/flexy/controlcenter/NotifCenter;->requestDisallow(Z)V

    .line 1076
    :cond_158
    return v7

    nop

    :pswitch_data_15a
    .packed-switch 0x0
        :pswitch_136
        :pswitch_d8
        :pswitch_3d
        :pswitch_2c
    .end packed-switch
.end method
