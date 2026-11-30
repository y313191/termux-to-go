.class Lcom/termux/app/ux/UxFilesPage$5;
.super Ljava/lang/Object;
.source "UxFilesPage.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesPage;->addSearch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesPage;)V
    .locals 0

    .line 515
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage$5;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 523
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage$5;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxFilesPage;->access$802(Lcom/termux/app/ux/UxFilesPage;Ljava/lang/String;)Ljava/lang/String;

    .line 524
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$5;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesPage;->access$900(Lcom/termux/app/ux/UxFilesPage;)Landroid/widget/ImageView;

    move-result-object p1

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage$5;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesPage;->access$800(Lcom/termux/app/ux/UxFilesPage;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 525
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$5;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxFilesPage;->access$1000(Lcom/termux/app/ux/UxFilesPage;Z)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
