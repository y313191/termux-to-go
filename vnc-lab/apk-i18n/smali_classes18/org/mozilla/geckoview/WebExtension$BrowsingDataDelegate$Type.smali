.class public Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Type;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Type"
.end annotation


# static fields
.field public static final CACHE:J = 0x1L

.field public static final COOKIES:J = 0x2L

.field public static final DOWNLOADS:J = 0x4L

.field public static final FORM_DATA:J = 0x8L

.field public static final HISTORY:J = 0x10L

.field public static final LOCAL_STORAGE:J = 0x20L

.field public static final PASSWORDS:J = 0x40L


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 326
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
