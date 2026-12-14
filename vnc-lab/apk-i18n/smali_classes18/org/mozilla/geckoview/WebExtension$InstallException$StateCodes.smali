.class Lorg/mozilla/geckoview/WebExtension$InstallException$StateCodes;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension$InstallException;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StateCodes"
.end annotation


# static fields
.field public static final STATE_CANCELED:I = 0xc

.field public static final STATE_POSTPONED:I = 0x7


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1687
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
