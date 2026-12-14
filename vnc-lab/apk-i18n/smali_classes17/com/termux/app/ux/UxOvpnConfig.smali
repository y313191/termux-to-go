.class public final Lcom/termux/app/ux/UxOvpnConfig;
.super Ljava/lang/Object;
.source "UxOvpnConfig.java"


# instance fields
.field public authUserPass:Z

.field public cipher:Ljava/lang/String;

.field public dev:Ljava/lang/String;

.field public externalFiles:Z

.field public hasCa:Z

.field public hasCert:Z

.field public hasKey:Z

.field public hasTlsAuth:Z

.field public hasTlsCrypt:Z

.field public keyEncrypted:Z

.field public proto:Ljava/lang/String;

.field public remoteCount:I

.field public remoteHost:Ljava/lang/String;

.field public remotePort:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpnConfig;->remoteHost:Ljava/lang/String;

    .line 15
    iput-object v0, p0, Lcom/termux/app/ux/UxOvpnConfig;->remotePort:Ljava/lang/String;

    .line 16
    iput-object v0, p0, Lcom/termux/app/ux/UxOvpnConfig;->proto:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lcom/termux/app/ux/UxOvpnConfig;->dev:Ljava/lang/String;

    .line 18
    iput-object v0, p0, Lcom/termux/app/ux/UxOvpnConfig;->cipher:Ljava/lang/String;

    .line 19
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxOvpnConfig;->authUserPass:Z

    .line 20
    iput-boolean v0, p0, Lcom/termux/app/ux/UxOvpnConfig;->hasCa:Z

    .line 21
    iput-boolean v0, p0, Lcom/termux/app/ux/UxOvpnConfig;->hasCert:Z

    .line 22
    iput-boolean v0, p0, Lcom/termux/app/ux/UxOvpnConfig;->hasKey:Z

    .line 23
    iput-boolean v0, p0, Lcom/termux/app/ux/UxOvpnConfig;->hasTlsAuth:Z

    .line 24
    iput-boolean v0, p0, Lcom/termux/app/ux/UxOvpnConfig;->hasTlsCrypt:Z

    .line 25
    iput-boolean v0, p0, Lcom/termux/app/ux/UxOvpnConfig;->keyEncrypted:Z

    .line 27
    iput-boolean v0, p0, Lcom/termux/app/ux/UxOvpnConfig;->externalFiles:Z

    .line 28
    iput v0, p0, Lcom/termux/app/ux/UxOvpnConfig;->remoteCount:I

    .line 31
    return-void
.end method

.method private static normalizeProto(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 120
    const-string v0, ""

    if-nez p0, :cond_0

    .line 121
    return-object v0

    .line 123
    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 124
    const-string v1, "udp"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 125
    const-string p0, "UDP"

    return-object p0

    .line 127
    :cond_1
    const-string v1, "tcp"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 128
    const-string p0, "TCP"

    return-object p0

    .line 130
    :cond_2
    return-object v0
.end method

.method public static parse(Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnConfig;
    .locals 17

    .line 34
    move-object/from16 v0, p0

    new-instance v1, Lcom/termux/app/ux/UxOvpnConfig;

    invoke-direct {v1}, Lcom/termux/app/ux/UxOvpnConfig;-><init>()V

    .line 35
    if-nez v0, :cond_0

    .line 36
    return-object v1

    .line 38
    :cond_0
    nop

    .line 39
    const-string v2, "\\r?\\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const-string v4, ""

    move-object v6, v4

    const/4 v5, 0x0

    :goto_0
    const-string v7, "1194"

    if-ge v5, v2, :cond_16

    aget-object v8, v0, v5

    .line 40
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 41
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_1

    .line 42
    const/16 p0, 0x0

    goto/16 :goto_2

    .line 44
    :cond_1
    const-string v9, "<"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    const-string v10, "tls-crypt"

    const-string v11, "tls-auth"

    const-string v12, "cert"

    const-string v13, "ca"

    const-string v14, "key"

    const/4 v15, 0x2

    const/16 p0, 0x0

    const/4 v3, 0x1

    if-eqz v9, :cond_8

    const-string v9, ">"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v15, :cond_8

    .line 45
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v3

    invoke-virtual {v8, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 46
    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 47
    move-object v6, v4

    goto/16 :goto_2

    .line 48
    :cond_2
    const-string v7, "connection"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 50
    move-object v6, v4

    goto/16 :goto_2

    .line 52
    :cond_3
    nop

    .line 53
    invoke-virtual {v6, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 54
    iput-boolean v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->hasCa:Z

    goto/16 :goto_2

    .line 55
    :cond_4
    invoke-virtual {v6, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 56
    iput-boolean v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->hasCert:Z

    goto/16 :goto_2

    .line 57
    :cond_5
    invoke-virtual {v6, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 58
    iput-boolean v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->hasKey:Z

    goto/16 :goto_2

    .line 59
    :cond_6
    invoke-virtual {v6, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 60
    iput-boolean v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->hasTlsAuth:Z

    goto/16 :goto_2

    .line 61
    :cond_7
    invoke-virtual {v6, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_15

    .line 62
    iput-boolean v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->hasTlsCrypt:Z

    goto/16 :goto_2

    .line 67
    :cond_8
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_9

    .line 68
    invoke-virtual {v6, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_15

    const-string v7, "ENCRYPTED"

    invoke-virtual {v8, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_15

    .line 69
    iput-boolean v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->keyEncrypted:Z

    goto/16 :goto_2

    .line 73
    :cond_9
    const-string v9, "#"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_15

    const-string v9, ";"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_a

    .line 74
    goto/16 :goto_2

    .line 76
    :cond_a
    const-string v9, "\\s+"

    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 77
    array-length v9, v8

    if-nez v9, :cond_b

    .line 78
    goto/16 :goto_2

    .line 80
    :cond_b
    aget-object v9, v8, p0

    move/from16 v16, v3

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 81
    const-string v9, "remote"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e

    array-length v9, v8

    if-lt v9, v15, :cond_e

    .line 82
    aget-object v3, v8, v16

    iput-object v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->remoteHost:Ljava/lang/String;

    .line 83
    iput-object v7, v1, Lcom/termux/app/ux/UxOvpnConfig;->remotePort:Ljava/lang/String;

    .line 84
    array-length v3, v8

    const/4 v7, 0x3

    if-lt v3, v7, :cond_c

    aget-object v3, v8, v15

    const-string v9, "\\d+"

    invoke-virtual {v3, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 85
    aget-object v3, v8, v15

    iput-object v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->remotePort:Ljava/lang/String;

    .line 86
    array-length v3, v8

    const/4 v9, 0x4

    if-lt v3, v9, :cond_d

    .line 87
    aget-object v3, v8, v7

    invoke-static {v3}, Lcom/termux/app/ux/UxOvpnConfig;->normalizeProto(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->proto:Ljava/lang/String;

    goto :goto_1

    .line 89
    :cond_c
    array-length v3, v8

    if-lt v3, v7, :cond_d

    .line 90
    aget-object v3, v8, v15

    invoke-static {v3}, Lcom/termux/app/ux/UxOvpnConfig;->normalizeProto(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->proto:Ljava/lang/String;

    .line 92
    :cond_d
    :goto_1
    iget v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->remoteCount:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->remoteCount:I

    goto/16 :goto_2

    .line 93
    :cond_e
    const-string v7, "proto"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_10

    array-length v7, v8

    if-lt v7, v15, :cond_10

    .line 94
    aget-object v3, v8, v16

    invoke-static {v3}, Lcom/termux/app/ux/UxOvpnConfig;->normalizeProto(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 95
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_f

    .line 96
    iput-object v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->proto:Ljava/lang/String;

    .line 98
    :cond_f
    goto :goto_2

    :cond_10
    const-string v7, "dev"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11

    array-length v7, v8

    if-lt v7, v15, :cond_11

    .line 99
    aget-object v3, v8, v16

    iput-object v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->dev:Ljava/lang/String;

    goto :goto_2

    .line 100
    :cond_11
    const-string v7, "cipher"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_12

    array-length v7, v8

    if-lt v7, v15, :cond_12

    .line 101
    aget-object v3, v8, v16

    iput-object v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->cipher:Ljava/lang/String;

    goto :goto_2

    .line 102
    :cond_12
    const-string v7, "auth-user-pass"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_13

    .line 103
    move/from16 v3, v16

    iput-boolean v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->authUserPass:Z

    .line 104
    array-length v7, v8

    if-lt v7, v15, :cond_15

    .line 105
    iput-boolean v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->externalFiles:Z

    goto :goto_2

    .line 107
    :cond_13
    invoke-virtual {v13, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_14

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_14

    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_14

    .line 108
    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_14

    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_14

    .line 109
    const-string v7, "tls-crypt-v2"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    :cond_14
    array-length v3, v8

    if-lt v3, v15, :cond_15

    .line 110
    const/4 v3, 0x1

    iput-boolean v3, v1, Lcom/termux/app/ux/UxOvpnConfig;->externalFiles:Z

    .line 39
    :cond_15
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 113
    :cond_16
    iget-object v0, v1, Lcom/termux/app/ux/UxOvpnConfig;->remotePort:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 114
    iput-object v7, v1, Lcom/termux/app/ux/UxOvpnConfig;->remotePort:Ljava/lang/String;

    .line 116
    :cond_17
    return-object v1
.end method

.method public static suggestName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 192
    const-string v0, "\u914d\u7f6e"

    if-nez p0, :cond_0

    .line 193
    return-object v0

    .line 195
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 196
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    const/16 v2, 0x5c

    invoke-virtual {p0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 197
    if-ltz v1, :cond_1

    .line 198
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 200
    :cond_1
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 201
    const-string v2, ".ovpn"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, ".conf"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 202
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x5

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 204
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public static validate(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 135
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xa

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 138
    :cond_0
    invoke-static {p0}, Lcom/termux/app/ux/UxOvpnConfig;->parse(Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnConfig;

    move-result-object v0

    .line 139
    iget-object v0, v0, Lcom/termux/app/ux/UxOvpnConfig;->remoteHost:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 140
    const-string p0, "\u627e\u4e0d\u5230 remote <\u670d\u52a1\u5668> <\u7aef\u53e3> \u884c\uff0c\u4e0d\u50cf\u5ba2\u6237\u7aef .ovpn \u914d\u7f6e\u3002"

    return-object p0

    .line 142
    :cond_1
    const-string v0, "<ca>"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    const-string v0, "remote-cert-tls"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 145
    return-object v1

    .line 147
    :cond_2
    return-object v1

    .line 136
    :cond_3
    :goto_0
    const-string p0, "\u914d\u7f6e\u4e3a\u7a7a\u6216\u8fc7\u77ed\u3002"

    return-object p0
.end method


# virtual methods
.method public inlineSummary()Ljava/lang/String;
    .locals 2

    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 173
    iget-boolean v1, p0, Lcom/termux/app/ux/UxOvpnConfig;->hasCa:Z

    if-eqz v1, :cond_0

    .line 174
    const-string v1, "CA "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    :cond_0
    iget-boolean v1, p0, Lcom/termux/app/ux/UxOvpnConfig;->hasCert:Z

    if-eqz v1, :cond_1

    .line 177
    const-string v1, "cert "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 179
    :cond_1
    iget-boolean v1, p0, Lcom/termux/app/ux/UxOvpnConfig;->hasKey:Z

    if-eqz v1, :cond_2

    .line 180
    const-string v1, "key "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    :cond_2
    iget-boolean v1, p0, Lcom/termux/app/ux/UxOvpnConfig;->hasTlsAuth:Z

    if-nez v1, :cond_3

    iget-boolean v1, p0, Lcom/termux/app/ux/UxOvpnConfig;->hasTlsCrypt:Z

    if-eqz v1, :cond_4

    .line 183
    :cond_3
    const-string v1, "tls "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 185
    :cond_4
    iget-boolean v1, p0, Lcom/termux/app/ux/UxOvpnConfig;->authUserPass:Z

    if-eqz v1, :cond_5

    .line 186
    const-string v1, "\u8d26\u53f7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 188
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public needsUserPass()Z
    .locals 1

    .line 151
    iget-boolean v0, p0, Lcom/termux/app/ux/UxOvpnConfig;->authUserPass:Z

    return v0
.end method

.method public serverSummary()Ljava/lang/String;
    .locals 4

    .line 155
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnConfig;->remoteHost:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 156
    const-string v0, "\u670d\u52a1\u5668\u672a\u5b9a\u4e49"

    return-object v0

    .line 158
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnConfig;->remoteHost:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnConfig;->remotePort:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 159
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnConfig;->proto:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, " \u00b7 "

    if-nez v1, :cond_1

    .line 160
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnConfig;->proto:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnConfig;->dev:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 163
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnConfig;->dev:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    :cond_2
    iget v1, p0, Lcom/termux/app/ux/UxOvpnConfig;->remoteCount:I

    const/4 v2, 0x1

    if-le v1, v2, :cond_3

    .line 166
    const-string v1, " \u00b7 +"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/termux/app/ux/UxOvpnConfig;->remoteCount:I

    sub-int/2addr v3, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 168
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
