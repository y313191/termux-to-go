.class public Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LoadRequest"
.end annotation


# instance fields
.field public final hasUserGesture:Z

.field public final isDirectNavigation:Z

.field public final isRedirect:Z

.field public final target:I

.field public final triggerUri:Ljava/lang/String;

.field public final uri:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 4879
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4880
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    .line 4881
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->triggerUri:Ljava/lang/String;

    .line 4882
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->target:I

    .line 4883
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->isRedirect:Z

    .line 4884
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->hasUserGesture:Z

    .line 4885
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->isDirectNavigation:Z

    .line 4886
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;IIZZ)V
    .locals 0

    .line 4869
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4870
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    .line 4871
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->triggerUri:Ljava/lang/String;

    .line 4872
    invoke-direct {p0, p3}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->convertGeckoTarget(I)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->target:I

    .line 4873
    const/high16 p1, 0x800000

    and-int/2addr p1, p4

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->isRedirect:Z

    .line 4874
    iput-boolean p5, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->hasUserGesture:Z

    .line 4875
    iput-boolean p6, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->isDirectNavigation:Z

    .line 4876
    return-void
.end method

.method private convertGeckoTarget(I)I
    .locals 0

    .line 4890
    packed-switch p1, :pswitch_data_0

    .line 4895
    const/4 p1, 0x2

    return p1

    .line 4893
    :pswitch_0
    const/4 p1, 0x1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 4

    .line 4934
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LoadRequest { "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4935
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "uri: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ", triggerUri: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->triggerUri:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4936
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ", target: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->target:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4937
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ", isRedirect: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->isRedirect:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4938
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ", hasUserGesture: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->hasUserGesture:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4939
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ", fromLoadUri: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->hasUserGesture:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4940
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 4941
    const-string v2, " }"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4942
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
