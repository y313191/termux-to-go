.class Lcom/termux/app/ux/UxSmartFlow$7;
.super Ljava/lang/Object;
.source "UxSmartFlow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSmartFlow;->showRecBar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSmartFlow;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSmartFlow;)V
    .locals 0

    .line 1093
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$7;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1096
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$7;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxSmartFlow;->stopRecording(Z)V

    .line 1097
    return-void
.end method
