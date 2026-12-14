.class Lorg/mozilla/geckoview/GeckoEditable$4;
.super Ljava/lang/Object;
.source "GeckoEditable.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable;->notifyIME(Lorg/mozilla/gecko/IGeckoEditableChild;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;

.field final synthetic val$child:Lorg/mozilla/gecko/IGeckoEditableChild;

.field final synthetic val$type:I


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/gecko/IGeckoEditableChild;I)V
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

    .line 1693
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoEditable$4;->val$child:Lorg/mozilla/gecko/IGeckoEditableChild;

    iput p3, p0, Lorg/mozilla/geckoview/GeckoEditable$4;->val$type:I

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$4;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1696
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$4;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$4;->val$child:Lorg/mozilla/gecko/IGeckoEditableChild;

    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable$4;->val$type:I

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoEditable;->icNotifyIME(Lorg/mozilla/gecko/IGeckoEditableChild;I)V

    .line 1697
    return-void
.end method
