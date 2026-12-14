.class Lorg/mozilla/geckoview/SessionAccessibility$Settings;
.super Ljava/lang/Object;
.source "SessionAccessibility.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/SessionAccessibility;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Settings"
.end annotation


# static fields
.field private static volatile sEnabled:Z

.field private static volatile sForceEnabled:Z

.field private static volatile sTouchExplorationEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 492
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 493
    nop

    .line 494
    const-string v1, "accessibility"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    .line 496
    new-instance v1, Lorg/mozilla/geckoview/SessionAccessibility$Settings$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/mozilla/geckoview/SessionAccessibility$Settings$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityManager;->addAccessibilityStateChangeListener(Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;)Z

    .line 499
    new-instance v1, Lorg/mozilla/geckoview/SessionAccessibility$Settings$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/mozilla/geckoview/SessionAccessibility$Settings$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityManager;->addTouchExplorationStateChangeListener(Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;)Z

    .line 501
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 481
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static dispatch()V
    .locals 4

    .line 521
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 522
    invoke-static {}, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->isEnabled()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->toggleNativeAccessibility(Z)V

    goto :goto_0

    .line 524
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 528
    invoke-static {}, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->isEnabled()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 524
    const-class v2, Lorg/mozilla/geckoview/SessionAccessibility$Settings;

    const-string v3, "toggleNativeAccessibility"

    invoke-static {v0, v2, v3, v1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 530
    :goto_0
    return-void
.end method

.method public static isEnabled()Z
    .locals 1

    .line 504
    sget-boolean v0, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->sEnabled:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->sForceEnabled:Z

    if-eqz v0, :cond_0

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

.method public static isTouchExplorationEnabled()Z
    .locals 1

    .line 508
    sget-boolean v0, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->sTouchExplorationEnabled:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->sForceEnabled:Z

    if-eqz v0, :cond_0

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

.method static synthetic lambda$static$0(Z)V
    .locals 0

    .line 497
    invoke-static {}, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->updateAccessibilitySettings()V

    return-void
.end method

.method static synthetic lambda$static$1(Z)V
    .locals 0

    .line 500
    invoke-static {}, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->updateAccessibilitySettings()V

    return-void
.end method

.method public static setForceEnabled(Z)V
    .locals 0

    .line 487
    sput-boolean p0, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->sForceEnabled:Z

    .line 488
    invoke-static {}, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->dispatch()V

    .line 489
    return-void
.end method

.method private static native toggleNativeAccessibility(Z)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static updateAccessibilitySettings()V
    .locals 2

    .line 514
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "accessibility"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    .line 515
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v1

    sput-boolean v1, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->sEnabled:Z

    .line 516
    sget-boolean v1, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->sEnabled:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->sTouchExplorationEnabled:Z

    .line 517
    invoke-static {}, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->dispatch()V

    .line 518
    return-void
.end method
