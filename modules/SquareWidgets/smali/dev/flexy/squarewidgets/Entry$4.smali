.class Ldev/flexy/squarewidgets/Entry$4;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "Entry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/squarewidgets/Entry;->hookGridClass(Ljava/lang/Class;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 192
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 10

    .prologue
    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v7, 0x1

    .line 195
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_a

    .line 246
    :cond_9
    :goto_9
    return-void

    .line 196
    :cond_a
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    .line 198
    :try_start_e
    instance-of v1, v0, Landroid/appwidget/AppWidgetHostView;

    if-eqz v1, :cond_ed

    .line 199
    # getter for: Ldev/flexy/squarewidgets/Entry;->FRAME:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Entry;->access$700()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 200
    if-eqz v1, :cond_9

    # invokes: Ldev/flexy/squarewidgets/Entry;->cellLayout(Landroid/view/View;)Landroid/view/ViewGroup;
    invoke-static {v0}, Ldev/flexy/squarewidgets/Entry;->access$500(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v2

    if-eqz v2, :cond_9

    .line 201
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 202
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v5, 0x1

    aget-object v2, v2, v5

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 203
    const/4 v2, 0x4

    aget v2, v1, v2

    if-ne v2, v7, :cond_d7

    array-length v2, v1

    const/4 v6, 0x6

    if-le v2, v6, :cond_d7

    .line 206
    invoke-virtual {v0}, Landroid/view/View;->getScaleX()F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_c3

    invoke-virtual {v0}, Landroid/view/View;->getScaleX()F

    move-result v2

    move v5, v2

    .line 207
    :goto_51
    invoke-virtual {v0}, Landroid/view/View;->getScaleY()F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_c5

    invoke-virtual {v0}, Landroid/view/View;->getScaleY()F

    move-result v2

    move v3, v2

    .line 208
    :goto_5f
    invoke-virtual {v0}, Landroid/view/View;->isPivotSet()Z

    move-result v2

    if-eqz v2, :cond_c7

    invoke-virtual {v0}, Landroid/view/View;->getPivotX()F

    move-result v2

    .line 209
    :goto_69
    invoke-virtual {v0}, Landroid/view/View;->isPivotSet()Z

    move-result v6

    if-eqz v6, :cond_cf

    invoke-virtual {v0}, Landroid/view/View;->getPivotY()F

    move-result v0

    .line 210
    :goto_73
    const/4 v6, 0x5

    aget v6, v1, v6

    int-to-float v6, v6

    sub-float v5, v4, v5

    mul-float/2addr v2, v5

    sub-float v2, v6, v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 211
    const/4 v5, 0x6

    aget v5, v1, v5

    int-to-float v5, v5

    sub-float v3, v4, v3

    mul-float/2addr v0, v3

    sub-float v0, v5, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 219
    :goto_8d
    iget-object v3, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    .line 220
    iget-object v3, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v4, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    .line 221
    iget-object v3, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v4, 0x2

    const/4 v5, 0x2

    aget v5, v1, v5

    add-int/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v3, v4

    .line 222
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x3

    const/4 v4, 0x3

    aget v1, v1, v4

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v3
    :try_end_b9
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_b9} :catch_bb

    goto/16 :goto_9

    .line 243
    :catch_bb
    move-exception v0

    .line 244
    const-string v1, "place widget"

    # invokes: Ldev/flexy/squarewidgets/Entry;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v1, v0}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_9

    :cond_c3
    move v5, v4

    .line 206
    goto :goto_51

    :cond_c5
    move v3, v4

    .line 207
    goto :goto_5f

    .line 208
    :cond_c7
    const/4 v2, 0x2

    :try_start_c8
    aget v2, v1, v2

    int-to-float v2, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v2, v6

    goto :goto_69

    .line 209
    :cond_cf
    const/4 v0, 0x3

    aget v0, v1, v0

    int-to-float v0, v0

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v0, v6

    goto :goto_73

    .line 212
    :cond_d7
    const/4 v0, 0x4

    aget v0, v1, v0

    if-ne v0, v7, :cond_e3

    .line 213
    const/4 v0, 0x0

    aget v2, v1, v0

    .line 214
    const/4 v0, 0x1

    aget v0, v1, v0

    goto :goto_8d

    .line 216
    :cond_e3
    const/4 v0, 0x0

    aget v0, v1, v0

    add-int v2, v3, v0

    .line 217
    const/4 v0, 0x1

    aget v0, v1, v0

    add-int/2addr v0, v5

    goto :goto_8d

    .line 225
    :cond_ed
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 226
    if-eqz v1, :cond_16b

    invoke-interface {v1}, Landroid/view/ViewParent;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "HotseatCellLayout"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_16b

    .line 227
    # invokes: Ldev/flexy/squarewidgets/Entry;->dockPlace(Landroid/view/View;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)[I
    invoke-static {v0, p1}, Ldev/flexy/squarewidgets/Entry;->access$800(Landroid/view/View;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)[I

    move-result-object v1

    .line 228
    if-eqz v1, :cond_9

    .line 229
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v4, 0x0

    aget-object v0, v0, v4

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v4, 0x0

    aget v4, v1, v4

    sub-int/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v3

    .line 230
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x2

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v4, 0x2

    aget-object v0, v0, v4

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v4, 0x0

    aget v4, v1, v4

    sub-int/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v3

    .line 231
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x1

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v4, 0x1

    aget-object v0, v0, v4

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v4, 0x1

    aget v4, v1, v4

    sub-int/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v3

    .line 232
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x3

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v4, 0x3

    aget-object v0, v0, v4

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v4, 0x1

    aget v1, v1, v4

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v3

    goto/16 :goto_9

    .line 235
    :cond_16b
    if-eqz v1, :cond_9

    invoke-interface {v1}, Landroid/view/ViewParent;->getClass()Ljava/lang/Class;

    move-result-object v1

    # invokes: Ldev/flexy/squarewidgets/Entry;->isHomeGrid(Ljava/lang/Class;)Z
    invoke-static {v1}, Ldev/flexy/squarewidgets/Entry;->access$900(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 236
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    # invokes: Ldev/flexy/squarewidgets/Entry;->evenRows(Landroid/view/View;I)I
    invoke-static {v0, v1}, Ldev/flexy/squarewidgets/Entry;->access$1000(Landroid/view/View;I)I

    move-result v2

    .line 237
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x0

    aget-object v1, v1, v3

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v4, 0x2

    aget-object v1, v1, v4

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    # invokes: Ldev/flexy/squarewidgets/Entry;->evenCols(Landroid/view/View;II)I
    invoke-static {v0, v3, v1}, Ldev/flexy/squarewidgets/Entry;->access$1100(Landroid/view/View;II)I

    move-result v1

    .line 238
    if-nez v2, :cond_1a4

    if-eqz v1, :cond_9

    .line 239
    :cond_1a4
    iget-object v3, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v5, 0x0

    aget-object v0, v0, v5

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v4

    .line 240
    iget-object v3, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v4, 0x2

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v5, 0x2

    aget-object v0, v0, v5

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v4

    .line 241
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x1

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v4, 0x1

    aget-object v0, v0, v4

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v3

    .line 242
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x3

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v4, 0x3

    aget-object v0, v0, v4

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v3
    :try_end_1f8
    .catch Ljava/lang/Throwable; {:try_start_c8 .. :try_end_1f8} :catch_bb

    goto/16 :goto_9
.end method
