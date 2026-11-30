.class Lcom/termux/app/ux/UxFilesView$18;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->confirmDelete(Lcom/termux/app/ux/UxFilesView$Entry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;

.field final synthetic val$e:Lcom/termux/app/ux/UxFilesView$Entry;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1241
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$18;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$18;->val$e:Lcom/termux/app/ux/UxFilesView$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1243
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$18;->val$e:Lcom/termux/app/ux/UxFilesView$Entry;

    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$3200(Ljava/io/File;)Z

    move-result p1

    .line 1244
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$18;->this$0:Lcom/termux/app/ux/UxFilesView;

    if-eqz p1, :cond_0

    const-string p1, "\u5df2\u5220\u9664"

    goto :goto_0

    :cond_0
    const-string p1, "\u5220\u9664\u5931\u8d25"

    :goto_0
    invoke-static {p2, p1}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    .line 1245
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$18;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$200(Lcom/termux/app/ux/UxFilesView;)V

    .line 1246
    return-void
.end method
