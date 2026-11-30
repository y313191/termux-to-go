.class Lcom/termux/app/ux/vnc/RfbProto;
.super Ljava/lang/Object;
.source "RfbProto.java"


# static fields
.field static final ALT_MASK:I = 0x8

.field static final AuthNone:I = 0x1

.field static final AuthUltra:I = 0x11

.field static final AuthUnixLogin:I = 0x81

.field static final AuthVNC:I = 0x2

.field static final Bell:I = 0x2

.field static final CHAT_CLOSE:I = -0x2

.field static final CHAT_FINISHED:I = -0x3

.field static final CHAT_OPEN:I = -0x1

.field static final CTRL_MASK:I = 0x4

.field static final ClientCutText:I = 0x6

.field static final EncodingCoRRE:I = 0x4

.field static final EncodingCompressLevel0:I = -0x100

.field static final EncodingCopyRect:I = 0x1

.field static final EncodingHextile:I = 0x5

.field static final EncodingLastRect:I = -0xe0

.field static final EncodingNewFBSize:I = -0xdf

.field static final EncodingPointerPos:I = -0xe8

.field static final EncodingQualityLevel0:I = -0x20

.field static final EncodingRRE:I = 0x2

.field static final EncodingRaw:I = 0x0

.field static final EncodingRichCursor:I = -0xef

.field static final EncodingTight:I = 0x7

.field static final EncodingXCursor:I = -0xf0

.field static final EncodingZRLE:I = 0x10

.field static final EncodingZlib:I = 0x6

.field static final FixColourMapEntries:I = 0x1

.field static final FramebufferUpdate:I = 0x0

.field static final FramebufferUpdateRequest:I = 0x3

.field static final HextileAnySubrects:I = 0x8

.field static final HextileBackgroundSpecified:I = 0x2

.field static final HextileForegroundSpecified:I = 0x4

.field static final HextileRaw:I = 0x1

.field static final HextileSubrectsColoured:I = 0x10

.field static final KeyboardEvent:I = 0x4

.field static final META_MASK:I = 0x0

.field static final MaxNormalEncoding:I = 0xff

.field static final NoTunneling:I = 0x0

.field static final PointerEvent:I = 0x5

.field static final SHIFT_MASK:I = 0x2

.field static final SecTypeInvalid:I = 0x0

.field static final SecTypeNone:I = 0x1

.field static final SecTypeTight:I = 0x10

.field static final SecTypeUltra34:I = -0x6

.field static final SecTypeVncAuth:I = 0x2

.field static final ServerCutText:I = 0x3

.field static final SetColourMapEntries:I = 0x1

.field static final SetEncodings:I = 0x2

.field static final SetPixelFormat:I = 0x0

.field static final SigAuthNone:Ljava/lang/String; = "NOAUTH__"

.field static final SigAuthUnixLogin:Ljava/lang/String; = "ULGNAUTH"

.field static final SigAuthVNC:Ljava/lang/String; = "VNCAUTH_"

.field static final SigEncodingCoRRE:Ljava/lang/String; = "CORRE___"

.field static final SigEncodingCompressLevel0:Ljava/lang/String; = "COMPRLVL"

.field static final SigEncodingCopyRect:Ljava/lang/String; = "COPYRECT"

.field static final SigEncodingHextile:Ljava/lang/String; = "HEXTILE_"

.field static final SigEncodingLastRect:Ljava/lang/String; = "LASTRECT"

.field static final SigEncodingNewFBSize:Ljava/lang/String; = "NEWFBSIZ"

.field static final SigEncodingPointerPos:Ljava/lang/String; = "POINTPOS"

.field static final SigEncodingQualityLevel0:Ljava/lang/String; = "JPEGQLVL"

.field static final SigEncodingRRE:Ljava/lang/String; = "RRE_____"

.field static final SigEncodingRaw:Ljava/lang/String; = "RAW_____"

.field static final SigEncodingRichCursor:Ljava/lang/String; = "RCHCURSR"

.field static final SigEncodingTight:Ljava/lang/String; = "TIGHT___"

.field static final SigEncodingXCursor:Ljava/lang/String; = "X11CURSR"

.field static final SigEncodingZRLE:Ljava/lang/String; = "ZRLE____"

.field static final SigEncodingZlib:Ljava/lang/String; = "ZLIB____"

.field static final SigNoTunneling:Ljava/lang/String; = "NOTUNNEL"

.field static final StandardVendor:Ljava/lang/String; = "STDV"

.field static final TAG:Ljava/lang/String; = "RfbProto"

.field static final TextChat:I = 0xb

.field static final TightExplicitFilter:I = 0x4

.field static final TightFill:I = 0x8

.field static final TightFilterCopy:I = 0x0

.field static final TightFilterGradient:I = 0x2

.field static final TightFilterPalette:I = 0x1

.field static final TightJpeg:I = 0x9

.field static final TightMaxSubencoding:I = 0x9

.field static final TightMinToCompress:I = 0xc

.field static final TightVncVendor:Ljava/lang/String; = "TGHT"

.field static final TridiaVncVendor:Ljava/lang/String; = "TRDV"

.field static final VncAuthFailed:I = 0x1

.field static final VncAuthOK:I = 0x0

.field static final VncAuthTooMany:I = 0x2

.field static final versionMsg_3_3:Ljava/lang/String; = "RFB 003.003\n"

.field static final versionMsg_3_7:Ljava/lang/String; = "RFB 003.007\n"

.field static final versionMsg_3_8:Ljava/lang/String; = "RFB 003.008\n"


# instance fields
.field authCaps:Lcom/termux/app/ux/vnc/CapsContainer;

.field bigEndian:Z

.field bitsPerPixel:I

.field blueMax:I

.field blueShift:I

.field brokenKeyPressed:Z

.field clientMajor:I

.field clientMinor:I

.field clientMsgCaps:Lcom/termux/app/ux/vnc/CapsContainer;

.field private closed:Z

.field copyRectSrcX:I

.field copyRectSrcY:I

.field depth:I

.field desktopName:Ljava/lang/String;

.field dh:Lcom/termux/app/ux/vnc/DH;

.field dh_resp:J

.field encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

.field eventBuf:[B

.field eventBufLen:I

.field framebufferHeight:I

.field framebufferUpdateRequest:[B

.field framebufferWidth:I

.field greenMax:I

.field greenShift:I

.field host:Ljava/lang/String;

.field inNormalProtocol:Z

.field is:Ljava/io/DataInputStream;

.field numUpdatesInSession:I

.field oldModifiers:I

.field os:Ljava/io/OutputStream;

.field port:I

.field protocolTightVNC:Z

.field recordFromBeginning:Z

.field redMax:I

.field redShift:I

.field serverMajor:I

.field serverMinor:I

.field serverMsgCaps:Lcom/termux/app/ux/vnc/CapsContainer;

.field sock:Ljava/net/Socket;

.field tightWarningShown:Z

.field timeWaitedIn100us:J

.field timedKbits:J

.field timing:Z

.field trueColour:Z

.field tunnelCaps:Lcom/termux/app/ux/vnc/CapsContainer;

.field updateNRects:I

.field updateRectEncoding:I

.field updateRectH:I

.field updateRectW:I

.field updateRectX:I

.field updateRectY:I

.field wereZlibUpdates:Z

.field writeIntBuffer:[B

.field zlibWarningShown:Z


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 5
    .param p1, "h"    # Ljava/lang/String;
    .param p2, "p"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 182
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->inNormalProtocol:Z

    .line 189
    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->brokenKeyPressed:Z

    .line 193
    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->wereZlibUpdates:Z

    .line 198
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->recordFromBeginning:Z

    .line 639
    const/4 v1, 0x4

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->writeIntBuffer:[B

    .line 932
    const/16 v1, 0xa

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferUpdateRequest:[B

    .line 1063
    const/16 v1, 0x48

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    .line 1142
    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->oldModifiers:I

    .line 237
    iput-object p1, p0, Lcom/termux/app/ux/vnc/RfbProto;->host:Ljava/lang/String;

    .line 238
    iput p2, p0, Lcom/termux/app/ux/vnc/RfbProto;->port:I

    .line 258
    new-instance v1, Ljava/net/Socket;

    iget-object v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->host:Ljava/lang/String;

    iget v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->port:I

    invoke-direct {v1, v2, v3}, Ljava/net/Socket;-><init>(Ljava/lang/String;I)V

    iput-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->sock:Ljava/net/Socket;

    .line 259
    new-instance v1, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/BufferedInputStream;

    iget-object v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->sock:Ljava/net/Socket;

    invoke-virtual {v3}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const/16 v4, 0x4000

    invoke-direct {v2, v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    .line 261
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->sock:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    .line 263
    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->timing:Z

    .line 264
    const-wide/16 v0, 0x5

    iput-wide v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->timeWaitedIn100us:J

    .line 265
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->timedKbits:J

    .line 266
    return-void
.end method

.method private writeKeyEvent(IZ)V
    .locals 4
    .param p1, "keysym"    # I
    .param p2, "down"    # Z

    .line 1127
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    const/4 v2, 0x4

    aput-byte v2, v0, v1

    .line 1128
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    int-to-byte v2, p2

    aput-byte v2, v0, v1

    .line 1129
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    const/4 v2, 0x0

    aput-byte v2, v0, v1

    .line 1130
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    aput-byte v2, v0, v1

    .line 1131
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    shr-int/lit8 v2, p1, 0x18

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 1132
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 1133
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    shr-int/lit8 v2, p1, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 1134
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    and-int/lit16 v2, p1, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 1135
    return-void
.end method


# virtual methods
.method authenticateDH(Ljava/lang/String;Ljava/lang/String;)V
    .locals 10
    .param p1, "us"    # Ljava/lang/String;
    .param p2, "pw"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 503
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->dh:Lcom/termux/app/ux/vnc/DH;

    iget-wide v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->dh_resp:J

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/vnc/DH;->createEncryptionKey(J)J

    move-result-wide v0

    .line 505
    .local v0, "key":J
    new-instance v2, Lcom/termux/app/ux/vnc/DesCipher;

    invoke-static {v0, v1}, Lcom/termux/app/ux/vnc/DH;->longToBytes(J)[B

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/termux/app/ux/vnc/DesCipher;-><init>([B)V

    .line 507
    .local v2, "des":Lcom/termux/app/ux/vnc/DesCipher;
    const/16 v3, 0x100

    new-array v4, v3, [B

    .line 508
    .local v4, "user":[B
    const/16 v5, 0x40

    new-array v6, v5, [B

    .line 510
    .local v6, "passwd":[B
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v7

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v9, 0x0

    invoke-static {v7, v9, v4, v9, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 511
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v7, v3, :cond_0

    .line 513
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    .local v7, "i":I
    :goto_0
    if-ge v7, v3, :cond_0

    .line 515
    aput-byte v9, v4, v7

    .line 513
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 518
    .end local v7    # "i":I
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v7

    invoke-static {v3, v9, v6, v9, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 519
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v3, v5, :cond_1

    .line 521
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    .local v3, "i":I
    :goto_1
    if-ge v3, v5, :cond_1

    .line 523
    aput-byte v9, v6, v3

    .line 521
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 527
    .end local v3    # "i":I
    :cond_1
    invoke-static {v0, v1}, Lcom/termux/app/ux/vnc/DH;->longToBytes(J)[B

    move-result-object v3

    invoke-virtual {v2, v4, v4, v3}, Lcom/termux/app/ux/vnc/DesCipher;->encryptText([B[B[B)V

    .line 528
    invoke-static {v0, v1}, Lcom/termux/app/ux/vnc/DH;->longToBytes(J)[B

    move-result-object v3

    invoke-virtual {v2, v6, v6, v3}, Lcom/termux/app/ux/vnc/DesCipher;->encryptText([B[B[B)V

    .line 530
    iget-object v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v3, v4}, Ljava/io/OutputStream;->write([B)V

    .line 531
    iget-object v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v3, v6}, Ljava/io/OutputStream;->write([B)V

    .line 533
    const-string v3, "VNC authentication"

    invoke-virtual {p0, v3}, Lcom/termux/app/ux/vnc/RfbProto;->readSecurityResult(Ljava/lang/String;)V

    .line 534
    return-void
.end method

.method authenticateNone()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 419
    iget v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->clientMinor:I

    const/16 v1, 0x8

    if-lt v0, v1, :cond_0

    .line 420
    const-string v0, "No authentication"

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/vnc/RfbProto;->readSecurityResult(Ljava/lang/String;)V

    .line 421
    :cond_0
    return-void
.end method

.method authenticateVNC(Ljava/lang/String;)V
    .locals 7
    .param p1, "pw"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 428
    const/16 v0, 0x10

    new-array v0, v0, [B

    .line 429
    .local v0, "challenge":[B
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([B)V

    .line 431
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-le v1, v3, :cond_0

    .line 432
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 435
    :cond_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 436
    .local v1, "firstZero":I
    const/4 v4, -0x1

    if-eq v1, v4, :cond_1

    .line 437
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 439
    :cond_1
    new-array v4, v3, [B

    fill-array-data v4, :array_0

    .line 440
    .local v4, "key":[B
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    invoke-static {v5, v2, v4, v2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 442
    new-instance v5, Lcom/termux/app/ux/vnc/DesCipher;

    invoke-direct {v5, v4}, Lcom/termux/app/ux/vnc/DesCipher;-><init>([B)V

    .line 444
    .local v5, "des":Lcom/termux/app/ux/vnc/DesCipher;
    invoke-virtual {v5, v0, v2, v0, v2}, Lcom/termux/app/ux/vnc/DesCipher;->encrypt([BI[BI)V

    .line 445
    invoke-virtual {v5, v0, v3, v0, v3}, Lcom/termux/app/ux/vnc/DesCipher;->encrypt([BI[BI)V

    .line 447
    iget-object v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V

    .line 449
    const-string v2, "VNC authentication"

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/vnc/RfbProto;->readSecurityResult(Ljava/lang/String;)V

    .line 450
    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method declared-synchronized close()V
    .locals 2

    monitor-enter p0

    .line 271
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->sock:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    .line 272
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->closed:Z

    .line 274
    const-string v0, "RfbProto"

    const-string v1, "RFB socket closed"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 283
    goto :goto_0

    .line 270
    .end local p0    # "this":Lcom/termux/app/ux/vnc/RfbProto;
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 281
    :catch_0
    move-exception v0

    .line 282
    .local v0, "e":Ljava/lang/Exception;
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 284
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    monitor-exit p0

    return-void

    .line 270
    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method declared-synchronized closed()Z
    .locals 1

    monitor-enter p0

    .line 287
    :try_start_0
    iget-boolean v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 287
    .end local p0    # "this":Lcom/termux/app/ux/vnc/RfbProto;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method initCapabilities()V
    .locals 6

    .line 540
    new-instance v0, Lcom/termux/app/ux/vnc/CapsContainer;

    invoke-direct {v0}, Lcom/termux/app/ux/vnc/CapsContainer;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->tunnelCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    .line 541
    new-instance v0, Lcom/termux/app/ux/vnc/CapsContainer;

    invoke-direct {v0}, Lcom/termux/app/ux/vnc/CapsContainer;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->authCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    .line 542
    new-instance v0, Lcom/termux/app/ux/vnc/CapsContainer;

    invoke-direct {v0}, Lcom/termux/app/ux/vnc/CapsContainer;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->serverMsgCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    .line 543
    new-instance v0, Lcom/termux/app/ux/vnc/CapsContainer;

    invoke-direct {v0}, Lcom/termux/app/ux/vnc/CapsContainer;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->clientMsgCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    .line 544
    new-instance v0, Lcom/termux/app/ux/vnc/CapsContainer;

    invoke-direct {v0}, Lcom/termux/app/ux/vnc/CapsContainer;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    .line 547
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->authCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    const-string v1, "NOAUTH__"

    const-string v2, "No authentication"

    const/4 v3, 0x1

    const-string v4, "STDV"

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->authCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    const-string v1, "VNCAUTH_"

    const-string v2, "Standard VNC password authentication"

    const/4 v5, 0x2

    invoke-virtual {v0, v5, v4, v1, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 553
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    const-string v1, "COPYRECT"

    const-string v2, "Standard CopyRect encoding"

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 555
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    const-string v1, "RRE_____"

    const-string v2, "Standard RRE encoding"

    invoke-virtual {v0, v5, v4, v1, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 557
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    const-string v1, "CORRE___"

    const-string v2, "Standard CoRRE encoding"

    const/4 v3, 0x4

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 559
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    const-string v1, "HEXTILE_"

    const-string v2, "Standard Hextile encoding"

    const/4 v3, 0x5

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 561
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    const-string v1, "ZRLE____"

    const-string v2, "Standard ZRLE encoding"

    const/16 v3, 0x10

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 563
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    const-string v1, "ZLIB____"

    const-string v2, "Zlib encoding"

    const/4 v3, 0x6

    const-string v4, "TRDV"

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 565
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    const-string v1, "TIGHT___"

    const-string v2, "Tight encoding"

    const/4 v3, 0x7

    const-string v4, "TGHT"

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 569
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    const-string v1, "COMPRLVL"

    const-string v2, "Compression level"

    const/16 v3, -0x100

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 571
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    const-string v1, "JPEGQLVL"

    const-string v2, "JPEG quality level"

    const/16 v3, -0x20

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 573
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    const-string v1, "X11CURSR"

    const-string v2, "X-style cursor shape update"

    const/16 v3, -0xf0

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 575
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    const-string v1, "RCHCURSR"

    const-string v2, "Rich-color cursor shape update"

    const/16 v3, -0xef

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 577
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    const-string v1, "POINTPOS"

    const-string v2, "Pointer position update"

    const/16 v3, -0xe8

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 579
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    const-string v1, "LASTRECT"

    const-string v2, "LastRect protocol extension"

    const/16 v3, -0xe0

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 581
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    const-string v1, "NEWFBSIZ"

    const-string v2, "Framebuffer size change"

    const/16 v3, -0xdf

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 583
    return-void
.end method

.method public kbitsPerSecond()J
    .locals 4

    .line 1183
    iget-wide v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->timedKbits:J

    const-wide/16 v2, 0x2710

    mul-long v0, v0, v2

    iget-wide v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->timeWaitedIn100us:J

    div-long/2addr v0, v2

    return-wide v0
.end method

.method negotiateAuthenticationTight()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 604
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    .line 605
    .local v0, "nAuthTypes":I
    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 606
    return v1

    .line 608
    :cond_0
    iget-object v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->authCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    invoke-virtual {p0, v2, v0}, Lcom/termux/app/ux/vnc/RfbProto;->readCapabilityList(Lcom/termux/app/ux/vnc/CapsContainer;I)V

    .line 609
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->authCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    invoke-virtual {v3}, Lcom/termux/app/ux/vnc/CapsContainer;->numEnabled()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 610
    iget-object v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->authCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    invoke-virtual {v3, v2}, Lcom/termux/app/ux/vnc/CapsContainer;->getByOrder(I)I

    move-result v3

    .line 611
    .local v3, "authType":I
    if-eq v3, v1, :cond_2

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1

    goto :goto_1

    .line 609
    .end local v3    # "authType":I
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 612
    .restart local v3    # "authType":I
    :cond_2
    :goto_1
    invoke-virtual {p0, v3}, Lcom/termux/app/ux/vnc/RfbProto;->writeInt(I)V

    .line 613
    return v3

    .line 616
    .end local v2    # "i":I
    .end local v3    # "authType":I
    :cond_3
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "No suitable authentication scheme found"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method negotiateSecurity(I)I
    .locals 2
    .param p1, "bitPref"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 345
    iget v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->clientMinor:I

    const/4 v1, 0x7

    if-lt v0, v1, :cond_0

    .line 346
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/vnc/RfbProto;->selectSecurityType(I)I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/vnc/RfbProto;->readSecurityType(I)I

    move-result v0

    .line 345
    :goto_0
    return v0
.end method

.method prepareDH()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 491
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v0

    .line 492
    .local v0, "gen":J
    iget-object v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v2

    .line 493
    .local v2, "mod":J
    iget-object v4, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/termux/app/ux/vnc/RfbProto;->dh_resp:J

    .line 495
    new-instance v4, Lcom/termux/app/ux/vnc/DH;

    invoke-direct {v4, v0, v1, v2, v3}, Lcom/termux/app/ux/vnc/DH;-><init>(JJ)V

    iput-object v4, p0, Lcom/termux/app/ux/vnc/RfbProto;->dh:Lcom/termux/app/ux/vnc/DH;

    .line 496
    iget-object v4, p0, Lcom/termux/app/ux/vnc/RfbProto;->dh:Lcom/termux/app/ux/vnc/DH;

    invoke-virtual {v4}, Lcom/termux/app/ux/vnc/DH;->createInterKey()J

    move-result-wide v4

    .line 498
    .local v4, "pub":J
    iget-object v6, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-static {v4, v5}, Lcom/termux/app/ux/vnc/DH;->longToBytes(J)[B

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/OutputStream;->write([B)V

    .line 499
    return-void
.end method

.method readCapabilityList(Lcom/termux/app/ux/vnc/CapsContainer;I)V
    .locals 5
    .param p1, "caps"    # Lcom/termux/app/ux/vnc/CapsContainer;
    .param p2, "count"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 625
    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 626
    .local v0, "vendor":[B
    const/16 v1, 0x8

    new-array v1, v1, [B

    .line 627
    .local v1, "name":[B
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_0

    .line 628
    iget-object v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 629
    .local v3, "code":I
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([B)V

    .line 630
    invoke-virtual {p0, v1}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([B)V

    .line 631
    new-instance v4, Lcom/termux/app/ux/vnc/CapabilityInfo;

    invoke-direct {v4, v3, v0, v1}, Lcom/termux/app/ux/vnc/CapabilityInfo;-><init>(I[B[B)V

    invoke-virtual {p1, v4}, Lcom/termux/app/ux/vnc/CapsContainer;->enable(Lcom/termux/app/ux/vnc/CapabilityInfo;)Z

    .line 627
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 633
    .end local v2    # "i":I
    .end local v3    # "code":I
    :cond_0
    return-void
.end method

.method readCompactLen()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 905
    const/4 v0, 0x3

    new-array v0, v0, [I

    .line 906
    .local v0, "portion":[I
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 907
    const/4 v1, 0x1

    .line 908
    .local v1, "byteCount":I
    aget v3, v0, v2

    and-int/lit8 v3, v3, 0x7f

    .line 909
    .local v3, "len":I
    aget v2, v0, v2

    and-int/lit16 v2, v2, 0x80

    if-eqz v2, :cond_0

    .line 910
    iget-object v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v2

    const/4 v4, 0x1

    aput v2, v0, v4

    .line 911
    add-int/lit8 v1, v1, 0x1

    .line 912
    aget v2, v0, v4

    and-int/lit8 v2, v2, 0x7f

    shl-int/lit8 v2, v2, 0x7

    or-int/2addr v3, v2

    .line 913
    aget v2, v0, v4

    and-int/lit16 v2, v2, 0x80

    if-eqz v2, :cond_0

    .line 914
    iget-object v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v2

    const/4 v4, 0x2

    aput v2, v0, v4

    .line 915
    add-int/lit8 v1, v1, 0x1

    .line 916
    aget v2, v0, v4

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0xe

    or-int/2addr v3, v2

    .line 924
    :cond_0
    return v3
.end method

.method readConnFailedReason()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 481
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    .line 482
    .local v0, "reasonLen":I
    new-array v1, v0, [B

    .line 483
    .local v1, "reason":[B
    invoke-virtual {p0, v1}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([B)V

    .line 484
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([B)V

    .line 485
    .local v2, "reasonString":Ljava/lang/String;
    const-string v3, "RfbProto"

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    new-instance v3, Ljava/lang/Exception;

    invoke-direct {v3, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method readCopyRect()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 870
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->copyRectSrcX:I

    .line 871
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->copyRectSrcY:I

    .line 880
    return-void
.end method

.method readFramebufferUpdate()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 793
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    .line 794
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateNRects:I

    .line 805
    iget v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->numUpdatesInSession:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->numUpdatesInSession:I

    .line 806
    return-void
.end method

.method readFramebufferUpdateRectHdr()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 813
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectX:I

    .line 814
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectY:I

    .line 815
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectW:I

    .line 816
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectH:I

    .line 817
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectEncoding:I

    .line 819
    iget v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectEncoding:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectEncoding:I

    const/16 v1, 0x10

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectEncoding:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_1

    .line 822
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->wereZlibUpdates:Z

    .line 854
    :cond_1
    iget v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectEncoding:I

    const/16 v1, -0xe8

    if-eq v0, v1, :cond_3

    iget v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectEncoding:I

    if-ltz v0, :cond_2

    iget v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectEncoding:I

    const/16 v1, 0xff

    if-le v0, v1, :cond_3

    .line 855
    :cond_2
    return-void

    .line 857
    :cond_3
    iget v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectX:I

    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectW:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferWidth:I

    if-gt v0, v1, :cond_4

    iget v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectY:I

    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectH:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferHeight:I

    if-gt v0, v1, :cond_4

    .line 863
    return-void

    .line 859
    :cond_4
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Framebuffer update rectangle too large: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectW:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectH:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " at ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectX:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->updateRectY:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public readFully([B)V
    .locals 2
    .param p1, "b"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1191
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([BII)V

    .line 1192
    return-void
.end method

.method public readFully([BII)V
    .locals 11
    .param p1, "b"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1195
    const-wide/16 v0, 0x0

    .line 1196
    .local v0, "before":J
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->timing:Z

    .line 1198
    iget-boolean v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->timing:Z

    if-eqz v2, :cond_0

    .line 1199
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1201
    :cond_0
    iget-object v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v2, p1, p2, p3}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 1203
    iget-boolean v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->timing:Z

    if-eqz v2, :cond_3

    .line 1204
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1205
    .local v2, "after":J
    sub-long v4, v2, v0

    const-wide/16 v6, 0xa

    mul-long v4, v4, v6

    .line 1206
    .local v4, "newTimeWaited":J
    mul-int/lit8 v6, p3, 0x8

    div-int/lit16 v6, v6, 0x3e8

    .line 1210
    .local v6, "newKbits":I
    mul-int/lit16 v7, v6, 0x3e8

    int-to-long v7, v7

    cmp-long v9, v4, v7

    if-lez v9, :cond_1

    mul-int/lit16 v7, v6, 0x3e8

    int-to-long v4, v7

    .line 1211
    :cond_1
    div-int/lit8 v7, v6, 0x4

    int-to-long v7, v7

    cmp-long v9, v4, v7

    if-gez v9, :cond_2

    div-int/lit8 v7, v6, 0x4

    int-to-long v4, v7

    .line 1213
    :cond_2
    iget-wide v7, p0, Lcom/termux/app/ux/vnc/RfbProto;->timeWaitedIn100us:J

    add-long/2addr v7, v4

    iput-wide v7, p0, Lcom/termux/app/ux/vnc/RfbProto;->timeWaitedIn100us:J

    .line 1214
    iget-wide v7, p0, Lcom/termux/app/ux/vnc/RfbProto;->timedKbits:J

    int-to-long v9, v6

    add-long/2addr v7, v9

    iput-wide v7, p0, Lcom/termux/app/ux/vnc/RfbProto;->timedKbits:J

    .line 1216
    .end local v2    # "after":J
    .end local v4    # "newTimeWaited":J
    .end local v6    # "newKbits":I
    :cond_3
    return-void
.end method

.method readSecurityResult(Ljava/lang/String;)V
    .locals 4
    .param p1, "authType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 458
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    .line 460
    .local v0, "securityResult":I
    packed-switch v0, :pswitch_data_0

    .line 471
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": unknown result "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 469
    :pswitch_0
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": failed, too many tries"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 465
    :pswitch_1
    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->clientMinor:I

    const/16 v2, 0x8

    if-lt v1, v2, :cond_0

    .line 466
    invoke-virtual {p0}, Lcom/termux/app/ux/vnc/RfbProto;->readConnFailedReason()V

    .line 467
    :cond_0
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": failed"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 462
    :pswitch_2
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": success"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 463
    nop

    .line 473
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method readSecurityType(I)I
    .locals 4
    .param p1, "bitPref"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 354
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    .line 356
    .local v0, "secType":I
    sparse-switch v0, :sswitch_data_0

    .line 368
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown security type from RFB server: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 362
    :sswitch_0
    return v0

    .line 358
    :sswitch_1
    invoke-virtual {p0}, Lcom/termux/app/ux/vnc/RfbProto;->readConnFailedReason()V

    .line 359
    const/4 v1, 0x0

    return v1

    .line 364
    :sswitch_2
    and-int/lit8 v1, p1, 0x1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 365
    return v0

    .line 366
    :cond_0
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Username required."

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :sswitch_data_0
    .sparse-switch
        -0x6 -> :sswitch_2
        0x0 -> :sswitch_1
        0x1 -> :sswitch_0
        0x2 -> :sswitch_0
    .end sparse-switch
.end method

.method readServerCutText()Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 888
    const/4 v0, 0x3

    new-array v0, v0, [B

    .line 889
    .local v0, "pad":[B
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([B)V

    .line 890
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    .line 891
    .local v1, "len":I
    new-array v2, v1, [B

    .line 892
    .local v2, "text":[B
    invoke-virtual {p0, v2}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([B)V

    .line 893
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v2}, Ljava/lang/String;-><init>([B)V

    return-object v3
.end method

.method readServerInit()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 675
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferWidth:I

    .line 676
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferHeight:I

    .line 677
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->bitsPerPixel:I

    .line 678
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->depth:I

    .line 679
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->bigEndian:Z

    .line 680
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    iput-boolean v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->trueColour:Z

    .line 681
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->redMax:I

    .line 682
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->greenMax:I

    .line 683
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->blueMax:I

    .line 684
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->redShift:I

    .line 685
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->greenShift:I

    .line 686
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->blueShift:I

    .line 687
    const/4 v0, 0x3

    new-array v0, v0, [B

    .line 688
    .local v0, "pad":[B
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([B)V

    .line 689
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    .line 690
    .local v1, "nameLength":I
    new-array v3, v1, [B

    .line 691
    .local v3, "name":[B
    invoke-virtual {p0, v3}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([B)V

    .line 692
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v3}, Ljava/lang/String;-><init>([B)V

    iput-object v4, p0, Lcom/termux/app/ux/vnc/RfbProto;->desktopName:Ljava/lang/String;

    .line 695
    iget-boolean v4, p0, Lcom/termux/app/ux/vnc/RfbProto;->protocolTightVNC:Z

    if-eqz v4, :cond_2

    .line 696
    iget-object v4, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v4

    .line 697
    .local v4, "nServerMessageTypes":I
    iget-object v5, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v5}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v5

    .line 698
    .local v5, "nClientMessageTypes":I
    iget-object v6, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v6}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v6

    .line 699
    .local v6, "nEncodingTypes":I
    iget-object v7, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v7}, Ljava/io/DataInputStream;->readUnsignedShort()I

    .line 700
    iget-object v7, p0, Lcom/termux/app/ux/vnc/RfbProto;->serverMsgCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    invoke-virtual {p0, v7, v4}, Lcom/termux/app/ux/vnc/RfbProto;->readCapabilityList(Lcom/termux/app/ux/vnc/CapsContainer;I)V

    .line 701
    iget-object v7, p0, Lcom/termux/app/ux/vnc/RfbProto;->clientMsgCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    invoke-virtual {p0, v7, v5}, Lcom/termux/app/ux/vnc/RfbProto;->readCapabilityList(Lcom/termux/app/ux/vnc/CapsContainer;I)V

    .line 702
    iget-object v7, p0, Lcom/termux/app/ux/vnc/RfbProto;->encodingCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    invoke-virtual {p0, v7, v6}, Lcom/termux/app/ux/vnc/RfbProto;->readCapabilityList(Lcom/termux/app/ux/vnc/CapsContainer;I)V

    .line 705
    .end local v4    # "nServerMessageTypes":I
    .end local v5    # "nClientMessageTypes":I
    .end local v6    # "nEncodingTypes":I
    :cond_2
    iput-boolean v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->inNormalProtocol:Z

    .line 706
    return-void
.end method

.method readServerMessageType()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 769
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    .line 782
    .local v0, "msgType":I
    return v0
.end method

.method readTextChatMsg()Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1243
    const/4 v0, 0x3

    new-array v0, v0, [B

    .line 1244
    .local v0, "pad":[B
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([B)V

    .line 1245
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    .line 1246
    .local v1, "len":I
    const/4 v2, -0x1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    .line 1250
    invoke-virtual {p0}, Lcom/termux/app/ux/vnc/RfbProto;->writeOpenChat()V

    .line 1251
    return-object v3

    .line 1252
    :cond_0
    const/4 v2, -0x2

    if-ne v1, v2, :cond_1

    .line 1255
    return-object v3

    .line 1256
    :cond_1
    const/4 v2, -0x3

    if-ne v1, v2, :cond_2

    .line 1259
    return-object v3

    .line 1262
    :cond_2
    if-lez v1, :cond_3

    .line 1263
    new-array v2, v1, [B

    .line 1264
    .local v2, "msg":[B
    invoke-virtual {p0, v2}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([B)V

    .line 1265
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v2}, Ljava/lang/String;-><init>([B)V

    return-object v3

    .line 1268
    .end local v2    # "msg":[B
    :cond_3
    return-object v3
.end method

.method readVersionMsg()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 296
    const/16 v0, 0xc

    new-array v0, v0, [B

    .line 298
    .local v0, "b":[B
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([B)V

    .line 300
    const/4 v1, 0x0

    aget-byte v1, v0, v1

    const/16 v2, 0x52

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    aget-byte v1, v0, v1

    const/16 v2, 0x46

    if-ne v1, v2, :cond_1

    const/4 v1, 0x2

    aget-byte v1, v0, v1

    const/16 v2, 0x42

    if-ne v1, v2, :cond_1

    const/4 v1, 0x3

    aget-byte v2, v0, v1

    const/16 v3, 0x20

    if-ne v2, v3, :cond_1

    const/4 v2, 0x4

    aget-byte v3, v0, v2

    const/16 v4, 0x30

    if-lt v3, v4, :cond_1

    aget-byte v3, v0, v2

    const/16 v5, 0x39

    if-gt v3, v5, :cond_1

    const/4 v3, 0x5

    aget-byte v6, v0, v3

    if-lt v6, v4, :cond_1

    aget-byte v6, v0, v3

    if-gt v6, v5, :cond_1

    const/4 v6, 0x6

    aget-byte v7, v0, v6

    if-lt v7, v4, :cond_1

    aget-byte v7, v0, v6

    if-gt v7, v5, :cond_1

    const/4 v7, 0x7

    aget-byte v7, v0, v7

    const/16 v8, 0x2e

    if-ne v7, v8, :cond_1

    const/16 v7, 0x8

    aget-byte v8, v0, v7

    if-lt v8, v4, :cond_1

    aget-byte v8, v0, v7

    if-gt v8, v5, :cond_1

    const/16 v8, 0x9

    aget-byte v9, v0, v8

    if-lt v9, v4, :cond_1

    aget-byte v9, v0, v8

    if-gt v9, v5, :cond_1

    const/16 v9, 0xa

    aget-byte v10, v0, v9

    if-lt v10, v4, :cond_1

    aget-byte v10, v0, v9

    if-gt v10, v5, :cond_1

    const/16 v5, 0xb

    aget-byte v5, v0, v5

    if-ne v5, v9, :cond_1

    .line 311
    aget-byte v2, v0, v2

    sub-int/2addr v2, v4

    mul-int/lit8 v2, v2, 0x64

    aget-byte v3, v0, v3

    sub-int/2addr v3, v4

    mul-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    aget-byte v3, v0, v6

    sub-int/2addr v3, v4

    add-int/2addr v2, v3

    iput v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->serverMajor:I

    .line 312
    aget-byte v2, v0, v7

    sub-int/2addr v2, v4

    mul-int/lit8 v2, v2, 0x64

    aget-byte v3, v0, v8

    sub-int/2addr v3, v4

    mul-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    aget-byte v3, v0, v9

    sub-int/2addr v3, v4

    add-int/2addr v2, v3

    iput v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->serverMinor:I

    .line 314
    iget v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->serverMajor:I

    if-lt v2, v1, :cond_0

    .line 317
    return-void

    .line 315
    :cond_0
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "RFB server does not support protocol version 3"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 306
    :cond_1
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    const-string v2, "RfbProto"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Host "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->host:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " port "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->port:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is not an RFB server"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method selectSecurityType(I)I
    .locals 7
    .param p1, "bitPref"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 377
    const/4 v0, 0x0

    .line 380
    .local v0, "secType":I
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v1

    .line 381
    .local v1, "nSecTypes":I
    if-nez v1, :cond_0

    .line 382
    invoke-virtual {p0}, Lcom/termux/app/ux/vnc/RfbProto;->readConnFailedReason()V

    .line 383
    const/4 v2, 0x0

    return v2

    .line 385
    :cond_0
    new-array v2, v1, [B

    .line 386
    .local v2, "secTypes":[B
    invoke-virtual {p0, v2}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([B)V

    .line 389
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    const/4 v4, 0x1

    if-ge v3, v1, :cond_2

    .line 390
    aget-byte v5, v2, v3

    const/16 v6, 0x10

    if-ne v5, v6, :cond_1

    .line 391
    iput-boolean v4, p0, Lcom/termux/app/ux/vnc/RfbProto;->protocolTightVNC:Z

    .line 392
    iget-object v4, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v4, v6}, Ljava/io/OutputStream;->write(I)V

    .line 393
    return v6

    .line 389
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 398
    .end local v3    # "i":I
    :cond_2
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_1
    if-ge v3, v1, :cond_5

    .line 399
    aget-byte v5, v2, v3

    if-eq v5, v4, :cond_4

    aget-byte v5, v2, v3

    const/4 v6, 0x2

    if-ne v5, v6, :cond_3

    goto :goto_2

    .line 398
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 400
    :cond_4
    :goto_2
    aget-byte v0, v2, v3

    .line 401
    nop

    .line 405
    .end local v3    # "i":I
    :cond_5
    if-eqz v0, :cond_6

    .line 408
    iget-object v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v3, v0}, Ljava/io/OutputStream;->write(I)V

    .line 411
    return v0

    .line 406
    :cond_6
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "Server did not offer supported security type"

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method setFramebufferSize(II)V
    .locals 0
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 759
    iput p1, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferWidth:I

    .line 760
    iput p2, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferHeight:I

    .line 761
    return-void
.end method

.method setupTunneling()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 590
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    .line 591
    .local v0, "nTunnelTypes":I
    if-eqz v0, :cond_0

    .line 592
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->tunnelCaps:Lcom/termux/app/ux/vnc/CapsContainer;

    invoke-virtual {p0, v1, v0}, Lcom/termux/app/ux/vnc/RfbProto;->readCapabilityList(Lcom/termux/app/ux/vnc/CapsContainer;I)V

    .line 595
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/vnc/RfbProto;->writeInt(I)V

    .line 597
    :cond_0
    return-void
.end method

.method public startTiming()V
    .locals 6

    .line 1166
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->timing:Z

    .line 1170
    iget-wide v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->timeWaitedIn100us:J

    const-wide/16 v2, 0x2710

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 1171
    iget-wide v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->timedKbits:J

    mul-long v0, v0, v2

    iget-wide v4, p0, Lcom/termux/app/ux/vnc/RfbProto;->timeWaitedIn100us:J

    div-long/2addr v0, v4

    iput-wide v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->timedKbits:J

    .line 1172
    iput-wide v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->timeWaitedIn100us:J

    .line 1174
    :cond_0
    return-void
.end method

.method public stopTiming()V
    .locals 7

    .line 1177
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->timing:Z

    .line 1178
    iget-wide v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->timeWaitedIn100us:J

    iget-wide v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->timedKbits:J

    const-wide/16 v4, 0x2

    div-long/2addr v2, v4

    cmp-long v6, v0, v2

    if-gez v6, :cond_0

    .line 1179
    iget-wide v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->timedKbits:J

    div-long/2addr v0, v4

    iput-wide v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->timeWaitedIn100us:J

    .line 1180
    :cond_0
    return-void
.end method

.method public timeWaited()J
    .locals 2

    .line 1187
    iget-wide v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->timeWaitedIn100us:J

    return-wide v0
.end method

.method public declared-synchronized writeChatMessage(Ljava/lang/String;)V
    .locals 5
    .param p1, "msg"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 1272
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 1273
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 1274
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 1275
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 1276
    const-string v0, "8859_1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 1277
    .local v0, "bytes":[B
    move-object v2, v0

    .line 1278
    .local v2, "outgoing":[B
    array-length v3, v0

    const/16 v4, 0x1000

    if-le v3, v4, :cond_0

    .line 1279
    new-array v3, v4, [B

    move-object v2, v3

    .line 1280
    invoke-static {v0, v1, v2, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1282
    .end local p0    # "this":Lcom/termux/app/ux/vnc/RfbProto;
    :cond_0
    array-length v1, v2

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/vnc/RfbProto;->writeInt(I)V

    .line 1283
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1284
    monitor-exit p0

    return-void

    .line 1271
    .end local v0    # "bytes":[B
    .end local v2    # "outgoing":[B
    .end local p1    # "msg":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method declared-synchronized writeClientCutText(Ljava/lang/String;)V
    .locals 6
    .param p1, "text"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 1041
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8

    add-int/2addr v0, v1

    new-array v0, v0, [B

    .line 1043
    .local v0, "b":[B
    const/4 v2, 0x6

    const/4 v3, 0x0

    aput-byte v2, v0, v3

    .line 1044
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    shr-int/lit8 v4, v4, 0x18

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    const/4 v5, 0x4

    aput-byte v4, v0, v5

    .line 1045
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    shr-int/lit8 v4, v4, 0x10

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    const/4 v5, 0x5

    aput-byte v4, v0, v5

    .line 1046
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    shr-int/2addr v4, v1

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v0, v2

    .line 1047
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    const/4 v4, 0x7

    aput-byte v2, v0, v4

    .line 1049
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-static {v2, v3, v0, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1051
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1052
    monitor-exit p0

    return-void

    .line 1040
    .end local v0    # "b":[B
    .end local p0    # "this":Lcom/termux/app/ux/vnc/RfbProto;
    .end local p1    # "text":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method writeClientInit()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 660
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 661
    return-void
.end method

.method declared-synchronized writeCloseChat()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 1227
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 1228
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 1229
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 1230
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 1231
    const/4 v0, -0x2

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/vnc/RfbProto;->writeInt(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1232
    monitor-exit p0

    return-void

    .line 1226
    .end local p0    # "this":Lcom/termux/app/ux/vnc/RfbProto;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method declared-synchronized writeFinishedChat()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 1235
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 1236
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 1237
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 1238
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 1239
    const/4 v0, -0x3

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/vnc/RfbProto;->writeInt(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1240
    monitor-exit p0

    return-void

    .line 1234
    .end local p0    # "this":Lcom/termux/app/ux/vnc/RfbProto;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method declared-synchronized writeFixColourMapEntries(II[I[I[I)V
    .locals 9
    .param p1, "firstColour"    # I
    .param p2, "nColours"    # I
    .param p3, "red"    # [I
    .param p4, "green"    # [I
    .param p5, "blue"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 993
    mul-int/lit8 v0, p2, 0x6

    add-int/lit8 v0, v0, 0x6

    :try_start_0
    new-array v0, v0, [B

    .line 995
    .local v0, "b":[B
    const/4 v1, 0x0

    const/4 v2, 0x1

    aput-byte v2, v0, v1

    .line 996
    shr-int/lit8 v1, p1, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v3, 0x2

    aput-byte v1, v0, v3

    .line 997
    and-int/lit16 v1, p1, 0xff

    int-to-byte v1, v1

    const/4 v4, 0x3

    aput-byte v1, v0, v4

    .line 998
    shr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v5, 0x4

    aput-byte v1, v0, v5

    .line 999
    and-int/lit16 v1, p2, 0xff

    int-to-byte v1, v1

    const/4 v6, 0x5

    aput-byte v1, v0, v6

    .line 1001
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, p2, :cond_0

    .line 1002
    mul-int/lit8 v7, v1, 0x6

    add-int/lit8 v7, v7, 0x6

    aget v8, p3, v1

    shr-int/lit8 v8, v8, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    aput-byte v8, v0, v7

    .line 1003
    mul-int/lit8 v7, v1, 0x6

    add-int/lit8 v7, v7, 0x6

    add-int/2addr v7, v2

    aget v8, p3, v1

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    aput-byte v8, v0, v7

    .line 1004
    mul-int/lit8 v7, v1, 0x6

    add-int/lit8 v7, v7, 0x6

    add-int/2addr v7, v3

    aget v8, p4, v1

    shr-int/lit8 v8, v8, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    aput-byte v8, v0, v7

    .line 1005
    mul-int/lit8 v7, v1, 0x6

    add-int/lit8 v7, v7, 0x6

    add-int/2addr v7, v4

    aget v8, p4, v1

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    aput-byte v8, v0, v7

    .line 1006
    mul-int/lit8 v7, v1, 0x6

    add-int/lit8 v7, v7, 0x6

    add-int/2addr v7, v5

    aget v8, p5, v1

    shr-int/lit8 v8, v8, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    aput-byte v8, v0, v7

    .line 1007
    mul-int/lit8 v7, v1, 0x6

    add-int/lit8 v7, v7, 0x6

    add-int/2addr v7, v6

    aget v8, p5, v1

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    aput-byte v8, v0, v7

    .line 1001
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1010
    .end local v1    # "i":I
    .end local p0    # "this":Lcom/termux/app/ux/vnc/RfbProto;
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1011
    monitor-exit p0

    return-void

    .line 992
    .end local v0    # "b":[B
    .end local p1    # "firstColour":I
    .end local p2    # "nColours":I
    .end local p3    # "red":[I
    .end local p4    # "green":[I
    .end local p5    # "blue":[I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method declared-synchronized writeFramebufferUpdateRequest(IIIIZ)V
    .locals 4
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "w"    # I
    .param p4, "h"    # I
    .param p5, "incremental"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 937
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferUpdateRequest:[B

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    .line 938
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferUpdateRequest:[B

    const/4 v3, 0x1

    if-eqz p5, :cond_0

    const/4 v2, 0x1

    :cond_0
    int-to-byte v2, v2

    aput-byte v2, v0, v3

    .line 939
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferUpdateRequest:[B

    shr-int/lit8 v2, p1, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    const/4 v3, 0x2

    aput-byte v2, v0, v3

    .line 940
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferUpdateRequest:[B

    and-int/lit16 v2, p1, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 941
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferUpdateRequest:[B

    shr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x4

    aput-byte v1, v0, v2

    .line 942
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferUpdateRequest:[B

    and-int/lit16 v1, p2, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x5

    aput-byte v1, v0, v2

    .line 943
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferUpdateRequest:[B

    shr-int/lit8 v1, p3, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x6

    aput-byte v1, v0, v2

    .line 944
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferUpdateRequest:[B

    and-int/lit16 v1, p3, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x7

    aput-byte v1, v0, v2

    .line 945
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferUpdateRequest:[B

    shr-int/lit8 v1, p4, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0x8

    aput-byte v1, v0, v2

    .line 946
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferUpdateRequest:[B

    and-int/lit16 v1, p4, 0xff

    int-to-byte v1, v1

    const/16 v2, 0x9

    aput-byte v1, v0, v2

    .line 948
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->framebufferUpdateRequest:[B

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 949
    monitor-exit p0

    return-void

    .line 936
    .end local p0    # "this":Lcom/termux/app/ux/vnc/RfbProto;
    .end local p1    # "x":I
    .end local p2    # "y":I
    .end local p3    # "w":I
    .end local p4    # "h":I
    .end local p5    # "incremental":Z
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method writeInt(I)V
    .locals 3
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 641
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->writeIntBuffer:[B

    shr-int/lit8 v1, p1, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    .line 642
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->writeIntBuffer:[B

    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    .line 643
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->writeIntBuffer:[B

    shr-int/lit8 v1, p1, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x2

    aput-byte v1, v0, v2

    .line 644
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->writeIntBuffer:[B

    and-int/lit16 v1, p1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x3

    aput-byte v1, v0, v2

    .line 645
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->writeIntBuffer:[B

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 646
    return-void
.end method

.method declared-synchronized writeKeyEvent(IIZ)V
    .locals 4
    .param p1, "keySym"    # I
    .param p2, "metaState"    # I
    .param p3, "down"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 1106
    const/4 v0, 0x0

    :try_start_0
    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    .line 1107
    if-eqz p3, :cond_0

    .line 1108
    invoke-virtual {p0, p2}, Lcom/termux/app/ux/vnc/RfbProto;->writeModifierKeyEvents(I)V

    .line 1109
    .end local p0    # "this":Lcom/termux/app/ux/vnc/RfbProto;
    :cond_0
    if-eqz p1, :cond_1

    .line 1110
    invoke-direct {p0, p1, p3}, Lcom/termux/app/ux/vnc/RfbProto;->writeKeyEvent(IZ)V

    .line 1113
    :cond_1
    if-nez p3, :cond_2

    .line 1114
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/vnc/RfbProto;->writeModifierKeyEvents(I)V

    .line 1116
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    iget-object v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    iget v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    invoke-virtual {v1, v2, v0, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1117
    monitor-exit p0

    return-void

    .line 1105
    .end local p1    # "keySym":I
    .end local p2    # "metaState":I
    .end local p3    # "down":Z
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method writeModifierKeyEvents(I)V
    .locals 4
    .param p1, "newModifiers"    # I

    .line 1145
    and-int/lit8 v0, p1, 0x4

    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->oldModifiers:I

    and-int/lit8 v1, v1, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_1

    .line 1146
    and-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const v1, 0xffe3

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/vnc/RfbProto;->writeKeyEvent(IZ)V

    .line 1148
    :cond_1
    and-int/lit8 v0, p1, 0x2

    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->oldModifiers:I

    and-int/lit8 v1, v1, 0x2

    if-eq v0, v1, :cond_3

    .line 1149
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    const v1, 0xffe1

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/vnc/RfbProto;->writeKeyEvent(IZ)V

    .line 1151
    :cond_3
    nop

    .line 1154
    and-int/lit8 v0, p1, 0x8

    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->oldModifiers:I

    and-int/lit8 v1, v1, 0x8

    if-eq v0, v1, :cond_5

    .line 1155
    and-int/lit8 v0, p1, 0x8

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    :goto_2
    const v0, 0xffe9

    invoke-direct {p0, v0, v2}, Lcom/termux/app/ux/vnc/RfbProto;->writeKeyEvent(IZ)V

    .line 1157
    :cond_5
    iput p1, p0, Lcom/termux/app/ux/vnc/RfbProto;->oldModifiers:I

    .line 1158
    return-void
.end method

.method declared-synchronized writeOpenChat()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 1219
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 1220
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 1221
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 1222
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 1223
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/vnc/RfbProto;->writeInt(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1224
    monitor-exit p0

    return-void

    .line 1218
    .end local p0    # "this":Lcom/termux/app/ux/vnc/RfbProto;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method declared-synchronized writePointerEvent(IIII)V
    .locals 4
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "modifiers"    # I
    .param p4, "pointerMask"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 1078
    const/4 v0, 0x0

    :try_start_0
    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    .line 1079
    invoke-virtual {p0, p3}, Lcom/termux/app/ux/vnc/RfbProto;->writeModifierKeyEvents(I)V

    .line 1081
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    iget v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    const/4 v3, 0x5

    aput-byte v3, v1, v2

    .line 1082
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    iget v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    int-to-byte v3, p4

    aput-byte v3, v1, v2

    .line 1083
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    iget v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    .line 1084
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    iget v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    and-int/lit16 v3, p1, 0xff

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    .line 1085
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    iget v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    shr-int/lit8 v3, p2, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    .line 1086
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    iget v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    and-int/lit16 v3, p2, 0xff

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    .line 1092
    if-nez p4, :cond_0

    .line 1093
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/vnc/RfbProto;->writeModifierKeyEvents(I)V

    .line 1096
    .end local p0    # "this":Lcom/termux/app/ux/vnc/RfbProto;
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    iget-object v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBuf:[B

    iget v3, p0, Lcom/termux/app/ux/vnc/RfbProto;->eventBufLen:I

    invoke-virtual {v1, v2, v0, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1097
    monitor-exit p0

    return-void

    .line 1077
    .end local p1    # "x":I
    .end local p2    # "y":I
    .end local p3    # "modifiers":I
    .end local p4    # "pointerMask":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method declared-synchronized writeSetEncodings([II)V
    .locals 4
    .param p1, "encs"    # [I
    .param p2, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 1019
    mul-int/lit8 v0, p2, 0x4

    add-int/lit8 v0, v0, 0x4

    :try_start_0
    new-array v0, v0, [B

    .line 1021
    .local v0, "b":[B
    const/4 v1, 0x0

    const/4 v2, 0x2

    aput-byte v2, v0, v1

    .line 1022
    shr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, v0, v2

    .line 1023
    and-int/lit16 v1, p2, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x3

    aput-byte v1, v0, v2

    .line 1025
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, p2, :cond_0

    .line 1026
    mul-int/lit8 v2, v1, 0x4

    add-int/lit8 v2, v2, 0x4

    aget v3, p1, v1

    shr-int/lit8 v3, v3, 0x18

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 1027
    mul-int/lit8 v2, v1, 0x4

    add-int/lit8 v2, v2, 0x5

    aget v3, p1, v1

    shr-int/lit8 v3, v3, 0x10

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 1028
    mul-int/lit8 v2, v1, 0x4

    add-int/lit8 v2, v2, 0x6

    aget v3, p1, v1

    shr-int/lit8 v3, v3, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 1029
    mul-int/lit8 v2, v1, 0x4

    add-int/lit8 v2, v2, 0x7

    aget v3, p1, v1

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 1025
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1032
    .end local v1    # "i":I
    .end local p0    # "this":Lcom/termux/app/ux/vnc/RfbProto;
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1033
    monitor-exit p0

    return-void

    .line 1018
    .end local v0    # "b":[B
    .end local p1    # "encs":[I
    .end local p2    # "len":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method declared-synchronized writeSetPixelFormat(IIZZIIIIIIZ)V
    .locals 11
    .param p1, "bitsPerPixel"    # I
    .param p2, "depth"    # I
    .param p3, "bigEndian"    # Z
    .param p4, "trueColour"    # Z
    .param p5, "redMax"    # I
    .param p6, "greenMax"    # I
    .param p7, "blueMax"    # I
    .param p8, "redShift"    # I
    .param p9, "greenShift"    # I
    .param p10, "blueShift"    # I
    .param p11, "fGreyScale"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move/from16 v0, p5

    move/from16 v1, p6

    move/from16 v2, p7

    monitor-enter p0

    .line 962
    const/16 v3, 0x14

    :try_start_0
    new-array v3, v3, [B

    .line 964
    .local v3, "b":[B
    const/4 v4, 0x0

    aput-byte v4, v3, v4

    .line 965
    const/4 v5, 0x4

    int-to-byte v6, p1

    aput-byte v6, v3, v5

    .line 966
    const/4 v5, 0x5

    int-to-byte v6, p2

    aput-byte v6, v3, v5

    .line 967
    const/4 v5, 0x1

    if-eqz p3, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    int-to-byte v6, v6

    const/4 v7, 0x6

    aput-byte v6, v3, v7

    .line 968
    if-eqz p4, :cond_1

    const/4 v6, 0x1

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    :goto_1
    int-to-byte v6, v6

    const/4 v7, 0x7

    aput-byte v6, v3, v7

    .line 969
    shr-int/lit8 v6, v0, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    const/16 v7, 0x8

    aput-byte v6, v3, v7

    .line 970
    and-int/lit16 v6, v0, 0xff

    int-to-byte v6, v6

    const/16 v7, 0x9

    aput-byte v6, v3, v7

    .line 971
    shr-int/lit8 v6, v1, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    const/16 v7, 0xa

    aput-byte v6, v3, v7

    .line 972
    and-int/lit16 v6, v1, 0xff

    int-to-byte v6, v6

    const/16 v7, 0xb

    aput-byte v6, v3, v7

    .line 973
    shr-int/lit8 v6, v2, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    const/16 v7, 0xc

    aput-byte v6, v3, v7

    .line 974
    and-int/lit16 v6, v2, 0xff

    int-to-byte v6, v6

    const/16 v7, 0xd

    aput-byte v6, v3, v7

    .line 975
    const/16 v6, 0xe

    move/from16 v7, p8

    int-to-byte v8, v7

    aput-byte v8, v3, v6

    .line 976
    const/16 v6, 0xf

    move/from16 v8, p9

    int-to-byte v9, v8

    aput-byte v9, v3, v6

    .line 977
    const/16 v6, 0x10

    move/from16 v9, p10

    int-to-byte v10, v9

    aput-byte v10, v3, v6

    .line 978
    if-eqz p11, :cond_2

    const/4 v4, 0x1

    :cond_2
    int-to-byte v4, v4

    const/16 v5, 0x11

    aput-byte v4, v3, v5

    .line 980
    iget-object v4, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    invoke-virtual {v4, v3}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 981
    monitor-exit p0

    return-void

    .line 961
    .end local v3    # "b":[B
    .end local p0    # "this":Lcom/termux/app/ux/vnc/RfbProto;
    .end local p1    # "bitsPerPixel":I
    .end local p2    # "depth":I
    .end local p3    # "bigEndian":Z
    .end local p4    # "trueColour":Z
    .end local p5    # "redMax":I
    .end local p6    # "greenMax":I
    .end local p7    # "blueMax":I
    .end local p8    # "redShift":I
    .end local p9    # "greenShift":I
    .end local p10    # "blueShift":I
    .end local p11    # "fGreyScale":Z
    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method declared-synchronized writeVersionMsg()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 325
    const/4 v0, 0x3

    :try_start_0
    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->clientMajor:I

    .line 326
    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->serverMajor:I

    const/16 v2, 0x8

    if-gt v1, v0, :cond_2

    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->serverMinor:I

    if-lt v1, v2, :cond_0

    goto :goto_0

    .line 329
    :cond_0
    iget v1, p0, Lcom/termux/app/ux/vnc/RfbProto;->serverMinor:I

    const/4 v2, 0x7

    if-lt v1, v2, :cond_1

    .line 330
    iput v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->clientMinor:I

    .line 331
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    const-string v1, "RFB 003.007\n"

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    goto :goto_1

    .line 333
    .end local p0    # "this":Lcom/termux/app/ux/vnc/RfbProto;
    :cond_1
    iput v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->clientMinor:I

    .line 334
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    const-string v1, "RFB 003.003\n"

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    goto :goto_1

    .line 327
    :cond_2
    :goto_0
    iput v2, p0, Lcom/termux/app/ux/vnc/RfbProto;->clientMinor:I

    .line 328
    iget-object v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->os:Ljava/io/OutputStream;

    const-string v1, "RFB 003.008\n"

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 336
    :goto_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/RfbProto;->protocolTightVNC:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 337
    monitor-exit p0

    return-void

    .line 324
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
