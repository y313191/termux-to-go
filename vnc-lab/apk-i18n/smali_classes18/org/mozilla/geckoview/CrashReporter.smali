.class public Lorg/mozilla/geckoview/CrashReporter;
.super Ljava/lang/Object;
.source "CrashReporter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoCrashReporter"

.field private static final MINI_DUMP_PATH_KEY:Ljava/lang/String; = "upload_file_minidump"

.field private static final PRODUCT_ID:Ljava/lang/String; = "{eeb82917-e434-4870-8148-5c03d4caa81b}"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static computeMinidumpHash(Ljava/io/File;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 230
    nop

    .line 231
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 233
    :try_start_0
    const-string p0, "SHA-256"

    invoke-static {p0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p0

    .line 235
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 238
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v2, v3, :cond_0

    .line 239
    invoke-virtual {p0, v1, v4, v2}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 244
    :cond_0
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 245
    nop

    .line 247
    invoke-virtual {p0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 250
    nop

    :goto_1
    array-length v1, p0

    if-ge v4, v1, :cond_1

    .line 251
    aget-byte v1, p0, v4

    and-int/lit16 v1, v1, 0xf0

    shr-int/lit8 v1, v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    aget-byte v1, p0, v4

    and-int/lit8 v1, v1, 0xf

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 255
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 244
    :catchall_0
    move-exception p0

    goto :goto_2

    .line 241
    :catch_0
    move-exception p0

    .line 242
    :try_start_1
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 244
    :goto_2
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 245
    throw p0
.end method

.method private static generateBoundary()Ljava/lang/String;
    .locals 6

    .line 363
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide v2, 0x41dfffffffc00000L    # 2.147483647E9

    mul-double/2addr v0, v2

    double-to-int v0, v0

    .line 364
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    mul-double/2addr v4, v2

    double-to-int v1, v4

    .line 365
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "---------------------------%08X%08X"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getCrashAnnotations(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 332
    :try_start_0
    new-instance p1, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;-><init>(Ljava/lang/String;)V

    .line 334
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->ProductName:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 335
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->ProductID:Lorg/mozilla/geckoview/CrashReport$Annotation;

    const-string p3, "{eeb82917-e434-4870-8148-5c03d4caa81b}"

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 336
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Manufacturer:Lorg/mozilla/geckoview/CrashReport$Annotation;

    sget-object p3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 337
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Model:Lorg/mozilla/geckoview/CrashReport$Annotation;

    sget-object p3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 338
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Board:Lorg/mozilla/geckoview/CrashReport$Annotation;

    sget-object p3, Landroid/os/Build;->BOARD:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 339
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Brand:Lorg/mozilla/geckoview/CrashReport$Annotation;

    sget-object p3, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 340
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Device:Lorg/mozilla/geckoview/CrashReport$Annotation;

    sget-object p3, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 341
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Display:Lorg/mozilla/geckoview/CrashReport$Annotation;

    sget-object p3, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 342
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Fingerprint:Lorg/mozilla/geckoview/CrashReport$Annotation;

    sget-object p3, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 343
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_CPU_ABI:Lorg/mozilla/geckoview/CrashReport$Annotation;

    sget-object p3, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 344
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_PackageName:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    .line 346
    :try_start_1
    sget-object p0, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_CPU_ABI2:Lorg/mozilla/geckoview/CrashReport$Annotation;

    sget-object p2, Landroid/os/Build;->CPU_ABI2:Ljava/lang/String;

    invoke-virtual {p1, p0, p2}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 347
    sget-object p0, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Hardware:Lorg/mozilla/geckoview/CrashReport$Annotation;

    sget-object p2, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    invoke-virtual {p1, p0, p2}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    .line 350
    goto :goto_0

    .line 348
    :catch_0
    move-exception p0

    .line 349
    :try_start_2
    const-string p2, "GeckoCrashReporter"

    const-string p3, "Exception while sending SDK version 8 keys"

    invoke-static {p2, p3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 351
    :goto_0
    sget-object p0, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Version:Lorg/mozilla/geckoview/CrashReport$Annotation;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " ("

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-object p3, Landroid/os/Build$VERSION;->CODENAME:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ")"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    .line 355
    return-object p1

    .line 356
    :catch_1
    move-exception p0

    .line 357
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static readStringsFromReader(Ljava/io/BufferedReader;)Ljava/util/HashMap;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/BufferedReader;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 261
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 262
    :goto_0
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 263
    nop

    .line 264
    const/16 v2, 0x3d

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 265
    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 266
    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/geckoview/CrashReporter;->unescape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 267
    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    :cond_0
    goto :goto_0

    .line 270
    :cond_1
    return-object v0
.end method

.method private static sendAnnotations(Ljava/io/OutputStream;Ljava/lang/String;Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 371
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "--"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\r\nContent-Disposition: form-data; name=\"extra\"; filename=\"extra.json\"\r\nContent-Type: application/json\r\n\r\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 379
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    .line 371
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 380
    invoke-virtual {p2}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UTF-8"

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 381
    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 382
    return-void
.end method

.method public static sendCrashReport(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/Intent;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 70
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lorg/mozilla/geckoview/CrashReporter;->sendCrashReport(Landroid/content/Context;Landroid/os/Bundle;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static sendCrashReport(Landroid/content/Context;Landroid/os/Bundle;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/os/Bundle;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 97
    new-instance v0, Ljava/io/File;

    const-string v1, "minidumpPath"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 98
    new-instance v1, Ljava/io/File;

    const-string v2, "extrasPath"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 100
    invoke-static {p0, v0, v1, p2}, Lorg/mozilla/geckoview/CrashReporter;->sendCrashReport(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static sendCrashReport(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 129
    nop

    .line 130
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter;->getCrashAnnotations(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;

    move-result-object p0

    .line 132
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->ServerURL:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->optString(Lorg/mozilla/geckoview/CrashReport$Annotation;)Ljava/lang/String;

    move-result-object p2

    .line 133
    if-nez p2, :cond_0

    .line 134
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "No server url present"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 137
    :cond_0
    invoke-static {p2, p1, p0}, Lorg/mozilla/geckoview/CrashReporter;->sendCrashReport(Ljava/lang/String;Ljava/io/File;Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private static sendCrashReport(Ljava/lang/String;Ljava/io/File;Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 161
    const-string v0, "Failed to submit crash report"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Sending crash report: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "GeckoCrashReporter"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    invoke-virtual {p2}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->sanitizeForReport()V

    .line 165
    nop

    .line 167
    const/4 v1, 0x0

    :try_start_0
    new-instance v3, Ljava/net/URL;

    const-string v4, "UTF-8"

    invoke-static {p0, v4}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 168
    new-instance p0, Ljava/net/URI;

    .line 170
    invoke-virtual {v3}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v5

    .line 171
    invoke-virtual {v3}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    move-result-object v6

    .line 172
    invoke-virtual {v3}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v7

    .line 173
    invoke-virtual {v3}, Ljava/net/URL;->getPort()I

    move-result v8

    .line 174
    invoke-virtual {v3}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v9

    .line 175
    invoke-virtual {v3}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    move-result-object v10

    .line 176
    invoke-virtual {v3}, Ljava/net/URL;->getRef()Ljava/lang/String;

    move-result-object v11

    move-object v4, p0

    invoke-direct/range {v4 .. v11}, Ljava/net/URI;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    invoke-static {p0}, Lorg/mozilla/gecko/util/ProxySelector;->openConnectionWithProxy(Ljava/net/URI;)Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 178
    :try_start_1
    const-string v3, "POST"

    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 179
    invoke-static {}, Lorg/mozilla/geckoview/CrashReporter;->generateBoundary()Ljava/lang/String;

    move-result-object v3

    .line 180
    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 181
    const-string v4, "Content-Type"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "multipart/form-data; boundary="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    const-string v4, "Content-Encoding"

    const-string v5, "gzip"

    invoke-virtual {p0, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    new-instance v4, Ljava/util/zip/GZIPOutputStream;

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 185
    invoke-static {v4, v3, p2}, Lorg/mozilla/geckoview/CrashReporter;->sendAnnotations(Ljava/io/OutputStream;Ljava/lang/String;Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;)V

    .line 186
    const-string p2, "upload_file_minidump"

    invoke-static {v4, v3, p2, p1}, Lorg/mozilla/geckoview/CrashReporter;->sendFile(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V

    .line 187
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\r\n--"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "--\r\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/io/OutputStream;->write([B)V

    .line 188
    invoke-virtual {v4}, Ljava/io/OutputStream;->flush()V

    .line 189
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_6
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 191
    nop

    .line 193
    :try_start_2
    new-instance p1, Ljava/io/BufferedReader;

    new-instance p2, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {p2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p1, p2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 194
    :try_start_3
    invoke-static {p1}, Lorg/mozilla/geckoview/CrashReporter;->readStringsFromReader(Ljava/io/BufferedReader;)Ljava/util/HashMap;

    move-result-object p2

    .line 196
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v3, 0xc8

    if-ne v1, v3, :cond_3

    .line 197
    const-string v1, "CrashID"

    invoke-virtual {p2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 198
    if-eqz p2, :cond_2

    .line 199
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Successfully sent crash report: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 212
    nop

    .line 213
    :try_start_4
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_6
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 217
    nop

    .line 222
    if-eqz p0, :cond_0

    .line 223
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 200
    :cond_0
    return-object p2

    .line 215
    :catch_0
    move-exception p1

    .line 216
    :try_start_5
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p2, v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_6
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 222
    if-eqz p0, :cond_1

    .line 223
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 216
    :cond_1
    return-object p1

    .line 202
    :cond_2
    :try_start_6
    const-string p2, "Server rejected crash report"

    invoke-static {v2, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    goto :goto_0

    .line 205
    :cond_3
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Received failure HTTP response code from server: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 206
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 205
    invoke-static {v2, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 212
    :goto_0
    nop

    .line 213
    :try_start_7
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 217
    nop

    .line 222
    if-eqz p0, :cond_4

    .line 223
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 226
    :cond_4
    new-instance p0, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 215
    :catch_1
    move-exception p1

    .line 216
    :try_start_8
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p2, v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 222
    if-eqz p0, :cond_5

    .line 223
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 216
    :cond_5
    return-object p1

    .line 211
    :catchall_0
    move-exception p2

    move-object v1, p1

    goto :goto_3

    .line 208
    :catch_2
    move-exception p2

    move-object v1, p1

    goto :goto_1

    .line 211
    :catchall_1
    move-exception p2

    goto :goto_3

    .line 208
    :catch_3
    move-exception p2

    .line 209
    :goto_1
    :try_start_9
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, v0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 212
    if-eqz v1, :cond_7

    .line 213
    :try_start_a
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_4
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_6
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    goto :goto_2

    .line 215
    :catch_4
    move-exception p1

    .line 216
    :try_start_b
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p2, v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_6
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 222
    if-eqz p0, :cond_6

    .line 223
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 216
    :cond_6
    return-object p1

    .line 217
    :cond_7
    :goto_2
    nop

    .line 222
    if-eqz p0, :cond_8

    .line 223
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 209
    :cond_8
    return-object p1

    .line 212
    :goto_3
    if-eqz v1, :cond_a

    .line 213
    :try_start_c
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_5
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_6
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    goto :goto_4

    .line 215
    :catch_5
    move-exception p1

    .line 216
    :try_start_d
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p2, v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_6
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    .line 222
    if-eqz p0, :cond_9

    .line 223
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 216
    :cond_9
    return-object p1

    .line 217
    :cond_a
    :goto_4
    nop

    .line 218
    :try_start_e
    throw p2
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_6
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    .line 222
    :catchall_2
    move-exception p1

    move-object v1, p0

    goto :goto_6

    .line 219
    :catch_6
    move-exception p1

    move-object v1, p0

    goto :goto_5

    .line 222
    :catchall_3
    move-exception p1

    goto :goto_6

    .line 219
    :catch_7
    move-exception p1

    .line 220
    :goto_5
    :try_start_f
    new-instance p0, Ljava/lang/Exception;

    invoke-direct {p0, v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    .line 222
    if-eqz v1, :cond_b

    .line 223
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 220
    :cond_b
    return-object p0

    .line 222
    :goto_6
    if-eqz v1, :cond_c

    .line 223
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 225
    :cond_c
    throw p1
.end method

.method private static sendFile(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 387
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "--"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\r\nContent-Disposition: form-data; name=\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\"; filename=\""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 395
    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\"\r\nContent-Type: application/octet-stream\r\n\r\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 399
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    .line 387
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 400
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, p3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {p1}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    .line 401
    invoke-virtual {p1}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v3

    invoke-static {p0}, Ljava/nio/channels/Channels;->newChannel(Ljava/io/OutputStream;)Ljava/nio/channels/WritableByteChannel;

    move-result-object v5

    const-wide/16 v1, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->transferTo(JJLjava/nio/channels/WritableByteChannel;)J

    .line 402
    invoke-virtual {p1}, Ljava/nio/channels/FileChannel;->close()V

    .line 403
    return-void
.end method

.method private static unescape(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 406
    const-string v0, "\\\\\\\\"

    const-string v1, "\\"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\\\n"

    const-string v1, "\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\\\t"

    const-string v1, "\t"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
