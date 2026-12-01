.class Lcom/termux/app/ux/UxSmartFlow$Snap;
.super Ljava/lang/Object;
.source "UxSmartFlow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxSmartFlow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Snap"
.end annotation


# instance fields
.field b:I

.field cls:Ljava/lang/String;

.field desc:Ljava/lang/String;

.field l:I

.field pkg:Ljava/lang/String;

.field r:I

.field t:I

.field text:Ljava/lang/String;

.field viewId:Ljava/lang/String;

.field win:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$Snap;->pkg:Ljava/lang/String;

    .line 113
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$Snap;->win:Ljava/lang/String;

    .line 114
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$Snap;->viewId:Ljava/lang/String;

    .line 115
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$Snap;->text:Ljava/lang/String;

    .line 116
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$Snap;->desc:Ljava/lang/String;

    .line 117
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$Snap;->cls:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/termux/app/ux/UxSmartFlow$1;)V
    .locals 0

    .line 107
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow$Snap;-><init>()V

    return-void
.end method
