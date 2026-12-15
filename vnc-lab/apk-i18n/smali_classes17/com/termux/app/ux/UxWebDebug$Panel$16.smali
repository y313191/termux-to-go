.class Lcom/termux/app/ux/UxWebDebug$Panel$16;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->scrollConsoleToBottom()V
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

    .line 1480
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$16;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1482
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$16;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleScroll:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    .line 1483
    return-void
.end method
