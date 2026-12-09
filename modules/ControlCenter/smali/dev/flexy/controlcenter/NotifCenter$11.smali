.class Ldev/flexy/controlcenter/NotifCenter$11;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->capture()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NotifCenter;

.field final synthetic val$display:I

.field final synthetic val$g:I

.field final synthetic val$qh:I

.field final synthetic val$qw:I

.field final synthetic val$sigma:F


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;IIIFI)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1724
    iput p2, p0, Ldev/flexy/controlcenter/NotifCenter$11;->val$display:I

    iput p3, p0, Ldev/flexy/controlcenter/NotifCenter$11;->val$qw:I

    iput p4, p0, Ldev/flexy/controlcenter/NotifCenter$11;->val$qh:I

    iput p5, p0, Ldev/flexy/controlcenter/NotifCenter$11;->val$sigma:F

    iput p6, p0, Ldev/flexy/controlcenter/NotifCenter$11;->val$g:I

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$11;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .line 1727
    nop

    .line 1728
    nop

    .line 1729
    nop

    .line 1731
    const/4 v0, 0x0

    :try_start_4
    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter$11;->val$display:I

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter$11;->val$qw:I

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter$11;->val$qh:I

    const/16 v4, 0x7d0

    invoke-static {v1, v4, v2, v3}, Ldev/flexy/controlcenter/Backdrop;->semScreenshot(IIII)Landroid/graphics/Bitmap;

    move-result-object v1

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter$11;->val$qw:I

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter$11;->val$qh:I

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->software(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    invoke-static {v1, v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->access$1600(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_18
    .catchall {:try_start_4 .. :try_end_18} :catchall_44

    .line 1733
    if-eqz v1, :cond_25

    :try_start_1a
    # invokes: Ldev/flexy/controlcenter/NotifCenter;->black(Landroid/graphics/Bitmap;)Z
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->access$1700(Landroid/graphics/Bitmap;)Z

    move-result v2

    if-eqz v2, :cond_25

    move-object v1, v0

    goto :goto_25

    .line 1738
    :catchall_22
    move-exception v2

    move-object v3, v0

    goto :goto_47

    .line 1734
    :cond_25
    :goto_25
    if-eqz v1, :cond_3f

    .line 1735
    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter$11;->val$sigma:F

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Backdrop;->cpuBlur(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_30
    .catchall {:try_start_1a .. :try_end_30} :catchall_22

    .line 1736
    :try_start_30
    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter$11;->val$sigma:F

    invoke-static {v1, v3}, Ldev/flexy/controlcenter/Backdrop;->cpuBlur(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_36
    .catchall {:try_start_30 .. :try_end_36} :catchall_3a

    move-object v11, v2

    move-object v2, v0

    move-object v0, v11

    goto :goto_40

    .line 1738
    :catchall_3a
    move-exception v3

    move-object v11, v3

    move-object v3, v2

    move-object v2, v11

    goto :goto_47

    .line 1734
    :cond_3f
    move-object v2, v0

    .line 1740
    :goto_40
    move-object v9, v0

    move-object v8, v1

    move-object v10, v2

    goto :goto_4f

    .line 1738
    :catchall_44
    move-exception v2

    move-object v1, v0

    move-object v3, v1

    .line 1739
    :goto_47
    const-string v4, "notification center: backdrop"

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v4, v2}, Ldev/flexy/controlcenter/NotifCenter;->access$1100(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v10, v0

    move-object v8, v1

    move-object v9, v3

    .line 1741
    :goto_4f
    nop

    .line 1742
    nop

    .line 1743
    nop

    .line 1744
    # getter for: Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->access$600()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$11$1;

    iget v7, p0, Ldev/flexy/controlcenter/NotifCenter$11;->val$g:I

    move-object v5, v1

    move-object v6, p0

    invoke-direct/range {v5 .. v10}, Ldev/flexy/controlcenter/NotifCenter$11$1;-><init>(Ldev/flexy/controlcenter/NotifCenter$11;ILandroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1760
    return-void
.end method
