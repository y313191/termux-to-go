.class public final Lcom/termux/app/ux/ServiceTabHelper;
.super Ljava/lang/Object;
.source "ServiceTabHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ServiceTabHelper"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    return-void
.end method

.method public static install(Landroid/app/Activity;)V
    .locals 4

    .line 21
    const-string v0, "ServiceTabHelper"

    :try_start_0
    const-string v1, "tab_terminal"

    invoke-static {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 22
    const-string v2, "tab_service"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 23
    if-eqz v1, :cond_1

    if-nez v2, :cond_0

    goto :goto_0

    .line 27
    :cond_0
    new-instance v3, Lcom/termux/app/ux/ServiceTabHelper$1;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/ServiceTabHelper$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 32
    new-instance v1, Lcom/termux/app/ux/ServiceTabHelper$2;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/ServiceTabHelper$2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 38
    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->show(Landroid/app/Activity;Z)V

    .line 40
    invoke-static {p0}, Lcom/termux/app/ux/ServicePanelView;->restoreAsync(Landroid/app/Activity;)V

    .line 43
    goto :goto_1

    .line 24
    :cond_1
    :goto_0
    const-string p0, "tab bar views not found"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    return-void

    .line 41
    :catchall_0
    move-exception p0

    .line 42
    const-string v1, "install failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 44
    :goto_1
    return-void
.end method
