.class Lcom/termux/app/ux/UxToolPage$6;
.super Ljava/lang/Object;
.source "UxToolPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxToolPage;->openRulePanel()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxToolPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxToolPage;)V
    .locals 0

    .line 281
    iput-object p1, p0, Lcom/termux/app/ux/UxToolPage$6;->this$0:Lcom/termux/app/ux/UxToolPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 284
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage$6;->this$0:Lcom/termux/app/ux/UxToolPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxToolPage;->access$000(Lcom/termux/app/ux/UxToolPage;)V

    .line 285
    return-void
.end method
