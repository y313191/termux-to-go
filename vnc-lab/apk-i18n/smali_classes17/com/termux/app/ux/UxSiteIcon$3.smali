.class Lcom/termux/app/ux/UxSiteIcon$3;
.super Ljava/lang/Object;
.source "UxSiteIcon.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSiteIcon;->post(Lcom/termux/app/ux/UxSiteIcon$Callback;Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$b:Landroid/graphics/Bitmap;

.field final synthetic val$cb:Lcom/termux/app/ux/UxSiteIcon$Callback;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSiteIcon$Callback;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 151
    iput-object p1, p0, Lcom/termux/app/ux/UxSiteIcon$3;->val$cb:Lcom/termux/app/ux/UxSiteIcon$Callback;

    iput-object p2, p0, Lcom/termux/app/ux/UxSiteIcon$3;->val$b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 154
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSiteIcon$3;->val$cb:Lcom/termux/app/ux/UxSiteIcon$Callback;

    iget-object v1, p0, Lcom/termux/app/ux/UxSiteIcon$3;->val$b:Landroid/graphics/Bitmap;

    invoke-interface {v0, v1}, Lcom/termux/app/ux/UxSiteIcon$Callback;->onIcon(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 156
    goto :goto_0

    .line 155
    :catchall_0
    move-exception v0

    .line 157
    :goto_0
    return-void
.end method
