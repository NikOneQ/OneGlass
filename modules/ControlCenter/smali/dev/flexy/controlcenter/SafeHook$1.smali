.class Ldev/flexy/controlcenter/SafeHook$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "SafeHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/SafeHook;->before(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$b:Ldev/flexy/controlcenter/SafeHook$Body;

.field final synthetic val$what:Ljava/lang/String;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/SafeHook$Body;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 26
    iput-object p1, p0, Ldev/flexy/controlcenter/SafeHook$1;->val$b:Ldev/flexy/controlcenter/SafeHook$Body;

    iput-object p2, p0, Ldev/flexy/controlcenter/SafeHook$1;->val$what:Ljava/lang/String;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 4

    .prologue
    .line 30
    :try_start_0
    iget-object v0, p0, Ldev/flexy/controlcenter/SafeHook$1;->val$b:Ldev/flexy/controlcenter/SafeHook$Body;

    invoke-interface {v0, p1}, Ldev/flexy/controlcenter/SafeHook$Body;->run(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_6

    .line 34
    :goto_5
    return-void

    .line 31
    :catch_6
    move-exception v0

    .line 32
    iget-object v1, p0, Ldev/flexy/controlcenter/SafeHook$1;->val$what:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/SafeHook;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/SafeHook;->access$000(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5
.end method
