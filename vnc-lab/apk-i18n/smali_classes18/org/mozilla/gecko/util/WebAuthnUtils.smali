.class public Lorg/mozilla/gecko/util/WebAuthnUtils;
.super Ljava/lang/Object;
.source "WebAuthnUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;,
        Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;,
        Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;,
        Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;,
        Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;
    }
.end annotation


# static fields
.field private static final AUTHENTICATOR_TRANSPORT_BLE:B = 0x4t

.field private static final AUTHENTICATOR_TRANSPORT_HYBRID:B = 0x10t

.field private static final AUTHENTICATOR_TRANSPORT_INTERNAL:B = 0x8t

.field private static final AUTHENTICATOR_TRANSPORT_NFC:B = 0x2t

.field private static final AUTHENTICATOR_TRANSPORT_USB:B = 0x1t

.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "WebAuthnUtils"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getGetAssertionResponse(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 500
    const-string v0, "second"

    const-string v1, "written"

    const-string v2, "first"

    const-string v3, "blob"

    const-string v4, "results"

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 501
    const-string p0, "response"

    invoke-virtual {v5, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 502
    new-instance v6, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    invoke-direct {v6}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;-><init>()V

    .line 505
    const/16 v7, 0x8

    :try_start_0
    const-string v8, "userHandle"

    invoke-virtual {p0, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v8

    invoke-virtual {v6, v8}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setUserHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 508
    goto :goto_0

    .line 506
    :catch_0
    move-exception v8

    .line 511
    :goto_0
    :try_start_1
    const-string v8, "clientExtensionResults"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_3

    .line 513
    :try_start_2
    const-string v9, "prf"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    .line 514
    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 515
    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 516
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 517
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    invoke-virtual {v6, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setPrfFirst([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    .line 519
    :cond_0
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 520
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-virtual {v6, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setPrfSecond([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    .line 525
    :cond_1
    goto :goto_1

    .line 523
    :catch_1
    move-exception v0

    .line 527
    :goto_1
    :try_start_3
    const-string v0, "largeBlob"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 528
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 529
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    invoke-virtual {v6, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setLargeBlobBlob([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    .line 531
    :cond_2
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 532
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    invoke-virtual {v6, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setLargeBlobWritten(Z)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_2

    .line 536
    :cond_3
    goto :goto_2

    .line 534
    :catch_2
    move-exception v0

    .line 539
    :goto_2
    goto :goto_3

    .line 537
    :catch_3
    move-exception v0

    .line 544
    :goto_3
    nop

    .line 545
    const-string v0, "rawId"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-virtual {v6, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setKeyHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object v0

    .line 546
    const-string v1, "authenticatorData"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setAuthData([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object v0

    .line 547
    const-string v1, "signature"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setSignature([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    .line 548
    const-string p0, "authenticatorAttachment"

    invoke-virtual {v5, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 549
    invoke-virtual {v5, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setAuthenticatorAttachment(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    .line 551
    :cond_4
    invoke-virtual {v6}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->build()Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;

    move-result-object p0

    return-object p0
.end method

.method static getJSONTransportsForByte(B)Lorg/json/JSONArray;
    .locals 3

    .line 58
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 59
    and-int/lit8 v1, p0, 0x1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 60
    const-string v1, "usb"

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 62
    :cond_0
    and-int/lit8 v1, p0, 0x2

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 63
    const-string v1, "nfc"

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 65
    :cond_1
    and-int/lit8 v1, p0, 0x4

    const/4 v2, 0x4

    if-ne v1, v2, :cond_2

    .line 66
    const-string v1, "ble"

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 68
    :cond_2
    and-int/lit8 v1, p0, 0x8

    const/16 v2, 0x8

    if-ne v1, v2, :cond_3

    .line 69
    const-string v1, "internal"

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 71
    :cond_3
    const/16 v1, 0x10

    and-int/2addr p0, v1

    if-ne p0, v1, :cond_4

    .line 72
    const-string p0, "hybrid"

    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 74
    :cond_4
    return-object v0
.end method

.method public static getMakeCredentialResponse(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 433
    const-string v0, "second"

    const-string v1, "first"

    const-string v2, "results"

    const-string v3, "supported"

    const-string v4, "enabled"

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 434
    const-string p0, "response"

    invoke-virtual {v5, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 435
    const-string v6, "transports"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 436
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    new-array v7, v7, [Ljava/lang/String;

    .line 437
    const/4 v8, 0x0

    :goto_0
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_0

    .line 438
    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v7, v8

    .line 437
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 441
    :cond_0
    new-instance v6, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    invoke-direct {v6}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;-><init>()V

    .line 444
    const/16 v8, 0x8

    :try_start_0
    const-string v9, "clientExtensionResults"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_3

    .line 446
    :try_start_1
    const-string v10, "credProps"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 447
    const-string v11, "rk"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v10

    invoke-virtual {v6, v10}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setCredProps(Z)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    .line 450
    goto :goto_1

    .line 448
    :catch_0
    move-exception v10

    .line 452
    :goto_1
    :try_start_2
    const-string v10, "prf"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 453
    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 454
    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    invoke-virtual {v6, v4}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setPrfEnabled(Z)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    .line 456
    :cond_1
    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 457
    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 458
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 459
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    invoke-virtual {v6, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setPrfFirst([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    .line 461
    :cond_2
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 462
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-virtual {v6, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setPrfSecond([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    .line 467
    :cond_3
    goto :goto_2

    .line 465
    :catch_1
    move-exception v0

    .line 469
    :goto_2
    :try_start_3
    const-string v0, "largeBlob"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 470
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 471
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    invoke-virtual {v6, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setLargeBlobSupported(Z)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_2

    .line 475
    :cond_4
    goto :goto_3

    .line 473
    :catch_2
    move-exception v0

    .line 478
    :goto_3
    goto :goto_4

    .line 476
    :catch_3
    move-exception v0

    .line 487
    :goto_4
    nop

    .line 488
    const-string v0, "rawId"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-virtual {v6, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setKeyHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    move-result-object v0

    .line 490
    const-string v1, "attestationObject"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    .line 489
    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setAttestationObject([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    move-result-object p0

    .line 491
    invoke-virtual {p0, v7}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setTransports([Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    .line 492
    const-string p0, "authenticatorAttachment"

    invoke-virtual {v5, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 493
    invoke-virtual {v5, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setAuthenticatorAttachment(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    .line 495
    :cond_5
    invoke-virtual {v6}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->build()Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;

    move-result-object p0

    return-object p0
.end method

.method public static getTransportsForByte(B)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(B)",
            "Ljava/util/List<",
            "Lcom/google/android/gms/fido/common/Transport;",
            ">;"
        }
    .end annotation

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 39
    and-int/lit8 v1, p0, 0x1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 40
    sget-object v1, Lcom/google/android/gms/fido/common/Transport;->USB:Lcom/google/android/gms/fido/common/Transport;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 42
    :cond_0
    and-int/lit8 v1, p0, 0x2

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 43
    sget-object v1, Lcom/google/android/gms/fido/common/Transport;->NFC:Lcom/google/android/gms/fido/common/Transport;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 45
    :cond_1
    and-int/lit8 v1, p0, 0x4

    const/4 v2, 0x4

    if-ne v1, v2, :cond_2

    .line 46
    sget-object v1, Lcom/google/android/gms/fido/common/Transport;->BLUETOOTH_LOW_ENERGY:Lcom/google/android/gms/fido/common/Transport;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 48
    :cond_2
    and-int/lit8 v1, p0, 0x8

    const/16 v2, 0x8

    if-ne v1, v2, :cond_3

    .line 49
    sget-object v1, Lcom/google/android/gms/fido/common/Transport;->INTERNAL:Lcom/google/android/gms/fido/common/Transport;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 51
    :cond_3
    const/16 v1, 0x10

    and-int/2addr p0, v1

    if-ne p0, v1, :cond_4

    .line 52
    sget-object p0, Lcom/google/android/gms/fido/common/Transport;->HYBRID:Lcom/google/android/gms/fido/common/Transport;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 54
    :cond_4
    return-object v0
.end method
