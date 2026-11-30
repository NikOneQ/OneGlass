.class Ldev/flexy/squarewidgets/Entry$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "Entry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/squarewidgets/Entry;->handleLoadPackage(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/squarewidgets/Entry;


# direct methods
.method constructor <init>(Ldev/flexy/squarewidgets/Entry;)V
    .registers 2

    .prologue
    .line 66
    iput-object p1, p0, Ldev/flexy/squarewidgets/Entry$1;->this$0:Ldev/flexy/squarewidgets/Entry;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 4

    .prologue
    .line 70
    :try_start_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    # invokes: Ldev/flexy/squarewidgets/Entry;->hookHostClass(Ljava/lang/Class;)V
    invoke-static {v0}, Ldev/flexy/squarewidgets/Entry;->access$000(Ljava/lang/Class;)V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_9} :catch_a

    .line 74
    :goto_9
    return-void

    .line 71
    :catch_a
    move-exception v0

    .line 72
    const-string v1, "host class"

    # invokes: Ldev/flexy/squarewidgets/Entry;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v1, v0}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_9
.end method
