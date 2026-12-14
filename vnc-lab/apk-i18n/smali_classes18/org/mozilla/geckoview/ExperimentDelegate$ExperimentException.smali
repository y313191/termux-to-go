.class public Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;
.super Ljava/lang/Exception;
.source "ExperimentDelegate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ExperimentDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ExperimentException"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException$Codes;
    }
.end annotation


# static fields
.field public static final ERROR_EXPERIMENT_DELEGATE_NOT_IMPLEMENTED:I = -0x4

.field public static final ERROR_EXPERIMENT_SLUG_NOT_FOUND:I = -0x3

.field public static final ERROR_FEATURE_NOT_FOUND:I = -0x2

.field public static final ERROR_UNKNOWN:I = -0x1

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final code:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 136
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 137
    iput p1, p0, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;->code:I

    .line 138
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ExperimentException: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;->code:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
