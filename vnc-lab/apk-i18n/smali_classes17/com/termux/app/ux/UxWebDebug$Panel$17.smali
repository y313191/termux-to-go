.class Lcom/termux/app/ux/UxWebDebug$Panel$17;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->buildElementsTab()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxWebDebug$Panel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 1547
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$17;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1549
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$17;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->domNodes:Lorg/json/JSONArray;

    .line 1550
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$17;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-static {p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$2100(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    .line 1551
    return-void
.end method
