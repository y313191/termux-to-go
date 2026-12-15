.class Lcom/termux/app/ux/UxWebDebug$Panel$6;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Panel;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1050
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$6;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iput p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$6;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1052
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$6;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$6;->val$idx:I

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$1400(Lcom/termux/app/ux/UxWebDebug$Panel;I)V

    .line 1053
    return-void
.end method
