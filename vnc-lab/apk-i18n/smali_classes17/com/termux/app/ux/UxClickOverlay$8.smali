.class Lcom/termux/app/ux/UxClickOverlay$8;
.super Ljava/lang/Object;
.source "UxClickOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickOverlay;->buildPanel()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxClickOverlay;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 1196
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$8;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1202
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$8;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$8;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->access$2000(Lcom/termux/app/ux/UxClickOverlay;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxClickOverlay;->access$2002(Lcom/termux/app/ux/UxClickOverlay;Z)Z

    .line 1203
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$8;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$2100(Lcom/termux/app/ux/UxClickOverlay;)V

    .line 1204
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$8;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$2200(Lcom/termux/app/ux/UxClickOverlay;)Landroid/widget/EditText;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1205
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$8;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$2200(Lcom/termux/app/ux/UxClickOverlay;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$8;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->access$2300(Lcom/termux/app/ux/UxClickOverlay;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1207
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$8;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$2400(Lcom/termux/app/ux/UxClickOverlay;)V

    .line 1208
    return-void
.end method
