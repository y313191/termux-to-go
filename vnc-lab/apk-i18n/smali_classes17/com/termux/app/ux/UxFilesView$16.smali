.class Lcom/termux/app/ux/UxFilesView$16;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->EntryMenu(Lcom/termux/app/ux/UxFilesView$Entry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;

.field final synthetic val$e:Lcom/termux/app/ux/UxFilesView$Entry;

.field final synthetic val$isText:Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1137
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$16;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$16;->val$e:Lcom/termux/app/ux/UxFilesView$Entry;

    iput-boolean p3, p0, Lcom/termux/app/ux/UxFilesView$16;->val$isText:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1139
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$16;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$16;->val$e:Lcom/termux/app/ux/UxFilesView$Entry;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxFilesView$16;->val$isText:Z

    invoke-static {p1, v0, p2, v1}, Lcom/termux/app/ux/UxFilesView;->access$3100(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;IZ)V

    .line 1140
    return-void
.end method
