.class Ldev/flexy/controlcenter/Haptics$5;
.super Ljava/lang/Object;
.source "Haptics.java"

# interfaces
.implements Ldev/flexy/controlcenter/GlassSlider$Listener;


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

.field final synthetic val$cell:Ldev/flexy/controlcenter/Rows$SliderCell;

.field final synthetic val$p:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/Rows$SliderCell;Ldev/flexy/controlcenter/SettingsActivity;Landroid/content/SharedPreferences;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 142
    iput-object p1, p0, Ldev/flexy/controlcenter/Haptics$5;->val$cell:Ldev/flexy/controlcenter/Rows$SliderCell;

    iput-object p2, p0, Ldev/flexy/controlcenter/Haptics$5;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iput-object p3, p0, Ldev/flexy/controlcenter/Haptics$5;->val$p:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(IZ)V
    .registers 5

    .line 145
    iget-object v0, p0, Ldev/flexy/controlcenter/Haptics$5;->val$cell:Ldev/flexy/controlcenter/Rows$SliderCell;

    if-eqz v0, :cond_15

    iget-object v0, p0, Ldev/flexy/controlcenter/Haptics$5;->val$cell:Ldev/flexy/controlcenter/Rows$SliderCell;

    iget-object v0, v0, Ldev/flexy/controlcenter/Rows$SliderCell;->value:Landroid/widget/TextView;

    if-eqz v0, :cond_15

    iget-object v0, p0, Ldev/flexy/controlcenter/Haptics$5;->val$cell:Ldev/flexy/controlcenter/Rows$SliderCell;

    iget-object v0, v0, Ldev/flexy/controlcenter/Rows$SliderCell;->value:Landroid/widget/TextView;

    # invokes: Ldev/flexy/controlcenter/Haptics;->percent(I)Ljava/lang/String;
    invoke-static {p1}, Ldev/flexy/controlcenter/Haptics;->access$300(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 146
    :cond_15
    if-eqz p2, :cond_27

    .line 147
    iget-object p2, p0, Ldev/flexy/controlcenter/Haptics$5;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iget-object v0, p0, Ldev/flexy/controlcenter/Haptics$5;->val$p:Landroid/content/SharedPreferences;

    const-string v1, "haptic_strength"

    # invokes: Ldev/flexy/controlcenter/Haptics;->save(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;I)V
    invoke-static {p2, v0, v1, p1}, Ldev/flexy/controlcenter/Haptics;->access$000(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;I)V

    .line 148
    iget-object p1, p0, Ldev/flexy/controlcenter/Haptics$5;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iget-object p2, p0, Ldev/flexy/controlcenter/Haptics$5;->val$p:Landroid/content/SharedPreferences;

    # invokes: Ldev/flexy/controlcenter/Haptics;->tryIt(Landroid/content/Context;Landroid/content/SharedPreferences;)V
    invoke-static {p1, p2}, Ldev/flexy/controlcenter/Haptics;->access$200(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 150
    :cond_27
    return-void
.end method
