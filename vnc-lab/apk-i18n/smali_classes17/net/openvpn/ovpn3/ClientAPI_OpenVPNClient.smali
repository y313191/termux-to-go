.class public Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;
.super Lnet/openvpn/ovpn3/ClientAPI_TunBuilderBase;
.source "ClientAPI_OpenVPNClient.java"

# interfaces
.implements Lnet/openvpn/ovpn3/LogReceiverSwigInterface;


# instance fields
.field private transient swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 72
    invoke-static {}, Lnet/openvpn/ovpn3/ovpncliJNI;->new_ClientAPI_OpenVPNClient()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;-><init>(JZ)V

    .line 73
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {p0, v0, v1, v2, v2}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_director_connect(Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;JZZ)V

    .line 74
    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 2

    .line 15
    invoke-static {p1, p2}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_SWIGUpcast(J)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p3}, Lnet/openvpn/ovpn3/ClientAPI_TunBuilderBase;-><init>(JZ)V

    .line 16
    iput-wide p1, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    .line 17
    return-void
.end method

.method protected static getCPtr(Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;)J
    .locals 2

    .line 20
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    :goto_0
    return-wide v0
.end method

.method public static stats_n()I
    .locals 1

    .line 121
    invoke-static {}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_stats_n()I

    move-result v0

    return v0
.end method

.method public static stats_name(I)Ljava/lang/String;
    .locals 0

    .line 125
    invoke-static {p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_stats_name(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected static swigRelease(Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;)J
    .locals 3

    .line 24
    nop

    .line 25
    if-eqz p0, :cond_1

    .line 26
    iget-boolean v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 28
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    .line 29
    const/4 v2, 0x0

    iput-boolean v2, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCMemOwn:Z

    .line 30
    invoke-virtual {p0}, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->delete()V

    goto :goto_0

    .line 27
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Cannot release ownership as memory is not owned"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 25
    :cond_1
    const-wide/16 v0, 0x0

    .line 32
    :goto_0
    return-wide v0
.end method


# virtual methods
.method public LogReceiverSwigInterface_GetInterfaceCPtr()J
    .locals 2

    .line 52
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v0, v1}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_LogReceiverSwigInterface_GetInterfaceCPtr(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public acc_event(Lnet/openvpn/ovpn3/ClientAPI_AppCustomControlMessageEvent;)V
    .locals 6

    .line 169
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {p1}, Lnet/openvpn/ovpn3/ClientAPI_AppCustomControlMessageEvent;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_AppCustomControlMessageEvent;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_acc_event(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;JLnet/openvpn/ovpn3/ClientAPI_AppCustomControlMessageEvent;)V

    .line 170
    return-void
.end method

.method public clock_tick()V
    .locals 2

    .line 193
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;

    if-ne v0, v1, :cond_0

    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_clock_tick(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;)V

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_clock_tickSwigExplicitClientAPI_OpenVPNClient(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;)V

    .line 194
    :goto_0
    return-void
.end method

.method public connect()Lnet/openvpn/ovpn3/ClientAPI_Status;
    .locals 4

    .line 89
    new-instance v0, Lnet/openvpn/ovpn3/ClientAPI_Status;

    iget-wide v1, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_connect(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lnet/openvpn/ovpn3/ClientAPI_Status;-><init>(JZ)V

    return-object v0
.end method

.method public connection_info()Lnet/openvpn/ovpn3/ClientAPI_ConnectionInfo;
    .locals 4

    .line 93
    new-instance v0, Lnet/openvpn/ovpn3/ClientAPI_ConnectionInfo;

    iget-wide v1, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_connection_info(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lnet/openvpn/ovpn3/ClientAPI_ConnectionInfo;-><init>(JZ)V

    return-object v0
.end method

.method public declared-synchronized delete()V
    .locals 4

    monitor-enter p0

    .line 41
    :try_start_0
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 42
    iget-boolean v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 43
    const/4 v0, 0x0

    iput-boolean v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCMemOwn:Z

    .line 44
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v0, v1}, Lnet/openvpn/ovpn3/ovpncliJNI;->delete_ClientAPI_OpenVPNClient(J)V

    .line 46
    :cond_0
    iput-wide v2, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    .line 48
    :cond_1
    invoke-super {p0}, Lnet/openvpn/ovpn3/ClientAPI_TunBuilderBase;->delete()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    monitor-exit p0

    return-void

    .line 40
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public eval_config(Lnet/openvpn/ovpn3/ClientAPI_Config;)Lnet/openvpn/ovpn3/ClientAPI_EvalConfig;
    .locals 7

    .line 77
    new-instance v0, Lnet/openvpn/ovpn3/ClientAPI_EvalConfig;

    iget-wide v1, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {p1}, Lnet/openvpn/ovpn3/ClientAPI_Config;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_Config;)J

    move-result-wide v4

    move-object v3, p0

    move-object v6, p1

    invoke-static/range {v1 .. v6}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_eval_config(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;JLnet/openvpn/ovpn3/ClientAPI_Config;)J

    move-result-wide v1

    const/4 p1, 0x1

    invoke-direct {v0, v1, v2, p1}, Lnet/openvpn/ovpn3/ClientAPI_EvalConfig;-><init>(JZ)V

    return-object v0
.end method

.method public event(Lnet/openvpn/ovpn3/ClientAPI_Event;)V
    .locals 6

    .line 165
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {p1}, Lnet/openvpn/ovpn3/ClientAPI_Event;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_Event;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_event(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;JLnet/openvpn/ovpn3/ClientAPI_Event;)V

    .line 166
    return-void
.end method

.method public external_pki_cert_request(Lnet/openvpn/ovpn3/ClientAPI_ExternalPKICertRequest;)V
    .locals 6

    .line 177
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {p1}, Lnet/openvpn/ovpn3/ClientAPI_ExternalPKICertRequest;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_ExternalPKICertRequest;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_external_pki_cert_request(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;JLnet/openvpn/ovpn3/ClientAPI_ExternalPKICertRequest;)V

    .line 178
    return-void
.end method

.method public external_pki_sign_request(Lnet/openvpn/ovpn3/ClientAPI_ExternalPKISignRequest;)V
    .locals 6

    .line 181
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {p1}, Lnet/openvpn/ovpn3/ClientAPI_ExternalPKISignRequest;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_ExternalPKISignRequest;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_external_pki_sign_request(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;JLnet/openvpn/ovpn3/ClientAPI_ExternalPKISignRequest;)V

    .line 182
    return-void
.end method

.method protected finalize()V
    .locals 0

    .line 37
    invoke-virtual {p0}, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->delete()V

    .line 38
    return-void
.end method

.method public log(Lnet/openvpn/ovpn3/ClientAPI_LogInfo;)V
    .locals 6

    .line 173
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {p1}, Lnet/openvpn/ovpn3/ClientAPI_LogInfo;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_LogInfo;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_log(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;JLnet/openvpn/ovpn3/ClientAPI_LogInfo;)V

    .line 174
    return-void
.end method

.method public pause(Ljava/lang/String;)V
    .locals 2

    .line 105
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_pause(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;Ljava/lang/String;)V

    .line 106
    return-void
.end method

.method public pause_on_connection_timeout()Z
    .locals 2

    .line 117
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_pause_on_connection_timeout(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;)Z

    move-result v0

    return v0
.end method

.method public post_cc_msg(Ljava/lang/String;)V
    .locals 2

    .line 145
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_post_cc_msg(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;Ljava/lang/String;)V

    .line 146
    return-void
.end method

.method public provide_creds(Lnet/openvpn/ovpn3/ClientAPI_ProvideCreds;)Lnet/openvpn/ovpn3/ClientAPI_Status;
    .locals 7

    .line 81
    new-instance v0, Lnet/openvpn/ovpn3/ClientAPI_Status;

    iget-wide v1, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {p1}, Lnet/openvpn/ovpn3/ClientAPI_ProvideCreds;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_ProvideCreds;)J

    move-result-wide v4

    move-object v3, p0

    move-object v6, p1

    invoke-static/range {v1 .. v6}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_provide_creds(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;JLnet/openvpn/ovpn3/ClientAPI_ProvideCreds;)J

    move-result-wide v1

    const/4 p1, 0x1

    invoke-direct {v0, v1, v2, p1}, Lnet/openvpn/ovpn3/ClientAPI_Status;-><init>(JZ)V

    return-object v0
.end method

.method public reconnect(I)V
    .locals 2

    .line 113
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_reconnect(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;I)V

    .line 114
    return-void
.end method

.method public remote_override(Lnet/openvpn/ovpn3/ClientAPI_RemoteOverride;)V
    .locals 13

    .line 189
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;

    if-ne v0, v1, :cond_0

    iget-wide v2, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {p1}, Lnet/openvpn/ovpn3/ClientAPI_RemoteOverride;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_RemoteOverride;)J

    move-result-wide v5

    move-object v4, p0

    move-object v7, p1

    invoke-static/range {v2 .. v7}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_remote_override(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;JLnet/openvpn/ovpn3/ClientAPI_RemoteOverride;)V

    goto :goto_0

    :cond_0
    move-object v4, p0

    move-object v7, p1

    move-object v12, v7

    iget-wide v7, v4, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v12}, Lnet/openvpn/ovpn3/ClientAPI_RemoteOverride;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_RemoteOverride;)J

    move-result-wide v10

    move-object v9, v4

    invoke-static/range {v7 .. v12}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_remote_overrideSwigExplicitClientAPI_OpenVPNClient(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;JLnet/openvpn/ovpn3/ClientAPI_RemoteOverride;)V

    .line 190
    :goto_0
    return-void
.end method

.method public remote_override_enabled()Z
    .locals 2

    .line 185
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;

    if-ne v0, v1, :cond_0

    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_remote_override_enabled(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;)Z

    move-result v0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_remote_override_enabledSwigExplicitClientAPI_OpenVPNClient(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;)Z

    move-result v0

    :goto_0
    return v0
.end method

.method public resume()V
    .locals 2

    .line 109
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_resume(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;)V

    .line 110
    return-void
.end method

.method public send_app_control_channel_msg(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 149
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_send_app_control_channel_msg(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    return-void
.end method

.method public session_token(Lnet/openvpn/ovpn3/ClientAPI_SessionToken;)Z
    .locals 6

    .line 97
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {p1}, Lnet/openvpn/ovpn3/ClientAPI_SessionToken;->getCPtr(Lnet/openvpn/ovpn3/ClientAPI_SessionToken;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_session_token(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;JLnet/openvpn/ovpn3/ClientAPI_SessionToken;)Z

    move-result p1

    return p1
.end method

.method public socket_protect(ILjava/lang/String;Z)Z
    .locals 8

    .line 85
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;

    if-ne v0, v1, :cond_0

    iget-wide v2, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    move-object v4, p0

    move v5, p1

    move-object v6, p2

    move v7, p3

    invoke-static/range {v2 .. v7}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_socket_protect(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;ILjava/lang/String;Z)Z

    move-result p1

    move-object v2, v4

    goto :goto_0

    :cond_0
    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move v5, p3

    iget-wide v0, v2, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static/range {v0 .. v5}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_socket_protectSwigExplicitClientAPI_OpenVPNClient(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;ILjava/lang/String;Z)Z

    move-result p1

    :goto_0
    return p1
.end method

.method public start_cert_check(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 157
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_start_cert_check__SWIG_1(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    return-void
.end method

.method public start_cert_check(Ljava/lang/String;Ljava/lang/String;Lnet/openvpn/ovpn3/SWIGTYPE_p_std__optionalT_std__string_const_t;)V
    .locals 7

    .line 153
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {p3}, Lnet/openvpn/ovpn3/SWIGTYPE_p_std__optionalT_std__string_const_t;->getCPtr(Lnet/openvpn/ovpn3/SWIGTYPE_p_std__optionalT_std__string_const_t;)J

    move-result-wide v5

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    invoke-static/range {v0 .. v6}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_start_cert_check__SWIG_0(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;Ljava/lang/String;Ljava/lang/String;J)V

    .line 154
    return-void
.end method

.method public start_cert_check_epki(Ljava/lang/String;Lnet/openvpn/ovpn3/SWIGTYPE_p_std__optionalT_std__string_const_t;)V
    .locals 6

    .line 161
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {p2}, Lnet/openvpn/ovpn3/SWIGTYPE_p_std__optionalT_std__string_const_t;->getCPtr(Lnet/openvpn/ovpn3/SWIGTYPE_p_std__optionalT_std__string_const_t;)J

    move-result-wide v4

    move-object v2, p0

    move-object v3, p1

    invoke-static/range {v0 .. v5}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_start_cert_check_epki(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;Ljava/lang/String;J)V

    .line 162
    return-void
.end method

.method public stats_bundle()Lnet/openvpn/ovpn3/ClientAPI_LLVector;
    .locals 4

    .line 133
    new-instance v0, Lnet/openvpn/ovpn3/ClientAPI_LLVector;

    iget-wide v1, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_stats_bundle(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lnet/openvpn/ovpn3/ClientAPI_LLVector;-><init>(JZ)V

    return-object v0
.end method

.method public stats_value(I)J
    .locals 2

    .line 129
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_stats_value(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;I)J

    move-result-wide v0

    return-wide v0
.end method

.method public stop()V
    .locals 2

    .line 101
    iget-wide v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_stop(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;)V

    .line 102
    return-void
.end method

.method protected swigDirectorDisconnect()V
    .locals 1

    .line 56
    const/4 v0, 0x0

    iput-boolean v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCMemOwn:Z

    .line 57
    invoke-virtual {p0}, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->delete()V

    .line 58
    return-void
.end method

.method public swigReleaseOwnership()V
    .locals 3

    .line 61
    const/4 v0, 0x0

    iput-boolean v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCMemOwn:Z

    .line 62
    iget-wide v1, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {p0, v1, v2, v0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_change_ownership(Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;JZ)V

    .line 63
    return-void
.end method

.method public swigTakeOwnership()V
    .locals 3

    .line 66
    const/4 v0, 0x1

    iput-boolean v0, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCMemOwn:Z

    .line 67
    iget-wide v1, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {p0, v1, v2, v0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_change_ownership(Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;JZ)V

    .line 68
    return-void
.end method

.method public transport_stats()Lnet/openvpn/ovpn3/ClientAPI_TransportStats;
    .locals 4

    .line 141
    new-instance v0, Lnet/openvpn/ovpn3/ClientAPI_TransportStats;

    iget-wide v1, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_transport_stats(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lnet/openvpn/ovpn3/ClientAPI_TransportStats;-><init>(JZ)V

    return-object v0
.end method

.method public tun_stats()Lnet/openvpn/ovpn3/ClientAPI_InterfaceStats;
    .locals 4

    .line 137
    new-instance v0, Lnet/openvpn/ovpn3/ClientAPI_InterfaceStats;

    iget-wide v1, p0, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;->swigCPtr:J

    invoke-static {v1, v2, p0}, Lnet/openvpn/ovpn3/ovpncliJNI;->ClientAPI_OpenVPNClient_tun_stats(JLnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lnet/openvpn/ovpn3/ClientAPI_InterfaceStats;-><init>(JZ)V

    return-object v0
.end method
