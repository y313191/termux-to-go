.class Lorg/mozilla/gecko/GeckoSystemStateListener$2;
.super Ljava/lang/Object;
.source "GeckoSystemStateListener.java"

# interfaces
.implements Landroid/app/UiModeManager$ContrastChangeListener;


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

    .line 88
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener$2;->this$0:Lorg/mozilla/gecko/GeckoSystemStateListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onContrastChanged(F)V
    .locals 0

    .line 91
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->onDeviceChanged()V

    .line 92
    return-void
.end method
