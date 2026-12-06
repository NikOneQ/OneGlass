.class Ldev/flexy/controlcenter/NotifCenter$8$1;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/flexy/controlcenter/NotifCenter$8;

.field final synthetic val$a:Landroid/graphics/Bitmap;

.field final synthetic val$b:Landroid/graphics/Bitmap;

.field final synthetic val$c:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter$8;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 1032
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$8;

    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->val$a:Landroid/graphics/Bitmap;

    iput-object p3, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->val$b:Landroid/graphics/Bitmap;

    iput-object p4, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->val$c:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1035
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$8;

    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$8;->val$g:I

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$8;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$8;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->gen:I
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->access$1600(Ldev/flexy/controlcenter/NotifCenter;)I

    move-result v1

    if-ne v0, v1, :cond_53

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$8;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$8;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->shown:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$100(Ldev/flexy/controlcenter/NotifCenter;)Z

    move-result v0

    if-eqz v0, :cond_53

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->val$a:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_53

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->val$b:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_53

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->val$c:Landroid/graphics/Bitmap;

    if-nez v0, :cond_25

    goto :goto_53

    .line 1036
    :cond_25
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$8;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$8;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->val$a:Landroid/graphics/Bitmap;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$1702(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 1037
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$8;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$8;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->val$b:Landroid/graphics/Bitmap;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$1802(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 1038
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$8;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$8;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->val$c:Landroid/graphics/Bitmap;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$1902(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 1039
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$8;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$8;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->bdAt:J
    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->access$2002(Ldev/flexy/controlcenter/NotifCenter;J)J

    .line 1040
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$8$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$8;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$8;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 1041
    return-void

    .line 1035
    :cond_53
    :goto_53
    return-void
.end method
