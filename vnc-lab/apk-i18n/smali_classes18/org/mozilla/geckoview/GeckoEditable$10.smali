.class Lorg/mozilla/geckoview/GeckoEditable$10;
.super Ljava/lang/Object;
.source "GeckoEditable.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable;->updateCompositionRects(Landroid/os/IBinder;[Landroid/graphics/RectF;Landroid/graphics/RectF;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;

.field final synthetic val$caretRect:Landroid/graphics/RectF;

.field final synthetic val$rects:[Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;[Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2419
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoEditable$10;->val$rects:[Landroid/graphics/RectF;

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoEditable$10;->val$caretRect:Landroid/graphics/RectF;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$10;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2422
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$10;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    if-nez v0, :cond_0

    .line 2423
    return-void

    .line 2425
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$10;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$10;->val$rects:[Landroid/graphics/RectF;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable$10;->val$caretRect:Landroid/graphics/RectF;

    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->updateCompositionRects([Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    .line 2426
    return-void
.end method
