.class final synthetic Lcom/google/android/gms/fido/u2f/zzd;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.3.1"

# interfaces
.implements Lcom/google/android/gms/common/api/internal/RemoteCall;


# instance fields
.field private final synthetic zza:Lcom/google/android/gms/fido/u2f/U2fApiClient;

.field private final synthetic zzb:Lcom/google/android/gms/fido/u2f/api/common/RegisterRequestParams;


# direct methods
.method synthetic constructor <init>(Lcom/google/android/gms/fido/u2f/U2fApiClient;Lcom/google/android/gms/fido/u2f/api/common/RegisterRequestParams;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/fido/u2f/zzd;->zza:Lcom/google/android/gms/fido/u2f/U2fApiClient;

    iput-object p2, p0, Lcom/google/android/gms/fido/u2f/zzd;->zzb:Lcom/google/android/gms/fido/u2f/api/common/RegisterRequestParams;

    return-void
.end method


# virtual methods
.method public final synthetic accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/fido/u2f/zzd;->zza:Lcom/google/android/gms/fido/u2f/U2fApiClient;

    check-cast p2, Lcom/google/android/gms/tasks/TaskCompletionSource;

    check-cast p1, Lcom/google/android/gms/internal/fido/zzac;

    .line 1
    new-instance v1, Lcom/google/android/gms/fido/u2f/zza;

    invoke-direct {v1, v0, p2}, Lcom/google/android/gms/fido/u2f/zza;-><init>(Lcom/google/android/gms/fido/u2f/U2fApiClient;Lcom/google/android/gms/tasks/TaskCompletionSource;)V

    .line 2
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzac;->getService()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/internal/fido/zzaa;

    iget-object p2, p0, Lcom/google/android/gms/fido/u2f/zzd;->zzb:Lcom/google/android/gms/fido/u2f/api/common/RegisterRequestParams;

    invoke-virtual {p1, v1, p2}, Lcom/google/android/gms/internal/fido/zzaa;->zzc(Lcom/google/android/gms/internal/fido/zzz;Lcom/google/android/gms/fido/u2f/api/common/RegisterRequestParams;)V

    return-void
.end method
