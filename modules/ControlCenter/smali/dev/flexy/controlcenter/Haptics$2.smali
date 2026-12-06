.class Ldev/flexy/controlcenter/Haptics$2;
.super Ljava/lang/Object;
.source "Haptics.java"

# interfaces
.implements Ldev/flexy/controlcenter/GlassToggle$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Haptics;->mainRow(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows;Landroid/widget/LinearLayout;)V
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

    .line 101
    iput-object p1, p0, Ldev/flexy/controlcenter/Haptics$2;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .registers 6

    .line 104
    iget-object v0, p0, Ldev/flexy/controlcenter/Haptics$2;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iget-object v1, p0, Ldev/flexy/controlcenter/Haptics$2;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    const-string v2, "controlcenter"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ldev/flexy/controlcenter/SettingsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 105
    nop

    .line 104
    const-string v2, "notif_center"

    # invokes: Ldev/flexy/controlcenter/Haptics;->save(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;I)V
    invoke-static {v0, v1, v2, p1}, Ldev/flexy/controlcenter/Haptics;->access$000(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;I)V

    .line 106
    return-void
.end method
