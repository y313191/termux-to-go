.class public final Lcom/termux/app/ux/UxOvpnEditor;
.super Ljava/lang/Object;
.source "UxOvpnEditor.java"


# instance fields
.field private final activity:Lcom/termux/app/ux/UxShellActivity;

.field private final choices:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dialog:Landroid/app/Dialog;

.field private final doc:Lcom/termux/app/ux/UxOvpnDoc;

.field private final onSaved:Ljava/lang/Runnable;

.field private final originalName:Ljava/lang/String;

.field private previewView:Landroid/widget/TextView;

.field private final texts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/EditText;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Lcom/termux/app/ux/UxShellActivity;Lcom/termux/app/ux/UxVpnProfileStore$Profile;Ljava/lang/Runnable;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->texts:Ljava/util/Map;

    .line 40
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->choices:Ljava/util/Map;

    .line 44
    iput-object p1, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 45
    iget-object p1, p2, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    iput-object p1, p0, Lcom/termux/app/ux/UxOvpnEditor;->originalName:Ljava/lang/String;

    .line 46
    iget-object p1, p2, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->config:Ljava/lang/String;

    invoke-static {p1}, Lcom/termux/app/ux/UxOvpnDoc;->load(Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnDoc;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    .line 47
    iput-object p3, p0, Lcom/termux/app/ux/UxOvpnEditor;->onSaved:Ljava/lang/Runnable;

    .line 48
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxOvpnEditor;)Landroid/app/Dialog;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/termux/app/ux/UxOvpnEditor;->dialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxOvpnEditor;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/termux/app/ux/UxOvpnEditor;->save()V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxOvpnEditor;)Ljava/util/Map;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/termux/app/ux/UxOvpnEditor;->choices:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxOvpnEditor;Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/termux/app/ux/UxOvpnEditor;->fillChips(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxOvpnEditor;)Lcom/termux/app/ux/UxShellActivity;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    return-object p0
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxOvpnEditor;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/termux/app/ux/UxOvpnEditor;->buildPreviewText()V

    return-void
.end method

.method static applyFields(Lcom/termux/app/ux/UxOvpnDoc;Ljava/util/Map;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/termux/app/ux/UxOvpnDoc;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 624
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxOvpnMapper;->applyFields(Lcom/termux/app/ux/UxOvpnDoc;Ljava/util/Map;Ljava/util/Map;)V

    .line 625
    return-void
.end method

.method private applyToDoc()V
    .locals 4

    .line 610
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 611
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->texts:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 612
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 613
    goto :goto_0

    .line 614
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnEditor;->choices:Ljava/util/Map;

    invoke-static {v1, v0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->applyFields(Lcom/termux/app/ux/UxOvpnDoc;Ljava/util/Map;Ljava/util/Map;)V

    .line 615
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "appMode"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->choice(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxVpnAppStore;->setMode(Landroid/content/Context;Ljava/lang/String;)V

    .line 616
    return-void
.end method

.method private barAction(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 2

    .line 141
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 142
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 144
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 145
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 146
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 147
    return-object v0
.end method

.method private buildAdvanced(Landroid/widget/LinearLayout;)V
    .locals 9

    .line 482
    const/4 v0, 0x0

    const-string v1, "\u5ba2\u6237\u7aef\u884c\u4e3a\u3001\u4f20\u8f93\u8c03\u4f18\u3001\u8d1f\u8f7d"

    const-string v2, "\u9ad8\u7ea7"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->group(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 484
    const-string v0, "1"

    const-string v1, "0"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u5f00"

    const-string v4, "\u5173"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v5

    .line 486
    iget-object v6, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v7, "persist-tun"

    invoke-virtual {v6, v7}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    move-object v6, v0

    goto :goto_0

    :cond_0
    move-object v6, v1

    .line 485
    :goto_0
    const-string v7, "persistTun"

    invoke-direct {p0, v7, v2, v5, v6}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 484
    const-string v5, "\u6301\u4e45\u5316 tun"

    const/4 v6, 0x0

    invoke-direct {p0, p1, v5, v2, v6}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 487
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v5

    .line 489
    iget-object v7, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v8, "persist-key"

    invoke-virtual {v7, v8}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    move-object v7, v0

    goto :goto_1

    :cond_1
    move-object v7, v1

    .line 488
    :goto_1
    const-string v8, "persistKey"

    invoke-direct {p0, v8, v2, v5, v7}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 487
    const-string v5, "\u6301\u4e45\u5316 key"

    invoke-direct {p0, p1, v5, v2, v6}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 490
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v5

    .line 492
    iget-object v7, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v8, "nobind"

    invoke-virtual {v7, v8}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    move-object v7, v0

    goto :goto_2

    :cond_2
    move-object v7, v1

    .line 491
    :goto_2
    invoke-direct {p0, v8, v2, v5, v7}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 490
    const-string v5, "\u4e0d\u7ed1\u5b9a\u672c\u5730\u7aef\u53e3"

    invoke-direct {p0, p1, v5, v2, v6}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 493
    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v5

    .line 495
    iget-object v7, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v8, "float"

    invoke-virtual {v7, v8}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    move-object v7, v0

    goto :goto_3

    :cond_3
    move-object v7, v1

    .line 494
    :goto_3
    const-string v8, "floatOpt"

    invoke-direct {p0, v8, v2, v5, v7}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 493
    const-string v5, "\u6d6e\u52a8\u670d\u52a1\u5668"

    const-string v7, "\u5141\u8bb8\u670d\u52a1\u5668\u6539\u53d8\u6e90\u5730\u5740\u540e\u7ee7\u7eed\u4f1a\u8bdd\u3002"

    invoke-direct {p0, p1, v5, v2, v7}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 497
    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v3

    .line 499
    iget-object v4, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v5, "remote-random"

    invoke-virtual {v4, v5}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_4

    :cond_4
    move-object v0, v1

    .line 498
    :goto_4
    const-string v1, "remoteRandom"

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 497
    const-string v1, "\u8d1f\u8f7d\u5747\u8861\uff08\u591a\u670d\u52a1\u5668\u968f\u673a\uff09"

    const-string v2, "\u591a\u53f0\u670d\u52a1\u5668\u65f6\u968f\u673a\u521d\u59cb\u987a\u5e8f\uff0c\u907f\u514d\u90fd\u538b\u5728\u7b2c\u4e00\u53f0\u3002"

    invoke-direct {p0, p1, v1, v0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 502
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "tun-mtu"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u9ed8\u8ba4 1500"

    const-string v2, "tunMtu"

    invoke-direct {p0, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "TUN MTU"

    invoke-direct {p0, p1, v1, v0, v6}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 503
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "mssfix"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u5982 1450"

    invoke-direct {p0, v1, v0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "MSS \u4fee\u6b63"

    invoke-direct {p0, p1, v1, v0, v6}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 504
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "fragment"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u5982 1300"

    invoke-direct {p0, v1, v0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u5206\u7247\u5927\u5c0f"

    invoke-direct {p0, p1, v1, v0, v6}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 506
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "compress"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 507
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v3, "comp-lzo"

    invoke-virtual {v2, v3}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 508
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v3, "lzo"

    const-string v4, "off"

    const-string v5, "lz4"

    if-nez v0, :cond_5

    move-object v0, v5

    goto :goto_5

    :cond_5
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    move-object v0, v3

    goto :goto_5

    :cond_6
    move-object v0, v4

    .line 509
    :goto_5
    filled-new-array {v4, v5, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "LZ4"

    const-string v4, "LZO"

    const-string v5, "\u5173\u95ed"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    const-string v1, "\u5fc5\u987b\u4e0e\u670d\u52a1\u5668\u4e00\u81f4\uff0c\u4e0d\u4e00\u81f4\u4f1a\u8fde\u4e0a\u4f46\u4f20\u4e0d\u4e86\u6570\u636e\u3002"

    const-string v2, "\u538b\u7f29"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 513
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "keepalive"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->getArgs(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxOvpnEditor;->joinArgs([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u5982 10 60"

    invoke-direct {p0, v1, v0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u4fdd\u6d3b"

    invoke-direct {p0, p1, v1, v0, v6}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 514
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "reneg-sec"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u9ed8\u8ba4 3600"

    const-string v2, "renegSec"

    invoke-direct {p0, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u91cd\u534f\u5546\u95f4\u9694\uff08\u79d2\uff09"

    invoke-direct {p0, p1, v1, v0, v6}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 515
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "verb"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "0-11\uff0c\u9ed8\u8ba4 3"

    invoke-direct {p0, v1, v0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u65e5\u5fd7\u7ea7\u522b"

    invoke-direct {p0, p1, v1, v0, v6}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 516
    return-void
.end method

.method private buildApps(Landroid/widget/LinearLayout;)V
    .locals 5

    .line 519
    const/4 v0, 0x0

    const-string v1, "\u5206\u6d41\uff1a\u5168\u90e8\u5e94\u7528 / \u4ec5\u9009\u4e2d / \u6392\u9664\u9009\u4e2d"

    const-string v2, "\u5141\u8bb8\u7684\u5e94\u7528"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->group(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 520
    const-string v0, "allow"

    const-string v1, "exclude"

    const-string v2, "all"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u4ec5\u9009\u4e2d"

    const-string v2, "\u6392\u9664\u9009\u4e2d"

    const-string v3, "\u5168\u90e8\u5e94\u7528"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 523
    invoke-static {v2}, Lcom/termux/app/ux/UxVpnAppStore;->mode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 520
    const-string v3, "appMode"

    invoke-direct {p0, v3, v0, v1, v2}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    const-string v1, "\u300c\u4ec5\u9009\u4e2d\u300d\u53ea\u6709\u9009\u4e2d\u7684\u5e94\u7528\u8d70 VPN\uff1b\u300c\u6392\u9664\u9009\u4e2d\u300d\u8ba9\u9009\u4e2d\u7684\u5e94\u7528\u7ed5\u8fc7 VPN\u3002"

    const-string v2, "\u5206\u6d41\u65b9\u5f0f"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 526
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u9009\u62e9\u5e94\u7528\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxVpnAppStore;->apps(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->barAction(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 528
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    const/16 v3, 0x3e7

    invoke-static {v1, v2, v3}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 529
    const/16 v1, 0xe

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v2

    const/16 v3, 0x9

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 530
    new-instance v1, Lcom/termux/app/ux/UxOvpnEditor$5;

    invoke-direct {v1, p0, v0}, Lcom/termux/app/ux/UxOvpnEditor$5;-><init>(Lcom/termux/app/ux/UxOvpnEditor;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 541
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 542
    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 543
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 544
    return-void
.end method

.method private buildAuth(Landroid/widget/LinearLayout;)V
    .locals 9

    .line 431
    const/4 v0, 0x1

    const-string v1, "\u8bc1\u4e66\u3001TLS\u3001\u7b97\u6cd5"

    const-string v2, "\u8ba4\u8bc1\u548c\u52a0\u5bc6"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->group(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 433
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "ca"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->getBlock(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "-----BEGIN CERTIFICATE-----"

    const/4 v3, 0x4

    invoke-direct {p0, v1, v0, v2, v3}, Lcom/termux/app/ux/UxOvpnEditor;->multi(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u5185\u8054 PEM \u5185\u5bb9\uff0c\u7c98\u8d34\u5373\u53ef\u3002"

    const-string v4, "CA \u8bc1\u4e66"

    invoke-direct {p0, p1, v4, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 435
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "cert"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->getBlock(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0, v2, v3}, Lcom/termux/app/ux/UxOvpnEditor;->multi(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u5ba2\u6237\u7aef\u8bc1\u4e66"

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 437
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "key"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->getBlock(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "-----BEGIN PRIVATE KEY-----"

    invoke-direct {p0, v1, v0, v4, v3}, Lcom/termux/app/ux/UxOvpnEditor;->multi(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u52a0\u5bc6\u79c1\u94a5\u4f1a\u5728\u8fde\u63a5\u65f6\u8be2\u95ee\u5bc6\u7801\u3002"

    const-string v3, "\u5ba2\u6237\u7aef\u79c1\u94a5"

    invoke-direct {p0, p1, v3, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 440
    const-string v0, "0"

    const-string v1, "1"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u5426"

    const-string v5, "\u662f"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v6

    .line 442
    iget-object v7, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v8, "auth-user-pass"

    invoke-virtual {v7, v8}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    move-object v7, v1

    goto :goto_0

    :cond_0
    move-object v7, v0

    .line 441
    :goto_0
    const-string v8, "authUserPass"

    invoke-direct {p0, v8, v3, v6, v7}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 440
    const-string v6, "\u8d26\u53f7\u5bc6\u7801\u8ba4\u8bc1"

    const-string v7, "\u6253\u5f00\u540e\u8fde\u63a5\u65f6\u5f39\u7a97\u8f93\u5165\u7528\u6237\u540d\u548c\u5bc6\u7801\u3002"

    invoke-direct {p0, p1, v6, v3, v7}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 444
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 446
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v6, "auth-nocache"

    invoke-virtual {v5, v6}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    move-object v5, v1

    goto :goto_1

    :cond_1
    move-object v5, v0

    .line 445
    :goto_1
    const-string v6, "authNocache"

    invoke-direct {p0, v6, v3, v4, v5}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 444
    const-string v4, "\u4e0d\u7f13\u5b58\u5bc6\u7801"

    invoke-direct {p0, p1, v4, v3, v2}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 448
    nop

    .line 449
    nop

    .line 450
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v4, "tls-crypt"

    invoke-virtual {v3, v4}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v3

    const-string v5, "none"

    const-string v6, "tls-auth"

    if-eqz v3, :cond_2

    .line 451
    move-object v3, v4

    goto :goto_2

    .line 452
    :cond_2
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    invoke-virtual {v3, v6}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 453
    move-object v3, v6

    goto :goto_2

    .line 452
    :cond_3
    move-object v3, v5

    .line 455
    :goto_2
    iget-object v7, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    invoke-virtual {v7, v3}, Lcom/termux/app/ux/UxOvpnDoc;->getBlock(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 456
    filled-new-array {v5, v6, v4}, [Ljava/lang/String;

    move-result-object v5

    const-string v8, "\u65e0"

    filled-new-array {v8, v6, v4}, [Ljava/lang/String;

    move-result-object v4

    const-string v6, "tlsMode"

    invoke-direct {p0, v6, v5, v4, v3}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    const-string v4, "\u670d\u52a1\u5668\u8981\u6c42 tls-auth \u6216 tls-crypt \u65f6\u5fc5\u987b\u914d\u7f6e\uff0c\u5426\u5219\u63e1\u624b\u4f1a\u88ab\u4e22\u5f03\u3002"

    const-string v5, "TLS \u8ba4\u8bc1"

    invoke-direct {p0, p1, v5, v3, v4}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 460
    const-string v3, "-----BEGIN OpenVPN Static key V1-----"

    const/4 v4, 0x3

    const-string v5, "tlsKey"

    invoke-direct {p0, v5, v7, v3, v4}, Lcom/termux/app/ux/UxOvpnEditor;->multi(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v3

    const-string v4, "\u4e0a\u9762\u9009\u4e86 tls-auth / tls-crypt \u65f6\u7c98\u8d34\u5bf9\u5e94\u7684\u9759\u6001\u5bc6\u94a5\u3002"

    const-string v5, "TLS \u5bc6\u94a5"

    invoke-direct {p0, p1, v5, v3, v4}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 462
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v4, "key-direction"

    invoke-virtual {v3, v4}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 463
    const-string v5, ""

    filled-new-array {v5, v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u9ed8\u8ba4"

    filled-new-array {v6, v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v7, "keyDir"

    invoke-direct {p0, v7, v5, v6, v3}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    const-string v5, "tls-auth \u5e38\u7528 1\uff1btls-crypt \u4e0d\u9700\u8981\u3002"

    invoke-direct {p0, p1, v4, v3, v5}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 467
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v4, "data-ciphers"

    invoke-virtual {v3, v4}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "AES-256-GCM:AES-128-GCM"

    const-string v5, "dataCiphers"

    invoke-direct {p0, v5, v3, v4}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    const-string v4, "\u591a\u4e2a\u7528\u5192\u53f7\u5206\u9694\u3002"

    const-string v5, "\u6570\u636e\u52a0\u5bc6\u7b97\u6cd5"

    invoke-direct {p0, p1, v5, v3, v4}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 469
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v4, "data-ciphers-fallback"

    invoke-virtual {v3, v4}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u5982 AES-256-CBC"

    const-string v5, "cipherFallback"

    invoke-direct {p0, v5, v3, v4}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    const-string v4, "\u8001\u670d\u52a1\u5668\u4e0d\u652f\u6301 NCP \u65f6\u4f7f\u7528\u3002"

    const-string v5, "\u56de\u9000\u7b97\u6cd5"

    invoke-direct {p0, p1, v5, v3, v4}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 471
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v4, "auth"

    invoke-virtual {v3, v4}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "SHA256"

    const-string v5, "authAlg"

    invoke-direct {p0, v5, v3, v4}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    const-string v4, "\u5305\u8ba4\u8bc1\u7b97\u6cd5"

    invoke-direct {p0, p1, v4, v3, v2}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 472
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v4, "tls-version-min"

    invoke-virtual {v3, v4}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u5982 1.2"

    const-string v5, "tlsMin"

    invoke-direct {p0, v5, v3, v4}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    const-string v4, "\u6700\u4f4e TLS \u7248\u672c"

    invoke-direct {p0, p1, v4, v3, v2}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 473
    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u5f00\u542f"

    const-string v4, "\u5173\u95ed"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 475
    iget-object v4, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v5, "remote-cert-tls"

    invoke-virtual {v4, v5}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    move-object v0, v1

    .line 474
    :cond_4
    const-string v1, "remoteCertTls"

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 473
    const-string v1, "\u6821\u9a8c\u670d\u52a1\u5668\u8bc1\u4e66"

    const-string v2, "\u5173\u95ed\u4f1a\u6709\u4e2d\u95f4\u4eba\u98ce\u9669\uff0c\u53ea\u5728\u81ea\u7b7e\u8c03\u8bd5\u65f6\u4e34\u65f6\u5173\u3002"

    invoke-direct {p0, p1, v1, v0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 477
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "verify-x509-name"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->getArgs(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxOvpnEditor;->joinArgs([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u5982 server"

    const-string v2, "verifyName"

    invoke-direct {p0, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u53ef\u9009\uff0c\u66f4\u5f3a\u7684\u4e3b\u673a\u540d\u6821\u9a8c\u3002"

    const-string v2, "\u670d\u52a1\u5668\u8bc1\u4e66\u540d"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 479
    return-void
.end method

.method private buildBasic(Landroid/widget/LinearLayout;)V
    .locals 6

    .line 307
    const/4 v0, 0x1

    const-string v1, "\u540d\u79f0\u3001\u8bbe\u5907\u7c7b\u578b\u3001OpenVPN \u517c\u5bb9\u7248\u672c"

    const-string v2, "\u57fa\u672c"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->group(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 308
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->originalName:Ljava/lang/String;

    const-string v1, "\u4f8b\u5982 \u516c\u53f8 VPN"

    const-string v2, "name"

    invoke-direct {p0, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "\u914d\u7f6e\u540d\u79f0"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 310
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "dev"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v0

    const-string v2, "tun"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    .line 311
    :goto_0
    const-string v3, "tap"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "tun\uff08\u4e09\u5c42\u8def\u7531\uff09"

    const-string v4, "tap\uff08\u4e8c\u5c42\uff0c\u9700 root\uff09"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 312
    invoke-direct {p0, v1, v2, v3, v0}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 311
    const-string v1, "\u7c7b\u578b"

    const-string v2, "Android \u53ea\u80fd\u5efa\u7acb tun\uff1btap \u9700\u8981 root \u548c\u4e13\u7528\u9a71\u52a8\uff0c\u9009\u4e86\u4e5f\u65e0\u6cd5\u8fde\u63a5\u3002"

    invoke-direct {p0, p1, v1, v0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 316
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "compat-mode"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 317
    const-string v1, "2.5.0"

    const-string v2, "2.6.0"

    const-string v3, ""

    const-string v4, "2.4.0"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "2.5"

    const-string v3, "2.6"

    const-string v4, "\u9ed8\u8ba4"

    const-string v5, "2.4"

    filled-new-array {v4, v5, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 318
    const-string v3, "compat"

    invoke-direct {p0, v3, v1, v2, v0}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 317
    const-string v1, "\u517c\u5bb9\u6a21\u5f0f"

    const-string v2, "\u8001\u670d\u52a1\u5668\u63e1\u624b\u5931\u8d25\u65f6\u53ef\u6307\u5b9a 2.4 \u884c\u4e3a\u3002"

    invoke-direct {p0, p1, v1, v0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 321
    return-void
.end method

.method private buildIpDns(Landroid/widget/LinearLayout;)V
    .locals 5

    .line 373
    const/4 v0, 0x0

    const-string v1, "\u672c\u5730\u5730\u5740\u3001DNS \u4e0e\u641c\u7d22\u57df"

    const-string v2, "IP \u548c DNS"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->group(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 375
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "ifconfig"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->getArgs(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxOvpnEditor;->joinArgs([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 376
    const-string v2, "ip mask"

    invoke-direct {p0, v1, v0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u4e00\u822c\u7559\u7a7a\u7531\u670d\u52a1\u5668\u63a8\u9001\uff1b\u9759\u6001\u5206\u914d\u65f6\u586b\u5199\uff0c\u5982 10.8.0.6 255.255.255.0\u3002"

    const-string v2, "\u672c\u5730\u5730\u5740"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 379
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "DNS"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->getDhcp(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxOvpnEditor;->join(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1.1.1.1, 8.8.8.8"

    const-string v2, "dnsList"

    invoke-direct {p0, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u591a\u4e2a\u7528\u9017\u53f7\u5206\u9694\u3002\u7559\u7a7a\u5219\u4f7f\u7528\u670d\u52a1\u5668\u63a8\u9001\u7684 DNS\u3002"

    const-string v2, "DNS \u670d\u52a1\u5668"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 381
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "DOMAIN"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->getDhcp(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxOvpnEditor;->join(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "corp.example.com"

    const-string v2, "domainList"

    invoke-direct {p0, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u591a\u4e2a\u7528\u9017\u53f7\u5206\u9694\u3002"

    const-string v2, "\u641c\u7d22\u57df"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 384
    const-string v0, "0"

    const-string v1, "1"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u5426"

    const-string v4, "\u662f"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 386
    invoke-direct {p0}, Lcom/termux/app/ux/UxOvpnEditor;->hasPullFilterDns()Z

    move-result v4

    if-eqz v4, :cond_0

    move-object v0, v1

    .line 385
    :cond_0
    const-string v1, "ignorePushedDns"

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 384
    const-string v1, "\u5ffd\u7565\u670d\u52a1\u5668\u63a8\u9001\u7684 DNS"

    const-string v2, "\u6253\u5f00\u540e\u53ea\u4f7f\u7528\u4e0a\u9762\u586b\u5199\u7684 DNS\u3002"

    invoke-direct {p0, p1, v1, v0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 388
    return-void
.end method

.method private buildPreview(Landroid/widget/LinearLayout;)V
    .locals 7

    .line 547
    const/4 v0, 0x0

    const-string v1, "\u4fdd\u5b58\u540e\u7684\u6700\u7ec8 .ovpn \u6587\u672c"

    const-string v2, "\u751f\u6210\u7684\u914d\u7f6e"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->group(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 549
    const-string v0, "\u6309\u5f53\u524d\u586b\u5199\u91cd\u65b0\u751f\u6210"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->barAction(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 550
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    const/16 v3, 0x3e7

    invoke-static {v1, v2, v3}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 551
    const/16 v1, 0xe

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v2

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 552
    new-instance v1, Lcom/termux/app/ux/UxOvpnEditor$6;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxOvpnEditor$6;-><init>(Lcom/termux/app/ux/UxOvpnEditor;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 558
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 560
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->previewView:Landroid/widget/TextView;

    .line 561
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->previewView:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 562
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->previewView:Landroid/widget/TextView;

    sget v1, Lcom/termux/app/ux/UxTokens;->INK_2:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 563
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->previewView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v3, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    const/16 v4, 0xa

    invoke-static {v1, v3, v4}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 564
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->previewView:Landroid/widget/TextView;

    const/16 v1, 0xc

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v3

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v5

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v1

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v6

    invoke-virtual {v0, v3, v5, v1, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 565
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->previewView:Landroid/widget/TextView;

    const-string v1, "\u70b9\u4e0a\u65b9\u6309\u94ae\u751f\u6210\u9884\u89c8"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 566
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 567
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 568
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->previewView:Landroid/widget/TextView;

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 569
    return-void
.end method

.method private buildPreviewText()V
    .locals 3

    .line 574
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->previewView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 575
    return-void

    .line 577
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxOvpnEditor;->applyToDoc()V

    .line 578
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxOvpnDoc;->toText()Ljava/lang/String;

    move-result-object v0

    .line 579
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->previewView:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v0, "\uff08\u7a7a\u914d\u7f6e\uff09"

    :cond_1
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 580
    return-void
.end method

.method private buildRouting(Landroid/widget/LinearLayout;)V
    .locals 8

    .line 400
    const-string v0, "\u5168\u5c40\u4ee3\u7406\u7531\u6b64\u63a7\u5236"

    const-string v1, "\u8def\u7531"

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/termux/app/ux/UxOvpnEditor;->group(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 402
    const-string v0, "1"

    const-string v1, "0"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u5f00\u542f"

    const-string v5, "\u5173\u95ed"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 404
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v6, "redirect-gateway"

    invoke-virtual {v5, v6}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    move-object v5, v0

    goto :goto_0

    :cond_0
    move-object v5, v1

    .line 403
    :goto_0
    const-string v6, "redirectGw"

    invoke-direct {p0, v6, v3, v4, v5}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 402
    const-string v4, "\u5168\u90e8\u6d41\u91cf\u8d70 VPN"

    const-string v5, "\u5f00\u542f\u5373\u5168\u5c40\u4ee3\u7406\uff1b\u5173\u95ed\u53ea\u8d70\u670d\u52a1\u5668\u63a8\u9001\u7684\u7f51\u6bb5\u3002"

    invoke-direct {p0, p1, v4, v3, v5}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 407
    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u5426"

    const-string v5, "\u662f"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 409
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v6, "route-nopull"

    invoke-virtual {v5, v6}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    .line 408
    :goto_1
    const-string v1, "routeNopull"

    invoke-direct {p0, v1, v3, v4, v0}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 407
    const-string v1, "\u5ffd\u7565\u670d\u52a1\u5668\u63a8\u9001\u7684\u8def\u7531"

    const-string v3, "\u6253\u5f00\u540e\u4ec5\u4f7f\u7528\u4e0b\u9762\u624b\u5199\u7684\u8def\u7531\u3002"

    invoke-direct {p0, p1, v1, v0, v3}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 412
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 413
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v3, "route"

    invoke-virtual {v1, v3}, Lcom/termux/app/ux/UxOvpnDoc;->getAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 414
    array-length v4, v3

    const/4 v5, 0x2

    if-lt v4, v5, :cond_3

    .line 415
    aget-object v4, v3, v2

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v6, 0x20

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v7, 0x1

    aget-object v7, v3, v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 416
    nop

    :goto_3
    array-length v4, v3

    if-ge v5, v4, :cond_2

    .line 417
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v7, v3, v5

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 416
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 419
    :cond_2
    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 421
    :cond_3
    goto :goto_2

    .line 422
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u7f51\u6bb5 \u63a9\u7801 [\u7f51\u5173]"

    const/4 v2, 0x3

    const-string v3, "routes"

    invoke-direct {p0, v3, v0, v1, v2}, Lcom/termux/app/ux/UxOvpnEditor;->multi(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u6bcf\u884c\u4e00\u6761\uff0c\u5982 192.168.10.0 255.255.255.0\u3002"

    const-string v2, "\u81ea\u5b9a\u4e49\u8def\u7531"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 425
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "route-metric"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u9ed8\u8ba4 0"

    const-string v2, "routeMetric"

    invoke-direct {p0, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u8def\u7531\u5ea6\u91cf"

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 426
    const-string v0, ""

    const-string v1, "subnet"

    const-string v3, "net30"

    filled-new-array {v0, v1, v3}, [Ljava/lang/String;

    move-result-object v0

    const-string v4, "\u9ed8\u8ba4"

    filled-new-array {v4, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    .line 427
    const-string v4, "topology"

    invoke-virtual {v3, v4}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 426
    invoke-direct {p0, v4, v0, v1, v3}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    const-string v1, "\u62d3\u6251"

    invoke-direct {p0, p1, v1, v0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 428
    return-void
.end method

.method private buildServers(Landroid/widget/LinearLayout;)V
    .locals 10

    .line 324
    const-string v0, "\u5730\u5740\u3001\u534f\u8bae\u3001\u4ee3\u7406\u3001\u8d85\u65f6\u4e0e\u91cd\u8bd5"

    const-string v1, "\u670d\u52a1\u5668\u5217\u8868"

    const/4 v2, 0x1

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/termux/app/ux/UxOvpnEditor;->group(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 326
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "remote"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->getAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 327
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 328
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 329
    array-length v4, v3

    if-nez v4, :cond_0

    .line 330
    goto :goto_0

    .line 332
    :cond_0
    const/4 v4, 0x0

    aget-object v4, v3, v4

    .line 333
    array-length v5, v3

    const-string v6, " "

    if-le v5, v2, :cond_1

    .line 334
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v5, v3, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 336
    :cond_1
    array-length v5, v3

    const/4 v7, 0x2

    if-le v5, v7, :cond_2

    .line 337
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v3, v3, v7

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 339
    :cond_2
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 340
    goto :goto_0

    .line 341
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    const-string v2, "remotes"

    const-string v3, "host port"

    invoke-direct {p0, v2, v0, v3, v1}, Lcom/termux/app/ux/UxOvpnEditor;->multi(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u6bcf\u884c\u4e00\u6761\uff1a\u5730\u5740 \u7aef\u53e3\uff0c\u5982 vpn.example.com 1194\u3002\u591a\u6761\u6309\u987a\u5e8f\u5c1d\u8bd5\u3002"

    const-string v2, "\u670d\u52a1\u5668"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 344
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "proto"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v0

    const-string v2, "udp"

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_4
    move-object v0, v2

    .line 345
    :goto_1
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "tcp"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v4, "tcp-client"

    if-eqz v0, :cond_5

    .line 346
    move-object v0, v4

    goto :goto_2

    :cond_5
    move-object v0, v2

    .line 347
    :goto_2
    filled-new-array {v2, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v4, "UDP"

    const-string v5, "TCP"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v1, v2, v4, v0}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    const-string v1, "\u5168\u5c40\u534f\u8bae\u3002\u5355\u6761\u670d\u52a1\u5668\u4e5f\u53ef\u5728\u884c\u672b\u5355\u72ec\u5199 udp / tcp\u3002"

    const-string v2, "\u534f\u8bae"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 351
    nop

    .line 352
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "http-proxy"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v0

    const-string v2, "socks-proxy"

    const-string v4, "none"

    const-string v5, "socks"

    const-string v6, "http"

    if-eqz v0, :cond_6

    .line 353
    move-object v0, v6

    goto :goto_3

    .line 354
    :cond_6
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 355
    move-object v0, v5

    goto :goto_3

    .line 354
    :cond_7
    move-object v0, v4

    .line 357
    :goto_3
    filled-new-array {v4, v6, v5}, [Ljava/lang/String;

    move-result-object v4

    const-string v7, "HTTP"

    const-string v8, "SOCKS"

    const-string v9, "\u4e0d\u4f7f\u7528"

    filled-new-array {v9, v7, v8}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "proxyType"

    invoke-direct {p0, v8, v4, v7, v0}, Lcom/termux/app/ux/UxOvpnEditor;->chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    const-string v7, "\u4ee3\u7406"

    const/4 v8, 0x0

    invoke-direct {p0, p1, v7, v4, v8}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 360
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->getArgs(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxOvpnEditor;->joinArgs([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    .line 361
    :cond_8
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxOvpnDoc;->getArgs(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxOvpnEditor;->joinArgs([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_9
    const-string v0, ""

    .line 362
    :goto_4
    const-string v1, "proxyAddr"

    invoke-direct {p0, v1, v0, v3}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u4ec5\u4e0a\u9762\u9009\u4e86\u4ee3\u7406\u65f6\u751f\u6548\u3002"

    const-string v2, "\u4ee3\u7406\u5730\u5740"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 364
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "connect-timeout"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "connTimeout"

    const-string v2, "\u9ed8\u8ba4\u4e0d\u9650"

    invoke-direct {p0, v1, v0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u8fde\u63a5\u8d85\u65f6\uff08\u79d2\uff09"

    invoke-direct {p0, p1, v1, v0, v8}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 366
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "server-poll-timeout"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u9ed8\u8ba4 120"

    const-string v3, "pollTimeout"

    invoke-direct {p0, v3, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u670d\u52a1\u5668\u54cd\u5e94\u8d85\u65f6\uff08\u79d2\uff09"

    invoke-direct {p0, p1, v1, v0, v8}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 368
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "connect-retry-max"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "retryMax"

    invoke-direct {p0, v1, v0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u6bcf\u53f0\u91cd\u8bd5\u6b21\u6570"

    invoke-direct {p0, p1, v1, v0, v8}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 369
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "resolv-retry"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u5982 infinite"

    const-string v2, "resolvRetry"

    invoke-direct {p0, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "\u57df\u540d\u89e3\u6790\u91cd\u8bd5"

    invoke-direct {p0, p1, v1, v0, v8}, Lcom/termux/app/ux/UxOvpnEditor;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V

    .line 370
    return-void
.end method

.method private buildTopBar()Landroid/view/View;
    .locals 7

    .line 106
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 107
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 108
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 109
    sget v2, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 110
    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v2

    invoke-virtual {v0, v3, v1, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 112
    const-string v2, "\u53d6\u6d88"

    sget v3, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/UxOvpnEditor;->barAction(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 113
    new-instance v3, Lcom/termux/app/ux/UxOvpnEditor$1;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxOvpnEditor$1;-><init>(Lcom/termux/app/ux/UxOvpnEditor;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x38

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 122
    const-string v3, "\u7f16\u8f91\u914d\u7f6e"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    const/high16 v3, 0x41880000    # 17.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 124
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 125
    sget v3, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 126
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 127
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    const-string v1, "\u4fdd\u5b58"

    sget v2, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxOvpnEditor;->barAction(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 130
    new-instance v2, Lcom/termux/app/ux/UxOvpnEditor$2;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxOvpnEditor$2;-><init>(Lcom/termux/app/ux/UxOvpnEditor;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 136
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v3

    invoke-direct {v2, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    return-object v0
.end method

.method private chips(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 1

    .line 264
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->choices:Ljava/util/Map;

    if-nez p4, :cond_0

    const-string p4, ""

    :cond_0
    invoke-interface {v0, p1, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    new-instance p4, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 266
    const/4 v0, 0x0

    invoke-virtual {p4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 267
    invoke-direct {p0, p4, p1, p2, p3}, Lcom/termux/app/ux/UxOvpnEditor;->fillChips(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 268
    return-object p4
.end method

.method private choice(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 633
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->choices:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 634
    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    return-object p1
.end method

.method private dp(I)I
    .locals 1

    .line 676
    int-to-float p1, p1

    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private field(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;)V
    .locals 6

    .line 211
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 212
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 213
    const/16 v1, 0x8

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 215
    new-instance v1, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 216
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 217
    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 218
    sget v3, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 219
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 222
    const/4 v3, 0x5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 223
    invoke-virtual {v0, p3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    if-eqz p4, :cond_0

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_0

    .line 226
    new-instance p3, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 227
    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 228
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 229
    sget p2, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 230
    const/4 p2, 0x4

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result p2

    invoke-virtual {p3, v2, p2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 231
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 233
    :cond_0
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    return-void
.end method

.method private fillChips(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 11

    .line 273
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 274
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->choices:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 275
    if-nez v0, :cond_0

    .line 276
    const-string v0, ""

    .line 278
    :cond_0
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, p3

    if-ge v2, v3, :cond_3

    .line 279
    aget-object v7, p3, v2

    .line 280
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 281
    aget-object v4, p4, v2

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 282
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 283
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 284
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 285
    if-eqz v4, :cond_1

    sget v5, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    goto :goto_1

    :cond_1
    sget v5, Lcom/termux/app/ux/UxTokens;->INK_2:I

    :goto_1
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 286
    const/16 v5, 0x3e7

    if-eqz v4, :cond_2

    .line 287
    iget-object v4, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v6, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {v4, v6, v5}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    goto :goto_2

    .line 288
    :cond_2
    iget-object v4, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v6, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    invoke-static {v4, v6, v5}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    .line 286
    :goto_2
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 289
    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v4

    invoke-virtual {v3, v5, v1, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 290
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setClickable(Z)V

    .line 291
    new-instance v4, Lcom/termux/app/ux/UxOvpnEditor$4;

    move-object v5, p0

    move-object v8, p1

    move-object v6, p2

    move-object v9, p3

    move-object v10, p4

    invoke-direct/range {v4 .. v10}, Lcom/termux/app/ux/UxOvpnEditor$4;-><init>(Lcom/termux/app/ux/UxOvpnEditor;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 298
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p2, 0x1e

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result p2

    const/4 p3, -0x2

    invoke-direct {p1, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 299
    const/4 p2, 0x6

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 300
    invoke-virtual {v8, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    add-int/lit8 v2, v2, 0x1

    move-object p2, v6

    move-object p1, v8

    move-object p3, v9

    goto :goto_0

    .line 302
    :cond_3
    move-object v5, p0

    return-void
.end method

.method private group(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/String;)Landroid/widget/LinearLayout;
    .locals 9

    .line 154
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 155
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 156
    invoke-static {v0}, Lcom/termux/app/ux/UxTokens;->applyCard(Landroid/view/View;)V

    .line 157
    const/16 v2, 0xe

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v3

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 158
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 159
    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 160
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 163
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 164
    const/16 v6, 0x10

    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 165
    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v7

    invoke-virtual {p1, v2, v6, v2, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 166
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 167
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 170
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 171
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 172
    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    const/high16 p2, 0x41880000    # 17.0f

    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 174
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 175
    sget p2, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 176
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 177
    const/high16 p2, 0x41400000    # 12.0f

    if-eqz p4, :cond_0

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_0

    .line 178
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 179
    invoke-virtual {v7, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 180
    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 181
    sget p4, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v7, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 182
    const/4 p4, 0x2

    invoke-direct {p0, p4}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result p4

    invoke-virtual {v7, v2, p4, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 183
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 185
    :cond_0
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {p4, v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v6, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    new-instance p4, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p4, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 188
    if-eqz p3, :cond_1

    const-string v6, "\u6536\u8d77"

    goto :goto_0

    :cond_1
    const-string v6, "\u5c55\u5f00"

    :goto_0
    invoke-virtual {p4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 190
    sget p2, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 191
    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 193
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p2, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 194
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 195
    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v1

    invoke-virtual {p2, v2, v2, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 196
    if-eqz p3, :cond_2

    goto :goto_1

    :cond_2
    const/16 v2, 0x8

    :goto_1
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 197
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    new-instance p3, Lcom/termux/app/ux/UxOvpnEditor$3;

    invoke-direct {p3, p0, p2, p4}, Lcom/termux/app/ux/UxOvpnEditor$3;-><init>(Lcom/termux/app/ux/UxOvpnEditor;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 207
    return-object p2
.end method

.method private hasPullFilterDns()Z
    .locals 3

    .line 391
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    const-string v1, "pull-filter"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->getAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 392
    invoke-static {v1}, Lcom/termux/app/ux/UxOvpnEditor;->joinArgs([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "dhcp-option DNS"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 393
    const/4 v0, 0x1

    return v0

    .line 395
    :cond_0
    goto :goto_0

    .line 396
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private static join(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 651
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 652
    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 653
    if-lez v1, :cond_0

    .line 654
    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 656
    :cond_0
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 652
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 658
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static joinArgs([Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 662
    if-eqz p0, :cond_3

    array-length v0, p0

    if-nez v0, :cond_0

    goto :goto_1

    .line 665
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 666
    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    .line 667
    if-lez v1, :cond_1

    .line 668
    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 670
    :cond_1
    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 666
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 672
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 663
    :cond_3
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method private multi(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;
    .locals 3

    .line 241
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 242
    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 243
    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 244
    sget p2, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 245
    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 246
    sget p2, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 247
    iget-object p2, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget p3, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    const/16 v1, 0xa

    invoke-static {p2, p3, v1}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 248
    const/16 p2, 0xc

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result p3

    const/16 v1, 0x9

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v2

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result p2

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v1

    invoke-virtual {v0, p3, v2, p2, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 249
    const/4 p2, 0x1

    if-le p4, p2, :cond_1

    .line 250
    const p3, 0x20001

    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setInputType(I)V

    .line 251
    invoke-virtual {v0, p4}, Landroid/widget/EditText;->setLines(I)V

    .line 252
    const p3, 0x800033

    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setGravity(I)V

    .line 253
    const/4 p3, 0x0

    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 254
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setVerticalScrollBarEnabled(Z)V

    goto :goto_0

    .line 256
    :cond_1
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 258
    :goto_0
    iget-object p2, p0, Lcom/termux/app/ux/UxOvpnEditor;->texts:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    return-object v0
.end method

.method public static open(Lcom/termux/app/ux/UxShellActivity;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1

    .line 51
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxVpnProfileStore;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    move-result-object p1

    .line 52
    if-nez p1, :cond_0

    .line 53
    const-string p1, "\u914d\u7f6e\u5df2\u4e0d\u5b58\u5728"

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 54
    return-void

    .line 56
    :cond_0
    new-instance v0, Lcom/termux/app/ux/UxOvpnEditor;

    invoke-direct {v0, p0, p1, p2}, Lcom/termux/app/ux/UxOvpnEditor;-><init>(Lcom/termux/app/ux/UxShellActivity;Lcom/termux/app/ux/UxVpnProfileStore$Profile;Ljava/lang/Runnable;)V

    invoke-direct {v0}, Lcom/termux/app/ux/UxOvpnEditor;->show()V

    .line 57
    return-void
.end method

.method private save()V
    .locals 4

    .line 585
    const-string v0, "name"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxOvpnEditor;->val(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 586
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 587
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->originalName:Ljava/lang/String;

    .line 589
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxOvpnEditor;->applyToDoc()V

    .line 590
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->doc:Lcom/termux/app/ux/UxOvpnDoc;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxOvpnDoc;->toText()Ljava/lang/String;

    move-result-object v1

    .line 591
    invoke-static {v1}, Lcom/termux/app/ux/UxOvpnConfig;->validate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 592
    if-eqz v2, :cond_1

    .line 593
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 594
    return-void

    .line 596
    :cond_1
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnEditor;->originalName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 597
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnEditor;->originalName:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/termux/app/ux/UxVpnProfileStore;->remove(Landroid/content/Context;Ljava/lang/String;)V

    .line 599
    :cond_2
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2, v0, v1}, Lcom/termux/app/ux/UxVpnProfileStore;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 600
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1, v0}, Lcom/termux/app/ux/UxVpnProfileStore;->setActive(Landroid/content/Context;Ljava/lang/String;)V

    .line 601
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u4fdd\u5b58\u300c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u300d"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 602
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 603
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->onSaved:Ljava/lang/Runnable;

    if-eqz v0, :cond_3

    .line 604
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->onSaved:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 606
    :cond_3
    return-void
.end method

.method private show()V
    .locals 10

    .line 62
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 63
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 64
    sget v2, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 66
    nop

    .line 67
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "dimen"

    const-string v4, "android"

    const-string v5, "status_bar_height"

    invoke-virtual {v2, v5, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 68
    const/4 v3, 0x0

    if-lez v2, :cond_0

    .line 69
    iget-object v4, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v4}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    goto :goto_0

    .line 68
    :cond_0
    move v2, v3

    .line 71
    :goto_0
    invoke-virtual {v0, v3, v2, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 73
    invoke-direct {p0}, Lcom/termux/app/ux/UxOvpnEditor;->buildTopBar()Landroid/view/View;

    move-result-object v2

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x38

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    new-instance v2, Landroid/widget/ScrollView;

    iget-object v4, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 76
    sget v4, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 77
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 78
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 79
    const/16 v5, 0x10

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v7

    const/4 v8, 0x6

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v8

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v5

    const/16 v9, 0x28

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxOvpnEditor;->dp(I)I

    move-result v9

    invoke-virtual {v4, v7, v8, v5, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 80
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->buildBasic(Landroid/widget/LinearLayout;)V

    .line 84
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->buildServers(Landroid/widget/LinearLayout;)V

    .line 85
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->buildIpDns(Landroid/widget/LinearLayout;)V

    .line 86
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->buildRouting(Landroid/widget/LinearLayout;)V

    .line 87
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->buildAuth(Landroid/widget/LinearLayout;)V

    .line 88
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->buildAdvanced(Landroid/widget/LinearLayout;)V

    .line 89
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->buildApps(Landroid/widget/LinearLayout;)V

    .line 90
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxOvpnEditor;->buildPreview(Landroid/widget/LinearLayout;)V

    .line 92
    new-instance v2, Landroid/app/Dialog;

    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnEditor;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxOvpnEditor;->dialog:Landroid/app/Dialog;

    .line 93
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnEditor;->dialog:Landroid/app/Dialog;

    invoke-virtual {v2, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 94
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 95
    invoke-static {v0}, Lcom/termux/app/ux/UxPageAnim;->installClickFeedback(Landroid/view/View;)V

    .line 96
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 97
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 98
    if-eqz v0, :cond_1

    .line 99
    invoke-virtual {v0, v6, v6}, Landroid/view/Window;->setLayout(II)V

    .line 101
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    sget v2, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 103
    :cond_1
    return-void
.end method

.method private static splitList(Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 638
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 639
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 642
    :cond_0
    const-string v1, "[,\uff0c\\s]+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 643
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 644
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 642
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 647
    :cond_2
    return-object v0

    .line 640
    :cond_3
    :goto_1
    return-object v0
.end method

.method private text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 1

    .line 237
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/termux/app/ux/UxOvpnEditor;->multi(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object p1

    return-object p1
.end method

.method private val(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 628
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor;->texts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    .line 629
    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method
