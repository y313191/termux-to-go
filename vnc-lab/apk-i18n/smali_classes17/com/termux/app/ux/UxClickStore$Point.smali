.class public Lcom/termux/app/ux/UxClickStore$Point;
.super Ljava/lang/Object;
.source "UxClickStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxClickStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Point"
.end annotation


# static fields
.field public static final TYPE_SWIPE:I = 0x1

.field public static final TYPE_TAP:I


# instance fields
.field public d:I

.field public dur:I

.field public ex:I

.field public ey:I

.field public multiTrail:[[I

.field public trail:[I

.field public type:I

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>(III)V
    .locals 1

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxClickStore$Point;->type:I

    .line 93
    const/16 v0, 0x12c

    iput v0, p0, Lcom/termux/app/ux/UxClickStore$Point;->dur:I

    .line 116
    iput p1, p0, Lcom/termux/app/ux/UxClickStore$Point;->x:I

    .line 117
    iput p2, p0, Lcom/termux/app/ux/UxClickStore$Point;->y:I

    .line 118
    iput p3, p0, Lcom/termux/app/ux/UxClickStore$Point;->d:I

    .line 119
    return-void
.end method

.method public constructor <init>(IIIIIII)V
    .locals 0

    .line 122
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxClickStore$Point;-><init>(III)V

    .line 123
    iput p4, p0, Lcom/termux/app/ux/UxClickStore$Point;->type:I

    .line 124
    iput p5, p0, Lcom/termux/app/ux/UxClickStore$Point;->ex:I

    .line 125
    iput p6, p0, Lcom/termux/app/ux/UxClickStore$Point;->ey:I

    .line 126
    iput p7, p0, Lcom/termux/app/ux/UxClickStore$Point;->dur:I

    .line 127
    return-void
.end method


# virtual methods
.method public hasMultiTrail()Z
    .locals 2

    .line 140
    iget-object v0, p0, Lcom/termux/app/ux/UxClickStore$Point;->multiTrail:[[I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxClickStore$Point;->multiTrail:[[I

    array-length v0, v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hasTrail()Z
    .locals 2

    .line 135
    iget-object v0, p0, Lcom/termux/app/ux/UxClickStore$Point;->trail:[I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxClickStore$Point;->trail:[I

    array-length v0, v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSwipe()Z
    .locals 2

    .line 130
    iget v0, p0, Lcom/termux/app/ux/UxClickStore$Point;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
