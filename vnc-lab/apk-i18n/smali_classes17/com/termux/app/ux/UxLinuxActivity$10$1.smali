.class Lcom/termux/app/ux/UxLinuxActivity$10$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

.field final synthetic val$finalSize:Ljava/lang/String;

.field final synthetic val$free:J

.field final synthetic val$has:Z

.field final synthetic val$mapped:Ljava/lang/String;

.field final synthetic val$proot:Z

.field final synthetic val$raw:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity$10;Ljava/lang/String;Ljava/lang/String;ZJZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 578
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    iput-object p2, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->val$raw:Ljava/lang/String;

    iput-object p3, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->val$mapped:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->val$proot:Z

    iput-wide p5, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->val$free:J

    iput-boolean p7, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->val$has:Z

    iput-object p8, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->val$finalSize:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 581
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->val$raw:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$2902(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 582
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->val$mapped:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3002(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 583
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->val$proot:Z

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3102(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 584
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget-wide v1, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->val$free:J

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$3202(Lcom/termux/app/ux/UxLinuxActivity;J)J

    .line 585
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->val$has:Z

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3302(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 586
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->val$finalSize:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3402(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 587
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$1400(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 588
    return-void
.end method
