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


# instance fields
.field public d:I

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>(III)V
    .locals 0

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    iput p1, p0, Lcom/termux/app/ux/UxClickStore$Point;->x:I

    .line 86
    iput p2, p0, Lcom/termux/app/ux/UxClickStore$Point;->y:I

    .line 87
    iput p3, p0, Lcom/termux/app/ux/UxClickStore$Point;->d:I

    .line 88
    return-void
.end method
