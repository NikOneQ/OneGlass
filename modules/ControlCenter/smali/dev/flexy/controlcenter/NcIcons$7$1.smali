.class Ldev/flexy/controlcenter/NcIcons$7$1;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NcIcons$7;

.field final synthetic val$b:Landroid/graphics/Bitmap;

.field final synthetic val$saved:Z


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NcIcons$7;ZLandroid/graphics/Bitmap;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 435
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$7$1;->this$0:Ldev/flexy/controlcenter/NcIcons$7;

    iput-boolean p2, p0, Ldev/flexy/controlcenter/NcIcons$7$1;->val$saved:Z

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$7$1;->val$b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 438
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NcIcons$7$1;->val$saved:Z

    if-nez v0, :cond_5

    return-void

    .line 439
    :cond_5
    # getter for: Ldev/flexy/controlcenter/NcIcons;->pendingView:Ljava/lang/ref/WeakReference;
    invoke-static {}, Ldev/flexy/controlcenter/NcIcons;->access$800()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 440
    if-eqz v0, :cond_23

    .line 441
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$7$1;->this$0:Ldev/flexy/controlcenter/NcIcons$7;

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$7;->val$app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$7$1;->val$b:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 443
    :cond_23
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$7$1;->this$0:Ldev/flexy/controlcenter/NcIcons$7;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$7;->val$app:Landroid/content/Context;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->changed(Landroid/content/Context;)V
    invoke-static {v0}, Ldev/flexy/controlcenter/NcIcons;->access$900(Landroid/content/Context;)V

    .line 444
    return-void
.end method
