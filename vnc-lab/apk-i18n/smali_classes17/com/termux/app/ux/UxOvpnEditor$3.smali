.class Lcom/termux/app/ux/UxOvpnEditor$3;
.super Ljava/lang/Object;
.source "UxOvpnEditor.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxOvpnEditor;->group(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/String;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxOvpnEditor;

.field final synthetic val$arrow:Landroid/widget/TextView;

.field final synthetic val$content:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxOvpnEditor;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 199
    iput-object p1, p0, Lcom/termux/app/ux/UxOvpnEditor$3;->this$0:Lcom/termux/app/ux/UxOvpnEditor;

    iput-object p2, p0, Lcom/termux/app/ux/UxOvpnEditor$3;->val$content:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/termux/app/ux/UxOvpnEditor$3;->val$arrow:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 202
    iget-object p1, p0, Lcom/termux/app/ux/UxOvpnEditor$3;->val$content:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    .line 203
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor$3;->val$content:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v0, 0x8

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 204
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor$3;->val$arrow:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    const-string p1, "\u6536\u8d77"

    goto :goto_2

    :cond_2
    const-string p1, "\u5c55\u5f00"

    :goto_2
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 205
    return-void
.end method
