.class Lcom/termux/app/ux/UxBrowserPage$37;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->buildFindBar(Landroid/content/Context;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 1990
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$37;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 1999
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 1992
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 1995
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$37;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$4300(Lcom/termux/app/ux/UxBrowserPage;I)V

    .line 1996
    return-void
.end method
