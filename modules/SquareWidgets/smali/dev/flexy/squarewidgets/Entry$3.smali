.class Ldev/flexy/squarewidgets/Entry$3;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "Entry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/squarewidgets/Entry;->hookHostClass(Ljava/lang/Class;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 148
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 5

    .prologue
    .line 161
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    instance-of v0, v0, Landroid/appwidget/AppWidgetHostView;

    if-nez v0, :cond_7

    .line 174
    :cond_6
    :goto_6
    return-void

    .line 162
    :cond_7
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    .line 163
    # getter for: Ldev/flexy/squarewidgets/Entry;->DESCRIBED:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Entry;->access$300()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    # getter for: Ldev/flexy/squarewidgets/Entry;->described:I
    invoke-static {}, Ldev/flexy/squarewidgets/Entry;->access$400()I

    move-result v1

    const/16 v2, 0xc

    if-ge v1, v2, :cond_6

    .line 164
    # invokes: Ldev/flexy/squarewidgets/Entry;->cellLayout(Landroid/view/View;)Landroid/view/ViewGroup;
    invoke-static {v0}, Ldev/flexy/squarewidgets/Entry;->access$500(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 167
    # getter for: Ldev/flexy/squarewidgets/Entry;->DESCRIBED:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Entry;->access$300()Ljava/util/Map;

    move-result-object v1

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    # operator++ for: Ldev/flexy/squarewidgets/Entry;->described:I
    invoke-static {}, Ldev/flexy/squarewidgets/Entry;->access$408()I

    .line 170
    :try_start_2f
    # invokes: Ldev/flexy/squarewidgets/Entry;->describe(Landroid/view/View;)Ljava/lang/String;
    invoke-static {v0}, Ldev/flexy/squarewidgets/Entry;->access$600(Landroid/view/View;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    # invokes: Ldev/flexy/squarewidgets/Entry;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v0, v1}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_37
    .catch Ljava/lang/Throwable; {:try_start_2f .. :try_end_37} :catch_38

    goto :goto_6

    .line 171
    :catch_38
    move-exception v0

    .line 172
    const-string v1, "describe widget"

    # invokes: Ldev/flexy/squarewidgets/Entry;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v1, v0}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6
.end method

.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 4

    .prologue
    .line 151
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    instance-of v0, v0, Landroid/appwidget/AppWidgetHostView;

    if-eqz v0, :cond_c

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_d

    .line 157
    :cond_c
    :goto_c
    return-void

    .line 153
    :cond_d
    :try_start_d
    # invokes: Ldev/flexy/squarewidgets/Entry;->square(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    invoke-static {p1}, Ldev/flexy/squarewidgets/Entry;->access$200(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_10} :catch_11

    goto :goto_c

    .line 154
    :catch_11
    move-exception v0

    .line 155
    const-string v1, "square widget"

    # invokes: Ldev/flexy/squarewidgets/Entry;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v1, v0}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c
.end method
