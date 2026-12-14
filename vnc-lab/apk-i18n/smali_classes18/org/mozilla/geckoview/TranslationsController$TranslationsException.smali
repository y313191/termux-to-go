.class public Lorg/mozilla/geckoview/TranslationsController$TranslationsException;
.super Ljava/lang/Exception;
.source "TranslationsController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TranslationsException"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/TranslationsController$TranslationsException$Code;
    }
.end annotation


# static fields
.field public static final ERROR_COULD_NOT_LOAD_LANGUAGES:I = -0x5

.field public static final ERROR_COULD_NOT_RESTORE:I = -0x4

.field public static final ERROR_COULD_NOT_TRANSLATE:I = -0x3

.field public static final ERROR_ENGINE_DEACTIVATED:I = -0xc

.field public static final ERROR_ENGINE_NOT_SUPPORTED:I = -0x2

.field public static final ERROR_LANGUAGE_NOT_SUPPORTED:I = -0x6

.field public static final ERROR_MODEL_COULD_NOT_DELETE:I = -0x8

.field public static final ERROR_MODEL_COULD_NOT_DOWNLOAD:I = -0x9

.field public static final ERROR_MODEL_COULD_NOT_RETRIEVE:I = -0x7

.field public static final ERROR_MODEL_DOWNLOAD_REQUIRED:I = -0xb

.field public static final ERROR_MODEL_LANGUAGE_REQUIRED:I = -0xa

.field public static final ERROR_UNKNOWN:I = -0x1

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final code:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 1374
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 1375
    iput p1, p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;->code:I

    .line 1376
    return-void
.end method

.method static isEngineDeactivated(Ljava/lang/Throwable;)Z
    .locals 1

    .line 1454
    instance-of v0, p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;

    if-eqz v0, :cond_0

    check-cast p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;

    iget-object p0, p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;->data:Ljava/lang/Object;

    .line 1457
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1458
    const-string v0, "No such JSWindowActor \'Translations\'"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 1454
    :goto_0
    return p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 1441
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TranslationsException: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;->code:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
