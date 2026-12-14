.class Lcom/termux/app/ux/UxUpdateCard$2;
.super Ljava/lang/Object;
.source "UxUpdateCard.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxUpdateCard;->confirmDownload()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxUpdateCard;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxUpdateCard;)V
    .locals 0

    .line 359
    iput-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$2;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 362
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$2;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$200(Lcom/termux/app/ux/UxUpdateCard;)V

    .line 363
    return-void
.end method
