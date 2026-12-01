.class Lcom/termux/app/ux/UxSmartFlow$Holder;
.super Ljava/lang/Object;
.source "UxSmartFlow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxSmartFlow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# instance fields
.field area:J

.field node:Landroid/view/accessibility/AccessibilityNodeInfo;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 791
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 793
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lcom/termux/app/ux/UxSmartFlow$Holder;->area:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/termux/app/ux/UxSmartFlow$1;)V
    .locals 0

    .line 791
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow$Holder;-><init>()V

    return-void
.end method
