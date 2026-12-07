.class Ldev/flexy/controlcenter/NcIcons$9;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons;->packs(Landroid/content/pm/PackageManager;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ldev/flexy/controlcenter/NcIcons$Pack;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$col:Ljava/text/Collator;


# direct methods
.method constructor <init>(Ljava/text/Collator;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 682
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$9;->val$col:Ljava/text/Collator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/NcIcons$Pack;)I
    .registers 4

    .line 685
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$9;->val$col:Ljava/text/Collator;

    iget-object p1, p1, Ldev/flexy/controlcenter/NcIcons$Pack;->label:Ljava/lang/String;

    iget-object p2, p2, Ldev/flexy/controlcenter/NcIcons$Pack;->label:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 682
    check-cast p1, Ldev/flexy/controlcenter/NcIcons$Pack;

    check-cast p2, Ldev/flexy/controlcenter/NcIcons$Pack;

    invoke-virtual {p0, p1, p2}, Ldev/flexy/controlcenter/NcIcons$9;->compare(Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/NcIcons$Pack;)I

    move-result p1

    return p1
.end method
