.class Lcom/termux/app/ux/UxMorePage$4;
.super Ljava/lang/Object;
.source "UxMorePage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxMorePage;->onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxMorePage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxMorePage;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/termux/app/ux/UxMorePage$4;->this$0:Lcom/termux/app/ux/UxMorePage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 103
    iget-object p1, p0, Lcom/termux/app/ux/UxMorePage$4;->this$0:Lcom/termux/app/ux/UxMorePage;

    iget-object p1, p1, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V

    .line 104
    return-void
.end method
