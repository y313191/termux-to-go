.class public Lcom/termux/terminal/ITermImage;
.super Ljava/lang/Object;
.source "ITermImage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/terminal/ITermImage$ImageState;
    }
.end annotation


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "ITermImage"


# instance fields
.field protected final mClient:Lcom/termux/terminal/TerminalSessionClient;

.field protected mCurrentState:Lcom/termux/terminal/ITermImage$ImageState;

.field protected mDecodedImage:[B

.field protected final mEncodedImage:Ljava/lang/StringBuilder;

.field protected mHeight:I

.field protected mInline:Z

.field protected final mIsMultipart:Z

.field protected mPreserveAspectRatio:Z

.field protected mPreviousState:Lcom/termux/terminal/ITermImage$ImageState;

.field protected mWidth:I


# direct methods
.method protected constructor <init>(Lcom/termux/terminal/TerminalSessionClient;Z)V
    .locals 2
    .param p1, "client"    # Lcom/termux/terminal/TerminalSessionClient;
    .param p2, "isMultiPart"    # Z

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const/4 v0, -0x1

    iput v0, p0, Lcom/termux/terminal/ITermImage;->mWidth:I

    .line 53
    iput v0, p0, Lcom/termux/terminal/ITermImage;->mHeight:I

    .line 55
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/terminal/ITermImage;->mInline:Z

    .line 57
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/terminal/ITermImage;->mPreserveAspectRatio:Z

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x1000

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lcom/termux/terminal/ITermImage;->mEncodedImage:Ljava/lang/StringBuilder;

    .line 63
    sget-object v0, Lcom/termux/terminal/ITermImage$ImageState;->INIT:Lcom/termux/terminal/ITermImage$ImageState;

    iput-object v0, p0, Lcom/termux/terminal/ITermImage;->mCurrentState:Lcom/termux/terminal/ITermImage$ImageState;

    .line 65
    sget-object v0, Lcom/termux/terminal/ITermImage$ImageState;->INIT:Lcom/termux/terminal/ITermImage$ImageState;

    iput-object v0, p0, Lcom/termux/terminal/ITermImage;->mPreviousState:Lcom/termux/terminal/ITermImage$ImageState;

    .line 70
    iput-object p1, p0, Lcom/termux/terminal/ITermImage;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    .line 72
    iput-boolean p2, p0, Lcom/termux/terminal/ITermImage;->mIsMultipart:Z

    .line 73
    return-void
.end method


# virtual methods
.method public declared-synchronized decodeImage()Z
    .locals 7

    monitor-enter p0

    .line 358
    :try_start_0
    sget-object v0, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_READ:Lcom/termux/terminal/ITermImage$ImageState;

    const-string v1, "ImageState.decodeImage()"

    invoke-virtual {p0, v0, v1}, Lcom/termux/terminal/ITermImage;->ensureState(Lcom/termux/terminal/ITermImage$ImageState;Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 359
    monitor-exit p0

    return v1

    .line 362
    :cond_0
    const/4 v0, 0x0

    .line 364
    .local v0, "encodedImageString":Ljava/lang/String;
    :try_start_1
    iget-object v2, p0, Lcom/termux/terminal/ITermImage;->mEncodedImage:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ge v2, v3, :cond_1

    .line 365
    const-string v2, "Cannot decoded an empty image"

    invoke-virtual {p0, v2}, Lcom/termux/terminal/ITermImage;->setStateFailed(Ljava/lang/String;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 366
    monitor-exit p0

    return v1

    .line 369
    :cond_1
    :goto_0
    :try_start_2
    iget-object v2, p0, Lcom/termux/terminal/ITermImage;->mEncodedImage:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    rem-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_2

    .line 370
    iget-object v2, p0, Lcom/termux/terminal/ITermImage;->mEncodedImage:Ljava/lang/StringBuilder;

    const/16 v4, 0x3d

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 373
    :cond_2
    iget-object v2, p0, Lcom/termux/terminal/ITermImage;->mEncodedImage:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    .line 376
    iget-object v2, p0, Lcom/termux/terminal/ITermImage;->mEncodedImage:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 377
    iget-object v2, p0, Lcom/termux/terminal/ITermImage;->mEncodedImage:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->trimToSize()V

    .line 379
    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    iput-object v2, p0, Lcom/termux/terminal/ITermImage;->mDecodedImage:[B

    .line 380
    iget-object v2, p0, Lcom/termux/terminal/ITermImage;->mDecodedImage:[B

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/termux/terminal/ITermImage;->mDecodedImage:[B

    array-length v2, v2

    const/4 v4, 0x2

    if-ge v2, v4, :cond_3

    goto :goto_1

    .line 385
    :cond_3
    sget-object v2, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_DECODED:Lcom/termux/terminal/ITermImage$ImageState;

    invoke-virtual {p0, v2}, Lcom/termux/terminal/ITermImage;->setState(Lcom/termux/terminal/ITermImage$ImageState;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 386
    monitor-exit p0

    return v3

    .line 381
    :cond_4
    :goto_1
    :try_start_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The decoded image is not valid: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/terminal/ITermImage;->mDecodedImage:[B

    invoke-static {v3}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\nimage: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/termux/terminal/ITermImage;->setStateFailed(Ljava/lang/String;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 382
    monitor-exit p0

    return v1

    .line 387
    :catchall_0
    move-exception v2

    .line 388
    .local v2, "t":Ljava/lang/Throwable;
    :try_start_4
    instance-of v3, v2, Ljava/lang/OutOfMemoryError;

    if-eqz v3, :cond_5

    .line 389
    iget-object v3, p0, Lcom/termux/terminal/ITermImage;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    const-string v4, "ITermImage"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to decode image: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 390
    invoke-static {}, Ljava/lang/System;->gc()V

    goto :goto_2

    .line 392
    .end local p0    # "this":Lcom/termux/terminal/ITermImage;
    :cond_5
    iget-object v3, p0, Lcom/termux/terminal/ITermImage;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    const-string v4, "ITermImage"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to decode image: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5, v2}, Lcom/termux/terminal/Logger;->logStackTraceWithMessage(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 394
    :goto_2
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Lcom/termux/terminal/ITermImage;->setStateFailed(Ljava/lang/String;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 395
    monitor-exit p0

    return v1

    .line 357
    .end local v0    # "encodedImageString":Ljava/lang/String;
    .end local v2    # "t":Ljava/lang/Throwable;
    :catchall_1
    move-exception v0

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0
.end method

.method protected declared-synchronized ensureState(Lcom/termux/terminal/ITermImage$ImageState;)Z
    .locals 1
    .param p1, "expectedState"    # Lcom/termux/terminal/ITermImage$ImageState;

    monitor-enter p0

    .line 152
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1, v0}, Lcom/termux/terminal/ITermImage;->ensureState(Lcom/termux/terminal/ITermImage$ImageState;Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 152
    .end local p0    # "this":Lcom/termux/terminal/ITermImage;
    .end local p1    # "expectedState":Lcom/termux/terminal/ITermImage$ImageState;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method protected declared-synchronized ensureState(Lcom/termux/terminal/ITermImage$ImageState;Ljava/lang/String;)Z
    .locals 5
    .param p1, "expectedState"    # Lcom/termux/terminal/ITermImage$ImageState;
    .param p2, "functionName"    # Ljava/lang/String;

    monitor-enter p0

    .line 156
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mCurrentState:Lcom/termux/terminal/ITermImage$ImageState;

    if-eq v0, p1, :cond_2

    .line 157
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    const-string v1, "ITermImage"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The current image state is \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/terminal/ITermImage;->mCurrentState:Lcom/termux/terminal/ITermImage$ImageState;

    .line 158
    invoke-virtual {v3}, Lcom/termux/terminal/ITermImage$ImageState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\" but expected \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/termux/terminal/ITermImage$ImageState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 159
    if-eqz p2, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " while calling \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .end local p0    # "this":Lcom/termux/terminal/ITermImage;
    :cond_0
    const-string v3, "\'"

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 160
    iget-boolean v3, p0, Lcom/termux/terminal/ITermImage;->mIsMultipart:Z

    if-nez v3, :cond_1

    const-string v3, "singlepart"

    goto :goto_1

    :cond_1
    const-string v3, "multipart"

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " image"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 157
    invoke-static {v0, v1, v2}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 161
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 163
    :cond_2
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 155
    .end local p1    # "expectedState":Lcom/termux/terminal/ITermImage$ImageState;
    .end local p2    # "functionName":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public getClient()Lcom/termux/terminal/TerminalSessionClient;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    return-object v0
.end method

.method public declared-synchronized getCurrentState()Lcom/termux/terminal/ITermImage$ImageState;
    .locals 1

    monitor-enter p0

    .line 116
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mCurrentState:Lcom/termux/terminal/ITermImage$ImageState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 116
    .end local p0    # "this":Lcom/termux/terminal/ITermImage;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getDecodedImage()[B
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mDecodedImage:[B

    return-object v0
.end method

.method public getEncodedImage()Ljava/lang/String;
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mEncodedImage:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .line 92
    iget v0, p0, Lcom/termux/terminal/ITermImage;->mHeight:I

    return v0
.end method

.method public declared-synchronized getPreviousState()Lcom/termux/terminal/ITermImage$ImageState;
    .locals 1

    monitor-enter p0

    .line 120
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mPreviousState:Lcom/termux/terminal/ITermImage$ImageState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 120
    .end local p0    # "this":Lcom/termux/terminal/ITermImage;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getWidth()I
    .locals 1

    .line 88
    iget v0, p0, Lcom/termux/terminal/ITermImage;->mWidth:I

    return v0
.end method

.method public declared-synchronized isArgumentsRead()Z
    .locals 2

    monitor-enter p0

    .line 168
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mCurrentState:Lcom/termux/terminal/ITermImage$ImageState;

    sget-object v1, Lcom/termux/terminal/ITermImage$ImageState;->ARGUMENTS_READ:Lcom/termux/terminal/ITermImage$ImageState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    .line 168
    .end local p0    # "this":Lcom/termux/terminal/ITermImage;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized isImageDecoded()Z
    .locals 2

    monitor-enter p0

    .line 180
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mCurrentState:Lcom/termux/terminal/ITermImage$ImageState;

    sget-object v1, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_DECODED:Lcom/termux/terminal/ITermImage$ImageState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    .line 180
    .end local p0    # "this":Lcom/termux/terminal/ITermImage;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized isImageRead()Z
    .locals 2

    monitor-enter p0

    .line 176
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mCurrentState:Lcom/termux/terminal/ITermImage$ImageState;

    sget-object v1, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_READ:Lcom/termux/terminal/ITermImage$ImageState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    .line 176
    .end local p0    # "this":Lcom/termux/terminal/ITermImage;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized isImageReading()Z
    .locals 2

    monitor-enter p0

    .line 172
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mCurrentState:Lcom/termux/terminal/ITermImage$ImageState;

    sget-object v1, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_READING:Lcom/termux/terminal/ITermImage$ImageState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    .line 172
    .end local p0    # "this":Lcom/termux/terminal/ITermImage;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public isInline()Z
    .locals 1

    .line 97
    iget-boolean v0, p0, Lcom/termux/terminal/ITermImage;->mInline:Z

    return v0
.end method

.method public isMultipart()Z
    .locals 1

    .line 83
    iget-boolean v0, p0, Lcom/termux/terminal/ITermImage;->mIsMultipart:Z

    return v0
.end method

.method public declared-synchronized readArguments(Lcom/termux/terminal/TerminalEmulator;Ljava/lang/StringBuilder;I)I
    .locals 18
    .param p1, "terminalEmulator"    # Lcom/termux/terminal/TerminalEmulator;
    .param p2, "oscArgs"    # Ljava/lang/StringBuilder;
    .param p3, "index"    # I

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    monitor-enter p0

    .line 186
    :try_start_0
    sget-object v0, Lcom/termux/terminal/ITermImage$ImageState;->INIT:Lcom/termux/terminal/ITermImage$ImageState;

    const-string v3, "ImageState.readArguments()"

    invoke-virtual {v1, v0, v3}, Lcom/termux/terminal/ITermImage;->ensureState(Lcom/termux/terminal/ITermImage$ImageState;Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, -0x1

    if-nez v0, :cond_0

    .line 187
    monitor-exit p0

    return v3

    .line 190
    :cond_0
    const/4 v0, 0x0

    move v4, v0

    move/from16 v0, p3

    .line 191
    .end local p3    # "index":I
    .local v0, "index":I
    .local v4, "lastParam":Z
    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-ge v0, v5, :cond_12

    .line 192
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v5

    .line 194
    .local v5, "ch":C
    const/16 v6, 0x3a

    if-ne v5, v6, :cond_1

    iget-boolean v6, v1, Lcom/termux/terminal/ITermImage;->mIsMultipart:Z

    if-nez v6, :cond_1

    .line 195
    goto/16 :goto_7

    .line 196
    .end local p0    # "this":Lcom/termux/terminal/ITermImage;
    :cond_1
    const/16 v6, 0x20

    if-ne v5, v6, :cond_2

    .line 197
    add-int/lit8 v0, v0, 0x1

    .line 198
    goto :goto_0

    .line 201
    :cond_2
    const-string v6, "="

    invoke-virtual {v2, v6, v0}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v6

    .line 202
    .local v6, "keyEndIndex":I
    if-ne v6, v3, :cond_3

    .line 203
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "The key for an argument not found after index "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " in osc argument string: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/termux/terminal/ITermImage;->setStateFailed(Ljava/lang/String;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 204
    monitor-exit p0

    return v3

    .line 206
    :cond_3
    :try_start_2
    invoke-virtual {v2, v0, v6}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 208
    .local v7, "argKey":Ljava/lang/String;
    const-string v8, ";"

    invoke-virtual {v2, v8, v6}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v8

    .line 209
    .local v8, "valueEndIndex":I
    if-ne v8, v3, :cond_6

    .line 210
    iget-boolean v9, v1, Lcom/termux/terminal/ITermImage;->mIsMultipart:Z

    if-nez v9, :cond_5

    .line 212
    const-string v9, ":"

    invoke-virtual {v2, v9, v6}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v9

    move v8, v9

    .line 213
    if-ne v8, v3, :cond_4

    .line 214
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "The value for an argument not found after index "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " in osc argument string: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Lcom/termux/terminal/ITermImage;->setStateFailed(Ljava/lang/String;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 215
    monitor-exit p0

    return v3

    .line 217
    :cond_4
    move v0, v8

    .line 218
    const/4 v4, 0x1

    move v9, v8

    move v8, v4

    move v4, v0

    goto :goto_1

    .line 222
    :cond_5
    :try_start_3
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    move v8, v9

    .line 223
    move v0, v8

    move v8, v4

    move v4, v0

    goto :goto_1

    .line 226
    :cond_6
    add-int/lit8 v0, v8, 0x1

    move v9, v8

    move v8, v4

    move v4, v0

    .line 229
    .end local v0    # "index":I
    .local v4, "index":I
    .local v8, "lastParam":Z
    .local v9, "valueEndIndex":I
    :goto_1
    if-gt v9, v6, :cond_7

    .line 230
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "The argument key end index "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " is <= value end index "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " in osc argument string: "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/termux/terminal/ITermImage;->setStateFailed(Ljava/lang/String;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 232
    monitor-exit p0

    return v3

    .line 235
    :cond_7
    add-int/lit8 v0, v6, 0x1

    :try_start_4
    invoke-virtual {v2, v0, v9}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v0

    move-object v10, v0

    .line 237
    .local v10, "argValue":Ljava/lang/String;
    const-string v0, "inline"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 238
    const-string v0, "1"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, v1, Lcom/termux/terminal/ITermImage;->mInline:Z

    goto/16 :goto_6

    .line 240
    :cond_8
    const-string v0, "preserveAspectRatio"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 241
    const-string v0, "0"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    const/4 v11, 0x1

    goto :goto_2

    :cond_9
    const/4 v11, 0x0

    :goto_2
    iput-boolean v11, v1, Lcom/termux/terminal/ITermImage;->mPreserveAspectRatio:Z

    goto/16 :goto_6

    .line 243
    :cond_a
    const-string v0, "width"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 244
    invoke-virtual/range {p1 .. p1}, Lcom/termux/terminal/TerminalEmulator;->getCellWidthPixels()I

    move-result v0

    int-to-double v14, v0

    .line 245
    .local v14, "factor":D
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v0

    .line 246
    .local v0, "intValueEndIndex":I
    const-string v3, "px"

    invoke-virtual {v10, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 247
    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    .line 248
    add-int/lit8 v0, v0, -0x2

    move v3, v0

    goto :goto_3

    .line 249
    :cond_b
    const-string v3, "%"

    invoke-virtual {v10, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 250
    invoke-virtual/range {p1 .. p1}, Lcom/termux/terminal/TerminalEmulator;->getCellWidthPixels()I

    move-result v3

    const-wide v16, 0x3f847ae147ae147bL    # 0.01

    int-to-double v12, v3

    mul-double v12, v12, v16

    invoke-virtual/range {p1 .. p1}, Lcom/termux/terminal/TerminalEmulator;->getColumns()I

    move-result v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-wide/from16 v16, v12

    int-to-double v11, v3

    mul-double v14, v16, v11

    .line 251
    add-int/lit8 v0, v0, -0x1

    move v3, v0

    goto :goto_3

    .line 249
    :cond_c
    move v3, v0

    .line 254
    .end local v0    # "intValueEndIndex":I
    .local v3, "intValueEndIndex":I
    :goto_3
    const/4 v0, 0x0

    :try_start_5
    invoke-virtual {v10, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    int-to-double v11, v0

    mul-double v11, v11, v14

    double-to-int v0, v11

    iput v0, v1, Lcom/termux/terminal/ITermImage;->mWidth:I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 256
    goto :goto_4

    .line 255
    :catch_0
    move-exception v0

    .line 257
    .end local v3    # "intValueEndIndex":I
    .end local v14    # "factor":D
    :goto_4
    goto :goto_6

    .line 258
    :cond_d
    const-wide v16, 0x3f847ae147ae147bL    # 0.01

    :try_start_6
    const-string v0, "height"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 259
    invoke-virtual/range {p1 .. p1}, Lcom/termux/terminal/TerminalEmulator;->getCellHeightPixels()I

    move-result v0

    int-to-double v11, v0

    .line 260
    .local v11, "factor":D
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v0

    .line 261
    .restart local v0    # "intValueEndIndex":I
    const-string v3, "px"

    invoke-virtual {v10, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 262
    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    .line 263
    add-int/lit8 v0, v0, -0x2

    move v2, v0

    goto :goto_5

    .line 264
    :cond_e
    const-string v3, "%"

    invoke-virtual {v10, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 265
    invoke-virtual/range {p1 .. p1}, Lcom/termux/terminal/TerminalEmulator;->getCellHeightPixels()I

    move-result v3

    int-to-double v13, v3

    mul-double v13, v13, v16

    invoke-virtual/range {p1 .. p1}, Lcom/termux/terminal/TerminalEmulator;->getRows()I

    move-result v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    int-to-double v2, v3

    mul-double v11, v13, v2

    .line 266
    add-int/lit8 v0, v0, -0x1

    move v2, v0

    goto :goto_5

    .line 264
    :cond_f
    move v2, v0

    .line 269
    .end local v0    # "intValueEndIndex":I
    .local v2, "intValueEndIndex":I
    :goto_5
    const/4 v0, 0x0

    :try_start_7
    invoke-virtual {v10, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    int-to-double v13, v0

    mul-double v13, v13, v11

    double-to-int v0, v13

    iput v0, v1, Lcom/termux/terminal/ITermImage;->mHeight:I
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 271
    goto :goto_6

    .line 270
    :catch_1
    move-exception v0

    .line 276
    .end local v2    # "intValueEndIndex":I
    .end local v11    # "factor":D
    :cond_10
    :goto_6
    if-eqz v8, :cond_11

    .line 277
    move v0, v4

    move v4, v8

    goto :goto_7

    .line 279
    .end local v5    # "ch":C
    .end local v6    # "keyEndIndex":I
    .end local v7    # "argKey":Ljava/lang/String;
    .end local v9    # "valueEndIndex":I
    .end local v10    # "argValue":Ljava/lang/String;
    :cond_11
    move-object/from16 v2, p2

    move v0, v4

    move v4, v8

    const/4 v3, -0x1

    goto/16 :goto_0

    .line 281
    .end local v8    # "lastParam":Z
    .local v0, "index":I
    .local v4, "lastParam":Z
    :cond_12
    :goto_7
    :try_start_8
    sget-object v2, Lcom/termux/terminal/ITermImage$ImageState;->ARGUMENTS_READ:Lcom/termux/terminal/ITermImage$ImageState;

    invoke-virtual {v1, v2}, Lcom/termux/terminal/ITermImage;->setState(Lcom/termux/terminal/ITermImage$ImageState;)Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 283
    monitor-exit p0

    return v0

    .line 185
    .end local v0    # "index":I
    .end local v4    # "lastParam":Z
    .end local p1    # "terminalEmulator":Lcom/termux/terminal/TerminalEmulator;
    .end local p2    # "oscArgs":Ljava/lang/StringBuilder;
    :catchall_0
    move-exception v0

    :try_start_9
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    throw v0
.end method

.method public declared-synchronized readImage(Ljava/lang/StringBuilder;I)Z
    .locals 6
    .param p1, "oscArgs"    # Ljava/lang/StringBuilder;
    .param p2, "index"    # I

    monitor-enter p0

    .line 288
    :try_start_0
    iget-boolean v0, p0, Lcom/termux/terminal/ITermImage;->mIsMultipart:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_3

    .line 289
    sget-object v0, Lcom/termux/terminal/ITermImage$ImageState;->ARGUMENTS_READ:Lcom/termux/terminal/ITermImage$ImageState;

    const-string v3, "ImageState.readImage()"

    invoke-virtual {p0, v0, v3}, Lcom/termux/terminal/ITermImage;->ensureState(Lcom/termux/terminal/ITermImage$ImageState;Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v0, :cond_0

    .line 290
    monitor-exit p0

    return v2

    .line 293
    :cond_0
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-ge p2, v0, :cond_2

    .line 294
    const-string v0, ":"

    invoke-virtual {p1, v0, p2}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v0

    .line 295
    .local v0, "colonIndex":I
    if-ltz v0, :cond_2

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 296
    sget-object v3, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_READING:Lcom/termux/terminal/ITermImage$ImageState;

    invoke-virtual {p0, v3}, Lcom/termux/terminal/ITermImage;->setState(Lcom/termux/terminal/ITermImage$ImageState;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 297
    add-int/lit8 v3, v0, 0x1

    .line 301
    .local v3, "imageStartIndex":I
    :try_start_2
    iget-object v4, p0, Lcom/termux/terminal/ITermImage;->mEncodedImage:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 306
    nop

    .line 308
    :try_start_3
    sget-object v2, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_READ:Lcom/termux/terminal/ITermImage$ImageState;

    invoke-virtual {p0, v2}, Lcom/termux/terminal/ITermImage;->setState(Lcom/termux/terminal/ITermImage$ImageState;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 309
    monitor-exit p0

    return v1

    .line 302
    .end local p0    # "this":Lcom/termux/terminal/ITermImage;
    :catchall_0
    move-exception v1

    .line 303
    .local v1, "t":Ljava/lang/Throwable;
    :try_start_4
    instance-of v4, v1, Ljava/lang/OutOfMemoryError;

    if-eqz v4, :cond_1

    invoke-static {}, Ljava/lang/System;->gc()V

    .line 304
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Collecting singlepart image in osc argument string failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/termux/terminal/ITermImage;->setStateFailed(Ljava/lang/String;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 305
    monitor-exit p0

    return v2

    .line 313
    .end local v0    # "colonIndex":I
    .end local v1    # "t":Ljava/lang/Throwable;
    .end local v3    # "imageStartIndex":I
    :cond_2
    :try_start_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to read singlepart image from index "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " in osc argument string: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/termux/terminal/ITermImage;->setStateFailed(Ljava/lang/String;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 314
    monitor-exit p0

    return v2

    .line 316
    :cond_3
    :try_start_6
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mCurrentState:Lcom/termux/terminal/ITermImage$ImageState;

    sget-object v3, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_READING:Lcom/termux/terminal/ITermImage$ImageState;

    if-eq v0, v3, :cond_4

    sget-object v0, Lcom/termux/terminal/ITermImage$ImageState;->ARGUMENTS_READ:Lcom/termux/terminal/ITermImage$ImageState;

    const-string v3, "ImageState.readImage()"

    .line 317
    invoke-virtual {p0, v0, v3}, Lcom/termux/terminal/ITermImage;->ensureState(Lcom/termux/terminal/ITermImage$ImageState;Ljava/lang/String;)Z

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-nez v0, :cond_4

    .line 318
    monitor-exit p0

    return v2

    .line 322
    :cond_4
    :try_start_7
    sget-object v0, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_READING:Lcom/termux/terminal/ITermImage$ImageState;

    invoke-virtual {p0, v0}, Lcom/termux/terminal/ITermImage;->setState(Lcom/termux/terminal/ITermImage$ImageState;)Z

    .line 324
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-ge p2, v0, :cond_6

    .line 327
    :try_start_8
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mEncodedImage:Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 332
    nop

    .line 333
    monitor-exit p0

    return v1

    .line 328
    :catchall_1
    move-exception v0

    .line 329
    .local v0, "t":Ljava/lang/Throwable;
    :try_start_9
    instance-of v1, v0, Ljava/lang/OutOfMemoryError;

    if-eqz v1, :cond_5

    invoke-static {}, Ljava/lang/System;->gc()V

    .line 330
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Collecting multipart image in osc argument string failed: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/termux/terminal/ITermImage;->setStateFailed(Ljava/lang/String;)Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 331
    monitor-exit p0

    return v2

    .line 336
    .end local v0    # "t":Ljava/lang/Throwable;
    :cond_6
    :try_start_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to read multipart image in osc argument string: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/termux/terminal/ITermImage;->setStateFailed(Ljava/lang/String;)Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 337
    monitor-exit p0

    return v2

    .line 287
    .end local p1    # "oscArgs":Ljava/lang/StringBuilder;
    .end local p2    # "index":I
    :catchall_2
    move-exception p1

    :try_start_b
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    throw p1
.end method

.method public declared-synchronized setMultiPartImageRead()Z
    .locals 4

    monitor-enter p0

    .line 342
    :try_start_0
    iget-boolean v0, p0, Lcom/termux/terminal/ITermImage;->mIsMultipart:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 343
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    const-string v2, "ITermImage"

    const-string v3, "Attempting to call \'ImageState.setMultiPartImageRead()\' for a singlepart image"

    invoke-static {v0, v2, v3}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 344
    monitor-exit p0

    return v1

    .line 348
    .end local p0    # "this":Lcom/termux/terminal/ITermImage;
    :cond_0
    :try_start_1
    sget-object v0, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_READING:Lcom/termux/terminal/ITermImage$ImageState;

    const-string v2, "ImageState.setMultiPartImageRead()"

    invoke-virtual {p0, v0, v2}, Lcom/termux/terminal/ITermImage;->ensureState(Lcom/termux/terminal/ITermImage$ImageState;Ljava/lang/String;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_1

    .line 349
    monitor-exit p0

    return v1

    .line 352
    :cond_1
    :try_start_2
    sget-object v0, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_READ:Lcom/termux/terminal/ITermImage$ImageState;

    invoke-virtual {p0, v0}, Lcom/termux/terminal/ITermImage;->setState(Lcom/termux/terminal/ITermImage$ImageState;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 353
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 341
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method protected declared-synchronized setState(Lcom/termux/terminal/ITermImage$ImageState;)Z
    .locals 4
    .param p1, "newState"    # Lcom/termux/terminal/ITermImage$ImageState;

    monitor-enter p0

    .line 126
    :try_start_0
    invoke-virtual {p1}, Lcom/termux/terminal/ITermImage$ImageState;->getValue()I

    move-result v0

    iget-object v1, p0, Lcom/termux/terminal/ITermImage;->mCurrentState:Lcom/termux/terminal/ITermImage$ImageState;

    invoke-virtual {v1}, Lcom/termux/terminal/ITermImage$ImageState;->getValue()I

    move-result v1

    if-lt v0, v1, :cond_2

    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mCurrentState:Lcom/termux/terminal/ITermImage$ImageState;

    sget-object v1, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_DECODED:Lcom/termux/terminal/ITermImage$ImageState;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 135
    :cond_0
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mCurrentState:Lcom/termux/terminal/ITermImage$ImageState;

    sget-object v1, Lcom/termux/terminal/ITermImage$ImageState;->FAILED:Lcom/termux/terminal/ITermImage$ImageState;

    if-eq v0, v1, :cond_1

    .line 136
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mCurrentState:Lcom/termux/terminal/ITermImage$ImageState;

    iput-object v0, p0, Lcom/termux/terminal/ITermImage;->mPreviousState:Lcom/termux/terminal/ITermImage$ImageState;

    .line 138
    .end local p0    # "this":Lcom/termux/terminal/ITermImage;
    :cond_1
    iput-object p1, p0, Lcom/termux/terminal/ITermImage;->mCurrentState:Lcom/termux/terminal/ITermImage$ImageState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 139
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 127
    :cond_2
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    const-string v1, "ITermImage"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid image state transition from \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/terminal/ITermImage;->mCurrentState:Lcom/termux/terminal/ITermImage$ImageState;

    .line 128
    invoke-virtual {v3}, Lcom/termux/terminal/ITermImage$ImageState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\" to \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/termux/terminal/ITermImage$ImageState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 127
    invoke-static {v0, v1, v2}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 129
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 125
    .end local p1    # "newState":Lcom/termux/terminal/ITermImage$ImageState;
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method protected declared-synchronized setStateFailed(Ljava/lang/String;)Z
    .locals 2
    .param p1, "error"    # Ljava/lang/String;

    monitor-enter p0

    .line 144
    if-eqz p1, :cond_0

    .line 145
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/ITermImage;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    const-string v1, "ITermImage"

    invoke-static {v0, v1, p1}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    .end local p0    # "this":Lcom/termux/terminal/ITermImage;
    :cond_0
    sget-object v0, Lcom/termux/terminal/ITermImage$ImageState;->FAILED:Lcom/termux/terminal/ITermImage$ImageState;

    invoke-virtual {p0, v0}, Lcom/termux/terminal/ITermImage;->setState(Lcom/termux/terminal/ITermImage$ImageState;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 143
    .end local p1    # "error":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public shouldPreserveAspectRatio()Z
    .locals 1

    .line 102
    iget-boolean v0, p0, Lcom/termux/terminal/ITermImage;->mPreserveAspectRatio:Z

    return v0
.end method
