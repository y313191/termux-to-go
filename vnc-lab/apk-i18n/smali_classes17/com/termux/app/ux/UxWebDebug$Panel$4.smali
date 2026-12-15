.class Lcom/termux/app/ux/UxWebDebug$Panel$4;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->build()V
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

    .line 980
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$4;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 982
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$4;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->host:Lcom/termux/app/ux/UxWebDebug$Host;

    invoke-interface {p1}, Lcom/termux/app/ux/UxWebDebug$Host;->closePanel()V

    .line 983
    return-void
.end method
