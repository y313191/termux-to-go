.class Lcom/termux/app/ux/vnc/CapabilityInfo;
.super Ljava/lang/Object;
.source "CapabilityInfo.java"


# instance fields
.field protected code:I

.field protected description:Ljava/lang/String;

.field protected enabled:Z

.field protected nameSignature:Ljava/lang/String;

.field protected vendorSignature:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "code"    # I
    .param p2, "vendorSignature"    # Ljava/lang/String;
    .param p3, "nameSignature"    # Ljava/lang/String;
    .param p4, "description"    # Ljava/lang/String;

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput p1, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->code:I

    .line 35
    iput-object p2, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->vendorSignature:Ljava/lang/String;

    .line 36
    iput-object p3, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->nameSignature:Ljava/lang/String;

    .line 37
    iput-object p4, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->description:Ljava/lang/String;

    .line 38
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->enabled:Z

    .line 39
    return-void
.end method

.method public constructor <init>(I[B[B)V
    .locals 1
    .param p1, "code"    # I
    .param p2, "vendorSignature"    # [B
    .param p3, "nameSignature"    # [B

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput p1, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->code:I

    .line 45
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p2}, Ljava/lang/String;-><init>([B)V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->vendorSignature:Ljava/lang/String;

    .line 46
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p3}, Ljava/lang/String;-><init>([B)V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->nameSignature:Ljava/lang/String;

    .line 47
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->description:Ljava/lang/String;

    .line 48
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->enabled:Z

    .line 49
    return-void
.end method


# virtual methods
.method public enable()V
    .locals 1

    .line 64
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->enabled:Z

    .line 65
    return-void
.end method

.method public enableIfEquals(Lcom/termux/app/ux/vnc/CapabilityInfo;)Z
    .locals 1
    .param p1, "other"    # Lcom/termux/app/ux/vnc/CapabilityInfo;

    .line 74
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/vnc/CapabilityInfo;->equals(Lcom/termux/app/ux/vnc/CapabilityInfo;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 75
    invoke-virtual {p0}, Lcom/termux/app/ux/vnc/CapabilityInfo;->enable()V

    .line 77
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/vnc/CapabilityInfo;->isEnabled()Z

    move-result v0

    return v0
.end method

.method public equals(Lcom/termux/app/ux/vnc/CapabilityInfo;)Z
    .locals 2
    .param p1, "other"    # Lcom/termux/app/ux/vnc/CapabilityInfo;

    .line 68
    if-eqz p1, :cond_0

    iget v0, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->code:I

    iget v1, p1, Lcom/termux/app/ux/vnc/CapabilityInfo;->code:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->vendorSignature:Ljava/lang/String;

    iget-object v1, p1, Lcom/termux/app/ux/vnc/CapabilityInfo;->vendorSignature:Ljava/lang/String;

    .line 69
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->nameSignature:Ljava/lang/String;

    iget-object v1, p1, Lcom/termux/app/ux/vnc/CapabilityInfo;->nameSignature:Ljava/lang/String;

    .line 70
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 68
    :goto_0
    return v0
.end method

.method public getCode()I
    .locals 1

    .line 52
    iget v0, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->code:I

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->description:Ljava/lang/String;

    return-object v0
.end method

.method public isEnabled()Z
    .locals 1

    .line 60
    iget-boolean v0, p0, Lcom/termux/app/ux/vnc/CapabilityInfo;->enabled:Z

    return v0
.end method
