.class Lcom/termux/app/ux/UxWebDebug$Panel$24;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->netRow(Lorg/json/JSONObject;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

.field final synthetic val$e:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Panel;Lorg/json/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2089
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$24;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iput-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$24;->val$e:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2091
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$24;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$24;->val$e:Lorg/json/JSONObject;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$2800(Lcom/termux/app/ux/UxWebDebug$Panel;Lorg/json/JSONObject;)V

    .line 2092
    return-void
.end method
