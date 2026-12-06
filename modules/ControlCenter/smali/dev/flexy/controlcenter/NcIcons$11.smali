.class Ldev/flexy/controlcenter/NcIcons$11;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ldev/flexy/controlcenter/NcIcons$PacksThen;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons;->choosePack(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/Rows$Row;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$row:Ldev/flexy/controlcenter/Rows$Row;

.field final synthetic val$t:Ldev/flexy/controlcenter/NcIcons$Text;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/Rows$Row;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 820
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$row:Ldev/flexy/controlcenter/Rows$Row;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ljava/util/List;Ldev/flexy/controlcenter/Rows$Row;Landroid/content/DialogInterface;I)V
    .registers 6

    .line 839
    invoke-interface {p4}, Landroid/content/DialogInterface;->dismiss()V

    .line 840
    if-nez p5, :cond_7

    const/4 p2, 0x0

    goto :goto_f

    :cond_7
    add-int/lit8 p5, p5, -0x1

    invoke-interface {p2, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldev/flexy/controlcenter/NcIcons$Pack;

    :goto_f
    # invokes: Ldev/flexy/controlcenter/NcIcons;->applyPack(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/Rows$Row;)V
    invoke-static {p0, p1, p2, p3}, Ldev/flexy/controlcenter/NcIcons;->access$1700(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/Rows$Row;)V

    .line 841
    return-void
.end method


# virtual methods
.method public run(Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/NcIcons$Pack;",
            ">;)V"
        }
    .end annotation

    .line 823
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$activity:Landroid/app/Activity;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    invoke-static {v0}, Ldev/flexy/controlcenter/NcIcons;->access$1600(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "nc_pack"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 825
    new-instance v1, Ldev/flexy/controlcenter/NcIcons$Pack;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/NcIcons$Pack;-><init>(Ldev/flexy/controlcenter/NcIcons$1;)V

    .line 826
    const-string v2, "app"

    iput-object v2, v1, Ldev/flexy/controlcenter/NcIcons$Pack;->pkg:Ljava/lang/String;

    .line 827
    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$Text;->appIcons:Ljava/lang/String;

    iput-object v2, v1, Ldev/flexy/controlcenter/NcIcons$Pack;->label:Ljava/lang/String;

    .line 828
    const/4 v2, 0x0

    invoke-interface {p1, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 829
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x1

    add-int/2addr v1, v3

    new-array v1, v1, [Ljava/lang/String;

    .line 830
    nop

    .line 831
    iget-object v4, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v4, v4, Ldev/flexy/controlcenter/NcIcons$Text;->none:Ljava/lang/String;

    aput-object v4, v1, v2

    .line 832
    move v4, v2

    :goto_30
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v2, v5, :cond_53

    .line 833
    add-int/lit8 v5, v2, 0x1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/flexy/controlcenter/NcIcons$Pack;

    iget-object v6, v6, Ldev/flexy/controlcenter/NcIcons$Pack;->label:Ljava/lang/String;

    aput-object v6, v1, v5

    .line 834
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/NcIcons$Pack;

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$Pack;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_51

    move v4, v5

    .line 832
    :cond_51
    move v2, v5

    goto :goto_30

    .line 836
    :cond_53
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$activity:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$Text;->choosePack:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 837
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ne v2, v3, :cond_8a

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v3, v3, Ldev/flexy/controlcenter/NcIcons$Text;->noPacks:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v3, v3, Ldev/flexy/controlcenter/NcIcons$Text;->packFooter:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 838
    :cond_8a
    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$activity:Landroid/app/Activity;

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v5, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$row:Ldev/flexy/controlcenter/Rows$Row;

    new-instance v6, Ldev/flexy/controlcenter/NcIcons$11$$ExternalSyntheticLambda0;

    invoke-direct {v6, v2, v3, p1, v5}, Ldev/flexy/controlcenter/NcIcons$11$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ljava/util/List;Ldev/flexy/controlcenter/Rows$Row;)V

    invoke-virtual {v0, v1, v4, v6}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 842
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 843
    return-void
.end method
