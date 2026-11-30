.class Lcom/termux/app/api/file/FileReceiverActivity$1;
.super Ljava/lang/Thread;
.source "FileReceiverActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/api/file/FileReceiverActivity;->updateFileReceiverActivityComponentsState(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 259
    iput-object p1, p0, Lcom/termux/app/api/file/FileReceiverActivity$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 18

    .line 262
    move-object/from16 v0, p0

    invoke-static {}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    move-result-object v1

    .line 267
    .local v1, "properties":Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;
    invoke-virtual {v1}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->isFileShareReceiverDisabled()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    move v6, v2

    .line 268
    .local v6, "state":Z
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Setting com.termux.app.api.file.FileShareReceiverActivity component state to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v10, "FileReceiverActivity"

    invoke-static {v10, v2}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    iget-object v3, v0, Lcom/termux/app/api/file/FileReceiverActivity$1;->val$context:Landroid/content/Context;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v4, "com.termux"

    const-string v5, "com.termux.app.api.file.FileShareReceiverActivity"

    const/4 v7, 0x0

    invoke-static/range {v3 .. v9}, Lcom/termux/shared/android/PackageUtils;->setComponentState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v2

    .line 272
    .local v2, "errmsg":Ljava/lang/String;
    if-eqz v2, :cond_0

    .line 273
    invoke-static {v10, v2}, Lcom/termux/shared/logger/Logger;->logError(Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    :cond_0
    invoke-virtual {v1}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->isFileViewReceiverDisabled()Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    move v14, v3

    .line 276
    .end local v6    # "state":Z
    .local v14, "state":Z
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Setting com.termux.app.api.file.FileViewReceiverActivity component state to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v3}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    iget-object v11, v0, Lcom/termux/app/api/file/FileReceiverActivity$1;->val$context:Landroid/content/Context;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-string v12, "com.termux"

    const-string v13, "com.termux.app.api.file.FileViewReceiverActivity"

    const/4 v15, 0x0

    invoke-static/range {v11 .. v17}, Lcom/termux/shared/android/PackageUtils;->setComponentState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v2

    .line 280
    if-eqz v2, :cond_1

    .line 281
    invoke-static {v10, v2}, Lcom/termux/shared/logger/Logger;->logError(Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    :cond_1
    return-void
.end method
