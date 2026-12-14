.class public final Lorg/mozilla/gecko/GeckoEditableChild;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "GeckoEditableChild.java"

# interfaces
.implements Lorg/mozilla/gecko/IGeckoEditableChild;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field public static final FLAG_KEEP_CURRENT_COMPOSITION:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final LOGTAG:Ljava/lang/String; = "GeckoEditableChild"

.field private static final NOTIFY_IME_TO_CANCEL_COMPOSITION:I = 0x9


# instance fields
.field private mCurrentTextLength:I

.field private final mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

.field private mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

.field private final mIsDefault:Z


# direct methods
.method private constructor <init>(Lorg/mozilla/gecko/IGeckoEditableParent;Z)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 126
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 127
    iput-boolean p2, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mIsDefault:Z

    .line 129
    if-eqz p1, :cond_0

    .line 130
    invoke-interface {p1}, Lorg/mozilla/gecko/IGeckoEditableParent;->asBinder()Landroid/os/IBinder;

    move-result-object p2

    const-class v0, Lorg/mozilla/gecko/IGeckoEditableParent;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 133
    iput-object p0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    goto :goto_0

    .line 136
    :cond_0
    new-instance p2, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;-><init>(Lorg/mozilla/gecko/GeckoEditableChild;Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild-IA;)V

    iput-object p2, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 139
    :goto_0
    if-eqz p1, :cond_1

    .line 140
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoEditableChild;->setParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V

    .line 142
    :cond_1
    return-void
.end method

.method private hasEditableParent()Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 226
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    if-eqz v0, :cond_0

    .line 227
    const/4 v0, 0x1

    return v0

    .line 229
    :cond_0
    const-string v0, "GeckoEditableChild"

    const-string v1, "No editable parent"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    const/4 v0, 0x0

    return v0
.end method

.method private notifyIME(I)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 247
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 248
    return-void

    .line 250
    :cond_0
    const/16 v0, 0x9

    if-ne p1, v0, :cond_1

    .line 255
    return-void

    .line 259
    :cond_1
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v0, v1, p1}, Lorg/mozilla/gecko/IGeckoEditableParent;->notifyIME(Lorg/mozilla/gecko/IGeckoEditableChild;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 263
    nop

    .line 264
    return-void

    .line 260
    :catch_0
    move-exception p1

    .line 261
    const-string v0, "GeckoEditableChild"

    const-string v1, "Remote call failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 262
    return-void
.end method

.method private notifyIMEContext(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 11
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 294
    move-object v1, p0

    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 295
    return-void

    .line 299
    :cond_0
    :try_start_0
    iget-object v2, v1, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    iget-object v0, v1, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 300
    invoke-interface {v0}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    .line 299
    move v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    invoke-interface/range {v2 .. v10}, Lorg/mozilla/gecko/IGeckoEditableParent;->notifyIMEContext(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 310
    goto :goto_0

    .line 308
    :catch_0
    move-exception v0

    .line 309
    const-string v2, "GeckoEditableChild"

    const-string v3, "Remote call failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 311
    :goto_0
    return-void
.end method

.method private onDefaultKeyEvent(Landroid/view/KeyEvent;)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 440
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 441
    return-void

    .line 445
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v1}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lorg/mozilla/gecko/IGeckoEditableParent;->onDefaultKeyEvent(Landroid/os/IBinder;Landroid/view/KeyEvent;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 448
    goto :goto_0

    .line 446
    :catch_0
    move-exception p1

    .line 447
    const-string v0, "GeckoEditableChild"

    const-string v1, "Remote call failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 449
    :goto_0
    return-void
.end method

.method private onSelectionChange(IIZ)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
        exceptionMode = "ignore"
    .end annotation

    .line 328
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 329
    return-void

    .line 332
    :cond_0
    iget v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mCurrentTextLength:I

    .line 333
    if-ltz p1, :cond_1

    if-gt p1, v0, :cond_1

    if-ltz p2, :cond_1

    if-gt p2, v0, :cond_1

    .line 345
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 346
    invoke-interface {v1}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 345
    invoke-interface {v0, v1, p1, p2, p3}, Lorg/mozilla/gecko/IGeckoEditableParent;->onSelectionChange(Landroid/os/IBinder;IIZ)V

    .line 347
    return-void

    .line 334
    :cond_1
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "invalid selection notification range: "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " to "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", length: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "GeckoEditableChild"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "invalid selection notification range"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private onTextChange(Ljava/lang/CharSequence;IIIZ)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
        exceptionMode = "ignore"
    .end annotation

    .line 372
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 373
    return-void

    .line 376
    :cond_0
    const-string v0, "GeckoEditableChild"

    if-ltz p2, :cond_6

    if-gt p2, p3, :cond_6

    .line 383
    iget v1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mCurrentTextLength:I

    .line 384
    if-le p3, v1, :cond_1

    move v2, v1

    goto :goto_0

    :cond_1
    move v2, p3

    .line 386
    :goto_0
    if-gt p3, v1, :cond_3

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    add-int/2addr v1, p2

    if-ne p4, v1, :cond_2

    goto :goto_1

    .line 387
    :cond_2
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "newEnd does not match text: "

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, " vs "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 389
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    add-int/2addr p2, p1

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 387
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "newEnd does not match text"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 393
    :cond_3
    :goto_1
    iget p4, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mCurrentTextLength:I

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    add-int/2addr v0, p2

    sub-int/2addr v0, v2

    add-int/2addr p4, v0

    iput p4, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mCurrentTextLength:I

    .line 395
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p4

    if-nez p4, :cond_4

    .line 397
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    iget-object p4, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 398
    invoke-interface {p4}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 397
    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p5

    invoke-interface/range {v0 .. v5}, Lorg/mozilla/gecko/IGeckoEditableParent;->onTextChange(Landroid/os/IBinder;Ljava/lang/CharSequence;IIZ)V

    .line 399
    return-void

    .line 402
    :cond_4
    nop

    .line 403
    const/4 p4, 0x0

    move v4, p3

    .line 404
    :goto_2
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p3

    if-ge p4, p3, :cond_5

    .line 405
    const/high16 p3, 0x10000

    add-int/2addr p3, p4

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 406
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 407
    invoke-interface {v1}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 408
    invoke-interface {p1, p4, p3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v2

    add-int v3, p2, p4

    .line 406
    move v5, p5

    invoke-interface/range {v0 .. v5}, Lorg/mozilla/gecko/IGeckoEditableParent;->onTextChange(Landroid/os/IBinder;Ljava/lang/CharSequence;IIZ)V

    .line 412
    nop

    .line 413
    add-int v4, p2, p3

    .line 414
    move p4, p3

    goto :goto_2

    .line 415
    :cond_5
    return-void

    .line 377
    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "invalid text notification range: "

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " to "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "invalid text notification range"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private setParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 146
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    .line 148
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mIsDefault:Z

    if-eqz v0, :cond_0

    .line 151
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {p1, v0}, Lorg/mozilla/gecko/IGeckoEditableParent;->setDefaultChild(Lorg/mozilla/gecko/IGeckoEditableChild;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 154
    goto :goto_0

    .line 152
    :catch_0
    move-exception p1

    .line 153
    const-string v0, "GeckoEditableChild"

    const-string v1, "Failed to set default child"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 156
    :cond_0
    :goto_0
    return-void
.end method

.method private updateCompositionRects([Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 458
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 459
    return-void

    .line 463
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v1}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-interface {v0, v1, p1, p2}, Lorg/mozilla/gecko/IGeckoEditableParent;->updateCompositionRects(Landroid/os/IBinder;[Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 466
    goto :goto_0

    .line 464
    :catch_0
    move-exception p1

    .line 465
    const-string p2, "GeckoEditableChild"

    const-string v0, "Remote call failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 467
    :goto_0
    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 236
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-eq v0, p0, :cond_0

    .line 237
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v0}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    goto :goto_0

    .line 238
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    invoke-interface {v0}, Lorg/mozilla/gecko/IGeckoEditableParent;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 236
    :goto_0
    return-object v0
.end method

.method protected disposeNative()V
    .locals 1

    .line 221
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public native onImeAddCompositionRange(IIIIIZIII)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native onImeInsertImage([BLjava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native onImeReplaceText(IILjava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native onImeRequestCommit()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native onImeRequestCursorUpdates(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native onImeSynchronize()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native onImeUpdateComposition(III)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native onKeyEvent(IIIIIJIIIZZLandroid/view/KeyEvent;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method
