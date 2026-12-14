.class final Lorg/mozilla/gecko/util/XPCOMEventTarget$JNIRunnable;
.super Ljava/lang/Object;
.source "XPCOMEventTarget.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/XPCOMEventTarget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "JNIRunnable"
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field private mInner:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .locals 0

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 118
    iput-object p1, p0, Lorg/mozilla/gecko/util/XPCOMEventTarget$JNIRunnable;->mInner:Ljava/lang/Runnable;

    .line 119
    return-void
.end method


# virtual methods
.method run()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 123
    iget-object v0, p0, Lorg/mozilla/gecko/util/XPCOMEventTarget$JNIRunnable;->mInner:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 124
    return-void
.end method
