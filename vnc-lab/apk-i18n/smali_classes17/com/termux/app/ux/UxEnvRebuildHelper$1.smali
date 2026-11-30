.class Lcom/termux/app/ux/UxEnvRebuildHelper$1;
.super Ljava/lang/Object;
.source "UxEnvRebuildHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxEnvRebuildHelper;->buildCard(Landroid/app/Activity;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$accent:I

.field final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 132
    iput-object p1, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$1;->val$act:Landroid/app/Activity;

    iput p2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$1;->val$accent:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 134
    iget-object v0, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$1;->val$act:Landroid/app/Activity;

    iget v4, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$1;->val$accent:I

    new-instance v5, Lcom/termux/app/ux/UxEnvRebuildHelper$1$1;

    invoke-direct {v5, p0}, Lcom/termux/app/ux/UxEnvRebuildHelper$1$1;-><init>(Lcom/termux/app/ux/UxEnvRebuildHelper$1;)V

    const-string v1, "\u91cd\u88c5\u57fa\u7840\u73af\u5883"

    const-string v2, "\u5c06\u6e05\u7a7a $PREFIX\uff0c\u5e76\u5728\u4e0b\u6b21\u542f\u52a8\u65f6\u91cd\u65b0\u89e3\u538b bootstrap\u3002\n\n\u5df2\u5b89\u88c5\u7684\u8f6f\u4ef6\u5305\u4f1a\u4e22\u5931\uff1b\u5bb6\u76ee\u5f55\u4e0e SSH \u914d\u7f6e\u4fdd\u7559\u3002\u91cd\u542f\u540e\u81ea\u52a8\u5b89\u88c5\uff0c\u4e0d\u53ef\u64a4\u9500\u3002"

    const-string v3, "\u91cd\u88c5"

    invoke-static/range {v0 .. v5}, Lcom/termux/app/ux/UxEnvRebuildHelper;->access$100(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 142
    return-void
.end method
