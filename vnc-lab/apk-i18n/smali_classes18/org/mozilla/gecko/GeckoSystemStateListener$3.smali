.class Lorg/mozilla/gecko/GeckoSystemStateListener$3;
.super Landroid/content/BroadcastReceiver;
.source "GeckoSystemStateListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/GeckoSystemStateListener;->initialize(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/GeckoSystemStateListener;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/GeckoSystemStateListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 99
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener$3;->this$0:Lorg/mozilla/gecko/GeckoSystemStateListener;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 102
    sget-object p1, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 103
    return-void

    .line 105
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 106
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->onSystemLocaleChanged()V

    .line 107
    return-void

    .line 109
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 110
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->onTimezoneChanged()V

    .line 111
    return-void

    .line 113
    :cond_2
    return-void
.end method
