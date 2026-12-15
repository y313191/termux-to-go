.class Lcom/termux/app/ux/UxClickOverlay$6;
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

    .line 1147
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$6;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1150
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$6;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$1900(Lcom/termux/app/ux/UxClickOverlay;)I

    move-result p1

    if-eqz p1, :cond_0

    .line 1151
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$6;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$800(Lcom/termux/app/ux/UxClickOverlay;)Lcom/termux/app/ux/UxClickOverlay$Host;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/termux/app/ux/UxClickOverlay$Host;->onModeChanged(I)V

    .line 1153
    :cond_0
    return-void
.end method
