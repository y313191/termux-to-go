.class public final synthetic Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;

.field public final synthetic f$1:Landroid/os/IBinder;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;Landroid/os/IBinder;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;

    iput-object p2, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding$$ExternalSyntheticLambda1;->f$1:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;

    iget-object v1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding$$ExternalSyntheticLambda1;->f$1:Landroid/os/IBinder;

    invoke-static {v0, v1}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;->$r8$lambda$6979CLCQbET99uL9oR_zf7KTqgo(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;Landroid/os/IBinder;)V

    return-void
.end method
