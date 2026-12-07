.class final Ldev/flexy/controlcenter/NcIcons;
.super Ljava/lang/Object;
.source "NcIcons.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/NcIcons$Text;,
        Ldev/flexy/controlcenter/NcIcons$App;,
        Ldev/flexy/controlcenter/NcIcons$Pack;,
        Ldev/flexy/controlcenter/NcIcons$PackData;,
        Ldev/flexy/controlcenter/NcIcons$PacksThen;
    }
.end annotation


# static fields
.field private static final APP:Ljava/lang/String; = "app"

.field private static final CLIP:Landroid/graphics/Path;

.field private static final CLIP_RECT:Landroid/graphics/RectF;

.field private static final DIR:Ljava/lang/String; = "nc_icons"

.field static final LIST:Ljava/lang/String; = "/nc_icons"

.field private static final MAIN:Landroid/os/Handler;

.field static final ONE:Ljava/lang/String; = "/nc_icon"

.field private static final PACK:Ljava/lang/String; = "nc_pack"

.field private static final PACK_ACTIONS:[Ljava/lang/String;

.field private static final PACK_APPS:Ljava/lang/String; = "nc_pack_apps"

.field private static final PACK_COLOR:I = -0xa7a92a

.field static final PAGE:Ljava/lang/String; = "nc_icons"

.field private static final PREFS:Ljava/lang/String; = "controlcenter"

.field private static final REQUEST:I = 0x4e43

.field private static final ROW_COLOR:I = -0xc4d0

.field static final SEEN:Ljava/lang/String; = "/nc_seen"

.field private static final SEEN_DIR:Ljava/lang/String; = "nc_seen"

.field private static final SEEN_LABEL:Ljava/lang/String; = "nc_seen_l_"

.field private static final SEEN_SET:Ljava/lang/String; = "nc_seen"

.field static final SETTINGS:Landroid/net/Uri;

.field private static final SIZE:I = 0xc0

.field private static apps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/NcIcons$App;",
            ">;"
        }
    .end annotation
.end field

.field private static final icons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/ImageView;",
            ">;>;"
        }
    .end annotation
.end field

.field private static opened:Ldev/flexy/controlcenter/NcIcons$PackData;

.field private static pendingPkg:Ljava/lang/String;

.field private static pendingView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/ImageView;",
            ">;"
        }
    .end annotation
.end field

.field private static final reported:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .line 77
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NcIcons;->CLIP:Landroid/graphics/Path;

    .line 78
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NcIcons;->CLIP_RECT:Landroid/graphics/RectF;

    .line 112
    const-string v0, "content://dev.flexy.controlcenter.settings"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/NcIcons;->SETTINGS:Landroid/net/Uri;

    .line 118
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/NcIcons;->MAIN:Landroid/os/Handler;

    .line 121
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NcIcons;->pendingView:Ljava/lang/ref/WeakReference;

    .line 212
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NcIcons;->reported:Ljava/util/HashSet;

    .line 612
    const-string v10, "app.lawnchair.icons.THEMED_ICON"

    const-string v11, "com.lge.launcher2.THEME"

    const-string v1, "org.adw.launcher.THEMES"

    const-string v2, "com.novalauncher.THEME"

    const-string v3, "com.teslacoilsw.launcher.THEME"

    const-string v4, "com.gau.go.launcherex.theme"

    const-string v5, "com.anddoes.launcher.THEME"

    const-string v6, "com.fede.launcher.THEME_ICONPACK"

    const-string v7, "org.adw.ActivityStarter.THEMES"

    const-string v8, "com.dlto.atom.launcher.THEME"

    const-string v9, "ch.deletescape.lawnchair.ICONPACK"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/NcIcons;->PACK_ACTIONS:[Ljava/lang/String;

    .line 619
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NcIcons;->icons:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/Rows$Row;)V
    .registers 3

    .line 74
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/NcIcons;->choosePack(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/Rows$Row;)V

    return-void
.end method

.method static synthetic access$100()Ljava/util/Map;
    .registers 1

    .line 74
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->icons:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$1000()Landroid/os/Handler;
    .registers 1

    .line 74
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1200(Ljava/lang/String;)Z
    .registers 1

    .line 74
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->safe(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1500(Landroid/content/pm/PackageManager;)Ljava/util/List;
    .registers 1

    .line 74
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->packs(Landroid/content/pm/PackageManager;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1600(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 1

    .line 74
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1700(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/Rows$Row;)V
    .registers 4

    .line 74
    invoke-static {p0, p1, p2, p3}, Ldev/flexy/controlcenter/NcIcons;->applyPack(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/Rows$Row;)V

    return-void
.end method

.method static synthetic access$1800(Landroid/content/Context;Ljava/lang/String;)Ldev/flexy/controlcenter/NcIcons$PackData;
    .registers 2

    .line 74
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NcIcons;->open(Landroid/content/Context;Ljava/lang/String;)Ldev/flexy/controlcenter/NcIcons$PackData;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1900(Ldev/flexy/controlcenter/NcIcons$App;I)Landroid/graphics/Bitmap;
    .registers 2

    .line 74
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NcIcons;->renderApp(Ldev/flexy/controlcenter/NcIcons$App;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200()Ljava/util/List;
    .registers 1

    .line 74
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->apps:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$2000(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Bitmap;)Z
    .registers 3

    .line 74
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/NcIcons;->save(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Bitmap;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$202(Ljava/util/List;)Ljava/util/List;
    .registers 1

    .line 74
    sput-object p0, Ldev/flexy/controlcenter/NcIcons;->apps:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2100(Ldev/flexy/controlcenter/NcIcons$PackData;Ldev/flexy/controlcenter/NcIcons$App;)Ljava/lang/String;
    .registers 2

    .line 74
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NcIcons;->drawableFor(Ldev/flexy/controlcenter/NcIcons$PackData;Ldev/flexy/controlcenter/NcIcons$App;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2200(Ldev/flexy/controlcenter/NcIcons$PackData;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 3

    .line 74
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/NcIcons;->render(Ldev/flexy/controlcenter/NcIcons$PackData;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2300(Landroid/content/Context;Ldev/flexy/controlcenter/NcIcons$Text;)Ljava/lang/String;
    .registers 2

    .line 74
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NcIcons;->packName(Landroid/content/Context;Ldev/flexy/controlcenter/NcIcons$Text;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2400(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$Pack;)V
    .registers 5

    .line 74
    invoke-static {p0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/NcIcons;->grid(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$Pack;)V

    return-void
.end method

.method static synthetic access$2500(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/NcIcons$PackData;)V
    .registers 6

    .line 74
    invoke-static/range {p0 .. p5}, Ldev/flexy/controlcenter/NcIcons;->showGrid(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/NcIcons$PackData;)V

    return-void
.end method

.method static synthetic access$300(Landroid/content/Context;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$App;)V
    .registers 3

    .line 74
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/NcIcons;->show(Landroid/content/Context;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$App;)V

    return-void
.end method

.method static synthetic access$400(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V
    .registers 4

    .line 74
    invoke-static {p0, p1, p2, p3}, Ldev/flexy/controlcenter/NcIcons;->choose(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V

    return-void
.end method

.method static synthetic access$500(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;
    .registers 2

    .line 74
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NcIcons;->square(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Landroid/content/Context;)Ljava/io/File;
    .registers 1

    .line 74
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    .line 74
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NcIcons;->unpack(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 74
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->pendingView:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$900(Landroid/content/Context;)V
    .registers 1

    .line 74
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->changed(Landroid/content/Context;)V

    return-void
.end method

.method private static appIcon(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V
    .registers 5

    .line 804
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 805
    const/16 v0, 0xc0

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/NcIcons;->renderApp(Ldev/flexy/controlcenter/NcIcons$App;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 806
    if-eqz v0, :cond_2a

    iget-object v1, p1, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-static {p0, v1, v0}, Ldev/flexy/controlcenter/NcIcons;->save(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Bitmap;)Z

    move-result v1

    if-nez v1, :cond_15

    goto :goto_2a

    .line 807
    :cond_15
    iget-object p1, p1, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NcIcons;->unpack(Landroid/content/Context;Ljava/lang/String;)V

    .line 808
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {p1, v1, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 809
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->changed(Landroid/content/Context;)V

    .line 810
    return-void

    .line 806
    :cond_2a
    :goto_2a
    return-void
.end method

.method private static applyPack(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/Rows$Row;)V
    .registers 6

    .line 878
    if-eqz p3, :cond_d

    iget-object v0, p3, Ldev/flexy/controlcenter/Rows$Row;->value:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    iget-object v0, p3, Ldev/flexy/controlcenter/Rows$Row;->value:Landroid/widget/TextView;

    iget-object v1, p1, Ldev/flexy/controlcenter/NcIcons$Text;->applying:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 879
    :cond_d
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 880
    new-instance v1, Ldev/flexy/controlcenter/NcIcons$12;

    invoke-direct {v1, v0, p2, p3, p1}, Ldev/flexy/controlcenter/NcIcons$12;-><init>(Landroid/content/Context;Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/Rows$Row;Ldev/flexy/controlcenter/NcIcons$Text;)V

    invoke-static {p0, v1}, Ldev/flexy/controlcenter/NcIcons;->withApps(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 939
    return-void
.end method

.method static build(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows;Ldev/flexy/controlcenter/Page;)Z
    .registers 18

    .line 307
    move-object v8, p0

    move-object/from16 v7, p1

    move-object/from16 v0, p2

    const/4 v9, 0x0

    if-eqz v0, :cond_7d

    const-string v1, "nc_icons"

    iget-object v2, v0, Ldev/flexy/controlcenter/Page;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    goto :goto_7d

    .line 308
    :cond_13
    invoke-static/range {p1 .. p1}, Ldev/flexy/controlcenter/NcIcons;->text(Ldev/flexy/controlcenter/Rows;)Ldev/flexy/controlcenter/NcIcons$Text;

    move-result-object v10

    .line 309
    iget-object v11, v0, Ldev/flexy/controlcenter/Page;->content:Landroid/widget/LinearLayout;

    .line 310
    invoke-static {p0, v11}, Ldev/flexy/controlcenter/SettingsActivity;->access$9002(Ldev/flexy/controlcenter/SettingsActivity;Landroid/widget/LinearLayout;)Landroid/widget/EditText;

    move-result-object v12

    .line 312
    iget-object v0, v10, Ldev/flexy/controlcenter/NcIcons$Text;->packHeader:Ljava/lang/String;

    iget-object v1, v10, Ldev/flexy/controlcenter/NcIcons$Text;->packFooter:Ljava/lang/String;

    invoke-virtual {v7, v11, v0, v1}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v0

    .line 313
    const/4 v13, 0x1

    new-array v14, v13, [Ldev/flexy/controlcenter/Rows$Row;

    .line 314
    iget-object v1, v0, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    iget-object v4, v10, Ldev/flexy/controlcenter/NcIcons$Text;->pack:Ljava/lang/String;

    invoke-static {p0, v10}, Ldev/flexy/controlcenter/NcIcons;->packName(Landroid/content/Context;Ldev/flexy/controlcenter/NcIcons$Text;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ldev/flexy/controlcenter/NcIcons$3;

    invoke-direct {v6, p0, v10, v14}, Ldev/flexy/controlcenter/NcIcons$3;-><init>(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/NcIcons$Text;[Ldev/flexy/controlcenter/Rows$Row;)V

    const v2, -0xa7a92a

    const-string v3, "grid"

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/Rows;->navRow(Ldev/flexy/controlcenter/Rows$Card;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object v0

    aput-object v0, v14, v9

    .line 321
    iget-object v0, v10, Ldev/flexy/controlcenter/NcIcons$Text;->footer:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v7, v11, v1, v0}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v2

    .line 322
    iget-object v0, v2, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    iget-object v3, v10, Ldev/flexy/controlcenter/NcIcons$Text;->loading:Ljava/lang/String;

    invoke-virtual {v7, v0, v3, v1}, Ldev/flexy/controlcenter/Rows;->row(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object v3

    .line 323
    iget-object v0, v10, Ldev/flexy/controlcenter/NcIcons$Text;->noResults:Ljava/lang/String;

    invoke-virtual {v7, v11, v0}, Ldev/flexy/controlcenter/Rows;->footer(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 324
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 325
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 326
    new-instance v9, Ldev/flexy/controlcenter/NcIcons$4;

    invoke-direct {v9, v12, v6, v2, v0}, Ldev/flexy/controlcenter/NcIcons$4;-><init>(Landroid/widget/EditText;Ljava/util/List;Ldev/flexy/controlcenter/Rows$Section;Landroid/widget/TextView;)V

    .line 342
    new-instance v0, Ldev/flexy/controlcenter/NcIcons$5;

    invoke-direct {v0, v9}, Ldev/flexy/controlcenter/NcIcons$5;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v12, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 356
    new-instance v11, Ldev/flexy/controlcenter/NcIcons$6;

    move-object v0, v11

    move-object v1, p0

    move-object/from16 v4, p1

    move-object v5, v10

    move-object v7, v9

    invoke-direct/range {v0 .. v7}, Ldev/flexy/controlcenter/NcIcons$6;-><init>(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows$Section;Ldev/flexy/controlcenter/Rows$Row;Ldev/flexy/controlcenter/Rows;Ldev/flexy/controlcenter/NcIcons$Text;Ljava/util/List;Ljava/lang/Runnable;)V

    invoke-static {p0, v11}, Ldev/flexy/controlcenter/NcIcons;->withApps(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 386
    return v13

    .line 307
    :cond_7d
    :goto_7d
    return v9
.end method

.method private static changed(Landroid/content/Context;)V
    .registers 3

    .line 514
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->SETTINGS:Landroid/net/Uri;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    .line 517
    goto :goto_c

    .line 515
    :catchall_b
    move-exception p0

    .line 518
    :goto_c
    return-void
.end method

.method private static choose(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V
    .registers 13

    .line 398
    new-instance v5, Ljava/io/File;

    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p2, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v5, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 399
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x3

    if-eqz v0, :cond_3d

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    iget-object v6, p1, Ldev/flexy/controlcenter/NcIcons$Text;->fromPack:Ljava/lang/String;

    aput-object v6, v0, v3

    iget-object v3, p1, Ldev/flexy/controlcenter/NcIcons$Text;->appIcon:Ljava/lang/String;

    aput-object v3, v0, v2

    iget-object v2, p1, Ldev/flexy/controlcenter/NcIcons$Text;->pick:Ljava/lang/String;

    aput-object v2, v0, v1

    iget-object v1, p1, Ldev/flexy/controlcenter/NcIcons$Text;->reset:Ljava/lang/String;

    aput-object v1, v0, v4

    move-object v6, v0

    goto :goto_4c

    .line 400
    :cond_3d
    new-array v0, v4, [Ljava/lang/String;

    iget-object v4, p1, Ldev/flexy/controlcenter/NcIcons$Text;->fromPack:Ljava/lang/String;

    aput-object v4, v0, v3

    iget-object v3, p1, Ldev/flexy/controlcenter/NcIcons$Text;->appIcon:Ljava/lang/String;

    aput-object v3, v0, v2

    iget-object v2, p1, Ldev/flexy/controlcenter/NcIcons$Text;->pick:Ljava/lang/String;

    aput-object v2, v0, v1

    move-object v6, v0

    .line 401
    :goto_4c
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p2, Ldev/flexy/controlcenter/NcIcons$App;->label:Ljava/lang/String;

    .line 402
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    new-instance v8, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda0;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ljava/io/File;)V

    .line 403
    invoke-virtual {v7, v6, v8}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 417
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 418
    return-void
.end method

.method private static choosePack(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/Rows$Row;)V
    .registers 4

    .line 849
    new-instance v0, Ldev/flexy/controlcenter/NcIcons$11;

    invoke-direct {v0, p0, p1, p2}, Ldev/flexy/controlcenter/NcIcons$11;-><init>(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/Rows$Row;)V

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/NcIcons;->withPacks(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$PacksThen;)V

    .line 874
    return-void
.end method

.method static clip(Landroid/graphics/Canvas;Landroid/graphics/RectF;FZ)V
    .registers 6

    .line 82
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 83
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p2, v0

    if-gez v0, :cond_1d

    .line 84
    invoke-virtual {p0, p1}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 85
    return-void

    .line 87
    :cond_1d
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->CLIP:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 88
    if-eqz p3, :cond_2a

    .line 89
    sget-object p3, Ldev/flexy/controlcenter/NcIcons;->CLIP:Landroid/graphics/Path;

    invoke-static {p3, p1, p2}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    goto :goto_31

    .line 91
    :cond_2a
    sget-object p3, Ldev/flexy/controlcenter/NcIcons;->CLIP:Landroid/graphics/Path;

    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p3, p1, p2, p2, v0}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 93
    :goto_31
    sget-object p1, Ldev/flexy/controlcenter/NcIcons;->CLIP:Landroid/graphics/Path;

    invoke-virtual {p0, p1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 94
    return-void
.end method

.method static clipSheet(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V
    .registers 8

    .line 98
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->CLIP_RECT:Landroid/graphics/RectF;

    iget v1, p1, Landroid/graphics/RectF;->left:F

    iget v2, p1, Landroid/graphics/RectF;->top:F

    iget v3, p1, Landroid/graphics/RectF;->right:F

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    invoke-static {p1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p1

    add-float/2addr p1, p2

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 99
    sget-object p1, Ldev/flexy/controlcenter/NcIcons;->CLIP_RECT:Landroid/graphics/RectF;

    const/4 p3, 0x1

    invoke-static {p0, p1, p2, p3}, Ldev/flexy/controlcenter/NcIcons;->clip(Landroid/graphics/Canvas;Landroid/graphics/RectF;FZ)V

    .line 100
    return-void
.end method

.method private static dir(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 169
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "nc_icons"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 170
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_14

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 171
    :cond_14
    return-object v0
.end method

.method private static drawableFor(Ldev/flexy/controlcenter/NcIcons$PackData;Ldev/flexy/controlcenter/NcIcons$App;)Ljava/lang/String;
    .registers 5

    .line 769
    iget-object v0, p1, Ldev/flexy/controlcenter/NcIcons$App;->cls:Ljava/lang/String;

    if-eqz v0, :cond_28

    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$PackData;->byComponent:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Ldev/flexy/controlcenter/NcIcons$App;->cls:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_29

    :cond_28
    const/4 v0, 0x0

    .line 770
    :goto_29
    if-eqz v0, :cond_2c

    goto :goto_37

    :cond_2c
    iget-object p0, p0, Ldev/flexy/controlcenter/NcIcons$PackData;->byPkg:Ljava/util/Map;

    iget-object p1, p1, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    :goto_37
    return-object v0
.end method

.method private static fromPack(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V
    .registers 5

    .line 944
    new-instance v0, Ldev/flexy/controlcenter/NcIcons$13;

    invoke-direct {v0, p0, p1, p2, p3}, Ldev/flexy/controlcenter/NcIcons$13;-><init>(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/NcIcons;->withPacks(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$PacksThen;)V

    .line 962
    return-void
.end method

.method private static grid(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$Pack;)V
    .registers 15

    .line 966
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 967
    iget-object v0, p1, Ldev/flexy/controlcenter/NcIcons$Text;->loading:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    .line 968
    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    .line 969
    new-instance v8, Ljava/lang/Thread;

    new-instance v9, Ldev/flexy/controlcenter/NcIcons$14;

    move-object v0, v9

    move-object v2, p4

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v0 .. v7}, Ldev/flexy/controlcenter/NcIcons$14;-><init>(Landroid/content/Context;Ldev/flexy/controlcenter/NcIcons$Pack;Landroid/widget/Toast;Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V

    const-string p0, "nc-icon-pack-open"

    invoke-direct {v8, v9, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 982
    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    .line 983
    return-void
.end method

.method static synthetic lambda$choose$0(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .registers 7

    .line 404
    if-nez p6, :cond_6

    .line 405
    invoke-static {p0, p1, p2, p3}, Ldev/flexy/controlcenter/NcIcons;->fromPack(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V

    goto :goto_26

    .line 406
    :cond_6
    const/4 p1, 0x1

    if-ne p6, p1, :cond_d

    .line 407
    invoke-static {p0, p2, p3}, Ldev/flexy/controlcenter/NcIcons;->appIcon(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V

    goto :goto_26

    .line 408
    :cond_d
    const/4 p1, 0x2

    if-ne p6, p1, :cond_16

    .line 409
    iget-object p1, p2, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-static {p0, p1, p3}, Ldev/flexy/controlcenter/NcIcons;->pick(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/ImageView;)V

    goto :goto_26

    .line 411
    :cond_16
    invoke-virtual {p4}, Ljava/io/File;->delete()Z

    .line 412
    iget-object p1, p2, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NcIcons;->unpack(Landroid/content/Context;Ljava/lang/String;)V

    .line 413
    iget-object p1, p2, Ldev/flexy/controlcenter/NcIcons$App;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 414
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->changed(Landroid/content/Context;)V

    .line 416
    :goto_26
    return-void
.end method

.method static synthetic lambda$showGrid$1(Landroid/os/HandlerThread;Landroid/content/DialogInterface;)V
    .registers 2

    .line 1109
    invoke-virtual {p0}, Landroid/os/HandlerThread;->quitSafely()Z

    return-void
.end method

.method static synthetic lambda$showGrid$2(Ljava/util/List;Landroid/app/AlertDialog;Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$PackData;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 19

    .line 1111
    move-object v0, p0

    move/from16 v1, p8

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    .line 1112
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 1113
    invoke-virtual {p2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    .line 1114
    new-instance v0, Ljava/lang/Thread;

    new-instance v7, Ldev/flexy/controlcenter/NcIcons$18;

    move-object v1, v7

    move-object v2, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Ldev/flexy/controlcenter/NcIcons$18;-><init>(Ldev/flexy/controlcenter/NcIcons$PackData;Ljava/lang/String;Landroid/content/Context;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V

    const-string v1, "nc-icon-from-pack"

    invoke-direct {v0, v7, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1129
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1130
    return-void
.end method

.method static load(Landroid/content/Context;Ljava/util/Map;Ljava/util/Map;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 255
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 256
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 257
    :try_start_9
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->SETTINGS:Landroid/net/Uri;

    const-string v1, "/nc_icons"

    const/4 v7, 0x1

    invoke-virtual {v1, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 259
    if-nez v8, :cond_27

    .line 279
    if-eqz v8, :cond_26

    invoke-interface {v8}, Landroid/database/Cursor;->close()V
    :try_end_26
    .catchall {:try_start_9 .. :try_end_26} :catchall_c8

    .line 259
    :cond_26
    return-void

    .line 260
    :cond_27
    :goto_27
    :try_start_27
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_a7

    .line 261
    const/4 v9, 0x0

    invoke-interface {v8, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 262
    invoke-interface {v8, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    .line 263
    invoke-virtual {v6, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 264
    invoke-interface {p2, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 265
    if-eqz v0, :cond_50

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v0, v0, v11

    if-nez v0, :cond_50

    invoke-interface {p1, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    goto :goto_27

    .line 266
    :cond_50
    nop

    .line 267
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->SETTINGS:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "/nc_icon"

    invoke-virtual {v1, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "p"

    .line 268
    invoke-virtual {v0, v1, v10}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    .line 267
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_74
    .catchall {:try_start_27 .. :try_end_74} :catchall_bc

    .line 269
    if-eqz v0, :cond_94

    :try_start_76
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_94

    .line 270
    invoke-interface {v0, v9}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v1

    .line 271
    if-eqz v1, :cond_94

    array-length v2, v1

    invoke-static {v1, v9, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_87
    .catchall {:try_start_76 .. :try_end_87} :catchall_88

    goto :goto_95

    .line 267
    :catchall_88
    move-exception p0

    if-eqz v0, :cond_93

    :try_start_8b
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_8f

    goto :goto_93

    :catchall_8f
    move-exception p1

    :try_start_90
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_93
    :goto_93
    throw p0

    .line 273
    :cond_94
    const/4 v1, 0x0

    :goto_95
    if-eqz v0, :cond_9a

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 274
    :cond_9a
    if-eqz v1, :cond_a6

    .line 275
    invoke-interface {p1, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p2, v10, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a6
    .catchall {:try_start_90 .. :try_end_a6} :catchall_bc

    .line 278
    :cond_a6
    goto :goto_27

    .line 279
    :cond_a7
    if-eqz v8, :cond_ac

    :try_start_a9
    invoke-interface {v8}, Landroid/database/Cursor;->close()V
    :try_end_ac
    .catchall {:try_start_a9 .. :try_end_ac} :catchall_c8

    .line 281
    :cond_ac
    nop

    .line 282
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0, v6}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 283
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0, v6}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 284
    return-void

    .line 257
    :catchall_bc
    move-exception p0

    if-eqz v8, :cond_c7

    :try_start_bf
    invoke-interface {v8}, Landroid/database/Cursor;->close()V
    :try_end_c2
    .catchall {:try_start_bf .. :try_end_c2} :catchall_c3

    goto :goto_c7

    :catchall_c3
    move-exception p1

    :try_start_c4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c7
    :goto_c7
    throw p0
    :try_end_c8
    .catchall {:try_start_c4 .. :try_end_c8} :catchall_c8

    .line 279
    :catchall_c8
    move-exception p0

    .line 280
    return-void
.end method

.method static mainRow(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows;Ldev/flexy/controlcenter/Rows$Card;)V
    .registers 13

    .line 293
    invoke-static {p1}, Ldev/flexy/controlcenter/NcIcons;->text(Ldev/flexy/controlcenter/Rows;)Ldev/flexy/controlcenter/NcIcons$Text;

    move-result-object v0

    .line 294
    nop

    .line 295
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 296
    const/4 v2, 0x0

    if-eqz v1, :cond_28

    array-length v3, v1

    move v4, v2

    :goto_12
    if-ge v2, v3, :cond_27

    aget-object v5, v1, v2

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, ".png"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_24

    add-int/lit8 v4, v4, 0x1

    :cond_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_27
    move v2, v4

    .line 297
    :cond_28
    iget-object v7, v0, Ldev/flexy/controlcenter/NcIcons$Text;->title:Ljava/lang/String;

    if-lez v2, :cond_31

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_33

    :cond_31
    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$Text;->standard:Ljava/lang/String;

    :goto_33
    move-object v8, v0

    new-instance v9, Ldev/flexy/controlcenter/NcIcons$2;

    invoke-direct {v9, p0}, Ldev/flexy/controlcenter/NcIcons$2;-><init>(Ldev/flexy/controlcenter/SettingsActivity;)V

    const v5, -0xc4d0

    const-string v6, "bell"

    move-object v3, p1

    move-object v4, p2

    invoke-virtual/range {v3 .. v9}, Ldev/flexy/controlcenter/Rows;->navRow(Ldev/flexy/controlcenter/Rows$Card;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    .line 304
    return-void
.end method

.method static onResult(Landroid/app/Activity;IILandroid/content/Intent;)Z
    .registers 6

    .line 440
    const/16 v0, 0x4e43

    if-eq p1, v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 441
    :cond_6
    sget-object p1, Ldev/flexy/controlcenter/NcIcons;->pendingPkg:Ljava/lang/String;

    .line 442
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/NcIcons;->pendingPkg:Ljava/lang/String;

    .line 443
    if-eqz p3, :cond_11

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 444
    :cond_11
    const/4 p3, -0x1

    const/4 v1, 0x1

    if-ne p2, p3, :cond_2e

    if-eqz v0, :cond_2e

    if-nez p1, :cond_1a

    goto :goto_2e

    .line 445
    :cond_1a
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 446
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Ldev/flexy/controlcenter/NcIcons$7;

    invoke-direct {p3, p0, v0, p1}, Ldev/flexy/controlcenter/NcIcons$7;-><init>(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)V

    const-string p0, "nc-icon"

    invoke-direct {p2, p3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 476
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 477
    return v1

    .line 444
    :cond_2e
    :goto_2e
    return v1
.end method

.method private static open(Landroid/content/Context;Ljava/lang/String;)Ldev/flexy/controlcenter/NcIcons$PackData;
    .registers 15

    .line 710
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->opened:Ldev/flexy/controlcenter/NcIcons$PackData;

    .line 711
    if-eqz v0, :cond_d

    iget-object v1, v0, Ldev/flexy/controlcenter/NcIcons$PackData;->pkg:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    return-object v0

    .line 712
    :cond_d
    new-instance v0, Ldev/flexy/controlcenter/NcIcons$PackData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NcIcons$PackData;-><init>(Ldev/flexy/controlcenter/NcIcons$1;)V

    .line 713
    iput-object p1, v0, Ldev/flexy/controlcenter/NcIcons$PackData;->pkg:Ljava/lang/String;

    .line 715
    :try_start_15
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object p0

    iput-object p0, v0, Ldev/flexy/controlcenter/NcIcons$PackData;->res:Landroid/content/res/Resources;
    :try_end_1f
    .catchall {:try_start_15 .. :try_end_1f} :catchall_149

    .line 718
    nop

    .line 719
    new-instance p0, Ljava/util/LinkedHashSet;

    invoke-direct {p0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 720
    iget-object v2, v0, Ldev/flexy/controlcenter/NcIcons$PackData;->res:Landroid/content/res/Resources;

    const-string v3, "appfilter"

    invoke-static {v2, p1, v3}, Ldev/flexy/controlcenter/NcIcons;->xml(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v2

    .line 721
    const-string v3, "item"

    const/4 v4, 0x2

    const/4 v5, 0x1

    const-string v6, "drawable"

    if-eqz v2, :cond_e1

    .line 723
    :try_start_35
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v7

    :goto_39
    if-eq v7, v5, :cond_d6

    .line 724
    if-ne v7, v4, :cond_d0

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_49

    goto/16 :goto_d0

    .line 725
    :cond_49
    const-string v7, "component"

    invoke-interface {v2, v1, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 726
    invoke-interface {v2, v1, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 727
    if-eqz v7, :cond_d0

    if-eqz v8, :cond_d0

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_5e

    goto :goto_d0

    .line 728
    :cond_5e
    invoke-virtual {p0, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 729
    const/16 v9, 0x7b

    invoke-virtual {v7, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 730
    const/16 v10, 0x7d

    invoke-virtual {v7, v10}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v10

    .line 731
    add-int/lit8 v11, v9, 0x1

    if-le v10, v9, :cond_72

    goto :goto_76

    :cond_72
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    :goto_76
    invoke-virtual {v7, v11, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 732
    const/16 v9, 0x2f

    invoke-virtual {v7, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 733
    if-gtz v9, :cond_83

    goto :goto_d0

    .line 734
    :cond_83
    const/4 v10, 0x0

    invoke-virtual {v7, v10, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    .line 735
    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v7, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 736
    const-string v9, "."

    invoke-virtual {v7, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_a7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 737
    :cond_a7
    iget-object v9, v0, Ldev/flexy/controlcenter/NcIcons$PackData;->byComponent:Ljava/util/Map;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v9, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 738
    iget-object v7, v0, Ldev/flexy/controlcenter/NcIcons$PackData;->byPkg:Ljava/util/Map;

    invoke-interface {v7, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_d0

    iget-object v7, v0, Ldev/flexy/controlcenter/NcIcons$PackData;->byPkg:Ljava/util/Map;

    invoke-interface {v7, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 723
    :cond_d0
    :goto_d0
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v7
    :try_end_d4
    .catchall {:try_start_35 .. :try_end_d4} :catchall_d7

    goto/16 :goto_39

    .line 742
    :cond_d6
    goto :goto_d8

    .line 740
    :catchall_d7
    move-exception v7

    .line 743
    :goto_d8
    instance-of v7, v2, Landroid/content/res/XmlResourceParser;

    if-eqz v7, :cond_e1

    check-cast v2, Landroid/content/res/XmlResourceParser;

    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->close()V

    .line 745
    :cond_e1
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 746
    iget-object v7, v0, Ldev/flexy/controlcenter/NcIcons$PackData;->res:Landroid/content/res/Resources;

    invoke-static {v7, p1, v6}, Ldev/flexy/controlcenter/NcIcons;->xml(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v7

    .line 747
    if-eqz v7, :cond_120

    .line 749
    :try_start_ee
    invoke-interface {v7}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v8

    :goto_f2
    if-eq v8, v5, :cond_115

    .line 750
    if-ne v8, v4, :cond_110

    invoke-interface {v7}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_101

    goto :goto_110

    .line 751
    :cond_101
    invoke-interface {v7, v1, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 752
    if-eqz v8, :cond_110

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_110

    invoke-virtual {v2, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 749
    :cond_110
    :goto_110
    invoke-interface {v7}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v8
    :try_end_114
    .catchall {:try_start_ee .. :try_end_114} :catchall_116

    goto :goto_f2

    .line 756
    :cond_115
    goto :goto_117

    .line 754
    :catchall_116
    move-exception v1

    .line 757
    :goto_117
    instance-of v1, v7, Landroid/content/res/XmlResourceParser;

    if-eqz v1, :cond_120

    check-cast v7, Landroid/content/res/XmlResourceParser;

    invoke-interface {v7}, Landroid/content/res/XmlResourceParser;->close()V

    .line 759
    :cond_120
    invoke-virtual {v2, p0}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    .line 760
    invoke-virtual {v2}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_127
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_141

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 761
    iget-object v2, v0, Ldev/flexy/controlcenter/NcIcons$PackData;->res:Landroid/content/res/Resources;

    invoke-virtual {v2, v1, v6, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_140

    iget-object v2, v0, Ldev/flexy/controlcenter/NcIcons$PackData;->all:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 762
    :cond_140
    goto :goto_127

    .line 763
    :cond_141
    iget-object p0, v0, Ldev/flexy/controlcenter/NcIcons$PackData;->all:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 764
    sput-object v0, Ldev/flexy/controlcenter/NcIcons;->opened:Ldev/flexy/controlcenter/NcIcons$PackData;

    .line 765
    return-object v0

    .line 716
    :catchall_149
    move-exception p0

    .line 717
    return-object v1
.end method

.method private static packName(Landroid/content/Context;Ldev/flexy/controlcenter/NcIcons$Text;)Ljava/lang/String;
    .registers 5

    .line 640
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "nc_pack"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 641
    if-nez v0, :cond_10

    iget-object p0, p1, Ldev/flexy/controlcenter/NcIcons$Text;->none:Ljava/lang/String;

    return-object p0

    .line 642
    :cond_10
    const-string v1, "app"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    iget-object p0, p1, Ldev/flexy/controlcenter/NcIcons$Text;->appIcons:Ljava/lang/String;

    return-object p0

    .line 644
    :cond_1b
    :try_start_1b
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 645
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2c
    .catchall {:try_start_1b .. :try_end_2c} :catchall_2d

    return-object p0

    .line 646
    :catchall_2d
    move-exception p0

    .line 647
    iget-object p0, p1, Ldev/flexy/controlcenter/NcIcons$Text;->none:Ljava/lang/String;

    return-object p0
.end method

.method private static packs(Landroid/content/pm/PackageManager;)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/PackageManager;",
            ")",
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/NcIcons$Pack;",
            ">;"
        }
    .end annotation

    .line 662
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 663
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 664
    sget-object v2, Ldev/flexy/controlcenter/NcIcons;->PACK_ACTIONS:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_f
    if-ge v5, v3, :cond_66

    aget-object v6, v2, v5

    .line 666
    :try_start_13
    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v7, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_20
    :goto_20
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_61

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/pm/ResolveInfo;

    .line 667
    iget-object v8, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v8, :cond_20

    iget-object v8, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v8, v8, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3b

    goto :goto_20

    .line 668
    :cond_3b
    new-instance v8, Ldev/flexy/controlcenter/NcIcons$Pack;

    const/4 v9, 0x0

    invoke-direct {v8, v9}, Ldev/flexy/controlcenter/NcIcons$Pack;-><init>(Ldev/flexy/controlcenter/NcIcons$1;)V

    .line 669
    iget-object v7, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iput-object v7, v8, Ldev/flexy/controlcenter/NcIcons$Pack;->pkg:Ljava/lang/String;
    :try_end_47
    .catchall {:try_start_13 .. :try_end_47} :catchall_62

    .line 671
    :try_start_47
    iget-object v7, v8, Ldev/flexy/controlcenter/NcIcons$Pack;->pkg:Ljava/lang/String;

    invoke-virtual {p0, v7, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v7

    invoke-virtual {p0, v7}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v8, Ldev/flexy/controlcenter/NcIcons$Pack;->label:Ljava/lang/String;
    :try_end_57
    .catchall {:try_start_47 .. :try_end_57} :catchall_58

    .line 674
    goto :goto_5d

    .line 672
    :catchall_58
    move-exception v7

    .line 673
    :try_start_59
    iget-object v7, v8, Ldev/flexy/controlcenter/NcIcons$Pack;->pkg:Ljava/lang/String;

    iput-object v7, v8, Ldev/flexy/controlcenter/NcIcons$Pack;->label:Ljava/lang/String;

    .line 675
    :goto_5d
    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_60
    .catchall {:try_start_59 .. :try_end_60} :catchall_62

    .line 676
    goto :goto_20

    .line 679
    :cond_61
    goto :goto_63

    .line 677
    :catchall_62
    move-exception v6

    .line 664
    :goto_63
    add-int/lit8 v5, v5, 0x1

    goto :goto_f

    .line 681
    :cond_66
    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object p0

    .line 682
    new-instance v0, Ldev/flexy/controlcenter/NcIcons$9;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/NcIcons$9;-><init>(Ljava/text/Collator;)V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 688
    return-object v1
.end method

.method private static pick(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 5

    .line 421
    const-string v0, "image/*"

    sput-object p1, Ldev/flexy/controlcenter/NcIcons;->pendingPkg:Ljava/lang/String;

    .line 422
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p1, Ldev/flexy/controlcenter/NcIcons;->pendingView:Ljava/lang/ref/WeakReference;

    .line 424
    const/16 p1, 0x4e43

    :try_start_d
    new-instance p2, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 425
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 426
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 427
    invoke-virtual {p0, p2, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1f
    .catchall {:try_start_d .. :try_end_1f} :catchall_20

    .line 435
    goto :goto_34

    .line 428
    :catchall_20
    move-exception p2

    .line 430
    :try_start_21
    new-instance p2, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {p2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 431
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 430
    invoke-virtual {p0, p2, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2f
    .catchall {:try_start_21 .. :try_end_2f} :catchall_30

    .line 434
    goto :goto_34

    .line 432
    :catchall_30
    move-exception p0

    .line 433
    const/4 p0, 0x0

    sput-object p0, Ldev/flexy/controlcenter/NcIcons;->pendingPkg:Ljava/lang/String;

    .line 436
    :goto_34
    return-void
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 636
    const-string v0, "controlcenter"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static query(Landroid/content/Context;Landroid/net/Uri;)Landroid/database/Cursor;
    .registers 10

    .line 138
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 139
    :cond_4
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 140
    const-string v2, "/nc_icons"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, ".png"

    if-eqz v2, :cond_58

    .line 141
    new-instance p1, Landroid/database/MatrixCursor;

    const-string v0, "pkg"

    const-string v1, "stamp"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 142
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 143
    if-eqz p0, :cond_57

    .line 144
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_2c
    if-ge v2, v0, :cond_57

    aget-object v4, p0, v2

    .line 145
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 146
    invoke-virtual {v5, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3b

    goto :goto_54

    .line 147
    :cond_3b
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x4

    invoke-virtual {v5, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v5, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 144
    :goto_54
    add-int/lit8 v2, v2, 0x1

    goto :goto_2c

    .line 150
    :cond_57
    return-object p1

    .line 152
    :cond_58
    const-string v2, "/nc_icon"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_bc

    .line 153
    const-string v0, "p"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 154
    new-instance v0, Landroid/database/MatrixCursor;

    const-string v1, "png"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 155
    if-eqz p1, :cond_bb

    invoke-static {p1}, Ldev/flexy/controlcenter/NcIcons;->safe(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7a

    goto :goto_bb

    .line 156
    :cond_7a
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 157
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_9b

    return-object v0

    .line 158
    :cond_9b
    :try_start_9b
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_a0
    .catchall {:try_start_9b .. :try_end_a0} :catchall_b9

    .line 159
    :try_start_a0
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->read(Ljava/io/InputStream;)[B

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_ab
    .catchall {:try_start_a0 .. :try_end_ab} :catchall_af

    .line 160
    :try_start_ab
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_ae
    .catchall {:try_start_ab .. :try_end_ae} :catchall_b9

    .line 162
    goto :goto_ba

    .line 158
    :catchall_af
    move-exception p1

    :try_start_b0
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_b3
    .catchall {:try_start_b0 .. :try_end_b3} :catchall_b4

    goto :goto_b8

    :catchall_b4
    move-exception p0

    :try_start_b5
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b8
    throw p1
    :try_end_b9
    .catchall {:try_start_b5 .. :try_end_b9} :catchall_b9

    .line 160
    :catchall_b9
    move-exception p0

    .line 163
    :goto_ba
    return-object v0

    .line 155
    :cond_bb
    :goto_bb
    return-object v0

    .line 165
    :cond_bc
    return-object v0
.end method

.method private static read(Ljava/io/InputStream;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 179
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 180
    const/16 v1, 0x4000

    new-array v1, v1, [B

    .line 182
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_14

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9

    .line 183
    :cond_14
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static render(Ldev/flexy/controlcenter/NcIcons$PackData;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 7

    .line 775
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$PackData;->res:Landroid/content/res/Resources;

    const-string v2, "drawable"

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$PackData;->pkg:Ljava/lang/String;

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 776
    if-nez p1, :cond_e

    return-object v0

    .line 777
    :cond_e
    iget-object p0, p0, Ldev/flexy/controlcenter/NcIcons$PackData;->res:Landroid/content/res/Resources;

    const/16 v1, 0x280

    invoke-virtual {p0, p1, v1, v0}, Landroid/content/res/Resources;->getDrawableForDensity(IILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 778
    if-nez p0, :cond_19

    return-object v0

    .line 779
    :cond_19
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p2, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 780
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v1, p2, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 781
    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, p2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_2b
    .catchall {:try_start_1 .. :try_end_2b} :catchall_2c

    .line 782
    return-object p1

    .line 783
    :catchall_2c
    move-exception p0

    .line 784
    return-object v0
.end method

.method private static renderApp(Ldev/flexy/controlcenter/NcIcons$App;I)Landroid/graphics/Bitmap;
    .registers 5

    .line 813
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$App;->icon:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 815
    :cond_6
    :try_start_6
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 816
    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$App;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v2

    if-eqz v2, :cond_23

    .line 817
    iget-object p0, p0, Ldev/flexy/controlcenter/NcIcons$App;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_25

    :cond_23
    iget-object p0, p0, Ldev/flexy/controlcenter/NcIcons$App;->icon:Landroid/graphics/drawable/Drawable;

    .line 818
    :goto_25
    const/4 v2, 0x0

    invoke-virtual {p0, v2, v2, p1, p1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 819
    new-instance p1, Landroid/graphics/Canvas;

    invoke-direct {p1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_31
    .catchall {:try_start_6 .. :try_end_31} :catchall_32

    .line 820
    return-object v0

    .line 821
    :catchall_32
    move-exception p0

    .line 822
    return-object v1
.end method

.method static report(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 5

    .line 216
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->reported:Ljava/util/HashSet;

    monitor-enter v0

    .line 217
    if-eqz p1, :cond_1f

    :try_start_5
    sget-object v1, Ldev/flexy/controlcenter/NcIcons;->reported:Ljava/util/HashSet;

    invoke-virtual {v1, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_1f

    .line 218
    :cond_e
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_21

    .line 219
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ldev/flexy/controlcenter/NcIcons$1;

    invoke-direct {v1, p0, p1, p2}, Ldev/flexy/controlcenter/NcIcons$1;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    const-string p0, "nc-seen"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 248
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 249
    return-void

    .line 217
    :cond_1f
    :goto_1f
    :try_start_1f
    monitor-exit v0

    return-void

    .line 218
    :catchall_21
    move-exception p0

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_1f .. :try_end_23} :catchall_21

    throw p0
.end method

.method private static safe(Ljava/lang/String;)Z
    .registers 2

    .line 175
    const-string v0, "[A-Za-z0-9_.]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static save(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Bitmap;)Z
    .registers 7

    .line 789
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".png"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 790
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ".tmp"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 792
    const/4 p0, 0x0

    :try_start_39
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3e
    .catchall {:try_start_39 .. :try_end_3e} :catchall_54

    .line 793
    :try_start_3e
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {p2, v2, v3, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result p2
    :try_end_46
    .catchall {:try_start_3e .. :try_end_46} :catchall_4a

    .line 794
    :try_start_46
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_49
    .catchall {:try_start_46 .. :try_end_49} :catchall_54

    .line 796
    goto :goto_56

    .line 792
    :catchall_4a
    move-exception p2

    :try_start_4b
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_4f

    goto :goto_53

    :catchall_4f
    move-exception p1

    :try_start_50
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_53
    throw p2
    :try_end_54
    .catchall {:try_start_50 .. :try_end_54} :catchall_54

    .line 794
    :catchall_54
    move-exception p1

    .line 795
    move p2, p0

    .line 797
    :goto_56
    if-eqz p2, :cond_5f

    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_5f

    const/4 p0, 0x1

    .line 798
    :cond_5f
    if-nez p0, :cond_64

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 799
    :cond_64
    return p0
.end method

.method private static show(Landroid/content/Context;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$App;)V
    .registers 7

    .line 391
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p2, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".png"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 392
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_2e

    :cond_2d
    const/4 v0, 0x0

    .line 393
    :goto_2e
    if-eqz v0, :cond_3d

    new-instance p2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {p2, p0, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_42

    .line 394
    :cond_3d
    iget-object p0, p2, Ldev/flexy/controlcenter/NcIcons$App;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 395
    :goto_42
    return-void
.end method

.method private static showGrid(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/NcIcons$PackData;)V
    .registers 25

    .line 987
    move-object/from16 v9, p0

    move-object/from16 v0, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p5

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v4, v1, Landroid/util/DisplayMetrics;->density:F

    .line 988
    const/high16 v1, 0x42600000    # 56.0f

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 989
    invoke-static {v11, v10}, Ldev/flexy/controlcenter/NcIcons;->drawableFor(Ldev/flexy/controlcenter/NcIcons$PackData;Ldev/flexy/controlcenter/NcIcons$App;)Ljava/lang/String;

    move-result-object v1

    .line 990
    new-instance v12, Ljava/util/ArrayList;

    iget-object v2, v11, Ldev/flexy/controlcenter/NcIcons$PackData;->all:Ljava/util/List;

    invoke-direct {v12, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 991
    const/4 v2, 0x0

    if-eqz v1, :cond_2d

    .line 992
    invoke-interface {v12, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 993
    invoke-interface {v12, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 995
    :cond_2d
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13, v12}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 996
    new-instance v5, Ldev/flexy/controlcenter/NcIcons$15;

    const/high16 v6, 0x800000

    invoke-direct {v5, v6}, Ldev/flexy/controlcenter/NcIcons$15;-><init>(I)V

    .line 1002
    new-instance v14, Landroid/os/HandlerThread;

    const-string v6, "nc-icon-thumbs"

    invoke-direct {v14, v6}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 1003
    invoke-virtual {v14}, Landroid/os/HandlerThread;->start()V

    .line 1004
    new-instance v15, Landroid/os/Handler;

    invoke-virtual {v14}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v15, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1005
    const/high16 v6, 0x42400000    # 48.0f

    mul-float/2addr v6, v4

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v8

    .line 1007
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1008
    const/4 v6, 0x1

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1009
    const/high16 v16, 0x41800000    # 16.0f

    mul-float v16, v16, v4

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 1010
    const/high16 v16, 0x41000000    # 8.0f

    mul-float v16, v16, v4

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v7, v6, v11, v6, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1011
    new-instance v11, Landroid/widget/EditText;

    invoke-direct {v11, v9}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1012
    iget-object v6, v0, Ldev/flexy/controlcenter/NcIcons$Text;->search:Ljava/lang/String;

    invoke-virtual {v11, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1013
    const/4 v6, 0x1

    invoke-virtual {v11, v6}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1014
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    move-object/from16 v17, v14

    const/4 v14, -0x1

    invoke-direct {v6, v14, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1016
    if-nez v1, :cond_a7

    .line 1017
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1018
    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$Text;->notInPack:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1019
    const/high16 v0, 0x40800000    # 4.0f

    mul-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v2, v6, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1020
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1022
    :cond_a7
    new-instance v6, Landroid/widget/GridView;

    invoke-direct {v6, v9}, Landroid/widget/GridView;-><init>(Landroid/content/Context;)V

    .line 1023
    invoke-virtual {v6, v14}, Landroid/widget/GridView;->setNumColumns(I)V

    .line 1024
    invoke-virtual {v6, v3}, Landroid/widget/GridView;->setColumnWidth(I)V

    .line 1025
    const/4 v0, 0x3

    invoke-virtual {v6, v0}, Landroid/widget/GridView;->setStretchMode(I)V

    .line 1026
    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v6, v0}, Landroid/widget/GridView;->setVerticalSpacing(I)V

    .line 1027
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v0, v0

    const v1, 0x3f0ccccd    # 0.55f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 1028
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v14, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1030
    new-instance v14, Ldev/flexy/controlcenter/NcIcons$16;

    move-object v0, v14

    move-object v1, v13

    move-object/from16 v2, p0

    move-object v10, v6

    move-object v6, v15

    move-object/from16 v18, v7

    move-object/from16 v7, p5

    invoke-direct/range {v0 .. v8}, Ldev/flexy/controlcenter/NcIcons$16;-><init>(Ljava/util/List;Landroid/app/Activity;IFLandroid/util/LruCache;Landroid/os/Handler;Ldev/flexy/controlcenter/NcIcons$PackData;I)V

    .line 1083
    invoke-virtual {v10, v14}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1084
    new-instance v0, Ldev/flexy/controlcenter/NcIcons$17;

    invoke-direct {v0, v13, v12, v15, v14}, Ldev/flexy/controlcenter/NcIcons$17;-><init>(Ljava/util/List;Ljava/util/List;Landroid/os/Handler;Landroid/widget/BaseAdapter;)V

    invoke-virtual {v11, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1104
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, v9}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v5, p2

    move-object v7, v10

    iget-object v2, v5, Ldev/flexy/controlcenter/NcIcons$App;->label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, p4

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$Pack;->label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1105
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1106
    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1107
    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1108
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v8

    .line 1109
    new-instance v0, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda1;

    move-object/from16 v1, v17

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda1;-><init>(Landroid/os/HandlerThread;)V

    invoke-virtual {v8, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1110
    new-instance v10, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda2;

    move-object v0, v10

    move-object v1, v13

    move-object v2, v8

    move-object/from16 v3, p0

    move-object/from16 v4, p5

    move-object/from16 v6, p3

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda2;-><init>(Ljava/util/List;Landroid/app/AlertDialog;Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$PackData;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V

    invoke-virtual {v7, v10}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 1131
    invoke-virtual {v8}, Landroid/app/AlertDialog;->show()V

    .line 1132
    return-void
.end method

.method private static square(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;
    .registers 11

    .line 483
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 484
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 485
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_a0

    .line 486
    :try_start_11
    invoke-static {v3, v0, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_94

    .line 487
    if-eqz v3, :cond_19

    :try_start_16
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 488
    :cond_19
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v1, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 489
    if-gtz v1, :cond_24

    return-object v0

    .line 490
    :cond_24
    nop

    .line 491
    :goto_25
    mul-int/lit8 v3, v2, 0x2

    div-int v4, v1, v3

    const/16 v5, 0xc0

    if-lt v4, v5, :cond_2f

    move v2, v3

    goto :goto_25

    .line 492
    :cond_2f
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 493
    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 495
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_3e
    .catchall {:try_start_16 .. :try_end_3e} :catchall_a0

    .line 496
    :try_start_3e
    invoke-static {p0, v0, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_42
    .catchall {:try_start_3e .. :try_end_42} :catchall_88

    .line 497
    if-eqz p0, :cond_47

    :try_start_44
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 498
    :cond_47
    if-nez p1, :cond_4a

    return-object v0

    .line 499
    :cond_4a
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 500
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    sub-int/2addr v1, p0

    const/4 v2, 0x2

    div-int/2addr v1, v2

    .line 501
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    sub-int/2addr v3, p0

    div-int/2addr v3, v2

    .line 502
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v5, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 503
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v7, Landroid/graphics/Rect;

    add-int v8, v1, p0

    add-int/2addr p0, v3

    invoke-direct {v7, v1, v3, v8, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance p0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-direct {p0, v1, v1, v5, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v6, p1, v7, p0, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 505
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_87
    .catchall {:try_start_44 .. :try_end_87} :catchall_a0

    .line 506
    return-object v4

    .line 495
    :catchall_88
    move-exception p1

    if-eqz p0, :cond_93

    :try_start_8b
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_8f

    goto :goto_93

    :catchall_8f
    move-exception p0

    :try_start_90
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_93
    :goto_93
    throw p1
    :try_end_94
    .catchall {:try_start_90 .. :try_end_94} :catchall_a0

    .line 485
    :catchall_94
    move-exception p0

    if-eqz v3, :cond_9f

    :try_start_97
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_9a
    .catchall {:try_start_97 .. :try_end_9a} :catchall_9b

    goto :goto_9f

    :catchall_9b
    move-exception p1

    :try_start_9c
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9f
    :goto_9f
    throw p0
    :try_end_a0
    .catchall {:try_start_9c .. :try_end_a0} :catchall_a0

    .line 507
    :catchall_a0
    move-exception p0

    .line 508
    return-object v0
.end method

.method private static text(Ldev/flexy/controlcenter/Rows;)Ldev/flexy/controlcenter/NcIcons$Text;
    .registers 5

    .line 1143
    nop

    .line 1145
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

    .line 1146
    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0
    :try_end_1a
    .catchall {:try_start_2 .. :try_end_1a} :catchall_1b

    .line 1149
    goto :goto_1e

    .line 1147
    :catchall_1b
    move-exception p0

    const-string p0, "en"

    .line 1150
    :goto_1e
    new-instance v1, Ldev/flexy/controlcenter/NcIcons$Text;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/NcIcons$Text;-><init>(Ldev/flexy/controlcenter/NcIcons$1;)V

    .line 1151
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_22e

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
    const-string p0, "Buscar"

    const-string v2, "Aplicando\u2026"

    const-string v3, "One UI"

    packed-switch v0, :pswitch_data_248

    .line 1264
    const-string p0, "Notification Icons"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->title:Ljava/lang/String;

    .line 1265
    iput-object v3, v1, Ldev/flexy/controlcenter/NcIcons$Text;->standard:Ljava/lang/String;

    .line 1266
    const-string p0, "On the right, the icon the notification center shows now. Tap an app to pick your own picture (its middle square) or go back to One UI\'s icon."

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->footer:Ljava/lang/String;

    .line 1267
    const-string p0, "Loading\u2026"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->loading:Ljava/lang/String;

    .line 1268
    const-string p0, "No Results"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noResults:Ljava/lang/String;

    .line 1269
    const-string p0, "Choose Picture"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pick:Ljava/lang/String;

    .line 1270
    const-string p0, "Use One UI\'s Icon"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->reset:Ljava/lang/String;

    .line 1271
    const-string p0, "Icon Pack"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->packHeader:Ljava/lang/String;

    .line 1272
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pack:Ljava/lang/String;

    .line 1273
    const-string v0, "Puts the pack\'s icons on every app it has, at once. Pictures picked by hand stay. The pack must be installed and show in the app list."

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->packFooter:Ljava/lang/String;

    .line 1274
    const-string v0, "None"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->none:Ljava/lang/String;

    .line 1275
    const-string v0, "From an Icon Pack"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->fromPack:Ljava/lang/String;

    .line 1276
    const-string v0, "No icon packs found"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noPacks:Ljava/lang/String;

    .line 1277
    const-string v0, "Applying\u2026"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->applying:Ljava/lang/String;

    .line 1278
    const-string v0, "Icons set: "

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->applied:Ljava/lang/String;

    .line 1279
    const-string v0, "Search"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->search:Ljava/lang/String;

    .line 1280
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->choosePack:Ljava/lang/String;

    .line 1281
    const-string p0, "This pack has no icon for the app: pick any"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->notInPack:Ljava/lang/String;

    .line 1282
    const-string p0, "App\'s Icon"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->appIcon:Ljava/lang/String;

    .line 1283
    const-string p0, "Apps\' Own Icons"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->appIcons:Ljava/lang/String;

    goto/16 :goto_22d

    .line 1242
    :pswitch_bd
    const-string p0, "\u0623\u064a\u0642\u0648\u0646\u0627\u062a \u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->title:Ljava/lang/String;

    .line 1243
    iput-object v3, v1, Ldev/flexy/controlcenter/NcIcons$Text;->standard:Ljava/lang/String;

    .line 1244
    const-string p0, "\u0639\u0644\u0649 \u0627\u0644\u064a\u0645\u064a\u0646 \u0627\u0644\u0623\u064a\u0642\u0648\u0646\u0629 \u0627\u0644\u062a\u064a \u064a\u0639\u0631\u0636\u0647\u0627 \u0645\u0631\u0643\u0632 \u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a \u0627\u0644\u0622\u0646. \u0627\u0646\u0642\u0631 \u0639\u0644\u0649 \u062a\u0637\u0628\u064a\u0642 \u0644\u0627\u062e\u062a\u064a\u0627\u0631 \u0635\u0648\u0631\u062a\u0643 (\u0627\u0644\u0645\u0631\u0628\u0639 \u0627\u0644\u0623\u0648\u0633\u0637) \u0623\u0648 \u0644\u0644\u0639\u0648\u062f\u0629 \u0625\u0644\u0649 \u0623\u064a\u0642\u0648\u0646\u0629 One UI."

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->footer:Ljava/lang/String;

    .line 1245
    const-string p0, "\u062c\u0627\u0631\u064d \u0627\u0644\u062a\u062d\u0645\u064a\u0644\u2026"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->loading:Ljava/lang/String;

    .line 1246
    const-string p0, "\u0644\u0627 \u0646\u062a\u0627\u0626\u062c"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noResults:Ljava/lang/String;

    .line 1247
    const-string p0, "\u0627\u062e\u062a\u064a\u0627\u0631 \u0635\u0648\u0631\u0629"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pick:Ljava/lang/String;

    .line 1248
    const-string p0, "\u0627\u0644\u0639\u0648\u062f\u0629 \u0625\u0644\u0649 \u0623\u064a\u0642\u0648\u0646\u0629 One UI"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->reset:Ljava/lang/String;

    .line 1249
    const-string p0, "\u062d\u0632\u0645\u0629 \u0627\u0644\u0623\u064a\u0642\u0648\u0646\u0627\u062a"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->packHeader:Ljava/lang/String;

    .line 1250
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pack:Ljava/lang/String;

    .line 1251
    const-string v0, "\u062a\u0636\u0639 \u0623\u064a\u0642\u0648\u0646\u0627\u062a \u0627\u0644\u062d\u0632\u0645\u0629 \u0644\u0643\u0644 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0645\u0648\u062c\u0648\u062f\u0629 \u0641\u064a\u0647\u0627. \u0627\u0644\u0635\u0648\u0631 \u0627\u0644\u0645\u062e\u062a\u0627\u0631\u0629 \u064a\u062f\u0648\u064a\u064b\u0627 \u062a\u0628\u0642\u0649. \u064a\u062c\u0628 \u0623\u0646 \u062a\u0643\u0648\u0646 \u0627\u0644\u062d\u0632\u0645\u0629 \u0645\u062b\u0628\u062a\u0629 \u0648\u0638\u0627\u0647\u0631\u0629 \u0641\u064a \u0642\u0627\u0626\u0645\u0629 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a."

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->packFooter:Ljava/lang/String;

    .line 1252
    const-string v0, "\u0644\u0627 \u0634\u064a\u0621"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->none:Ljava/lang/String;

    .line 1253
    const-string v0, "\u0645\u0646 \u062d\u0632\u0645\u0629 \u0623\u064a\u0642\u0648\u0646\u0627\u062a"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->fromPack:Ljava/lang/String;

    .line 1254
    const-string v0, "\u0644\u0627 \u062a\u0648\u062c\u062f \u062d\u0632\u0645 \u0623\u064a\u0642\u0648\u0646\u0627\u062a"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noPacks:Ljava/lang/String;

    .line 1255
    const-string v0, "\u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u2026"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->applying:Ljava/lang/String;

    .line 1256
    const-string v0, "\u0623\u064a\u0642\u0648\u0646\u0627\u062a \u0645\u0648\u0636\u0648\u0639\u0629: "

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->applied:Ljava/lang/String;

    .line 1257
    const-string v0, "\u0628\u062d\u062b"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->search:Ljava/lang/String;

    .line 1258
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->choosePack:Ljava/lang/String;

    .line 1259
    const-string p0, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0623\u064a\u0642\u0648\u0646\u0629 \u0644\u0647\u0630\u0627 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0641\u064a \u0627\u0644\u062d\u0632\u0645\u0629: \u0627\u062e\u062a\u0631 \u0623\u064a\u064b\u0627 \u0645\u0646\u0647\u0627"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->notInPack:Ljava/lang/String;

    .line 1260
    const-string p0, "\u0623\u064a\u0642\u0648\u0646\u0629 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->appIcon:Ljava/lang/String;

    .line 1261
    const-string p0, "\u0623\u064a\u0642\u0648\u0646\u0627\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->appIcons:Ljava/lang/String;

    .line 1262
    goto/16 :goto_22d

    .line 1220
    :pswitch_109
    const-string p0, "Ikon notifikasi"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->title:Ljava/lang/String;

    .line 1221
    iput-object v3, v1, Ldev/flexy/controlcenter/NcIcons$Text;->standard:Ljava/lang/String;

    .line 1222
    const-string p0, "Di kanan, ikon yang dipakai pusat notifikasi sekarang. Ketuk aplikasi untuk memilih gambar sendiri (persegi tengah) atau kembali ke ikon One UI."

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->footer:Ljava/lang/String;

    .line 1223
    const-string p0, "Memuat\u2026"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->loading:Ljava/lang/String;

    .line 1224
    const-string p0, "Tidak ada hasil"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noResults:Ljava/lang/String;

    .line 1225
    const-string p0, "Pilih gambar"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pick:Ljava/lang/String;

    .line 1226
    const-string p0, "Kembali ke ikon One UI"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->reset:Ljava/lang/String;

    .line 1227
    const-string p0, "Paket ikon"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->packHeader:Ljava/lang/String;

    .line 1228
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pack:Ljava/lang/String;

    .line 1229
    const-string v0, "Memasang ikon paket ke semua aplikasi yang ada di dalamnya. Gambar yang dipilih sendiri tetap. Paket harus terpasang dan terlihat di daftar aplikasi."

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->packFooter:Ljava/lang/String;

    .line 1230
    const-string v0, "Tidak ada"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->none:Ljava/lang/String;

    .line 1231
    const-string v0, "Dari paket ikon"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->fromPack:Ljava/lang/String;

    .line 1232
    const-string v0, "Tidak ada paket ikon"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noPacks:Ljava/lang/String;

    .line 1233
    const-string v0, "Memasang\u2026"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->applying:Ljava/lang/String;

    .line 1234
    const-string v0, "Ikon dipasang: "

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->applied:Ljava/lang/String;

    .line 1235
    const-string v0, "Cari"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->search:Ljava/lang/String;

    .line 1236
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->choosePack:Ljava/lang/String;

    .line 1237
    const-string p0, "Paket ini tidak punya ikon untuk aplikasi ini: pilih yang mana saja"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->notInPack:Ljava/lang/String;

    .line 1238
    const-string p0, "Ikon aplikasi"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->appIcon:Ljava/lang/String;

    .line 1239
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->appIcons:Ljava/lang/String;

    .line 1240
    goto/16 :goto_22d

    .line 1197
    :pswitch_153
    const-string v0, "\u00cdcones das notifica\u00e7\u00f5es"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->title:Ljava/lang/String;

    .line 1198
    iput-object v3, v1, Ldev/flexy/controlcenter/NcIcons$Text;->standard:Ljava/lang/String;

    .line 1199
    const-string v0, "\u00c0 direita, o \u00edcone que a central de notifica\u00e7\u00f5es usa agora. Toque num app para escolher sua imagem (o quadrado central) ou voltar ao do One UI."

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->footer:Ljava/lang/String;

    .line 1200
    const-string v0, "Carregando\u2026"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->loading:Ljava/lang/String;

    .line 1201
    const-string v0, "Nenhum resultado"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noResults:Ljava/lang/String;

    .line 1202
    const-string v0, "Escolher imagem"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pick:Ljava/lang/String;

    .line 1203
    const-string v0, "Voltar ao \u00edcone do One UI"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->reset:Ljava/lang/String;

    .line 1204
    const-string v0, "Pacote de \u00edcones"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->packHeader:Ljava/lang/String;

    .line 1205
    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pack:Ljava/lang/String;

    .line 1206
    const-string v3, "Coloca os \u00edcones do pacote em todos os apps que ele inclui. As imagens escolhidas \u00e0 m\u00e3o ficam. O pacote deve estar instalado e aparecer na lista de apps."

    iput-object v3, v1, Ldev/flexy/controlcenter/NcIcons$Text;->packFooter:Ljava/lang/String;

    .line 1207
    const-string v3, "Nenhum"

    iput-object v3, v1, Ldev/flexy/controlcenter/NcIcons$Text;->none:Ljava/lang/String;

    .line 1208
    const-string v3, "Do pacote de \u00edcones"

    iput-object v3, v1, Ldev/flexy/controlcenter/NcIcons$Text;->fromPack:Ljava/lang/String;

    .line 1209
    const-string v3, "Nenhum pacote de \u00edcones"

    iput-object v3, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noPacks:Ljava/lang/String;

    .line 1210
    iput-object v2, v1, Ldev/flexy/controlcenter/NcIcons$Text;->applying:Ljava/lang/String;

    .line 1211
    const-string v2, "\u00cdcones colocados: "

    iput-object v2, v1, Ldev/flexy/controlcenter/NcIcons$Text;->applied:Ljava/lang/String;

    .line 1212
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->search:Ljava/lang/String;

    .line 1213
    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->choosePack:Ljava/lang/String;

    .line 1214
    const-string p0, "Este pacote n\u00e3o tem \u00edcone para o app: escolha qualquer um"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->notInPack:Ljava/lang/String;

    .line 1215
    const-string p0, "\u00cdcone do app"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->appIcon:Ljava/lang/String;

    .line 1216
    const-string p0, "\u00cdcones dos apps"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->appIcons:Ljava/lang/String;

    .line 1217
    goto/16 :goto_22d

    .line 1175
    :pswitch_19b
    const-string v0, "Iconos de notificaciones"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->title:Ljava/lang/String;

    .line 1176
    iput-object v3, v1, Ldev/flexy/controlcenter/NcIcons$Text;->standard:Ljava/lang/String;

    .line 1177
    const-string v0, "A la derecha, el icono que usa ahora el centro de notificaciones. Toca una app para elegir tu imagen (el cuadrado central) o volver al de One UI."

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->footer:Ljava/lang/String;

    .line 1178
    const-string v0, "Cargando\u2026"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->loading:Ljava/lang/String;

    .line 1179
    const-string v0, "Sin resultados"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noResults:Ljava/lang/String;

    .line 1180
    const-string v0, "Elegir imagen"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pick:Ljava/lang/String;

    .line 1181
    const-string v0, "Volver al icono de One UI"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->reset:Ljava/lang/String;

    .line 1182
    const-string v0, "Paquete de iconos"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->packHeader:Ljava/lang/String;

    .line 1183
    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pack:Ljava/lang/String;

    .line 1184
    const-string v3, "Pone los iconos del paquete a todas las apps que incluye. Las im\u00e1genes elegidas a mano se quedan. El paquete debe estar instalado y verse en la lista de apps."

    iput-object v3, v1, Ldev/flexy/controlcenter/NcIcons$Text;->packFooter:Ljava/lang/String;

    .line 1185
    const-string v3, "Ninguno"

    iput-object v3, v1, Ldev/flexy/controlcenter/NcIcons$Text;->none:Ljava/lang/String;

    .line 1186
    const-string v3, "Del paquete de iconos"

    iput-object v3, v1, Ldev/flexy/controlcenter/NcIcons$Text;->fromPack:Ljava/lang/String;

    .line 1187
    const-string v3, "No hay paquetes de iconos"

    iput-object v3, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noPacks:Ljava/lang/String;

    .line 1188
    iput-object v2, v1, Ldev/flexy/controlcenter/NcIcons$Text;->applying:Ljava/lang/String;

    .line 1189
    const-string v2, "Iconos puestos: "

    iput-object v2, v1, Ldev/flexy/controlcenter/NcIcons$Text;->applied:Ljava/lang/String;

    .line 1190
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->search:Ljava/lang/String;

    .line 1191
    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->choosePack:Ljava/lang/String;

    .line 1192
    const-string p0, "Este paquete no tiene icono para la app: elige cualquiera"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->notInPack:Ljava/lang/String;

    .line 1193
    const-string p0, "Icono de la app"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->appIcon:Ljava/lang/String;

    .line 1194
    const-string p0, "Iconos de las apps"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->appIcons:Ljava/lang/String;

    .line 1195
    goto :goto_22d

    .line 1153
    :pswitch_1e2
    const-string p0, "\u0418\u043a\u043e\u043d\u043a\u0438 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0439"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->title:Ljava/lang/String;

    .line 1154
    iput-object v3, v1, Ldev/flexy/controlcenter/NcIcons$Text;->standard:Ljava/lang/String;

    .line 1155
    const-string p0, "\u0421\u043f\u0440\u0430\u0432\u0430 \u2014 \u0438\u043a\u043e\u043d\u043a\u0430, \u043a\u043e\u0442\u043e\u0440\u0443\u044e \u0446\u0435\u043d\u0442\u0440 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0439 \u043f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0435\u0442 \u0441\u0435\u0439\u0447\u0430\u0441. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u043d\u0430 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435, \u0447\u0442\u043e\u0431\u044b \u0432\u044b\u0431\u0440\u0430\u0442\u044c \u0441\u0432\u043e\u044e \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0443 (\u0431\u0435\u0440\u0451\u0442\u0441\u044f \u0441\u0435\u0440\u0435\u0434\u0438\u043d\u0430, \u043a\u0432\u0430\u0434\u0440\u0430\u0442) \u0438\u043b\u0438 \u0432\u0435\u0440\u043d\u0443\u0442\u044c \u0438\u043a\u043e\u043d\u043a\u0443 One UI."

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->footer:Ljava/lang/String;

    .line 1156
    const-string p0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->loading:Ljava/lang/String;

    .line 1157
    const-string p0, "\u041d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u043e"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noResults:Ljava/lang/String;

    .line 1158
    const-string p0, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0443"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pick:Ljava/lang/String;

    .line 1159
    const-string p0, "\u0412\u0435\u0440\u043d\u0443\u0442\u044c \u0438\u043a\u043e\u043d\u043a\u0443 One UI"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->reset:Ljava/lang/String;

    .line 1160
    const-string p0, "\u041f\u0430\u043a \u0438\u043a\u043e\u043d\u043e\u043a"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->packHeader:Ljava/lang/String;

    .line 1161
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pack:Ljava/lang/String;

    .line 1162
    const-string v0, "\u0421\u0442\u0430\u0432\u0438\u0442 \u0438\u043a\u043e\u043d\u043a\u0438 \u043f\u0430\u043a\u0430 \u0441\u0440\u0430\u0437\u0443 \u0432\u0441\u0435\u043c \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f\u043c, \u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u0432 \u043d\u0451\u043c \u0435\u0441\u0442\u044c. \u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0438, \u0432\u044b\u0431\u0440\u0430\u043d\u043d\u044b\u0435 \u0432\u0440\u0443\u0447\u043d\u0443\u044e, \u043e\u0441\u0442\u0430\u044e\u0442\u0441\u044f. \u041f\u0430\u043a \u0434\u043e\u043b\u0436\u0435\u043d \u0431\u044b\u0442\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d \u0438 \u0432\u0438\u0434\u0435\u043d \u0432 \u0441\u043f\u0438\u0441\u043a\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439."

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->packFooter:Ljava/lang/String;

    .line 1163
    const-string v0, "\u041d\u0435\u0442"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->none:Ljava/lang/String;

    .line 1164
    const-string v0, "\u0418\u0437 \u043f\u0430\u043a\u0430 \u0438\u043a\u043e\u043d\u043e\u043a"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->fromPack:Ljava/lang/String;

    .line 1165
    const-string v0, "\u041f\u0430\u043a\u0438 \u0438\u043a\u043e\u043d\u043e\u043a \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u044b"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noPacks:Ljava/lang/String;

    .line 1166
    const-string v0, "\u0421\u0442\u0430\u0432\u0438\u0442\u0441\u044f\u2026"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->applying:Ljava/lang/String;

    .line 1167
    const-string v0, "\u0418\u043a\u043e\u043d\u043e\u043a \u043f\u043e\u0441\u0442\u0430\u0432\u043b\u0435\u043d\u043e: "

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->applied:Ljava/lang/String;

    .line 1168
    const-string v0, "\u041f\u043e\u0438\u0441\u043a"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->search:Ljava/lang/String;

    .line 1169
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->choosePack:Ljava/lang/String;

    .line 1170
    const-string p0, "\u0412 \u044d\u0442\u043e\u043c \u043f\u0430\u043a\u0435 \u043d\u0435\u0442 \u0438\u043a\u043e\u043d\u043a\u0438 \u0434\u043b\u044f \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u2014 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043b\u044e\u0431\u0443\u044e"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->notInPack:Ljava/lang/String;

    .line 1171
    const-string p0, "\u0417\u043d\u0430\u0447\u043e\u043a \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->appIcon:Ljava/lang/String;

    .line 1172
    const-string p0, "\u0417\u043d\u0430\u0447\u043a\u0438 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->appIcons:Ljava/lang/String;

    .line 1173
    nop

    .line 1286
    :goto_22d
    return-object v1

    :sswitch_data_22e
    .sparse-switch
        0xc31 -> :sswitch_5d
        0xcae -> :sswitch_53
        0xd1b -> :sswitch_49
        0xd25 -> :sswitch_3f
        0xe04 -> :sswitch_35
        0xe43 -> :sswitch_2c
    .end sparse-switch

    :pswitch_data_248
    .packed-switch 0x0
        :pswitch_1e2
        :pswitch_19b
        :pswitch_153
        :pswitch_109
        :pswitch_109
        :pswitch_bd
    .end packed-switch
.end method

.method static title(Ldev/flexy/controlcenter/Rows;)Ljava/lang/String;
    .registers 1

    .line 289
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->text(Ldev/flexy/controlcenter/Rows;)Ldev/flexy/controlcenter/NcIcons$Text;

    move-result-object p0

    iget-object p0, p0, Ldev/flexy/controlcenter/NcIcons$Text;->title:Ljava/lang/String;

    return-object p0
.end method

.method private static unpack(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 653
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 654
    const/4 v0, 0x0

    const-string v1, "nc_pack_apps"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    .line 655
    if-eqz v0, :cond_28

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_14

    goto :goto_28

    .line 656
    :cond_14
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 657
    invoke-interface {v2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 658
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 659
    return-void

    .line 655
    :cond_28
    :goto_28
    return-void
.end method

.method static update(Landroid/content/Context;Landroid/net/Uri;Landroid/content/ContentValues;)I
    .registers 8

    .line 188
    const/4 v0, 0x0

    if-eqz p1, :cond_ba

    if-eqz p2, :cond_ba

    const-string v1, "/nc_seen"

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_13

    goto/16 :goto_ba

    .line 189
    :cond_13
    const-string p1, "pkg"

    invoke-virtual {p2, p1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 190
    if-eqz p1, :cond_b9

    invoke-static {p1}, Ldev/flexy/controlcenter/NcIcons;->safe(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_23

    goto/16 :goto_b9

    .line 191
    :cond_23
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 192
    const/4 v1, 0x0

    const-string v2, "nc_seen"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 193
    new-instance v3, Ljava/util/HashSet;

    if-eqz v1, :cond_36

    invoke-direct {v3, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    goto :goto_39

    :cond_36
    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 194
    :goto_39
    invoke-interface {v3, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 195
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 196
    const-string v1, "label"

    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 197
    if-eqz v1, :cond_68

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_68

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "nc_seen_l_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 198
    :cond_68
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 199
    const-string v0, "png"

    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsByteArray(Ljava/lang/String;)[B

    move-result-object p2

    .line 200
    if-eqz p2, :cond_b7

    array-length v0, p2

    if-lez v0, :cond_b7

    .line 201
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 202
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_88

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 203
    :cond_88
    :try_start_88
    new-instance p0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ".png"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_a5
    .catchall {:try_start_88 .. :try_end_a5} :catchall_b6

    .line 204
    :try_start_a5
    invoke-virtual {p0, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_a8
    .catchall {:try_start_a5 .. :try_end_a8} :catchall_ac

    .line 205
    :try_start_a8
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_ab
    .catchall {:try_start_a8 .. :try_end_ab} :catchall_b6

    .line 207
    goto :goto_b7

    .line 203
    :catchall_ac
    move-exception p1

    :try_start_ad
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_b0
    .catchall {:try_start_ad .. :try_end_b0} :catchall_b1

    goto :goto_b5

    :catchall_b1
    move-exception p0

    :try_start_b2
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b5
    throw p1
    :try_end_b6
    .catchall {:try_start_b2 .. :try_end_b6} :catchall_b6

    .line 205
    :catchall_b6
    move-exception p0

    .line 209
    :cond_b7
    :goto_b7
    const/4 p0, 0x1

    return p0

    .line 190
    :cond_b9
    :goto_b9
    return v0

    .line 188
    :cond_ba
    :goto_ba
    return v0
.end method

.method private static withApps(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 6

    .line 522
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->apps:Ljava/util/List;

    if-eqz v0, :cond_8

    .line 523
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 524
    return-void

    .line 526
    :cond_8
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 527
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 528
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Ldev/flexy/controlcenter/NcIcons$8;

    invoke-direct {v3, v0, v1, p0, p1}, Ldev/flexy/controlcenter/NcIcons$8;-><init>(Landroid/content/pm/PackageManager;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/Runnable;)V

    const-string p0, "nc-icon-apps"

    invoke-direct {v2, v3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 603
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 604
    return-void
.end method

.method private static withPacks(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$PacksThen;)V
    .registers 5

    .line 832
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 833
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ldev/flexy/controlcenter/NcIcons$10;

    invoke-direct {v2, v0, p0, p1}, Ldev/flexy/controlcenter/NcIcons$10;-><init>(Landroid/content/pm/PackageManager;Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$PacksThen;)V

    const-string p0, "nc-icon-packs"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 844
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 845
    return-void
.end method

.method private static xml(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlPullParser;
    .registers 4

    .line 693
    :try_start_0
    const-string v0, "xml"

    invoke-virtual {p0, p2, v0, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 694
    if-eqz p1, :cond_d

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_e

    return-object p0

    .line 697
    :cond_d
    goto :goto_f

    .line 695
    :catchall_e
    move-exception p1

    .line 699
    :goto_f
    const/4 p1, 0x0

    :try_start_10
    invoke-virtual {p0}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ".xml"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 700
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object p2

    invoke-virtual {p2}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p2

    .line 701
    invoke-interface {p2, p0, p1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_36
    .catchall {:try_start_10 .. :try_end_36} :catchall_37

    .line 702
    return-object p2

    .line 703
    :catchall_37
    move-exception p0

    .line 704
    return-object p1
.end method
