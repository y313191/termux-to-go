.class Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$IsolatedGmpBindDelegate;
.super Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$DefaultBindDelegate;
.source "ServiceAllocator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IsolatedGmpBindDelegate"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;


# direct methods
.method private constructor <init>(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 124
    iput-object p1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$IsolatedGmpBindDelegate;->this$0:Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$DefaultBindDelegate;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$DefaultBindDelegate-IA;)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$IsolatedGmpBindDelegate-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$IsolatedGmpBindDelegate;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)V

    return-void
.end method


# virtual methods
.method public getServiceName()Ljava/lang/String;
    .locals 1

    .line 127
    invoke-static {}, Lorg/mozilla/gecko/process/ServiceUtils;->buildIsolatedGmpSvcName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
