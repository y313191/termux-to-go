.class Lcom/termux/app/ux/UxWebDebug$Panel$14;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->buildConsoleTab()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxWebDebug$Panel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 1405
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$14;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 1407
    const/4 p1, 0x2

    if-eq p2, p1, :cond_1

    if-eqz p3, :cond_0

    .line 1408
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 p2, 0x42

    if-ne p1, p2, :cond_0

    goto :goto_0

    .line 1412
    :cond_0
    const/4 p1, 0x0

    return p1

    .line 1409
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$14;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-static {p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$1800(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    .line 1410
    const/4 p1, 0x1

    return p1
.end method
