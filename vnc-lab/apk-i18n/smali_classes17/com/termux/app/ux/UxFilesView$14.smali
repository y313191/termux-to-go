.class Lcom/termux/app/ux/UxFilesView$14;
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

    .line 984
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$14;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 986
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$14;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesView;->access$2602(Lcom/termux/app/ux/UxFilesView;Z)Z

    .line 987
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$14;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$2700(Lcom/termux/app/ux/UxFilesView;)V

    .line 988
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$14;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesView;->access$1100(Lcom/termux/app/ux/UxFilesView;Z)V

    .line 989
    return-void
.end method
