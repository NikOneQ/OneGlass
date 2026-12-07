.class Ldev/flexy/controlcenter/NcIcons$10;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons;->withPacks(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$PacksThen;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$pm:Landroid/content/pm/PackageManager;

.field final synthetic val$then:Ldev/flexy/controlcenter/NcIcons$PacksThen;


# direct methods
.method constructor <init>(Landroid/content/pm/PackageManager;Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$PacksThen;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 833
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$10;->val$pm:Landroid/content/pm/PackageManager;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$10;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$10;->val$then:Ldev/flexy/controlcenter/NcIcons$PacksThen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 836
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$10;->val$pm:Landroid/content/pm/PackageManager;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->packs(Landroid/content/pm/PackageManager;)Ljava/util/List;
    invoke-static {v0}, Ldev/flexy/controlcenter/NcIcons;->access$1500(Landroid/content/pm/PackageManager;)Ljava/util/List;

    move-result-object v0

    .line 837
    # getter for: Ldev/flexy/controlcenter/NcIcons;->MAIN:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/NcIcons;->access$1000()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Ldev/flexy/controlcenter/NcIcons$10$1;

    invoke-direct {v2, p0, v0}, Ldev/flexy/controlcenter/NcIcons$10$1;-><init>(Ldev/flexy/controlcenter/NcIcons$10;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 843
    return-void
.end method
