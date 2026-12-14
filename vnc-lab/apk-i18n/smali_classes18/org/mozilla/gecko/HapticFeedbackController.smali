.class public Lorg/mozilla/gecko/HapticFeedbackController;
.super Ljava/lang/Object;
.source "HapticFeedbackController.java"


# static fields
.field private static final LONG_PRESS:I = 0x1

.field private static final SHORT_PRESS:I = 0x0

.field private static final TEXT_HANDLE_MOVE:I = 0x2


# instance fields
.field private mView:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 42
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 43
    iget-object v0, p0, Lorg/mozilla/gecko/HapticFeedbackController;->mView:Landroid/view/View;

    return-object v0
.end method

.method public performHapticFeedback(I)V
    .locals 1

    .line 53
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 55
    iget-object v0, p0, Lorg/mozilla/gecko/HapticFeedbackController;->mView:Landroid/view/View;

    if-nez v0, :cond_0

    .line 56
    return-void

    .line 59
    :cond_0
    packed-switch p1, :pswitch_data_0

    .line 76
    return-void

    .line 69
    :pswitch_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1b

    if-ge p1, v0, :cond_1

    .line 70
    return-void

    .line 73
    :cond_1
    nop

    .line 74
    const/16 p1, 0x9

    goto :goto_0

    .line 66
    :pswitch_1
    nop

    .line 67
    const/4 p1, 0x0

    goto :goto_0

    .line 62
    :pswitch_2
    nop

    .line 63
    const/4 p1, 0x6

    .line 78
    :goto_0
    iget-object v0, p0, Lorg/mozilla/gecko/HapticFeedbackController;->mView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 79
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setView(Landroid/view/View;)V
    .locals 0

    .line 30
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 31
    iput-object p1, p0, Lorg/mozilla/gecko/HapticFeedbackController;->mView:Landroid/view/View;

    .line 32
    return-void
.end method
