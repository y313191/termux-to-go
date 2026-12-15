.class Lcom/termux/app/ux/UxWebDebug$Panel$25;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->showNetDetail(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

.field final synthetic val$furl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Panel;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2196
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$25;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iput-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$25;->val$furl:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2198
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$25;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    const-string p2, "\u8bf7\u6c42\u7f51\u5740"

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$25;->val$furl:Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$3100(Lcom/termux/app/ux/UxWebDebug$Panel;Ljava/lang/String;Ljava/lang/String;)V

    .line 2199
    return-void
.end method
