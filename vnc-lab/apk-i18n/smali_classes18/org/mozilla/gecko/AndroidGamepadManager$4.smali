.class Lorg/mozilla/gecko/AndroidGamepadManager$4;
.super Ljava/lang/Object;
.source "AndroidGamepadManager.java"

# interfaces
.implements Landroid/hardware/input/InputManager$InputDeviceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/AndroidGamepadManager;->addDeviceListener(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 387
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInputDeviceAdded(I)V
    .locals 2

    .line 390
    invoke-static {p1}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object p1

    .line 391
    if-nez p1, :cond_0

    .line 392
    return-void

    .line 394
    :cond_0
    invoke-virtual {p1}, Landroid/view/InputDevice;->getSources()I

    move-result v0

    const/16 v1, 0x401

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_1

    .line 395
    invoke-static {p1}, Lorg/mozilla/gecko/AndroidGamepadManager;->-$$Nest$smaddGamepad(Landroid/view/InputDevice;)V

    .line 397
    :cond_1
    return-void
.end method

.method public onInputDeviceChanged(I)V
    .locals 0

    .line 413
    return-void
.end method

.method public onInputDeviceRemoved(I)V
    .locals 1

    .line 401
    invoke-static {}, Lorg/mozilla/gecko/AndroidGamepadManager;->-$$Nest$sfgetsPendingGamepads()Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 404
    invoke-static {}, Lorg/mozilla/gecko/AndroidGamepadManager;->-$$Nest$sfgetsPendingGamepads()Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 405
    return-void

    .line 407
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/AndroidGamepadManager;->-$$Nest$sfgetsGamepads()Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 408
    invoke-static {p1}, Lorg/mozilla/gecko/AndroidGamepadManager;->-$$Nest$smremoveGamepad(I)V

    .line 410
    :cond_1
    return-void
.end method
