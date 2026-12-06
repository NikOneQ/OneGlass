.class Ldev/flexy/controlcenter/NcIcons$16$1$1;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons$16$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/flexy/controlcenter/NcIcons$16$1;

.field final synthetic val$r:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NcIcons$16$1;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1040
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$16$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$16$1;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$16$1$1;->val$r:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1043
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$16$1$1;->val$r:Landroid/graphics/Bitmap;

    if-nez v0, :cond_5

    return-void

    .line 1044
    :cond_5
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$16$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$16$1;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$16$1;->this$0:Ldev/flexy/controlcenter/NcIcons$16;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$16;->val$cache:Landroid/util/LruCache;

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$16$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$16$1;

    iget-object v1, v1, Ldev/flexy/controlcenter/NcIcons$16$1;->val$name:Ljava/lang/String;

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$16$1$1;->val$r:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1045
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$16$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$16$1;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$16$1;->val$name:Ljava/lang/String;

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$16$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$16$1;

    iget-object v1, v1, Ldev/flexy/controlcenter/NcIcons$16$1;->val$v:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$16$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$16$1;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$16$1;->val$v:Landroid/widget/ImageView;

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$16$1$1;->val$r:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1046
    :cond_2f
    return-void
.end method
