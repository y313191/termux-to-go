.class Lcom/termux/app/ux/UxSshView$1;
.super Ljava/lang/Object;
.source "UxSshView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSshView;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSshView;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSshView;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/termux/app/ux/UxSshView$1;->this$0:Lcom/termux/app/ux/UxSshView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 171
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView$1;->this$0:Lcom/termux/app/ux/UxSshView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxSshView;->access$000(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V

    .line 172
    return-void
.end method
