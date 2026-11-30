.class Ldev/flexy/controlcenter/SystemBlur$1;
.super Ljava/lang/Object;
.source "SystemBlur.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/SystemBlur;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 655
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 658
    # setter for: Ldev/flexy/controlcenter/SystemBlur;->radiusCheck:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->access$002(Z)Z

    .line 659
    # getter for: Ldev/flexy/controlcenter/SystemBlur;->installed:Z
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$100()Z

    move-result v1

    if-eqz v1, :cond_10

    # getter for: Ldev/flexy/controlcenter/SystemBlur;->broken:Z
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$200()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 674
    :cond_10
    :goto_10
    return-void

    .line 661
    :cond_11
    :try_start_11
    # getter for: Ldev/flexy/controlcenter/SystemBlur;->repository:Ljava/lang/Object;
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$300()Ljava/lang/Object;

    move-result-object v1

    .line 662
    # getter for: Ldev/flexy/controlcenter/SystemBlur;->curve:Ljava/lang/Object;
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$400()Ljava/lang/Object;

    move-result-object v2

    .line 663
    if-eqz v1, :cond_10

    if-eqz v2, :cond_10

    # getter for: Ldev/flexy/controlcenter/SystemBlur;->fWindowRadius:Ljava/lang/reflect/Field;
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$500()Ljava/lang/reflect/Field;

    move-result-object v3

    if-eqz v3, :cond_10

    .line 665
    # getter for: Ldev/flexy/controlcenter/SystemBlur;->fFraction:Ljava/lang/reflect/Field;
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$600()Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v2

    const v3, 0x3f7d70a4    # 0.99f

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_10

    .line 666
    # getter for: Ldev/flexy/controlcenter/SystemBlur;->fWindowRadius:Ljava/lang/reflect/Field;
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$500()Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    if-gtz v1, :cond_3d

    const/4 v0, 0x1

    .line 667
    :cond_3d
    # getter for: Ldev/flexy/controlcenter/SystemBlur;->noRadius:Z
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$700()Z

    move-result v1

    if-eq v0, v1, :cond_10

    .line 668
    # setter for: Ldev/flexy/controlcenter/SystemBlur;->noRadius:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->access$702(Z)Z

    .line 669
    # invokes: Ldev/flexy/controlcenter/SystemBlur;->decide()V
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$800()V
    :try_end_49
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_49} :catch_4a

    goto :goto_10

    .line 671
    :catch_4a
    move-exception v0

    .line 672
    # invokes: Ldev/flexy/controlcenter/SystemBlur;->fail(Ljava/lang/Throwable;)V
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->access$900(Ljava/lang/Throwable;)V

    goto :goto_10
.end method
