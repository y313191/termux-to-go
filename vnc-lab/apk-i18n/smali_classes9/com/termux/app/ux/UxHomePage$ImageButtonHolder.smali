.class final Lcom/termux/app/ux/UxHomePage$ImageButtonHolder;
.super Ljava/lang/Object;
.source "UxHomePage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxHomePage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ImageButtonHolder"
.end annotation


# instance fields
.field final button:Landroid/widget/ImageButton;


# direct methods
.method constructor <init>(Landroid/widget/ImageButton;)V
    .locals 0
    .param p1, "button"    # Landroid/widget/ImageButton;

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    iput-object p1, p0, Lcom/termux/app/ux/UxHomePage$ImageButtonHolder;->button:Landroid/widget/ImageButton;

    .line 114
    return-void
.end method
