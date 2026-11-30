.class Lcom/termux/app/ux/vnc/CapsContainer;
.super Ljava/lang/Object;
.source "CapsContainer.java"


# instance fields
.field protected infoMap:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/Integer;",
            "Lcom/termux/app/ux/vnc/CapabilityInfo;",
            ">;"
        }
    .end annotation
.end field

.field protected orderedList:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/Hashtable;

    const/16 v1, 0x40

    const/high16 v2, 0x3e800000    # 0.25f

    invoke-direct {v0, v1, v2}, Ljava/util/Hashtable;-><init>(IF)V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/CapsContainer;->infoMap:Ljava/util/Hashtable;

    .line 35
    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x20

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Ljava/util/Vector;-><init>(II)V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/CapsContainer;->orderedList:Ljava/util/Vector;

    .line 36
    return-void
.end method


# virtual methods
.method public add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "code"    # I
    .param p2, "vendor"    # Ljava/lang/String;
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "desc"    # Ljava/lang/String;

    .line 44
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    .line 45
    .local v0, "key":Ljava/lang/Integer;
    iget-object v1, p0, Lcom/termux/app/ux/vnc/CapsContainer;->infoMap:Ljava/util/Hashtable;

    new-instance v2, Lcom/termux/app/ux/vnc/CapabilityInfo;

    invoke-direct {v2, p1, p2, p3, p4}, Lcom/termux/app/ux/vnc/CapabilityInfo;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    return-void
.end method

.method public add(Lcom/termux/app/ux/vnc/CapabilityInfo;)V
    .locals 2
    .param p1, "capinfo"    # Lcom/termux/app/ux/vnc/CapabilityInfo;

    .line 39
    new-instance v0, Ljava/lang/Integer;

    invoke-virtual {p1}, Lcom/termux/app/ux/vnc/CapabilityInfo;->getCode()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    .line 40
    .local v0, "key":Ljava/lang/Integer;
    iget-object v1, p0, Lcom/termux/app/ux/vnc/CapsContainer;->infoMap:Ljava/util/Hashtable;

    invoke-virtual {v1, v0, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    return-void
.end method

.method public enable(Lcom/termux/app/ux/vnc/CapabilityInfo;)Z
    .locals 4
    .param p1, "other"    # Lcom/termux/app/ux/vnc/CapabilityInfo;

    .line 65
    new-instance v0, Ljava/lang/Integer;

    invoke-virtual {p1}, Lcom/termux/app/ux/vnc/CapabilityInfo;->getCode()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    .line 66
    .local v0, "key":Ljava/lang/Integer;
    iget-object v1, p0, Lcom/termux/app/ux/vnc/CapsContainer;->infoMap:Ljava/util/Hashtable;

    invoke-virtual {v1, v0}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/vnc/CapabilityInfo;

    .line 67
    .local v1, "capinfo":Lcom/termux/app/ux/vnc/CapabilityInfo;
    if-nez v1, :cond_0

    .line 68
    const/4 v2, 0x0

    return v2

    .line 70
    :cond_0
    invoke-virtual {v1, p1}, Lcom/termux/app/ux/vnc/CapabilityInfo;->enableIfEquals(Lcom/termux/app/ux/vnc/CapabilityInfo;)Z

    move-result v2

    .line 71
    .local v2, "enabled":Z
    if-eqz v2, :cond_1

    .line 72
    iget-object v3, p0, Lcom/termux/app/ux/vnc/CapsContainer;->orderedList:Ljava/util/Vector;

    invoke-virtual {v3, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 74
    :cond_1
    return v2
.end method

.method public getByOrder(I)I
    .locals 2
    .param p1, "idx"    # I

    .line 92
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/vnc/CapsContainer;->orderedList:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 95
    .local v0, "code":I
    goto :goto_0

    .line 93
    .end local v0    # "code":I
    :catch_0
    move-exception v0

    .line 94
    .local v0, "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    const/4 v1, 0x0

    move v0, v1

    .line 96
    .local v0, "code":I
    :goto_0
    return v0
.end method

.method public getDescription(I)Ljava/lang/String;
    .locals 2
    .param p1, "code"    # I

    .line 57
    iget-object v0, p0, Lcom/termux/app/ux/vnc/CapsContainer;->infoMap:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/vnc/CapabilityInfo;

    .line 58
    .local v0, "capinfo":Lcom/termux/app/ux/vnc/CapabilityInfo;
    if-nez v0, :cond_0

    .line 59
    const/4 v1, 0x0

    return-object v1

    .line 61
    :cond_0
    invoke-virtual {v0}, Lcom/termux/app/ux/vnc/CapabilityInfo;->getDescription()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public getInfo(I)Lcom/termux/app/ux/vnc/CapabilityInfo;
    .locals 2
    .param p1, "code"    # I

    .line 53
    iget-object v0, p0, Lcom/termux/app/ux/vnc/CapsContainer;->infoMap:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/vnc/CapabilityInfo;

    return-object v0
.end method

.method public isEnabled(I)Z
    .locals 2
    .param p1, "code"    # I

    .line 78
    iget-object v0, p0, Lcom/termux/app/ux/vnc/CapsContainer;->infoMap:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/vnc/CapabilityInfo;

    .line 79
    .local v0, "capinfo":Lcom/termux/app/ux/vnc/CapabilityInfo;
    if-nez v0, :cond_0

    .line 80
    const/4 v1, 0x0

    return v1

    .line 82
    :cond_0
    invoke-virtual {v0}, Lcom/termux/app/ux/vnc/CapabilityInfo;->isEnabled()Z

    move-result v1

    return v1
.end method

.method public isKnown(I)Z
    .locals 2
    .param p1, "code"    # I

    .line 49
    iget-object v0, p0, Lcom/termux/app/ux/vnc/CapsContainer;->infoMap:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public numEnabled()I
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/termux/app/ux/vnc/CapsContainer;->orderedList:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method
