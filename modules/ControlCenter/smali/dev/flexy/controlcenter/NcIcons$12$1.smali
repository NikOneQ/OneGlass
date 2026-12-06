.class Ldev/flexy/controlcenter/NcIcons$12$1;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NcIcons$12;

.field final synthetic val$list:Ljava/util/List;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NcIcons$12;Ljava/util/List;)V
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

    .line 855
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$12$1;->val$list:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 16

    .line 858
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$12;->val$app:Landroid/content/Context;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    invoke-static {v0}, Ldev/flexy/controlcenter/NcIcons;->access$1600(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 859
    const-string v1, "nc_pack_apps"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    .line 860
    new-instance v4, Ljava/util/HashSet;

    if-eqz v3, :cond_17

    invoke-direct {v4, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    goto :goto_1a

    :cond_17
    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 861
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

    .line 862
    # invokes: Ldev/flexy/controlcenter/NcIcons;->safe(Ljava/lang/String;)Z
    invoke-static {v5}, Ldev/flexy/controlcenter/NcIcons;->access$1200(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_53

    new-instance v7, Ljava/io/File;

    iget-object v8, p0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v8, v8, Ldev/flexy/controlcenter/NcIcons$12;->val$app:Landroid/content/Context;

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

    .line 863
    :cond_53
    goto :goto_1e

    .line 864
    :cond_54
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 865
    iget-object v5, p0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v5, v5, Ldev/flexy/controlcenter/NcIcons$12;->val$pack:Ldev/flexy/controlcenter/NcIcons$Pack;

    if-eqz v5, :cond_6f

    iget-object v5, p0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v5, v5, Ldev/flexy/controlcenter/NcIcons$12;->val$pack:Ldev/flexy/controlcenter/NcIcons$Pack;

    iget-object v5, v5, Ldev/flexy/controlcenter/NcIcons$Pack;->pkg:Ljava/lang/String;

    const-string v7, "app"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6f

    const/4 v5, 0x1

    goto :goto_70

    :cond_6f
    const/4 v5, 0x0

    .line 866
    :goto_70
    iget-object v7, p0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v7, v7, Ldev/flexy/controlcenter/NcIcons$12;->val$pack:Ldev/flexy/controlcenter/NcIcons$Pack;

    if-eqz v7, :cond_87

    if-nez v5, :cond_87

    iget-object v7, p0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v7, v7, Ldev/flexy/controlcenter/NcIcons$12;->val$app:Landroid/content/Context;

    iget-object v8, p0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v8, v8, Ldev/flexy/controlcenter/NcIcons$12;->val$pack:Ldev/flexy/controlcenter/NcIcons$Pack;

    iget-object v8, v8, Ldev/flexy/controlcenter/NcIcons$Pack;->pkg:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->open(Landroid/content/Context;Ljava/lang/String;)Ldev/flexy/controlcenter/NcIcons$PackData;
    invoke-static {v7, v8}, Ldev/flexy/controlcenter/NcIcons;->access$1800(Landroid/content/Context;Ljava/lang/String;)Ldev/flexy/controlcenter/NcIcons$PackData;

    move-result-object v7

    goto :goto_88

    :cond_87
    move-object v7, v2

    .line 867
    :goto_88
    const/16 v8, 0xc0

    if-eqz v5, :cond_dd

    .line 868
    iget-object v9, p0, Ldev/flexy/controlcenter/NcIcons$12$1;->val$list:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_92
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_dd

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ldev/flexy/controlcenter/NcIcons$App;

    .line 869
    new-instance v11, Ljava/io/File;

    iget-object v12, p0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v12, v12, Ldev/flexy/controlcenter/NcIcons$12;->val$app:Landroid/content/Context;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;
    invoke-static {v12}, Ldev/flexy/controlcenter/NcIcons;->access$600(Landroid/content/Context;)Ljava/io/File;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v14, v10, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v12, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_c5

    goto :goto_92

    .line 870
    :cond_c5
    # invokes: Ldev/flexy/controlcenter/NcIcons;->renderApp(Ldev/flexy/controlcenter/NcIcons$App;I)Landroid/graphics/Bitmap;
    invoke-static {v10, v8}, Ldev/flexy/controlcenter/NcIcons;->access$1900(Ldev/flexy/controlcenter/NcIcons$App;I)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 871
    if-eqz v11, :cond_dc

    iget-object v12, p0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v12, v12, Ldev/flexy/controlcenter/NcIcons$12;->val$app:Landroid/content/Context;

    iget-object v13, v10, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->save(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Bitmap;)Z
    invoke-static {v12, v13, v11}, Ldev/flexy/controlcenter/NcIcons;->access$2000(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Bitmap;)Z

    move-result v11

    if-eqz v11, :cond_dc

    iget-object v10, v10, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-interface {v3, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 872
    :cond_dc
    goto :goto_92

    .line 874
    :cond_dd
    if-eqz v7, :cond_137

    .line 875
    iget-object v9, p0, Ldev/flexy/controlcenter/NcIcons$12$1;->val$list:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_e5
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_137

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ldev/flexy/controlcenter/NcIcons$App;

    .line 876
    new-instance v11, Ljava/io/File;

    iget-object v12, p0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v12, v12, Ldev/flexy/controlcenter/NcIcons$12;->val$app:Landroid/content/Context;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;
    invoke-static {v12}, Ldev/flexy/controlcenter/NcIcons;->access$600(Landroid/content/Context;)Ljava/io/File;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v14, v10, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v12, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_118

    goto :goto_e5

    .line 877
    :cond_118
    # invokes: Ldev/flexy/controlcenter/NcIcons;->drawableFor(Ldev/flexy/controlcenter/NcIcons$PackData;Ldev/flexy/controlcenter/NcIcons$App;)Ljava/lang/String;
    invoke-static {v7, v10}, Ldev/flexy/controlcenter/NcIcons;->access$2100(Ldev/flexy/controlcenter/NcIcons$PackData;Ldev/flexy/controlcenter/NcIcons$App;)Ljava/lang/String;

    move-result-object v11

    .line 878
    if-nez v11, :cond_11f

    goto :goto_e5

    .line 879
    :cond_11f
    # invokes: Ldev/flexy/controlcenter/NcIcons;->render(Ldev/flexy/controlcenter/NcIcons$PackData;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    invoke-static {v7, v11, v8}, Ldev/flexy/controlcenter/NcIcons;->access$2200(Ldev/flexy/controlcenter/NcIcons$PackData;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 880
    if-eqz v11, :cond_136

    iget-object v12, p0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v12, v12, Ldev/flexy/controlcenter/NcIcons$12;->val$app:Landroid/content/Context;

    iget-object v13, v10, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->save(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Bitmap;)Z
    invoke-static {v12, v13, v11}, Ldev/flexy/controlcenter/NcIcons;->access$2000(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Bitmap;)Z

    move-result v11

    if-eqz v11, :cond_136

    iget-object v10, v10, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-interface {v3, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 881
    :cond_136
    goto :goto_e5

    .line 883
    :cond_137
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-nez v7, :cond_13f

    if-eqz v5, :cond_145

    :cond_13f
    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$12$1;->this$0:Ldev/flexy/controlcenter/NcIcons$12;

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$12;->val$pack:Ldev/flexy/controlcenter/NcIcons$Pack;

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$Pack;->pkg:Ljava/lang/String;

    :cond_145
    const-string v5, "nc_pack"

    invoke-interface {v0, v5, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 884
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 885
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v0

    .line 886
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 887
    invoke-interface {v1, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 888
    # getter for: Ldev/flexy/controlcenter/NcIcons;->MAIN:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/NcIcons;->access$1000()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Ldev/flexy/controlcenter/NcIcons$12$1$1;

    invoke-direct {v3, p0, v0, v1}, Ldev/flexy/controlcenter/NcIcons$12$1$1;-><init>(Ldev/flexy/controlcenter/NcIcons$12$1;ILjava/util/Set;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 906
    return-void
.end method
