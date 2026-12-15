.class Lcom/termux/app/ux/UxWebDebug$Panel$29;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->renderSources(Lorg/json/JSONArray;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Panel;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2328
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$29;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iput p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$29;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2330
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$29;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$29;->val$index:I

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$3300(Lcom/termux/app/ux/UxWebDebug$Panel;I)V

    .line 2331
    return-void
.end method
