.class public Lnet/openvpn/ovpn3/DnsServer;
.super Ljava/lang/Object;
.source "DnsServer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/openvpn/ovpn3/DnsServer$Security;,
        Lnet/openvpn/ovpn3/DnsServer$Transport;
    }
.end annotation


# instance fields
.field protected transient swigCMemOwn:Z

.field private transient swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 76
    invoke-static {}, Lnet/openvpn/ovpn3/ovpncliJNI;->new_DnsServer()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lnet/openvpn/ovpn3/DnsServer;-><init>(JZ)V

    .line 77
    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-boolean p3, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    .line 18
    return-void
.end method

.method public static dnssec_string(Lnet/openvpn/ovpn3/DnsServer$Security;)Ljava/lang/String;
    .locals 0

    .line 52
    invoke-virtual {p0}, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValue()I

    move-result p0

    invoke-static {p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_dnssec_string__SWIG_0(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected static getCPtr(Lnet/openvpn/ovpn3/DnsServer;)J
    .locals 2

    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    :goto_0
    return-wide v0
.end method

.method protected static swigRelease(Lnet/openvpn/ovpn3/DnsServer;)J
    .locals 3

    .line 25
    nop

    .line 26
    if-eqz p0, :cond_1

    .line 27
    iget-boolean v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 29
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    .line 30
    const/4 v2, 0x0

    iput-boolean v2, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCMemOwn:Z

    .line 31
    invoke-virtual {p0}, Lnet/openvpn/ovpn3/DnsServer;->delete()V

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

.method public static transport_string(Lnet/openvpn/ovpn3/DnsServer$Transport;)Ljava/lang/String;
    .locals 0

    .line 64
    invoke-virtual {p0}, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValue()I

    move-result p0

    invoke-static {p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_transport_string__SWIG_0(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public declared-synchronized delete()V
    .locals 4

    monitor-enter p0

    .line 42
    :try_start_0
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 43
    iget-boolean v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 44
    const/4 v0, 0x0

    iput-boolean v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCMemOwn:Z

    .line 45
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-static {v0, v1}, Lnet/openvpn/ovpn3/ovpncliJNI;->delete_DnsServer(J)V

    .line 47
    :cond_0
    iput-wide v2, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J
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

.method public dnssec_string()Ljava/lang/String;
    .locals 2

    .line 56
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_dnssec_string__SWIG_1(JLnet/openvpn/ovpn3/DnsServer;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected finalize()V
    .locals 0

    .line 38
    invoke-virtual {p0}, Lnet/openvpn/ovpn3/DnsServer;->delete()V

    .line 39
    return-void
.end method

.method public getAddresses()Lnet/openvpn/ovpn3/DnsOptions_AddressList;
    .locals 4

    .line 92
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_addresses_get(JLnet/openvpn/ovpn3/DnsServer;)J

    move-result-wide v0

    .line 93
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    new-instance v2, Lnet/openvpn/ovpn3/DnsOptions_AddressList;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lnet/openvpn/ovpn3/DnsOptions_AddressList;-><init>(JZ)V

    move-object v0, v2

    :goto_0
    return-object v0
.end method

.method public getDnssec()Lnet/openvpn/ovpn3/DnsServer$Security;
    .locals 2

    .line 110
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_dnssec_get(JLnet/openvpn/ovpn3/DnsServer;)I

    move-result v0

    invoke-static {v0}, Lnet/openvpn/ovpn3/DnsServer$Security;->swigToEnum(I)Lnet/openvpn/ovpn3/DnsServer$Security;

    move-result-object v0

    return-object v0
.end method

.method public getDomains()Lnet/openvpn/ovpn3/DnsOptions_DomainsList;
    .locals 4

    .line 101
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_domains_get(JLnet/openvpn/ovpn3/DnsServer;)J

    move-result-wide v0

    .line 102
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    new-instance v2, Lnet/openvpn/ovpn3/DnsOptions_DomainsList;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lnet/openvpn/ovpn3/DnsOptions_DomainsList;-><init>(JZ)V

    move-object v0, v2

    :goto_0
    return-object v0
.end method

.method public getSni()Ljava/lang/String;
    .locals 2

    .line 126
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_sni_get(JLnet/openvpn/ovpn3/DnsServer;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTransport()Lnet/openvpn/ovpn3/DnsServer$Transport;
    .locals 2

    .line 118
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_transport_get(JLnet/openvpn/ovpn3/DnsServer;)I

    move-result v0

    invoke-static {v0}, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigToEnum(I)Lnet/openvpn/ovpn3/DnsServer$Transport;

    move-result-object v0

    return-object v0
.end method

.method public parse_dnssec_value(Ljava/lang/String;)V
    .locals 2

    .line 60
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_parse_dnssec_value(JLnet/openvpn/ovpn3/DnsServer;Ljava/lang/String;)V

    .line 61
    return-void
.end method

.method public parse_transport_value(Ljava/lang/String;)V
    .locals 2

    .line 72
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_parse_transport_value(JLnet/openvpn/ovpn3/DnsServer;Ljava/lang/String;)V

    .line 73
    return-void
.end method

.method public setAddresses(Lnet/openvpn/ovpn3/DnsOptions_AddressList;)V
    .locals 6

    .line 88
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-static {p1}, Lnet/openvpn/ovpn3/DnsOptions_AddressList;->getCPtr(Lnet/openvpn/ovpn3/DnsOptions_AddressList;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_addresses_set(JLnet/openvpn/ovpn3/DnsServer;JLnet/openvpn/ovpn3/DnsOptions_AddressList;)V

    .line 89
    return-void
.end method

.method public setDnssec(Lnet/openvpn/ovpn3/DnsServer$Security;)V
    .locals 2

    .line 106
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-virtual {p1}, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValue()I

    move-result p1

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_dnssec_set(JLnet/openvpn/ovpn3/DnsServer;I)V

    .line 107
    return-void
.end method

.method public setDomains(Lnet/openvpn/ovpn3/DnsOptions_DomainsList;)V
    .locals 6

    .line 97
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-static {p1}, Lnet/openvpn/ovpn3/DnsOptions_DomainsList;->getCPtr(Lnet/openvpn/ovpn3/DnsOptions_DomainsList;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_domains_set(JLnet/openvpn/ovpn3/DnsServer;JLnet/openvpn/ovpn3/DnsOptions_DomainsList;)V

    .line 98
    return-void
.end method

.method public setSni(Ljava/lang/String;)V
    .locals 2

    .line 122
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_sni_set(JLnet/openvpn/ovpn3/DnsServer;Ljava/lang/String;)V

    .line 123
    return-void
.end method

.method public setTransport(Lnet/openvpn/ovpn3/DnsServer$Transport;)V
    .locals 2

    .line 114
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-virtual {p1}, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValue()I

    move-result p1

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_transport_set(JLnet/openvpn/ovpn3/DnsServer;I)V

    .line 115
    return-void
.end method

.method public to_string()Ljava/lang/String;
    .locals 2

    .line 84
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_to_string__SWIG_1(JLnet/openvpn/ovpn3/DnsServer;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public to_string(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 80
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_to_string__SWIG_0(JLnet/openvpn/ovpn3/DnsServer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public transport_string()Ljava/lang/String;
    .locals 2

    .line 68
    iget-wide v0, p0, Lnet/openvpn/ovpn3/DnsServer;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->DnsServer_transport_string__SWIG_1(JLnet/openvpn/ovpn3/DnsServer;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
