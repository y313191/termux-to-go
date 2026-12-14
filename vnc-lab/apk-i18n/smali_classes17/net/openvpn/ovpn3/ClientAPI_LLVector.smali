.class public Lnet/openvpn/ovpn3/ClientAPI_LLVector;
.super Ljava/util/AbstractList;
.source "ClientAPI_LLVector.java"

# interfaces
.implements Ljava/util/RandomAccess;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Ljava/lang/Long;",
        ">;",
        "Ljava/util/RandomAccess;"
    }
.end annotation


# instance fields
.field protected transient swigCMemOwn:Z

.field private transient swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 111
    invoke-static {}, Lnet/openvpn/ovpn3/ovpncliJNI;->new_ClientAPI_LLVector__SWIG_0()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;-><init>(JZ)V

    .line 112
    return-void
.end method

.method public constructor <init>(IJ)V
    .locals 0

    .line 127
    invoke-static {p1, p2, p3}, Lnet/openvpn/ovpn3/ovpncliJNI;->new_ClientAPI_LLVector__SWIG_2(IJ)J

    move-result-wide p1

    const/4 p3, 0x1

    invoke-direct {p0, p1, p2, p3}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;-><init>(JZ)V

    .line 128
    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 16
    iput-boolean p3, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J

    .line 18
    return-void
.end method

.method public constructor <init>(Ljava/lang/Iterable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 63
    invoke-direct {p0}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;-><init>()V

    .line 64
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 65
    invoke-direct {p0, v0, v1}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->doAdd(J)V

    .line 66
    goto :goto_0

    .line 67
    :cond_0
    return-void
.end method

.method public constructor <init>(Lnet/openvpn/ovpn3/ClientAPI_LLVector;)V
    .locals 2

    .line 115
    invoke-static {p1}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_LLVector;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->new_ClientAPI_LLVector__SWIG_1(JLnet/openvpn/ovpn3/ClientAPI_LLVector;)J

    move-result-wide v0

    const/4 p1, 0x1

    invoke-direct {p0, v0, v1, p1}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;-><init>(JZ)V

    .line 116
    return-void
.end method

.method public constructor <init>([J)V
    .locals 4

    .line 53
    invoke-direct {p0}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;-><init>()V

    .line 54
    array-length v0, p1

    invoke-direct {p0, v0}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->doReserve(I)V

    .line 56
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-wide v2, p1, v1

    .line 57
    invoke-direct {p0, v2, v3}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->doAdd(J)V

    .line 56
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 59
    :cond_0
    return-void
.end method

.method private doAdd(IJ)V
    .locals 6

    .line 147
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J

    move-object v2, p0

    move v3, p1

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_LLVector_doAdd__SWIG_1(JLnet/openvpn/ovpn3/ClientAPI_LLVector;IJ)V

    .line 148
    return-void
.end method

.method private doAdd(J)V
    .locals 2

    .line 143
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_LLVector_doAdd__SWIG_0(JLnet/openvpn/ovpn3/ClientAPI_LLVector;J)V

    .line 144
    return-void
.end method

.method private doCapacity()I
    .locals 2

    .line 131
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_LLVector_doCapacity(JLnet/openvpn/ovpn3/ClientAPI_LLVector;)I

    move-result v0

    return v0
.end method

.method private doGet(I)J
    .locals 2

    .line 155
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_LLVector_doGet(JLnet/openvpn/ovpn3/ClientAPI_LLVector;I)J

    move-result-wide v0

    return-wide v0
.end method

.method private doRemove(I)J
    .locals 2

    .line 151
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_LLVector_doRemove(JLnet/openvpn/ovpn3/ClientAPI_LLVector;I)J

    move-result-wide v0

    return-wide v0
.end method

.method private doRemoveRange(II)V
    .locals 2

    .line 163
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_LLVector_doRemoveRange(JLnet/openvpn/ovpn3/ClientAPI_LLVector;II)V

    .line 164
    return-void
.end method

.method private doReserve(I)V
    .locals 2

    .line 135
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_LLVector_doReserve(JLnet/openvpn/ovpn3/ClientAPI_LLVector;I)V

    .line 136
    return-void
.end method

.method private doSet(IJ)J
    .locals 6

    .line 159
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J

    move-object v2, p0

    move v3, p1

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_LLVector_doSet(JLnet/openvpn/ovpn3/ClientAPI_LLVector;IJ)J

    move-result-wide p1

    return-wide p1
.end method

.method private doSize()I
    .locals 2

    .line 139
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_LLVector_doSize(JLnet/openvpn/ovpn3/ClientAPI_LLVector;)I

    move-result v0

    return v0
.end method

.method protected static getCPtr(Lnet/openvpn/ovpn3/ClientAPI_LLVector;)J
    .locals 2

    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J

    :goto_0
    return-wide v0
.end method

.method protected static swigRelease(Lnet/openvpn/ovpn3/ClientAPI_LLVector;)J
    .locals 3

    .line 25
    nop

    .line 26
    if-eqz p0, :cond_1

    .line 27
    iget-boolean v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 29
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J

    .line 30
    const/4 v2, 0x0

    iput-boolean v2, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCMemOwn:Z

    .line 31
    invoke-virtual {p0}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->delete()V

    goto :goto_0

    .line 28
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Cannot release ownership as memory is not owned"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 26
    :cond_1
    const-wide/16 v0, 0x0

    .line 33
    :goto_0
    return-wide v0
.end method


# virtual methods
.method public add(ILjava/lang/Long;)V
    .locals 2

    .line 84
    iget v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->modCount:I

    .line 85
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->doAdd(IJ)V

    .line 86
    return-void
.end method

.method public bridge synthetic add(ILjava/lang/Object;)V
    .locals 0

    .line 11
    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p0, p1, p2}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->add(ILjava/lang/Long;)V

    return-void
.end method

.method public add(Ljava/lang/Long;)Z
    .locals 4

    .line 78
    iget v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->modCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->modCount:I

    .line 79
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->doAdd(J)V

    .line 80
    return v1
.end method

.method public bridge synthetic add(Ljava/lang/Object;)Z
    .locals 0

    .line 11
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->add(Ljava/lang/Long;)Z

    move-result p1

    return p1
.end method

.method public capacity()I
    .locals 1

    .line 103
    invoke-direct {p0}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->doCapacity()I

    move-result v0

    return v0
.end method

.method public clear()V
    .locals 2

    .line 123
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_LLVector_clear(JLnet/openvpn/ovpn3/ClientAPI_LLVector;)V

    .line 124
    return-void
.end method

.method public declared-synchronized delete()V
    .locals 4

    monitor-enter p0

    .line 42
    :try_start_0
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 43
    iget-boolean v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 44
    const/4 v0, 0x0

    iput-boolean v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCMemOwn:Z

    .line 45
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J

    invoke-static {v0, v1}, Lnet/openvpn/ovpn3/ovpncliJNI;->delete_ClientAPI_LLVector(J)V

    .line 47
    :cond_0
    iput-wide v2, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    :cond_1
    monitor-exit p0

    return-void

    .line 41
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method protected finalize()V
    .locals 0

    .line 38
    invoke-virtual {p0}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->delete()V

    .line 39
    return-void
.end method

.method public get(I)Ljava/lang/Long;
    .locals 2

    .line 70
    invoke-direct {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->doGet(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 11
    invoke-virtual {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->get(I)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public isEmpty()Z
    .locals 2

    .line 119
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_LLVector_isEmpty(JLnet/openvpn/ovpn3/ClientAPI_LLVector;)Z

    move-result v0

    return v0
.end method

.method public remove(I)Ljava/lang/Long;
    .locals 2

    .line 89
    iget v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->modCount:I

    .line 90
    invoke-direct {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->doRemove(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic remove(I)Ljava/lang/Object;
    .locals 0

    .line 11
    invoke-virtual {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->remove(I)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method protected removeRange(II)V
    .locals 1

    .line 94
    iget v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->modCount:I

    .line 95
    invoke-direct {p0, p1, p2}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->doRemoveRange(II)V

    .line 96
    return-void
.end method

.method public reserve(I)V
    .locals 0

    .line 107
    invoke-direct {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->doReserve(I)V

    .line 108
    return-void
.end method

.method public set(ILjava/lang/Long;)Ljava/lang/Long;
    .locals 2

    .line 74
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->doSet(IJ)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic set(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 11
    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p0, p1, p2}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->set(ILjava/lang/Long;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public size()I
    .locals 1

    .line 99
    invoke-direct {p0}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;->doSize()I

    move-result v0

    return v0
.end method
