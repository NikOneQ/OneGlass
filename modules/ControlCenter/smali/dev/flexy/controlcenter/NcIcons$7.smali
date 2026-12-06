.class Ldev/flexy/controlcenter/NcIcons$7;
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
.field final synthetic val$me:Ljava/lang/String;

.field final synthetic val$pm:Landroid/content/pm/PackageManager;

.field final synthetic val$then:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 424
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$pm:Landroid/content/pm/PackageManager;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$me:Ljava/lang/String;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$then:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 427
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 428
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 430
    :try_start_a
    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$pm:Landroid/content/pm/PackageManager;

    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.MAIN"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v4, "android.intent.category.LAUNCHER"

    .line 431
    invoke-virtual {v3, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 430
    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_22
    :goto_22
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 432
    iget-object v5, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v5, :cond_33

    goto :goto_22

    .line 433
    :cond_33
    iget-object v5, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 434
    iget-object v6, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$me:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_22

    invoke-virtual {v1, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_46

    goto :goto_22

    .line 435
    :cond_46
    new-instance v6, Ldev/flexy/controlcenter/NcIcons$App;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Ldev/flexy/controlcenter/NcIcons$App;-><init>(Ldev/flexy/controlcenter/NcIcons$1;)V

    .line 436
    iput-object v5, v6, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    .line 437
    iget-object v8, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v8, v8, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    iput-object v8, v6, Ldev/flexy/controlcenter/NcIcons$App;->cls:Ljava/lang/String;
    :try_end_54
    .catchall {:try_start_a .. :try_end_54} :catchall_af

    .line 438
    nop

    .line 440
    :try_start_55
    iget-object v8, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$pm:Landroid/content/pm/PackageManager;

    invoke-virtual {v8, v5, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v8

    .line 441
    iget-object v9, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$pm:Landroid/content/pm/PackageManager;

    invoke-virtual {v9, v8}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v7

    .line 442
    iget-object v9, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$pm:Landroid/content/pm/PackageManager;

    invoke-virtual {v9, v8}, Landroid/content/pm/PackageManager;->getApplicationIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    iput-object v8, v6, Ldev/flexy/controlcenter/NcIcons$App;->icon:Landroid/graphics/drawable/Drawable;
    :try_end_69
    .catchall {:try_start_55 .. :try_end_69} :catchall_6a

    .line 445
    goto :goto_73

    .line 443
    :catchall_6a
    move-exception v8

    .line 444
    :try_start_6b
    iget-object v8, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$pm:Landroid/content/pm/PackageManager;

    invoke-virtual {v3, v8}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    iput-object v3, v6, Ldev/flexy/controlcenter/NcIcons$App;->icon:Landroid/graphics/drawable/Drawable;

    .line 446
    :goto_73
    if-eqz v7, :cond_7a

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_7b

    :cond_7a
    move-object v3, v5

    :goto_7b
    iput-object v3, v6, Ldev/flexy/controlcenter/NcIcons$App;->label:Ljava/lang/String;

    .line 447
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v6, Ldev/flexy/controlcenter/NcIcons$App;->label:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, " "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v6, Ldev/flexy/controlcenter/NcIcons$App;->search:Ljava/lang/String;

    .line 448
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 449
    goto :goto_22

    .line 450
    :cond_a2
    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object v1

    .line 451
    new-instance v2, Ldev/flexy/controlcenter/NcIcons$7$1;

    invoke-direct {v2, p0, v1}, Ldev/flexy/controlcenter/NcIcons$7$1;-><init>(Ldev/flexy/controlcenter/NcIcons$7;Ljava/text/Collator;)V

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_ae
    .catchall {:try_start_6b .. :try_end_ae} :catchall_af

    .line 460
    goto :goto_b0

    .line 458
    :catchall_af
    move-exception v1

    .line 461
    :goto_b0
    # getter for: Ldev/flexy/controlcenter/NcIcons;->MAIN:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/NcIcons;->access$1000()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Ldev/flexy/controlcenter/NcIcons$7$2;

    invoke-direct {v2, p0, v0}, Ldev/flexy/controlcenter/NcIcons$7$2;-><init>(Ldev/flexy/controlcenter/NcIcons$7;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 468
    return-void
.end method
