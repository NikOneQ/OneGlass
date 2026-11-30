.class Ldev/flexy/controlcenter/EditGallery$1;
.super Ljava/lang/Object;
.source "EditGallery.java"

# interfaces
.implements Ldev/flexy/controlcenter/EditSearch$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/EditGallery;->startTyping(Ldev/flexy/controlcenter/CCView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/EditGallery;

.field final synthetic val$cc:Ldev/flexy/controlcenter/CCView;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/EditGallery;Ldev/flexy/controlcenter/CCView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 932
    iput-object p1, p0, Ldev/flexy/controlcenter/EditGallery$1;->this$0:Ldev/flexy/controlcenter/EditGallery;

    iput-object p2, p0, Ldev/flexy/controlcenter/EditGallery$1;->val$cc:Ldev/flexy/controlcenter/CCView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone()V
    .registers 3

    .prologue
    .line 944
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery$1;->this$0:Ldev/flexy/controlcenter/EditGallery;

    const/4 v1, 0x0

    # setter for: Ldev/flexy/controlcenter/EditGallery;->typing:Z
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/EditGallery;->access$402(Ldev/flexy/controlcenter/EditGallery;Z)Z

    .line 945
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery$1;->this$0:Ldev/flexy/controlcenter/EditGallery;

    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery$1;->val$cc:Ldev/flexy/controlcenter/CCView;

    # invokes: Ldev/flexy/controlcenter/EditGallery;->updateMax(Ldev/flexy/controlcenter/CCView;)V
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/EditGallery;->access$500(Ldev/flexy/controlcenter/EditGallery;Ldev/flexy/controlcenter/CCView;)V

    .line 946
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery$1;->val$cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 947
    return-void
.end method

.method public onFailed()V
    .registers 3

    .prologue
    .line 951
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery$1;->this$0:Ldev/flexy/controlcenter/EditGallery;

    const/4 v1, 0x0

    # setter for: Ldev/flexy/controlcenter/EditGallery;->typing:Z
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/EditGallery;->access$402(Ldev/flexy/controlcenter/EditGallery;Z)Z

    .line 952
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery$1;->val$cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 953
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery$1;->this$0:Ldev/flexy/controlcenter/EditGallery;

    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery$1;->val$cc:Ldev/flexy/controlcenter/CCView;

    # invokes: Ldev/flexy/controlcenter/EditGallery;->sectionMenu(Ldev/flexy/controlcenter/CCView;)V
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/EditGallery;->access$600(Ldev/flexy/controlcenter/EditGallery;Ldev/flexy/controlcenter/CCView;)V

    .line 954
    return-void
.end method

.method public onText(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 935
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery$1;->this$0:Ldev/flexy/controlcenter/EditGallery;

    if-eqz p1, :cond_24

    :goto_4
    # setter for: Ldev/flexy/controlcenter/EditGallery;->query:Ljava/lang/String;
    invoke-static {v0, p1}, Ldev/flexy/controlcenter/EditGallery;->access$002(Ldev/flexy/controlcenter/EditGallery;Ljava/lang/String;)Ljava/lang/String;

    .line 936
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery$1;->this$0:Ldev/flexy/controlcenter/EditGallery;

    const/4 v1, 0x0

    # setter for: Ldev/flexy/controlcenter/EditGallery;->section:Ljava/lang/String;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/EditGallery;->access$102(Ldev/flexy/controlcenter/EditGallery;Ljava/lang/String;)Ljava/lang/String;

    .line 937
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery$1;->this$0:Ldev/flexy/controlcenter/EditGallery;

    # getter for: Ldev/flexy/controlcenter/EditGallery;->scroll:Ldev/flexy/controlcenter/Glass$Spring;
    invoke-static {v0}, Ldev/flexy/controlcenter/EditGallery;->access$200(Ldev/flexy/controlcenter/EditGallery;)Ldev/flexy/controlcenter/Glass$Spring;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 938
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery$1;->this$0:Ldev/flexy/controlcenter/EditGallery;

    iget-object v1, p0, Ldev/flexy/controlcenter/EditGallery$1;->val$cc:Ldev/flexy/controlcenter/CCView;

    # invokes: Ldev/flexy/controlcenter/EditGallery;->relayoutContent(Ldev/flexy/controlcenter/CCView;)V
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/EditGallery;->access$300(Ldev/flexy/controlcenter/EditGallery;Ldev/flexy/controlcenter/CCView;)V

    .line 939
    iget-object v0, p0, Ldev/flexy/controlcenter/EditGallery$1;->val$cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 940
    return-void

    .line 935
    :cond_24
    const-string p1, ""

    goto :goto_4
.end method
