.class public Lcom/termux/app/ux/vnc/DesCipher;
.super Ljava/lang/Object;
.source "DesCipher.java"


# static fields
.field private static SP1:[I

.field private static SP2:[I

.field private static SP3:[I

.field private static SP4:[I

.field private static SP5:[I

.field private static SP6:[I

.field private static SP7:[I

.field private static SP8:[I

.field private static bigbyte:[I

.field private static bytebit:[B

.field private static pc1:[B

.field private static pc2:[B

.field private static totrot:[I


# instance fields
.field private decryptKeys:[I

.field private encryptKeys:[I

.field private tempInts:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 333
    const/16 v0, 0x8

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/termux/app/ux/vnc/DesCipher;->bytebit:[B

    .line 337
    const/16 v0, 0x18

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/termux/app/ux/vnc/DesCipher;->bigbyte:[I

    .line 345
    const/16 v0, 0x38

    new-array v0, v0, [B

    fill-array-data v0, :array_2

    sput-object v0, Lcom/termux/app/ux/vnc/DesCipher;->pc1:[B

    .line 355
    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_3

    sput-object v0, Lcom/termux/app/ux/vnc/DesCipher;->totrot:[I

    .line 359
    const/16 v0, 0x30

    new-array v0, v0, [B

    fill-array-data v0, :array_4

    sput-object v0, Lcom/termux/app/ux/vnc/DesCipher;->pc2:[B

    .line 370
    const/16 v0, 0x40

    new-array v1, v0, [I

    fill-array-data v1, :array_5

    sput-object v1, Lcom/termux/app/ux/vnc/DesCipher;->SP1:[I

    .line 388
    new-array v1, v0, [I

    fill-array-data v1, :array_6

    sput-object v1, Lcom/termux/app/ux/vnc/DesCipher;->SP2:[I

    .line 406
    new-array v1, v0, [I

    fill-array-data v1, :array_7

    sput-object v1, Lcom/termux/app/ux/vnc/DesCipher;->SP3:[I

    .line 424
    new-array v1, v0, [I

    fill-array-data v1, :array_8

    sput-object v1, Lcom/termux/app/ux/vnc/DesCipher;->SP4:[I

    .line 442
    new-array v1, v0, [I

    fill-array-data v1, :array_9

    sput-object v1, Lcom/termux/app/ux/vnc/DesCipher;->SP5:[I

    .line 460
    new-array v1, v0, [I

    fill-array-data v1, :array_a

    sput-object v1, Lcom/termux/app/ux/vnc/DesCipher;->SP6:[I

    .line 478
    new-array v1, v0, [I

    fill-array-data v1, :array_b

    sput-object v1, Lcom/termux/app/ux/vnc/DesCipher;->SP7:[I

    .line 496
    new-array v0, v0, [I

    fill-array-data v0, :array_c

    sput-object v0, Lcom/termux/app/ux/vnc/DesCipher;->SP8:[I

    return-void

    :array_0
    .array-data 1
        0x1t
        0x2t
        0x4t
        0x8t
        0x10t
        0x20t
        0x40t
        -0x80t
    .end array-data

    :array_1
    .array-data 4
        0x800000
        0x400000
        0x200000
        0x100000
        0x80000
        0x40000
        0x20000
        0x10000
        0x8000
        0x4000
        0x2000
        0x1000
        0x800
        0x400
        0x200
        0x100
        0x80
        0x40
        0x20
        0x10
        0x8
        0x4
        0x2
        0x1
    .end array-data

    :array_2
    .array-data 1
        0x38t
        0x30t
        0x28t
        0x20t
        0x18t
        0x10t
        0x8t
        0x0t
        0x39t
        0x31t
        0x29t
        0x21t
        0x19t
        0x11t
        0x9t
        0x1t
        0x3at
        0x32t
        0x2at
        0x22t
        0x1at
        0x12t
        0xat
        0x2t
        0x3bt
        0x33t
        0x2bt
        0x23t
        0x3et
        0x36t
        0x2et
        0x26t
        0x1et
        0x16t
        0xet
        0x6t
        0x3dt
        0x35t
        0x2dt
        0x25t
        0x1dt
        0x15t
        0xdt
        0x5t
        0x3ct
        0x34t
        0x2ct
        0x24t
        0x1ct
        0x14t
        0xct
        0x4t
        0x1bt
        0x13t
        0xbt
        0x3t
    .end array-data

    :array_3
    .array-data 4
        0x1
        0x2
        0x4
        0x6
        0x8
        0xa
        0xc
        0xe
        0xf
        0x11
        0x13
        0x15
        0x17
        0x19
        0x1b
        0x1c
    .end array-data

    :array_4
    .array-data 1
        0xdt
        0x10t
        0xat
        0x17t
        0x0t
        0x4t
        0x2t
        0x1bt
        0xet
        0x5t
        0x14t
        0x9t
        0x16t
        0x12t
        0xbt
        0x3t
        0x19t
        0x7t
        0xft
        0x6t
        0x1at
        0x13t
        0xct
        0x1t
        0x28t
        0x33t
        0x1et
        0x24t
        0x2et
        0x36t
        0x1dt
        0x27t
        0x32t
        0x2ct
        0x20t
        0x2ft
        0x2bt
        0x30t
        0x26t
        0x37t
        0x21t
        0x34t
        0x2dt
        0x29t
        0x31t
        0x23t
        0x1ct
        0x1ft
    .end array-data

    :array_5
    .array-data 4
        0x1010400
        0x0
        0x10000
        0x1010404
        0x1010004
        0x10404
        0x4
        0x10000
        0x400
        0x1010400
        0x1010404
        0x400
        0x1000404
        0x1010004
        0x1000000
        0x4
        0x404
        0x1000400
        0x1000400
        0x10400
        0x10400
        0x1010000
        0x1010000
        0x1000404
        0x10004
        0x1000004
        0x1000004
        0x10004
        0x0
        0x404
        0x10404
        0x1000000
        0x10000
        0x1010404
        0x4
        0x1010000
        0x1010400
        0x1000000
        0x1000000
        0x400
        0x1010004
        0x10000
        0x10400
        0x1000004
        0x400
        0x4
        0x1000404
        0x10404
        0x1010404
        0x10004
        0x1010000
        0x1000404
        0x1000004
        0x404
        0x10404
        0x1010400
        0x404
        0x1000400
        0x1000400
        0x0
        0x10004
        0x10400
        0x0
        0x1010004
    .end array-data

    :array_6
    .array-data 4
        -0x7fef7fe0
        -0x7fff8000
        0x8000
        0x108020
        0x100000
        0x20
        -0x7fefffe0
        -0x7fff7fe0
        -0x7fffffe0
        -0x7fef7fe0
        -0x7fef8000
        -0x80000000
        -0x7fff8000
        0x100000
        0x20
        -0x7fefffe0
        0x108000
        0x100020
        -0x7fff7fe0
        0x0
        -0x80000000
        0x8000
        0x108020
        -0x7ff00000
        0x100020
        -0x7fffffe0
        0x0
        0x108000
        0x8020
        -0x7fef8000
        -0x7ff00000
        0x8020
        0x0
        0x108020
        -0x7fefffe0
        0x100000
        -0x7fff7fe0
        -0x7ff00000
        -0x7fef8000
        0x8000
        -0x7ff00000
        -0x7fff8000
        0x20
        -0x7fef7fe0
        0x108020
        0x20
        0x8000
        -0x80000000
        0x8020
        -0x7fef8000
        0x100000
        -0x7fffffe0
        0x100020
        -0x7fff7fe0
        -0x7fffffe0
        0x100020
        0x108000
        0x0
        -0x7fff8000
        0x8020
        -0x80000000
        -0x7fefffe0
        -0x7fef7fe0
        0x108000
    .end array-data

    :array_7
    .array-data 4
        0x208
        0x8020200
        0x0
        0x8020008
        0x8000200
        0x0
        0x20208
        0x8000200
        0x20008
        0x8000008
        0x8000008
        0x20000
        0x8020208
        0x20008
        0x8020000
        0x208
        0x8000000
        0x8
        0x8020200
        0x200
        0x20200
        0x8020000
        0x8020008
        0x20208
        0x8000208
        0x20200
        0x20000
        0x8000208
        0x8
        0x8020208
        0x200
        0x8000000
        0x8020200
        0x8000000
        0x20008
        0x208
        0x20000
        0x8020200
        0x8000200
        0x0
        0x200
        0x20008
        0x8020208
        0x8000200
        0x8000008
        0x200
        0x0
        0x8020008
        0x8000208
        0x20000
        0x8000000
        0x8020208
        0x8
        0x20208
        0x20200
        0x8000008
        0x8020000
        0x8000208
        0x208
        0x8020000
        0x20208
        0x8
        0x8020008
        0x20200
    .end array-data

    :array_8
    .array-data 4
        0x802001
        0x2081
        0x2081
        0x80
        0x802080
        0x800081
        0x800001
        0x2001
        0x0
        0x802000
        0x802000
        0x802081
        0x81
        0x0
        0x800080
        0x800001
        0x1
        0x2000
        0x800000
        0x802001
        0x80
        0x800000
        0x2001
        0x2080
        0x800081
        0x1
        0x2080
        0x800080
        0x2000
        0x802080
        0x802081
        0x81
        0x800080
        0x800001
        0x802000
        0x802081
        0x81
        0x0
        0x0
        0x802000
        0x2080
        0x800080
        0x800081
        0x1
        0x802001
        0x2081
        0x2081
        0x80
        0x802081
        0x81
        0x1
        0x2000
        0x800001
        0x2001
        0x802080
        0x800081
        0x2001
        0x2080
        0x800000
        0x802001
        0x80
        0x800000
        0x2000
        0x802080
    .end array-data

    :array_9
    .array-data 4
        0x100
        0x2080100
        0x2080000
        0x42000100    # 32.000977f
        0x80000
        0x100
        0x40000000    # 2.0f
        0x2080000
        0x40080100
        0x80000
        0x2000100
        0x40080100
        0x42000100    # 32.000977f
        0x42080000    # 34.0f
        0x80100
        0x40000000    # 2.0f
        0x2000000
        0x40080000    # 2.125f
        0x40080000    # 2.125f
        0x0
        0x40000100    # 2.000061f
        0x42080100    # 34.000977f
        0x42080100    # 34.000977f
        0x2000100
        0x42080000    # 34.0f
        0x40000100    # 2.000061f
        0x0
        0x42000000    # 32.0f
        0x2080100
        0x2000000
        0x42000000    # 32.0f
        0x80100
        0x80000
        0x42000100    # 32.000977f
        0x100
        0x2000000
        0x40000000    # 2.0f
        0x2080000
        0x42000100    # 32.000977f
        0x40080100
        0x2000100
        0x40000000    # 2.0f
        0x42080000    # 34.0f
        0x2080100
        0x40080100
        0x100
        0x2000000
        0x42080000    # 34.0f
        0x42080100    # 34.000977f
        0x80100
        0x42000000    # 32.0f
        0x42080100    # 34.000977f
        0x2080000
        0x0
        0x40080000    # 2.125f
        0x42000000    # 32.0f
        0x80100
        0x2000100
        0x40000100    # 2.000061f
        0x80000
        0x0
        0x40080000    # 2.125f
        0x2080100
        0x40000100    # 2.000061f
    .end array-data

    :array_a
    .array-data 4
        0x20000010
        0x20400000
        0x4000
        0x20404010
        0x20400000
        0x10
        0x20404010
        0x400000
        0x20004000
        0x404010
        0x400000
        0x20000010
        0x400010
        0x20004000
        0x20000000
        0x4010
        0x0
        0x400010
        0x20004010
        0x4000
        0x404000
        0x20004010
        0x10
        0x20400010
        0x20400010
        0x0
        0x404010
        0x20404000
        0x4010
        0x404000
        0x20404000
        0x20000000
        0x20004000
        0x10
        0x20400010
        0x404000
        0x20404010
        0x400000
        0x4010
        0x20000010
        0x400000
        0x20004000
        0x20000000
        0x4010
        0x20000010
        0x20404010
        0x404000
        0x20400000
        0x404010
        0x20404000
        0x0
        0x20400010
        0x10
        0x4000
        0x20400000
        0x404010
        0x4000
        0x400010
        0x20004010
        0x0
        0x20404000
        0x20000000
        0x400010
        0x20004010
    .end array-data

    :array_b
    .array-data 4
        0x200000
        0x4200002
        0x4000802    # 1.5050005E-36f
        0x0
        0x800
        0x4000802    # 1.5050005E-36f
        0x200802
        0x4200800
        0x4200802
        0x200000
        0x0
        0x4000002
        0x2
        0x4000000
        0x4200002
        0x802
        0x4000800    # 1.5050001E-36f
        0x200802
        0x200002
        0x4000800    # 1.5050001E-36f
        0x4000002
        0x4200000
        0x4200800
        0x200002
        0x4200000
        0x800
        0x802
        0x4200802
        0x200800
        0x2
        0x4000000
        0x200800
        0x4000000
        0x200800
        0x200000
        0x4000802    # 1.5050005E-36f
        0x4000802    # 1.5050005E-36f
        0x4200002
        0x4200002
        0x2
        0x200002
        0x4000000
        0x4000800    # 1.5050001E-36f
        0x200000
        0x4200800
        0x802
        0x200802
        0x4200800
        0x802
        0x4000002
        0x4200802
        0x4200000
        0x200800
        0x0
        0x2
        0x4200802
        0x0
        0x200802
        0x4200000
        0x800
        0x4000002
        0x4000800    # 1.5050001E-36f
        0x800
        0x200002
    .end array-data

    :array_c
    .array-data 4
        0x10001040
        0x1000
        0x40000
        0x10041040
        0x10000000
        0x10001040
        0x40
        0x10000000
        0x40040
        0x10040000
        0x10041040
        0x41000
        0x10041000
        0x41040
        0x1000
        0x40
        0x10040000
        0x10000040
        0x10001000
        0x1040
        0x41000
        0x40040
        0x10040040
        0x10041000
        0x1040
        0x0
        0x0
        0x10040040
        0x10000040
        0x10001000
        0x41040
        0x40000
        0x41040
        0x40000
        0x10041000
        0x1000
        0x40
        0x10040040
        0x1000
        0x41040
        0x10001000
        0x40
        0x10000040
        0x10040000
        0x10040040
        0x10000000
        0x40000
        0x10001040
        0x0
        0x10041040
        0x40040
        0x10000040
        0x10040000
        0x10001000
        0x10001040
        0x0
        0x10041040
        0x41000
        0x41000
        0x1040
        0x1040
        0x40040
        0x10000000
        0x10041000
    .end array-data
.end method

.method public constructor <init>([B)V
    .locals 2
    .param p1, "key"    # [B

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    const/16 v0, 0x20

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/termux/app/ux/vnc/DesCipher;->encryptKeys:[I

    .line 105
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/termux/app/ux/vnc/DesCipher;->decryptKeys:[I

    .line 190
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/termux/app/ux/vnc/DesCipher;->tempInts:[I

    .line 99
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/vnc/DesCipher;->setKey([B)V

    .line 100
    return-void
.end method

.method private cookey([I[I)V
    .locals 9
    .param p1, "raw"    # [I
    .param p2, "KnL"    # [I

    .line 170
    const/4 v0, 0x0

    .local v0, "i":I
    const/4 v1, 0x0

    .local v1, "rawi":I
    const/4 v2, 0x0

    .local v2, "KnLi":I
    :goto_0
    const/16 v3, 0x10

    if-ge v0, v3, :cond_0

    .line 172
    add-int/lit8 v4, v1, 0x1

    .end local v1    # "rawi":I
    .local v4, "rawi":I
    aget v1, p1, v1

    .line 173
    .local v1, "raw0":I
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "rawi":I
    .local v5, "rawi":I
    aget v4, p1, v4

    .line 174
    .local v4, "raw1":I
    const/high16 v6, 0xfc0000

    and-int v7, v1, v6

    shl-int/lit8 v7, v7, 0x6

    aput v7, p2, v2

    .line 175
    aget v7, p2, v2

    and-int/lit16 v8, v1, 0xfc0

    shl-int/lit8 v8, v8, 0xa

    or-int/2addr v7, v8

    aput v7, p2, v2

    .line 176
    aget v7, p2, v2

    and-int/2addr v6, v4

    ushr-int/lit8 v6, v6, 0xa

    or-int/2addr v6, v7

    aput v6, p2, v2

    .line 177
    aget v6, p2, v2

    and-int/lit16 v7, v4, 0xfc0

    ushr-int/lit8 v7, v7, 0x6

    or-int/2addr v6, v7

    aput v6, p2, v2

    .line 178
    add-int/lit8 v2, v2, 0x1

    .line 179
    const v6, 0x3f000

    and-int v7, v1, v6

    shl-int/lit8 v7, v7, 0xc

    aput v7, p2, v2

    .line 180
    aget v7, p2, v2

    and-int/lit8 v8, v1, 0x3f

    shl-int/lit8 v3, v8, 0x10

    or-int/2addr v3, v7

    aput v3, p2, v2

    .line 181
    aget v3, p2, v2

    and-int/2addr v6, v4

    ushr-int/lit8 v6, v6, 0x4

    or-int/2addr v3, v6

    aput v3, p2, v2

    .line 182
    aget v3, p2, v2

    and-int/lit8 v6, v4, 0x3f

    or-int/2addr v3, v6

    aput v3, p2, v2

    .line 183
    add-int/lit8 v2, v2, 0x1

    .line 170
    add-int/lit8 v0, v0, 0x1

    move v1, v5

    goto :goto_0

    .line 185
    .end local v4    # "raw1":I
    .end local v5    # "rawi":I
    .local v1, "rawi":I
    :cond_0
    return-void
.end method

.method private des([I[I[I)V
    .locals 15
    .param p1, "inInts"    # [I
    .param p2, "outInts"    # [I
    .param p3, "keys"    # [I

    .line 254
    const/4 v0, 0x0

    .line 256
    .local v0, "keysi":I
    const/4 v1, 0x0

    aget v2, p1, v1

    .line 257
    .local v2, "leftt":I
    const/4 v3, 0x1

    aget v4, p1, v3

    .line 259
    .local v4, "right":I
    ushr-int/lit8 v5, v2, 0x4

    xor-int/2addr v5, v4

    const v6, 0xf0f0f0f

    and-int/2addr v5, v6

    .line 260
    .local v5, "work":I
    xor-int/2addr v4, v5

    .line 261
    shl-int/lit8 v7, v5, 0x4

    xor-int/2addr v2, v7

    .line 263
    ushr-int/lit8 v7, v2, 0x10

    xor-int/2addr v7, v4

    const v8, 0xffff

    and-int v5, v7, v8

    .line 264
    xor-int/2addr v4, v5

    .line 265
    shl-int/lit8 v7, v5, 0x10

    xor-int/2addr v2, v7

    .line 267
    ushr-int/lit8 v7, v4, 0x2

    xor-int/2addr v7, v2

    const v9, 0x33333333

    and-int v5, v7, v9

    .line 268
    xor-int/2addr v2, v5

    .line 269
    shl-int/lit8 v7, v5, 0x2

    xor-int/2addr v4, v7

    .line 271
    ushr-int/lit8 v7, v4, 0x8

    xor-int/2addr v7, v2

    const v10, 0xff00ff

    and-int v5, v7, v10

    .line 272
    xor-int/2addr v2, v5

    .line 273
    shl-int/lit8 v7, v5, 0x8

    xor-int/2addr v4, v7

    .line 274
    shl-int/lit8 v7, v4, 0x1

    ushr-int/lit8 v11, v4, 0x1f

    and-int/2addr v11, v3

    or-int v4, v7, v11

    .line 276
    xor-int v7, v2, v4

    const v11, -0x55555556

    and-int v5, v7, v11

    .line 277
    xor-int/2addr v2, v5

    .line 278
    xor-int/2addr v4, v5

    .line 279
    shl-int/lit8 v7, v2, 0x1

    ushr-int/lit8 v12, v2, 0x1f

    and-int/2addr v12, v3

    or-int v2, v7, v12

    .line 281
    const/4 v7, 0x0

    .local v7, "round":I
    :goto_0
    const/16 v12, 0x8

    if-ge v7, v12, :cond_0

    .line 283
    shl-int/lit8 v12, v4, 0x1c

    ushr-int/lit8 v13, v4, 0x4

    or-int v5, v12, v13

    .line 284
    add-int/lit8 v12, v0, 0x1

    .end local v0    # "keysi":I
    .local v12, "keysi":I
    aget v0, p3, v0

    xor-int/2addr v0, v5

    .line 285
    .end local v5    # "work":I
    .local v0, "work":I
    sget-object v5, Lcom/termux/app/ux/vnc/DesCipher;->SP7:[I

    and-int/lit8 v13, v0, 0x3f

    aget v5, v5, v13

    .line 286
    .local v5, "fval":I
    sget-object v13, Lcom/termux/app/ux/vnc/DesCipher;->SP5:[I

    ushr-int/lit8 v14, v0, 0x8

    and-int/lit8 v14, v14, 0x3f

    aget v13, v13, v14

    or-int/2addr v5, v13

    .line 287
    sget-object v13, Lcom/termux/app/ux/vnc/DesCipher;->SP3:[I

    ushr-int/lit8 v14, v0, 0x10

    and-int/lit8 v14, v14, 0x3f

    aget v13, v13, v14

    or-int/2addr v5, v13

    .line 288
    sget-object v13, Lcom/termux/app/ux/vnc/DesCipher;->SP1:[I

    ushr-int/lit8 v14, v0, 0x18

    and-int/lit8 v14, v14, 0x3f

    aget v13, v13, v14

    or-int/2addr v5, v13

    .line 289
    add-int/lit8 v13, v12, 0x1

    .end local v12    # "keysi":I
    .local v13, "keysi":I
    aget v12, p3, v12

    xor-int v0, v4, v12

    .line 290
    sget-object v12, Lcom/termux/app/ux/vnc/DesCipher;->SP8:[I

    and-int/lit8 v14, v0, 0x3f

    aget v12, v12, v14

    or-int/2addr v5, v12

    .line 291
    sget-object v12, Lcom/termux/app/ux/vnc/DesCipher;->SP6:[I

    ushr-int/lit8 v14, v0, 0x8

    and-int/lit8 v14, v14, 0x3f

    aget v12, v12, v14

    or-int/2addr v5, v12

    .line 292
    sget-object v12, Lcom/termux/app/ux/vnc/DesCipher;->SP4:[I

    ushr-int/lit8 v14, v0, 0x10

    and-int/lit8 v14, v14, 0x3f

    aget v12, v12, v14

    or-int/2addr v5, v12

    .line 293
    sget-object v12, Lcom/termux/app/ux/vnc/DesCipher;->SP2:[I

    ushr-int/lit8 v14, v0, 0x18

    and-int/lit8 v14, v14, 0x3f

    aget v12, v12, v14

    or-int/2addr v5, v12

    .line 294
    xor-int/2addr v2, v5

    .line 295
    shl-int/lit8 v12, v2, 0x1c

    ushr-int/lit8 v14, v2, 0x4

    or-int v0, v12, v14

    .line 296
    add-int/lit8 v12, v13, 0x1

    .end local v13    # "keysi":I
    .restart local v12    # "keysi":I
    aget v13, p3, v13

    xor-int/2addr v0, v13

    .line 297
    sget-object v13, Lcom/termux/app/ux/vnc/DesCipher;->SP7:[I

    and-int/lit8 v14, v0, 0x3f

    aget v5, v13, v14

    .line 298
    sget-object v13, Lcom/termux/app/ux/vnc/DesCipher;->SP5:[I

    ushr-int/lit8 v14, v0, 0x8

    and-int/lit8 v14, v14, 0x3f

    aget v13, v13, v14

    or-int/2addr v5, v13

    .line 299
    sget-object v13, Lcom/termux/app/ux/vnc/DesCipher;->SP3:[I

    ushr-int/lit8 v14, v0, 0x10

    and-int/lit8 v14, v14, 0x3f

    aget v13, v13, v14

    or-int/2addr v5, v13

    .line 300
    sget-object v13, Lcom/termux/app/ux/vnc/DesCipher;->SP1:[I

    ushr-int/lit8 v14, v0, 0x18

    and-int/lit8 v14, v14, 0x3f

    aget v13, v13, v14

    or-int/2addr v5, v13

    .line 301
    add-int/lit8 v13, v12, 0x1

    .end local v12    # "keysi":I
    .restart local v13    # "keysi":I
    aget v12, p3, v12

    xor-int v0, v2, v12

    .line 302
    sget-object v12, Lcom/termux/app/ux/vnc/DesCipher;->SP8:[I

    and-int/lit8 v14, v0, 0x3f

    aget v12, v12, v14

    or-int/2addr v5, v12

    .line 303
    sget-object v12, Lcom/termux/app/ux/vnc/DesCipher;->SP6:[I

    ushr-int/lit8 v14, v0, 0x8

    and-int/lit8 v14, v14, 0x3f

    aget v12, v12, v14

    or-int/2addr v5, v12

    .line 304
    sget-object v12, Lcom/termux/app/ux/vnc/DesCipher;->SP4:[I

    ushr-int/lit8 v14, v0, 0x10

    and-int/lit8 v14, v14, 0x3f

    aget v12, v12, v14

    or-int/2addr v5, v12

    .line 305
    sget-object v12, Lcom/termux/app/ux/vnc/DesCipher;->SP2:[I

    ushr-int/lit8 v14, v0, 0x18

    and-int/lit8 v14, v14, 0x3f

    aget v12, v12, v14

    or-int/2addr v5, v12

    .line 306
    xor-int/2addr v4, v5

    .line 281
    add-int/lit8 v7, v7, 0x1

    move v5, v0

    move v0, v13

    goto/16 :goto_0

    .line 309
    .end local v13    # "keysi":I
    .local v0, "keysi":I
    .local v5, "work":I
    :cond_0
    shl-int/lit8 v12, v4, 0x1f

    ushr-int/lit8 v13, v4, 0x1

    or-int v4, v12, v13

    .line 310
    xor-int v12, v2, v4

    and-int v5, v12, v11

    .line 311
    xor-int/2addr v2, v5

    .line 312
    xor-int/2addr v4, v5

    .line 313
    shl-int/lit8 v11, v2, 0x1f

    ushr-int/lit8 v12, v2, 0x1

    or-int v2, v11, v12

    .line 314
    ushr-int/lit8 v11, v2, 0x8

    xor-int/2addr v11, v4

    and-int v5, v11, v10

    .line 315
    xor-int/2addr v4, v5

    .line 316
    shl-int/lit8 v10, v5, 0x8

    xor-int/2addr v2, v10

    .line 317
    ushr-int/lit8 v10, v2, 0x2

    xor-int/2addr v10, v4

    and-int v5, v10, v9

    .line 318
    xor-int/2addr v4, v5

    .line 319
    shl-int/lit8 v9, v5, 0x2

    xor-int/2addr v2, v9

    .line 320
    ushr-int/lit8 v9, v4, 0x10

    xor-int/2addr v9, v2

    and-int v5, v9, v8

    .line 321
    xor-int/2addr v2, v5

    .line 322
    shl-int/lit8 v8, v5, 0x10

    xor-int/2addr v4, v8

    .line 323
    ushr-int/lit8 v8, v4, 0x4

    xor-int/2addr v8, v2

    and-int v5, v8, v6

    .line 324
    xor-int/2addr v2, v5

    .line 325
    shl-int/lit8 v6, v5, 0x4

    xor-int/2addr v4, v6

    .line 326
    aput v4, p2, v1

    .line 327
    aput v2, p2, v3

    .line 328
    return-void
.end method

.method private deskey([BZ[I)V
    .locals 12
    .param p1, "keyBlock"    # [B
    .param p2, "encrypting"    # Z
    .param p3, "KnL"    # [I

    .line 118
    const/16 v0, 0x38

    new-array v1, v0, [I

    .line 119
    .local v1, "pc1m":[I
    new-array v2, v0, [I

    .line 120
    .local v2, "pcr":[I
    const/16 v3, 0x20

    new-array v3, v3, [I

    .line 122
    .local v3, "kn":[I
    const/4 v4, 0x0

    .local v4, "j":I
    :goto_0
    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ge v4, v0, :cond_1

    .line 124
    sget-object v7, Lcom/termux/app/ux/vnc/DesCipher;->pc1:[B

    aget-byte v7, v7, v4

    .line 125
    .local v7, "l":I
    and-int/lit8 v8, v7, 0x7

    .line 126
    .local v8, "m":I
    ushr-int/lit8 v9, v7, 0x3

    aget-byte v9, p1, v9

    sget-object v10, Lcom/termux/app/ux/vnc/DesCipher;->bytebit:[B

    aget-byte v10, v10, v8

    and-int/2addr v9, v10

    if-eqz v9, :cond_0

    const/4 v5, 0x1

    :cond_0
    aput v5, v1, v4

    .line 122
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 129
    .end local v7    # "l":I
    .end local v8    # "m":I
    :cond_1
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_1
    const/16 v8, 0x10

    if-ge v7, v8, :cond_a

    .line 131
    if-eqz p2, :cond_2

    .line 132
    shl-int/lit8 v8, v7, 0x1

    .restart local v8    # "m":I
    goto :goto_2

    .line 134
    .end local v8    # "m":I
    :cond_2
    rsub-int/lit8 v8, v7, 0xf

    shl-int/2addr v8, v6

    .line 135
    .restart local v8    # "m":I
    :goto_2
    add-int/lit8 v9, v8, 0x1

    .line 136
    .local v9, "n":I
    aput v5, v3, v9

    aput v5, v3, v8

    .line 137
    const/4 v4, 0x0

    :goto_3
    const/16 v10, 0x1c

    if-ge v4, v10, :cond_4

    .line 139
    sget-object v11, Lcom/termux/app/ux/vnc/DesCipher;->totrot:[I

    aget v11, v11, v7

    add-int/2addr v11, v4

    .line 140
    .local v11, "l":I
    if-ge v11, v10, :cond_3

    .line 141
    aget v10, v1, v11

    aput v10, v2, v4

    goto :goto_4

    .line 143
    :cond_3
    add-int/lit8 v10, v11, -0x1c

    aget v10, v1, v10

    aput v10, v2, v4

    .line 137
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 145
    .end local v11    # "l":I
    :cond_4
    const/16 v4, 0x1c

    :goto_5
    if-ge v4, v0, :cond_6

    .line 147
    sget-object v10, Lcom/termux/app/ux/vnc/DesCipher;->totrot:[I

    aget v10, v10, v7

    add-int/2addr v10, v4

    .line 148
    .local v10, "l":I
    if-ge v10, v0, :cond_5

    .line 149
    aget v11, v1, v10

    aput v11, v2, v4

    goto :goto_6

    .line 151
    :cond_5
    add-int/lit8 v11, v10, -0x1c

    aget v11, v1, v11

    aput v11, v2, v4

    .line 145
    :goto_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 153
    .end local v10    # "l":I
    :cond_6
    const/4 v4, 0x0

    :goto_7
    const/16 v10, 0x18

    if-ge v4, v10, :cond_9

    .line 155
    sget-object v10, Lcom/termux/app/ux/vnc/DesCipher;->pc2:[B

    aget-byte v10, v10, v4

    aget v10, v2, v10

    if-eqz v10, :cond_7

    .line 156
    aget v10, v3, v8

    sget-object v11, Lcom/termux/app/ux/vnc/DesCipher;->bigbyte:[I

    aget v11, v11, v4

    or-int/2addr v10, v11

    aput v10, v3, v8

    .line 157
    :cond_7
    sget-object v10, Lcom/termux/app/ux/vnc/DesCipher;->pc2:[B

    add-int/lit8 v11, v4, 0x18

    aget-byte v10, v10, v11

    aget v10, v2, v10

    if-eqz v10, :cond_8

    .line 158
    aget v10, v3, v9

    sget-object v11, Lcom/termux/app/ux/vnc/DesCipher;->bigbyte:[I

    aget v11, v11, v4

    or-int/2addr v10, v11

    aput v10, v3, v9

    .line 153
    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 129
    :cond_9
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 161
    .end local v8    # "m":I
    .end local v9    # "n":I
    :cond_a
    invoke-direct {p0, v3, p3}, Lcom/termux/app/ux/vnc/DesCipher;->cookey([I[I)V

    .line 162
    return-void
.end method

.method public static spreadIntsToBytes([II[BII)V
    .locals 3
    .param p0, "inInts"    # [I
    .param p1, "inOff"    # I
    .param p2, "outBytes"    # [B
    .param p3, "outOff"    # I
    .param p4, "intLen"    # I

    .line 531
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p4, :cond_0

    .line 533
    mul-int/lit8 v1, v0, 0x4

    add-int/2addr v1, p3

    add-int v2, p1, v0

    aget v2, p0, v2

    ushr-int/lit8 v2, v2, 0x18

    int-to-byte v2, v2

    aput-byte v2, p2, v1

    .line 534
    mul-int/lit8 v1, v0, 0x4

    add-int/2addr v1, p3

    add-int/lit8 v1, v1, 0x1

    add-int v2, p1, v0

    aget v2, p0, v2

    ushr-int/lit8 v2, v2, 0x10

    int-to-byte v2, v2

    aput-byte v2, p2, v1

    .line 535
    mul-int/lit8 v1, v0, 0x4

    add-int/2addr v1, p3

    add-int/lit8 v1, v1, 0x2

    add-int v2, p1, v0

    aget v2, p0, v2

    ushr-int/lit8 v2, v2, 0x8

    int-to-byte v2, v2

    aput-byte v2, p2, v1

    .line 536
    mul-int/lit8 v1, v0, 0x4

    add-int/2addr v1, p3

    add-int/lit8 v1, v1, 0x3

    add-int v2, p1, v0

    aget v2, p0, v2

    int-to-byte v2, v2

    aput-byte v2, p2, v1

    .line 531
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 538
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public static squashBytesToInts([BI[III)V
    .locals 4
    .param p0, "inBytes"    # [B
    .param p1, "inOff"    # I
    .param p2, "outInts"    # [I
    .param p3, "outOff"    # I
    .param p4, "intLen"    # I

    .line 520
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p4, :cond_0

    .line 521
    add-int v1, p3, v0

    mul-int/lit8 v2, v0, 0x4

    add-int/2addr v2, p1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x18

    mul-int/lit8 v3, v0, 0x4

    add-int/2addr v3, p1

    add-int/lit8 v3, v3, 0x1

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    mul-int/lit8 v3, v0, 0x4

    add-int/2addr v3, p1

    add-int/lit8 v3, v3, 0x2

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    mul-int/lit8 v3, v0, 0x4

    add-int/2addr v3, p1

    add-int/lit8 v3, v3, 0x3

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v2, v3

    aput v2, p2, v1

    .line 520
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 526
    .end local v0    # "i":I
    :cond_0
    return-void
.end method


# virtual methods
.method public decrypt([BI[BI)V
    .locals 5
    .param p1, "cipherText"    # [B
    .param p2, "cipherOff"    # I
    .param p3, "clearText"    # [B
    .param p4, "clearOff"    # I

    .line 203
    iget-object v0, p0, Lcom/termux/app/ux/vnc/DesCipher;->tempInts:[I

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {p1, p2, v0, v1, v2}, Lcom/termux/app/ux/vnc/DesCipher;->squashBytesToInts([BI[III)V

    .line 204
    iget-object v0, p0, Lcom/termux/app/ux/vnc/DesCipher;->tempInts:[I

    iget-object v3, p0, Lcom/termux/app/ux/vnc/DesCipher;->tempInts:[I

    iget-object v4, p0, Lcom/termux/app/ux/vnc/DesCipher;->decryptKeys:[I

    invoke-direct {p0, v0, v3, v4}, Lcom/termux/app/ux/vnc/DesCipher;->des([I[I[I)V

    .line 205
    iget-object v0, p0, Lcom/termux/app/ux/vnc/DesCipher;->tempInts:[I

    invoke-static {v0, v1, p3, p4, v2}, Lcom/termux/app/ux/vnc/DesCipher;->spreadIntsToBytes([II[BII)V

    .line 206
    return-void
.end method

.method public decryptText([B[B[B)V
    .locals 6
    .param p1, "cipherText"    # [B
    .param p2, "clearText"    # [B
    .param p3, "key"    # [B

    .line 233
    array-length v0, p1

    const/16 v1, 0x8

    sub-int/2addr v0, v1

    .local v0, "i":I
    :goto_0
    if-lez v0, :cond_1

    .line 235
    invoke-virtual {p0, p1, v0, p2, v0}, Lcom/termux/app/ux/vnc/DesCipher;->decrypt([BI[BI)V

    .line 236
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_1
    if-ge v2, v1, :cond_0

    .line 238
    add-int v3, v0, v2

    aget-byte v4, p2, v3

    add-int v5, v0, v2

    sub-int/2addr v5, v1

    aget-byte v5, p1, v5

    xor-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, p2, v3

    .line 236
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 233
    :cond_0
    add-int/lit8 v0, v0, -0x8

    goto :goto_0

    .line 242
    .end local v2    # "j":I
    :cond_1
    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, p2, v2}, Lcom/termux/app/ux/vnc/DesCipher;->decrypt([BI[BI)V

    .line 243
    const/4 v0, 0x0

    :goto_2
    if-ge v0, v1, :cond_2

    .line 245
    aget-byte v2, p2, v0

    aget-byte v3, p3, v0

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p2, v0

    .line 243
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 247
    :cond_2
    return-void
.end method

.method public encrypt([BI[BI)V
    .locals 5
    .param p1, "clearText"    # [B
    .param p2, "clearOff"    # I
    .param p3, "cipherText"    # [B
    .param p4, "cipherOff"    # I

    .line 195
    iget-object v0, p0, Lcom/termux/app/ux/vnc/DesCipher;->tempInts:[I

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {p1, p2, v0, v1, v2}, Lcom/termux/app/ux/vnc/DesCipher;->squashBytesToInts([BI[III)V

    .line 196
    iget-object v0, p0, Lcom/termux/app/ux/vnc/DesCipher;->tempInts:[I

    iget-object v3, p0, Lcom/termux/app/ux/vnc/DesCipher;->tempInts:[I

    iget-object v4, p0, Lcom/termux/app/ux/vnc/DesCipher;->encryptKeys:[I

    invoke-direct {p0, v0, v3, v4}, Lcom/termux/app/ux/vnc/DesCipher;->des([I[I[I)V

    .line 197
    iget-object v0, p0, Lcom/termux/app/ux/vnc/DesCipher;->tempInts:[I

    invoke-static {v0, v1, p3, p4, v2}, Lcom/termux/app/ux/vnc/DesCipher;->spreadIntsToBytes([II[BII)V

    .line 198
    return-void
.end method

.method public encryptText([B[B[B)V
    .locals 6
    .param p1, "clearText"    # [B
    .param p2, "cipherText"    # [B
    .param p3, "key"    # [B

    .line 213
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    .line 215
    aget-byte v1, p1, v0

    aget-byte v2, p3, v0

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    .line 213
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 217
    :cond_0
    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, p2, v2}, Lcom/termux/app/ux/vnc/DesCipher;->encrypt([BI[BI)V

    .line 218
    const/16 v0, 0x8

    :goto_1
    array-length v2, p1

    if-ge v0, v2, :cond_2

    .line 220
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_2
    if-ge v2, v1, :cond_1

    .line 222
    add-int v3, v0, v2

    aget-byte v4, p1, v3

    add-int v5, v0, v2

    sub-int/2addr v5, v1

    aget-byte v5, p2, v5

    xor-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, p1, v3

    .line 220
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 224
    :cond_1
    invoke-virtual {p0, p1, v0, p2, v0}, Lcom/termux/app/ux/vnc/DesCipher;->encrypt([BI[BI)V

    .line 218
    add-int/lit8 v0, v0, 0x8

    goto :goto_1

    .line 226
    .end local v2    # "j":I
    :cond_2
    return-void
.end method

.method public setKey([B)V
    .locals 2
    .param p1, "key"    # [B

    .line 110
    const/4 v0, 0x1

    iget-object v1, p0, Lcom/termux/app/ux/vnc/DesCipher;->encryptKeys:[I

    invoke-direct {p0, p1, v0, v1}, Lcom/termux/app/ux/vnc/DesCipher;->deskey([BZ[I)V

    .line 111
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/termux/app/ux/vnc/DesCipher;->decryptKeys:[I

    invoke-direct {p0, p1, v0, v1}, Lcom/termux/app/ux/vnc/DesCipher;->deskey([BZ[I)V

    .line 112
    return-void
.end method
