.class public Lcom/termux/app/ux/UxClickStore$Settings;
.super Ljava/lang/Object;
.source "UxClickStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxClickStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Settings"
.end annotation


# instance fields
.field public intervalMs:J

.field public loopCount:I

.field public loopForever:Z

.field public markerX:I

.field public markerY:I

.field public menuX:I

.field public menuY:I

.field public mode:I

.field public selectedConfigId:J

.field public showMarker:Z

.field public singleLoopCount:I

.field public singleLoopForever:Z

.field public unitIsMs:Z


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    const-wide/16 v0, 0x3e8

    iput-wide v0, p0, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    .line 37
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickStore$Settings;->unitIsMs:Z

    .line 47
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopForever:Z

    .line 49
    const/16 v2, 0xa

    iput v2, p0, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopCount:I

    .line 51
    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickStore$Settings;->loopForever:Z

    .line 53
    iput v2, p0, Lcom/termux/app/ux/UxClickStore$Settings;->loopCount:I

    .line 55
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/termux/app/ux/UxClickStore$Settings;->selectedConfigId:J

    .line 57
    const/4 v2, -0x1

    iput v2, p0, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    .line 58
    iput v2, p0, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    .line 64
    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickStore$Settings;->showMarker:Z

    .line 70
    iput v0, p0, Lcom/termux/app/ux/UxClickStore$Settings;->menuX:I

    .line 71
    iput v2, p0, Lcom/termux/app/ux/UxClickStore$Settings;->menuY:I

    .line 76
    iput v0, p0, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    return-void
.end method
