.class public Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;
.super Ljava/lang/Object;
.source "DnsOptions_ServersMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/openvpn/ovpn3/DnsOptions_ServersMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Iterator"
.end annotation


# instance fields
.field protected transient swigCMemOwn:Z

.field private transient swigCPtr:J


# direct methods
.method protected constructor <init>(JZ)V
    .locals 0

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    iput-boolean p3, p0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->swigCMemOwn:Z

    .line 153
    iput-wide p1, p0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->swigCPtr:J

    .line 154
    return-void
.end method

.method static synthetic access$000(Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;)Z
    .locals 0

    .line 147
    invoke-direct {p0, p1}, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->isNot(Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;)Lnet/openvpn/ovpn3/DnsServer;
    .locals 0

    .line 147
    invoke-direct {p0}, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->getValue()Lnet/openvpn/ovpn3/DnsServer;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;Lnet/openvpn/ovpn3/DnsServer;)V
    .locals 0

    .line 147
    invoke-direct {p0, p1}, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->setValue(Lnet/openvpn/ovpn3/DnsServer;)V

    return-void
.end method

.method static synthetic access$300(Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;)I
    .locals 0

    .line 147
    invoke-direct {p0}, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->getKey()I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;)Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;
    .locals 0

    .line 147
    invoke-direct {p0}, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->getNextUnchecked()Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;

    move-result-object p0

    return-object p0
.end method

.method protected static getCPtr(Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;)J
    .locals 2

    .line 157
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->swigCPtr:J

    :goto_0
    return-wide v0
.end method

.method private getKey()I
    .locals 2

    .line 196
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsOptions_ServersMap_Iterator_getKey(JLnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;)I

    move-result v0

    return v0
.end method

.method private getNextUnchecked()Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;
    .locals 4

    .line 188
    new-instance v0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;

    iget-wide v1, p0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsOptions_ServersMap_Iterator_getNextUnchecked(JLnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;-><init>(JZ)V

    return-object v0
.end method

.method private getValue()Lnet/openvpn/ovpn3/DnsServer;
    .locals 4

    .line 200
    new-instance v0, Lnet/openvpn/ovpn3/DnsServer;

    iget-wide v1, p0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsOptions_ServersMap_Iterator_getValue(JLnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lnet/openvpn/ovpn3/DnsServer;-><init>(JZ)V

    return-object v0
.end method

.method private isNot(Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;)Z
    .locals 6

    .line 192
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->swigCPtr:J

    invoke-static {p1}, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->getCPtr(Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsOptions_ServersMap_Iterator_isNot(JLnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;JLnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;)Z

    move-result p1

    return p1
.end method

.method private setValue(Lnet/openvpn/ovpn3/DnsServer;)V
    .locals 6

    .line 204
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->swigCPtr:J

    invoke-static {p1}, Lnet/openvpn/ovpn3/DnsServer;->getCPtr(Lnet/openvpn/ovpn3/DnsServer;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsOptions_ServersMap_Iterator_setValue(JLnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;JLnet/openvpn/ovpn3/DnsServer;)V

    .line 205
    return-void
.end method

.method protected static swigRelease(Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;)J
    .locals 3

    .line 161
    nop

    .line 162
    if-eqz p0, :cond_1

    .line 163
    iget-boolean v0, p0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 165
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->swigCPtr:J

    .line 166
    const/4 v2, 0x0

    iput-boolean v2, p0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->swigCMemOwn:Z

    .line 167
    invoke-virtual {p0}, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->delete()V

    goto :goto_0

    .line 164
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Cannot release ownership as memory is not owned"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 162
    :cond_1
    const-wide/16 v0, 0x0

    .line 169
    :goto_0
    return-wide v0
.end method


# virtual methods
.method public declared-synchronized delete()V
    .locals 4

    monitor-enter p0

    .line 178
    :try_start_0
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->swigCPtr:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 179
    iget-boolean v0, p0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 180
    const/4 v0, 0x0

    iput-boolean v0, p0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->swigCMemOwn:Z

    .line 181
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->swigCPtr:J

    invoke-static {v0, v1}, Lnet/openvpn/ovpn3/ovpncliJNI;->delete_DnsOptions_ServersMap_Iterator(J)V

    .line 183
    :cond_0
    iput-wide v2, p0, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->swigCPtr:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 185
    :cond_1
    monitor-exit p0

    return-void

    .line 177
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

    .line 174
    invoke-virtual {p0}, Lnet/openvpn/ovpn3/DnsOptions_ServersMap$Iterator;->delete()V

    .line 175
    return-void
.end method
