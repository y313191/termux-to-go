.class Lcom/termux/app/ux/UxFilesView$20;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->updateState()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 1095
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$20;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1097
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$20;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesView;->access$3302(Lcom/termux/app/ux/UxFilesView;Z)Z

    .line 1098
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$20;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$3400(Lcom/termux/app/ux/UxFilesView;)V

    .line 1099
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$20;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesView;->access$1600(Lcom/termux/app/ux/UxFilesView;Z)V

    .line 1100
    return-void
.end method
