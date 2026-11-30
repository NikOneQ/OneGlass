.class final synthetic Ldev/flexy/controlcenter/EditCatalog$$Lambda$1;
.super Ljava/lang/Object;
.source "EditCatalog.java"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field private final arg$1:Ljava/text/Collator;


# direct methods
.method private constructor <init>(Ljava/text/Collator;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/EditCatalog$$Lambda$1;->arg$1:Ljava/text/Collator;

    return-void
.end method

.method public static lambdaFactory$(Ljava/text/Collator;)Ljava/util/Comparator;
    .registers 2

    new-instance v0, Ldev/flexy/controlcenter/EditCatalog$$Lambda$1;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/EditCatalog$$Lambda$1;-><init>(Ljava/text/Collator;)V

    return-object v0
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog$$Lambda$1;->arg$1:Ljava/text/Collator;

    check-cast p1, Ldev/flexy/controlcenter/EditCatalog$Section;

    check-cast p2, Ldev/flexy/controlcenter/EditCatalog$Section;

    invoke-static {v0, p1, p2}, Ldev/flexy/controlcenter/EditCatalog;->lambda$sortSections$0(Ljava/text/Collator;Ldev/flexy/controlcenter/EditCatalog$Section;Ldev/flexy/controlcenter/EditCatalog$Section;)I

    move-result v0

    return v0
.end method
