.class Lcom/termux/app/ux/UxClickService$9;
.super Ljava/lang/Object;
.source "UxClickService.java"

# interfaces
.implements Lcom/termux/app/ux/UxClickOverlay$NameListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickService;->stopRecording(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxClickService;

.field final synthetic val$h:I

.field final synthetic val$points:Ljava/util/List;

.field final synthetic val$w:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickService;IILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 959
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService$9;->this$0:Lcom/termux/app/ux/UxClickService;

    iput p2, p0, Lcom/termux/app/ux/UxClickService$9;->val$w:I

    iput p3, p0, Lcom/termux/app/ux/UxClickService$9;->val$h:I

    iput-object p4, p0, Lcom/termux/app/ux/UxClickService$9;->val$points:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNameCancelled()V
    .locals 2

    .line 984
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$9;->this$0:Lcom/termux/app/ux/UxClickService;

    const-string v1, "\u5df2\u4e22\u5f03\u5f55\u5236"

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxClickService;->access$700(Lcom/termux/app/ux/UxClickService;Ljava/lang/String;)V

    .line 985
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$9;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$1200(Lcom/termux/app/ux/UxClickService;)V

    .line 986
    return-void
.end method

.method public onNameConfirmed(Ljava/lang/String;)V
    .locals 4

    .line 962
    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 963
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    .line 964
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u914d\u7f6e "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$9;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 966
    :cond_1
    new-instance v0, Lcom/termux/app/ux/UxClickStore$Script;

    invoke-direct {v0}, Lcom/termux/app/ux/UxClickStore$Script;-><init>()V

    .line 967
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    .line 968
    iput-object p1, v0, Lcom/termux/app/ux/UxClickStore$Script;->name:Ljava/lang/String;

    .line 969
    iget v1, p0, Lcom/termux/app/ux/UxClickService$9;->val$w:I

    iput v1, v0, Lcom/termux/app/ux/UxClickStore$Script;->w:I

    .line 970
    iget v1, p0, Lcom/termux/app/ux/UxClickService$9;->val$h:I

    iput v1, v0, Lcom/termux/app/ux/UxClickStore$Script;->h:I

    .line 971
    iget-object v1, v0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$9;->val$points:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 972
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$9;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1, v0}, Lcom/termux/app/ux/UxClickStore;->add(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Script;)V

    .line 973
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$9;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 974
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$9;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v1

    iget-wide v2, v0, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    iput-wide v2, v1, Lcom/termux/app/ux/UxClickStore$Settings;->selectedConfigId:J

    .line 975
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$9;->this$0:Lcom/termux/app/ux/UxClickService;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$9;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v2}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 977
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$9;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1, v0}, Lcom/termux/app/ux/UxClickService;->access$202(Lcom/termux/app/ux/UxClickService;Lcom/termux/app/ux/UxClickStore$Script;)Lcom/termux/app/ux/UxClickStore$Script;

    .line 978
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$9;->this$0:Lcom/termux/app/ux/UxClickService;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u4fdd\u5b58\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxClickService;->access$700(Lcom/termux/app/ux/UxClickService;Ljava/lang/String;)V

    .line 979
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$9;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$1200(Lcom/termux/app/ux/UxClickService;)V

    .line 980
    return-void
.end method
