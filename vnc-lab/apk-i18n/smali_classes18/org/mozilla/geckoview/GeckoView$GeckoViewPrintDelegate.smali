.class Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;
.super Ljava/lang/Object;
.source "GeckoView.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GeckoViewPrintDelegate"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoView;


# direct methods
.method public static synthetic $r8$lambda$p1Hej6FS2JK0_iORlKQ2wQsXiIE(Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;Ljava/io/InputStream;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->lambda$onPrint$0(Ljava/io/InputStream;)V

    return-void
.end method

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

    .line 1346
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    return-void
.end method

.method private synthetic lambda$onPrint$0(Ljava/io/InputStream;)V
    .locals 0

    .line 1351
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->onPrint(Ljava/io/InputStream;)V

    .line 1352
    return-void
.end method

.method static synthetic lambda$onPrint$1(Ljava/lang/Throwable;)V
    .locals 2

    .line 1353
    const-string v0, "GeckoView"

    const-string v1, "Could not create a content PDF to print."

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public onPrint(Ljava/io/InputStream;)V
    .locals 0

    .line 1357
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->onPrintWithStatus(Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;

    .line 1358
    return-void
.end method

.method public onPrint(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 1348
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->saveAsPdf()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1349
    new-instance v0, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;)V

    new-instance v1, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 1354
    return-void
.end method

.method public onPrintWithStatus(Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 1361
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 1362
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fgetmActivityDelegate(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

    move-result-object v1

    const-string v2, "GeckoView"

    if-nez v1, :cond_0

    .line 1363
    const-string p1, "Missing an activity context delegate, which is required for printing."

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1364
    new-instance p1, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;

    const/4 v1, -0x4

    invoke-direct {p1, v1}, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;-><init>(I)V

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 1366
    return-object v0

    .line 1368
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fgetmActivityDelegate(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

    move-result-object v1

    invoke-interface {v1}, Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;->getActivityContext()Landroid/content/Context;

    move-result-object v1

    .line 1369
    if-nez v1, :cond_1

    .line 1370
    const-string p1, "An activity context is required for printing."

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1371
    new-instance p1, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;

    const/4 v1, -0x5

    invoke-direct {p1, v1}, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;-><init>(I)V

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 1373
    return-object v0

    .line 1375
    :cond_1
    nop

    .line 1376
    const-string v2, "print"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/print/PrintManager;

    .line 1377
    new-instance v3, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;

    invoke-direct {v3, p1, v1, v0}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;-><init>(Ljava/io/InputStream;Landroid/content/Context;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1379
    const-string p1, "Firefox"

    const/4 v1, 0x0

    invoke-virtual {v2, p1, v3, v1}, Landroid/print/PrintManager;->print(Ljava/lang/String;Landroid/print/PrintDocumentAdapter;Landroid/print/PrintAttributes;)Landroid/print/PrintJob;

    .line 1380
    return-object v0
.end method
