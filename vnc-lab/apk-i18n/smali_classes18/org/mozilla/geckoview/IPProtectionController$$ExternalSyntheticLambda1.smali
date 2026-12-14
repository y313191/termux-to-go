.class public final synthetic Lorg/mozilla/geckoview/IPProtectionController$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onException(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 0

    .line 0
    invoke-static {p1}, Lorg/mozilla/geckoview/IPProtectionController;->$r8$lambda$038qXkgWfraVnAsar9V1PJx310o(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    move-result-object p1

    check-cast p1, Ljava/lang/Throwable;

    return-object p1
.end method
