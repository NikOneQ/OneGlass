.class Ldev/flexy/controlcenter/NcIcons$10;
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

    .line 690
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$10;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$10;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$10;->val$row:Ldev/flexy/controlcenter/Rows$Row;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ljava/util/List;Ldev/flexy/controlcenter/Rows$Row;Landroid/content/DialogInterface;I)V
    .registers 6

    .line 704
    invoke-interface {p4}, Landroid/content/DialogInterface;->dismiss()V

    .line 705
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
    invoke-static {p0, p1, p2, p3}, Ldev/flexy/controlcenter/NcIcons;->access$1600(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/Rows$Row;)V

    .line 706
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

    .line 693
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$10;->val$activity:Landroid/app/Activity;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    invoke-static {v0}, Ldev/flexy/controlcenter/NcIcons;->access$1500(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "nc_pack"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 694
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    .line 695
    nop

    .line 696
    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$10;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$Text;->none:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 697
    move v2, v3

    :goto_1e
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_41

    .line 698
    add-int/lit8 v4, v3, 0x1

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/NcIcons$Pack;

    iget-object v5, v5, Ldev/flexy/controlcenter/NcIcons$Pack;->label:Ljava/lang/String;

    aput-object v5, v1, v4

    .line 699
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/NcIcons$Pack;

    iget-object v3, v3, Ldev/flexy/controlcenter/NcIcons$Pack;->pkg:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3f

    move v2, v4

    .line 697
    :cond_3f
    move v3, v4

    goto :goto_1e

    .line 701
    :cond_41
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$10;->val$activity:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$10;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v3, v3, Ldev/flexy/controlcenter/NcIcons$Text;->choosePack:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 702
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_78

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Ldev/flexy/controlcenter/NcIcons$10;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v4, v4, Ldev/flexy/controlcenter/NcIcons$Text;->noPacks:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Ldev/flexy/controlcenter/NcIcons$10;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v4, v4, Ldev/flexy/controlcenter/NcIcons$Text;->packFooter:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 703
    :cond_78
    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$10;->val$activity:Landroid/app/Activity;

    iget-object v4, p0, Ldev/flexy/controlcenter/NcIcons$10;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v5, p0, Ldev/flexy/controlcenter/NcIcons$10;->val$row:Ldev/flexy/controlcenter/Rows$Row;

    new-instance v6, Ldev/flexy/controlcenter/NcIcons$10$$ExternalSyntheticLambda0;

    invoke-direct {v6, v3, v4, p1, v5}, Ldev/flexy/controlcenter/NcIcons$10$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ljava/util/List;Ldev/flexy/controlcenter/Rows$Row;)V

    invoke-virtual {v0, v1, v2, v6}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 707
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 708
    return-void
.end method
