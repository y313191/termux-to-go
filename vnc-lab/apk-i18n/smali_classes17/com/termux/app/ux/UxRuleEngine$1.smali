.class Lcom/termux/app/ux/UxRuleEngine$1;
.super Ljava/lang/Object;
.source "UxRuleEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxRuleEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxRuleEngine;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxRuleEngine;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/termux/app/ux/UxRuleEngine$1;->this$0:Lcom/termux/app/ux/UxRuleEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 35
    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine$1;->this$0:Lcom/termux/app/ux/UxRuleEngine;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxRuleEngine;->access$002(Lcom/termux/app/ux/UxRuleEngine;Z)Z

    .line 36
    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine$1;->this$0:Lcom/termux/app/ux/UxRuleEngine;

    invoke-static {v0}, Lcom/termux/app/ux/UxRuleEngine;->access$100(Lcom/termux/app/ux/UxRuleEngine;)V

    .line 37
    return-void
.end method
