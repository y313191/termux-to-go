.class public Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;
.super Ljava/lang/Exception;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GeckoPrintException"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException$Codes;
    }
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# static fields
.field public static final ERROR_NO_ACTIVITY_CONTEXT:I = -0x5

.field public static final ERROR_NO_ACTIVITY_CONTEXT_DELEGATE:I = -0x4

.field public static final ERROR_NO_PRINT_DELEGATE:I = -0x6

.field public static final ERROR_PRINT_SETTINGS_SERVICE_NOT_AVAILABLE:I = -0x1

.field public static final ERROR_UNABLE_TO_CREATE_PRINT_SETTINGS:I = -0x2

.field public static final ERROR_UNABLE_TO_RETRIEVE_CANONICAL_BROWSING_CONTEXT:I = -0x3

.field private static final serialVersionUID:J = 0x1L
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        skip = true
    .end annotation
.end field


# instance fields
.field public final code:I


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 8926
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 8927
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;->code:I

    .line 8928
    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    .line 8921
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 8922
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;->code:I

    .line 8923
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 8918
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GeckoPrintException: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;->code:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
