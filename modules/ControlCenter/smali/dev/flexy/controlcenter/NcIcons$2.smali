.class Ldev/flexy/controlcenter/NcIcons$2;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons;->mainRow(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows;Ldev/flexy/controlcenter/Rows$Card;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Ldev/flexy/controlcenter/SettingsActivity;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/SettingsActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 298
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$2;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 301
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$2;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    const-string v1, "nc_icons"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/SettingsActivity;->access$9001(Ldev/flexy/controlcenter/SettingsActivity;Ljava/lang/String;)V

    .line 302
    return-void
.end method
