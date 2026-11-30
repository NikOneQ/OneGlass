.class Ldev/flexy/controlcenter/Haptics$3;
.super Ljava/lang/Object;
.source "Haptics.java"

# interfaces
.implements Ldev/flexy/controlcenter/GlassSegmented$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Haptics;->build(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows;Ldev/flexy/controlcenter/Page;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Ldev/flexy/controlcenter/SettingsActivity;

.field final synthetic val$p:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/SettingsActivity;Landroid/content/SharedPreferences;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 115
    iput-object p1, p0, Ldev/flexy/controlcenter/Haptics$3;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iput-object p2, p0, Ldev/flexy/controlcenter/Haptics$3;->val$p:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSelected(I)V
    .registers 5

    .line 118
    iget-object v0, p0, Ldev/flexy/controlcenter/Haptics$3;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iget-object v1, p0, Ldev/flexy/controlcenter/Haptics$3;->val$p:Landroid/content/SharedPreferences;

    const-string v2, "haptic_style"

    # invokes: Ldev/flexy/controlcenter/Haptics;->save(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;I)V
    invoke-static {v0, v1, v2, p1}, Ldev/flexy/controlcenter/Haptics;->access$000(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;I)V

    .line 119
    iget-object p1, p0, Ldev/flexy/controlcenter/Haptics$3;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iget-object v0, p0, Ldev/flexy/controlcenter/Haptics$3;->val$p:Landroid/content/SharedPreferences;

    # invokes: Ldev/flexy/controlcenter/Haptics;->tryIt(Landroid/content/Context;Landroid/content/SharedPreferences;)V
    invoke-static {p1, v0}, Ldev/flexy/controlcenter/Haptics;->access$200(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 120
    return-void
.end method
