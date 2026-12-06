.class Ldev/flexy/controlcenter/NcIcons$8;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons;->withApps(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$me:Ljava/lang/String;

.field final synthetic val$pm:Landroid/content/pm/PackageManager;

.field final synthetic val$then:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/pm/PackageManager;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 499
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$pm:Landroid/content/pm/PackageManager;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$me:Ljava/lang/String;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$activity:Landroid/app/Activity;

    iput-object p4, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$then:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 16

    .line 502
    const-string v0, "nc_seen"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 503
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 505
    :try_start_c
    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$pm:Landroid/content/pm/PackageManager;

    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.intent.action.MAIN"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v5, "android.intent.category.LAUNCHER"

    .line 506
    invoke-virtual {v4, v5}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    .line 505
    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_24
    :goto_24
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4
    :try_end_28
    .catchall {:try_start_c .. :try_end_28} :catchall_193

    const-string v6, " "

    const/4 v7, 0x0

    if-eqz v4, :cond_a4

    :try_start_2d
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 507
    iget-object v8, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v8, :cond_38

    goto :goto_24

    .line 508
    :cond_38
    iget-object v8, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v8, v8, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 509
    iget-object v9, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$me:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_24

    invoke-virtual {v2, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4b

    goto :goto_24

    .line 510
    :cond_4b
    new-instance v9, Ldev/flexy/controlcenter/NcIcons$App;

    invoke-direct {v9, v7}, Ldev/flexy/controlcenter/NcIcons$App;-><init>(Ldev/flexy/controlcenter/NcIcons$1;)V

    .line 511
    iput-object v8, v9, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    .line 512
    iget-object v10, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v10, v10, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    iput-object v10, v9, Ldev/flexy/controlcenter/NcIcons$App;->cls:Ljava/lang/String;
    :try_end_58
    .catchall {:try_start_2d .. :try_end_58} :catchall_193

    .line 513
    nop

    .line 515
    :try_start_59
    iget-object v10, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$pm:Landroid/content/pm/PackageManager;

    invoke-virtual {v10, v8, v5}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v10

    .line 516
    iget-object v11, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$pm:Landroid/content/pm/PackageManager;

    invoke-virtual {v11, v10}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v7

    .line 517
    iget-object v11, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$pm:Landroid/content/pm/PackageManager;

    invoke-virtual {v11, v10}, Landroid/content/pm/PackageManager;->getApplicationIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    iput-object v10, v9, Ldev/flexy/controlcenter/NcIcons$App;->icon:Landroid/graphics/drawable/Drawable;
    :try_end_6d
    .catchall {:try_start_59 .. :try_end_6d} :catchall_6e

    .line 520
    goto :goto_77

    .line 518
    :catchall_6e
    move-exception v10

    .line 519
    :try_start_6f
    iget-object v10, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$pm:Landroid/content/pm/PackageManager;

    invoke-virtual {v4, v10}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    iput-object v4, v9, Ldev/flexy/controlcenter/NcIcons$App;->icon:Landroid/graphics/drawable/Drawable;

    .line 521
    :goto_77
    if-eqz v7, :cond_7e

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_7f

    :cond_7e
    move-object v4, v8

    :goto_7f
    iput-object v4, v9, Ldev/flexy/controlcenter/NcIcons$App;->label:Ljava/lang/String;

    .line 522
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v9, Ldev/flexy/controlcenter/NcIcons$App;->label:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v9, Ldev/flexy/controlcenter/NcIcons$App;->search:Ljava/lang/String;

    .line 523
    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 524
    goto :goto_24

    .line 527
    :cond_a4
    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$activity:Landroid/app/Activity;

    const-string v4, "controlcenter"

    invoke-virtual {v3, v4, v5}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 528
    invoke-interface {v3, v0, v7}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v4

    .line 529
    if-eqz v4, :cond_186

    .line 530
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_bb
    :goto_bb
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_186

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 531
    iget-object v9, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$me:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_bb

    # invokes: Ldev/flexy/controlcenter/NcIcons;->safe(Ljava/lang/String;)Z
    invoke-static {v8}, Ldev/flexy/controlcenter/NcIcons;->access$1200(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_bb

    invoke-virtual {v2, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_dc

    goto :goto_bb

    .line 532
    :cond_dc
    new-instance v9, Ldev/flexy/controlcenter/NcIcons$App;

    invoke-direct {v9, v7}, Ldev/flexy/controlcenter/NcIcons$App;-><init>(Ldev/flexy/controlcenter/NcIcons$1;)V

    .line 533
    iput-object v8, v9, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    .line 534
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "nc_seen_l_"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v3, v10, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10
    :try_end_fa
    .catchall {:try_start_6f .. :try_end_fa} :catchall_193

    .line 536
    :try_start_fa
    iget-object v11, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$pm:Landroid/content/pm/PackageManager;

    invoke-virtual {v11, v8, v5}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v11

    .line 537
    if-nez v10, :cond_10c

    iget-object v12, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$pm:Landroid/content/pm/PackageManager;

    invoke-virtual {v12, v11}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 538
    :cond_10c
    iget-object v12, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$pm:Landroid/content/pm/PackageManager;

    invoke-virtual {v12, v11}, Landroid/content/pm/PackageManager;->getApplicationIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    iput-object v11, v9, Ldev/flexy/controlcenter/NcIcons$App;->icon:Landroid/graphics/drawable/Drawable;
    :try_end_114
    .catchall {:try_start_fa .. :try_end_114} :catchall_115

    .line 541
    goto :goto_116

    .line 539
    :catchall_115
    move-exception v11

    .line 542
    :goto_116
    :try_start_116
    iget-object v11, v9, Ldev/flexy/controlcenter/NcIcons$App;->icon:Landroid/graphics/drawable/Drawable;

    if-nez v11, :cond_15c

    .line 543
    new-instance v11, Ljava/io/File;

    new-instance v12, Ljava/io/File;

    iget-object v13, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$activity:Landroid/app/Activity;

    invoke-virtual {v13}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v13

    invoke-direct {v12, v13, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ".png"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v12, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 545
    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v12

    if-eqz v12, :cond_14c

    invoke-virtual {v11}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v11

    goto :goto_14d

    :cond_14c
    move-object v11, v7

    .line 546
    :goto_14d
    if-eqz v11, :cond_15c

    .line 547
    new-instance v12, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v13, p0, Ldev/flexy/controlcenter/NcIcons$8;->val$activity:Landroid/app/Activity;

    invoke-virtual {v13}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-direct {v12, v13, v11}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v12, v9, Ldev/flexy/controlcenter/NcIcons$App;->icon:Landroid/graphics/drawable/Drawable;

    .line 550
    :cond_15c
    if-eqz v10, :cond_15f

    goto :goto_160

    :cond_15f
    move-object v10, v8

    :goto_160
    iput-object v10, v9, Ldev/flexy/controlcenter/NcIcons$App;->label:Ljava/lang/String;

    .line 551
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v9, Ldev/flexy/controlcenter/NcIcons$App;->label:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v9, Ldev/flexy/controlcenter/NcIcons$App;->search:Ljava/lang/String;

    .line 552
    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 553
    goto/16 :goto_bb

    .line 555
    :cond_186
    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object v0

    .line 556
    new-instance v2, Ldev/flexy/controlcenter/NcIcons$8$1;

    invoke-direct {v2, p0, v0}, Ldev/flexy/controlcenter/NcIcons$8$1;-><init>(Ldev/flexy/controlcenter/NcIcons$8;Ljava/text/Collator;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_192
    .catchall {:try_start_116 .. :try_end_192} :catchall_193

    .line 565
    goto :goto_194

    .line 563
    :catchall_193
    move-exception v0

    .line 566
    :goto_194
    # getter for: Ldev/flexy/controlcenter/NcIcons;->MAIN:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/NcIcons;->access$1000()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Ldev/flexy/controlcenter/NcIcons$8$2;

    invoke-direct {v2, p0, v1}, Ldev/flexy/controlcenter/NcIcons$8$2;-><init>(Ldev/flexy/controlcenter/NcIcons$8;Ljava/util/List;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 573
    return-void
.end method
