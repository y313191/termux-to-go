.class Lcom/termux/app/ux/UxClickService$1;
.super Ljava/lang/Object;
.source "UxClickService.java"

# interfaces
.implements Lcom/termux/app/ux/UxClickOverlay$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickService;->onServiceConnected()V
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

    .line 175
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigPicked(J)V
    .locals 2

    .line 217
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-wide p1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->selectedConfigId:J

    .line 218
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 219
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1, p1, p2}, Lcom/termux/app/ux/UxClickStore;->find(Landroid/content/Context;J)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxClickService;->access$202(Lcom/termux/app/ux/UxClickService;Lcom/termux/app/ux/UxClickStore$Script;)Lcom/termux/app/ux/UxClickStore$Script;

    .line 220
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$300(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickOverlay;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 221
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$300(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickOverlay;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p2}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxClickOverlay;->setScripts(Ljava/util/List;)V

    .line 223
    :cond_0
    return-void
.end method

.method public onIntervalChanged(J)V
    .locals 1

    .line 197
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-wide p1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    .line 198
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    iget-object p2, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p2}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 199
    return-void
.end method

.method public onLoopChanged(ZI)V
    .locals 2

    .line 205
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iget v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 206
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-boolean p1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->loopForever:Z

    .line 207
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object p1

    iput p2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->loopCount:I

    goto :goto_0

    .line 209
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-boolean p1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopForever:Z

    .line 210
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object p1

    iput p2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopCount:I

    .line 212
    :goto_0
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    iget-object p2, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p2}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 213
    return-void
.end method

.method public onMarkerMoved(II)V
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput p1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    .line 179
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object p1

    iput p2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    .line 180
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    iget-object p2, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p2}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 181
    return-void
.end method

.method public onMarkerTapped(II)V
    .locals 1

    .line 192
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0, p1, p2}, Lcom/termux/app/ux/UxClickService;->access$100(Lcom/termux/app/ux/UxClickService;II)Z

    .line 193
    return-void
.end method

.method public onMarkerVisibilityChanged(Z)V
    .locals 1

    .line 232
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-boolean p1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->showMarker:Z

    .line 233
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 234
    return-void
.end method

.method public onMenuMoved(II)V
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput p1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->menuX:I

    .line 186
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object p1

    iput p2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->menuY:I

    .line 187
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    iget-object p2, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p2}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 188
    return-void
.end method

.method public onModeChanged(I)V
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxClickService;->switchMode(I)V

    .line 241
    return-void
.end method

.method public onRecordRequested()V
    .locals 1

    .line 227
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->startRecording()V

    .line 228
    return-void
.end method

.method public onToggleRun()V
    .locals 1

    .line 245
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$1;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$400(Lcom/termux/app/ux/UxClickService;)V

    .line 246
    return-void
.end method
