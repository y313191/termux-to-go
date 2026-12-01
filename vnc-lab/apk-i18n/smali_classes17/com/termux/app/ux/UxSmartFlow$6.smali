.class Lcom/termux/app/ux/UxSmartFlow$6;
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

    .line 1078
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$6;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1081
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$6;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {p1}, Lcom/termux/app/ux/UxSmartFlow;->access$100(Lcom/termux/app/ux/UxSmartFlow;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1082
    return-void

    .line 1084
    :cond_0
    new-instance p1, Lcom/termux/app/ux/UxSmartStore$Step;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Lcom/termux/app/ux/UxSmartStore$Step;-><init>(I)V

    .line 1085
    const/16 v0, 0x7d0

    iput v0, p1, Lcom/termux/app/ux/UxSmartStore$Step;->delay:I

    .line 1086
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$6;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->access$1600(Lcom/termux/app/ux/UxSmartFlow;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/termux/app/ux/UxSmartStore$Step;->pkg:Ljava/lang/String;

    .line 1087
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$6;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->access$1700(Lcom/termux/app/ux/UxSmartFlow;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/termux/app/ux/UxSmartStore$Step;->win:Ljava/lang/String;

    .line 1088
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$6;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->access$1800(Lcom/termux/app/ux/UxSmartFlow;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1089
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$6;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxSmartFlow;->access$1402(Lcom/termux/app/ux/UxSmartFlow;J)J

    .line 1090
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$6;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {p1}, Lcom/termux/app/ux/UxSmartFlow;->access$1900(Lcom/termux/app/ux/UxSmartFlow;)V

    .line 1091
    return-void
.end method
