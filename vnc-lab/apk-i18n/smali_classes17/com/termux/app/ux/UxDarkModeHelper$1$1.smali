.class Lcom/termux/app/ux/UxDarkModeHelper$1$1;
.super Ljava/lang/Object;
.source "UxDarkModeHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxDarkModeHelper$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxDarkModeHelper$1;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxDarkModeHelper$1;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/termux/app/ux/UxDarkModeHelper$1$1;->this$0:Lcom/termux/app/ux/UxDarkModeHelper$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/termux/app/ux/UxDarkModeHelper$1$1;->this$0:Lcom/termux/app/ux/UxDarkModeHelper$1;

    iget-object v0, v0, Lcom/termux/app/ux/UxDarkModeHelper$1;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/UxDarkModeHelper;->access$000(Landroid/app/Activity;)V

    .line 188
    return-void
.end method
