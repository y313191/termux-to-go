.class Lcom/termux/app/ux/UxTextEditor$1;
.super Ljava/lang/Object;
.source "UxTextEditor.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxTextEditor;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxTextEditor;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxTextEditor;)V
    .locals 0
    .param p1, "this$0"    # Lcom/termux/app/ux/UxTextEditor;

    .line 125
    iput-object p1, p0, Lcom/termux/app/ux/UxTextEditor$1;->this$0:Lcom/termux/app/ux/UxTextEditor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 2
    .param p1, "s"    # Landroid/text/Editable;

    .line 129
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor$1;->this$0:Lcom/termux/app/ux/UxTextEditor;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxTextEditor;->access$002(Lcom/termux/app/ux/UxTextEditor;Z)Z

    .line 130
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor$1;->this$0:Lcom/termux/app/ux/UxTextEditor;

    invoke-static {v0}, Lcom/termux/app/ux/UxTextEditor;->access$100(Lcom/termux/app/ux/UxTextEditor;)V

    .line 131
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "count"    # I
    .param p4, "after"    # I

    .line 126
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I
    .param p4, "count"    # I

    .line 127
    return-void
.end method
