.class Lorg/mozilla/geckoview/GeckoSession$6;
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
        "Lorg/mozilla/geckoview/ExperimentDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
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

    .line 922
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$6;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$0(Lorg/mozilla/gecko/util/EventCallback;Lorg/json/JSONObject;)V
    .locals 0

    .line 944
    :try_start_0
    invoke-static {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->fromJSONObject(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 947
    goto :goto_0

    .line 945
    :catch_0
    move-exception p1

    .line 946
    const-string p1, "An error occured when serializing the feature data."

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 948
    :goto_0
    return-void
.end method

.method static synthetic lambda$handleMessage$1(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 951
    const-string p1, "An error occurred while retrieving feature data."

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 952
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$handleMessage$2(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Void;)V
    .locals 0

    .line 960
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 961
    return-void
.end method

.method static synthetic lambda$handleMessage$3(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 964
    const-string p1, "An error occurred while recording feature."

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 965
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$handleMessage$4(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Void;)V
    .locals 0

    .line 975
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 976
    return-void
.end method

.method static synthetic lambda$handleMessage$5(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 979
    const-string p1, "An error occurred while recording experiment feature."

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 980
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$handleMessage$6(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Void;)V
    .locals 0

    .line 990
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 991
    return-void
.end method

.method static synthetic lambda$handleMessage$7(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 994
    const-string p1, "An error occurred while recording malformed feature config."

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 996
    const/4 p0, 0x0

    return-object p0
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

    .line 922
    check-cast p1, Lorg/mozilla/geckoview/ExperimentDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$6;->handleMessage(Lorg/mozilla/geckoview/ExperimentDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/ExperimentDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 3

    .line 930
    if-nez p1, :cond_1

    .line 931
    const-string p1, "No experiment delegate registered."

    if-eqz p4, :cond_0

    .line 932
    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 934
    :cond_0
    const-string p2, "GeckoSession"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 935
    return-void

    .line 937
    :cond_1
    const-string v0, "feature"

    const-string v1, ""

    invoke-virtual {p3, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 938
    const-string v2, "GeckoView:GetExperimentFeature"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    if-eqz p4, :cond_2

    .line 939
    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/ExperimentDelegate;->onGetExperimentFeature(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 940
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda0;

    invoke-direct {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 941
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda1;

    invoke-direct {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 949
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->exceptionally(Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 955
    goto :goto_1

    :cond_2
    const-string v2, "GeckoView:RecordExposure"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    if-eqz p4, :cond_3

    .line 956
    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/ExperimentDelegate;->onRecordExposureEvent(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 957
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda2;

    invoke-direct {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 958
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda3;

    invoke-direct {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 962
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->exceptionally(Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 968
    goto :goto_1

    :cond_3
    const-string v2, "GeckoView:RecordExperimentExposure"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    if-eqz p4, :cond_4

    .line 969
    const-string p2, "slug"

    invoke-virtual {p3, p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 970
    nop

    .line 971
    invoke-interface {p1, v0, p2}, Lorg/mozilla/geckoview/ExperimentDelegate;->onRecordExperimentExposureEvent(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 972
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda4;

    invoke-direct {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 973
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda5;

    invoke-direct {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 977
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->exceptionally(Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    goto :goto_0

    .line 983
    :cond_4
    const-string v2, "GeckoView:RecordMalformedConfig"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    if-eqz p4, :cond_5

    .line 984
    const-string p2, "part"

    invoke-virtual {p3, p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 985
    nop

    .line 986
    invoke-interface {p1, v0, p2}, Lorg/mozilla/geckoview/ExperimentDelegate;->onRecordMalformedConfigurationEvent(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 987
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda6;

    invoke-direct {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 988
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda7;

    invoke-direct {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 992
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->exceptionally(Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    goto :goto_1

    .line 983
    :cond_5
    :goto_0
    nop

    .line 999
    :goto_1
    return-void
.end method
