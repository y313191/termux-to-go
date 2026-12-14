.class public Lorg/mozilla/geckoview/TranslationsController;
.super Ljava/lang/Object;
.source "TranslationsController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/TranslationsController$TranslationsException;,
        Lorg/mozilla/geckoview/TranslationsController$Language;,
        Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;,
        Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "TranslationsController"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
