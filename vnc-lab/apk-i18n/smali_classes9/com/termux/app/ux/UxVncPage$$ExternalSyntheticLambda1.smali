.class public final synthetic Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/ux/UxVncPage;

.field public final synthetic f$1:Lcom/termux/app/ux/UxVncStore$Server;


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/ux/UxVncPage;Lcom/termux/app/ux/UxVncStore$Server;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda1;->f$0:Lcom/termux/app/ux/UxVncPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda1;->f$1:Lcom/termux/app/ux/UxVncStore$Server;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda1;->f$0:Lcom/termux/app/ux/UxVncPage;

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda1;->f$1:Lcom/termux/app/ux/UxVncStore$Server;

    invoke-virtual {v0, v1, p1}, Lcom/termux/app/ux/UxVncPage;->lambda$renderServers$5$com-termux-app-ux-UxVncPage(Lcom/termux/app/ux/UxVncStore$Server;Landroid/view/View;)V

    return-void
.end method
