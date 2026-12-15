.class Lcom/termux/app/ux/UxOvpnEditor$4;
.super Ljava/lang/Object;
.source "UxOvpnEditor.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxOvpnEditor;->fillChips(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxOvpnEditor;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$labels:[Ljava/lang/String;

.field final synthetic val$row:Landroid/widget/LinearLayout;

.field final synthetic val$val:Ljava/lang/String;

.field final synthetic val$values:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxOvpnEditor;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 291
    iput-object p1, p0, Lcom/termux/app/ux/UxOvpnEditor$4;->this$0:Lcom/termux/app/ux/UxOvpnEditor;

    iput-object p2, p0, Lcom/termux/app/ux/UxOvpnEditor$4;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lcom/termux/app/ux/UxOvpnEditor$4;->val$val:Ljava/lang/String;

    iput-object p4, p0, Lcom/termux/app/ux/UxOvpnEditor$4;->val$row:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lcom/termux/app/ux/UxOvpnEditor$4;->val$values:[Ljava/lang/String;

    iput-object p6, p0, Lcom/termux/app/ux/UxOvpnEditor$4;->val$labels:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 294
    iget-object p1, p0, Lcom/termux/app/ux/UxOvpnEditor$4;->this$0:Lcom/termux/app/ux/UxOvpnEditor;

    invoke-static {p1}, Lcom/termux/app/ux/UxOvpnEditor;->access$200(Lcom/termux/app/ux/UxOvpnEditor;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor$4;->val$key:Ljava/lang/String;

    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor$4;->val$val:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    iget-object p1, p0, Lcom/termux/app/ux/UxOvpnEditor$4;->this$0:Lcom/termux/app/ux/UxOvpnEditor;

    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor$4;->val$row:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnEditor$4;->val$key:Ljava/lang/String;

    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnEditor$4;->val$values:[Ljava/lang/String;

    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnEditor$4;->val$labels:[Ljava/lang/String;

    invoke-static {p1, v0, v1, v2, v3}, Lcom/termux/app/ux/UxOvpnEditor;->access$300(Lcom/termux/app/ux/UxOvpnEditor;Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 296
    return-void
.end method
