.class Lcom/termux/app/ux/UxWebDebug$Panel$33;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->addAppRow(Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$value:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Panel;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2479
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$33;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iput-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$33;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lcom/termux/app/ux/UxWebDebug$Panel$33;->val$value:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 2481
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$33;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$33;->val$key:Ljava/lang/String;

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$33;->val$value:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$3100(Lcom/termux/app/ux/UxWebDebug$Panel;Ljava/lang/String;Ljava/lang/String;)V

    .line 2482
    return-void
.end method
