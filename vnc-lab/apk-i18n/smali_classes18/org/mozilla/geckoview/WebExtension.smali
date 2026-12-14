.class public Lorg/mozilla/geckoview/WebExtension;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtension$MetaData;,
        Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException;,
        Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;,
        Lorg/mozilla/geckoview/WebExtension$DelegateController;,
        Lorg/mozilla/geckoview/WebExtension$MessageDelegate;,
        Lorg/mozilla/geckoview/WebExtension$TabDelegate;,
        Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;,
        Lorg/mozilla/geckoview/WebExtension$ActionDelegate;,
        Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;,
        Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;,
        Lorg/mozilla/geckoview/WebExtension$DownloadInitData;,
        Lorg/mozilla/geckoview/WebExtension$DownloadRequest;,
        Lorg/mozilla/geckoview/WebExtension$Download;,
        Lorg/mozilla/geckoview/WebExtension$MenuItem;,
        Lorg/mozilla/geckoview/WebExtension$Menu;,
        Lorg/mozilla/geckoview/WebExtension$Context;,
        Lorg/mozilla/geckoview/WebExtension$ContextFlags;,
        Lorg/mozilla/geckoview/WebExtension$EnabledFlags;,
        Lorg/mozilla/geckoview/WebExtension$DisabledFlags;,
        Lorg/mozilla/geckoview/WebExtension$BlocklistState;,
        Lorg/mozilla/geckoview/WebExtension$BlocklistStateFlags;,
        Lorg/mozilla/geckoview/WebExtension$SignedState;,
        Lorg/mozilla/geckoview/WebExtension$SignedStateFlags;,
        Lorg/mozilla/geckoview/WebExtension$InstallException;,
        Lorg/mozilla/geckoview/WebExtension$Action;,
        Lorg/mozilla/geckoview/WebExtension$MessageSender;,
        Lorg/mozilla/geckoview/WebExtension$Listener;,
        Lorg/mozilla/geckoview/WebExtension$SessionController;,
        Lorg/mozilla/geckoview/WebExtension$Sender;,
        Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;,
        Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;,
        Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;,
        Lorg/mozilla/geckoview/WebExtension$Port;,
        Lorg/mozilla/geckoview/WebExtension$PortDelegate;,
        Lorg/mozilla/geckoview/WebExtension$BrowsingDataTypes;,
        Lorg/mozilla/geckoview/WebExtension$WebExtensionFlags;,
        Lorg/mozilla/geckoview/WebExtension$Flags;
    }
.end annotation


# static fields
.field public static final DATA_COLLECTION_PERMISSIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOGTAG:Ljava/lang/String; = "WebExtension"


# instance fields
.field public final flags:J

.field public final id:Ljava/lang/String;

.field public final isBuiltIn:Z

.field public final location:Ljava/lang/String;

.field private final mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

.field public final metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDelegateController(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$DelegateController;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 114
    const-string v11, "websiteActivity"

    const-string v12, "websiteContent"

    const-string v0, "authenticationInfo"

    const-string v1, "bookmarksInfo"

    const-string v2, "browsingActivity"

    const-string v3, "financialAndPaymentInfo"

    const-string v4, "healthInfo"

    const-string v5, "locationInfo"

    const-string v6, "none"

    const-string v7, "personalCommunications"

    const-string v8, "personallyIdentifyingInfo"

    const-string v9, "searchTerms"

    const-string v10, "technicalAndInteraction"

    filled-new-array/range {v0 .. v12}, [Ljava/lang/String;

    move-result-object v0

    .line 115
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticBackport1;->m([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/WebExtension;->DATA_COLLECTION_PERMISSIONS:Ljava/util/List;

    .line 114
    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 4

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 156
    const-string v0, "locationURI"

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension;->location:Ljava/lang/String;

    .line 157
    const-string v0, "webExtensionId"

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 158
    const-string v0, "webExtensionFlags"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-long v2, v0

    iput-wide v2, p0, Lorg/mozilla/geckoview/WebExtension;->flags:J

    .line 159
    const-string v0, "isBuiltIn"

    invoke-virtual {p2, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension;->isBuiltIn:Z

    .line 160
    const-string v0, "metaData"

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 162
    :try_start_0
    new-instance v1, Lorg/mozilla/geckoview/WebExtension$MetaData;

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    invoke-direct {v1, p0, p2}, Lorg/mozilla/geckoview/WebExtension$MetaData;-><init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 165
    goto :goto_0

    .line 163
    :catch_0
    move-exception p1

    .line 164
    new-instance p2, Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException;

    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-direct {p2, p1, v0}, Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException;-><init>(Ljava/lang/Throwable;Ljava/lang/String;)V

    throw p2

    .line 167
    :cond_0
    const/4 p2, 0x0

    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    .line 169
    :goto_0
    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;->controllerFor(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$DelegateController;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    .line 170
    return-void
.end method

.method static fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 2

    .line 1247
    if-nez p1, :cond_0

    .line 1248
    const/4 p0, 0x0

    return-object p0

    .line 1250
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    const-string v1, "extension"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-object v0
.end method


# virtual methods
.method public getBrowsingDataDelegate()Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;
    .locals 1

    .line 857
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    invoke-interface {v0}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->getBrowsingDataDelegate()Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;

    move-result-object v0

    return-object v0
.end method

.method public getDownloadDelegate()Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;
    .locals 1

    .line 2583
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    invoke-interface {v0}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->getDownloadDelegate()Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;

    move-result-object v0

    return-object v0
.end method

.method public getTabDelegate()Lorg/mozilla/geckoview/WebExtension$TabDelegate;
    .locals 1

    .line 832
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    invoke-interface {v0}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->getTabDelegate()Lorg/mozilla/geckoview/WebExtension$TabDelegate;

    move-result-object v0

    return-object v0
.end method

.method public setActionDelegate(Lorg/mozilla/geckoview/WebExtension$ActionDelegate;)V
    .locals 3

    .line 1809
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->onActionDelegate(Lorg/mozilla/geckoview/WebExtension$ActionDelegate;)V

    .line 1811
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1812
    const-string v1, "extensionId"

    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1814
    if-eqz p1, :cond_0

    .line 1815
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string v1, "GeckoView:ActionDelegate:Attached"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1817
    :cond_0
    return-void
.end method

.method public setBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;)V
    .locals 1

    .line 867
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->onBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;)V

    .line 868
    return-void
.end method

.method public setDownloadDelegate(Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;)V
    .locals 1

    .line 2568
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->onDownloadDelegate(Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;)V

    .line 2569
    return-void
.end method

.method public setMessageDelegate(Lorg/mozilla/geckoview/WebExtension$MessageDelegate;Ljava/lang/String;)V
    .locals 1

    .line 221
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    invoke-interface {v0, p2, p1}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->onMessageDelegate(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension$MessageDelegate;)V

    .line 222
    return-void
.end method

.method public setTabDelegate(Lorg/mozilla/geckoview/WebExtension$TabDelegate;)V
    .locals 1

    .line 846
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->onTabDelegate(Lorg/mozilla/geckoview/WebExtension$TabDelegate;)V

    .line 847
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WebExtension {location="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension;->location:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", flags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lorg/mozilla/geckoview/WebExtension;->flags:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
