.class Ldev/flexy/controlcenter/NcIcons$4;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons;->build(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows;Ldev/flexy/controlcenter/Page;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$list:Ldev/flexy/controlcenter/Rows$Section;

.field final synthetic val$made:Ljava/util/List;

.field final synthetic val$none:Landroid/widget/TextView;

.field final synthetic val$search:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Ljava/util/List;Ldev/flexy/controlcenter/Rows$Section;Landroid/widget/TextView;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 297
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$4;->val$search:Landroid/widget/EditText;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$4;->val$made:Ljava/util/List;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$4;->val$list:Ldev/flexy/controlcenter/Rows$Section;

    iput-object p4, p0, Ldev/flexy/controlcenter/NcIcons$4;->val$none:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 300
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$4;->val$search:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 301
    nop

    .line 302
    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$4;->val$made:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/16 v5, 0x8

    const/4 v6, 0x1

    if-eqz v4, :cond_4d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/flexy/controlcenter/Rows$Row;

    .line 303
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_42

    invoke-virtual {v4}, Ldev/flexy/controlcenter/Rows$Row;->getTag()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldev/flexy/controlcenter/NcIcons$App;

    iget-object v7, v7, Ldev/flexy/controlcenter/NcIcons$App;->search:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_41

    goto :goto_42

    :cond_41
    move v6, v2

    .line 304
    :cond_42
    :goto_42
    if-eqz v6, :cond_45

    move v5, v2

    :cond_45
    invoke-virtual {v4, v5}, Ldev/flexy/controlcenter/Rows$Row;->setVisibility(I)V

    .line 305
    if-eqz v6, :cond_4c

    add-int/lit8 v3, v3, 0x1

    .line 306
    :cond_4c
    goto :goto_1d

    .line 307
    :cond_4d
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$4;->val$made:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_58

    if-nez v3, :cond_58

    goto :goto_59

    :cond_58
    move v6, v2

    .line 308
    :goto_59
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$4;->val$list:Ldev/flexy/controlcenter/Rows$Section;

    iget-object v0, v0, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    if-eqz v6, :cond_61

    move v1, v5

    goto :goto_62

    :cond_61
    move v1, v2

    :goto_62
    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Rows$Card;->setVisibility(I)V

    .line 309
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$4;->val$none:Landroid/widget/TextView;

    if-eqz v6, :cond_6a

    goto :goto_6b

    :cond_6a
    move v2, v5

    :goto_6b
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 310
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$4;->val$list:Ldev/flexy/controlcenter/Rows$Section;

    iget-object v0, v0, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Rows$Card;->invalidate()V

    .line 311
    return-void
.end method
