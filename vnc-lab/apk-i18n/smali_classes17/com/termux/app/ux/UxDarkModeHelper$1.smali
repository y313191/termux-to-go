.class Lcom/termux/app/ux/UxDarkModeHelper$1;
.super Ljava/lang/Object;
.source "UxDarkModeHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxDarkModeHelper;->buildRow(Landroid/app/Activity;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$desc:Landroid/widget/TextView;

.field final synthetic val$pill:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 167
    iput-object p1, p0, Lcom/termux/app/ux/UxDarkModeHelper$1;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/termux/app/ux/UxDarkModeHelper$1;->val$pill:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/termux/app/ux/UxDarkModeHelper$1;->val$desc:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 169
    iget-object p1, p0, Lcom/termux/app/ux/UxDarkModeHelper$1;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/termux/app/ux/UxDarkModeHelper$1;->val$pill:Landroid/widget/TextView;

    new-instance v1, Lcom/termux/app/ux/UxDarkModeHelper$1$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxDarkModeHelper$1$1;-><init>(Lcom/termux/app/ux/UxDarkModeHelper$1;)V

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxDarkModeHelper;->access$400(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 176
    return-void
.end method
