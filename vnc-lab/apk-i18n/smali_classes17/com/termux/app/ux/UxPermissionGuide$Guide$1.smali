.class Lcom/termux/app/ux/UxPermissionGuide$Guide$1;
.super Ljava/lang/Object;
.source "UxPermissionGuide.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxPermissionGuide$Guide;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxPermissionGuide$Guide;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxPermissionGuide$Guide;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide$1;->this$0:Lcom/termux/app/ux/UxPermissionGuide$Guide;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 184
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide$1;->this$0:Lcom/termux/app/ux/UxPermissionGuide$Guide;

    invoke-static {v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->access$100(Lcom/termux/app/ux/UxPermissionGuide$Guide;)V

    .line 185
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide$1;->this$0:Lcom/termux/app/ux/UxPermissionGuide$Guide;

    invoke-static {v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->access$200(Lcom/termux/app/ux/UxPermissionGuide$Guide;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide$1;->this$0:Lcom/termux/app/ux/UxPermissionGuide$Guide;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 186
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide$1;->this$0:Lcom/termux/app/ux/UxPermissionGuide$Guide;

    invoke-static {v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->access$300(Lcom/termux/app/ux/UxPermissionGuide$Guide;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x2bc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 188
    :cond_0
    return-void
.end method
