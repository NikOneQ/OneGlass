.class final Ldev/flexy/controlcenter/EditTiles$Mirror;
.super Ljava/lang/Object;
.source "EditTiles.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/EditTiles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Mirror"
.end annotation


# instance fields
.field private attached:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field cls:Ljava/lang/String;

.field final component:Landroid/content/ComponentName;

.field icon:Ljava/lang/Object;

.field iconDrawable:Landroid/graphics/drawable/Drawable;

.field iconVersion:I

.field ink:[F

.field inkVersion:I

.field private kind:Ldev/flexy/controlcenter/EditTiles$Kind;

.field private kindCls:Ljava/lang/String;

.field label:Ljava/lang/String;

.field private proxy:Ljava/lang/Object;

.field final refresh:Ljava/lang/Runnable;

.field secondary:Ljava/lang/String;

.field private seenAt:J

.field private seenOpen:I

.field final spec:Ljava/lang/String;

.field state:I

.field toggle:Z


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 5

    .prologue
    const/4 v2, -0x1

    .line 215
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 195
    iput v2, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->state:I

    .line 197
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->toggle:Z

    .line 207
    iput v2, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->inkVersion:I

    .line 208
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->attached:Ljava/lang/ref/WeakReference;

    .line 212
    iput v2, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->seenOpen:I

    .line 216
    iput-object p1, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->spec:Ljava/lang/String;

    .line 217
    invoke-static {p1}, Ldev/flexy/controlcenter/EditTiles;->componentOf(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->component:Landroid/content/ComponentName;

    .line 218
    invoke-static {p0}, Ldev/flexy/controlcenter/EditTiles$Mirror$$Lambda$1;->lambdaFactory$(Ldev/flexy/controlcenter/EditTiles$Mirror;)Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->refresh:Ljava/lang/Runnable;

    .line 228
    return-void
.end method

.method static synthetic access$200(Ldev/flexy/controlcenter/EditTiles$Mirror;)Ljava/lang/ref/WeakReference;
    .registers 2

    .prologue
    .line 186
    iget-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->attached:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$202(Ldev/flexy/controlcenter/EditTiles$Mirror;Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .registers 2

    .prologue
    .line 186
    iput-object p1, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->attached:Ljava/lang/ref/WeakReference;

    return-object p1
.end method

.method static synthetic access$300(Ldev/flexy/controlcenter/EditTiles$Mirror;)Ljava/lang/Object;
    .registers 2

    .prologue
    .line 186
    iget-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->proxy:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$302(Ldev/flexy/controlcenter/EditTiles$Mirror;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .prologue
    .line 186
    iput-object p1, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->proxy:Ljava/lang/Object;

    return-object p1
.end method

.method static synthetic access$800(Ldev/flexy/controlcenter/EditTiles$Mirror;)I
    .registers 2

    .prologue
    .line 186
    iget v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->seenOpen:I

    return v0
.end method

.method static synthetic access$802(Ldev/flexy/controlcenter/EditTiles$Mirror;I)I
    .registers 2

    .prologue
    .line 186
    iput p1, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->seenOpen:I

    return p1
.end method

.method static synthetic access$900(Ldev/flexy/controlcenter/EditTiles$Mirror;)J
    .registers 3

    .prologue
    .line 186
    iget-wide v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->seenAt:J

    return-wide v0
.end method

.method static synthetic access$902(Ldev/flexy/controlcenter/EditTiles$Mirror;J)J
    .registers 4

    .prologue
    .line 186
    iput-wide p1, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->seenAt:J

    return-wide p1
.end method

.method static synthetic lambda$new$0(Ldev/flexy/controlcenter/EditTiles$Mirror;)V
    .registers 3

    .prologue
    .line 219
    .line 221
    :try_start_0
    # invokes: Ldev/flexy/controlcenter/EditTiles;->refreshNow(Ldev/flexy/controlcenter/EditTiles$Mirror;)V
    invoke-static {p0}, Ldev/flexy/controlcenter/EditTiles;->access$000(Ldev/flexy/controlcenter/EditTiles$Mirror;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4
    .catchall {:try_start_0 .. :try_end_3} :catchall_b

    .line 227
    :goto_3
    return-void

    .line 222
    :catch_4
    move-exception v0

    .line 223
    :try_start_5
    const-string v1, "tile refresh"

    # invokes: Ldev/flexy/controlcenter/EditTiles;->once(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/EditTiles;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_b

    goto :goto_3

    .line 225
    :catchall_b
    move-exception v0

    .line 226
    throw v0
.end method


# virtual methods
.method glyph()Ljava/lang/String;
    .registers 2

    .prologue
    .line 246
    invoke-virtual {p0}, Ldev/flexy/controlcenter/EditTiles$Mirror;->on()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Ldev/flexy/controlcenter/EditTiles$Mirror;->glyphOn()Ljava/lang/String;

    move-result-object v0

    :goto_a
    return-object v0

    :cond_b
    invoke-virtual {p0}, Ldev/flexy/controlcenter/EditTiles$Mirror;->glyphOff()Ljava/lang/String;

    move-result-object v0

    goto :goto_a
.end method

.method glyphOff()Ljava/lang/String;
    .registers 2

    .prologue
    .line 251
    invoke-virtual {p0}, Ldev/flexy/controlcenter/EditTiles$Mirror;->kind()Ldev/flexy/controlcenter/EditTiles$Kind;

    move-result-object v0

    iget-object v0, v0, Ldev/flexy/controlcenter/EditTiles$Kind;->glyph:Ljava/lang/String;

    return-object v0
.end method

.method glyphOn()Ljava/lang/String;
    .registers 3

    .prologue
    .line 256
    invoke-virtual {p0}, Ldev/flexy/controlcenter/EditTiles$Mirror;->kind()Ldev/flexy/controlcenter/EditTiles$Kind;

    move-result-object v0

    .line 257
    iget-object v1, v0, Ldev/flexy/controlcenter/EditTiles$Kind;->glyph:Ljava/lang/String;

    if-nez v1, :cond_a

    const/4 v0, 0x0

    :goto_9
    return-object v0

    :cond_a
    iget-object v0, v0, Ldev/flexy/controlcenter/EditTiles$Kind;->glyphOn:Ljava/lang/String;

    goto :goto_9
.end method

.method kind()Ldev/flexy/controlcenter/EditTiles$Kind;
    .registers 4

    .prologue
    .line 235
    iget-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->kind:Ldev/flexy/controlcenter/EditTiles$Kind;

    .line 236
    if-eqz v0, :cond_12

    iget-object v1, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->cls:Ljava/lang/String;

    if-eqz v1, :cond_20

    iget-object v1, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->cls:Ljava/lang/String;

    iget-object v2, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->kindCls:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    .line 237
    :cond_12
    iget-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->spec:Ljava/lang/String;

    iget-object v1, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->cls:Ljava/lang/String;

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/EditTiles;->kindOf(Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/EditTiles$Kind;

    move-result-object v0

    .line 238
    iput-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->kind:Ldev/flexy/controlcenter/EditTiles$Kind;

    .line 239
    iget-object v1, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->cls:Ljava/lang/String;

    iput-object v1, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->kindCls:Ljava/lang/String;

    .line 241
    :cond_20
    return-object v0
.end method

.method on()Z
    .registers 3

    .prologue
    .line 262
    iget v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    iget-boolean v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->toggle:Z

    if-eqz v0, :cond_b

    const/4 v0, 0x1

    :goto_a
    return v0

    :cond_b
    const/4 v0, 0x0

    goto :goto_a
.end method

.method stateText()Ljava/lang/String;
    .registers 3

    .prologue
    .line 281
    iget-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->secondary:Ljava/lang/String;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->secondary:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    iget-boolean v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->toggle:Z

    if-eqz v0, :cond_1a

    iget v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->state:I

    if-eqz v0, :cond_1a

    .line 282
    invoke-static {}, Ldev/flexy/controlcenter/Lang;->differsFromSystem()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 283
    :cond_1a
    iget-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->secondary:Ljava/lang/String;

    .line 286
    :goto_1c
    return-object v0

    .line 285
    :cond_1d
    iget v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->state:I

    if-nez v0, :cond_24

    sget-object v0, Ldev/flexy/controlcenter/FeatureEdit$T;->UNAVAILABLE:Ljava/lang/String;

    goto :goto_1c

    .line 286
    :cond_24
    iget-boolean v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->toggle:Z

    if-eqz v0, :cond_35

    iget v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_33

    const/4 v0, 0x1

    :goto_2e
    invoke-static {v0}, Ldev/flexy/controlcenter/Text;->onOff(Z)Ljava/lang/String;

    move-result-object v0

    goto :goto_1c

    :cond_33
    const/4 v0, 0x0

    goto :goto_2e

    :cond_35
    const-string v0, ""

    goto :goto_1c
.end method

.method title()Ljava/lang/String;
    .registers 3

    .prologue
    .line 266
    invoke-virtual {p0}, Ldev/flexy/controlcenter/EditTiles$Mirror;->kind()Ldev/flexy/controlcenter/EditTiles$Kind;

    move-result-object v0

    .line 267
    iget-object v1, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->label:Ljava/lang/String;

    if-eqz v1, :cond_24

    iget-object v1, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->label:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_24

    .line 269
    iget-object v1, v0, Ldev/flexy/controlcenter/EditTiles$Kind;->titles:[Ljava/lang/String;

    if-eqz v1, :cond_21

    invoke-static {}, Ldev/flexy/controlcenter/Lang;->differsFromSystem()Z

    move-result v1

    if-eqz v1, :cond_21

    iget-object v0, v0, Ldev/flexy/controlcenter/EditTiles$Kind;->titles:[Ljava/lang/String;

    invoke-static {v0}, Ldev/flexy/controlcenter/CtlText;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 273
    :goto_20
    return-object v0

    .line 270
    :cond_21
    iget-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->label:Ljava/lang/String;

    goto :goto_20

    .line 272
    :cond_24
    iget-object v1, v0, Ldev/flexy/controlcenter/EditTiles$Kind;->titles:[Ljava/lang/String;

    if-eqz v1, :cond_2f

    iget-object v0, v0, Ldev/flexy/controlcenter/EditTiles$Kind;->titles:[Ljava/lang/String;

    invoke-static {v0}, Ldev/flexy/controlcenter/CtlText;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_20

    .line 273
    :cond_2f
    iget-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->component:Landroid/content/ComponentName;

    if-eqz v0, :cond_3a

    iget-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->component:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getShortClassName()Ljava/lang/String;

    move-result-object v0

    goto :goto_20

    :cond_3a
    iget-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Mirror;->spec:Ljava/lang/String;

    goto :goto_20
.end method
