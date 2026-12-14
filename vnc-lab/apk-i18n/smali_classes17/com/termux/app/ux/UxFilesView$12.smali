.class Lcom/termux/app/ux/UxFilesView$12;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->addSearch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 724
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$12;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 732
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$12;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxFilesView;->access$1402(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)Ljava/lang/String;

    .line 733
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$12;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$1500(Lcom/termux/app/ux/UxFilesView;)Lcom/termux/app/ux/UxFilesView$Glyph;

    move-result-object p1

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$12;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$1400(Lcom/termux/app/ux/UxFilesView;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxFilesView$Glyph;->setVisibility(I)V

    .line 734
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$12;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxFilesView;->access$1600(Lcom/termux/app/ux/UxFilesView;Z)V

    .line 735
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 726
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 729
    return-void
.end method
