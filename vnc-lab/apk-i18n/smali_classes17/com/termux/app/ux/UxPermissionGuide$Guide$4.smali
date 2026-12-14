.class Lcom/termux/app/ux/UxPermissionGuide$Guide$4;
.super Ljava/lang/Object;
.source "UxPermissionGuide.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxPermissionGuide$Guide;->addRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxPermissionGuide$Row;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxPermissionGuide$Guide;

.field final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxPermissionGuide$Guide;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 470
    iput-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide$4;->this$0:Lcom/termux/app/ux/UxPermissionGuide$Guide;

    iput p2, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide$4;->val$type:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 472
    iget-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide$4;->this$0:Lcom/termux/app/ux/UxPermissionGuide$Guide;

    iget v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide$4;->val$type:I

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->access$600(Lcom/termux/app/ux/UxPermissionGuide$Guide;I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 473
    iget-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide$4;->this$0:Lcom/termux/app/ux/UxPermissionGuide$Guide;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide$4;->this$0:Lcom/termux/app/ux/UxPermissionGuide$Guide;

    iget v2, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide$4;->val$type:I

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->access$700(Lcom/termux/app/ux/UxPermissionGuide$Guide;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5df2\u5f00\u542f"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->access$800(Lcom/termux/app/ux/UxPermissionGuide$Guide;Ljava/lang/String;)V

    .line 474
    return-void

    .line 476
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide$4;->this$0:Lcom/termux/app/ux/UxPermissionGuide$Guide;

    iget v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide$4;->val$type:I

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->access$900(Lcom/termux/app/ux/UxPermissionGuide$Guide;I)V

    .line 477
    return-void
.end method
