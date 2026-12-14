.class Lcom/termux/app/ux/UxBrowserPage$14;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->showMoreMenu(Landroid/view/View;)V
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

    .line 796
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$14;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 798
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_0

    .line 826
    const/4 p1, 0x0

    return p1

    .line 823
    :pswitch_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$14;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$2200(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 824
    return v0

    .line 820
    :pswitch_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$14;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$2100(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 821
    return v0

    .line 817
    :pswitch_2
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$14;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$2000(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 818
    return v0

    .line 814
    :pswitch_3
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$14;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1900(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 815
    return v0

    .line 811
    :pswitch_4
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$14;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1800(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 812
    return v0

    .line 808
    :pswitch_5
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$14;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1700(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 809
    return v0

    .line 805
    :pswitch_6
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$14;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$14;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v1}, Lcom/termux/app/ux/UxBrowserPage;->access$800(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxBrowserPage;->access$900(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    .line 806
    return v0

    .line 800
    :pswitch_7
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$14;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$300(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 801
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$14;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$300(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p1

    const-string v1, "https://www.bing.com/"

    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    .line 803
    :cond_0
    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
