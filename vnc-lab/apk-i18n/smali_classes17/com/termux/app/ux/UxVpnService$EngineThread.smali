.class final Lcom/termux/app/ux/UxVpnService$EngineThread;
.super Ljava/lang/Thread;
.source "UxVpnService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxVpnService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "EngineThread"
.end annotation


# instance fields
.field private final key:Ljava/lang/String;

.field private final pass:Ljava/lang/String;

.field private final profile:Lcom/termux/app/ux/UxVpnProfileStore$Profile;

.field final synthetic this$0:Lcom/termux/app/ux/UxVpnService;

.field private final user:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnService;Lcom/termux/app/ux/UxVpnProfileStore$Profile;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    .line 126
    const-string p1, "ux-ovpn3-engine"

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    .line 127
    iput-object p2, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->profile:Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    .line 128
    iput-object p3, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->user:Ljava/lang/String;

    .line 129
    iput-object p4, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->pass:Ljava/lang/String;

    .line 130
    iput-object p5, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->key:Ljava/lang/String;

    .line 131
    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 135
    nop

    .line 137
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Lcom/termux/app/ux/UxOvpn3Client;

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->profile:Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->profile:Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    iget-object v5, v0, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->config:Ljava/lang/String;

    iget-object v6, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->user:Ljava/lang/String;

    iget-object v7, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->pass:Ljava/lang/String;

    iget-object v8, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->key:Ljava/lang/String;

    invoke-direct/range {v2 .. v8}, Lcom/termux/app/ux/UxOvpn3Client;-><init>(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 139
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxVpnService;->access$002(Lcom/termux/app/ux/UxVpnService;Lcom/termux/app/ux/UxOvpn3Client;)Lcom/termux/app/ux/UxOvpn3Client;

    .line 140
    invoke-virtual {v2}, Lcom/termux/app/ux/UxOvpn3Client;->prepare()Z

    move-result v0

    if-nez v0, :cond_2

    .line 141
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$100(Lcom/termux/app/ux/UxVpnService;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 142
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxOvpn3Client;->getPrepareError()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/termux/app/ux/UxVpnService;->engineFailure(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 156
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$000(Lcom/termux/app/ux/UxVpnService;)Lcom/termux/app/ux/UxOvpn3Client;

    move-result-object v0

    if-ne v0, v2, :cond_1

    .line 157
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxVpnService;->access$002(Lcom/termux/app/ux/UxVpnService;Lcom/termux/app/ux/UxOvpn3Client;)Lcom/termux/app/ux/UxOvpn3Client;

    .line 144
    :cond_1
    return-void

    .line 146
    :cond_2
    :try_start_2
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$100(Lcom/termux/app/ux/UxVpnService;)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_4

    .line 156
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$000(Lcom/termux/app/ux/UxVpnService;)Lcom/termux/app/ux/UxOvpn3Client;

    move-result-object v0

    if-ne v0, v2, :cond_3

    .line 157
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxVpnService;->access$002(Lcom/termux/app/ux/UxVpnService;Lcom/termux/app/ux/UxOvpn3Client;)Lcom/termux/app/ux/UxOvpn3Client;

    .line 147
    :cond_3
    return-void

    .line 149
    :cond_4
    :try_start_3
    invoke-virtual {v2}, Lcom/termux/app/ux/UxOvpn3Client;->runSession()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 156
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$000(Lcom/termux/app/ux/UxVpnService;)Lcom/termux/app/ux/UxOvpn3Client;

    move-result-object v0

    if-ne v0, v2, :cond_7

    .line 157
    goto :goto_2

    .line 150
    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v2, v1

    .line 151
    :goto_0
    :try_start_4
    iget-object v3, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v3}, Lcom/termux/app/ux/UxVpnService;->access$100(Lcom/termux/app/ux/UxVpnService;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 152
    iget-object v3, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "OpenVPN 3 \u542f\u52a8\u5931\u8d25: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 153
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_5

    const-string v0, ""

    goto :goto_1

    :cond_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 152
    invoke-virtual {v3, v0}, Lcom/termux/app/ux/UxVpnService;->engineFailure(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 156
    :cond_6
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$000(Lcom/termux/app/ux/UxVpnService;)Lcom/termux/app/ux/UxOvpn3Client;

    move-result-object v0

    if-ne v0, v2, :cond_7

    .line 157
    :goto_2
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxVpnService;->access$002(Lcom/termux/app/ux/UxVpnService;Lcom/termux/app/ux/UxOvpn3Client;)Lcom/termux/app/ux/UxOvpn3Client;

    .line 160
    :cond_7
    return-void

    .line 156
    :catchall_2
    move-exception v0

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v3}, Lcom/termux/app/ux/UxVpnService;->access$000(Lcom/termux/app/ux/UxVpnService;)Lcom/termux/app/ux/UxOvpn3Client;

    move-result-object v3

    if-ne v3, v2, :cond_8

    .line 157
    iget-object v2, p0, Lcom/termux/app/ux/UxVpnService$EngineThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v2, v1}, Lcom/termux/app/ux/UxVpnService;->access$002(Lcom/termux/app/ux/UxVpnService;Lcom/termux/app/ux/UxOvpn3Client;)Lcom/termux/app/ux/UxOvpn3Client;

    .line 159
    :cond_8
    throw v0
.end method
