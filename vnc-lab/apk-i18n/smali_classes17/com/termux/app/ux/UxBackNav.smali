.class public final Lcom/termux/app/ux/UxBackNav;
.super Ljava/lang/Object;
.source "UxBackNav.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    return-void
.end method

.method public static goMore(Landroid/app/Activity;)V
    .locals 1

    .line 46
    :try_start_0
    check-cast p0, Lcom/termux/app/ux/UxShellActivity;

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 48
    goto :goto_0

    .line 47
    :catchall_0
    move-exception p0

    .line 49
    :goto_0
    return-void
.end method

.method public static installBack(Landroid/app/Activity;Landroid/view/View;)V
    .locals 4

    .line 20
    if-nez p1, :cond_0

    .line 21
    return-void

    .line 24
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "ux_settings_back"

    const-string v2, "id"

    .line 25
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 24
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 26
    if-nez v0, :cond_1

    .line 27
    return-void

    .line 29
    :cond_1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 30
    if-nez p1, :cond_2

    .line 31
    return-void

    .line 33
    :cond_2
    new-instance v0, Lcom/termux/app/ux/UxBackNav$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxBackNav$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    goto :goto_0

    .line 39
    :catchall_0
    move-exception p0

    .line 41
    :goto_0
    return-void
.end method
