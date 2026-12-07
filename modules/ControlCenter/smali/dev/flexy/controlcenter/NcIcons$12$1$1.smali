.class Ldev/flexy/controlcenter/NcIcons$12$1$1;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons$12$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/flexy/controlcenter/NcIcons$12$1;

.field final synthetic val$n:I

.field final synthetic val$touched:Ljava/util/Set;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NcIcons$12$1;ILjava/util/Set;)V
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

    .line 917
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$12$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$12$1;

    iput p2, p0, Ldev/flexy/controlcenter/NcIcons$12$1$1;->val$n:I

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$12$1$1;->val$touched:Ljava/util/Set;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 920
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$12$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$12$1;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$12;->val$app:Landroid/content/Context;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->changed(Landroid/content/Context;)V
    invoke-static {v0}, Ldev/flexy/controlcenter/NcIcons;->access$900(Landroid/content/Context;)V

    .line 921
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$12$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$12$1;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$12;->val$row:Ldev/flexy/controlcenter/Rows$Row;

    if-eqz v0, :cond_36

    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$12$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$12$1;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$12;->val$row:Ldev/flexy/controlcenter/Rows$Row;

    iget-object v0, v0, Ldev/flexy/controlcenter/Rows$Row;->value:Landroid/widget/TextView;

    if-eqz v0, :cond_36

    .line 922
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$12$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$12$1;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$12;->val$row:Ldev/flexy/controlcenter/Rows$Row;

    iget-object v0, v0, Ldev/flexy/controlcenter/Rows$Row;->value:Landroid/widget/TextView;

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$12$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$12$1;

    iget-object v1, v1, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v1, v1, Ldev/flexy/controlcenter/NcIcons$12;->val$app:Landroid/content/Context;

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$12$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$12$1;

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$12;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->packName(Landroid/content/Context;Ldev/flexy/controlcenter/NcIcons$Text;)Ljava/lang/String;
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NcIcons;->access$2300(Landroid/content/Context;Ldev/flexy/controlcenter/NcIcons$Text;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 924
    :cond_36
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$12$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$12$1;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$12;->val$pack:Ldev/flexy/controlcenter/NcIcons$Pack;

    if-eqz v0, :cond_67

    .line 925
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$12$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$12$1;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$12;->val$app:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$12$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$12$1;

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$12;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$Text;->applied:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Ldev/flexy/controlcenter/NcIcons$12$1$1;->val$n:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 927
    :cond_67
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$12$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$12$1;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$12$1;->val$list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/NcIcons$App;

    .line 928
    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$12$1$1;->val$touched:Ljava/util/Set;

    iget-object v3, v1, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_86

    goto :goto_6f

    .line 929
    :cond_86
    # getter for: Ldev/flexy/controlcenter/NcIcons;->icons:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/controlcenter/NcIcons;->access$100()Ljava/util/Map;

    move-result-object v2

    iget-object v3, v1, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    .line 930
    if-eqz v2, :cond_9b

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    goto :goto_9c

    :cond_9b
    const/4 v2, 0x0

    .line 931
    :goto_9c
    if-eqz v2, :cond_a7

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$12$1$1;->this$1:Ldev/flexy/controlcenter/NcIcons$12$1;

    iget-object v3, v3, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v3, v3, Ldev/flexy/controlcenter/NcIcons$12;->val$app:Landroid/content/Context;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->show(Landroid/content/Context;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$App;)V
    invoke-static {v3, v2, v1}, Ldev/flexy/controlcenter/NcIcons;->access$300(Landroid/content/Context;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$App;)V

    .line 932
    :cond_a7
    goto :goto_6f

    .line 933
    :cond_a8
    return-void
.end method
