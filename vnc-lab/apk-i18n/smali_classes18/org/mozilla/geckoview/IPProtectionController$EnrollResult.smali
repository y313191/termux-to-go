.class public Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;
.super Ljava/lang/Object;
.source "IPProtectionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/IPProtectionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EnrollResult"
.end annotation


# instance fields
.field public final error:Ljava/lang/String;

.field public final isEnrolledAndEntitled:Z


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 143
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;->isEnrolledAndEntitled:Z

    .line 144
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;->error:Ljava/lang/String;

    .line 145
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    const-string v0, "isEnrolledAndEntitled"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;->isEnrolledAndEntitled:Z

    .line 149
    const-string v0, "error"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;->error:Ljava/lang/String;

    .line 150
    return-void
.end method
