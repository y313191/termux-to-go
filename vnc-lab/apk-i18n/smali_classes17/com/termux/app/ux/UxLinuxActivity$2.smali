.class Lcom/termux/app/ux/UxLinuxActivity$2;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxLinuxActivity;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$2;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 188
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$2;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxLinuxActivity;->onBackPressed()V

    .line 189
    return-void
.end method
