.class Lcom/termux/app/ux/YuanbaoAskPanel$1;
.super Ljava/lang/Object;
.source "YuanbaoAskPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/YuanbaoAskPanel;->show(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fq:Ljava/lang/String;

.field final synthetic val$fseq:I


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 98
    iput p1, p0, Lcom/termux/app/ux/YuanbaoAskPanel$1;->val$fseq:I

    iput-object p2, p0, Lcom/termux/app/ux/YuanbaoAskPanel$1;->val$fq:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 100
    iget v0, p0, Lcom/termux/app/ux/YuanbaoAskPanel$1;->val$fseq:I

    iget-object v1, p0, Lcom/termux/app/ux/YuanbaoAskPanel$1;->val$fq:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$000(ILjava/lang/String;)V

    .line 101
    return-void
.end method
