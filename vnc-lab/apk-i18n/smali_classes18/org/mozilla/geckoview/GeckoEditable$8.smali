.class Lorg/mozilla/geckoview/GeckoEditable$8;
.super Ljava/lang/Object;
.source "GeckoEditable.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable;->onSelectionChange(Landroid/os/IBinder;IIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2263
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$8;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 2266
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$8;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable;->icSyncShadowText()V

    .line 2267
    return-void
.end method
