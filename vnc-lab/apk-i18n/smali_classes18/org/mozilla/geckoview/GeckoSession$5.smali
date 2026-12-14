.class Lorg/mozilla/geckoview/GeckoSession$5;
.super Lorg/mozilla/geckoview/GeckoSessionHandler;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/GeckoSessionHandler<",
        "Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public static synthetic $r8$lambda$2oCzaEkvnn_6_zT2VY0qic5abqY(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$5;->lambda$handleMessage$2(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$M0rXaDEQvNil82kXURmluhqQ5yY(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Boolean;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$5;->lambda$handleMessage$1(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$X1JPBZ05h5oG8-xfHYowqRnvaEY(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$5;->lambda$handleMessage$3(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$e-QZ4DLfu-3tbpcFKVQKIxugkBg(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/io/InputStream;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$5;->lambda$handleMessage$0(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/io/InputStream;)V

    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 860
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$5;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$handleMessage$0(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/io/InputStream;)V
    .locals 1

    .line 875
    nop

    .line 876
    invoke-interface {p1, p3}, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;->onPrintWithStatus(Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 878
    :try_start_0
    new-instance p3, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p2}, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 879
    invoke-virtual {p1, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p3, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0, p2}, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 884
    invoke-virtual {p1, p3}, Lorg/mozilla/geckoview/GeckoResult;->exceptionally(Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 897
    goto :goto_0

    .line 893
    :catch_0
    move-exception p1

    .line 894
    const-string p3, "isPdfSuccessful"

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 895
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$5;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmEventDispatcher(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p3

    const-string v0, "GeckoView:DotPrintFinish"

    invoke-virtual {p3, v0, p2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 896
    const-string p2, "GeckoSession"

    const-string p3, "Print delegate needs to be fully implemented to print."

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 898
    :goto_0
    return-void
.end method

.method private synthetic lambda$handleMessage$1(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Boolean;)V
    .locals 1

    .line 881
    const-string p2, "isPdfSuccessful"

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 882
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$5;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmEventDispatcher(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p2

    const-string v0, "GeckoView:DotPrintFinish"

    invoke-virtual {p2, v0, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 883
    return-void
.end method

.method private synthetic lambda$handleMessage$2(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 886
    const-string v0, "isPdfSuccessful"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 887
    instance-of v0, p2, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;

    if-eqz v0, :cond_0

    .line 888
    check-cast p2, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;

    iget p2, p2, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;->code:I

    const-string v0, "errorReason"

    invoke-virtual {p1, v0, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 890
    :cond_0
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$5;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmEventDispatcher(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p2

    const-string v0, "GeckoView:DotPrintFinish"

    invoke-virtual {p2, v0, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 891
    const/4 p1, 0x0

    return-object p1
.end method

.method private synthetic lambda$handleMessage$3(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 901
    const-string v0, "isPdfSuccessful"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 902
    instance-of v0, p2, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;

    if-eqz v0, :cond_0

    .line 903
    move-object v0, p2

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;

    iget v0, v0, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;->code:I

    const-string v1, "errorReason"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 905
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$5;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmEventDispatcher(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:DotPrintFinish"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 906
    const-string p1, "GeckoSession"

    const-string v0, "Could not complete DotPrintRequest."

    invoke-static {p1, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 907
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 860
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$5;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 868
    const-string p4, "GeckoView:DotPrintRequest"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 869
    const-string p2, "canonicalBrowsingContextId"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;)J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    .line 870
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$5;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p3, p2}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$msaveAsPdfByBrowsingContext(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 871
    new-instance p3, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {p3}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 872
    new-instance p4, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda2;

    invoke-direct {p4, p0, p1, p3}, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 873
    invoke-virtual {p2, p4}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0, p3}, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 899
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->exceptionally(Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 910
    :cond_0
    return-void
.end method
