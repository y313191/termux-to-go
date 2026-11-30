.class Lcom/termux/app/ux/UxClickService$13;
.super Ljava/lang/Object;
.source "UxClickService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickService;->buildRuleBar()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxClickService;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickService;)V
    .locals 0

    .line 1214
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService$13;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1217
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$13;->this$0:Lcom/termux/app/ux/UxClickService;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxClickService;->access$2300(Lcom/termux/app/ux/UxClickService;Z)V

    .line 1218
    return-void
.end method
