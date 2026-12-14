.class Lcom/termux/app/ux/UxFilesView$22;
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

.field final synthetic val$items:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;Ljava/util/List;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1251
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$22;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$22;->val$e:Lcom/termux/app/ux/UxFilesView$Entry;

    iput-object p3, p0, Lcom/termux/app/ux/UxFilesView$22;->val$items:Ljava/util/List;

    iput-boolean p4, p0, Lcom/termux/app/ux/UxFilesView$22;->val$isText:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1253
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$22;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$22;->val$e:Lcom/termux/app/ux/UxFilesView$Entry;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView$22;->val$items:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxFilesView$22;->val$isText:Z

    invoke-static {p1, v0, p2, v1}, Lcom/termux/app/ux/UxFilesView;->access$3800(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;Ljava/lang/String;Z)V

    .line 1254
    return-void
.end method
