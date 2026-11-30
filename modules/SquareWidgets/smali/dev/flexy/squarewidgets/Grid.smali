.class final Ldev/flexy/squarewidgets/Grid;
.super Ljava/lang/Object;
.source "Grid.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/squarewidgets/Grid$Tally;,
        Ldev/flexy/squarewidgets/Grid$Relayout;
    }
.end annotation


# static fields
.field private static final DEFAULT_MARGIN:F = 0.04f

.field private static final MAX_DEPTH:I = 0x3

.field private static final PAGES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/ViewGroup;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final RESET_MS:J = 0x7d0L

.field private static final RESET_SAMPLES:I = 0x6

.field private static final SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

.field private static final TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

.field private static best:[F

.field private static bestSeenAt:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 42
    new-instance v0, Ldev/flexy/squarewidgets/Grid$Tally;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldev/flexy/squarewidgets/Grid$Tally;-><init>(Ldev/flexy/squarewidgets/Grid$1;)V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    .line 43
    new-instance v0, Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-direct {v0, v1}, Ldev/flexy/squarewidgets/Grid$Tally;-><init>(Ldev/flexy/squarewidgets/Grid$1;)V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    .line 45
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->PAGES:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    return-void
.end method

.method static child(Landroid/view/View;[F)[F
    .registers 5

    .line 61
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 62
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_11

    sget-object v1, Ldev/flexy/squarewidgets/Grid;->PAGES:Ljava/util/Map;

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    :cond_11
    if-eqz p1, :cond_33

    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_33

    const/4 v0, 0x1

    aget v1, p1, v0

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_33

    .line 64
    const/4 v1, 0x0

    invoke-static {p0, v2, v1}, Ldev/flexy/squarewidgets/Grid;->picture(Landroid/view/View;FI)[F

    move-result-object p0

    .line 65
    if-eqz p0, :cond_33

    aget v2, p0, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    aget p0, p0, v0

    aget v0, p1, v1

    invoke-static {v2, p0, v0}, Ldev/flexy/squarewidgets/Grid;->sample(IFF)V

    .line 67
    :cond_33
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->best:[F

    .line 68
    if-eqz p0, :cond_38

    move-object p1, p0

    :cond_38
    return-object p1
.end method

.method private static layOutAgain()V
    .registers 3

    .line 181
    invoke-static {}, Ldev/flexy/squarewidgets/Entry;->access$700()Ljava/util/Map;

    move-result-object v0

    .line 182
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 183
    if-eqz v1, :cond_27

    new-instance v2, Ldev/flexy/squarewidgets/Grid$Relayout;

    invoke-direct {v2, v1}, Ldev/flexy/squarewidgets/Grid$Relayout;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 184
    :cond_27
    goto :goto_11

    .line 185
    :cond_28
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Ldev/flexy/squarewidgets/Grid;->PAGES:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_37
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 186
    if-eqz v1, :cond_4d

    new-instance v2, Ldev/flexy/squarewidgets/Grid$Relayout;

    invoke-direct {v2, v1}, Ldev/flexy/squarewidgets/Grid$Relayout;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    .line 187
    :cond_4d
    goto :goto_37

    .line 188
    :cond_4e
    return-void
.end method

.method static metrics(Landroid/view/ViewGroup;Landroid/view/View;)[F
    .registers 3

    .line 52
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->best:[F

    .line 53
    if-eqz v0, :cond_5

    goto :goto_9

    :cond_5
    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Entry;->access$1200(Landroid/view/ViewGroup;Landroid/view/View;)[F

    move-result-object v0

    :goto_9
    return-object v0
.end method

.method private static picture(Landroid/view/View;FI)[F
    .registers 9

    .line 163
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 164
    :cond_8
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_3c

    .line 165
    move-object p2, p0

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object p2

    aget-object p2, p2, v3

    .line 166
    if-eqz p2, :cond_3b

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_3b

    .line 167
    :cond_24
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p0

    int-to-float p0, p0

    add-float/2addr p0, p1

    const/4 p1, 0x2

    new-array p1, p1, [F

    aput p2, p1, v2

    aput p0, p1, v3

    return-object p1

    .line 166
    :cond_3b
    :goto_3b
    return-object v1

    .line 169
    :cond_3c
    const/4 v0, 0x3

    if-ge p2, v0, :cond_64

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_44

    goto :goto_64

    .line 170
    :cond_44
    check-cast p0, Landroid/view/ViewGroup;

    .line 171
    nop

    :goto_47
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v2, v0, :cond_63

    .line 172
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 173
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, p1

    add-int/lit8 v5, p2, 0x1

    invoke-static {v0, v4, v5}, Ldev/flexy/squarewidgets/Grid;->picture(Landroid/view/View;FI)[F

    move-result-object v0

    .line 174
    if-eqz v0, :cond_60

    return-object v0

    .line 171
    :cond_60
    add-int/lit8 v2, v2, 0x1

    goto :goto_47

    .line 176
    :cond_63
    return-object v1

    .line 169
    :cond_64
    :goto_64
    return-object v1
.end method

.method private static sample(IFF)V
    .registers 10

    .line 73
    if-gtz p0, :cond_3

    return-void

    .line 74
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 75
    sub-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    const/4 v2, 0x0

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 76
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v3, v3, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    const/4 v4, -0x1

    if-le p0, v3, :cond_22

    .line 77
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {v3, p0}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    .line 78
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {v3, v4}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    .line 80
    :cond_22
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v3, v3, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    if-ne p0, v3, :cond_35

    .line 81
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, p2, p1}, Ldev/flexy/squarewidgets/Grid$Tally;->add(IF)V

    .line 82
    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->bestSeenAt:J

    .line 83
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, v4}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    goto :goto_6a

    .line 85
    :cond_35
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v3, v3, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    if-le p0, v3, :cond_40

    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {v3, p0}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    .line 86
    :cond_40
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v3, v3, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    if-ne p0, v3, :cond_4b

    sget-object p0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, p2, p1}, Ldev/flexy/squarewidgets/Grid$Tally;->add(IF)V

    .line 87
    :cond_4b
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    iget p0, p0, Ldev/flexy/squarewidgets/Grid$Tally;->count:I

    const/4 p1, 0x6

    if-lt p0, p1, :cond_6a

    sget-wide p0, Ldev/flexy/squarewidgets/Grid;->bestSeenAt:J

    sub-long p0, v0, p0

    const-wide/16 v5, 0x7d0

    cmp-long p0, p0, v5

    if-lez p0, :cond_6a

    .line 88
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    sget-object p1, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, p1}, Ldev/flexy/squarewidgets/Grid$Tally;->copy(Ldev/flexy/squarewidgets/Grid$Tally;)V

    .line 89
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, v4}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    .line 90
    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->bestSeenAt:J

    .line 93
    :cond_6a
    :goto_6a
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->best:[F

    .line 94
    sget-object p1, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p1}, Ldev/flexy/squarewidgets/Grid$Tally;->icon()[F

    move-result-object p1

    .line 95
    if-nez p1, :cond_75

    return-void

    .line 96
    :cond_75
    const/4 p2, 0x1

    if-eqz p0, :cond_94

    aget v0, p0, v2

    aget v1, p1, v2

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_94

    aget v0, p0, p2

    aget v3, p1, p2

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_11a

    .line 97
    :cond_94
    sput-object p1, Ldev/flexy/squarewidgets/Grid;->best:[F

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "1.31: icon for every page: top "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v1, p1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", size "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget p1, p1, p2

    .line 99
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " (picture "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v0, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v0, v0, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " px, margin "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v0, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    .line 100
    invoke-virtual {v0}, Ldev/flexy/squarewidgets/Grid$Tally;->margin()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    if-nez p0, :cond_de

    const-string p0, ""

    goto :goto_105

    .line 101
    :cond_de
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "; was top "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v2, p0, v2

    .line 100
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget p0, p0, p2

    .line 101
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_105
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 98
    const/4 p1, 0x0

    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 102
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->layOutAgain()V

    .line 104
    :cond_11a
    return-void
.end method
