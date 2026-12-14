.class Lorg/mozilla/geckoview/GeckoSession$12;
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
        "Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;",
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

    .line 1214
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$0(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1267
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p0, v0, :cond_0

    .line 1268
    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 1270
    :cond_0
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p0, v0, :cond_1

    .line 1271
    const/4 p0, 0x0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 1273
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid response"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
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

    .line 1214
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$12;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 1221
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

    .line 1222
    const-string v0, "GeckoView:ShowSelectionAction"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1223
    new-instance p2, Ljava/util/HashSet;

    .line 1224
    const-string p4, "actions"

    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p4

    invoke-direct {p2, p4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 1225
    new-instance p4, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmEventDispatcher(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    invoke-direct {p4, p3, p2, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/util/Set;Lorg/mozilla/gecko/EventDispatcher;)V

    .line 1228
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2, p4}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onShowActionRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;)V

    .line 1230
    goto/16 :goto_2

    :cond_0
    const-string v0, "GeckoView:HideSelectionAction"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1231
    const-string p2, "reason"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1233
    const-string p3, "invisibleselection"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 1234
    const/4 p2, 0x1

    goto :goto_0

    .line 1235
    :cond_1
    const-string p3, "presscaret"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 1236
    const/4 p2, 0x2

    goto :goto_0

    .line 1237
    :cond_2
    const-string p3, "scroll"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 1238
    const/4 p2, 0x3

    goto :goto_0

    .line 1239
    :cond_3
    const-string p3, "visibilitychange"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 1240
    const/4 p2, 0x0

    .line 1245
    :goto_0
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p3, p2}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onHideAction(Lorg/mozilla/geckoview/GeckoSession;I)V

    .line 1246
    goto/16 :goto_2

    .line 1242
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 1246
    :cond_5
    const-string v0, "GeckoView:ShowMagnifier"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1247
    const-string p1, "screenPoint"

    invoke-virtual {p3, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getPointF(Ljava/lang/String;)Landroid/graphics/PointF;

    move-result-object p1

    .line 1248
    if-eqz p1, :cond_6

    .line 1253
    iget p2, p1, Landroid/graphics/PointF;->x:F

    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmLeft(Lorg/mozilla/geckoview/GeckoSession;)I

    move-result p3

    int-to-float p3, p3

    sub-float/2addr p2, p3

    iput p2, p1, Landroid/graphics/PointF;->x:F

    .line 1254
    iget p2, p1, Landroid/graphics/PointF;->y:F

    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmClientTop(Lorg/mozilla/geckoview/GeckoSession;)I

    move-result p3

    int-to-float p3, p3

    sub-float/2addr p2, p3

    iput p2, p1, Landroid/graphics/PointF;->y:F

    .line 1255
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    move-result-object p2

    invoke-interface {p2, p1}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->show(Landroid/graphics/PointF;)V

    .line 1256
    goto :goto_2

    .line 1249
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid argument"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1256
    :cond_7
    const-string v0, "GeckoView:HideMagnifier"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1257
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    move-result-object p1

    invoke-interface {p1}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->dismiss()V

    goto :goto_2

    .line 1258
    :cond_8
    const-string v0, "GeckoView:ClipboardPermissionRequest"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1259
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;

    const/4 v0, 0x0

    invoke-direct {p2, p3, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission-IA;)V

    .line 1262
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 1263
    invoke-interface {p1, p3, p2}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onShowClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1264
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$12$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lorg/mozilla/geckoview/GeckoSession$12$$ExternalSyntheticLambda0;-><init>()V

    .line 1265
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1264
    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    goto :goto_1

    .line 1275
    :cond_9
    const-string p3, "GeckoView:DismissClipboardPermissionRequest"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a

    .line 1276
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$12;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onDismissClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;)V

    goto :goto_2

    .line 1275
    :cond_a
    :goto_1
    nop

    .line 1278
    :goto_2
    return-void
.end method
