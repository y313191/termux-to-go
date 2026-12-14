.class Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;
.super Ljava/lang/Object;
.source "GeckoView.java"

# interfaces
.implements Lorg/mozilla/geckoview/Autofill$Delegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AndroidAutofillDelegate"
.end annotation


# instance fields
.field mAutofillManager:Landroid/view/autofill/AutofillManager;

.field mDisabled:Z

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoView;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1121
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1123
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mDisabled:Z

    .line 1121
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    return-void
.end method

.method private displayRectForId(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;)Landroid/graphics/Rect;
    .locals 2

    .line 1140
    if-nez p2, :cond_0

    .line 1141
    new-instance p1, Landroid/graphics/Rect;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2, p2, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p1

    .line 1144
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/Autofill$Node;->getScreenRect()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1145
    invoke-virtual {p2}, Lorg/mozilla/geckoview/Autofill$Node;->getScreenRect()Landroid/graphics/Rect;

    move-result-object p1

    return-object p1

    .line 1148
    :cond_1
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 1149
    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/Autofill$Node;->getDimensions()Landroid/graphics/Rect;

    move-result-object p2

    invoke-direct {v1, p2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 1150
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->getPageToScreenMatrix(Landroid/graphics/Matrix;)V

    .line 1151
    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 1153
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 1154
    invoke-virtual {v1, p1}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    .line 1155
    return-object p1
.end method

.method private ensureAutofillManager()V
    .locals 2

    .line 1126
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mDisabled:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1131
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/view/autofill/AutofillManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/autofill/AutofillManager;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    .line 1132
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez v0, :cond_1

    .line 1134
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mDisabled:Z

    .line 1136
    :cond_1
    return-void

    .line 1128
    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public onNodeAdd(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 3

    .line 1179
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    iget-object p3, p3, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object p3

    invoke-virtual {p3, p2}, Lorg/mozilla/geckoview/Autofill$Session;->isVisible(Lorg/mozilla/geckoview/Autofill$Node;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 1180
    return-void

    .line 1182
    :cond_0
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object p2

    invoke-virtual {p2}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object p2

    .line 1184
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1186
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    iget-object p3, p3, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object p3

    invoke-virtual {p3, p2}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object p3

    .line 1187
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1189
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1190
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez v0, :cond_1

    .line 1191
    return-void

    .line 1194
    :cond_1
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/view/autofill/AutofillManager;->notifyViewExited(Landroid/view/View;I)V

    .line 1195
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 1196
    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    move-result p3

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->displayRectForId(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;)Landroid/graphics/Rect;

    move-result-object p1

    .line 1195
    invoke-virtual {v0, v1, p3, p1}, Landroid/view/autofill/AutofillManager;->notifyViewEntered(Landroid/view/View;ILandroid/graphics/Rect;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1202
    goto :goto_0

    .line 1197
    :catch_0
    move-exception p1

    .line 1198
    const-string p2, "GeckoView"

    const-string p3, "Failed to call AutofillManager.notifyViewExited or AutofillManager.notifyViewEntered: "

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1203
    :goto_0
    return-void
.end method

.method public onNodeBlur(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 0

    .line 1163
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1164
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez p1, :cond_0

    .line 1165
    return-void

    .line 1168
    :cond_0
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    move-result p3

    invoke-virtual {p1, p2, p3}, Landroid/view/autofill/AutofillManager;->notifyViewExited(Landroid/view/View;I)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1171
    goto :goto_0

    .line 1169
    :catch_0
    move-exception p1

    .line 1170
    const-string p2, "GeckoView"

    const-string p3, "Failed to call AutofillManager.notifyViewExited: "

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1172
    :goto_0
    return-void
.end method

.method public onNodeFocus(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 2

    .line 1210
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1211
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez v0, :cond_0

    .line 1212
    return-void

    .line 1215
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 1216
    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    move-result p3

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->displayRectForId(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;)Landroid/graphics/Rect;

    move-result-object p1

    .line 1215
    invoke-virtual {v0, v1, p3, p1}, Landroid/view/autofill/AutofillManager;->notifyViewEntered(Landroid/view/View;ILandroid/graphics/Rect;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1219
    goto :goto_0

    .line 1217
    :catch_0
    move-exception p1

    .line 1218
    const-string p2, "GeckoView"

    const-string p3, "Failed to call AutofillManager.notifyViewEntered: "

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1220
    :goto_0
    return-void
.end method

.method public onNodeRemove(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 0

    .line 1226
    return-void
.end method

.method public onNodeUpdate(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 1

    .line 1233
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1234
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez p1, :cond_0

    .line 1235
    return-void

    .line 1238
    :cond_0
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 1239
    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    move-result v0

    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getValue()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroid/view/autofill/AutofillValue;->forText(Ljava/lang/CharSequence;)Landroid/view/autofill/AutofillValue;

    move-result-object p3

    .line 1238
    invoke-virtual {p1, p2, v0, p3}, Landroid/view/autofill/AutofillManager;->notifyValueChanged(Landroid/view/View;ILandroid/view/autofill/AutofillValue;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1242
    goto :goto_0

    .line 1240
    :catch_0
    move-exception p1

    .line 1241
    const-string p2, "GeckoView"

    const-string p3, "Failed to call AutofillManager.notifyValueChanged: "

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1243
    :goto_0
    return-void
.end method

.method public onSessionCancel(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 1247
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1248
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez p1, :cond_0

    .line 1249
    return-void

    .line 1253
    :cond_0
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    invoke-virtual {p1}, Landroid/view/autofill/AutofillManager;->cancel()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1256
    goto :goto_0

    .line 1254
    :catch_0
    move-exception p1

    .line 1255
    const-string v0, "GeckoView"

    const-string v1, "Failed to call AutofillManager.cancel: "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1257
    :goto_0
    return-void
.end method

.method public onSessionCommit(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 0

    .line 1264
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1265
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez p1, :cond_0

    .line 1266
    return-void

    .line 1269
    :cond_0
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    invoke-virtual {p1}, Landroid/view/autofill/AutofillManager;->commit()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1272
    goto :goto_0

    .line 1270
    :catch_0
    move-exception p1

    .line 1271
    const-string p2, "GeckoView"

    const-string p3, "Failed to call AutofillManager.commit: "

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1273
    :goto_0
    return-void
.end method

.method public onSessionStart(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 1277
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1278
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez p1, :cond_0

    .line 1279
    return-void

    .line 1283
    :cond_0
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    invoke-virtual {p1}, Landroid/view/autofill/AutofillManager;->cancel()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1286
    goto :goto_0

    .line 1284
    :catch_0
    move-exception p1

    .line 1285
    const-string v0, "GeckoView"

    const-string v1, "Failed to call AutofillManager.cancel: "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1287
    :goto_0
    return-void
.end method
