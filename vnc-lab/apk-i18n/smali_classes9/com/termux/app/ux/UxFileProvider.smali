.class public Lcom/termux/app/ux/UxFileProvider;
.super Landroidx/core/content/FileProvider;
.source "UxFileProvider.java"


# static fields
.field public static final AUTHORITY:Ljava/lang/String; = "com.termux.uxfiles"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroidx/core/content/FileProvider;-><init>()V

    return-void
.end method

.method public static uriFor(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "file"    # Ljava/io/File;

    .line 33
    const-string v0, "com.termux.uxfiles"

    invoke-static {p0, v0, p1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method
