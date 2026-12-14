.class Lcom/termux/app/ux/UxDarkModeHelper$2;
.super Ljava/lang/Object;
.source "UxDarkModeHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxDarkModeHelper;->showMenu(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$after:Ljava/lang/Runnable;

.field final synthetic val$pw:Landroid/widget/PopupWindow;

.field final synthetic val$which:I


# direct methods
.method constructor <init>(Landroid/app/Activity;ILandroid/widget/PopupWindow;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 257
    iput-object p1, p0, Lcom/termux/app/ux/UxDarkModeHelper$2;->val$act:Landroid/app/Activity;

    iput p2, p0, Lcom/termux/app/ux/UxDarkModeHelper$2;->val$which:I

    iput-object p3, p0, Lcom/termux/app/ux/UxDarkModeHelper$2;->val$pw:Landroid/widget/PopupWindow;

    iput-object p4, p0, Lcom/termux/app/ux/UxDarkModeHelper$2;->val$after:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 259
    iget-object p1, p0, Lcom/termux/app/ux/UxDarkModeHelper$2;->val$act:Landroid/app/Activity;

    iget v0, p0, Lcom/termux/app/ux/UxDarkModeHelper$2;->val$which:I

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxDarkModeHelper;->access$200(Landroid/content/Context;I)V

    .line 261
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxDarkModeHelper$2;->val$pw:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 263
    goto :goto_0

    .line 262
    :catchall_0
    move-exception p1

    .line 264
    :goto_0
    iget-object p1, p0, Lcom/termux/app/ux/UxDarkModeHelper$2;->val$after:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 265
    iget-object p1, p0, Lcom/termux/app/ux/UxDarkModeHelper$2;->val$after:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 267
    :cond_0
    return-void
.end method
