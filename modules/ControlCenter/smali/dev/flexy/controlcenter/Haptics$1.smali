.class Ldev/flexy/controlcenter/Haptics$1;
.super Ljava/lang/Object;
.source "Haptics.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 89
    iput-object p1, p0, Ldev/flexy/controlcenter/Haptics$1;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 92
    iget-object v0, p0, Ldev/flexy/controlcenter/Haptics$1;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    const-string v1, "haptics"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/SettingsActivity;->access$9001(Ldev/flexy/controlcenter/SettingsActivity;Ljava/lang/String;)V

    .line 93
    return-void
.end method
