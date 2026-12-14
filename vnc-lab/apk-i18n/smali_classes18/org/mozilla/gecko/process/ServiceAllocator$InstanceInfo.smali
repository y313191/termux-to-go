.class public abstract Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;
.super Ljava/lang/Object;
.source "ServiceAllocator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/ServiceAllocator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "InstanceInfo"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$IsolatedGmpBindDelegate;,
        Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$DefaultBindDelegate;,
        Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;,
        Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$IsolatedBindDelegate;
    }
.end annotation


# instance fields
.field private final mAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

.field private final mBindDelegate:Lorg/mozilla/gecko/process/ServiceAllocator$BindServiceDelegate;

.field private final mBindings:Ljava/util/EnumMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumMap<",
            "Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;",
            "Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;",
            ">;"
        }
    .end annotation
.end field

.field private mCalledConnected:Z

.field private mCalledConnectionLost:Z

.field private mCurrentPriority:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

.field private final mId:Ljava/lang/String;

.field private mIsDefunct:Z

.field private mRelativeImportance:I

.field private final mType:Lorg/mozilla/gecko/process/GeckoProcessType;


# direct methods
.method static bridge synthetic -$$Nest$mgetIdInternal(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->getIdInternal()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monBinderConnectedInternal(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;Landroid/os/IBinder;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->onBinderConnectedInternal(Landroid/os/IBinder;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monBinderConnectionLostInternal(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->onBinderConnectionLostInternal()V

    return-void
.end method

.method protected constructor <init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)V
    .locals 1

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 155
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mCalledConnected:Z

    .line 156
    iput-boolean v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mCalledConnectionLost:Z

    .line 157
    iput-boolean v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mIsDefunct:Z

    .line 160
    iput v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mRelativeImportance:I

    .line 166
    iput-object p1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    .line 167
    iput-object p2, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mType:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 168
    iget-object p1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-static {p1, p2}, Lorg/mozilla/gecko/process/ServiceAllocator;->-$$Nest$mallocate(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/GeckoProcessType;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mId:Ljava/lang/String;

    .line 169
    new-instance p1, Ljava/util/EnumMap;

    const-class p2, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    invoke-direct {p1, p2}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    iput-object p1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mBindings:Ljava/util/EnumMap;

    .line 170
    invoke-direct {p0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->getBindServiceDelegate()Lorg/mozilla/gecko/process/ServiceAllocator$BindServiceDelegate;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mBindDelegate:Lorg/mozilla/gecko/process/ServiceAllocator$BindServiceDelegate;

    .line 172
    iput-object p3, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mCurrentPriority:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 173
    return-void
.end method

.method private getBindServiceDelegate()Lorg/mozilla/gecko/process/ServiceAllocator$BindServiceDelegate;
    .locals 3

    .line 176
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mType:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->GMPLUGIN:Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 177
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessManager;->getInstance()Lorg/mozilla/gecko/process/GeckoProcessManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isIsolatedGmpEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 178
    new-instance v0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$IsolatedGmpBindDelegate;

    invoke-direct {v0, p0, v2}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$IsolatedGmpBindDelegate;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$IsolatedGmpBindDelegate-IA;)V

    return-object v0

    .line 181
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->isContent()Z

    move-result v0

    if-nez v0, :cond_1

    .line 183
    new-instance v0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$DefaultBindDelegate;

    invoke-direct {v0, p0, v2}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$DefaultBindDelegate;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$DefaultBindDelegate-IA;)V

    return-object v0

    .line 187
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-static {v0}, Lorg/mozilla/gecko/process/ServiceAllocator;->-$$Nest$fgetmContentAllocPolicy(Lorg/mozilla/gecko/process/ServiceAllocator;)Lorg/mozilla/gecko/process/ServiceAllocator$ContentAllocationPolicy;

    move-result-object v0

    invoke-interface {v0, p0}, Lorg/mozilla/gecko/process/ServiceAllocator$ContentAllocationPolicy;->getBindServiceDelegate(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)Lorg/mozilla/gecko/process/ServiceAllocator$BindServiceDelegate;

    move-result-object v0

    return-object v0
.end method

.method private getIdInternal()Ljava/lang/String;
    .locals 1

    .line 228
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mId:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mId:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method private onBinderConnectedInternal(Landroid/os/IBinder;)V
    .locals 1

    .line 287
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 289
    iget-boolean v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mCalledConnected:Z

    if-eqz v0, :cond_0

    .line 290
    return-void

    .line 293
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mCalledConnected:Z

    .line 295
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->onBinderConnected(Landroid/os/IBinder;)V

    .line 296
    return-void
.end method

.method private onBinderConnectionLostInternal()V
    .locals 1

    .line 299
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 302
    iget-boolean v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mCalledConnectionLost:Z

    if-eqz v0, :cond_0

    .line 303
    return-void

    .line 306
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mCalledConnectionLost:Z

    .line 308
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->onBinderConnectionLost()V

    .line 309
    return-void
.end method

.method private updateBindings()Z
    .locals 14

    .line 332
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 333
    nop

    .line 334
    nop

    .line 335
    nop

    .line 337
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 340
    iget-object v1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mCurrentPriority:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    invoke-virtual {v1}, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->ordinal()I

    move-result v1

    .line 341
    invoke-static {}, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->values()[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    move-result-object v2

    .line 343
    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    move v6, v5

    move v7, v6

    :goto_0
    array-length v8, v2

    const/4 v9, 0x1

    if-ge v4, v8, :cond_6

    .line 344
    aget-object v8, v2, v4

    .line 345
    iget-object v10, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mBindings:Ljava/util/EnumMap;

    invoke-virtual {v10, v8}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;

    .line 346
    if-eqz v10, :cond_0

    move v11, v9

    goto :goto_1

    :cond_0
    move v11, v3

    .line 348
    :goto_1
    if-ge v4, v1, :cond_1

    .line 350
    if-eqz v11, :cond_5

    .line 352
    :try_start_0
    invoke-virtual {v0, v10}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 353
    add-int/lit8 v7, v7, 0x1

    .line 354
    iget-object v10, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mBindings:Ljava/util/EnumMap;

    invoke-virtual {v10, v8}, Ljava/util/EnumMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 355
    :catch_0
    move-exception v10

    .line 357
    add-int/2addr v7, v9

    .line 358
    iget-object v9, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mBindings:Ljava/util/EnumMap;

    invoke-virtual {v9, v8}, Ljava/util/EnumMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 359
    :goto_2
    goto :goto_5

    .line 364
    :cond_1
    nop

    .line 368
    xor-int/lit8 v12, v11, 0x1

    if-eqz v11, :cond_2

    invoke-static {}, Lorg/mozilla/gecko/process/ServiceAllocator;->-$$Nest$smhasQApis()Z

    move-result v13

    if-eqz v13, :cond_2

    add-int v13, v5, v6

    if-nez v13, :cond_2

    .line 372
    iget v12, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mRelativeImportance:I

    invoke-virtual {v0, v10, v3, v12}, Landroid/content/Context;->updateServiceGroup(Landroid/content/ServiceConnection;II)V

    .line 375
    goto :goto_3

    .line 378
    :cond_2
    move v9, v12

    :goto_3
    if-eqz v9, :cond_5

    .line 379
    if-eqz v11, :cond_3

    goto :goto_4

    :cond_3
    new-instance v10, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;

    const/4 v9, 0x0

    invoke-direct {v10, p0, v9}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$Binding-IA;)V

    .line 380
    :goto_4
    iget-object v9, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mBindDelegate:Lorg/mozilla/gecko/process/ServiceAllocator$BindServiceDelegate;

    invoke-interface {v9, v10, v8}, Lorg/mozilla/gecko/process/ServiceAllocator$BindServiceDelegate;->bindService(Landroid/content/ServiceConnection;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 381
    add-int/lit8 v5, v5, 0x1

    .line 382
    if-nez v11, :cond_5

    .line 383
    iget-object v9, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mBindings:Ljava/util/EnumMap;

    invoke-virtual {v9, v8, v10}, Ljava/util/EnumMap;->put(Ljava/lang/Enum;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 386
    :cond_4
    add-int/lit8 v6, v6, 0x1

    .line 343
    :cond_5
    :goto_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 392
    :cond_6
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mBindDelegate:Lorg/mozilla/gecko/process/ServiceAllocator$BindServiceDelegate;

    invoke-interface {v0}, Lorg/mozilla/gecko/process/ServiceAllocator$BindServiceDelegate;->getServiceName()Ljava/lang/String;

    move-result-object v0

    .line 395
    :try_start_1
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->getPid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 398
    goto :goto_6

    .line 396
    :catch_1
    move-exception v1

    .line 397
    const-string v1, "not connected"

    .line 400
    :goto_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 401
    nop

    .line 402
    const-string v0, " updateBindings: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mCurrentPriority:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 403
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 404
    const-string v4, " priority, "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mRelativeImportance:I

    .line 405
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 406
    const-string v4, " importance, "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 407
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 408
    const-string v1, " pid, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 409
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 410
    const-string v1, " successful binds, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 411
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 412
    const-string v1, " failed binds, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 413
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 414
    const-string v1, " successful unbinds"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 415
    const-string v0, "ServiceAllocator"

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 417
    if-nez v6, :cond_7

    move v3, v9

    :cond_7
    return v3
.end method


# virtual methods
.method protected bindService()Z
    .locals 2

    .line 242
    iget-boolean v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mIsDefunct:Z

    if-nez v0, :cond_0

    .line 248
    invoke-direct {p0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->updateBindings()Z

    move-result v0

    return v0

    .line 243
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Attempt to bind a defunct InstanceInfo for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mType:Lorg/mozilla/gecko/process/GeckoProcessType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " child process"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 245
    new-instance v1, Lorg/mozilla/gecko/process/ServiceAllocator$BindException;

    invoke-direct {v1, v0}, Lorg/mozilla/gecko/process/ServiceAllocator$BindException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getId()Ljava/lang/String;
    .locals 2

    .line 219
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mId:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 223
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mId:Ljava/lang/String;

    return-object v0

    .line 220
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "This service does not have a unique id"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method abstract getPid()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public getPriorityLevel()Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;
    .locals 1

    .line 191
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 192
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mCurrentPriority:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    return-object v0
.end method

.method public getType()Lorg/mozilla/gecko/process/GeckoProcessType;
    .locals 1

    .line 238
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mType:Lorg/mozilla/gecko/process/GeckoProcessType;

    return-object v0
.end method

.method public isContent()Z
    .locals 2

    .line 232
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mType:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mType:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mType:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED_WITH_ZYGOTE:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method protected abstract onBinderConnected(Landroid/os/IBinder;)V
.end method

.method protected onBinderConnectionLost()V
    .locals 0

    .line 320
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->unbindService()V

    .line 321
    return-void
.end method

.method protected abstract onReleaseResources()V
.end method

.method public setPriorityLevel(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Z
    .locals 1

    .line 196
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->setPriorityLevel(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)Z

    move-result p1

    return p1
.end method

.method public setPriorityLevel(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)Z
    .locals 0

    .line 201
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 202
    iput-object p1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mCurrentPriority:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 203
    iput p2, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mRelativeImportance:I

    .line 206
    iget-object p1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mBindings:Ljava/util/EnumMap;

    invoke-virtual {p1}, Ljava/util/EnumMap;->size()I

    move-result p1

    if-nez p1, :cond_0

    .line 207
    const/4 p1, 0x1

    return p1

    .line 211
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->updateBindings()Z

    move-result p1

    return p1
.end method

.method protected unbindService()V
    .locals 4

    .line 256
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 259
    iget-boolean v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mIsDefunct:Z

    if-eqz v0, :cond_0

    .line 260
    return-void

    .line 263
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 266
    iget-object v1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mBindings:Ljava/util/EnumMap;

    invoke-virtual {v1}, Ljava/util/EnumMap;->clone()Ljava/util/EnumMap;

    move-result-object v1

    .line 267
    invoke-virtual {v1}, Ljava/util/EnumMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 269
    :try_start_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/ServiceConnection;

    invoke-virtual {v0, v3}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 272
    goto :goto_1

    .line 270
    :catch_0
    move-exception v3

    .line 274
    :goto_1
    iget-object v3, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mBindings:Ljava/util/EnumMap;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/EnumMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    goto :goto_0

    .line 277
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mBindings:Ljava/util/EnumMap;

    invoke-virtual {v0}, Ljava/util/EnumMap;->size()I

    move-result v0

    if-nez v0, :cond_2

    .line 281
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mIsDefunct:Z

    .line 282
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->mAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-static {v0, p0}, Lorg/mozilla/gecko/process/ServiceAllocator;->-$$Nest$mrelease(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)V

    .line 283
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;->onReleaseResources()V

    .line 284
    return-void

    .line 278
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unable to release all bindings"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
