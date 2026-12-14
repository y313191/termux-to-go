.class Lorg/mozilla/gecko/gfx/AndroidVsync$1;
.super Ljava/lang/Object;
.source "AndroidVsync.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/gfx/AndroidVsync;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/gfx/AndroidVsync;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/gfx/AndroidVsync;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 29
    iput-object p1, p0, Lorg/mozilla/gecko/gfx/AndroidVsync$1;->this$0:Lorg/mozilla/gecko/gfx/AndroidVsync;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 32
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/AndroidVsync$1;->this$0:Lorg/mozilla/gecko/gfx/AndroidVsync;

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mChoreographer:Landroid/view/Choreographer;

    .line 33
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/AndroidVsync$1;->this$0:Lorg/mozilla/gecko/gfx/AndroidVsync;

    invoke-static {v0}, Lorg/mozilla/gecko/gfx/AndroidVsync;->-$$Nest$fgetmObservingVsync(Lorg/mozilla/gecko/gfx/AndroidVsync;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 34
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/AndroidVsync$1;->this$0:Lorg/mozilla/gecko/gfx/AndroidVsync;

    iget-object v0, v0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mChoreographer:Landroid/view/Choreographer;

    iget-object v1, p0, Lorg/mozilla/gecko/gfx/AndroidVsync$1;->this$0:Lorg/mozilla/gecko/gfx/AndroidVsync;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 36
    :cond_0
    return-void
.end method
