.class final synthetic Lcom/google/android/gms/fido/fido2/zzv;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.3.1"

# interfaces
.implements Lcom/google/android/gms/common/api/internal/RemoteCall;


# instance fields
.field private final synthetic zza:Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;

.field private final synthetic zzb:Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions;


# direct methods
.method synthetic constructor <init>(Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/fido/fido2/zzv;->zza:Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;

    iput-object p2, p0, Lcom/google/android/gms/fido/fido2/zzv;->zzb:Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions;

    return-void
.end method


# virtual methods
.method public final synthetic accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/fido/fido2/zzv;->zza:Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;

    check-cast p2, Lcom/google/android/gms/tasks/TaskCompletionSource;

    check-cast p1, Lcom/google/android/gms/internal/fido/zzo;

    .line 1
    new-instance v1, Lcom/google/android/gms/fido/fido2/zzk;

    invoke-direct {v1, v0, p2}, Lcom/google/android/gms/fido/fido2/zzk;-><init>(Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;Lcom/google/android/gms/tasks/TaskCompletionSource;)V

    .line 2
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzo;->getService()Landroid/os/IInterface;

    move-result-object p2

    check-cast p2, Lcom/google/android/gms/internal/fido/zzr;

    .line 3
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzo;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/internal/fido/zzaj;->zza(Landroid/content/Context;)Lcom/google/android/gms/common/api/ApiMetadata;

    move-result-object p1

    iget-object v0, p0, Lcom/google/android/gms/fido/fido2/zzv;->zzb:Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions;

    .line 4
    invoke-virtual {p2, v1, v0, p1}, Lcom/google/android/gms/internal/fido/zzr;->zzc(Lcom/google/android/gms/internal/fido/zzq;Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions;Lcom/google/android/gms/common/api/ApiMetadata;)V

    return-void
.end method
