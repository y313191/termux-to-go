.class Lcom/termux/app/ux/UxSmartFlow$3;
.super Ljava/lang/Object;
.source "UxSmartFlow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSmartFlow;->retry(Lcom/termux/app/ux/UxSmartStore$Step;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSmartFlow;

.field final synthetic val$deadline:J

.field final synthetic val$s:Lcom/termux/app/ux/UxSmartStore$Step;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSmartFlow;Lcom/termux/app/ux/UxSmartStore$Step;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 729
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$3;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    iput-object p2, p0, Lcom/termux/app/ux/UxSmartFlow$3;->val$s:Lcom/termux/app/ux/UxSmartStore$Step;

    iput-wide p3, p0, Lcom/termux/app/ux/UxSmartFlow$3;->val$deadline:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 732
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$3;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow$3;->val$s:Lcom/termux/app/ux/UxSmartStore$Step;

    iget-wide v2, p0, Lcom/termux/app/ux/UxSmartFlow$3;->val$deadline:J

    invoke-static {v0, v1, v2, v3}, Lcom/termux/app/ux/UxSmartFlow;->access$1200(Lcom/termux/app/ux/UxSmartFlow;Lcom/termux/app/ux/UxSmartStore$Step;J)V

    .line 733
    return-void
.end method
