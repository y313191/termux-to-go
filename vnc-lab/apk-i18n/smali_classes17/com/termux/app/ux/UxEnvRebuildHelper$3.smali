.class Lcom/termux/app/ux/UxEnvRebuildHelper$3;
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

    .line 169
    iput-object p1, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$3;->val$act:Landroid/app/Activity;

    iput p2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$3;->val$accent:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 171
    iget-object v0, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$3;->val$act:Landroid/app/Activity;

    iget v4, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$3;->val$accent:I

    new-instance v5, Lcom/termux/app/ux/UxEnvRebuildHelper$3$1;

    invoke-direct {v5, p0}, Lcom/termux/app/ux/UxEnvRebuildHelper$3$1;-><init>(Lcom/termux/app/ux/UxEnvRebuildHelper$3;)V

    const-string v1, "\u4fee\u590d\u8f6f\u4ef6\u5305\u73af\u5883"

    const-string v2, "\u5c06\u6e05\u7406 apt \u7f13\u5b58\u3001\u7d22\u5f15\u4e0e dpkg/apt \u9501\u6587\u4ef6\uff0c\u5b8c\u6210\u540e\u5728\u7ec8\u7aef\u6267\u884c pkg update\u3002"

    const-string v3, "\u4fee\u590d"

    invoke-static/range {v0 .. v5}, Lcom/termux/app/ux/UxEnvRebuildHelper;->access$100(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 182
    return-void
.end method
