.class public Lorg/mozilla/geckoview/BasicSelectionActionDelegate;
.super Ljava/lang/Object;
.source "BasicSelectionActionDelegate.java"

# interfaces
.implements Landroid/view/ActionMode$Callback;
.implements Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;,
        Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;,
        Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;
    }
.end annotation


# static fields
.field protected static final ACTION_PROCESS_TEXT:Ljava/lang/String; = "android.intent.action.PROCESS_TEXT"

.field private static final FIXED_TOOLBAR_ACTIONS:[Ljava/lang/String;

.field private static final FLOATING_TOOLBAR_ACTIONS:[Ljava/lang/String;

.field private static final LOGTAG:Ljava/lang/String; = "BasicSelectionAction"

.field private static final MAX_INTENT_TEXT_LENGTH:I = 0x186a0


# instance fields
.field protected mActionMode:Landroid/view/ActionMode;

.field private mActionModeForClipboardPermission:Landroid/view/ActionMode;

.field protected final mActivity:Landroid/app/Activity;

.field private mExternalActionsEnabled:Z

.field protected mRepopulatedMenu:Z

.field protected mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

.field protected mSession:Lorg/mozilla/geckoview/GeckoSession;

.field protected final mUseFloatingToolbar:Z


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 55
    const-string v4, "org.mozilla.geckoview.PASTE_AS_PLAIN_TEXT"

    const-string v5, "android.intent.action.PROCESS_TEXT"

    const-string v0, "org.mozilla.geckoview.CUT"

    const-string v1, "org.mozilla.geckoview.COPY"

    const-string v2, "org.mozilla.geckoview.PASTE"

    const-string v3, "org.mozilla.geckoview.SELECT_ALL"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->FLOATING_TOOLBAR_ACTIONS:[Ljava/lang/String;

    .line 64
    const-string v0, "org.mozilla.geckoview.COPY"

    const-string v1, "org.mozilla.geckoview.PASTE"

    const-string v2, "org.mozilla.geckoview.SELECT_ALL"

    const-string v3, "org.mozilla.geckoview.CUT"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->FIXED_TOOLBAR_ACTIONS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 126
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;-><init>(Landroid/app/Activity;Z)V

    .line 127
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Z)V
    .locals 0

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 137
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    .line 138
    iput-boolean p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    .line 139
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mExternalActionsEnabled:Z

    .line 140
    return-void
.end method

.method private addProcessTextMenuItem(Landroid/view/Menu;ILandroid/content/pm/ResolveInfo;)Z
    .locals 2

    .line 409
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 410
    nop

    .line 412
    :try_start_0
    invoke-virtual {p3, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {p1, p2, p2, p2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p1

    .line 413
    invoke-virtual {p3, v0}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-interface {p1, p2}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    move-result-object p1

    .line 414
    invoke-direct {p0, p3}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getProcessTextIntent(Landroid/content/pm/ResolveInfo;)Landroid/content/Intent;

    move-result-object p2

    invoke-interface {p1, p2}, Landroid/view/MenuItem;->setIntent(Landroid/content/Intent;)Landroid/view/MenuItem;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 415
    nop

    .line 423
    const/4 p1, 0x1

    goto :goto_0

    .line 416
    :catch_0
    move-exception p1

    .line 417
    invoke-virtual {p1}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    instance-of p2, p2, Landroid/os/TransactionTooLargeException;

    if-eqz p2, :cond_0

    .line 419
    const-string p2, "BasicSelectionAction"

    const-string p3, "Cannot add intent option"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 424
    :goto_0
    return p1

    .line 421
    :cond_0
    throw p1
.end method

.method private getProcessTextExportedActivities()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .line 201
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 202
    nop

    .line 204
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getProcessTextIntent(Landroid/content/pm/ResolveInfo;)Landroid/content/Intent;

    move-result-object v2

    .line 203
    const/high16 v3, 0x10000

    invoke-virtual {v0, v1, v1, v2, v3}, Landroid/content/pm/PackageManager;->queryIntentActivityOptions(Landroid/content/ComponentName;[Landroid/content/Intent;Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 205
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 206
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 207
    iget-object v3, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-boolean v3, v3, Landroid/content/pm/ActivityInfo;->exported:Z

    if-eqz v3, :cond_0

    .line 208
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 210
    :cond_0
    goto :goto_0

    .line 212
    :cond_1
    return-object v1
.end method

.method private getProcessTextIntent(Landroid/content/pm/ResolveInfo;)Landroid/content/Intent;
    .locals 3

    .line 331
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.PROCESS_TEXT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 332
    if-eqz p1, :cond_0

    .line 333
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object p1, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v1, v2, p1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 336
    :cond_0
    const-string p1, "android.intent.category.DEFAULT"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 337
    const-string p1, "text/plain"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 339
    const p1, 0x186a0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getSelectedText(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "android.intent.extra.PROCESS_TEXT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 341
    const-string p1, "android.intent.extra.PROCESS_TEXT_READONLY"

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 342
    return-object v0
.end method

.method private getSelectedText(I)Ljava/lang/String;
    .locals 2

    .line 319
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    if-nez v0, :cond_0

    .line 320
    const-string p1, ""

    return-object p1

    .line 323
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v0, p1, :cond_1

    goto :goto_0

    .line 327
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 324
    :cond_2
    :goto_0
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public areExternalActionsEnabled()Z
    .locals 1

    .line 162
    iget-boolean v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mExternalActionsEnabled:Z

    return v0
.end method

.method public clearSelection()V
    .locals 1

    .line 305
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    if-nez v0, :cond_0

    .line 306
    return-void

    .line 309
    :cond_0
    const-string v0, "org.mozilla.geckoview.COLLAPSE_TO_END"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 310
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->collapseToEnd()V

    goto :goto_0

    .line 311
    :cond_1
    const-string v0, "org.mozilla.geckoview.UNSELECT"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 312
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->unselect()V

    goto :goto_0

    .line 314
    :cond_2
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->hide()V

    .line 316
    :goto_0
    return-void
.end method

.method public enableExternalActions(Z)V
    .locals 0

    .line 148
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 149
    iput-boolean p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mExternalActionsEnabled:Z

    .line 151
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    if-eqz p1, :cond_0

    .line 152
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    invoke-virtual {p1}, Landroid/view/ActionMode;->invalidate()V

    .line 154
    :cond_0
    return-void
.end method

.method protected getAllActions()[Ljava/lang/String;
    .locals 1

    .line 172
    iget-boolean v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    if-eqz v0, :cond_0

    sget-object v0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->FLOATING_TOOLBAR_ACTIONS:[Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->FIXED_TOOLBAR_ACTIONS:[Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getSelection()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;
    .locals 1

    .line 300
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    return-object v0
.end method

.method public isActionAvailable()Z
    .locals 2

    .line 222
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 223
    return v1

    .line 226
    :cond_0
    const-string v0, "android.intent.action.PROCESS_TEXT"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->availableActions:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method protected isActionAvailable(Ljava/lang/String;)Z
    .locals 1

    .line 183
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    if-nez v0, :cond_0

    .line 184
    const/4 p1, 0x0

    return p1

    .line 187
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mExternalActionsEnabled:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.intent.action.PROCESS_TEXT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 188
    invoke-direct {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getProcessTextExportedActivities()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1

    .line 191
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->isActionAvailable(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 6

    .line 429
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 430
    nop

    .line 431
    iget-boolean v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mRepopulatedMenu:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 434
    invoke-virtual {p1}, Landroid/view/ActionMode;->getMenu()Landroid/view/Menu;

    move-result-object p1

    .line 435
    invoke-interface {p1}, Landroid/view/Menu;->size()I

    move-result v0

    .line 436
    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    .line 437
    invoke-interface {p1, v2}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 438
    if-eq v3, p2, :cond_1

    .line 439
    invoke-interface {v3}, Landroid/view/MenuItem;->getItemId()I

    move-result v4

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v5

    if-ne v4, v5, :cond_0

    .line 440
    invoke-interface {v3}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {p2}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 436
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 441
    :cond_1
    :goto_1
    nop

    .line 442
    move-object p2, v3

    goto :goto_2

    .line 436
    :cond_2
    const/4 p1, 0x0

    move-object p2, p1

    .line 445
    :goto_2
    goto :goto_3

    .line 446
    :cond_3
    nop

    .line 449
    :goto_3
    if-nez p2, :cond_4

    .line 450
    return v1

    .line 452
    :cond_4
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getAllActions()[Ljava/lang/String;

    move-result-object p1

    .line 453
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    aget-object p1, p1, v0

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->performAction(Ljava/lang/String;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method public onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 5

    .line 347
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 348
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getAllActions()[Ljava/lang/String;

    move-result-object v0

    .line 349
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 350
    invoke-virtual {p0, v4}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 351
    iget-boolean v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    if-nez v0, :cond_0

    .line 353
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    .line 355
    :cond_0
    const/4 p1, 0x1

    return p1

    .line 349
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 358
    :cond_2
    return v2
.end method

.method onCreateActionModeForClipboardPermission(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 2

    .line 686
    const-string p1, ""

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-interface {p2, v0, v1, v1, p1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p1

    .line 687
    const p2, 0x104000b

    invoke-interface {p1, p2}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 688
    return v1
.end method

.method public onDestroyActionMode(Landroid/view/ActionMode;)V
    .locals 0

    .line 458
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 459
    iget-boolean p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    if-nez p1, :cond_0

    .line 460
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->clearSelection()V

    .line 462
    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 463
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 464
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    .line 465
    return-void
.end method

.method onDestroyActionModeForClipboardPermission(Landroid/view/ActionMode;)V
    .locals 0

    .line 692
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    .line 693
    return-void
.end method

.method public onDismissClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 676
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 678
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    if-eqz p1, :cond_0

    .line 679
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    .line 680
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    .line 682
    :cond_0
    return-void
.end method

.method public onGetContentRect(Landroid/view/ActionMode;Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 1

    .line 476
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 477
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->screenRect:Landroid/graphics/RectF;

    if-nez p1, :cond_0

    goto :goto_0

    .line 482
    :cond_0
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    .line 483
    iget-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    invoke-virtual {p2, v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->getScreenToWindowManagerOffsetMatrix(Landroid/app/Activity;Landroid/graphics/Matrix;)V

    .line 484
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    .line 485
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->screenRect:Landroid/graphics/RectF;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 486
    invoke-virtual {p2, p3}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    .line 487
    return-void

    .line 478
    :cond_1
    :goto_0
    return-void
.end method

.method public onHideAction(Lorg/mozilla/geckoview/GeckoSession;I)V
    .locals 0

    .line 518
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 519
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    if-nez p1, :cond_0

    .line 520
    return-void

    .line 523
    :cond_0
    packed-switch p2, :pswitch_data_0

    goto :goto_0

    .line 527
    :pswitch_0
    iget-boolean p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    if-eqz p1, :cond_1

    .line 529
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    goto :goto_0

    .line 534
    :pswitch_1
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    .line 537
    :cond_1
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 6

    .line 363
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 364
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getAllActions()[Ljava/lang/String;

    move-result-object p1

    .line 365
    nop

    .line 368
    invoke-interface {p2}, Landroid/view/Menu;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iput-boolean v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mRepopulatedMenu:Z

    .line 372
    move v0, v2

    move v3, v0

    :goto_1
    array-length v4, p1

    if-ge v0, v4, :cond_7

    .line 373
    aget-object v4, p1, v0

    .line 374
    add-int/lit8 v0, v0, 0x1

    .line 376
    const-string v5, "android.intent.action.PROCESS_TEXT"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 377
    iget-boolean v4, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mExternalActionsEnabled:Z

    if-eqz v4, :cond_3

    iget-object v4, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    if-eqz v4, :cond_3

    iget-object v4, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object v4, v4, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 378
    invoke-direct {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getProcessTextExportedActivities()Ljava/util/List;

    move-result-object v4

    .line 379
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    .line 380
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    .line 381
    invoke-direct {p0, p2, v0, v5}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->addProcessTextMenuItem(Landroid/view/Menu;ILandroid/content/pm/ResolveInfo;)Z

    move-result v5

    .line 382
    if-eqz v5, :cond_1

    .line 383
    move v3, v1

    .line 385
    :cond_1
    goto :goto_2

    .line 387
    :cond_2
    goto :goto_3

    :cond_3
    invoke-interface {p2, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 388
    invoke-interface {p2, v0}, Landroid/view/Menu;->removeGroup(I)V

    .line 389
    move v3, v1

    goto :goto_3

    .line 394
    :cond_4
    invoke-virtual {p0, v4}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 395
    invoke-interface {p2, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    if-nez v5, :cond_6

    .line 396
    const-string v3, ""

    invoke-interface {p2, v2, v0, v0, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v3

    invoke-virtual {p0, v4, v3}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->prepareAction(Ljava/lang/String;Landroid/view/MenuItem;)V

    .line 397
    move v3, v1

    goto :goto_3

    .line 399
    :cond_5
    invoke-interface {p2, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 400
    invoke-interface {p2, v0}, Landroid/view/Menu;->removeItem(I)V

    .line 401
    move v3, v1

    .line 372
    :cond_6
    :goto_3
    goto :goto_1

    .line 404
    :cond_7
    return v3
.end method

.method public onShowActionRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;)V
    .locals 1

    .line 491
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 492
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 493
    iput-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 495
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    if-eqz p1, :cond_1

    .line 496
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 497
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    invoke-virtual {p1}, Landroid/view/ActionMode;->invalidate()V

    goto :goto_0

    .line 499
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    .line 501
    :goto_0
    return-void

    .line 504
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    if-eqz p1, :cond_2

    .line 505
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    .line 506
    return-void

    .line 509
    :cond_2
    iget-boolean p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    if-eqz p1, :cond_3

    .line 510
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    new-instance p2, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;-><init>(Lorg/mozilla/geckoview/BasicSelectionActionDelegate;Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper-IA;)V

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/app/Activity;->startActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    goto :goto_1

    .line 512
    :cond_3
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    invoke-virtual {p1, p0}, Landroid/app/Activity;->startActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    .line 514
    :goto_1
    return-void
.end method

.method public onShowClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 643
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 645
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 647
    iget-object v1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 648
    iget-object v1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    invoke-virtual {v1}, Landroid/view/ActionMode;->finish()V

    .line 649
    iput-object v2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    .line 651
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    if-eqz v1, :cond_1

    .line 652
    iget-object v1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    invoke-virtual {v1}, Landroid/view/ActionMode;->finish()V

    .line 653
    iput-object v2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    .line 656
    :cond_1
    iget-boolean v1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    if-eqz v1, :cond_2

    .line 657
    iget-object v1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    new-instance v2, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->screenPoint:Landroid/graphics/Point;

    invoke-direct {v2, p0, p1, p2, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;-><init>(Lorg/mozilla/geckoview/BasicSelectionActionDelegate;Lorg/mozilla/geckoview/GeckoSession;Landroid/graphics/Point;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 658
    const/4 p1, 0x1

    invoke-virtual {v1, v2, p1}, Landroid/app/Activity;->startActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    goto :goto_0

    .line 662
    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    new-instance p2, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;

    invoke-direct {p2, p0, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;-><init>(Lorg/mozilla/geckoview/BasicSelectionActionDelegate;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 663
    invoke-virtual {p1, p2}, Landroid/app/Activity;->startActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    .line 666
    :goto_0
    return-object v0
.end method

.method protected performAction(Ljava/lang/String;Landroid/view/MenuItem;)Z
    .locals 3

    .line 266
    const-string v0, "android.intent.action.PROCESS_TEXT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 268
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    invoke-interface {p2}, Landroid/view/MenuItem;->getIntent()Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 272
    nop

    .line 273
    return v1

    .line 269
    :catch_0
    move-exception p1

    .line 270
    const-string p2, "BasicSelectionAction"

    const-string v0, "Cannot perform action"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 271
    return v2

    .line 276
    :cond_0
    iget-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    if-nez p2, :cond_1

    .line 277
    return v2

    .line 279
    :cond_1
    iget-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 282
    const-string p2, "org.mozilla.geckoview.COPY"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 283
    iget-boolean p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    if-eqz p1, :cond_2

    .line 284
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->clearSelection()V

    goto :goto_0

    .line 286
    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    .line 289
    :cond_3
    :goto_0
    return v1
.end method

.method protected prepareAction(Ljava/lang/String;Landroid/view/MenuItem;)V
    .locals 1

    .line 237
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "org.mozilla.geckoview.SELECT_ALL"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    goto :goto_1

    :sswitch_1
    const-string v0, "org.mozilla.geckoview.PASTE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    goto :goto_1

    :sswitch_2
    const-string v0, "android.intent.action.PROCESS_TEXT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x5

    goto :goto_1

    :sswitch_3
    const-string v0, "org.mozilla.geckoview.COPY"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_1

    :sswitch_4
    const-string v0, "org.mozilla.geckoview.CUT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_1

    :sswitch_5
    const-string v0, "org.mozilla.geckoview.PASTE_AS_PLAIN_TEXT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    goto :goto_1

    :goto_0
    const/4 p1, -0x1

    :goto_1
    packed-switch p1, :pswitch_data_0

    goto :goto_2

    .line 254
    :pswitch_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Unexpected action"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 251
    :pswitch_1
    const p1, 0x104000d

    invoke-interface {p2, p1}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 252
    goto :goto_2

    .line 248
    :pswitch_2
    const p1, 0x1040019

    invoke-interface {p2, p1}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 249
    goto :goto_2

    .line 245
    :pswitch_3
    const p1, 0x104000b

    invoke-interface {p2, p1}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 246
    goto :goto_2

    .line 242
    :pswitch_4
    const p1, 0x1040001

    invoke-interface {p2, p1}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 243
    goto :goto_2

    .line 239
    :pswitch_5
    const p1, 0x1040003

    invoke-interface {p2, p1}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 240
    nop

    .line 256
    :goto_2
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x597a6065 -> :sswitch_5
        0x11f779ba -> :sswitch_4
        0x2cf7a6dd -> :sswitch_3
        0x6590ee62 -> :sswitch_2
        0x72ae140b -> :sswitch_1
        0x7c6e4926 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
