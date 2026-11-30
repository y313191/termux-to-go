.class Lcom/termux/app/ux/UxEnvRebuildHelper$4$1$1;
.super Ljava/lang/Object;
.source "UxEnvRebuildHelper.java"

# interfaces
.implements Lcom/termux/app/ux/UxEnvRebuildHelper$Task;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxEnvRebuildHelper$4$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxEnvRebuildHelper$4$1;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxEnvRebuildHelper$4$1;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$4$1$1;->this$1:Lcom/termux/app/ux/UxEnvRebuildHelper$4$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public work(Landroid/app/Activity;)Ljava/lang/String;
    .locals 0

    .line 197
    invoke-static {p1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->access$500(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
