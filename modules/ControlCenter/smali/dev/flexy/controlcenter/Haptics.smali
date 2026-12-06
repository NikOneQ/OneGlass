.class final Ldev/flexy/controlcenter/Haptics;
.super Ljava/lang/Object;
.source "Haptics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/Haptics$Text;
    }
.end annotation


# static fields
.field static final ACTION_TRY:Ljava/lang/String; = "dev.flexy.controlcenter.HAPTIC_TRY"

.field static final EXTRA_STRENGTH:Ljava/lang/String; = "strength"

.field static final EXTRA_STYLE:Ljava/lang/String; = "style"

.field static final ON:Ljava/lang/String; = "haptic_on"

.field static final PAGE:Ljava/lang/String; = "haptics"

.field static final PATH:Ljava/lang/String; = "/haptic"

.field private static final PREFS:Ljava/lang/String; = "controlcenter"

.field private static final ROW_COLOR:I = -0xd2ab

.field private static final SETTINGS:Landroid/net/Uri;

.field static final STRENGTH:Ljava/lang/String; = "haptic_strength"

.field static final STRENGTH_DEFAULT:I = 0x64

.field static final STRENGTH_MAX:I = 0xc8

.field static final STRENGTH_MIN:I = 0xa

.field static final STYLE:Ljava/lang/String; = "haptic_style"

.field static final STYLE_CLICK:I = 0x1

.field static final STYLE_PAGE:I = 0x0

.field static final STYLE_TICK:I = 0x2

.field static final TOUCH:Ljava/lang/String; = "haptic_touch"

.field private static mainValue:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 41
    const-string v0, "content://dev.flexy.controlcenter.settings"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Haptics;->SETTINGS:Landroid/net/Uri;

    .line 44
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/Haptics;->mainValue:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;I)V
    .registers 4

    .line 23
    invoke-static {p0, p1, p2, p3}, Ldev/flexy/controlcenter/Haptics;->save(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 23
    sget-object v0, Ldev/flexy/controlcenter/Haptics;->mainValue:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$200(Landroid/content/Context;Landroid/content/SharedPreferences;)V
    .registers 2

    .line 23
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Haptics;->tryIt(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    return-void
.end method

.method static synthetic access$300(I)Ljava/lang/String;
    .registers 1

    .line 23
    invoke-static {p0}, Ldev/flexy/controlcenter/Haptics;->percent(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static build(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows;Ldev/flexy/controlcenter/Page;)Z
    .registers 16

    .line 111
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/NcIcons;->build(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows;Ldev/flexy/controlcenter/Page;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 112
    :cond_8
    const/4 v0, 0x0

    if-eqz p2, :cond_e5

    const-string v2, "haptics"

    iget-object v3, p2, Ldev/flexy/controlcenter/Page;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_17

    goto/16 :goto_e5

    .line 113
    :cond_17
    invoke-static {p1}, Ldev/flexy/controlcenter/Haptics;->text(Ldev/flexy/controlcenter/Rows;)Ldev/flexy/controlcenter/Haptics$Text;

    move-result-object v2

    .line 114
    const-string v3, "controlcenter"

    invoke-virtual {p0, v3, v0}, Ldev/flexy/controlcenter/SettingsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 115
    iget-object p2, p2, Ldev/flexy/controlcenter/Page;->content:Landroid/widget/LinearLayout;

    .line 117
    iget-object v4, v2, Ldev/flexy/controlcenter/Haptics$Text;->intro:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {p1, p2, v5, v4}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v4

    .line 118
    iget-object v7, v4, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    iget-object v8, v2, Ldev/flexy/controlcenter/Haptics$Text;->vibration:Ljava/lang/String;

    const-string v4, "haptic_on"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-eqz v4, :cond_38

    move v10, v1

    goto :goto_39

    :cond_38
    move v10, v0

    :goto_39
    new-instance v11, Ldev/flexy/controlcenter/Haptics$3;

    invoke-direct {v11, p0, v3, v2}, Ldev/flexy/controlcenter/Haptics$3;-><init>(Ldev/flexy/controlcenter/SettingsActivity;Landroid/content/SharedPreferences;Ldev/flexy/controlcenter/Haptics$Text;)V

    const/4 v9, 0x0

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Ldev/flexy/controlcenter/Rows;->toggleRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;ZLdev/flexy/controlcenter/GlassToggle$Listener;)Ldev/flexy/controlcenter/Rows$Row;

    .line 129
    iget-object v4, v2, Ldev/flexy/controlcenter/Haptics$Text;->feelHeader:Ljava/lang/String;

    iget-object v6, v2, Ldev/flexy/controlcenter/Haptics$Text;->feelFooter:Ljava/lang/String;

    invoke-virtual {p1, p2, v4, v6}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v4

    .line 130
    new-instance v6, Ldev/flexy/controlcenter/GlassSegmented;

    iget-object v7, p1, Ldev/flexy/controlcenter/Rows;->ui:Ldev/flexy/controlcenter/Ui;

    iget-object v8, v2, Ldev/flexy/controlcenter/Haptics$Text;->stylePage:Ljava/lang/String;

    iget-object v9, v2, Ldev/flexy/controlcenter/Haptics$Text;->styleClick:Ljava/lang/String;

    iget-object v10, v2, Ldev/flexy/controlcenter/Haptics$Text;->styleTick:Ljava/lang/String;

    filled-new-array {v8, v9, v10}, [Ljava/lang/String;

    move-result-object v8

    .line 132
    const-string v9, "haptic_style"

    invoke-interface {v3, v9, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    const/4 v10, 0x2

    invoke-static {v9, v0, v10}, Ldev/flexy/controlcenter/Haptics;->clamp(III)I

    move-result v9

    invoke-direct {v6, v7, v8, v9}, Ldev/flexy/controlcenter/GlassSegmented;-><init>(Ldev/flexy/controlcenter/Ui;[Ljava/lang/String;I)V

    .line 133
    iget-object v7, v2, Ldev/flexy/controlcenter/Haptics$Text;->feelHeader:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ldev/flexy/controlcenter/GlassSegmented;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 134
    new-instance v7, Ldev/flexy/controlcenter/Haptics$4;

    invoke-direct {v7, p0, v3}, Ldev/flexy/controlcenter/Haptics$4;-><init>(Ldev/flexy/controlcenter/SettingsActivity;Landroid/content/SharedPreferences;)V

    invoke-virtual {v6, v7}, Ldev/flexy/controlcenter/GlassSegmented;->setListener(Ldev/flexy/controlcenter/GlassSegmented$Listener;)V

    .line 141
    iget-object v7, v4, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    invoke-virtual {p1, v7, v6}, Ldev/flexy/controlcenter/Rows;->cell(Ldev/flexy/controlcenter/Rows$Card;Landroid/view/View;)Landroid/widget/LinearLayout;

    .line 142
    new-instance v6, Ldev/flexy/controlcenter/GlassSlider;

    iget-object v7, p1, Ldev/flexy/controlcenter/Rows;->ui:Ldev/flexy/controlcenter/Ui;

    .line 143
    const-string v8, "haptic_strength"

    const/16 v9, 0x64

    invoke-interface {v3, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v10

    const/16 v11, 0xa

    const/16 v12, 0xc8

    invoke-static {v10, v11, v12}, Ldev/flexy/controlcenter/Haptics;->clamp(III)I

    move-result v10

    invoke-direct {v6, v7, v11, v12, v10}, Ldev/flexy/controlcenter/GlassSlider;-><init>(Ldev/flexy/controlcenter/Ui;III)V

    .line 144
    iget-object v4, v4, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    iget-object v7, v2, Ldev/flexy/controlcenter/Haptics$Text;->strength:Ljava/lang/String;

    invoke-virtual {p1, v4, v7, v6}, Ldev/flexy/controlcenter/Rows;->sliderCell(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ldev/flexy/controlcenter/GlassSlider;)Ldev/flexy/controlcenter/Rows$SliderCell;

    move-result-object v4

    .line 145
    if-eqz v4, :cond_ab

    iget-object v7, v4, Ldev/flexy/controlcenter/Rows$SliderCell;->value:Landroid/widget/TextView;

    if-eqz v7, :cond_ab

    .line 146
    iget-object v7, v4, Ldev/flexy/controlcenter/Rows$SliderCell;->value:Landroid/widget/TextView;

    invoke-interface {v3, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    invoke-static {v8}, Ldev/flexy/controlcenter/Haptics;->percent(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 148
    :cond_ab
    new-instance v7, Ldev/flexy/controlcenter/Haptics$5;

    invoke-direct {v7, v4, p0, v3}, Ldev/flexy/controlcenter/Haptics$5;-><init>(Ldev/flexy/controlcenter/Rows$SliderCell;Ldev/flexy/controlcenter/SettingsActivity;Landroid/content/SharedPreferences;)V

    invoke-virtual {v6, v7}, Ldev/flexy/controlcenter/GlassSlider;->setListener(Ldev/flexy/controlcenter/GlassSlider$Listener;)V

    .line 159
    iget-object v4, v2, Ldev/flexy/controlcenter/Haptics$Text;->touchFooter:Ljava/lang/String;

    invoke-virtual {p1, p2, v5, v4}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v4

    .line 160
    iget-object v7, v4, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    iget-object v8, v2, Ldev/flexy/controlcenter/Haptics$Text;->touch:Ljava/lang/String;

    const-string v4, "haptic_touch"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-eqz v4, :cond_c7

    move v10, v1

    goto :goto_c8

    :cond_c7
    move v10, v0

    :goto_c8
    new-instance v11, Ldev/flexy/controlcenter/Haptics$6;

    invoke-direct {v11, p0, v3}, Ldev/flexy/controlcenter/Haptics$6;-><init>(Ldev/flexy/controlcenter/SettingsActivity;Landroid/content/SharedPreferences;)V

    const/4 v9, 0x0

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Ldev/flexy/controlcenter/Rows;->toggleRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;ZLdev/flexy/controlcenter/GlassToggle$Listener;)Ldev/flexy/controlcenter/Rows$Row;

    .line 168
    iget-object v4, v2, Ldev/flexy/controlcenter/Haptics$Text;->tryFooter:Ljava/lang/String;

    invoke-virtual {p1, p2, v5, v4}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object p2

    .line 169
    iget-object p2, p2, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    iget-object v2, v2, Ldev/flexy/controlcenter/Haptics$Text;->tryIt:Ljava/lang/String;

    new-instance v4, Ldev/flexy/controlcenter/Haptics$7;

    invoke-direct {v4, p0, v3}, Ldev/flexy/controlcenter/Haptics$7;-><init>(Ldev/flexy/controlcenter/SettingsActivity;Landroid/content/SharedPreferences;)V

    invoke-virtual {p1, p2, v2, v0, v4}, Ldev/flexy/controlcenter/Rows;->actionRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    .line 175
    return v1

    .line 112
    :cond_e5
    :goto_e5
    return v0
.end method

.method private static clamp(III)I
    .registers 3

    .line 199
    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static mainRow(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows;Landroid/widget/LinearLayout;)V
    .registers 16

    .line 85
    invoke-static {p1}, Ldev/flexy/controlcenter/Haptics;->text(Ldev/flexy/controlcenter/Rows;)Ldev/flexy/controlcenter/Haptics$Text;

    move-result-object v0

    .line 86
    const-string v1, "controlcenter"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Ldev/flexy/controlcenter/SettingsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 87
    const/4 v3, 0x0

    invoke-virtual {p1, p2, v3, v3}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v4

    .line 88
    iget-object v6, v4, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    iget-object v9, v0, Ldev/flexy/controlcenter/Haptics$Text;->title:Ljava/lang/String;

    .line 89
    const-string v4, "haptic_on"

    const/4 v12, 0x1

    invoke-interface {v1, v4, v12}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-eqz v4, :cond_20

    iget-object v4, v0, Ldev/flexy/controlcenter/Haptics$Text;->on:Ljava/lang/String;

    goto :goto_22

    :cond_20
    iget-object v4, v0, Ldev/flexy/controlcenter/Haptics$Text;->off:Ljava/lang/String;

    :goto_22
    move-object v10, v4

    new-instance v11, Ldev/flexy/controlcenter/Haptics$1;

    invoke-direct {v11, p0}, Ldev/flexy/controlcenter/Haptics$1;-><init>(Ldev/flexy/controlcenter/SettingsActivity;)V

    .line 88
    const v7, -0xd2ab

    const-string v8, "speaker"

    move-object v5, p1

    invoke-virtual/range {v5 .. v11}, Ldev/flexy/controlcenter/Rows;->navRow(Ldev/flexy/controlcenter/Rows$Card;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object v4

    .line 95
    new-instance v5, Ljava/lang/ref/WeakReference;

    if-eqz v4, :cond_39

    iget-object v4, v4, Ldev/flexy/controlcenter/Rows$Row;->value:Landroid/widget/TextView;

    goto :goto_3a

    :cond_39
    move-object v4, v3

    :goto_3a
    invoke-direct {v5, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v5, Ldev/flexy/controlcenter/Haptics;->mainValue:Ljava/lang/ref/WeakReference;

    .line 97
    iget-object v4, v0, Ldev/flexy/controlcenter/Haptics$Text;->centerFooter:Ljava/lang/String;

    invoke-virtual {p1, p2, v3, v4}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object p2

    .line 98
    iget-object v4, p2, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    iget-object v5, v0, Ldev/flexy/controlcenter/Haptics$Text;->center:Ljava/lang/String;

    const-string v0, "notif_center"

    invoke-interface {v1, v0, v12}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_53

    move v7, v12

    goto :goto_54

    :cond_53
    move v7, v2

    :goto_54
    new-instance v8, Ldev/flexy/controlcenter/Haptics$2;

    invoke-direct {v8, p0}, Ldev/flexy/controlcenter/Haptics$2;-><init>(Ldev/flexy/controlcenter/SettingsActivity;)V

    const/4 v6, 0x0

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Ldev/flexy/controlcenter/Rows;->toggleRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;ZLdev/flexy/controlcenter/GlassToggle$Listener;)Ldev/flexy/controlcenter/Rows$Row;

    .line 107
    iget-object p2, p2, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/NcIcons;->mainRow(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows;Ldev/flexy/controlcenter/Rows$Card;)V

    .line 108
    return-void
.end method

.method private static percent(I)Ljava/lang/String;
    .registers 3

    .line 203
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%d %%"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static query(Landroid/content/Context;Landroid/net/Uri;)Landroid/database/Cursor;
    .registers 11

    .line 52
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NcIcons;->query(Landroid/content/Context;Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object v0

    .line 53
    if-eqz v0, :cond_7

    return-object v0

    .line 54
    :cond_7
    if-eqz p1, :cond_71

    const-string v0, "/haptic"

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_16

    goto :goto_71

    .line 55
    :cond_16
    new-instance p1, Landroid/database/MatrixCursor;

    const-string v0, "haptic_on"

    const-string v1, "haptic_style"

    const-string v2, "haptic_strength"

    const-string v3, "haptic_touch"

    const-string v4, "notif_center"

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v5

    invoke-direct {p1, v5}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 57
    nop

    .line 58
    nop

    .line 59
    nop

    .line 60
    nop

    .line 61
    nop

    .line 63
    const/16 v5, 0x64

    const/4 v6, 0x0

    const/4 v7, 0x1

    :try_start_32
    const-string v8, "controlcenter"

    invoke-virtual {p0, v8, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 64
    invoke-interface {p0, v0, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_3c
    .catchall {:try_start_32 .. :try_end_3c} :catchall_52

    .line 65
    :try_start_3c
    invoke-interface {p0, v1, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 66
    invoke-interface {p0, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 67
    invoke-interface {p0, v3, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1
    :try_end_48
    .catchall {:try_start_3c .. :try_end_48} :catchall_4f

    .line 68
    :try_start_48
    invoke-interface {p0, v4, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7
    :try_end_4c
    .catchall {:try_start_48 .. :try_end_4c} :catchall_4d

    .line 71
    goto :goto_55

    .line 69
    :catchall_4d
    move-exception p0

    goto :goto_55

    :catchall_4f
    move-exception p0

    move v1, v7

    goto :goto_55

    :catchall_52
    move-exception p0

    move v0, v7

    move v1, v0

    .line 72
    :goto_55
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p0, v0, v2, v1, v3}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 73
    return-object p1

    .line 54
    :cond_71
    :goto_71
    const/4 p0, 0x0

    return-object p0
.end method

.method private static save(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;I)V
    .registers 4

    .line 179
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 181
    :try_start_b
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object p1, Ldev/flexy/controlcenter/Haptics;->SETTINGS:Landroid/net/Uri;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_15
    .catchall {:try_start_b .. :try_end_15} :catchall_16

    .line 184
    goto :goto_17

    .line 182
    :catchall_16
    move-exception p0

    .line 185
    :goto_17
    return-void
.end method

.method private static text(Ldev/flexy/controlcenter/Rows;)Ldev/flexy/controlcenter/Haptics$Text;
    .registers 4

    .line 214
    nop

    .line 216
    const/4 v0, 0x0

    :try_start_2
    iget-object p0, p0, Ldev/flexy/controlcenter/Rows;->ui:Ldev/flexy/controlcenter/Ui;

    iget-object p0, p0, Ldev/flexy/controlcenter/Ui;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    .line 217
    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0
    :try_end_1a
    .catchall {:try_start_2 .. :try_end_1a} :catchall_1b

    .line 220
    goto :goto_1e

    .line 218
    :catchall_1b
    move-exception p0

    const-string p0, "en"

    .line 221
    :goto_1e
    new-instance v1, Ldev/flexy/controlcenter/Haptics$Text;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/Haptics$Text;-><init>(Ldev/flexy/controlcenter/Haptics$1;)V

    .line 222
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_20c

    :cond_2b
    goto :goto_67

    :sswitch_2c
    const-string v2, "ru"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    goto :goto_68

    :sswitch_35
    const-string v0, "pt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    const/4 v0, 0x2

    goto :goto_68

    :sswitch_3f
    const-string v0, "in"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    const/4 v0, 0x3

    goto :goto_68

    :sswitch_49
    const-string v0, "id"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    const/4 v0, 0x4

    goto :goto_68

    :sswitch_53
    const-string v0, "es"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    const/4 v0, 0x1

    goto :goto_68

    :sswitch_5d
    const-string v0, "ar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    const/4 v0, 0x5

    goto :goto_68

    :goto_67
    const/4 v0, -0x1

    :goto_68
    const-string p0, "P\u00e1gina"

    packed-switch v0, :pswitch_data_226

    .line 330
    const-string p0, "Vibration"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->title:Ljava/lang/String;

    .line 331
    const-string p0, "On"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->on:Ljava/lang/String;

    .line 332
    const-string p0, "Off"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->off:Ljava/lang/String;

    .line 333
    const-string p0, "Vibrate When Paging"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->vibration:Ljava/lang/String;

    .line 334
    const-string p0, "A light touch each time the column on the right picks another page."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->intro:Ljava/lang/String;

    .line 335
    const-string p0, "Feel"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->feelHeader:Ljava/lang/String;

    .line 336
    const-string p0, "Page: a soft swell, like turning a book\'s page. Click: one short tap. Tick: the lightest."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->feelFooter:Ljava/lang/String;

    .line 338
    const-string p0, "Page"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->stylePage:Ljava/lang/String;

    .line 339
    const-string p0, "Click"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->styleClick:Ljava/lang/String;

    .line 340
    const-string p0, "Tick"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->styleTick:Ljava/lang/String;

    .line 341
    const-string p0, "Strength"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->strength:Ljava/lang/String;

    .line 342
    const-string p0, "On Touching the Column"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->touch:Ljava/lang/String;

    .line 343
    const-string p0, "At once as the finger lands on the column, on the page already shown as well (the heart as the panel opens)."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->touchFooter:Ljava/lang/String;

    .line 345
    const-string p0, "Try"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->tryIt:Ljava/lang/String;

    .line 346
    const-string p0, "One UI\'s vibration intensity also scales it."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->tryFooter:Ljava/lang/String;

    .line 347
    const-string p0, "iOS Notification Center"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->center:Ljava/lang/String;

    .line 348
    const-string p0, "The notification panel as iOS 26\'s Notification Center: the time and date, Priority and Recent, the player and glass cards. Turn it off for One UI\'s notifications."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->centerFooter:Ljava/lang/String;

    goto/16 :goto_20b

    .line 309
    :pswitch_b3
    const-string p0, "\u0627\u0644\u0627\u0647\u062a\u0632\u0627\u0632"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->title:Ljava/lang/String;

    .line 310
    const-string p0, "\u062a\u0634\u063a\u064a\u0644"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->on:Ljava/lang/String;

    .line 311
    const-string p0, "\u0625\u064a\u0642\u0627\u0641"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->off:Ljava/lang/String;

    .line 312
    const-string p0, "\u0627\u0644\u0627\u0647\u062a\u0632\u0627\u0632 \u0639\u0646\u062f \u062a\u0642\u0644\u064a\u0628 \u0627\u0644\u0635\u0641\u062d\u0627\u062a"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->vibration:Ljava/lang/String;

    .line 313
    const-string p0, "\u0644\u0645\u0633\u0629 \u0627\u0647\u062a\u0632\u0627\u0632 \u0643\u0644\u0645\u0627 \u0627\u062e\u062a\u0627\u0631 \u0627\u0644\u0639\u0645\u0648\u062f \u0639\u0644\u0649 \u0627\u0644\u064a\u0645\u064a\u0646 \u0635\u0641\u062d\u0629 \u0623\u062e\u0631\u0649."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->intro:Ljava/lang/String;

    .line 314
    const-string p0, "\u0627\u0644\u0627\u0633\u062a\u062c\u0627\u0628\u0629"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->feelHeader:Ljava/lang/String;

    .line 315
    const-string p0, "\u0635\u0641\u062d\u0629: \u0645\u0648\u062c\u0629 \u0646\u0627\u0639\u0645\u0629 \u0645\u062b\u0644 \u062a\u0642\u0644\u064a\u0628 \u0635\u0641\u062d\u0629 \u0643\u062a\u0627\u0628. \u0646\u0642\u0631\u0629: \u0644\u0645\u0633\u0629 \u0642\u0635\u064a\u0631\u0629. \u062a\u0643\u0629: \u0627\u0644\u0623\u062e\u0641."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->feelFooter:Ljava/lang/String;

    .line 317
    const-string p0, "\u0635\u0641\u062d\u0629"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->stylePage:Ljava/lang/String;

    .line 318
    const-string p0, "\u0646\u0642\u0631\u0629"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->styleClick:Ljava/lang/String;

    .line 319
    const-string p0, "\u062a\u0643\u0629"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->styleTick:Ljava/lang/String;

    .line 320
    const-string p0, "\u0627\u0644\u0642\u0648\u0629"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->strength:Ljava/lang/String;

    .line 321
    const-string p0, "\u0639\u0646\u062f \u0644\u0645\u0633 \u0627\u0644\u0639\u0645\u0648\u062f"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->touch:Ljava/lang/String;

    .line 322
    const-string p0, "\u064a\u0633\u062a\u062c\u064a\u0628 \u0628\u0645\u062c\u0631\u062f \u0623\u0646 \u064a\u0644\u0645\u0633 \u0627\u0644\u0625\u0635\u0628\u0639 \u0627\u0644\u0639\u0645\u0648\u062f\u060c \u062d\u062a\u0649 \u0641\u064a \u0627\u0644\u0635\u0641\u062d\u0629 \u0627\u0644\u062d\u0627\u0644\u064a\u0629 (\u0627\u0644\u0642\u0644\u0628 \u0639\u0646\u062f \u0641\u062a\u062d \u0627\u0644\u0644\u0648\u062d\u0629)."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->touchFooter:Ljava/lang/String;

    .line 324
    const-string p0, "\u062a\u062c\u0631\u0628\u0629"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->tryIt:Ljava/lang/String;

    .line 325
    const-string p0, "\u0642\u0648\u0629 \u0627\u0644\u0627\u0647\u062a\u0632\u0627\u0632 \u0641\u064a \u0625\u0639\u062f\u0627\u062f\u0627\u062a One UI \u062a\u0624\u062b\u0631 \u0623\u064a\u0636\u064b\u0627."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->tryFooter:Ljava/lang/String;

    .line 326
    const-string p0, "\u0645\u0631\u0643\u0632 \u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a iOS"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->center:Ljava/lang/String;

    .line 327
    const-string p0, "\u0644\u0648\u062d\u0629 \u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a \u0645\u062b\u0644 iOS 26: \u0627\u0644\u0648\u0642\u062a \u0648\u0627\u0644\u062a\u0627\u0631\u064a\u062e \u0648\u00ab\u0627\u0644\u0623\u0648\u0644\u0648\u064a\u0629\u00bb \u0648\u00ab\u0627\u0644\u0623\u062d\u062f\u062b\u00bb \u0648\u0627\u0644\u0645\u0634\u063a\u0644 \u0648\u0628\u0637\u0627\u0642\u0627\u062a \u0632\u062c\u0627\u062c\u064a\u0629. \u0623\u0648\u0642\u0641\u0647 \u0644\u0644\u0639\u0648\u062f\u0629 \u0625\u0644\u0649 One UI."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->centerFooter:Ljava/lang/String;

    .line 328
    goto/16 :goto_20b

    .line 288
    :pswitch_f9
    const-string p0, "Getaran"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->title:Ljava/lang/String;

    .line 289
    const-string p0, "Aktif"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->on:Ljava/lang/String;

    .line 290
    const-string p0, "Nonaktif"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->off:Ljava/lang/String;

    .line 291
    const-string p0, "Getar saat ganti halaman"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->vibration:Ljava/lang/String;

    .line 292
    const-string p0, "Sentuhan getar setiap kali kolom di kanan memilih halaman lain."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->intro:Ljava/lang/String;

    .line 293
    const-string p0, "Respons"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->feelHeader:Ljava/lang/String;

    .line 294
    const-string p0, "Halaman: gelombang lembut, seperti membalik halaman buku. Klik: satu ketukan pendek. Tik: yang paling ringan."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->feelFooter:Ljava/lang/String;

    .line 296
    const-string p0, "Halaman"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->stylePage:Ljava/lang/String;

    .line 297
    const-string p0, "Klik"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->styleClick:Ljava/lang/String;

    .line 298
    const-string p0, "Tik"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->styleTick:Ljava/lang/String;

    .line 299
    const-string p0, "Kekuatan"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->strength:Ljava/lang/String;

    .line 300
    const-string p0, "Saat menyentuh kolom"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->touch:Ljava/lang/String;

    .line 301
    const-string p0, "Merespons begitu jari menyentuh kolom, juga di halaman yang sedang tampil (hati saat panel dibuka)."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->touchFooter:Ljava/lang/String;

    .line 303
    const-string p0, "Coba"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->tryIt:Ljava/lang/String;

    .line 304
    const-string p0, "Kekuatan getar di pengaturan One UI juga berpengaruh."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->tryFooter:Ljava/lang/String;

    .line 305
    const-string p0, "Pusat Notifikasi iOS"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->center:Ljava/lang/String;

    .line 306
    const-string p0, "Panel notifikasi seperti iOS 26: jam dan tanggal, \u00abPrioritas\u00bb dan \u00abTerbaru\u00bb, pemutar, dan kartu kaca. Matikan untuk kembali ke One UI."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->centerFooter:Ljava/lang/String;

    .line 307
    goto/16 :goto_20b

    .line 266
    :pswitch_13f
    const-string v0, "Vibra\u00e7\u00e3o"

    iput-object v0, v1, Ldev/flexy/controlcenter/Haptics$Text;->title:Ljava/lang/String;

    .line 267
    const-string v0, "Sim"

    iput-object v0, v1, Ldev/flexy/controlcenter/Haptics$Text;->on:Ljava/lang/String;

    .line 268
    const-string v0, "N\u00e3o"

    iput-object v0, v1, Ldev/flexy/controlcenter/Haptics$Text;->off:Ljava/lang/String;

    .line 269
    const-string v0, "Vibrar ao trocar de p\u00e1gina"

    iput-object v0, v1, Ldev/flexy/controlcenter/Haptics$Text;->vibration:Ljava/lang/String;

    .line 270
    const-string v0, "Um toque cada vez que a coluna \u00e0 direita escolhe outra p\u00e1gina."

    iput-object v0, v1, Ldev/flexy/controlcenter/Haptics$Text;->intro:Ljava/lang/String;

    .line 271
    const-string v0, "Resposta"

    iput-object v0, v1, Ldev/flexy/controlcenter/Haptics$Text;->feelHeader:Ljava/lang/String;

    .line 272
    const-string v0, "P\u00e1gina: uma onda suave, como virar a folha de um livro. Clique: um toque curto. Tique: o mais leve."

    iput-object v0, v1, Ldev/flexy/controlcenter/Haptics$Text;->feelFooter:Ljava/lang/String;

    .line 274
    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->stylePage:Ljava/lang/String;

    .line 275
    const-string p0, "Clique"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->styleClick:Ljava/lang/String;

    .line 276
    const-string p0, "Tique"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->styleTick:Ljava/lang/String;

    .line 277
    const-string p0, "Intensidade"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->strength:Ljava/lang/String;

    .line 278
    const-string p0, "Ao tocar a coluna"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->touch:Ljava/lang/String;

    .line 279
    const-string p0, "Responde assim que o dedo toca a coluna, tamb\u00e9m na p\u00e1gina atual (o cora\u00e7\u00e3o ao abrir o painel)."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->touchFooter:Ljava/lang/String;

    .line 281
    const-string p0, "Testar"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->tryIt:Ljava/lang/String;

    .line 282
    const-string p0, "A intensidade de vibra\u00e7\u00e3o do One UI tamb\u00e9m influi."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->tryFooter:Ljava/lang/String;

    .line 283
    const-string p0, "Central de notifica\u00e7\u00f5es iOS"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->center:Ljava/lang/String;

    .line 284
    const-string p0, "O painel de notifica\u00e7\u00f5es como o do iOS 26: hora e data, \u00abPrioridade\u00bb e \u00abRecentes\u00bb, o player e cart\u00f5es de vidro. Desative para voltar \u00e0s do One UI."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->centerFooter:Ljava/lang/String;

    .line 285
    goto/16 :goto_20b

    .line 245
    :pswitch_183
    const-string v0, "Vibraci\u00f3n"

    iput-object v0, v1, Ldev/flexy/controlcenter/Haptics$Text;->title:Ljava/lang/String;

    .line 246
    const-string v0, "S\u00ed"

    iput-object v0, v1, Ldev/flexy/controlcenter/Haptics$Text;->on:Ljava/lang/String;

    .line 247
    const-string v0, "No"

    iput-object v0, v1, Ldev/flexy/controlcenter/Haptics$Text;->off:Ljava/lang/String;

    .line 248
    const-string v0, "Vibrar al pasar p\u00e1ginas"

    iput-object v0, v1, Ldev/flexy/controlcenter/Haptics$Text;->vibration:Ljava/lang/String;

    .line 249
    const-string v0, "Un toque cada vez que la columna de la derecha elige otra p\u00e1gina."

    iput-object v0, v1, Ldev/flexy/controlcenter/Haptics$Text;->intro:Ljava/lang/String;

    .line 250
    const-string v0, "Respuesta"

    iput-object v0, v1, Ldev/flexy/controlcenter/Haptics$Text;->feelHeader:Ljava/lang/String;

    .line 251
    const-string v0, "P\u00e1gina: una ola suave, como pasar la hoja de un libro. Clic: un toque corto. Tic: el m\u00e1s ligero."

    iput-object v0, v1, Ldev/flexy/controlcenter/Haptics$Text;->feelFooter:Ljava/lang/String;

    .line 253
    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->stylePage:Ljava/lang/String;

    .line 254
    const-string p0, "Clic"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->styleClick:Ljava/lang/String;

    .line 255
    const-string p0, "Tic"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->styleTick:Ljava/lang/String;

    .line 256
    const-string p0, "Intensidad"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->strength:Ljava/lang/String;

    .line 257
    const-string p0, "Al tocar la columna"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->touch:Ljava/lang/String;

    .line 258
    const-string p0, "Responde en cuanto el dedo toca la columna, tambi\u00e9n en la p\u00e1gina actual (el coraz\u00f3n al abrir el panel)."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->touchFooter:Ljava/lang/String;

    .line 260
    const-string p0, "Probar"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->tryIt:Ljava/lang/String;

    .line 261
    const-string p0, "La intensidad de vibraci\u00f3n de One UI tambi\u00e9n influye."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->tryFooter:Ljava/lang/String;

    .line 262
    const-string p0, "Centro de notificaciones iOS"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->center:Ljava/lang/String;

    .line 263
    const-string p0, "El panel de notificaciones como el de iOS 26: hora y fecha, \u00abPrioridad\u00bb y \u00abRecientes\u00bb, el reproductor y tarjetas de cristal. Desact\u00edvalo para volver a las de One UI."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->centerFooter:Ljava/lang/String;

    .line 264
    goto :goto_20b

    .line 224
    :pswitch_1c6
    const-string p0, "\u0412\u0438\u0431\u0440\u0430\u0446\u0438\u044f"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->title:Ljava/lang/String;

    .line 225
    const-string p0, "\u0412\u043a\u043b."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->on:Ljava/lang/String;

    .line 226
    const-string p0, "\u0412\u044b\u043a\u043b."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->off:Ljava/lang/String;

    .line 227
    const-string p0, "\u0412\u0438\u0431\u0440\u0430\u0446\u0438\u044f \u043f\u0440\u0438 \u043f\u0435\u0440\u0435\u043b\u0438\u0441\u0442\u044b\u0432\u0430\u043d\u0438\u0438"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->vibration:Ljava/lang/String;

    .line 228
    const-string p0, "\u041e\u0442\u043a\u043b\u0438\u043a, \u043a\u043e\u0433\u0434\u0430 \u043a\u043e\u043b\u043e\u043d\u043a\u0430 \u0441\u0442\u0440\u0430\u043d\u0438\u0446 \u0441\u043f\u0440\u0430\u0432\u0430 \u0432\u044b\u0431\u0438\u0440\u0430\u0435\u0442 \u0434\u0440\u0443\u0433\u0443\u044e \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0443."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->intro:Ljava/lang/String;

    .line 229
    const-string p0, "\u041e\u0442\u043a\u043b\u0438\u043a"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->feelHeader:Ljava/lang/String;

    .line 230
    const-string p0, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 \u2014 \u043c\u044f\u0433\u043a\u0430\u044f \u0432\u043e\u043b\u043d\u0430, \u043a\u0430\u043a \u043f\u0435\u0440\u0435\u043b\u0438\u0441\u0442\u044b\u0432\u0430\u043d\u0438\u0435 \u043a\u043d\u0438\u0433\u0438. \u0429\u0435\u043b\u0447\u043e\u043a \u2014 \u043a\u043e\u0440\u043e\u0442\u043a\u0438\u0439 \u0442\u043e\u043b\u0447\u043e\u043a. \u0422\u0438\u043a \u2014 \u0441\u0430\u043c\u044b\u0439 \u043b\u0451\u0433\u043a\u0438\u0439."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->feelFooter:Ljava/lang/String;

    .line 232
    const-string p0, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->stylePage:Ljava/lang/String;

    .line 233
    const-string p0, "\u0429\u0435\u043b\u0447\u043e\u043a"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->styleClick:Ljava/lang/String;

    .line 234
    const-string p0, "\u0422\u0438\u043a"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->styleTick:Ljava/lang/String;

    .line 235
    const-string p0, "\u0421\u0438\u043b\u0430"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->strength:Ljava/lang/String;

    .line 236
    const-string p0, "\u041f\u0440\u0438 \u043a\u0430\u0441\u0430\u043d\u0438\u0438 \u043a\u043e\u043b\u043e\u043d\u043a\u0438"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->touch:Ljava/lang/String;

    .line 237
    const-string p0, "\u041e\u0442\u043a\u043b\u0438\u043a \u0441\u0440\u0430\u0437\u0443, \u043a\u0430\u043a \u043f\u0430\u043b\u0435\u0446 \u043a\u0430\u0441\u0430\u0435\u0442\u0441\u044f \u043a\u043e\u043b\u043e\u043d\u043a\u0438, \u0434\u0430\u0436\u0435 \u043d\u0430 \u0442\u0435\u043a\u0443\u0449\u0435\u0439 \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0435 (\u043d\u0430 \u0441\u0435\u0440\u0434\u0435\u0447\u043a\u0435 \u043f\u043e\u0441\u043b\u0435 \u043e\u0442\u043a\u0440\u044b\u0442\u0438\u044f \u043f\u0430\u043d\u0435\u043b\u0438)."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->touchFooter:Ljava/lang/String;

    .line 239
    const-string p0, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->tryIt:Ljava/lang/String;

    .line 240
    const-string p0, "\u0421\u0438\u043b\u0430 \u0432\u0438\u0431\u0440\u0430\u0446\u0438\u0438 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 One UI \u0442\u043e\u0436\u0435 \u0432\u043b\u0438\u044f\u0435\u0442 \u043d\u0430 \u043e\u0442\u043a\u043b\u0438\u043a."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->tryFooter:Ljava/lang/String;

    .line 241
    const-string p0, "\u0426\u0435\u043d\u0442\u0440 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0439 iOS"

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->center:Ljava/lang/String;

    .line 242
    const-string p0, "\u0428\u0442\u043e\u0440\u043a\u0430 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0439 \u043a\u0430\u043a \u0446\u0435\u043d\u0442\u0440 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0439 iOS 26: \u0432\u0440\u0435\u043c\u044f \u0438 \u0434\u0430\u0442\u0430, \u00ab\u041f\u0440\u0438\u043e\u0440\u0438\u0442\u0435\u0442\u00bb \u0438 \u00ab\u041d\u0435\u0434\u0430\u0432\u043d\u0438\u0435\u00bb, \u043f\u043b\u0435\u0435\u0440 \u0438 \u0441\u0442\u0435\u043a\u043b\u044f\u043d\u043d\u044b\u0435 \u043a\u0430\u0440\u0442\u043e\u0447\u043a\u0438. \u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435, \u0447\u0442\u043e\u0431\u044b \u0432\u0435\u0440\u043d\u0443\u0442\u044c \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u044f One UI."

    iput-object p0, v1, Ldev/flexy/controlcenter/Haptics$Text;->centerFooter:Ljava/lang/String;

    .line 243
    nop

    .line 351
    :goto_20b
    return-object v1

    :sswitch_data_20c
    .sparse-switch
        0xc31 -> :sswitch_5d
        0xcae -> :sswitch_53
        0xd1b -> :sswitch_49
        0xd25 -> :sswitch_3f
        0xe04 -> :sswitch_35
        0xe43 -> :sswitch_2c
    .end sparse-switch

    :pswitch_data_226
    .packed-switch 0x0
        :pswitch_1c6
        :pswitch_183
        :pswitch_13f
        :pswitch_f9
        :pswitch_f9
        :pswitch_b3
    .end packed-switch
.end method

.method static title(Ldev/flexy/controlcenter/Rows;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 79
    const-string v0, "nc_icons"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->title(Ldev/flexy/controlcenter/Rows;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 80
    :cond_d
    const-string v0, "haptics"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1c

    invoke-static {p0}, Ldev/flexy/controlcenter/Haptics;->text(Ldev/flexy/controlcenter/Rows;)Ldev/flexy/controlcenter/Haptics$Text;

    move-result-object p0

    iget-object p0, p0, Ldev/flexy/controlcenter/Haptics$Text;->title:Ljava/lang/String;

    goto :goto_1d

    :cond_1c
    const/4 p0, 0x0

    :goto_1d
    return-object p0
.end method

.method private static tryIt(Landroid/content/Context;Landroid/content/SharedPreferences;)V
    .registers 6

    .line 190
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "dev.flexy.controlcenter.HAPTIC_TRY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.android.systemui"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "style"

    const-string v2, "haptic_style"

    .line 191
    const/4 v3, 0x0

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "strength"

    const-string v2, "haptic_strength"

    .line 192
    const/16 v3, 0x64

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    .line 190
    invoke-virtual {p0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_2b
    .catchall {:try_start_0 .. :try_end_2b} :catchall_2c

    .line 195
    goto :goto_2d

    .line 193
    :catchall_2c
    move-exception p0

    .line 196
    :goto_2d
    return-void
.end method
