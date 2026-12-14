.class final Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;
.super Lorg/mozilla/gecko/IGeckoEditableChild$Stub;
.source "GeckoEditableChild.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoEditableChild;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "RemoteChild"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/GeckoEditableChild;


# direct methods
.method private constructor <init>(Lorg/mozilla/gecko/GeckoEditableChild;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 29
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    invoke-direct {p0}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/GeckoEditableChild;Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;-><init>(Lorg/mozilla/gecko/GeckoEditableChild;)V

    return-void
.end method


# virtual methods
.method public onImeAddCompositionRange(IIIIIZIII)V
    .locals 11

    .line 90
    move-object v0, p0

    iget-object v1, v0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    invoke-virtual/range {v1 .. v10}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeAddCompositionRange(IIIIIZIII)V

    .line 100
    return-void
.end method

.method public onImeInsertImage([BLjava/lang/String;)V
    .locals 1

    .line 76
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeInsertImage([BLjava/lang/String;)V

    .line 77
    return-void
.end method

.method public onImeReplaceText(IILjava/lang/String;)V
    .locals 1

    .line 71
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeReplaceText(IILjava/lang/String;)V

    .line 72
    return-void
.end method

.method public onImeRequestCommit()V
    .locals 1

    .line 114
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeRequestCommit()V

    .line 115
    return-void
.end method

.method public onImeRequestCursorUpdates(I)V
    .locals 1

    .line 109
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeRequestCursorUpdates(I)V

    .line 110
    return-void
.end method

.method public onImeSynchronize()V
    .locals 1

    .line 66
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeSynchronize()V

    .line 67
    return-void
.end method

.method public onImeUpdateComposition(III)V
    .locals 1

    .line 104
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/gecko/GeckoEditableChild;->onImeUpdateComposition(III)V

    .line 105
    return-void
.end method

.method public onKeyEvent(IIIIIJIIIZZLandroid/view/KeyEvent;)V
    .locals 15

    .line 49
    move-object v0, p0

    iget-object v1, v0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-wide/from16 v7, p6

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    move-object/from16 v14, p13

    invoke-virtual/range {v1 .. v14}, Lorg/mozilla/gecko/GeckoEditableChild;->onKeyEvent(IIIIIJIIIZZLandroid/view/KeyEvent;)V

    .line 62
    return-void
.end method

.method public transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V
    .locals 1

    .line 32
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild$RemoteChild;->this$0:Lorg/mozilla/gecko/GeckoEditableChild;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/GeckoEditableChild;->transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V

    .line 33
    return-void
.end method
