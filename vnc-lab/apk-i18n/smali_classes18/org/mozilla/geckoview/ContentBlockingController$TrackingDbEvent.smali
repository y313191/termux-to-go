.class public Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;
.super Ljava/lang/Object;
.source "ContentBlockingController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlockingController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TrackingDbEvent"
.end annotation


# static fields
.field public static final BOUNCETRACKERS_ID:I = 0x7

.field public static final CRYPTOMINERS_ID:I = 0x3

.field public static final FINGERPRINTERS_ID:I = 0x4

.field public static final OTHER_COOKIES_BLOCKED_ID:I = 0x0

.field public static final SOCIAL_ID:I = 0x5

.field public static final SUSPICIOUS_FINGERPRINTERS_ID:I = 0x6

.field public static final TRACKERS_ID:I = 0x1

.field public static final TRACKING_COOKIES_ID:I = 0x2


# instance fields
.field public final count:I

.field public final date:Ljava/lang/String;

.field public final type:I


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 303
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 304
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;->type:I

    .line 305
    iput v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;->count:I

    .line 306
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;->date:Ljava/lang/String;

    .line 307
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 296
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 297
    const-string v0, "type"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;->type:I

    .line 298
    const-string v0, "count"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;->count:I

    .line 299
    const-string v0, "date"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;->date:Ljava/lang/String;

    .line 300
    return-void
.end method
