.class Ldev/flexy/controlcenter/NcIcons$11$1;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NcIcons$11;

.field final synthetic val$list:Ljava/util/List;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NcIcons$11;Ljava/util/List;)V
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

    .line 720
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$11$1;->this$0:Ldev/flexy/controlcenter/NcIcons$11;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$11$1;->val$list:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 14

    .line 723
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$11$1;->this$0:Ldev/flexy/controlcenter/NcIcons$11;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$11;->val$app:Landroid/content/Context;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    invoke-static {v0}, Ldev/flexy/controlcenter/NcIcons;->access$1500(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 724
    const-string v1, "nc_pack_apps"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    .line 725
    new-instance v4, Ljava/util/HashSet;

    if-eqz v3, :cond_17

    invoke-direct {v4, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    goto :goto_1a

    :cond_17
    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 726
    :goto_1a
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, ".png"

    if-eqz v5, :cond_54

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 727
    # invokes: Ldev/flexy/controlcenter/NcIcons;->safe(Ljava/lang/String;)Z
    invoke-static {v5}, Ldev/flexy/controlcenter/NcIcons;->access$1700(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_53

    new-instance v7, Ljava/io/File;

    iget-object v8, p0, Ldev/flexy/controlcenter/NcIcons$11$1;->this$0:Ldev/flexy/controlcenter/NcIcons$11;

    iget-object v8, v8, Ldev/flexy/controlcenter/NcIcons$11;->val$app:Landroid/content/Context;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;
    invoke-static {v8}, Ldev/flexy/controlcenter/NcIcons;->access$600(Landroid/content/Context;)Ljava/io/File;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v7, v8, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 728
    :cond_53
    goto :goto_1e

    .line 729
    :cond_54
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 730
    iget-object v5, p0, Ldev/flexy/controlcenter/NcIcons$11$1;->this$0:Ldev/flexy/controlcenter/NcIcons$11;

    iget-object v5, v5, Ldev/flexy/controlcenter/NcIcons$11;->val$pack:Ldev/flexy/controlcenter/NcIcons$Pack;

    if-eqz v5, :cond_6e

    iget-object v5, p0, Ldev/flexy/controlcenter/NcIcons$11$1;->this$0:Ldev/flexy/controlcenter/NcIcons$11;

    iget-object v5, v5, Ldev/flexy/controlcenter/NcIcons$11;->val$app:Landroid/content/Context;

    iget-object v7, p0, Ldev/flexy/controlcenter/NcIcons$11$1;->this$0:Ldev/flexy/controlcenter/NcIcons$11;

    iget-object v7, v7, Ldev/flexy/controlcenter/NcIcons$11;->val$pack:Ldev/flexy/controlcenter/NcIcons$Pack;

    iget-object v7, v7, Ldev/flexy/controlcenter/NcIcons$Pack;->pkg:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->open(Landroid/content/Context;Ljava/lang/String;)Ldev/flexy/controlcenter/NcIcons$PackData;
    invoke-static {v5, v7}, Ldev/flexy/controlcenter/NcIcons;->access$1800(Landroid/content/Context;Ljava/lang/String;)Ldev/flexy/controlcenter/NcIcons$PackData;

    move-result-object v5

    goto :goto_6f

    :cond_6e
    move-object v5, v2

    .line 731
    :goto_6f
    if-eqz v5, :cond_cb

    .line 732
    iget-object v7, p0, Ldev/flexy/controlcenter/NcIcons$11$1;->val$list:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_77
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_cb

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldev/flexy/controlcenter/NcIcons$App;

    .line 733
    new-instance v9, Ljava/io/File;

    iget-object v10, p0, Ldev/flexy/controlcenter/NcIcons$11$1;->this$0:Ldev/flexy/controlcenter/NcIcons$11;

    iget-object v10, v10, Ldev/flexy/controlcenter/NcIcons$11;->val$app:Landroid/content/Context;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;
    invoke-static {v10}, Ldev/flexy/controlcenter/NcIcons;->access$600(Landroid/content/Context;)Ljava/io/File;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v8, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_aa

    goto :goto_77

    .line 734
    :cond_aa
    # invokes: Ldev/flexy/controlcenter/NcIcons;->drawableFor(Ldev/flexy/controlcenter/NcIcons$PackData;Ldev/flexy/controlcenter/NcIcons$App;)Ljava/lang/String;
    invoke-static {v5, v8}, Ldev/flexy/controlcenter/NcIcons;->access$1900(Ldev/flexy/controlcenter/NcIcons$PackData;Ldev/flexy/controlcenter/NcIcons$App;)Ljava/lang/String;

    move-result-object v9

    .line 735
    if-nez v9, :cond_b1

    goto :goto_77

    .line 736
    :cond_b1
    const/16 v10, 0xc0

    # invokes: Ldev/flexy/controlcenter/NcIcons;->render(Ldev/flexy/controlcenter/NcIcons$PackData;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    invoke-static {v5, v9, v10}, Ldev/flexy/controlcenter/NcIcons;->access$2000(Ldev/flexy/controlcenter/NcIcons$PackData;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 737
    if-eqz v9, :cond_ca

    iget-object v10, p0, Ldev/flexy/controlcenter/NcIcons$11$1;->this$0:Ldev/flexy/controlcenter/NcIcons$11;

    iget-object v10, v10, Ldev/flexy/controlcenter/NcIcons$11;->val$app:Landroid/content/Context;

    iget-object v11, v8, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->save(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Bitmap;)Z
    invoke-static {v10, v11, v9}, Ldev/flexy/controlcenter/NcIcons;->access$2100(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Bitmap;)Z

    move-result v9

    if-eqz v9, :cond_ca

    iget-object v8, v8, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-interface {v3, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 738
    :cond_ca
    goto :goto_77

    .line 740
    :cond_cb
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz v5, :cond_d7

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$11$1;->this$0:Ldev/flexy/controlcenter/NcIcons$11;

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$11;->val$pack:Ldev/flexy/controlcenter/NcIcons$Pack;

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$Pack;->pkg:Ljava/lang/String;

    :cond_d7
    const-string v5, "nc_pack"

    invoke-interface {v0, v5, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 741
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 742
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v0

    .line 743
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 744
    invoke-interface {v1, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 745
    # getter for: Ldev/flexy/controlcenter/NcIcons;->MAIN:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/NcIcons;->access$1000()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Ldev/flexy/controlcenter/NcIcons$11$1$1;

    invoke-direct {v3, p0, v0, v1}, Ldev/flexy/controlcenter/NcIcons$11$1$1;-><init>(Ldev/flexy/controlcenter/NcIcons$11$1;ILjava/util/Set;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 763
    return-void
.end method
