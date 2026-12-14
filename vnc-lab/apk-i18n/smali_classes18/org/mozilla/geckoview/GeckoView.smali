.class public Lorg/mozilla/geckoview/GeckoView;
.super Landroid/widget/FrameLayout;
.source "GeckoView.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoView$Display;,
        Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;,
        Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;,
        Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;,
        Lorg/mozilla/geckoview/GeckoView$ViewBackend;
    }
.end annotation


# static fields
.field public static final BACKEND_SURFACE_VIEW:I = 0x1

.field public static final BACKEND_TEXTURE_VIEW:I = 0x2

.field private static final DEBUG:Z = false

.field static final DEFAULT_DARK_COLOR:I = -0xd5d5d2

.field private static final KEYBOARD_WINDOW_INSETS_LISTENER:Ljava/lang/String; = "KEYBOARD_WINDOW_INSETS_LISTENER"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoView"


# instance fields
.field private mActivityDelegate:Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

.field private mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

.field private mAutofillEnabled:Z

.field mAutofillSession:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/Autofill$Session;",
            ">;"
        }
    .end annotation
.end field

.field protected final mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

.field private mIsResettingFocus:Z

.field private mIsSessionPoisoned:Z

.field private mLastCoverColor:Ljava/lang/Integer;

.field private mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

.field private mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

.field protected mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private final mSessionOwner:Lorg/mozilla/geckoview/GeckoSession$Owner;

.field private mStateSaved:Z

.field private mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

.field private final mWindowInsetsListeners:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroidx/core/view/OnApplyWindowInsetsListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$3-Kl9E99f96z77Ya0aLN2SdsgjQ(Lorg/mozilla/geckoview/GeckoView;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoView;->lambda$attachWindowInsetsListener$0(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Kz7UmDq4ypAKOuoUjdK5rjR4GSA(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/geckoview/GeckoSession;
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView;->lambda$onAttachedToWindow$0()Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Rp3KzJjhet9N6uVDeU3qCGdpBJQ(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView;->uncover()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmActivityDelegate(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSurfaceWrapper(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/gecko/SurfaceViewWrapper;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsResettingFocus(Lorg/mozilla/geckoview/GeckoView;Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mIsResettingFocus:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsSessionPoisoned(Lorg/mozilla/geckoview/GeckoView;Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 303
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 86
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    .line 91
    new-instance p1, Lorg/mozilla/geckoview/GeckoView$Display;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lorg/mozilla/geckoview/GeckoView$Display;-><init>(Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoView$Display-IA;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 98
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillSession:Ljava/lang/ref/WeakReference;

    .line 102
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    .line 110
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillEnabled:Z

    .line 559
    new-instance p1, Lorg/mozilla/geckoview/GeckoView$1;

    invoke-direct {p1, p0}, Lorg/mozilla/geckoview/GeckoView$1;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSessionOwner:Lorg/mozilla/geckoview/GeckoSession$Owner;

    .line 304
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView;->init()V

    .line 305
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 315
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 86
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    .line 91
    new-instance p1, Lorg/mozilla/geckoview/GeckoView$Display;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoView$Display;-><init>(Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoView$Display-IA;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 98
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillSession:Ljava/lang/ref/WeakReference;

    .line 102
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    .line 110
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillEnabled:Z

    .line 559
    new-instance p1, Lorg/mozilla/geckoview/GeckoView$1;

    invoke-direct {p1, p0}, Lorg/mozilla/geckoview/GeckoView$1;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSessionOwner:Lorg/mozilla/geckoview/GeckoSession$Owner;

    .line 316
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView;->init()V

    .line 317
    return-void
.end method

.method private attachWindowInsetsListener(Landroid/app/Activity;)V
    .locals 2

    .line 695
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    .line 696
    new-instance v0, Lorg/mozilla/geckoview/GeckoView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoView$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    invoke-static {p1, v0}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 711
    goto :goto_0

    .line 709
    :catch_0
    move-exception p1

    .line 710
    const-string v0, "GeckoView"

    const-string v1, "Failed to attach WindowInsetsListener: "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 712
    :goto_0
    return-void
.end method

.method private coverUntilFirstPaintInternal(I)V
    .locals 1

    .line 384
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 386
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    if-eqz v0, :cond_0

    .line 387
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->setBackgroundColor(I)V

    .line 389
    :cond_0
    return-void
.end method

.method private defaultColor()I
    .locals 2

    .line 487
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mLastCoverColor:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 488
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mLastCoverColor:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    .line 491
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 496
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntime;->usesDarkTheme()Z

    move-result v0

    if-eqz v0, :cond_2

    const v1, -0xd5d5d2

    :cond_2
    return v1

    .line 492
    :cond_3
    :goto_0
    return v1
.end method

.method private detachWindowInsetsListener(Landroid/app/Activity;)V
    .locals 2

    .line 723
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    .line 724
    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 727
    goto :goto_0

    .line 725
    :catch_0
    move-exception p1

    .line 726
    const-string v0, "GeckoView"

    const-string v1, "Failed to detach WindowInsetsListener: "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 728
    :goto_0
    return-void
.end method

.method private static getActivityFromContext(Landroid/content/Context;)Landroid/app/Activity;
    .locals 1

    .line 320
    nop

    .line 321
    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    .line 322
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 323
    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 325
    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    .line 327
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private init()V
    .locals 4

    .line 331
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->setFocusable(Z)V

    .line 332
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->setFocusableInTouchMode(Z)V

    .line 333
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->setImportantForAccessibility(I)V

    .line 337
    const/high16 v0, 0x60000

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->setDescendantFocusability(I)V

    .line 341
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 342
    const v1, 0x101009c

    const v2, -0x101009c

    filled-new-array {v1, v2}, [I

    move-result-object v1

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, -0x1

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 345
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 347
    new-instance v0, Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/SurfaceViewWrapper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    .line 348
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {v0, v3}, Lorg/mozilla/gecko/SurfaceViewWrapper;->setBackgroundColor(I)V

    .line 349
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    .line 350
    invoke-virtual {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 349
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->setListener(Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;)V

    .line 356
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->getActivityFromContext(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 357
    if-eqz v0, :cond_0

    .line 358
    new-instance v1, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    invoke-direct {v1, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;-><init>(Landroid/app/Activity;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    .line 361
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;-><init>(Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    .line 362
    new-instance v0, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;-><init>(Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    .line 363
    return-void
.end method

.method private synthetic lambda$attachWindowInsetsListener$0(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 2

    .line 699
    nop

    .line 701
    invoke-virtual {p2}, Landroidx/core/view/WindowInsetsCompat;->toWindowInsets()Landroid/view/WindowInsets;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p2

    .line 700
    invoke-static {p2}, Landroidx/core/view/WindowInsetsCompat;->toWindowInsetsCompat(Landroid/view/WindowInsets;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p2

    .line 704
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/core/view/OnApplyWindowInsetsListener;

    .line 705
    invoke-interface {v1, p1, p2}, Landroidx/core/view/OnApplyWindowInsetsListener;->onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p2

    .line 706
    goto :goto_0

    .line 707
    :cond_0
    return-object p2
.end method

.method private synthetic lambda$onAttachedToWindow$0()Lorg/mozilla/geckoview/GeckoSession;
    .locals 1

    .line 766
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    return-object v0
.end method

.method private uncover()V
    .locals 1

    .line 380
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->coverUntilFirstPaintInternal(I)V

    .line 381
    return-void
.end method


# virtual methods
.method public addWindowInsetsListener(Ljava/lang/String;Landroidx/core/view/OnApplyWindowInsetsListener;)V
    .locals 1

    .line 740
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 741
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 742
    return-void
.end method

.method public autofill(Landroid/util/SparseArray;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/view/autofill/AutofillValue;",
            ">;)V"
        }
    .end annotation

    .line 1046
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillSession:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/Autofill$Session;

    .line 1047
    if-nez v0, :cond_0

    .line 1048
    return-void

    .line 1050
    :cond_0
    new-instance v1, Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v2

    invoke-direct {v1, v2}, Landroid/util/SparseArray;-><init>(I)V

    .line 1051
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 1052
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/autofill/AutofillValue;

    .line 1053
    invoke-virtual {v3}, Landroid/view/autofill/AutofillValue;->isText()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1055
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    invoke-virtual {v3}, Landroid/view/autofill/AutofillValue;->getTextValue()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1051
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1058
    :cond_2
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/Autofill$Session;->autofill(Landroid/util/SparseArray;)V

    .line 1059
    return-void
.end method

.method public captureFullPage()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 1093
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView$Display;->captureFullPage()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public capturePixels()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 1079
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView$Display;->capturePixels()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public coverUntilFirstPaint(I)V
    .locals 1

    .line 372
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mLastCoverColor:Ljava/lang/Integer;

    .line 373
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 374
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getCompositorController()Lorg/mozilla/geckoview/CompositorController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/CompositorController;->setClearColor(I)V

    .line 376
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoView;->coverUntilFirstPaintInternal(I)V

    .line 377
    return-void
.end method

.method public dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 957
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 959
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 960
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->draw(Landroid/graphics/Canvas;)V

    .line 962
    :cond_0
    return-void
.end method

.method public gatherTransparentRegion(Landroid/graphics/Region;)Z
    .locals 1

    .line 816
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    if-eqz v0, :cond_0

    .line 817
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView$Display;->onGlobalLayout()V

    .line 819
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->gatherTransparentRegion(Landroid/graphics/Region;)Z

    move-result p1

    return p1
.end method

.method public getActivityContextDelegate()Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;
    .locals 1

    .line 1325
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

    return-object v0
.end method

.method public getAutofillEnabled()Z
    .locals 1

    .line 1118
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillEnabled:Z

    return v0
.end method

.method getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;
    .locals 1

    .line 674
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    return-object v0
.end method

.method public getHandler()Landroid/os/Handler;
    .locals 1

    .line 898
    invoke-super {p0}, Landroid/widget/FrameLayout;->getHandler()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method public getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;
    .locals 1

    .line 683
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 684
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    return-object v0
.end method

.method public getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;
    .locals 1

    .line 1334
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    return-object v0
.end method

.method public getPrintDelegate(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V
    .locals 0

    .line 1343
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    .line 1344
    return-void
.end method

.method public getSession()Lorg/mozilla/geckoview/GeckoSession;
    .locals 1

    .line 668
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    return-object v0
.end method

.method public isVisibleToUserForAutofill(I)Z
    .locals 0

    .line 1066
    const/4 p1, 0x1

    return p1
.end method

.method maybeSetActive(Z)V
    .locals 1

    .line 476
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 477
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->maybeSetActive(Z)V

    .line 479
    :cond_0
    return-void
.end method

.method public onAttachedToWindow()V
    .locals 2

    .line 757
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    if-nez v0, :cond_2

    .line 761
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 762
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession;->acquireDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView$Display;->acquire(Lorg/mozilla/geckoview/GeckoDisplay;)V

    .line 765
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    .line 766
    new-instance v0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;

    new-instance v1, Lorg/mozilla/geckoview/GeckoView$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/GeckoView$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;-><init>(Ljava/util/function/Supplier;)V

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->setScrollCaptureCallback(Landroid/view/ScrollCaptureCallback;)V

    .line 767
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->setScrollCaptureHint(I)V

    .line 770
    :cond_1
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 773
    const-string v0, "KEYBOARD_WINDOW_INSETS_LISTENER"

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoView;->addWindowInsetsListener(Ljava/lang/String;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    .line 774
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->getActivityFromContext(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->attachWindowInsetsListener(Landroid/app/Activity;)V

    .line 775
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoAppShell;->setDisplayId(I)V

    .line 776
    return-void

    .line 758
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Trying to display a view with invalid session."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 801
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 803
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 804
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    .line 805
    if-eqz v0, :cond_0

    .line 806
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->configurationChanged(Landroid/content/res/Configuration;)V

    .line 809
    :cond_0
    return-void
.end method

.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 1

    .line 903
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 904
    const/4 p1, 0x0

    return-object p1

    .line 906
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionTextInput;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;

    move-result-object p1

    return-object p1
.end method

.method public onDetachedFromWindow()V
    .locals 2

    .line 780
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 782
    const-string v0, "KEYBOARD_WINDOW_INSETS_LISTENER"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->removeWindowInsetsListener(Ljava/lang/String;)V

    .line 783
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 784
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->getActivityFromContext(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->detachWindowInsetsListener(Landroid/app/Activity;)V

    .line 786
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    .line 787
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->setScrollCaptureCallback(Landroid/view/ScrollCaptureCallback;)V

    .line 788
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->setScrollCaptureHint(I)V

    .line 791
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_2

    .line 792
    return-void

    .line 796
    :cond_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoView$Display;->release()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->releaseDisplay(Lorg/mozilla/geckoview/GeckoDisplay;)V

    .line 797
    return-void
.end method

.method public onDragEvent(Landroid/view/DragEvent;)Z
    .locals 1

    .line 1406
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 1407
    const/4 p1, 0x0

    return p1

    .line 1409
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/PanZoomController;->onDragEvent(Landroid/view/DragEvent;)Z

    move-result p1

    return p1
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
    .locals 0

    .line 847
    invoke-super {p0, p1, p2, p3}, Landroid/widget/FrameLayout;->onFocusChanged(ZILandroid/graphics/Rect;)V

    .line 849
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoView;->mIsResettingFocus:Z

    if-eqz p2, :cond_0

    .line 850
    return-void

    .line 853
    :cond_0
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz p2, :cond_1

    .line 854
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 857
    :cond_1
    if-nez p1, :cond_2

    .line 858
    return-void

    .line 861
    :cond_2
    new-instance p1, Lorg/mozilla/geckoview/GeckoView$3;

    invoke-direct {p1, p0}, Lorg/mozilla/geckoview/GeckoView$3;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoView;->post(Ljava/lang/Runnable;)Z

    .line 894
    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 1012
    invoke-static {p1}, Lorg/mozilla/gecko/AndroidGamepadManager;->handleMotionEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1013
    return v1

    .line 1016
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_1

    .line 1017
    return v1

    .line 1020
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility;->onMotionEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1021
    return v1

    .line 1024
    :cond_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/PanZoomController;->onMotionEvent(Landroid/view/MotionEvent;)V

    .line 1025
    return v1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 930
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 931
    return v1

    .line 933
    :cond_0
    invoke-static {p2}, Lorg/mozilla/gecko/AndroidGamepadManager;->handleKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 934
    return v1

    .line 936
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/SessionTextInput;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 941
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 942
    return v1

    .line 944
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/SessionTextInput;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public onKeyMultiple(IILandroid/view/KeyEvent;)Z
    .locals 2

    .line 949
    invoke-super {p0, p1, p2, p3}, Landroid/widget/FrameLayout;->onKeyMultiple(IILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 950
    return v1

    .line 952
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/geckoview/SessionTextInput;->onKeyMultiple(IILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 911
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 912
    return v1

    .line 914
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/SessionTextInput;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 919
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 920
    return v1

    .line 922
    :cond_0
    invoke-static {p2}, Lorg/mozilla/gecko/AndroidGamepadManager;->handleKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 923
    return v1

    .line 925
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/SessionTextInput;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public onProvideAutofillVirtualStructure(Landroid/view/ViewStructure;I)V
    .locals 2

    .line 1030
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 1031
    return-void

    .line 1034
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    .line 1037
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillSession:Ljava/lang/ref/WeakReference;

    .line 1038
    invoke-virtual {v0, p0, p1, p2}, Lorg/mozilla/geckoview/Autofill$Session;->fillViewStructure(Landroid/view/View;Landroid/view/ViewStructure;I)V

    .line 1039
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 967
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    .line 968
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->requestFocus()Z

    .line 971
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_1

    .line 972
    const/4 p1, 0x0

    return p1

    .line 975
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/PanZoomController;->onTouchEvent(Landroid/view/MotionEvent;)V

    .line 976
    const/4 p1, 0x1

    return p1
.end method

.method public onTouchEventForDetailResult(Landroid/view/MotionEvent;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/MotionEvent;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;",
            ">;"
        }
    .end annotation

    .line 993
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    .line 994
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->requestFocus()Z

    .line 997
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_1

    .line 998
    new-instance p1, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0, v0}, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;-><init>(III)V

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 1007
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/PanZoomController;->onTouchEventForDetailResult(Landroid/view/MotionEvent;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 824
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowFocusChanged(Z)V

    .line 829
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->isFocused()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 830
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 832
    :cond_0
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 1

    .line 836
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowVisibilityChanged(I)V

    .line 839
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->hasWindowFocus()Z

    move-result p1

    if-nez p1, :cond_0

    .line 840
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 842
    :cond_0
    return-void
.end method

.method public releaseSession()Lorg/mozilla/geckoview/GeckoSession;
    .locals 4

    .line 510
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 512
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 513
    return-object v1

    .line 516
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 517
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoView$Display;->release()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoSession;->releaseDisplay(Lorg/mozilla/geckoview/GeckoDisplay;)V

    .line 518
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setInvalidationCallback(Ljava/lang/Runnable;)V

    .line 519
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 520
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getCompositorController()Lorg/mozilla/geckoview/CompositorController;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/CompositorController;->setFirstPaintCallback(Ljava/lang/Runnable;)V

    .line 522
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/geckoview/SessionAccessibility;->getView()Landroid/view/View;

    move-result-object v2

    if-ne v2, p0, :cond_1

    .line 523
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/SessionAccessibility;->setView(Landroid/view/View;)V

    .line 526
    :cond_1
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v2

    if-ne v2, p0, :cond_2

    .line 527
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/SessionTextInput;->setView(Landroid/view/View;)V

    .line 530
    :cond_2
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoView;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    if-ne v2, v3, :cond_3

    .line 531
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->setSelectionActionDelegate(Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;)V

    .line 534
    :cond_3
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-ne v2, v3, :cond_4

    .line 535
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 538
    :cond_4
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    if-ne v2, v3, :cond_5

    .line 539
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setPrintDelegate(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V

    .line 542
    :cond_5
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    move-result-object v2

    invoke-interface {v2}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->getView()Landroid/view/View;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {v3}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v3

    if-ne v2, v3, :cond_6

    .line 543
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    move-result-object v2

    invoke-interface {v2, v1}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->setView(Landroid/view/View;)V

    .line 546
    :cond_6
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getHapticFeedbackController()Lorg/mozilla/gecko/HapticFeedbackController;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/gecko/HapticFeedbackController;->getView()Landroid/view/View;

    move-result-object v2

    if-ne v2, p0, :cond_7

    .line 547
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getHapticFeedbackController()Lorg/mozilla/gecko/HapticFeedbackController;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/gecko/HapticFeedbackController;->setView(Landroid/view/View;)V

    .line 550
    :cond_7
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->isFocused()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_8

    .line 551
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 553
    :cond_8
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 554
    iput-boolean v3, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    .line 555
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->releaseOwner()V

    .line 556
    return-object v0
.end method

.method public removeWindowInsetsListener(Ljava/lang/String;)V
    .locals 1

    .line 751
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 752
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 753
    return-void
.end method

.method public requestNewSurface()V
    .locals 1

    .line 1393
    new-instance v0, Lorg/mozilla/geckoview/GeckoView$4;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoView$4;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->post(Ljava/lang/Runnable;)Z

    .line 1401
    return-void
.end method

.method public setActivityContextDelegate(Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;)V
    .locals 0

    .line 1316
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

    .line 1317
    return-void
.end method

.method public setAutofillEnabled(Z)V
    .locals 2

    .line 1105
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillEnabled:Z

    .line 1107
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_1

    .line 1108
    if-nez p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-ne v0, v1, :cond_0

    .line 1109
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    goto :goto_0

    .line 1110
    :cond_0
    if-eqz p1, :cond_1

    .line 1111
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 1114
    :cond_1
    :goto_0
    return-void
.end method

.method public setDynamicToolbarMaxHeight(I)V
    .locals 1

    .line 472
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoView$Display;->setDynamicToolbarMaxHeight(I)V

    .line 473
    return-void
.end method

.method public setSession(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 5

    .line 583
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 585
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-ne p1, v0, :cond_0

    .line 587
    return-void

    .line 590
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->releaseSession()Lorg/mozilla/geckoview/GeckoSession;

    .line 592
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSessionOwner:Lorg/mozilla/geckoview/GeckoSession$Owner;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setOwner(Lorg/mozilla/geckoview/GeckoSession$Owner;)V

    .line 593
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 594
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    .line 597
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getCompositorController()Lorg/mozilla/geckoview/CompositorController;

    move-result-object v0

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView;->defaultColor()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/CompositorController;->setClearColor(I)V

    .line 599
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 600
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->acquireDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView$Display;->acquire(Lorg/mozilla/geckoview/GeckoDisplay;)V

    .line 603
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 604
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setTheme(Landroid/content/Context;)V

    .line 605
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 606
    nop

    .line 607
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    move-result-object v1

    new-instance v2, Lorg/mozilla/geckoview/GeckoView$2;

    invoke-direct {v2, p0}, Lorg/mozilla/geckoview/GeckoView$2;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    .line 608
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setInvalidationCallback(Ljava/lang/Runnable;)V

    .line 616
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 617
    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    .line 618
    nop

    .line 619
    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    .line 620
    const v3, 0x101004d

    const/4 v4, 0x1

    invoke-virtual {v0, v3, v2, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 621
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    invoke-virtual {v2, v1}, Landroid/util/TypedValue;->getDimension(Landroid/util/DisplayMetrics;)F

    move-result v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/PanZoomController;->setScrollFactor(F)V

    goto :goto_0

    .line 623
    :cond_2
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float v1, v1

    const v2, 0x3d99999a    # 0.075f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/PanZoomController;->setScrollFactor(F)V

    .line 626
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getCompositorController()Lorg/mozilla/geckoview/CompositorController;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/GeckoView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/GeckoView$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/CompositorController;->setFirstPaintCallback(Ljava/lang/Runnable;)V

    .line 628
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_3

    .line 629
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/SessionTextInput;->setView(Landroid/view/View;)V

    .line 632
    :cond_3
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_4

    .line 633
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/SessionAccessibility;->setView(Landroid/view/View;)V

    .line 636
    :cond_4
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    move-result-object v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    if-eqz v0, :cond_5

    .line 637
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setSelectionActionDelegate(Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;)V

    .line 640
    :cond_5
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillEnabled:Z

    if-eqz v0, :cond_6

    .line 641
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 644
    :cond_6
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    move-result-object v0

    invoke-interface {v0}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_7

    .line 645
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {v1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->setView(Landroid/view/View;)V

    .line 648
    :cond_7
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getHapticFeedbackController()Lorg/mozilla/gecko/HapticFeedbackController;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/HapticFeedbackController;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_8

    .line 649
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getHapticFeedbackController()Lorg/mozilla/gecko/HapticFeedbackController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/HapticFeedbackController;->setView(Landroid/view/View;)V

    .line 652
    :cond_8
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    move-result-object v0

    if-nez v0, :cond_9

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    if-eqz v0, :cond_9

    .line 653
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setPrintDelegate(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V

    .line 656
    :cond_9
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 657
    invoke-virtual {p1, v4}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 659
    :cond_a
    return-void
.end method

.method public setVerticalClipping(I)V
    .locals 1

    .line 458
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 460
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoView$Display;->setVerticalClipping(I)V

    .line 461
    return-void
.end method

.method public setViewBackend(I)V
    .locals 1

    .line 419
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->removeView(Landroid/view/View;)V

    .line 421
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 422
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->useSurfaceView(Landroid/content/Context;)V

    goto :goto_0

    .line 423
    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 424
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->useTextureView(Landroid/content/Context;)V

    .line 427
    :cond_1
    :goto_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {p1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoView;->addView(Landroid/view/View;)V

    .line 429
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz p1, :cond_2

    .line 430
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    move-result-object p1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v0

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->setView(Landroid/view/View;)V

    .line 432
    :cond_2
    return-void
.end method

.method public shouldPinOnScreen()Z
    .locals 1

    .line 443
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 445
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView$Display;->shouldPinOnScreen()Z

    move-result v0

    return v0
.end method
