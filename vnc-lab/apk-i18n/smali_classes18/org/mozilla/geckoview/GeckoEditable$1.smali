.class Lorg/mozilla/geckoview/GeckoEditable$1;
.super Ljava/lang/Object;
.source "GeckoEditable.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable;->setListener(Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;

.field final synthetic val$newListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 870
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoEditable$1;->val$newListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$1;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 877
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$1;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$1;->val$newListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    iput-object v1, v0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    .line 878
    return-void
.end method
