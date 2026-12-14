.class public interface abstract Lcom/google/android/gms/fido/fido2/api/common/Algorithm;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.3.1"


# direct methods
.method public static fromAlgoValue(I)Lcom/google/android/gms/fido/fido2/api/common/Algorithm;
    .locals 6
    .param p0, "algoValue"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/fido/fido2/api/common/COSEAlgorithmIdentifier$UnsupportedAlgorithmIdentifierException;
        }
    .end annotation

    .line 1
    nop

    .end local p0    # "algoValue":I
    sget-object v0, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->LEGACY_RS1:Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;

    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->getAlgoValue()I

    move-result v0

    if-ne p0, v0, :cond_0

    sget-object p0, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->RS1:Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;

    return-object p0

    .line 2
    :cond_0
    invoke-static {}, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->values()[Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 3
    invoke-virtual {v4}, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->getAlgoValue()I

    move-result v5

    if-ne v5, p0, :cond_1

    return-object v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 4
    :cond_2
    invoke-static {}, Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;->values()[Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;

    move-result-object v0

    array-length v1, v0

    move v3, v2

    :goto_1
    if-ge v3, v1, :cond_4

    aget-object v4, v0, v3

    .line 5
    invoke-virtual {v4}, Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;->getAlgoValue()I

    move-result v5

    if-ne v5, p0, :cond_3

    return-object v4

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 6
    :cond_4
    invoke-static {}, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;->values()[Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;

    move-result-object v0

    array-length v1, v0

    :goto_2
    if-ge v2, v1, :cond_6

    aget-object v3, v0, v2

    .line 7
    invoke-virtual {v3}, Lcom/google/android/gms/fido/fido2/api/common/AKPAlgorithm;->getAlgoValue()I

    move-result v4

    if-ne v4, p0, :cond_5

    return-object v3

    .line 8
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 7
    :cond_6
    new-instance v0, Lcom/google/android/gms/fido/fido2/api/common/COSEAlgorithmIdentifier$UnsupportedAlgorithmIdentifierException;

    .line 8
    invoke-direct {v0, p0}, Lcom/google/android/gms/fido/fido2/api/common/COSEAlgorithmIdentifier$UnsupportedAlgorithmIdentifierException;-><init>(I)V

    throw v0
.end method


# virtual methods
.method public abstract getAlgoValue()I
.end method
