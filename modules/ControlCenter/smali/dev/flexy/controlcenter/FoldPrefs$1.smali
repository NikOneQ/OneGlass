.class Ldev/flexy/controlcenter/FoldPrefs$1;
.super Ljava/lang/Object;
.source "FoldPrefs.java"

# interfaces
.implements Ldev/flexy/controlcenter/GlassToggle$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/FoldPrefs;->addSection(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$prefs:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/content/SharedPreferences;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 90
    iput-object p1, p0, Ldev/flexy/controlcenter/FoldPrefs$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Ldev/flexy/controlcenter/FoldPrefs$1;->val$prefs:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .registers 5

    .line 93
    iget-object v0, p0, Ldev/flexy/controlcenter/FoldPrefs$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Ldev/flexy/controlcenter/FoldPrefs$1;->val$prefs:Landroid/content/SharedPreferences;

    const-string v2, "fold_switch"

    # invokes: Ldev/flexy/controlcenter/FoldPrefs;->set(Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/String;Z)V
    invoke-static {v0, v1, v2, p1}, Ldev/flexy/controlcenter/FoldPrefs;->access$000(Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/String;Z)V

    .line 94
    return-void
.end method
