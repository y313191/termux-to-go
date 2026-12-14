.class Lcom/termux/app/ux/UxClickService$11;
.super Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;
.source "UxClickService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickService;->dispatch(Landroid/accessibilityservice/GestureDescription$Builder;IIILjava/lang/Runnable;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxClickService;

.field final synthetic val$after:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickService;Ljava/lang/Runnable;)V
    .locals 0

    .line 1553
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService$11;->this$0:Lcom/termux/app/ux/UxClickService;

    iput-object p2, p0, Lcom/termux/app/ux/UxClickService$11;->val$after:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled(Landroid/accessibilityservice/GestureDescription;)V
    .locals 1

    .line 1561
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$11;->this$0:Lcom/termux/app/ux/UxClickService;

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$11;->val$after:Ljava/lang/Runnable;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxClickService;->access$2700(Lcom/termux/app/ux/UxClickService;Ljava/lang/Runnable;)V

    .line 1562
    return-void
.end method

.method public onCompleted(Landroid/accessibilityservice/GestureDescription;)V
    .locals 1

    .line 1556
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$11;->this$0:Lcom/termux/app/ux/UxClickService;

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$11;->val$after:Ljava/lang/Runnable;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxClickService;->access$2700(Lcom/termux/app/ux/UxClickService;Ljava/lang/Runnable;)V

    .line 1557
    return-void
.end method
