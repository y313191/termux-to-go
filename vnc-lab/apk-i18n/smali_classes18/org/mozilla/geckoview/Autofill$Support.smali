.class final Lorg/mozilla/geckoview/Autofill$Support;
.super Ljava/lang/Object;
.source "Autofill.java"

# interfaces
.implements Lorg/mozilla/gecko/util/BundleEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autofill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Support"
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "AutofillSupport"


# instance fields
.field private final mAutofillSession:Lorg/mozilla/geckoview/Autofill$Session;

.field private mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

.field private final mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 1165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1166
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 1167
    new-instance p1, Lorg/mozilla/geckoview/Autofill$Session;

    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p1, v0}, Lorg/mozilla/geckoview/Autofill$Session;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mAutofillSession:Lorg/mozilla/geckoview/Autofill$Session;

    .line 1168
    return-void
.end method

.method private addValues(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 3

    .line 1248
    const-string v0, "uuid"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1249
    if-nez v0, :cond_0

    .line 1250
    return-void

    .line 1253
    :cond_0
    const-string v1, "value"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1254
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v2

    .line 1255
    if-nez v2, :cond_1

    .line 1256
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot find node uuid="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AutofillSupport"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1257
    return-void

    .line 1259
    :cond_1
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1260
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v0

    .line 1261
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1262
    iput-object v1, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->value:Ljava/lang/String;

    .line 1264
    const-string v0, "children"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1265
    if-eqz p1, :cond_2

    .line 1266
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p1, v1

    .line 1267
    invoke-direct {p0, v2}, Lorg/mozilla/geckoview/Autofill$Support;->addValues(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1266
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1270
    :cond_2
    return-void
.end method


# virtual methods
.method addNode(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 4

    .line 1231
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    .line 1232
    new-instance v1, Lorg/mozilla/geckoview/Autofill$Node;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->getDefaultDimensions()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, p1, v2, v3}, Lorg/mozilla/geckoview/Autofill$Node;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;Landroid/graphics/Rect;Ljava/lang/String;)V

    .line 1234
    invoke-virtual {v0, v1, p2}, Lorg/mozilla/geckoview/Autofill$Session;->addRoot(Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 1235
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->addValues(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1237
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz p1, :cond_0

    .line 1238
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object p2, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v0

    invoke-interface {p1, p2, v1, v0}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeAdd(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    .line 1240
    :cond_0
    return-void
.end method

.method clear()V
    .locals 2

    .line 1353
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1354
    return-void

    .line 1361
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/Autofill$Session;->clear(Ljava/lang/String;)V

    .line 1362
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz v0, :cond_1

    .line 1363
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v0, v1}, Lorg/mozilla/geckoview/Autofill$Delegate;->onSessionCancel(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1365
    :cond_1
    return-void
.end method

.method commit(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 3

    .line 1291
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 1295
    :cond_0
    const-string v0, "uuid"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1296
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    .line 1297
    if-nez v0, :cond_1

    .line 1298
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot find node uuid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AutofillSupport"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1299
    return-void

    .line 1306
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz p1, :cond_2

    .line 1307
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v2

    invoke-interface {p1, v1, v0, v2}, Lorg/mozilla/geckoview/Autofill$Delegate;->onSessionCommit(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    .line 1309
    :cond_2
    return-void

    .line 1292
    :cond_3
    :goto_0
    return-void
.end method

.method public getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;
    .locals 1

    .line 1219
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1221
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mAutofillSession:Lorg/mozilla/geckoview/Autofill$Session;

    return-object v0
.end method

.method public getDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;
    .locals 1

    .line 1212
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1214
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    return-object v0
.end method

.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 1187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AutofillSupport"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1188
    const-string v0, "GeckoView:AddAutofill"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "node"

    if-eqz v0, :cond_0

    .line 1189
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Lorg/mozilla/geckoview/Autofill$Support;->addNode(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    goto :goto_0

    .line 1190
    :cond_0
    const-string p3, "GeckoView:StartAutofill"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 1191
    const-string p1, "sessionId"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->start(Ljava/lang/String;)V

    goto :goto_0

    .line 1192
    :cond_1
    const-string p3, "GeckoView:ClearAutofill"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 1193
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->clear()V

    goto :goto_0

    .line 1194
    :cond_2
    const-string p3, "GeckoView:OnAutofillFocus"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 1195
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->onFocusChanged(Lorg/mozilla/gecko/util/GeckoBundle;)V

    goto :goto_0

    .line 1196
    :cond_3
    const-string p3, "GeckoView:CommitAutofill"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    .line 1197
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->commit(Lorg/mozilla/gecko/util/GeckoBundle;)V

    goto :goto_0

    .line 1198
    :cond_4
    const-string p3, "GeckoView:UpdateAutofill"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1199
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->update(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1201
    :cond_5
    :goto_0
    return-void
.end method

.method public onActiveChanged(Z)V
    .locals 3

    .line 1422
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1424
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    .line 1426
    if-nez v0, :cond_0

    .line 1427
    return-void

    .line 1430
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz v1, :cond_2

    .line 1431
    if-eqz p1, :cond_1

    .line 1432
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v2

    invoke-interface {p1, v1, v0, v2}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeFocus(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    goto :goto_0

    .line 1434
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v2

    invoke-interface {p1, v1, v0, v2}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeBlur(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    .line 1437
    :cond_2
    :goto_0
    return-void
.end method

.method onFocusChanged(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 6

    .line 1373
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    .line 1374
    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1375
    return-void

    .line 1378
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v1

    .line 1379
    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    move-object v3, v2

    .line 1380
    :goto_0
    if-eqz p1, :cond_2

    const-string v4, "uuid"

    invoke-virtual {p1, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_2
    move-object v4, v2

    .line 1383
    :goto_1
    if-nez v4, :cond_3

    .line 1384
    goto :goto_2

    .line 1386
    :cond_3
    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v2

    .line 1387
    if-nez v2, :cond_4

    .line 1388
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Cannot find node uuid="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AutofillSupport"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1389
    return-void

    .line 1391
    :cond_4
    if-eqz p1, :cond_5

    .line 1392
    const-string v5, "screenRect"

    invoke-virtual {p1, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getRectF(Ljava/lang/String;)Landroid/graphics/RectF;

    move-result-object p1

    .line 1393
    invoke-virtual {v2, p1}, Lorg/mozilla/geckoview/Autofill$Node;->setScreenRect(Landroid/graphics/RectF;)V

    .line 1403
    :cond_5
    :goto_2
    invoke-static {v4, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 1405
    return-void

    .line 1408
    :cond_6
    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/Autofill$Session;->setFocus(Lorg/mozilla/geckoview/Autofill$Node;)V

    .line 1410
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz p1, :cond_8

    .line 1411
    if-eqz v1, :cond_7

    .line 1412
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v3

    invoke-virtual {v3, v1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v3

    invoke-interface {p1, v0, v1, v3}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeBlur(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    .line 1414
    :cond_7
    if-eqz v4, :cond_8

    .line 1415
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v1

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v1

    invoke-interface {p1, v0, v2, v1}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeFocus(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    .line 1418
    :cond_8
    return-void
.end method

.method public registerListeners()V
    .locals 7

    .line 1172
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 1173
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v5, "GeckoView:OnAutofillFocus"

    const-string v6, "GeckoView:UpdateAutofill"

    const-string v1, "GeckoView:StartAutofill"

    const-string v2, "GeckoView:AddAutofill"

    const-string v3, "GeckoView:ClearAutofill"

    const-string v4, "GeckoView:CommitAutofill"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    .line 1174
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 1182
    return-void
.end method

.method public setDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V
    .locals 0

    .line 1205
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1207
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    .line 1208
    return-void
.end method

.method start(Ljava/lang/String;)V
    .locals 1

    .line 1279
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->clear(Ljava/lang/String;)V

    .line 1280
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz p1, :cond_0

    .line 1281
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/Autofill$Delegate;->onSessionStart(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1283
    :cond_0
    return-void
.end method

.method update(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 4

    .line 1317
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 1321
    :cond_0
    const-string v0, "uuid"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1327
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v1

    .line 1328
    const-string v2, "value"

    const-string v3, ""

    invoke-virtual {p1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1330
    if-nez v1, :cond_1

    .line 1331
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "could not find node "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AutofillSupport"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1332
    return-void

    .line 1344
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v0

    iput-object p1, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->value:Ljava/lang/String;

    .line 1346
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz p1, :cond_2

    .line 1347
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v2

    invoke-interface {p1, v0, v1, v2}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeUpdate(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    .line 1349
    :cond_2
    return-void

    .line 1318
    :cond_3
    :goto_0
    return-void
.end method
