.class final Lorg/mozilla/gecko/util/XPCOMEventTarget$AsyncProxy;
.super Ljava/lang/Object;
.source "XPCOMEventTarget.java"

# interfaces
.implements Lorg/mozilla/gecko/util/IXPCOMEventTarget;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/XPCOMEventTarget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AsyncProxy"
.end annotation


# instance fields
.field private mTargetName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 133
    iput-object p1, p0, Lorg/mozilla/gecko/util/XPCOMEventTarget$AsyncProxy;->mTargetName:Ljava/lang/String;

    .line 134
    return-void
.end method


# virtual methods
.method public execute(Ljava/lang/Runnable;)V
    .locals 5

    .line 138
    iget-object v0, p0, Lorg/mozilla/gecko/util/XPCOMEventTarget$AsyncProxy;->mTargetName:Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->-$$Nest$smgetTarget(Ljava/lang/String;)Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    move-result-object v0

    .line 140
    instance-of v1, v0, Lorg/mozilla/gecko/util/XPCOMEventTarget;

    if-eqz v1, :cond_0

    .line 141
    invoke-interface {v0, p1}, Lorg/mozilla/gecko/util/IXPCOMEventTarget;->execute(Ljava/lang/Runnable;)V

    .line 142
    return-void

    .line 145
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-class v1, Lorg/mozilla/gecko/util/XPCOMEventTarget;

    const-class v2, Ljava/lang/String;

    iget-object v3, p0, Lorg/mozilla/gecko/util/XPCOMEventTarget$AsyncProxy;->mTargetName:Ljava/lang/String;

    const-class v4, Ljava/lang/Runnable;

    filled-new-array {v2, v3, v4, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v2, "resolveAndDispatchNative"

    invoke-static {v0, v1, v2, p1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 153
    return-void
.end method

.method public isOnCurrentThread()Z
    .locals 2

    .line 157
    iget-object v0, p0, Lorg/mozilla/gecko/util/XPCOMEventTarget$AsyncProxy;->mTargetName:Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->-$$Nest$smgetTarget(Ljava/lang/String;)Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    move-result-object v0

    .line 162
    instance-of v1, v0, Lorg/mozilla/gecko/util/XPCOMEventTarget;

    if-nez v1, :cond_0

    .line 163
    const/4 v0, 0x0

    return v0

    .line 168
    :cond_0
    invoke-interface {v0}, Lorg/mozilla/gecko/util/IXPCOMEventTarget;->isOnCurrentThread()Z

    move-result v0

    return v0
.end method
