.class public final Lcom/google/android/gms/fido/zza;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.3.1"


# static fields
.field public static final zza:Lcom/google/android/gms/common/Feature;

.field public static final zzb:Lcom/google/android/gms/common/Feature;

.field public static final zzc:Lcom/google/android/gms/common/Feature;

.field public static final zzd:Lcom/google/android/gms/common/Feature;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 1
    new-instance v0, Lcom/google/android/gms/common/Feature;

    const-string v1, "cancel_target_direct_transfer"

    const-wide/16 v2, 0x1

    const/4 v4, 0x1

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 2
    const-string v1, "delete_credential"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 3
    const-string v1, "delete_device_public_key"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 4
    const-string v1, "get_or_generate_device_public_key"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 5
    const-string v1, "get_passkeys"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 6
    const-string v1, "update_passkey"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 7
    const-string v1, "is_user_verifying_platform_authenticator_available_for_credential"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    sput-object v0, Lcom/google/android/gms/fido/zza;->zza:Lcom/google/android/gms/common/Feature;

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 8
    const-string v1, "is_user_verifying_platform_authenticator_available"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    sput-object v0, Lcom/google/android/gms/fido/zza;->zzb:Lcom/google/android/gms/common/Feature;

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 9
    const-string v1, "privileged_api_list_credentials"

    const-wide/16 v5, 0x2

    invoke-direct {v0, v1, v5, v6, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    sput-object v0, Lcom/google/android/gms/fido/zza;->zzc:Lcom/google/android/gms/common/Feature;

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 10
    const-string v1, "start_target_direct_transfer"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 11
    const-string v1, "first_party_api_get_link_info"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 12
    const-string v1, "zero_party_api_register"

    const-wide/16 v7, 0x3

    invoke-direct {v0, v1, v7, v8, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 13
    const-string v1, "zero_party_api_sign"

    invoke-direct {v0, v1, v7, v8, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 14
    const-string v1, "zero_party_api_list_discoverable_credentials"

    invoke-direct {v0, v1, v5, v6, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 15
    const-string v1, "zero_party_api_authenticate_passkey"

    invoke-direct {v0, v1, v7, v8, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 16
    const-string v1, "zero_party_api_register_passkey"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 17
    const-string v1, "zero_party_api_register_passkey_with_sync_account"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 18
    const-string v1, "zero_party_api_get_hybrid_client_registration_pending_intent"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 19
    const-string v1, "zero_party_api_get_hybrid_client_sign_pending_intent"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 20
    const-string v1, "get_browser_hybrid_client_sign_pending_intent"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    sput-object v0, Lcom/google/android/gms/fido/zza;->zzd:Lcom/google/android/gms/common/Feature;

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 21
    const-string v1, "get_browser_hybrid_client_registration_pending_intent"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 22
    const-string v1, "privileged_authenticate_passkey"

    invoke-direct {v0, v1, v5, v6, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 23
    const-string v1, "privileged_register_passkey_with_sync_account"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 24
    const-string v1, "zero_party_api_get_privileged_hybrid_client_registration_pending_intent"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 25
    const-string v1, "zero_party_api_get_privileged_hybrid_client_sign_pending_intent"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 26
    const-string v1, "zero_party_api_get_fido_security_key_only_sign_pending_intent"

    invoke-direct {v0, v1, v5, v6, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 27
    const-string v1, "zero_party_api_get_fido_security_key_only_registration_pending_intent"

    invoke-direct {v0, v1, v5, v6, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 28
    const-string v1, "zero_party_api_get_privileged_fido_security_key_only_sign_pending_intent"

    invoke-direct {v0, v1, v5, v6, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 29
    const-string v1, "zero_party_api_get_privileged_fido_security_key_only_registration_pending_intent"

    invoke-direct {v0, v1, v5, v6, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    new-instance v0, Lcom/google/android/gms/common/Feature;

    .line 30
    const-string v1, "zero_party_api_get_hybrid_data_transfer_pending_intent"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/common/Feature;-><init>(Ljava/lang/String;JZ)V

    return-void
.end method
