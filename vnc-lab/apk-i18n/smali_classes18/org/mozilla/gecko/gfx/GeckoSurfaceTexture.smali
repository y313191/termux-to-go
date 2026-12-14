.class final Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;
.super Landroid/graphics/SurfaceTexture;
.source "GeckoSurfaceTexture.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoSurfaceTexture"

.field private static final MAX_SURFACE_TEXTURES:I = 0xc8

.field private static final sSurfaceTextures:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;",
            ">;"
        }
    .end annotation
.end field

.field private static sUnusedTextures:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Ljava/util/LinkedList<",
            "Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field private mAttachedContext:J

.field private mFinalized:Z

.field private mHandle:J

.field private mIsSingleBuffer:Z

.field private mListener:Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;

.field private mTexName:I

.field private mUseCount:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sSurfaceTextures:Landroid/util/LongSparseArray;

    .line 20
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sUnusedTextures:Landroid/util/LongSparseArray;

    return-void
.end method

.method private constructor <init>(J)V
    .locals 1

    .line 34
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    .line 35
    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->init(JZ)V

    .line 36
    return-void
.end method

.method private constructor <init>(JZ)V
    .locals 1

    .line 39
    const/4 v0, 0x0

    invoke-direct {p0, v0, p3}, Landroid/graphics/SurfaceTexture;-><init>(IZ)V

    .line 40
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->init(JZ)V

    .line 41
    return-void
.end method

.method public static acquire(ZJ)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;
    .locals 3

    .line 215
    sget-object v0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sSurfaceTextures:Landroid/util/LongSparseArray;

    monitor-enter v0

    .line 219
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sSurfaceTextures:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    const/16 v2, 0xc8

    if-lt v1, v2, :cond_0

    .line 220
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 223
    :cond_0
    sget-object v1, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sSurfaceTextures:Landroid/util/LongSparseArray;

    invoke-virtual {v1, p1, p2}, Landroid/util/LongSparseArray;->indexOfKey(J)I

    move-result v1

    if-gez v1, :cond_1

    .line 227
    new-instance v1, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    invoke-direct {v1, p1, p2, p0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;-><init>(JZ)V

    .line 229
    sget-object p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sSurfaceTextures:Landroid/util/LongSparseArray;

    invoke-virtual {p0, p1, p2, v1}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 231
    monitor-exit v0

    return-object v1

    .line 224
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Already have a GeckoSurfaceTexture with that handle"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 232
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static destroyUnused(J)V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 183
    sget-object v0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sUnusedTextures:Landroid/util/LongSparseArray;

    monitor-enter v0

    .line 184
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sUnusedTextures:Landroid/util/LongSparseArray;

    invoke-virtual {v1, p0, p1}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/LinkedList;

    .line 185
    sget-object v2, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sUnusedTextures:Landroid/util/LongSparseArray;

    invoke-virtual {v2, p0, p1}, Landroid/util/LongSparseArray;->delete(J)V

    .line 186
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 188
    if-nez v1, :cond_0

    .line 189
    return-void

    .line 192
    :cond_0
    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    .line 194
    :try_start_1
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->isSingleBuffer()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 195
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->releaseTexImage()V

    .line 198
    :cond_1
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->detachFromGLContext()V

    .line 199
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 204
    :try_start_2
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->finalize()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 207
    goto :goto_1

    .line 205
    :catchall_0
    move-exception p1

    .line 206
    :try_start_3
    const-string v0, "GeckoSurfaceTexture"

    const-string v1, "Failed to finalize SurfaceTexture"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 210
    :goto_1
    goto :goto_2

    .line 208
    :catch_0
    move-exception p1

    .line 209
    const-string v0, "GeckoSurfaceTexture"

    const-string v1, "Failed to destroy SurfaceTexture"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 211
    :goto_2
    goto :goto_0

    .line 212
    :cond_2
    return-void

    .line 186
    :catchall_1
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0
.end method

.method private init(JZ)V
    .locals 0

    .line 55
    iput-wide p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mHandle:J

    .line 56
    iput-boolean p3, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mIsSingleBuffer:Z

    .line 57
    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mUseCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 60
    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->detachFromGLContext()V

    .line 61
    return-void
.end method

.method public static lookup(J)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 237
    sget-object v0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sSurfaceTextures:Landroid/util/LongSparseArray;

    monitor-enter v0

    .line 238
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sSurfaceTextures:Landroid/util/LongSparseArray;

    invoke-virtual {v1, p0, p1}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    monitor-exit v0

    return-object p0

    .line 239
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method public declared-synchronized attachToGLContext(JI)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "nsresult"
    .end annotation

    monitor-enter p0

    .line 75
    :try_start_0
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mAttachedContext:J

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    iget v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mTexName:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p3, v0, :cond_0

    .line 76
    monitor-exit p0

    return-void

    .line 79
    :cond_0
    :try_start_1
    invoke-virtual {p0, p3}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->attachToGLContext(I)V

    .line 81
    iput-wide p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mAttachedContext:J

    .line 82
    iput p3, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mTexName:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 83
    monitor-exit p0

    return-void

    .line 74
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized decrementUse()V
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 156
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mUseCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    .line 158
    if-nez v0, :cond_2

    .line 159
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->setListener(Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;)V

    .line 161
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mAttachedContext:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 162
    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->release()V

    .line 163
    sget-object v0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sUnusedTextures:Landroid/util/LongSparseArray;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 164
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sSurfaceTextures:Landroid/util/LongSparseArray;

    iget-wide v2, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mHandle:J

    invoke-virtual {v1, v2, v3}, Landroid/util/LongSparseArray;->remove(J)V

    .line 165
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 166
    monitor-exit p0

    return-void

    .line 165
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v1

    .line 169
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sUnusedTextures:Landroid/util/LongSparseArray;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 170
    :try_start_4
    sget-object v1, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sUnusedTextures:Landroid/util/LongSparseArray;

    iget-wide v2, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mAttachedContext:J

    invoke-virtual {v1, v2, v3}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/LinkedList;

    .line 171
    if-nez v1, :cond_1

    .line 172
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    .line 173
    sget-object v2, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sUnusedTextures:Landroid/util/LongSparseArray;

    iget-wide v3, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mAttachedContext:J

    invoke-virtual {v2, v3, v4, v1}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 175
    :cond_1
    invoke-virtual {v1, p0}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    .line 176
    monitor-exit v0

    goto :goto_0

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 178
    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    .line 155
    :catchall_2
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized detachFromGLContext()V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "nsresult"
    .end annotation

    monitor-enter p0

    .line 88
    :try_start_0
    invoke-super {p0}, Landroid/graphics/SurfaceTexture;->detachFromGLContext()V

    .line 90
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mTexName:I

    int-to-long v0, v0

    iput-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mAttachedContext:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 91
    monitor-exit p0

    return-void

    .line 87
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected finalize()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 46
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mFinalized:Z

    if-eqz v0, :cond_0

    .line 47
    return-void

    .line 50
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mFinalized:Z

    .line 51
    invoke-super {p0}, Landroid/graphics/SurfaceTexture;->finalize()V

    .line 52
    return-void
.end method

.method public getHandle()J
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 65
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mHandle:J

    return-wide v0
.end method

.method public getTexName()I
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 70
    iget v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mTexName:I

    return v0
.end method

.method public declared-synchronized incrementUse()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 151
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mUseCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    monitor-exit p0

    return-void

    .line 150
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized isAttachedToGLContext(J)Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 95
    :try_start_0
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mAttachedContext:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long p1, v0, p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    monitor-exit p0

    return p1

    .line 95
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public isSingleBuffer()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 100
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mIsSingleBuffer:Z

    return v0
.end method

.method public declared-synchronized release()V
    .locals 4

    monitor-enter p0

    .line 119
    :try_start_0
    invoke-super {p0}, Landroid/graphics/SurfaceTexture;->release()V

    .line 120
    sget-object v0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sSurfaceTextures:Landroid/util/LongSparseArray;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 121
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->sSurfaceTextures:Landroid/util/LongSparseArray;

    iget-wide v2, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mHandle:J

    invoke-virtual {v1, v2, v3}, Landroid/util/LongSparseArray;->remove(J)V

    .line 122
    monitor-exit v0

    .line 125
    goto :goto_0

    .line 122
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 118
    :catchall_1
    move-exception v0

    goto :goto_1

    .line 123
    :catch_0
    move-exception v0

    .line 124
    :try_start_3
    const-string v1, "GeckoSurfaceTexture"

    const-string v2, "release() failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 126
    :goto_0
    monitor-exit p0

    return-void

    .line 118
    :goto_1
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized releaseTexImage()V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 131
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mIsSingleBuffer:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 132
    monitor-exit p0

    return-void

    .line 136
    :cond_0
    :try_start_1
    invoke-super {p0}, Landroid/graphics/SurfaceTexture;->releaseTexImage()V

    .line 137
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mListener:Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;

    if-eqz v0, :cond_1

    .line 138
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mListener:Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;

    invoke-interface {v0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;->onReleaseTexImage()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 142
    :cond_1
    goto :goto_0

    .line 140
    :catch_0
    move-exception v0

    .line 141
    :try_start_2
    const-string v1, "GeckoSurfaceTexture"

    const-string v2, "releaseTexImage() failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 143
    :goto_0
    monitor-exit p0

    return-void

    .line 130
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized setListener(Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;)V
    .locals 0

    monitor-enter p0

    .line 146
    :try_start_0
    iput-object p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mListener:Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 147
    monitor-exit p0

    return-void

    .line 145
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized updateTexImage()V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 107
    :try_start_0
    invoke-super {p0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 108
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mListener:Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;

    if-eqz v0, :cond_0

    .line 109
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->mListener:Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;

    invoke-interface {v0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$Callbacks;->onUpdateTexImage()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 113
    :cond_0
    goto :goto_0

    .line 106
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 111
    :catch_0
    move-exception v0

    .line 112
    :try_start_1
    const-string v1, "GeckoSurfaceTexture"

    const-string v2, "updateTexImage() failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 114
    :goto_0
    monitor-exit p0

    return-void

    .line 106
    :goto_1
    monitor-exit p0

    throw v0
.end method
