.class Ldev/flexy/controlcenter/NcIcons$13;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ldev/flexy/controlcenter/NcIcons$PacksThen;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons;->fromPack(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Ldev/flexy/controlcenter/NcIcons$App;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$iv:Landroid/widget/ImageView;

.field final synthetic val$t:Ldev/flexy/controlcenter/NcIcons$Text;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 944
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$a:Ldev/flexy/controlcenter/NcIcons$App;

    iput-object p4, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$iv:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .registers 7

    .line 958
    invoke-interface {p4, p6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ldev/flexy/controlcenter/NcIcons$Pack;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->grid(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$Pack;)V
    invoke-static {p0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/NcIcons;->access$2400(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$Pack;)V

    return-void
.end method


# virtual methods
.method public run(Ljava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/NcIcons$Pack;",
            ">;)V"
        }
    .end annotation

    .line 947
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_15

    .line 948
    iget-object p1, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$Text;->noPacks:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 949
    return-void

    .line 951
    :cond_15
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2e

    .line 952
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$a:Ldev/flexy/controlcenter/NcIcons$App;

    iget-object v4, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$iv:Landroid/widget/ImageView;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/flexy/controlcenter/NcIcons$Pack;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->grid(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$Pack;)V
    invoke-static {v0, v1, v3, v4, p1}, Ldev/flexy/controlcenter/NcIcons;->access$2400(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$Pack;)V

    .line 953
    return-void

    .line 955
    :cond_2e
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [Ljava/lang/String;

    .line 956
    nop

    :goto_35
    if-ge v2, v0, :cond_44

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/NcIcons$Pack;

    iget-object v3, v3, Ldev/flexy/controlcenter/NcIcons$Pack;->label:Ljava/lang/String;

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_35

    .line 957
    :cond_44
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$activity:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$Text;->choosePack:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$activity:Landroid/app/Activity;

    iget-object v4, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v5, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$a:Ldev/flexy/controlcenter/NcIcons$App;

    iget-object v6, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$iv:Landroid/widget/ImageView;

    new-instance v8, Ldev/flexy/controlcenter/NcIcons$13$$ExternalSyntheticLambda0;

    move-object v2, v8

    move-object v7, p1

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/NcIcons$13$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ljava/util/List;)V

    .line 958
    invoke-virtual {v0, v1, v8}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 959
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 960
    return-void
.end method
