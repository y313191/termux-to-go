.class Lcom/termux/app/ux/UxEnvRebuildHelper$4;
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
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$danger:I


# direct methods
.method constructor <init>(Landroid/app/Activity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 189
    iput-object p1, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$4;->val$act:Landroid/app/Activity;

    iput p2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$4;->val$danger:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 191
    iget-object v0, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$4;->val$act:Landroid/app/Activity;

    iget v4, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$4;->val$danger:I

    new-instance v5, Lcom/termux/app/ux/UxEnvRebuildHelper$4$1;

    invoke-direct {v5, p0}, Lcom/termux/app/ux/UxEnvRebuildHelper$4$1;-><init>(Lcom/termux/app/ux/UxEnvRebuildHelper$4;)V

    const-string v1, "\u91cd\u7f6e\u5bb6\u76ee\u5f55"

    const-string v2, "\u5c06\u5220\u9664 ~ \u4e0b\u6240\u6709\u6587\u4ef6\uff0c\u4ec5\u4fdd\u7559 .ssh\u3001.uxssh\u3001.termux\u3002\u4e0d\u53ef\u64a4\u9500\u3002"

    const-string v3, "\u91cd\u7f6e\u5bb6\u76ee\u5f55"

    invoke-static/range {v0 .. v5}, Lcom/termux/app/ux/UxEnvRebuildHelper;->access$100(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 202
    return-void
.end method
