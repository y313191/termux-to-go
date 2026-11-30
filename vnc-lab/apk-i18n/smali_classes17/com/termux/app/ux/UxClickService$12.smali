.class Lcom/termux/app/ux/UxClickService$12;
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

    .line 1208
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService$12;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1211
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$12;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$2200(Lcom/termux/app/ux/UxClickService;)V

    .line 1212
    return-void
.end method
