.class Lorg/mozilla/gecko/AndroidGamepadManager$3;
.super Ljava/lang/Object;
.source "AndroidGamepadManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/AndroidGamepadManager;->addGamepad(Landroid/view/InputDevice;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$device:Landroid/view/InputDevice;

.field final synthetic val$gamepadId:[B


# direct methods
.method constructor <init>(Landroid/view/InputDevice;[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 371
    iput-object p1, p0, Lorg/mozilla/gecko/AndroidGamepadManager$3;->val$device:Landroid/view/InputDevice;

    iput-object p2, p0, Lorg/mozilla/gecko/AndroidGamepadManager$3;->val$gamepadId:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 374
    iget-object v0, p0, Lorg/mozilla/gecko/AndroidGamepadManager$3;->val$device:Landroid/view/InputDevice;

    invoke-virtual {v0}, Landroid/view/InputDevice;->getId()I

    move-result v0

    iget-object v1, p0, Lorg/mozilla/gecko/AndroidGamepadManager$3;->val$gamepadId:[B

    invoke-static {v0, v1}, Lorg/mozilla/gecko/AndroidGamepadManager;->handleGamepadAdded(I[B)V

    .line 375
    return-void
.end method
