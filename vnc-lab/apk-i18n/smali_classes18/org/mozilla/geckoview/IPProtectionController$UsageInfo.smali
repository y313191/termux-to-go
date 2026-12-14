.class public Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;
.super Ljava/lang/Object;
.source "IPProtectionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/IPProtectionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UsageInfo"
.end annotation


# instance fields
.field public final max:J

.field public final remaining:J

.field public final resetTime:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 2

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 169
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;->remaining:J

    .line 170
    iput-wide v0, p0, Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;->max:J

    .line 171
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;->resetTime:Ljava/lang/String;

    .line 172
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 5

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 175
    const-string v0, "remaining"

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p0, Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;->remaining:J

    .line 176
    const-string v0, "max"

    invoke-virtual {p1, v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;->max:J

    .line 177
    const-string v0, "resetTime"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;->resetTime:Ljava/lang/String;

    .line 178
    return-void
.end method
