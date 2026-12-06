.class Ldev/flexy/controlcenter/NcIcons$6$1;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ldev/flexy/controlcenter/NcIcons$App;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NcIcons$6;

.field final synthetic val$col:Ljava/text/Collator;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NcIcons$6;Ljava/text/Collator;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 418
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$6$1;->this$0:Ldev/flexy/controlcenter/NcIcons$6;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$6$1;->val$col:Ljava/text/Collator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ldev/flexy/controlcenter/NcIcons$App;Ldev/flexy/controlcenter/NcIcons$App;)I
    .registers 6

    .line 421
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$6$1;->val$col:Ljava/text/Collator;

    iget-object v1, p1, Ldev/flexy/controlcenter/NcIcons$App;->label:Ljava/lang/String;

    iget-object v2, p2, Ldev/flexy/controlcenter/NcIcons$App;->label:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 422
    if-eqz v0, :cond_d

    goto :goto_15

    :cond_d
    iget-object p1, p1, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    iget-object p2, p2, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    :goto_15
    return v0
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

    .line 418
    check-cast p1, Ldev/flexy/controlcenter/NcIcons$App;

    check-cast p2, Ldev/flexy/controlcenter/NcIcons$App;

    invoke-virtual {p0, p1, p2}, Ldev/flexy/controlcenter/NcIcons$6$1;->compare(Ldev/flexy/controlcenter/NcIcons$App;Ldev/flexy/controlcenter/NcIcons$App;)I

    move-result p1

    return p1
.end method
