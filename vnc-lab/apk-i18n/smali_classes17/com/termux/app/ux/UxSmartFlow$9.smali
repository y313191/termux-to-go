.class Lcom/termux/app/ux/UxSmartFlow$9;
.super Ljava/lang/Object;
.source "UxSmartFlow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSmartFlow;->showPlayBar(Ljava/lang/String;)V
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

    .line 1165
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$9;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1168
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$9;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxSmartFlow;->stopPlay()V

    .line 1169
    return-void
.end method
