.class public Lorg/mozilla/geckoview/ContentBlocking$BounceTrackingProtectionMode;
.super Ljava/lang/Object;
.source "ContentBlocking.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BounceTrackingProtectionMode"
.end annotation


# static fields
.field public static final BOUNCE_TRACKING_PROTECTION_MODE_DISABLED:I = 0x0

.field public static final BOUNCE_TRACKING_PROTECTION_MODE_ENABLED:I = 0x1

.field public static final BOUNCE_TRACKING_PROTECTION_MODE_ENABLED_DRY_RUN:I = 0x3

.field public static final BOUNCE_TRACKING_PROTECTION_MODE_ENABLED_STANDBY:I = 0x2


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 2418
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
