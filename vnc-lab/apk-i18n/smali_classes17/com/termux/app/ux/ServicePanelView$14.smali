.class Lcom/termux/app/ux/ServicePanelView$14;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView;->openTunnelConfig()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/ServicePanelView;

.field final synthetic val$chips:[Landroid/widget/TextView;

.field final synthetic val$eHost:Landroid/widget/EditText;

.field final synthetic val$ePort:Landroid/widget/EditText;

.field final synthetic val$eToken:Landroid/widget/EditText;

.field final synthetic val$eUser:Landroid/widget/EditText;

.field final synthetic val$idx:I

.field final synthetic val$preset:[I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView;[II[Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 924
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$14;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iput-object p2, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$preset:[I

    iput p3, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$idx:I

    iput-object p4, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$chips:[Landroid/widget/TextView;

    iput-object p5, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$eHost:Landroid/widget/EditText;

    iput-object p6, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$ePort:Landroid/widget/EditText;

    iput-object p7, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$eToken:Landroid/widget/EditText;

    iput-object p8, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$eUser:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 926
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$preset:[I

    iget v0, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$idx:I

    const/4 v1, 0x0

    aput v0, p1, v1

    .line 927
    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x3

    if-ge p1, v0, :cond_1

    .line 928
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$14;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$chips:[Landroid/widget/TextView;

    aget-object v2, v2, p1

    iget-object v3, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$preset:[I

    aget v3, v3, v1

    if-ne v3, p1, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    invoke-static {v0, v2, v3}, Lcom/termux/app/ux/ServicePanelView;->access$2000(Lcom/termux/app/ux/ServicePanelView;Landroid/widget/TextView;Z)V

    .line 927
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 930
    :cond_1
    iget p1, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$idx:I

    if-eqz p1, :cond_2

    .line 931
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$eHost:Landroid/widget/EditText;

    sget-object v0, Lcom/termux/app/ux/FrpClient;->PRESET_HOST:[Ljava/lang/String;

    iget v1, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$idx:I

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 932
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$ePort:Landroid/widget/EditText;

    const-string v0, "7000"

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 933
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$eToken:Landroid/widget/EditText;

    sget-object v0, Lcom/termux/app/ux/FrpClient;->PRESET_TOKEN:[Ljava/lang/String;

    iget v1, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$idx:I

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 934
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$14;->val$eUser:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 936
    :cond_2
    return-void
.end method
