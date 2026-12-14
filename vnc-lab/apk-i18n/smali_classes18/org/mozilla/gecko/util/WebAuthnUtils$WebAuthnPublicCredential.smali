.class public Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;
.super Ljava/lang/Object;
.source "WebAuthnUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/WebAuthnUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WebAuthnPublicCredential"
.end annotation


# instance fields
.field public final id:[B

.field public final transports:B


# direct methods
.method public constructor <init>([BB)V
    .locals 0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->id:[B

    .line 83
    iput-byte p2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->transports:B

    .line 84
    return-void
.end method

.method public static CombineBuffers([Ljava/lang/Object;Ljava/nio/ByteBuffer;)Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            "Ljava/nio/ByteBuffer;",
            ")",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;",
            ">;"
        }
    .end annotation

    .line 88
    array-length v0, p0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 92
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 95
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    new-array v1, v1, [B

    .line 96
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 98
    const/4 p1, 0x0

    :goto_0
    array-length v2, p0

    if-ge p1, v2, :cond_0

    .line 99
    aget-object v2, p0, p1

    check-cast v2, Ljava/nio/ByteBuffer;

    .line 100
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    new-array v3, v3, [B

    .line 101
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 103
    new-instance v2, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

    aget-byte v4, v1, p1

    invoke-direct {v2, v3, v4}, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;-><init>([BB)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 98
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 105
    :cond_0
    return-object v0

    .line 89
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Couldn\'t extract allowed list!"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public toJSONObject()Lorg/json/JSONObject;
    .locals 4

    .line 110
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 112
    :try_start_0
    const-string v1, "type"

    const-string v2, "public-key"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 113
    const-string v1, "id"

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->id:[B

    .line 115
    const/16 v3, 0xb

    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 113
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 117
    iget-byte v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->transports:B

    invoke-static {v1}, Lorg/mozilla/gecko/util/WebAuthnUtils;->getJSONTransportsForByte(B)Lorg/json/JSONArray;

    move-result-object v1

    .line 118
    const-string v2, "transports"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 121
    goto :goto_0

    .line 119
    :catch_0
    move-exception v1

    .line 120
    const-string v2, "WebAuthnUtils"

    const-string v3, "Couldn\'t set JSON data"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 122
    :goto_0
    return-object v0
.end method
