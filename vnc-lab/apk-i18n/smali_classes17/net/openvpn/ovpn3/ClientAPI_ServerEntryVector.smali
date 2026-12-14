.class public Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;
.super Ljava/util/AbstractList;
.source "ClientAPI_ServerEntryVector.java"

# interfaces
.implements Ljava/util/RandomAccess;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;",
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
    invoke-static {}, Lnet/openvpn/ovpn3/ovpncliJNI;->new_ClientAPI_ServerEntryVector__SWIG_0()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;-><init>(JZ)V

    .line 112
    return-void
.end method

.method public constructor <init>(ILnet/openvpn/ovpn3/ClientAPI_ServerEntry;)V
    .locals 2

    .line 127
    invoke-static {p2}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;)J

    move-result-wide v0

    invoke-static {p1, v0, v1, p2}, Lnet/openvpn/ovpn3/ovpncliJNI;->new_ClientAPI_ServerEntryVector__SWIG_2(IJLnet/openvpn/ovpn3/ClientAPI_ServerEntry;)J

    move-result-wide p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;-><init>(JZ)V

    .line 128
    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 16
    iput-boolean p3, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J

    .line 18
    return-void
.end method

.method public constructor <init>(Ljava/lang/Iterable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;",
            ">;)V"
        }
    .end annotation

    .line 63
    invoke-direct {p0}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;-><init>()V

    .line 64
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;

    .line 65
    invoke-direct {p0, v0}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->doAdd(Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;)V

    .line 66
    goto :goto_0

    .line 67
    :cond_0
    return-void
.end method

.method public constructor <init>(Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;)V
    .locals 2

    .line 115
    invoke-static {p1}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->new_ClientAPI_ServerEntryVector__SWIG_1(JLnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;)J

    move-result-wide v0

    const/4 p1, 0x1

    invoke-direct {p0, v0, v1, p1}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;-><init>(JZ)V

    .line 116
    return-void
.end method

.method public constructor <init>([Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;)V
    .locals 3

    .line 53
    invoke-direct {p0}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;-><init>()V

    .line 54
    array-length v0, p1

    invoke-direct {p0, v0}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->doReserve(I)V

    .line 56
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 57
    invoke-direct {p0, v2}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->doAdd(Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;)V

    .line 56
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 59
    :cond_0
    return-void
.end method

.method private doAdd(ILnet/openvpn/ovpn3/ClientAPI_ServerEntry;)V
    .locals 7

    .line 147
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J

    invoke-static {p2}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;)J

    move-result-wide v4

    move-object v2, p0

    move v3, p1

    move-object v6, p2

    invoke-static/range {v0 .. v6}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_ServerEntryVector_doAdd__SWIG_1(JLnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;IJLnet/openvpn/ovpn3/ClientAPI_ServerEntry;)V

    .line 148
    return-void
.end method

.method private doAdd(Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;)V
    .locals 6

    .line 143
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J

    invoke-static {p1}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_ServerEntryVector_doAdd__SWIG_0(JLnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;JLnet/openvpn/ovpn3/ClientAPI_ServerEntry;)V

    .line 144
    return-void
.end method

.method private doCapacity()I
    .locals 2

    .line 131
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_ServerEntryVector_doCapacity(JLnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;)I

    move-result v0

    return v0
.end method

.method private doGet(I)Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;
    .locals 3

    .line 155
    new-instance v0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;

    iget-wide v1, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J

    invoke-static {v1, v2, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_ServerEntryVector_doGet(JLnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;I)J

    move-result-wide v1

    const/4 p1, 0x0

    invoke-direct {v0, v1, v2, p1}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;-><init>(JZ)V

    return-object v0
.end method

.method private doRemove(I)Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;
    .locals 3

    .line 151
    new-instance v0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;

    iget-wide v1, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J

    invoke-static {v1, v2, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_ServerEntryVector_doRemove(JLnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;I)J

    move-result-wide v1

    const/4 p1, 0x1

    invoke-direct {v0, v1, v2, p1}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;-><init>(JZ)V

    return-object v0
.end method

.method private doRemoveRange(II)V
    .locals 2

    .line 163
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_ServerEntryVector_doRemoveRange(JLnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;II)V

    .line 164
    return-void
.end method

.method private doReserve(I)V
    .locals 2

    .line 135
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_ServerEntryVector_doReserve(JLnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;I)V

    .line 136
    return-void
.end method

.method private doSet(ILnet/openvpn/ovpn3/ClientAPI_ServerEntry;)Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;
    .locals 8

    .line 159
    new-instance v0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;

    iget-wide v1, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J

    invoke-static {p2}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;)J

    move-result-wide v5

    move-object v3, p0

    move v4, p1

    move-object v7, p2

    invoke-static/range {v1 .. v7}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_ServerEntryVector_doSet(JLnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;IJLnet/openvpn/ovpn3/ClientAPI_ServerEntry;)J

    move-result-wide p1

    const/4 v1, 0x1

    invoke-direct {v0, p1, p2, v1}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;-><init>(JZ)V

    return-object v0
.end method

.method private doSize()I
    .locals 2

    .line 139
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_ServerEntryVector_doSize(JLnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;)I

    move-result v0

    return v0
.end method

.method protected static getCPtr(Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;)J
    .locals 2

    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J

    :goto_0
    return-wide v0
.end method

.method protected static swigRelease(Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;)J
    .locals 3

    .line 25
    nop

    .line 26
    if-eqz p0, :cond_1

    .line 27
    iget-boolean v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 29
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J

    .line 30
    const/4 v2, 0x0

    iput-boolean v2, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCMemOwn:Z

    .line 31
    invoke-virtual {p0}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->delete()V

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
.method public bridge synthetic add(ILjava/lang/Object;)V
    .locals 0

    .line 11
    check-cast p2, Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;

    invoke-virtual {p0, p1, p2}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->add(ILnet/openvpn/ovpn3/ClientAPI_ServerEntry;)V

    return-void
.end method

.method public add(ILnet/openvpn/ovpn3/ClientAPI_ServerEntry;)V
    .locals 1

    .line 84
    iget v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->modCount:I

    .line 85
    invoke-direct {p0, p1, p2}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->doAdd(ILnet/openvpn/ovpn3/ClientAPI_ServerEntry;)V

    .line 86
    return-void
.end method

.method public bridge synthetic add(Ljava/lang/Object;)Z
    .locals 0

    .line 11
    check-cast p1, Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;

    invoke-virtual {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->add(Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;)Z

    move-result p1

    return p1
.end method

.method public add(Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;)Z
    .locals 2

    .line 78
    iget v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->modCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->modCount:I

    .line 79
    invoke-direct {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->doAdd(Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;)V

    .line 80
    return v1
.end method

.method public capacity()I
    .locals 1

    .line 103
    invoke-direct {p0}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->doCapacity()I

    move-result v0

    return v0
.end method

.method public clear()V
    .locals 2

    .line 123
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_ServerEntryVector_clear(JLnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;)V

    .line 124
    return-void
.end method

.method public declared-synchronized delete()V
    .locals 4

    monitor-enter p0

    .line 42
    :try_start_0
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 43
    iget-boolean v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 44
    const/4 v0, 0x0

    iput-boolean v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCMemOwn:Z

    .line 45
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J

    invoke-static {v0, v1}, Lnet/openvpn/ovpn3/ovpncliJNI;->delete_ClientAPI_ServerEntryVector(J)V

    .line 47
    :cond_0
    iput-wide v2, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J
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
    invoke-virtual {p0}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->delete()V

    .line 39
    return-void
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 11
    invoke-virtual {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->get(I)Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;

    move-result-object p1

    return-object p1
.end method

.method public get(I)Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->doGet(I)Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;

    move-result-object p1

    return-object p1
.end method

.method public isEmpty()Z
    .locals 2

    .line 119
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_ServerEntryVector_isEmpty(JLnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;)Z

    move-result v0

    return v0
.end method

.method public bridge synthetic remove(I)Ljava/lang/Object;
    .locals 0

    .line 11
    invoke-virtual {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->remove(I)Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;

    move-result-object p1

    return-object p1
.end method

.method public remove(I)Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;
    .locals 1

    .line 89
    iget v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->modCount:I

    .line 90
    invoke-direct {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->doRemove(I)Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;

    move-result-object p1

    return-object p1
.end method

.method protected removeRange(II)V
    .locals 1

    .line 94
    iget v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->modCount:I

    .line 95
    invoke-direct {p0, p1, p2}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->doRemoveRange(II)V

    .line 96
    return-void
.end method

.method public reserve(I)V
    .locals 0

    .line 107
    invoke-direct {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->doReserve(I)V

    .line 108
    return-void
.end method

.method public bridge synthetic set(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 11
    check-cast p2, Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;

    invoke-virtual {p0, p1, p2}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->set(ILnet/openvpn/ovpn3/ClientAPI_ServerEntry;)Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;

    move-result-object p1

    return-object p1
.end method

.method public set(ILnet/openvpn/ovpn3/ClientAPI_ServerEntry;)Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->doSet(ILnet/openvpn/ovpn3/ClientAPI_ServerEntry;)Lnet/openvpn/ovpn3/ClientAPI_ServerEntry;

    move-result-object p1

    return-object p1
.end method

.method public size()I
    .locals 1

    .line 99
    invoke-direct {p0}, Lnet/openvpn/ovpn3/ClientAPI_ServerEntryVector;->doSize()I

    move-result v0

    return v0
.end method
