.class Lcom/termux/app/ux/UxClickOverlay$14;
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

    .line 1344
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$14;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1347
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$14;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$14;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->access$2700(Lcom/termux/app/ux/UxClickOverlay;)Landroid/widget/EditText;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxClickOverlay;->access$2900(Lcom/termux/app/ux/UxClickOverlay;Landroid/view/View;)V

    .line 1348
    return-void
.end method
