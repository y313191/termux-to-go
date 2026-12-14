.class public Lnet/openvpn/ovpn3/ClientAPI_StringVec;
.super Ljava/util/AbstractList;
.source "ClientAPI_StringVec.java"

# interfaces
.implements Ljava/util/RandomAccess;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Ljava/lang/String;",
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
    invoke-static {}, Lnet/openvpn/ovpn3/ovpncliJNI;->new_ClientAPI_StringVec__SWIG_0()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;-><init>(JZ)V

    .line 112
    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 1

    .line 127
    invoke-static {p1, p2}, Lnet/openvpn/ovpn3/ovpncliJNI;->new_ClientAPI_StringVec__SWIG_2(ILjava/lang/String;)J

    move-result-wide p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;-><init>(JZ)V

    .line 128
    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 16
    iput-boolean p3, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J

    .line 18
    return-void
.end method

.method public constructor <init>(Ljava/lang/Iterable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 63
    invoke-direct {p0}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;-><init>()V

    .line 64
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 65
    invoke-direct {p0, v0}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->doAdd(Ljava/lang/String;)V

    .line 66
    goto :goto_0

    .line 67
    :cond_0
    return-void
.end method

.method public constructor <init>(Lnet/openvpn/ovpn3/ClientAPI_StringVec;)V
    .locals 2

    .line 115
    invoke-static {p1}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_StringVec;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->new_ClientAPI_StringVec__SWIG_1(JLnet/openvpn/ovpn3/ClientAPI_StringVec;)J

    move-result-wide v0

    const/4 p1, 0x1

    invoke-direct {p0, v0, v1, p1}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;-><init>(JZ)V

    .line 116
    return-void
.end method

.method public constructor <init>([Ljava/lang/String;)V
    .locals 3

    .line 53
    invoke-direct {p0}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;-><init>()V

    .line 54
    array-length v0, p1

    invoke-direct {p0, v0}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->doReserve(I)V

    .line 56
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 57
    invoke-direct {p0, v2}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->doAdd(Ljava/lang/String;)V

    .line 56
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 59
    :cond_0
    return-void
.end method

.method private doAdd(ILjava/lang/String;)V
    .locals 2

    .line 147
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_StringVec_doAdd__SWIG_1(JLnet/openvpn/ovpn3/ClientAPI_StringVec;ILjava/lang/String;)V

    .line 148
    return-void
.end method

.method private doAdd(Ljava/lang/String;)V
    .locals 2

    .line 143
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_StringVec_doAdd__SWIG_0(JLnet/openvpn/ovpn3/ClientAPI_StringVec;Ljava/lang/String;)V

    .line 144
    return-void
.end method

.method private doCapacity()I
    .locals 2

    .line 131
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_StringVec_doCapacity(JLnet/openvpn/ovpn3/ClientAPI_StringVec;)I

    move-result v0

    return v0
.end method

.method private doGet(I)Ljava/lang/String;
    .locals 2

    .line 155
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_StringVec_doGet(JLnet/openvpn/ovpn3/ClientAPI_StringVec;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private doRemove(I)Ljava/lang/String;
    .locals 2

    .line 151
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_StringVec_doRemove(JLnet/openvpn/ovpn3/ClientAPI_StringVec;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private doRemoveRange(II)V
    .locals 2

    .line 163
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_StringVec_doRemoveRange(JLnet/openvpn/ovpn3/ClientAPI_StringVec;II)V

    .line 164
    return-void
.end method

.method private doReserve(I)V
    .locals 2

    .line 135
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_StringVec_doReserve(JLnet/openvpn/ovpn3/ClientAPI_StringVec;I)V

    .line 136
    return-void
.end method

.method private doSet(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 159
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_StringVec_doSet(JLnet/openvpn/ovpn3/ClientAPI_StringVec;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private doSize()I
    .locals 2

    .line 139
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_StringVec_doSize(JLnet/openvpn/ovpn3/ClientAPI_StringVec;)I

    move-result v0

    return v0
.end method

.method protected static getCPtr(Lnet/openvpn/ovpn3/ClientAPI_StringVec;)J
    .locals 2

    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J

    :goto_0
    return-wide v0
.end method

.method protected static swigRelease(Lnet/openvpn/ovpn3/ClientAPI_StringVec;)J
    .locals 3

    .line 25
    nop

    .line 26
    if-eqz p0, :cond_1

    .line 27
    iget-boolean v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 29
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J

    .line 30
    const/4 v2, 0x0

    iput-boolean v2, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCMemOwn:Z

    .line 31
    invoke-virtual {p0}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->delete()V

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
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->add(ILjava/lang/String;)V

    return-void
.end method

.method public add(ILjava/lang/String;)V
    .locals 1

    .line 84
    iget v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->modCount:I

    .line 85
    invoke-direct {p0, p1, p2}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->doAdd(ILjava/lang/String;)V

    .line 86
    return-void
.end method

.method public bridge synthetic add(Ljava/lang/Object;)Z
    .locals 0

    .line 11
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->add(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public add(Ljava/lang/String;)Z
    .locals 2

    .line 78
    iget v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->modCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->modCount:I

    .line 79
    invoke-direct {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->doAdd(Ljava/lang/String;)V

    .line 80
    return v1
.end method

.method public capacity()I
    .locals 1

    .line 103
    invoke-direct {p0}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->doCapacity()I

    move-result v0

    return v0
.end method

.method public clear()V
    .locals 2

    .line 123
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_StringVec_clear(JLnet/openvpn/ovpn3/ClientAPI_StringVec;)V

    .line 124
    return-void
.end method

.method public declared-synchronized delete()V
    .locals 4

    monitor-enter p0

    .line 42
    :try_start_0
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 43
    iget-boolean v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 44
    const/4 v0, 0x0

    iput-boolean v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCMemOwn:Z

    .line 45
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J

    invoke-static {v0, v1}, Lnet/openvpn/ovpn3/ovpncliJNI;->delete_ClientAPI_StringVec(J)V

    .line 47
    :cond_0
    iput-wide v2, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J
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
    invoke-virtual {p0}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->delete()V

    .line 39
    return-void
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 11
    invoke-virtual {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->get(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public get(I)Ljava/lang/String;
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->doGet(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public isEmpty()Z
    .locals 2

    .line 119
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_StringVec_isEmpty(JLnet/openvpn/ovpn3/ClientAPI_StringVec;)Z

    move-result v0

    return v0
.end method

.method public bridge synthetic remove(I)Ljava/lang/Object;
    .locals 0

    .line 11
    invoke-virtual {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->remove(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public remove(I)Ljava/lang/String;
    .locals 1

    .line 89
    iget v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->modCount:I

    .line 90
    invoke-direct {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->doRemove(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected removeRange(II)V
    .locals 1

    .line 94
    iget v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->modCount:I

    .line 95
    invoke-direct {p0, p1, p2}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->doRemoveRange(II)V

    .line 96
    return-void
.end method

.method public reserve(I)V
    .locals 0

    .line 107
    invoke-direct {p0, p1}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->doReserve(I)V

    .line 108
    return-void
.end method

.method public bridge synthetic set(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 11
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->set(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public set(ILjava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->doSet(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public size()I
    .locals 1

    .line 99
    invoke-direct {p0}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;->doSize()I

    move-result v0

    return v0
.end method
