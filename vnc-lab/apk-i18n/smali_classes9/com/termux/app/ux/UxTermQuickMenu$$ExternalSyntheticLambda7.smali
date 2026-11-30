.class public final synthetic Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/ux/UxTermQuickMenu;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/termux/app/ux/UxQuickCommands$Command;


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/ux/UxTermQuickMenu;ILcom/termux/app/ux/UxQuickCommands$Command;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda7;->f$0:Lcom/termux/app/ux/UxTermQuickMenu;

    iput p2, p0, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda7;->f$1:I

    iput-object p3, p0, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda7;->f$2:Lcom/termux/app/ux/UxQuickCommands$Command;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda7;->f$0:Lcom/termux/app/ux/UxTermQuickMenu;

    iget v1, p0, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda7;->f$1:I

    iget-object v2, p0, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda7;->f$2:Lcom/termux/app/ux/UxQuickCommands$Command;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/termux/app/ux/UxTermQuickMenu;->lambda$showItemActions$5$com-termux-app-ux-UxTermQuickMenu(ILcom/termux/app/ux/UxQuickCommands$Command;Landroid/content/DialogInterface;I)V

    return-void
.end method
