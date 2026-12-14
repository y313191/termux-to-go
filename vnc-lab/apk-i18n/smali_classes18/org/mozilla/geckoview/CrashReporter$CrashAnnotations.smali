.class Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;
.super Ljava/lang/Object;
.source "CrashReporter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/CrashReporter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CrashAnnotations"
.end annotation


# instance fields
.field private final mAnnotations:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 276
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 277
    const/16 v0, 0x1000

    new-array v0, v0, [B

    .line 278
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 279
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 280
    nop

    .line 282
    :goto_0
    invoke-virtual {v1, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 283
    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 286
    :cond_0
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    const-string v1, "UTF-8"

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 287
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->mAnnotations:Lorg/json/JSONObject;

    .line 288
    return-void
.end method


# virtual methods
.method public optString(Lorg/mozilla/geckoview/CrashReport$Annotation;)Ljava/lang/String;
    .locals 2

    .line 302
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->mAnnotations:Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 292
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->mAnnotations:Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 293
    return-void
.end method

.method public sanitizeForReport()V
    .locals 5

    .line 307
    invoke-static {}, Lorg/mozilla/geckoview/CrashReport$Annotation;->values()[Lorg/mozilla/geckoview/CrashReport$Annotation;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 308
    invoke-virtual {v3}, Lorg/mozilla/geckoview/CrashReport$Annotation;->allowedInReport()Z

    move-result v4

    if-nez v4, :cond_0

    .line 309
    iget-object v4, p0, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->mAnnotations:Lorg/json/JSONObject;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 307
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 312
    :cond_1
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 321
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->mAnnotations:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
