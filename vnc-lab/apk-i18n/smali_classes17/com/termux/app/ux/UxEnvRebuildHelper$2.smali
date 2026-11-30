.class Lcom/termux/app/ux/UxEnvRebuildHelper$2;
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

    .line 149
    iput-object p1, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$2;->val$act:Landroid/app/Activity;

    iput p2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$2;->val$accent:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 151
    iget-object v0, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$2;->val$act:Landroid/app/Activity;

    iget v4, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$2;->val$accent:I

    new-instance v5, Lcom/termux/app/ux/UxEnvRebuildHelper$2$1;

    invoke-direct {v5, p0}, Lcom/termux/app/ux/UxEnvRebuildHelper$2$1;-><init>(Lcom/termux/app/ux/UxEnvRebuildHelper$2;)V

    const-string v1, "\u6e05\u7406\u7ec8\u7aef\u914d\u7f6e"

    const-string v2, "\u5c06\u5220\u9664 ~/.bashrc\u3001~/.profile\u3001\u547d\u4ee4\u5386\u53f2\u7b49\uff0c\u5e76\u6062\u590d\u9ed8\u8ba4\u7ec8\u7aef\u914d\u7f6e\u3002\n\n\u6587\u4ef6\u4e0e\u5df2\u88c5\u8f6f\u4ef6\u4e0d\u53d7\u5f71\u54cd\u3002"

    const-string v3, "\u6e05\u7406"

    invoke-static/range {v0 .. v5}, Lcom/termux/app/ux/UxEnvRebuildHelper;->access$100(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 162
    return-void
.end method
