.class Lcom/termux/app/TermuxActivity$1;
.super Ljava/lang/Thread;
.source "TermuxActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/TermuxActivity;->requestStoragePermission(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/TermuxActivity;

.field final synthetic val$isPermissionCallback:Z


# direct methods
.method constructor <init>(Lcom/termux/app/TermuxActivity;Z)V
    .locals 0
    .param p1, "this$0"    # Lcom/termux/app/TermuxActivity;

    .line 914
    iput-object p1, p0, Lcom/termux/app/TermuxActivity$1;->this$0:Lcom/termux/app/TermuxActivity;

    iput-boolean p2, p0, Lcom/termux/app/TermuxActivity$1;->val$isPermissionCallback:Z

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 918
    iget-boolean v0, p0, Lcom/termux/app/TermuxActivity$1;->val$isPermissionCallback:Z

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    const/16 v0, 0x3e8

    .line 921
    .local v0, "requestCode":I
    :goto_0
    iget-object v1, p0, Lcom/termux/app/TermuxActivity$1;->this$0:Lcom/termux/app/TermuxActivity;

    iget-boolean v2, p0, Lcom/termux/app/TermuxActivity$1;->val$isPermissionCallback:Z

    xor-int/lit8 v2, v2, 0x1

    invoke-static {v1, v0, v2}, Lcom/termux/shared/android/PermissionUtils;->checkAndRequestLegacyOrManageExternalStoragePermission(Landroid/content/Context;IZ)Z

    move-result v1

    const-string v2, "TermuxActivity"

    if-eqz v1, :cond_2

    .line 923
    iget-boolean v1, p0, Lcom/termux/app/TermuxActivity$1;->val$isPermissionCallback:Z

    if-eqz v1, :cond_1

    .line 924
    iget-object v1, p0, Lcom/termux/app/TermuxActivity$1;->this$0:Lcom/termux/app/TermuxActivity;

    iget-object v3, p0, Lcom/termux/app/TermuxActivity$1;->this$0:Lcom/termux/app/TermuxActivity;

    sget v4, Lcom/termux/shared/R$string;->msg_storage_permission_granted_on_request:I

    .line 925
    invoke-virtual {v3, v4}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 924
    invoke-static {v1, v2, v3}, Lcom/termux/shared/logger/Logger;->logInfoAndShowToast(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 927
    :cond_1
    iget-object v1, p0, Lcom/termux/app/TermuxActivity$1;->this$0:Lcom/termux/app/TermuxActivity;

    invoke-static {v1}, Lcom/termux/app/TermuxInstaller;->setupStorageSymlinks(Landroid/content/Context;)V

    goto :goto_1

    .line 929
    :cond_2
    iget-boolean v1, p0, Lcom/termux/app/TermuxActivity$1;->val$isPermissionCallback:Z

    if-eqz v1, :cond_3

    .line 930
    iget-object v1, p0, Lcom/termux/app/TermuxActivity$1;->this$0:Lcom/termux/app/TermuxActivity;

    iget-object v3, p0, Lcom/termux/app/TermuxActivity$1;->this$0:Lcom/termux/app/TermuxActivity;

    sget v4, Lcom/termux/shared/R$string;->msg_storage_permission_not_granted_on_request:I

    .line 931
    invoke-virtual {v3, v4}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 930
    invoke-static {v1, v2, v3}, Lcom/termux/shared/logger/Logger;->logInfoAndShowToast(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 933
    :cond_3
    :goto_1
    return-void
.end method
