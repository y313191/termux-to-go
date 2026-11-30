.class public Lcom/termux/app/ux/vnc/DH;
.super Ljava/lang/Object;
.source "DH.java"


# static fields
.field private static final DH_GEN:I = 0x2

.field private static final DH_KEY:I = 0x5

.field private static final DH_MAX_BITS:I = 0x1f

.field private static final DH_MOD:I = 0x1

.field private static final DH_PRIV:I = 0x3

.field private static final DH_PUB:I = 0x4

.field private static final DH_RANGE:I = 0x64


# instance fields
.field private gen:J

.field private key:J

.field private maxNum:J

.field private mod:J

.field private priv:J

.field private pub:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    const-wide/32 v0, 0x7fffffff

    iput-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->maxNum:J

    .line 30
    return-void
.end method

.method public constructor <init>(JJ)V
    .locals 3
    .param p1, "generator"    # J
    .param p3, "modulus"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const-wide/32 v0, 0x7fffffff

    iput-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->maxNum:J

    .line 34
    iget-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->maxNum:J

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    iget-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->maxNum:J

    cmp-long v2, p3, v0

    if-gez v2, :cond_0

    .line 36
    iput-wide p1, p0, Lcom/termux/app/ux/vnc/DH;->gen:J

    .line 37
    iput-wide p3, p0, Lcom/termux/app/ux/vnc/DH;->mod:J

    .line 38
    return-void

    .line 35
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Modulus or generator too large."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private XpowYmodN(JJJ)J
    .locals 12
    .param p1, "x"    # J
    .param p3, "y"    # J
    .param p5, "N"    # J

    .line 90
    const-wide/16 v0, 0x1

    .line 91
    .local v0, "result":J
    const-wide/high16 v2, -0x8000000000000000L

    .line 93
    .local v2, "oneShift63":J
    const/4 v4, 0x0

    move v6, v4

    move-wide v4, v0

    move-wide v0, p3

    .end local p3    # "y":J
    .local v0, "y":J
    .local v4, "result":J
    .local v6, "i":I
    :goto_0
    const/16 v7, 0x40

    if-ge v6, v7, :cond_1

    .line 94
    mul-long v7, v4, v4

    rem-long v7, v7, p5

    .line 95
    .end local v4    # "result":J
    .local v7, "result":J
    const-wide/high16 v4, -0x8000000000000000L

    and-long/2addr v4, v0

    const-wide/16 v9, 0x0

    cmp-long v11, v4, v9

    if-eqz v11, :cond_0

    .line 96
    mul-long v4, v7, p1

    rem-long v4, v4, p5

    .end local v7    # "result":J
    .restart local v4    # "result":J
    goto :goto_1

    .line 95
    .end local v4    # "result":J
    .restart local v7    # "result":J
    :cond_0
    move-wide v4, v7

    .line 93
    .end local v7    # "result":J
    .restart local v4    # "result":J
    :goto_1
    const/4 v7, 0x1

    shl-long/2addr v0, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 98
    .end local v6    # "i":I
    :cond_1
    return-wide v4
.end method

.method public static bytesToLong([B)J
    .locals 5
    .param p0, "bytes"    # [B

    .line 159
    const-wide/16 v0, 0x0

    .line 160
    .local v0, "result":J
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/16 v3, 0x8

    if-ge v2, v3, :cond_0

    .line 161
    shl-long/2addr v0, v3

    .line 162
    aget-byte v3, p0, v2

    int-to-long v3, v3

    add-long/2addr v0, v3

    .line 160
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 164
    .end local v2    # "i":I
    :cond_0
    return-wide v0
.end method

.method private generatePrime()J
    .locals 5

    .line 63
    const-wide/16 v0, 0x0

    .line 66
    .local v0, "prime":J
    :cond_0
    iget-wide v2, p0, Lcom/termux/app/ux/vnc/DH;->maxNum:J

    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/vnc/DH;->rng(J)J

    move-result-wide v2

    .line 67
    .local v2, "start":J
    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/vnc/DH;->tryToGeneratePrime(J)J

    move-result-wide v0

    .line 68
    .end local v2    # "start":J
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 69
    return-wide v0
.end method

.method public static longToBytes(J)[B
    .locals 7
    .param p0, "number"    # J

    .line 151
    const/16 v0, 0x8

    new-array v1, v0, [B

    .line 152
    .local v1, "bytes":[B
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_0

    .line 153
    rsub-int/lit8 v3, v2, 0x7

    mul-int/lit8 v3, v3, 0x8

    shr-long v3, p0, v3

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    long-to-int v4, v3

    int-to-byte v3, v4

    aput-byte v3, v1, v2

    .line 152
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 155
    .end local v2    # "i":I
    :cond_0
    return-object v1
.end method

.method private millerRabin(JI)Z
    .locals 13
    .param p1, "n"    # J
    .param p3, "trials"    # I

    .line 49
    const-wide/16 v0, 0x0

    .line 51
    .local v0, "a":J
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    move/from16 v3, p3

    if-ge v2, v3, :cond_1

    .line 52
    const-wide/16 v4, 0x3

    sub-long v4, p1, v4

    invoke-direct {p0, v4, v5}, Lcom/termux/app/ux/vnc/DH;->rng(J)J

    move-result-wide v4

    const-wide/16 v7, 0x2

    add-long/2addr v7, v4

    .line 53
    .end local v0    # "a":J
    .local v7, "a":J
    const-wide/16 v0, 0x1

    sub-long v9, p1, v0

    move-object v6, p0

    move-wide v11, p1

    invoke-direct/range {v6 .. v12}, Lcom/termux/app/ux/vnc/DH;->XpowYmodN(JJJ)J

    move-result-wide v4

    cmp-long v6, v4, v0

    if-eqz v6, :cond_0

    const/4 v0, 0x0

    return v0

    .line 51
    :cond_0
    add-int/lit8 v2, v2, 0x1

    move-wide v0, v7

    goto :goto_0

    .line 55
    .end local v2    # "i":I
    .end local v7    # "a":J
    .restart local v0    # "a":J
    :cond_1
    const/4 v2, 0x1

    return v2
.end method

.method private rng(J)J
    .locals 4
    .param p1, "limit"    # J

    .line 41
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    long-to-double v2, p1

    mul-double v0, v0, v2

    double-to-long v0, v0

    return-wide v0
.end method

.method private tryToGeneratePrime(J)J
    .locals 11
    .param p1, "prime"    # J

    .line 74
    const-wide/16 v0, 0x1

    and-long v2, p1, v0

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    .line 75
    add-long/2addr p1, v0

    .line 77
    :cond_0
    const-wide/16 v2, 0x0

    .line 78
    .local v2, "cnt":J
    :goto_0
    const/16 v6, 0x19

    invoke-direct {p0, p1, p2, v6}, Lcom/termux/app/ux/vnc/DH;->millerRabin(JI)Z

    move-result v6

    const-wide/16 v7, 0x64

    if-nez v6, :cond_3

    add-long v9, v2, v0

    .end local v2    # "cnt":J
    .local v9, "cnt":J
    cmp-long v6, v2, v7

    if-gez v6, :cond_2

    iget-wide v2, p0, Lcom/termux/app/ux/vnc/DH;->maxNum:J

    cmp-long v6, p1, v2

    if-gez v6, :cond_2

    .line 79
    const-wide/16 v2, 0x2

    add-long/2addr p1, v2

    .line 80
    const-wide/16 v6, 0x3

    rem-long v6, p1, v6

    cmp-long v8, v6, v4

    if-nez v8, :cond_1

    add-long/2addr p1, v2

    :cond_1
    move-wide v2, v9

    goto :goto_0

    .line 82
    :cond_2
    move-wide v2, v9

    .end local v9    # "cnt":J
    .restart local v2    # "cnt":J
    :cond_3
    cmp-long v0, v2, v7

    if-gez v0, :cond_5

    iget-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->maxNum:J

    cmp-long v6, p1, v0

    if-ltz v6, :cond_4

    goto :goto_1

    :cond_4
    move-wide v4, p1

    :cond_5
    :goto_1
    return-wide v4
.end method


# virtual methods
.method public bits(J)I
    .locals 4
    .param p1, "number"    # J

    .line 143
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0x40

    if-ge v0, v1, :cond_1

    .line 144
    const-wide/16 v1, 0x2

    div-long/2addr p1, v1

    .line 145
    cmp-long v3, p1, v1

    if-gez v3, :cond_0

    return v0

    .line 143
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 147
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public createEncryptionKey(J)J
    .locals 10
    .param p1, "interKey"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 118
    iget-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->maxNum:J

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    .line 121
    iget-wide v6, p0, Lcom/termux/app/ux/vnc/DH;->priv:J

    iget-wide v8, p0, Lcom/termux/app/ux/vnc/DH;->mod:J

    move-object v3, p0

    move-wide v4, p1

    .end local p1    # "interKey":J
    .local v4, "interKey":J
    invoke-direct/range {v3 .. v9}, Lcom/termux/app/ux/vnc/DH;->XpowYmodN(JJJ)J

    move-result-wide p1

    iput-wide p1, v3, Lcom/termux/app/ux/vnc/DH;->key:J

    return-wide p1

    .line 119
    .end local v4    # "interKey":J
    .restart local p1    # "interKey":J
    :cond_0
    move-wide v4, p1

    .end local p1    # "interKey":J
    .restart local v4    # "interKey":J
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "interKey too large"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createInterKey()J
    .locals 9

    .line 113
    iget-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->maxNum:J

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/vnc/DH;->rng(J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->priv:J

    .line 114
    iget-wide v3, p0, Lcom/termux/app/ux/vnc/DH;->gen:J

    iget-wide v5, p0, Lcom/termux/app/ux/vnc/DH;->priv:J

    iget-wide v7, p0, Lcom/termux/app/ux/vnc/DH;->mod:J

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/termux/app/ux/vnc/DH;->XpowYmodN(JJJ)J

    move-result-wide v0

    iput-wide v0, v2, Lcom/termux/app/ux/vnc/DH;->pub:J

    return-wide v0
.end method

.method public createKeys()V
    .locals 5

    .line 102
    invoke-direct {p0}, Lcom/termux/app/ux/vnc/DH;->generatePrime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->gen:J

    .line 103
    invoke-direct {p0}, Lcom/termux/app/ux/vnc/DH;->generatePrime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->mod:J

    .line 105
    iget-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->gen:J

    iget-wide v2, p0, Lcom/termux/app/ux/vnc/DH;->mod:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 106
    iget-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->gen:J

    .line 107
    .local v0, "swap":J
    iget-wide v2, p0, Lcom/termux/app/ux/vnc/DH;->mod:J

    iput-wide v2, p0, Lcom/termux/app/ux/vnc/DH;->gen:J

    .line 108
    iput-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->mod:J

    .line 110
    .end local v0    # "swap":J
    :cond_0
    return-void
.end method

.method public getValue(I)J
    .locals 2
    .param p1, "flags"    # I

    .line 126
    packed-switch p1, :pswitch_data_0

    .line 138
    const-wide/16 v0, 0x0

    return-wide v0

    .line 136
    :pswitch_0
    iget-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->key:J

    return-wide v0

    .line 134
    :pswitch_1
    iget-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->pub:J

    return-wide v0

    .line 132
    :pswitch_2
    iget-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->priv:J

    return-wide v0

    .line 130
    :pswitch_3
    iget-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->gen:J

    return-wide v0

    .line 128
    :pswitch_4
    iget-wide v0, p0, Lcom/termux/app/ux/vnc/DH;->mod:J

    return-wide v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
