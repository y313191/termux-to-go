.class Lcom/termux/app/ux/UxToolPage$1;
.super Ljava/lang/Object;
.source "UxToolPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxToolPage;->buildList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxToolPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxToolPage;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/termux/app/ux/UxToolPage$1;->this$0:Lcom/termux/app/ux/UxToolPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 126
    iget-object p1, p0, Lcom/termux/app/ux/UxToolPage$1;->this$0:Lcom/termux/app/ux/UxToolPage;

    iget-object p1, p1, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V

    .line 127
    return-void
.end method
