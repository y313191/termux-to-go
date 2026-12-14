.class Lcom/termux/app/ux/UxHostsEntry$6;
.super Ljava/lang/Object;
.source "UxHostsEntry.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxHostsEntry;->previewMerge(Landroid/app/Activity;Ljava/util/LinkedHashMap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$merged:Ljava/util/LinkedHashMap;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/util/LinkedHashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 357
    iput-object p1, p0, Lcom/termux/app/ux/UxHostsEntry$6;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/termux/app/ux/UxHostsEntry$6;->val$merged:Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 359
    iget-object p1, p0, Lcom/termux/app/ux/UxHostsEntry$6;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/termux/app/ux/UxHostsEntry$6;->val$merged:Ljava/util/LinkedHashMap;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxHostsEntry;->access$700(Landroid/app/Activity;Ljava/util/LinkedHashMap;)V

    .line 360
    return-void
.end method
