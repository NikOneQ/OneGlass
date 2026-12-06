.class Ldev/flexy/controlcenter/NcIcons$2;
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
.field final synthetic val$activity:Ldev/flexy/controlcenter/SettingsActivity;

.field final synthetic val$packRow:[Ldev/flexy/controlcenter/Rows$Row;

.field final synthetic val$t:Ldev/flexy/controlcenter/NcIcons$Text;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/NcIcons$Text;[Ldev/flexy/controlcenter/Rows$Row;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 213
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$2;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$2;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$2;->val$packRow:[Ldev/flexy/controlcenter/Rows$Row;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 216
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$2;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$2;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$2;->val$packRow:[Ldev/flexy/controlcenter/Rows$Row;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    # invokes: Ldev/flexy/controlcenter/NcIcons;->choosePack(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/Rows$Row;)V
    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/NcIcons;->access$000(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/Rows$Row;)V

    .line 217
    return-void
.end method
