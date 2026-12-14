.class public final enum Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;
.super Ljava/lang/Enum;
.source "com.google.android.gms:play-services-fido@@21.3.1"

# interfaces
.implements Lcom/google/android/gms/fido/fido2/api/common/Algorithm;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;",
        ">;",
        "Lcom/google/android/gms/fido/fido2/api/common/Algorithm;"
    }
.end annotation


# static fields
.field public static final enum ML_DSA_44:Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

.field public static final enum ML_DSA_65:Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

.field public static final enum ML_DSA_87:Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

.field private static final synthetic zzb:[Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;


# instance fields
.field private final zza:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

    const/4 v1, 0x0

    const/16 v2, -0x30

    const-string v3, "ML_DSA_44"

    invoke-direct {v0, v3, v1, v2}, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;->ML_DSA_44:Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

    new-instance v0, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

    .line 2
    const-string v1, "ML_DSA_65"

    const/4 v2, 0x1

    const/16 v3, -0x31

    invoke-direct {v0, v1, v2, v3}, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;->ML_DSA_65:Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

    new-instance v0, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

    .line 3
    const-string v1, "ML_DSA_87"

    const/4 v2, 0x2

    const/16 v3, -0x32

    invoke-direct {v0, v1, v2, v3}, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;->ML_DSA_87:Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

    sget-object v0, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;->ML_DSA_44:Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

    sget-object v1, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;->ML_DSA_65:Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;->ML_DSA_87:Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

    filled-new-array {v0, v1, v2}, [Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;->zzb:[Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;->zza:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1
    const-class v0, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

    .end local p0    # "name":Ljava/lang/String;
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

    return-object p0
.end method

.method public static values()[Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;
    .locals 1

    .line 1
    sget-object v0, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;->zzb:[Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

    invoke-virtual {v0}, [Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

    return-object v0
.end method


# virtual methods
.method public getAlgoValue()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;->zza:I

    return v0
.end method
