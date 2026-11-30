.class Lcom/termux/app/ux/UxPermissionGuide$1;
.super Ljava/lang/Object;
.source "UxPermissionGuide.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxPermissionGuide;->maybeShow(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 76
    iput-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$1;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/UxPermissionGuide;->access$000(Landroid/app/Activity;)V

    .line 79
    return-void
.end method
