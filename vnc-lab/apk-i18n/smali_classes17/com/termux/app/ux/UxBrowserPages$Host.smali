.class public interface abstract Lcom/termux/app/ux/UxBrowserPages$Host;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxBrowserPages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Host"
.end annotation


# virtual methods
.method public abstract closePage()V
.end method

.method public abstract currentTitle()Ljava/lang/String;
.end method

.method public abstract currentUrl()Ljava/lang/String;
.end method

.method public abstract download(Ljava/lang/String;)V
.end method

.method public abstract openUrl(Ljava/lang/String;)V
.end method

.method public abstract showPage(Landroid/view/View;)V
.end method
