.class Lorg/mozilla/geckoview/WebExtension$Sender;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Sender"
.end annotation


# instance fields
.field public nativeApp:Ljava/lang/String;

.field public webExtensionId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 874
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 875
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Sender;->webExtensionId:Ljava/lang/String;

    .line 876
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$Sender;->nativeApp:Ljava/lang/String;

    .line 877
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 881
    instance-of v0, p1, Lorg/mozilla/geckoview/WebExtension$Sender;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 882
    return v1

    .line 885
    :cond_0
    check-cast p1, Lorg/mozilla/geckoview/WebExtension$Sender;

    .line 886
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Sender;->webExtensionId:Ljava/lang/String;

    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtension$Sender;->webExtensionId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Sender;->nativeApp:Ljava/lang/String;

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension$Sender;->nativeApp:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 891
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Sender;->webExtensionId:Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Sender;->nativeApp:Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
