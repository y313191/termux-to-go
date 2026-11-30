.class Lcom/termux/app/ux/YuanbaoAskPanel$5$1;
.super Ljava/lang/Object;
.source "YuanbaoAskPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/YuanbaoAskPanel$5;->onReceiveValue(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/YuanbaoAskPanel$5;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/YuanbaoAskPanel$5;)V
    .locals 0

    .line 252
    iput-object p1, p0, Lcom/termux/app/ux/YuanbaoAskPanel$5$1;->this$0:Lcom/termux/app/ux/YuanbaoAskPanel$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 254
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$800()V

    .line 255
    iget-object v0, p0, Lcom/termux/app/ux/YuanbaoAskPanel$5$1;->this$0:Lcom/termux/app/ux/YuanbaoAskPanel$5;

    iget v0, v0, Lcom/termux/app/ux/YuanbaoAskPanel$5;->val$seq:I

    invoke-static {v0}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$500(I)V

    .line 256
    return-void
.end method
