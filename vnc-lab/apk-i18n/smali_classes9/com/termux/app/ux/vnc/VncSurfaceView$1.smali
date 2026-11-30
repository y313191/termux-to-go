.class Lcom/termux/app/ux/vnc/VncSurfaceView$1;
.super Landroid/view/inputmethod/BaseInputConnection;
.source "VncSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/vnc/VncSurfaceView;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/vnc/VncSurfaceView;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/vnc/VncSurfaceView;Landroid/view/View;Z)V
    .locals 0
    .param p1, "this$0"    # Lcom/termux/app/ux/vnc/VncSurfaceView;
    .param p2, "arg0"    # Landroid/view/View;
    .param p3, "arg1"    # Z

    .line 583
    iput-object p1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$1;->this$0:Lcom/termux/app/ux/vnc/VncSurfaceView;

    invoke-direct {p0, p2, p3}, Landroid/view/inputmethod/BaseInputConnection;-><init>(Landroid/view/View;Z)V

    return-void
.end method


# virtual methods
.method public commitText(Ljava/lang/CharSequence;I)Z
    .locals 2
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "newCursorPosition"    # I

    .line 586
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$1;->this$0:Lcom/termux/app/ux/vnc/VncSurfaceView;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/vnc/VncSurfaceView;->access$000(Lcom/termux/app/ux/vnc/VncSurfaceView;Ljava/lang/String;)V

    .line 587
    const/4 v0, 0x1

    return v0
.end method

.method public deleteSurroundingText(II)Z
    .locals 3
    .param p1, "beforeLength"    # I
    .param p2, "afterLength"    # I

    .line 607
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p1, :cond_0

    iget-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$1;->this$0:Lcom/termux/app/ux/vnc/VncSurfaceView;

    const v2, 0xff08

    invoke-static {v1, v2}, Lcom/termux/app/ux/vnc/VncSurfaceView;->access$200(Lcom/termux/app/ux/vnc/VncSurfaceView;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 608
    .end local v0    # "i":I
    :cond_0
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_1
    if-ge v0, p2, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$1;->this$0:Lcom/termux/app/ux/vnc/VncSurfaceView;

    const v2, 0xffff

    invoke-static {v1, v2}, Lcom/termux/app/ux/vnc/VncSurfaceView;->access$200(Lcom/termux/app/ux/vnc/VncSurfaceView;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 609
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public performEditorAction(I)Z
    .locals 1
    .param p1, "actionCode"    # I

    .line 601
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$1;->this$0:Lcom/termux/app/ux/vnc/VncSurfaceView;

    invoke-static {v0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->access$100(Lcom/termux/app/ux/vnc/VncSurfaceView;)V

    .line 602
    const/4 v0, 0x1

    return v0
.end method

.method public sendKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 592
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x42

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    .line 593
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$1;->this$0:Lcom/termux/app/ux/vnc/VncSurfaceView;

    invoke-static {v0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->access$100(Lcom/termux/app/ux/vnc/VncSurfaceView;)V

    .line 594
    :cond_0
    return v2

    .line 596
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$1;->this$0:Lcom/termux/app/ux/vnc/VncSurfaceView;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/vnc/VncSurfaceView;->injectKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-super {p0, p1}, Landroid/view/inputmethod/BaseInputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :cond_3
    :goto_0
    return v2
.end method
