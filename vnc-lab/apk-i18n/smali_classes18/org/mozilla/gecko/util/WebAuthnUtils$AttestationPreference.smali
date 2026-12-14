.class public final enum Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;
.super Ljava/lang/Enum;
.source "WebAuthnUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/WebAuthnUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AttestationPreference"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

.field public static final enum DIRECT:Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

.field public static final enum INDIRECT:Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

.field public static final enum NONE:Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;


# direct methods
.method private static synthetic $values()[Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;
    .locals 3

    .line 31
    sget-object v0, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;->NONE:Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

    sget-object v1, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;->INDIRECT:Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

    sget-object v2, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;->DIRECT:Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

    filled-new-array {v0, v1, v2}, [Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 32
    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;->NONE:Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

    .line 33
    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

    const-string v1, "INDIRECT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;->INDIRECT:Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

    .line 34
    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

    const-string v1, "DIRECT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;->DIRECT:Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

    .line 31
    invoke-static {}, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;->$values()[Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;->$VALUES:[Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 31
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 31
    const-class v0, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

    return-object p0
.end method

.method public static values()[Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;
    .locals 1

    .line 31
    sget-object v0, Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;->$VALUES:[Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

    invoke-virtual {v0}, [Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;

    return-object v0
.end method
