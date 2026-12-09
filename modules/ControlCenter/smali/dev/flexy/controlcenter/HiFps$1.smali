.class Ldev/flexy/controlcenter/HiFps$1;
.super Ljava/lang/Object;
.source "HiFps.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/HiFps;->on(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 35
    iput-object p1, p0, Ldev/flexy/controlcenter/HiFps$1;->val$v:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 38
    # getter for: Ldev/flexy/controlcenter/HiFps;->LAST:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/controlcenter/HiFps;->access$000()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/HiFps$1;->val$v:Landroid/view/View;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 39
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    goto :goto_19

    :cond_17
    const-wide/16 v3, 0x0

    :goto_19
    sub-long/2addr v1, v3

    .line 40
    const-wide/16 v3, 0xfa

    cmp-long v0, v1, v3

    if-gez v0, :cond_27

    .line 41
    iget-object v0, p0, Ldev/flexy/controlcenter/HiFps$1;->val$v:Landroid/view/View;

    sub-long/2addr v3, v1

    invoke-virtual {v0, p0, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 42
    return-void

    .line 44
    :cond_27
    # getter for: Ldev/flexy/controlcenter/HiFps;->OFF:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/controlcenter/HiFps;->access$100()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/HiFps$1;->val$v:Landroid/view/View;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    :try_start_30
    iget-object v0, p0, Ldev/flexy/controlcenter/HiFps$1;->val$v:Landroid/view/View;

    const/high16 v1, 0x7fc00000    # Float.NaN

    invoke-virtual {v0, v1}, Landroid/view/View;->setRequestedFrameRate(F)V
    :try_end_37
    .catchall {:try_start_30 .. :try_end_37} :catchall_38

    .line 49
    goto :goto_3d

    .line 47
    :catchall_38
    move-exception v0

    .line 48
    const/4 v0, 0x1

    # setter for: Ldev/flexy/controlcenter/HiFps;->broken:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/HiFps;->access$202(Z)Z

    .line 50
    :goto_3d
    return-void
.end method
