.class public final enum Lorg/mozilla/geckoview/SlowScriptResponse;
.super Ljava/lang/Enum;
.source "SlowScriptResponse.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/geckoview/SlowScriptResponse;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/geckoview/SlowScriptResponse;

.field public static final enum CONTINUE:Lorg/mozilla/geckoview/SlowScriptResponse;

.field public static final enum STOP:Lorg/mozilla/geckoview/SlowScriptResponse;


# direct methods
.method private static synthetic $values()[Lorg/mozilla/geckoview/SlowScriptResponse;
    .locals 2

    .line 14
    sget-object v0, Lorg/mozilla/geckoview/SlowScriptResponse;->STOP:Lorg/mozilla/geckoview/SlowScriptResponse;

    sget-object v1, Lorg/mozilla/geckoview/SlowScriptResponse;->CONTINUE:Lorg/mozilla/geckoview/SlowScriptResponse;

    filled-new-array {v0, v1}, [Lorg/mozilla/geckoview/SlowScriptResponse;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 17
    new-instance v0, Lorg/mozilla/geckoview/SlowScriptResponse;

    const-string v1, "STOP"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/geckoview/SlowScriptResponse;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/geckoview/SlowScriptResponse;->STOP:Lorg/mozilla/geckoview/SlowScriptResponse;

    .line 19
    new-instance v0, Lorg/mozilla/geckoview/SlowScriptResponse;

    const-string v1, "CONTINUE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/mozilla/geckoview/SlowScriptResponse;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/geckoview/SlowScriptResponse;->CONTINUE:Lorg/mozilla/geckoview/SlowScriptResponse;

    .line 14
    invoke-static {}, Lorg/mozilla/geckoview/SlowScriptResponse;->$values()[Lorg/mozilla/geckoview/SlowScriptResponse;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/SlowScriptResponse;->$VALUES:[Lorg/mozilla/geckoview/SlowScriptResponse;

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

    .line 15
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/geckoview/SlowScriptResponse;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 14
    const-class v0, Lorg/mozilla/geckoview/SlowScriptResponse;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/mozilla/geckoview/SlowScriptResponse;

    return-object p0
.end method

.method public static values()[Lorg/mozilla/geckoview/SlowScriptResponse;
    .locals 1

    .line 14
    sget-object v0, Lorg/mozilla/geckoview/SlowScriptResponse;->$VALUES:[Lorg/mozilla/geckoview/SlowScriptResponse;

    invoke-virtual {v0}, [Lorg/mozilla/geckoview/SlowScriptResponse;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/geckoview/SlowScriptResponse;

    return-object v0
.end method
