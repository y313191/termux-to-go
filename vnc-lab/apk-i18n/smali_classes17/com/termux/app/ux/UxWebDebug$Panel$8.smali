.class Lcom/termux/app/ux/UxWebDebug$Panel$8;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->minimizeToEdge()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

.field final synthetic val$c:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Panel;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1197
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$8;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iput-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$8;->val$c:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1199
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$8;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->minimized:Z

    if-nez v0, :cond_0

    .line 1200
    return-void

    .line 1202
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$8;->val$c:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1203
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$8;->val$c:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1204
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$8;->val$c:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 1205
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$8;->val$c:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    .line 1206
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$8;->val$c:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 1207
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$8;->val$c:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 1208
    return-void
.end method
