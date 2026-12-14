.class final Lorg/mozilla/geckoview/WebExtension$Listener;
.super Ljava/lang/Object;
.source "WebExtension.java"

# interfaces
.implements Lorg/mozilla/gecko/util/BundleEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Listener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<TabDelegate:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/mozilla/gecko/util/BundleEventListener;"
    }
.end annotation


# instance fields
.field private mActionDelegateRegistered:Z

.field private final mActionDelegates:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtension$ActionDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mBrowsingDataDelegateRegistered:Z

.field private final mBrowsingDataDelegates:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mDownloadDelegates:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

.field private final mMessageDelegates:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lorg/mozilla/geckoview/WebExtension$Sender;",
            "Lorg/mozilla/geckoview/WebExtension$MessageDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mTabDelegateRegistered:Z

.field private final mTabDelegates:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "TTabDelegate;>;"
        }
    .end annotation
.end field

.field public runtime:Lorg/mozilla/geckoview/GeckoRuntime;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 1

    .line 1027
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 1028
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 4

    .line 1031
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/WebExtension$Listener;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 1035
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v0, "GeckoView:WebExtension:CloseTab"

    const-string v1, "GeckoView:WebExtension:OpenOptionsPage"

    const-string v2, "GeckoView:WebExtension:NewTab"

    const-string v3, "GeckoView:WebExtension:UpdateTab"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 1041
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mTabDelegateRegistered:Z

    .line 1042
    return-void
.end method

.method private constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 7

    .line 1044
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1020
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mActionDelegateRegistered:Z

    .line 1021
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mBrowsingDataDelegateRegistered:Z

    .line 1022
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mTabDelegateRegistered:Z

    .line 1045
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mMessageDelegates:Ljava/util/HashMap;

    .line 1046
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mActionDelegates:Ljava/util/HashMap;

    .line 1047
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mBrowsingDataDelegates:Ljava/util/HashMap;

    .line 1048
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mTabDelegates:Ljava/util/HashMap;

    .line 1049
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mDownloadDelegates:Ljava/util/HashMap;

    .line 1050
    nop

    .line 1051
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 1052
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 1053
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 1057
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v5, "GeckoView:BrowsingData:Clear"

    const-string v6, "GeckoView:WebExtension:Download"

    const-string v0, "GeckoView:WebExtension:Message"

    const-string v1, "GeckoView:WebExtension:PortMessage"

    const-string v2, "GeckoView:WebExtension:Connect"

    const-string v3, "GeckoView:WebExtension:Disconnect"

    const-string v4, "GeckoView:BrowsingData:GetSettings"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 1066
    return-void
.end method


# virtual methods
.method public getActionDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;
    .locals 1

    .line 1119
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mActionDelegates:Ljava/util/HashMap;

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    return-object p1
.end method

.method public getBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;
    .locals 1

    .line 1100
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mBrowsingDataDelegates:Ljava/util/HashMap;

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;

    return-object p1
.end method

.method public getDownloadDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;
    .locals 1

    .line 1156
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mDownloadDelegates:Ljava/util/HashMap;

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;

    return-object p1
.end method

.method public getMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;
    .locals 2

    .line 1137
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mMessageDelegates:Ljava/util/HashMap;

    new-instance v1, Lorg/mozilla/geckoview/WebExtension$Sender;

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-direct {v1, p1, p2}, Lorg/mozilla/geckoview/WebExtension$Sender;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    return-object p1
.end method

.method public getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            ")TTabDelegate;"
        }
    .end annotation

    .line 1091
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mTabDelegates:Ljava/util/HashMap;

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 1143
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    if-nez v0, :cond_0

    .line 1144
    return-void

    .line 1147
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntime;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtensionController;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1, p2, p3, v1}, Lorg/mozilla/geckoview/WebExtensionController;->handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1148
    return-void
.end method

.method public setActionDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$ActionDelegate;)V
    .locals 5

    .line 1105
    iget-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mActionDelegateRegistered:Z

    if-nez v0, :cond_0

    if-eqz p2, :cond_0

    .line 1106
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:PageAction:Update"

    const-string v2, "GeckoView:PageAction:OpenPopup"

    const-string v3, "GeckoView:BrowserAction:Update"

    const-string v4, "GeckoView:BrowserAction:OpenPopup"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 1112
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mActionDelegateRegistered:Z

    .line 1115
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mActionDelegates:Ljava/util/HashMap;

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1116
    return-void
.end method

.method public setBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;)V
    .locals 1

    .line 1096
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mBrowsingDataDelegates:Ljava/util/HashMap;

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1097
    return-void
.end method

.method public setDownloadDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;)V
    .locals 1

    .line 1152
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mDownloadDelegates:Ljava/util/HashMap;

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1153
    return-void
.end method

.method public setMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$MessageDelegate;Ljava/lang/String;)V
    .locals 3

    .line 1126
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mMessageDelegates:Ljava/util/HashMap;

    new-instance v1, Lorg/mozilla/geckoview/WebExtension$Sender;

    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-direct {v1, v2, p3}, Lorg/mozilla/geckoview/WebExtension$Sender;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1128
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    .line 1129
    iget-object p2, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 1130
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntime;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtensionController;

    move-result-object p2

    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 1131
    invoke-virtual {p2, p1, p3, v0}, Lorg/mozilla/geckoview/WebExtensionController;->releasePendingMessages(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1133
    :cond_0
    return-void
.end method

.method public setTabDelegate(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "TTabDelegate;)V"
        }
    .end annotation

    .line 1077
    iget-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mTabDelegateRegistered:Z

    if-nez v0, :cond_0

    if-eqz p2, :cond_0

    .line 1078
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:WebExtension:CloseTab"

    const-string v2, "GeckoView:WebExtension:OpenOptionsPage"

    const-string v3, "GeckoView:WebExtension:NewTab"

    const-string v4, "GeckoView:WebExtension:UpdateTab"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 1084
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mTabDelegateRegistered:Z

    .line 1087
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mTabDelegates:Ljava/util/HashMap;

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1088
    return-void
.end method

.method public unregisterWebExtension(Lorg/mozilla/geckoview/WebExtension;)V
    .locals 2

    .line 1069
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mMessageDelegates:Ljava/util/HashMap;

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1070
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mActionDelegates:Ljava/util/HashMap;

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1071
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mBrowsingDataDelegates:Ljava/util/HashMap;

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1072
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mTabDelegates:Ljava/util/HashMap;

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1073
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Listener;->mDownloadDelegates:Ljava/util/HashMap;

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1074
    return-void
.end method
