.class Lcom/termux/app/ux/UxAppPicker$2;
.super Ljava/lang/Object;
.source "UxAppPicker.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAppPicker;->row(Landroid/content/pm/ApplicationInfo;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAppPicker;

.field final synthetic val$name:Landroid/widget/TextView;

.field final synthetic val$on:[Z

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAppPicker;[ZLjava/lang/String;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 134
    iput-object p1, p0, Lcom/termux/app/ux/UxAppPicker$2;->this$0:Lcom/termux/app/ux/UxAppPicker;

    iput-object p2, p0, Lcom/termux/app/ux/UxAppPicker$2;->val$on:[Z

    iput-object p3, p0, Lcom/termux/app/ux/UxAppPicker$2;->val$pkg:Ljava/lang/String;

    iput-object p4, p0, Lcom/termux/app/ux/UxAppPicker$2;->val$name:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 137
    iget-object v0, p0, Lcom/termux/app/ux/UxAppPicker$2;->val$on:[Z

    iget-object v1, p0, Lcom/termux/app/ux/UxAppPicker$2;->val$on:[Z

    const/4 v2, 0x0

    aget-boolean v1, v1, v2

    xor-int/lit8 v1, v1, 0x1

    aput-boolean v1, v0, v2

    .line 138
    iget-object v0, p0, Lcom/termux/app/ux/UxAppPicker$2;->val$on:[Z

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_0

    .line 139
    iget-object v0, p0, Lcom/termux/app/ux/UxAppPicker$2;->this$0:Lcom/termux/app/ux/UxAppPicker;

    invoke-static {v0}, Lcom/termux/app/ux/UxAppPicker;->access$100(Lcom/termux/app/ux/UxAppPicker;)Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxAppPicker$2;->val$pkg:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 141
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxAppPicker$2;->this$0:Lcom/termux/app/ux/UxAppPicker;

    invoke-static {v0}, Lcom/termux/app/ux/UxAppPicker;->access$100(Lcom/termux/app/ux/UxAppPicker;)Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxAppPicker$2;->val$pkg:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 143
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxAppPicker$2;->this$0:Lcom/termux/app/ux/UxAppPicker;

    check-cast p1, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxAppPicker$2;->val$name:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxAppPicker$2;->val$on:[Z

    aget-boolean v2, v3, v2

    invoke-static {v0, p1, v1, v2}, Lcom/termux/app/ux/UxAppPicker;->access$400(Lcom/termux/app/ux/UxAppPicker;Landroid/widget/LinearLayout;Landroid/widget/TextView;Z)V

    .line 144
    iget-object p1, p0, Lcom/termux/app/ux/UxAppPicker$2;->this$0:Lcom/termux/app/ux/UxAppPicker;

    invoke-static {p1}, Lcom/termux/app/ux/UxAppPicker;->access$500(Lcom/termux/app/ux/UxAppPicker;)V

    .line 145
    return-void
.end method
