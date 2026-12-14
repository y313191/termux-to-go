.class public final Lcom/termux/app/ux/UxTabNav;
.super Ljava/lang/Object;
.source "UxTabNav.java"


# static fields
.field private static final MORE_GROUP_PAGES:[I

.field public static final MORE_INDEX:I

.field public static final MORE_PAGE:I = 0x7

.field public static final TAB_COUNT:I

.field public static final TAB_TO_PAGE:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 21
    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/termux/app/ux/UxTabNav;->TAB_TO_PAGE:[I

    .line 27
    sget-object v0, Lcom/termux/app/ux/UxTabNav;->TAB_TO_PAGE:[I

    array-length v0, v0

    sput v0, Lcom/termux/app/ux/UxTabNav;->TAB_COUNT:I

    .line 30
    sget v0, Lcom/termux/app/ux/UxTabNav;->TAB_COUNT:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Lcom/termux/app/ux/UxTabNav;->MORE_INDEX:I

    .line 33
    const/4 v0, 0x4

    const/4 v1, 0x5

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxTabNav;->MORE_GROUP_PAGES:[I

    return-void

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x6
        0x7
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    return-void
.end method

.method public static onTabClick(Landroid/app/Activity;I)V
    .locals 0

    .line 63
    invoke-static {p1}, Lcom/termux/app/ux/UxTabNav;->tabToPage(I)I

    move-result p1

    .line 64
    if-ltz p1, :cond_0

    .line 65
    check-cast p0, Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V

    .line 67
    :cond_0
    return-void
.end method

.method public static pageToTab(I)I
    .locals 4

    .line 37
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v2, Lcom/termux/app/ux/UxTabNav;->TAB_TO_PAGE:[I

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 38
    sget-object v2, Lcom/termux/app/ux/UxTabNav;->TAB_TO_PAGE:[I

    aget v2, v2, v1

    if-ne v2, p0, :cond_0

    .line 39
    return v1

    .line 37
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 42
    :cond_1
    sget-object v1, Lcom/termux/app/ux/UxTabNav;->MORE_GROUP_PAGES:[I

    array-length v2, v1

    :goto_1
    if-ge v0, v2, :cond_3

    aget v3, v1, v0

    .line 43
    if-ne v3, p0, :cond_2

    .line 44
    sget p0, Lcom/termux/app/ux/UxTabNav;->MORE_INDEX:I

    return p0

    .line 42
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 47
    :cond_3
    const/4 p0, -0x1

    return p0
.end method

.method public static tabToPage(I)I
    .locals 1

    .line 52
    if-ltz p0, :cond_1

    sget-object v0, Lcom/termux/app/ux/UxTabNav;->TAB_TO_PAGE:[I

    array-length v0, v0

    if-lt p0, v0, :cond_0

    goto :goto_0

    .line 55
    :cond_0
    sget-object v0, Lcom/termux/app/ux/UxTabNav;->TAB_TO_PAGE:[I

    aget p0, v0, p0

    return p0

    .line 53
    :cond_1
    :goto_0
    const/4 p0, -0x1

    return p0
.end method
