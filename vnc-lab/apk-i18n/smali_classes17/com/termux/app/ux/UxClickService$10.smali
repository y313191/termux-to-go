.class Lcom/termux/app/ux/UxClickService$10;
.super Ljava/lang/Object;
.source "UxClickService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxClickService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxClickService;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickService;)V
    .locals 0

    .line 1156
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 1159
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$1800(Lcom/termux/app/ux/UxClickService;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$1900(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$1900(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object v0

    iget-object v0, v0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 1164
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$300(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickOverlay;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$300(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickOverlay;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_2

    .line 1168
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$2000(Lcom/termux/app/ux/UxClickService;)I

    move-result v0

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->access$1900(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object v1

    iget-object v1, v1, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_3

    .line 1169
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxClickService;->access$2002(Lcom/termux/app/ux/UxClickService;I)I

    .line 1170
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$2108(Lcom/termux/app/ux/UxClickService;)I

    .line 1171
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$300(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickOverlay;

    move-result-object v0

    const-string v1, " \u8f6e"

    if-eqz v0, :cond_2

    .line 1172
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$300(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickOverlay;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8fd0\u884c\u4e2d \u00b7 \u7b2c "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v3}, Lcom/termux/app/ux/UxClickService;->access$2100(Lcom/termux/app/ux/UxClickService;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxClickOverlay;->setStatus(Ljava/lang/String;)V

    .line 1174
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$2200(Lcom/termux/app/ux/UxClickService;)I

    move-result v0

    if-lez v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$2100(Lcom/termux/app/ux/UxClickService;)I

    move-result v0

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v2}, Lcom/termux/app/ux/UxClickService;->access$2200(Lcom/termux/app/ux/UxClickService;)I

    move-result v2

    if-lt v0, v2, :cond_3

    .line 1175
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->stopPlay()V

    .line 1176
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u811a\u672c\u6267\u884c\u5b8c\u6210\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v3}, Lcom/termux/app/ux/UxClickService;->access$2100(Lcom/termux/app/ux/UxClickService;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxClickService;->access$700(Lcom/termux/app/ux/UxClickService;Ljava/lang/String;)V

    .line 1177
    return-void

    .line 1180
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$1900(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object v0

    iget-object v0, v0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->access$2000(Lcom/termux/app/ux/UxClickService;)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/UxClickStore$Point;

    .line 1181
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickStore$Point;->isSwipe()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1182
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    iget v3, v0, Lcom/termux/app/ux/UxClickStore$Point;->x:I

    iget v4, v0, Lcom/termux/app/ux/UxClickStore$Point;->y:I

    iget v5, v0, Lcom/termux/app/ux/UxClickStore$Point;->ex:I

    iget v6, v0, Lcom/termux/app/ux/UxClickStore$Point;->ey:I

    iget v7, v0, Lcom/termux/app/ux/UxClickStore$Point;->dur:I

    invoke-static/range {v2 .. v7}, Lcom/termux/app/ux/UxClickService;->access$2300(Lcom/termux/app/ux/UxClickService;IIIII)Z

    move-result v0

    goto :goto_0

    .line 1183
    :cond_4
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    iget v2, v0, Lcom/termux/app/ux/UxClickStore$Point;->x:I

    iget v0, v0, Lcom/termux/app/ux/UxClickStore$Point;->y:I

    invoke-static {v1, v2, v0}, Lcom/termux/app/ux/UxClickService;->access$100(Lcom/termux/app/ux/UxClickService;II)Z

    move-result v0

    .line 1184
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->access$2008(Lcom/termux/app/ux/UxClickService;)I

    .line 1185
    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$2400(Lcom/termux/app/ux/UxClickService;)I

    move-result v0

    goto :goto_1

    :cond_5
    const/16 v0, 0x190

    .line 1186
    :goto_1
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->access$800(Lcom/termux/app/ux/UxClickService;)Landroid/os/Handler;

    move-result-object v1

    int-to-long v2, v0

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1187
    return-void

    .line 1165
    :cond_6
    :goto_2
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 1166
    return-void

    .line 1160
    :cond_7
    :goto_3
    return-void
.end method
