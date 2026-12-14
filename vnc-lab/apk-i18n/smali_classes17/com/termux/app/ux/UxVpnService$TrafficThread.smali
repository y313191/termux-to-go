.class final Lcom/termux/app/ux/UxVpnService$TrafficThread;
.super Ljava/lang/Thread;
.source "UxVpnService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxVpnService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "TrafficThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxVpnService;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnService;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnService$TrafficThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    .line 165
    const-string p1, "ux-ovpn3-traffic"

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    .line 166
    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 170
    nop

    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$TrafficThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$100(Lcom/termux/app/ux/UxVpnService;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 171
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$TrafficThread;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$000(Lcom/termux/app/ux/UxVpnService;)Lcom/termux/app/ux/UxOvpn3Client;

    move-result-object v0

    .line 172
    if-nez v0, :cond_0

    .line 173
    goto :goto_1

    .line 175
    :cond_0
    invoke-virtual {v0}, Lcom/termux/app/ux/UxOvpn3Client;->pollTraffic()V

    .line 177
    const-wide/16 v0, 0x3e8

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 180
    nop

    .line 181
    goto :goto_0

    .line 178
    :catch_0
    move-exception v0

    .line 179
    nop

    .line 182
    :cond_1
    :goto_1
    return-void
.end method
