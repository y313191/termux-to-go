.class public Lcom/termux/app/ux/UxRuleStore$Rule;
.super Ljava/lang/Object;
.source "UxRuleStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxRuleStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Rule"
.end annotation


# instance fields
.field public action:I

.field public cooldownMs:I

.field public durationMs:I

.field public enabled:Z

.field public exact:Z

.field public field:I

.field public id:I

.field public keyword:Ljava/lang/String;

.field public pkg:Ljava/lang/String;

.field public x1:I

.field public x2:I

.field public y1:I

.field public y2:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    const/4 v0, 0x1

    iput v0, p0, Lcom/termux/app/ux/UxRuleStore$Rule;->id:I

    .line 37
    iput-boolean v0, p0, Lcom/termux/app/ux/UxRuleStore$Rule;->enabled:Z

    .line 39
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxRuleStore$Rule;->pkg:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lcom/termux/app/ux/UxRuleStore$Rule;->keyword:Ljava/lang/String;

    .line 42
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxRuleStore$Rule;->field:I

    .line 43
    iput-boolean v0, p0, Lcom/termux/app/ux/UxRuleStore$Rule;->exact:Z

    .line 44
    iput v0, p0, Lcom/termux/app/ux/UxRuleStore$Rule;->action:I

    .line 46
    iput v0, p0, Lcom/termux/app/ux/UxRuleStore$Rule;->x1:I

    .line 47
    iput v0, p0, Lcom/termux/app/ux/UxRuleStore$Rule;->y1:I

    .line 49
    iput v0, p0, Lcom/termux/app/ux/UxRuleStore$Rule;->x2:I

    .line 50
    iput v0, p0, Lcom/termux/app/ux/UxRuleStore$Rule;->y2:I

    .line 52
    const/16 v0, 0x1f4

    iput v0, p0, Lcom/termux/app/ux/UxRuleStore$Rule;->durationMs:I

    .line 54
    const/16 v0, 0x5dc

    iput v0, p0, Lcom/termux/app/ux/UxRuleStore$Rule;->cooldownMs:I

    return-void
.end method
