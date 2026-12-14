.class Lorg/mozilla/geckoview/GeckoResult$2;
.super Ljava/lang/Object;
.source "GeckoResult.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoResult;->nativeThen(Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoResult;

.field final synthetic val$reject:Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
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

    .line 642
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoResult$2;->val$reject:Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoResult$2;->this$0:Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 645
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult$2;->val$reject:Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;->-$$Nest$mcall(Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;Ljava/lang/Object;)V

    .line 646
    const/4 p1, 0x0

    return-object p1
.end method
