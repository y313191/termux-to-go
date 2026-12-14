.class Lorg/mozilla/geckoview/WebExtension$Context;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Context"
.end annotation


# static fields
.field static final BOOKMARK:I = 0x2

.field static final BROWSER_ACTION:I = 0x4

.field static final NONE:I = 0x0

.field static final PAGE_ACTION:I = 0x8

.field static final TAB:I = 0x10

.field static final TOOLS_MENU:I = 0x20


# direct methods
.method constructor <init>()V
    .locals 0

    .line 2331
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
