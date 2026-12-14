.class Lorg/mozilla/geckoview/GeckoSession$11;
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
        "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;",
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

    .line 1136
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$11;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    return-void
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

    .line 1136
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$11;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 11

    .line 1143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeckoSession"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1144
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1145
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 1146
    return-void

    .line 1148
    :cond_0
    const-string v1, "GeckoView:AndroidPermission"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1149
    const-string p2, "perms"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    .line 1150
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt p3, v1, :cond_1

    .line 1151
    const-string p3, "android.permission.ACCESS_FINE_LOCATION"

    invoke-interface {p2, p3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 1152
    const-string p3, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-interface {p2, p3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1155
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1156
    invoke-interface {v1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object p2, v1

    .line 1159
    :cond_1
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$11;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    new-array v0, v0, [Ljava/lang/String;

    .line 1161
    invoke-interface {p2, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;

    const-string v1, "android"

    invoke-direct {v0, v1, p4}, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;-><init>(Ljava/lang/String;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 1159
    invoke-interface {p1, p3, p2, v0}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;->onAndroidPermissionsRequest(Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;)V

    .line 1163
    goto/16 :goto_5

    :cond_2
    const-string v1, "GeckoView:ContentPermission"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    .line 1164
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$11;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;

    invoke-direct {v0, p3, v2}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission-IA;)V

    .line 1165
    invoke-interface {p1, p2, v0}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;->onContentPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1167
    if-nez p1, :cond_3

    .line 1168
    const/4 p1, 0x3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 1169
    return-void

    .line 1172
    :cond_3
    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    goto :goto_4

    .line 1173
    :cond_4
    const-string v1, "GeckoView:MediaPermission"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_9

    .line 1174
    const-string p2, "video"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    .line 1175
    const-string v1, "audio"

    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    .line 1176
    nop

    .line 1177
    nop

    .line 1179
    if-eqz p2, :cond_6

    .line 1180
    array-length v3, p2

    new-array v3, v3, [Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    .line 1181
    move v4, v0

    :goto_0
    array-length v5, p2

    if-ge v4, v5, :cond_5

    .line 1182
    new-instance v5, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    aget-object v6, p2, v4

    invoke-direct {v5, v6}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    aput-object v5, v3, v4

    .line 1181
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    move-object v8, v3

    goto :goto_1

    .line 1179
    :cond_6
    move-object v8, v2

    .line 1186
    :goto_1
    if-eqz v1, :cond_8

    .line 1187
    array-length p2, v1

    new-array v2, p2, [Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    .line 1188
    nop

    :goto_2
    array-length p2, v1

    if-ge v0, p2, :cond_7

    .line 1189
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;

    aget-object v3, v1, v0

    invoke-direct {p2, v3}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    aput-object p2, v2, v0

    .line 1188
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_7
    move-object v9, v2

    goto :goto_3

    .line 1186
    :cond_8
    move-object v9, v2

    .line 1193
    :goto_3
    iget-object v6, p0, Lorg/mozilla/geckoview/GeckoSession$11;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 1195
    const-string p2, "uri"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v10, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;

    const-string p2, "media"

    invoke-direct {v10, p2, p4}, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;-><init>(Ljava/lang/String;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 1193
    move-object v5, p1

    invoke-interface/range {v5 .. v10}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;->onMediaPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;)V

    goto :goto_5

    .line 1173
    :cond_9
    :goto_4
    nop

    .line 1200
    :goto_5
    return-void
.end method
