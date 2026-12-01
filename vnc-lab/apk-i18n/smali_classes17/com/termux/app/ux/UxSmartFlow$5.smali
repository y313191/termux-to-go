.class Lcom/termux/app/ux/UxSmartFlow$5;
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

    .line 1060
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$5;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1063
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$5;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {p1}, Lcom/termux/app/ux/UxSmartFlow;->access$100(Lcom/termux/app/ux/UxSmartFlow;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1064
    return-void

    .line 1068
    :cond_0
    new-instance p1, Lcom/termux/app/ux/UxSmartStore$Step;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Lcom/termux/app/ux/UxSmartStore$Step;-><init>(I)V

    .line 1069
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartFlow$5;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v2}, Lcom/termux/app/ux/UxSmartFlow;->access$1400(Lcom/termux/app/ux/UxSmartFlow;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-int v1, v0

    invoke-static {v1}, Lcom/termux/app/ux/UxSmartFlow;->access$1500(I)I

    move-result v0

    iput v0, p1, Lcom/termux/app/ux/UxSmartStore$Step;->delay:I

    .line 1070
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$5;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->access$1600(Lcom/termux/app/ux/UxSmartFlow;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/termux/app/ux/UxSmartStore$Step;->pkg:Ljava/lang/String;

    .line 1071
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$5;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->access$1700(Lcom/termux/app/ux/UxSmartFlow;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/termux/app/ux/UxSmartStore$Step;->win:Ljava/lang/String;

    .line 1072
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$5;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->access$1800(Lcom/termux/app/ux/UxSmartFlow;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1073
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$5;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxSmartFlow;->access$1402(Lcom/termux/app/ux/UxSmartFlow;J)J

    .line 1074
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$5;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {p1}, Lcom/termux/app/ux/UxSmartFlow;->access$1900(Lcom/termux/app/ux/UxSmartFlow;)V

    .line 1075
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$5;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    const-string v0, "\u5df2\u8bb0\u4e00\u6b65\u300c\u8fd4\u56de\u300d"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxSmartFlow;->access$900(Lcom/termux/app/ux/UxSmartFlow;Ljava/lang/String;)V

    .line 1076
    return-void
.end method
