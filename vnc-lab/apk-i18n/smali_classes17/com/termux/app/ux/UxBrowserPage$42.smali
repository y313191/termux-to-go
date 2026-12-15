.class Lcom/termux/app/ux/UxBrowserPage$42;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Lcom/termux/app/ux/UxDialog$RowClick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->showContextMenu(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPage;

.field final synthetic val$el:Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;

.field final synthetic val$img:Ljava/lang/String;

.field final synthetic val$kinds:Ljava/util/List;

.field final synthetic val$link:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/util/List;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2241
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$42;->val$kinds:Ljava/util/List;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$42;->val$link:Ljava/lang/String;

    iput-object p4, p0, Lcom/termux/app/ux/UxBrowserPage$42;->val$el:Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;

    iput-object p5, p0, Lcom/termux/app/ux/UxBrowserPage$42;->val$img:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/app/Dialog;I)V
    .locals 1

    .line 2243
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$42;->val$kinds:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 2244
    packed-switch p1, :pswitch_data_0

    goto :goto_1

    .line 2264
    :pswitch_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$42;->val$img:Ljava/lang/String;

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "data:"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2265
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string p2, "\u6b64\u56fe\u7247\u4e0d\u652f\u6301\u5355\u72ec\u6253\u5f00"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 2266
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 2268
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$42;->val$img:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$3400(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    .line 2270
    goto :goto_1

    .line 2261
    :pswitch_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    const-string p2, "\u56fe\u7247\u5730\u5740"

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$42;->val$img:Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lcom/termux/app/ux/UxBrowserPage;->access$5200(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V

    .line 2262
    goto :goto_1

    .line 2258
    :pswitch_2
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$42;->val$img:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$5400(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    .line 2259
    goto :goto_1

    .line 2255
    :pswitch_3
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$42;->val$link:Ljava/lang/String;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$42;->val$el:Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->linkText:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$42;->val$el:Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->linkText:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$42;->val$link:Ljava/lang/String;

    :goto_0
    invoke-static {p1, p2, v0}, Lcom/termux/app/ux/UxBrowserPage;->access$5300(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V

    .line 2256
    goto :goto_1

    .line 2252
    :pswitch_4
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    const-string p2, "\u94fe\u63a5"

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$42;->val$link:Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lcom/termux/app/ux/UxBrowserPage;->access$5200(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V

    .line 2253
    goto :goto_1

    .line 2249
    :pswitch_5
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$42;->val$link:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$5100(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    .line 2250
    goto :goto_1

    .line 2246
    :pswitch_6
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$42;->val$link:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$3400(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    .line 2247
    nop

    .line 2274
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
