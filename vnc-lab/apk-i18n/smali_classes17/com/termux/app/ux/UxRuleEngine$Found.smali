.class final Lcom/termux/app/ux/UxRuleEngine$Found;
.super Ljava/lang/Object;
.source "UxRuleEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxRuleEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Found"
.end annotation


# instance fields
.field final node:Landroid/view/accessibility/AccessibilityNodeInfo;

.field final rule:Lcom/termux/app/ux/UxRuleStore$Rule;


# direct methods
.method constructor <init>(Landroid/view/accessibility/AccessibilityNodeInfo;Lcom/termux/app/ux/UxRuleStore$Rule;)V
    .locals 0

    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 181
    iput-object p1, p0, Lcom/termux/app/ux/UxRuleEngine$Found;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 182
    iput-object p2, p0, Lcom/termux/app/ux/UxRuleEngine$Found;->rule:Lcom/termux/app/ux/UxRuleStore$Rule;

    .line 183
    return-void
.end method
