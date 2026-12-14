.class Lcom/termux/app/ux/UxHostsEntry$2;
.super Ljava/lang/Object;
.source "UxHostsEntry.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxHostsEntry;->show(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$entries:Ljava/util/LinkedHashMap;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/util/LinkedHashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 155
    iput-object p1, p0, Lcom/termux/app/ux/UxHostsEntry$2;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/termux/app/ux/UxHostsEntry$2;->val$entries:Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 157
    iget-object p1, p0, Lcom/termux/app/ux/UxHostsEntry$2;->val$act:Landroid/app/Activity;

    const/4 p2, 0x0

    iget-object v0, p0, Lcom/termux/app/ux/UxHostsEntry$2;->val$entries:Ljava/util/LinkedHashMap;

    invoke-static {p1, p2, v0}, Lcom/termux/app/ux/UxHostsEntry;->access$000(Landroid/app/Activity;Ljava/lang/String;Ljava/util/LinkedHashMap;)V

    .line 158
    return-void
.end method
