.class public Lcom/termux/app/ux/UxVncPage;
.super Lcom/termux/app/ux/UxBasePage;
.source "UxVncPage.java"


# instance fields
.field private mConnecting:Z

.field private mFullscreen:Z

.field private mFullscreenButton:Landroid/widget/Button;

.field private mHost:Landroid/widget/EditText;

.field private mDisconnectButton:Landroid/widget/Button;

.field private mKeyboardButton:Landroid/widget/Button;

.field private mMenuButton:Landroid/widget/Button;

.field private mMenuOpen:Z

.field private mMouseButton:Landroid/widget/Button;

.field private mMouseMode:Z

.field private mPageContainer:Landroid/view/ViewGroup;

.field private mPassword:Landroid/widget/EditText;

.field private mPort:Landroid/widget/EditText;

.field private mSavedContainer:Landroid/widget/LinearLayout;

.field private mSavedEmpty:Landroid/widget/TextView;

.field private final mServers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxVncStore$Server;",
            ">;"
        }
    .end annotation
.end field

.field private mStatus:Landroid/widget/TextView;

.field private mViewerOverlay:Landroid/widget/FrameLayout;

.field private mVncSurface:Lcom/termux/app/ux/vnc/VncSurfaceView;


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 1
    .param p1, "activity"    # Lcom/termux/app/ux/UxShellActivity;

    .line 52
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mServers:Ljava/util/List;

    .line 53
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxVncPage;)Landroid/widget/TextView;
    .locals 1
    .param p0, "x0"    # Lcom/termux/app/ux/UxVncPage;

    .line 33
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mStatus:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxVncPage;)Lcom/termux/app/ux/vnc/VncSurfaceView;
    .locals 1
    .param p0, "x0"    # Lcom/termux/app/ux/UxVncPage;

    .line 33
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mVncSurface:Lcom/termux/app/ux/vnc/VncSurfaceView;

    return-object v0
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxVncPage;)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/ux/UxVncPage;

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxVncPage;->closeViewer()V

    return-void
.end method

.method private styleButton(Landroid/widget/Button;)V
    .locals 5
    .param p1, "btn"    # Landroid/widget/Button;

    if-eqz p1, :cond_done

    .line 0
    # 背景：半透明深色圆角磨砂
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/high16 v1, 0x41e00000    # 28.0f 圆角半径(dp)
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const v1, 0xb0000000
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v1, 0x33
    const/16 v2, 0x22
    invoke-static {v1, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I
    move-result v1
    const/4 v2, 0x1
    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 0
    const/4 v1, -0x1
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setTextColor(I)V
    const/high16 v1, 0x41600000    # 14.0f
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setTextSize(F)V
    const/4 v1, 0x1
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setAllCaps(Z)V
    const/high16 v1, 0x3f800000    # 1.0f
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setElevation(F)V

    :cond_done
    return-void
.end method

.method private styleButtonDanger(Landroid/widget/Button;)V
    .locals 4
    .param p1, "btn"    # Landroid/widget/Button;

    if-eqz p1, :cond_done

    .line 0
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/high16 v1, 0x41e00000    # 28.0f
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const v1, 0xb3000000
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 v1, 0x80
    const/16 v2, 0xe0
    const/16 v3, 0x60
    invoke-static {v1, v2, v3, v3}, Landroid/graphics/Color;->argb(IIII)I
    move-result v1
    const/4 v2, 0x1
    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 0
    const/16 v1, 0xff
    const/16 v2, 0xff
    const/16 v3, 0x6b
    invoke-static {v1, v2, v3, v3}, Landroid/graphics/Color;->argb(IIII)I
    move-result v1
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setTextColor(I)V
    const/high16 v1, 0x41600000    # 14.0f
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setTextSize(F)V
    const/4 v1, 0x1
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setAllCaps(Z)V
    const/high16 v1, 0x3f800000    # 1.0f
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setElevation(F)V

    :cond_done
    return-void
.end method

.method private buildOverlay()V
    .locals 9

    .line 122
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    .line 123
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    const/16 v1, 0x14

    const/16 v2, 0x10

    invoke-static {v2, v2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 124
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    new-instance v0, Lcom/termux/app/ux/vnc/VncSurfaceView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Lcom/termux/app/ux/vnc/VncSurfaceView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mVncSurface:Lcom/termux/app/ux/vnc/VncSurfaceView;

    .line 128
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mVncSurface:Lcom/termux/app/ux/vnc/VncSurfaceView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/vnc/VncSurfaceView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mVncSurface:Lcom/termux/app/ux/vnc/VncSurfaceView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 132
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mStatus:Landroid/widget/TextView;

    .line 133
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 134
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mStatus:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 135
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mStatus:Landroid/widget/TextView;

    const/16 v1, 0xc8

    const/4 v3, 0x0

    invoke-static {v1, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 136
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mStatus:Landroid/widget/TextView;

    const/16 v1, 0xc

    invoke-virtual {v0, v2, v1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 137
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 139
    .local v0, "statusParams":Landroid/widget/FrameLayout$LayoutParams;
    const/16 v2, 0x31

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 140
    const/16 v2, 0x18

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 141
    iget-object v4, p0, Lcom/termux/app/ux/UxVncPage;->mStatus:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    iget-object v4, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    iget-object v5, p0, Lcom/termux/app/ux/UxVncPage;->mStatus:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 144
    new-instance v4, Landroid/widget/Button;

    iget-object v5, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 145
    .local v4, "keyboard":Landroid/widget/Button;
    iput-object v4, p0, Lcom/termux/app/ux/UxVncPage;->mKeyboardButton:Landroid/widget/Button;

    const-string v5, "\u952e\u76d8"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 146
    invoke-virtual {v4, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVncPage;->styleButton(Landroid/widget/Button;)V

    const/16 v8, 0x14

    const/16 v6, 0xa

    invoke-virtual {v4, v8, v6, v8, v6}, Landroid/widget/Button;->setPadding(IIII)V

    .line 147
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 149
    .local v5, "kbParams":Landroid/widget/FrameLayout$LayoutParams;
    const v6, 0x800053

    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 150
    invoke-virtual {v5, v2, v2, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 151
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    new-instance v6, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda2;

    invoke-direct {v6, p0}, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda2;-><init>(Lcom/termux/app/ux/UxVncPage;)V

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    iget-object v6, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v6, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 155
    const/16 v6, 0x8

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setVisibility(I)V

    .line 156
    new-instance v5, Landroid/widget/Button;

    iget-object v6, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/termux/app/ux/UxVncPage;->mMouseButton:Landroid/widget/Button;

    iget-object v5, p0, Lcom/termux/app/ux/UxVncPage;->mMouseButton:Landroid/widget/Button;

    const-string v6, "\u9f20\u6807"

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v5, p0, Lcom/termux/app/ux/UxVncPage;->mMouseButton:Landroid/widget/Button;

    invoke-virtual {v5, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxVncPage;->styleButton(Landroid/widget/Button;)V

    const/16 v6, 0x14

    const/16 v8, 0xa

    invoke-virtual {v5, v6, v8, v6, v8}, Landroid/widget/Button;->setPadding(IIII)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x33

    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v5, v2, v2, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v6, p0, Lcom/termux/app/ux/UxVncPage;->mMouseButton:Landroid/widget/Button;

    invoke-virtual {v6, v5}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v5, p0, Lcom/termux/app/ux/UxVncPage;->mMouseButton:Landroid/widget/Button;

    new-instance v6, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda6;

    invoke-direct {v6, p0}, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda6;-><init>(Lcom/termux/app/ux/UxVncPage;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v5, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/termux/app/ux/UxVncPage;->mMouseButton:Landroid/widget/Button;

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    iget-object v5, p0, Lcom/termux/app/ux/UxVncPage;->mMouseButton:Landroid/widget/Button;

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setVisibility(I)V

    .line 157
    new-instance v6, Landroid/widget/Button;

    iget-object v7, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v6, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreenButton:Landroid/widget/Button;

    .line 158
    iget-object v6, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreenButton:Landroid/widget/Button;

    const-string v7, "\u5168\u5c4f"

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 159
    iget-object v6, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreenButton:Landroid/widget/Button;

    invoke-virtual {v6, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxVncPage;->styleButton(Landroid/widget/Button;)V

    const/16 v8, 0x14

    const/16 v7, 0xa

    invoke-virtual {v6, v8, v7, v8, v7}, Landroid/widget/Button;->setPadding(IIII)V

    .line 160
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 162
    .local v6, "fsParams":Landroid/widget/FrameLayout$LayoutParams;
    const/16 v7, 0x51

    iput v7, v6, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 163
    invoke-virtual {v6, v2, v2, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 164
    iget-object v7, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreenButton:Landroid/widget/Button;

    invoke-virtual {v7, v6}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    iget-object v7, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreenButton:Landroid/widget/Button;

    new-instance v8, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda3;

    invoke-direct {v8, p0}, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda3;-><init>(Lcom/termux/app/ux/UxVncPage;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 166
    iget-object v7, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    iget-object v8, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreenButton:Landroid/widget/Button;

    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    iget-object v7, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreenButton:Landroid/widget/Button;

    const/16 v8, 0x8

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setVisibility(I)V

    .line 168
    new-instance v7, Landroid/widget/Button;

    iget-object v8, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v7, v8}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 169
    .local v7, "disconnect":Landroid/widget/Button;
    iput-object v7, p0, Lcom/termux/app/ux/UxVncPage;->mDisconnectButton:Landroid/widget/Button;

    const-string v8, "\u65ad\u5f00\u8fde\u63a5"

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 170
    invoke-virtual {v7, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxVncPage;->styleButtonDanger(Landroid/widget/Button;)V

    const/16 v1, 0x14

    const/16 v2, 0xa

    invoke-virtual {v7, v1, v2, v1, v2}, Landroid/widget/Button;->setPadding(IIII)V

    .line 171
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 173
    .local v3, "btnParams":Landroid/widget/FrameLayout$LayoutParams;
    const v1, 0x800055

    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 174
    invoke-virtual {v3, v2, v2, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 175
    invoke-virtual {v7, v3}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    new-instance v1, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda4;-><init>(Lcom/termux/app/ux/UxVncPage;)V

    invoke-virtual {v7, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 177
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 177
    const/16 v1, 0x8

    invoke-virtual {v7, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 178
    new-instance v1, Landroid/widget/Button;

    iget-object v2, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mMenuButton:Landroid/widget/Button;

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mMenuButton:Landroid/widget/Button;

    const-string v2, "\u83dc\u5355"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mMenuButton:Landroid/widget/Button;

    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxVncPage;->styleButton(Landroid/widget/Button;)V

    const/16 v8, 0x14

    const/16 v2, 0xa

    invoke-virtual {v1, v8, v2, v8, v2}, Landroid/widget/Button;->setPadding(IIII)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x35

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v2, 0x18

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v2, p0, Lcom/termux/app/ux/UxVncPage;->mMenuButton:Landroid/widget/Button;

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mMenuButton:Landroid/widget/Button;

    new-instance v2, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda7;-><init>(Lcom/termux/app/ux/UxVncPage;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxVncPage;->mMenuButton:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 179
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mVncSurface:Lcom/termux/app/ux/vnc/VncSurfaceView;

    new-instance v2, Lcom/termux/app/ux/UxVncPage$1;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxVncPage$1;-><init>(Lcom/termux/app/ux/UxVncPage;)V

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/vnc/VncSurfaceView;->setListener(Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;)V

    .line 196
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mPageContainer:Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 197
    return-void
.end method

.method private closeViewer()V
    .locals 3

    .line 232
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxVncPage;->mConnecting:Z

    .line 233
    iget-boolean v1, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreen:Z

    if-eqz v1, :cond_0

    .line 234
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->setVncImmersive(Z)V

    .line 235
    iput-boolean v0, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreen:Z

    .line 236
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreenButton:Landroid/widget/Button;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreenButton:Landroid/widget/Button;

    const-string v2, "\u5168\u5c4f"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 238
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mVncSurface:Lcom/termux/app/ux/vnc/VncSurfaceView;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mVncSurface:Lcom/termux/app/ux/vnc/VncSurfaceView;

    invoke-virtual {v1}, Lcom/termux/app/ux/vnc/VncSurfaceView;->disconnect()V

    .line 239
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_2

    .line 240
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 241
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mPageContainer:Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 242
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    .line 243
    iput-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mVncSurface:Lcom/termux/app/ux/vnc/VncSurfaceView;

    .line 244
    iput-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mStatus:Landroid/widget/TextView;

    .line 246
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->root:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    iput-boolean v0, p0, Lcom/termux/app/ux/UxVncPage;->mMouseMode:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mMouseButton:Landroid/widget/Button;

    .line 247
    return-void
.end method

.method private connectFromForm()V
    .locals 6

    .line 87
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mHost:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 88
    .local v0, "host":Ljava/lang/String;
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mPort:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 89
    .local v1, "port":Ljava/lang/String;
    iget-object v2, p0, Lcom/termux/app/ux/UxVncPage;->mPassword:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 91
    .local v2, "password":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 92
    iget-object v3, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v4, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v5, Lcom/termux/R$string;->ux_vnc_invalid_host:I

    invoke-virtual {v4, v5}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 93
    return-void

    .line 95
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v1, "5901"

    .line 97
    :cond_1
    new-instance v3, Lcom/termux/app/ux/UxVncStore$Server;

    invoke-direct {v3}, Lcom/termux/app/ux/UxVncStore$Server;-><init>()V

    .line 98
    .local v3, "server":Lcom/termux/app/ux/UxVncStore$Server;
    iput-object v0, v3, Lcom/termux/app/ux/UxVncStore$Server;->host:Ljava/lang/String;

    .line 99
    iput-object v1, v3, Lcom/termux/app/ux/UxVncStore$Server;->port:Ljava/lang/String;

    .line 100
    iput-object v2, v3, Lcom/termux/app/ux/UxVncStore$Server;->password:Ljava/lang/String;

    .line 101
    iput-object v0, v3, Lcom/termux/app/ux/UxVncStore$Server;->name:Ljava/lang/String;

    .line 103
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxVncPage;->upsertServer(Lcom/termux/app/ux/UxVncStore$Server;)V

    .line 104
    invoke-direct {p0}, Lcom/termux/app/ux/UxVncPage;->renderServers()V

    .line 105
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxVncPage;->launchViewer(Lcom/termux/app/ux/UxVncStore$Server;)V

    .line 106
    return-void
.end method

.method private launchViewer(Lcom/termux/app/ux/UxVncStore$Server;)V
    .locals 5
    .param p1, "server"    # Lcom/termux/app/ux/UxVncStore$Server;

    .line 210
    :try_start_0
    iget-object v0, p1, Lcom/termux/app/ux/UxVncStore$Server;->port:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 213
    .local v0, "port":I
    goto :goto_0

    .line 211
    .end local v0    # "port":I
    :catch_0
    move-exception v0

    .line 212
    .local v0, "e":Ljava/lang/NumberFormatException;
    const/16 v1, 0x170d

    move v0, v1

    .line 217
    .local v0, "port":I
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 218
    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    .line 219
    .local v1, "imm":Landroid/view/inputmethod/InputMethodManager;
    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v3, p0, Lcom/termux/app/ux/UxVncPage;->root:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 221
    :cond_0
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/termux/app/ux/UxVncPage;->mConnecting:Z

    .line 222
    iget-object v3, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    if-nez v3, :cond_1

    invoke-direct {p0}, Lcom/termux/app/ux/UxVncPage;->buildOverlay()V

    .line 223
    :cond_1
    iget-object v3, p0, Lcom/termux/app/ux/UxVncPage;->root:Landroid/view/View;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 224
    iget-object v3, p0, Lcom/termux/app/ux/UxVncPage;->mViewerOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 225
    iget-object v3, p0, Lcom/termux/app/ux/UxVncPage;->mStatus:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 226
    iget-object v2, p0, Lcom/termux/app/ux/UxVncPage;->mStatus:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u6b63\u5728\u8fde\u63a5 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Lcom/termux/app/ux/UxVncStore$Server;->host:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u2026"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 228
    iget-object v2, p0, Lcom/termux/app/ux/UxVncPage;->mVncSurface:Lcom/termux/app/ux/vnc/VncSurfaceView;

    iget-object v3, p1, Lcom/termux/app/ux/UxVncStore$Server;->host:Ljava/lang/String;

    iget-object v4, p1, Lcom/termux/app/ux/UxVncStore$Server;->password:Ljava/lang/String;

    invoke-virtual {v2, v3, v0, v4}, Lcom/termux/app/ux/vnc/VncSurfaceView;->connect(Ljava/lang/String;ILjava/lang/String;)V

    .line 229
    return-void
.end method

.method private reloadServers()V
    .locals 2

    .line 82
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mServers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 83
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mServers:Ljava/util/List;

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxVncStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 84
    return-void
.end method

.method private renderServers()V
    .locals 9

    .line 273
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mSavedContainer:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 274
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mSavedContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 275
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mSavedEmpty:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mServers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 277
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 278
    .local v0, "inflater":Landroid/view/LayoutInflater;
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mServers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/termux/app/ux/UxVncStore$Server;

    .line 279
    .local v3, "server":Lcom/termux/app/ux/UxVncStore$Server;
    sget v4, Lcom/termux/R$layout;->ux_item_vnc:I

    iget-object v5, p0, Lcom/termux/app/ux/UxVncPage;->mSavedContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4, v5, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    .line 281
    .local v4, "item":Landroid/view/View;
    sget v5, Lcom/termux/R$id;->ux_item_vnc_name:I

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 282
    .local v5, "name":Landroid/widget/TextView;
    sget v6, Lcom/termux/R$id;->ux_item_vnc_address:I

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 284
    .local v6, "address":Landroid/widget/TextView;
    invoke-virtual {v3}, Lcom/termux/app/ux/UxVncStore$Server;->label()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 285
    invoke-virtual {v3}, Lcom/termux/app/ux/UxVncStore$Server;->address()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 287
    sget v7, Lcom/termux/R$id;->ux_item_vnc_connect:I

    invoke-virtual {v4, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    new-instance v8, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda0;

    invoke-direct {v8, p0, v3}, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda0;-><init>(Lcom/termux/app/ux/UxVncPage;Lcom/termux/app/ux/UxVncStore$Server;)V

    .line 288
    invoke-virtual {v7, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 290
    sget v7, Lcom/termux/R$id;->ux_item_vnc_delete:I

    invoke-virtual {v4, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    new-instance v8, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda1;

    invoke-direct {v8, p0, v3}, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda1;-><init>(Lcom/termux/app/ux/UxVncPage;Lcom/termux/app/ux/UxVncStore$Server;)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 297
    iget-object v7, p0, Lcom/termux/app/ux/UxVncPage;->mSavedContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 298
    .end local v3    # "server":Lcom/termux/app/ux/UxVncStore$Server;
    .end local v4    # "item":Landroid/view/View;
    .end local v5    # "name":Landroid/widget/TextView;
    .end local v6    # "address":Landroid/widget/TextView;
    goto :goto_1

    .line 299
    :cond_2
    return-void
.end method

.method private toggleMouseMode()V
    .locals 3

    iget-boolean v0, p0, Lcom/termux/app/ux/UxVncPage;->mMouseMode:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxVncPage;->mMouseMode:Z

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mVncSurface:Lcom/termux/app/ux/vnc/VncSurfaceView;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mVncSurface:Lcom/termux/app/ux/vnc/VncSurfaceView;

    iget-boolean v2, p0, Lcom/termux/app/ux/UxVncPage;->mMouseMode:Z

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/vnc/VncSurfaceView;->setMouseMode(Z)V

    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mMouseButton:Landroid/widget/Button;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mMouseButton:Landroid/widget/Button;

    iget-boolean v2, p0, Lcom/termux/app/ux/UxVncPage;->mMouseMode:Z

    if-eqz v2, :cond_2

    const-string v2, "\u89e6\u6478"

    goto :goto_0

    :cond_2
    const-string v2, "\u9f20\u6807"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    return-void
.end method

.method private toggleMenu()V
    .locals 3

    iget-boolean v0, p0, Lcom/termux/app/ux/UxVncPage;->mMenuOpen:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxVncPage;->mMenuOpen:Z

    iget-boolean v1, p0, Lcom/termux/app/ux/UxVncPage;->mMenuOpen:Z

    if-nez v1, :cond_open

    const/16 v2, 0x8

    goto :goto_0

    :cond_open
    const/4 v2, 0x0

    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mKeyboardButton:Landroid/widget/Button;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V

    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mMouseButton:Landroid/widget/Button;

    if-eqz v1, :cond_2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V

    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreenButton:Landroid/widget/Button;

    if-eqz v1, :cond_3

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V

    :cond_3
    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mDisconnectButton:Landroid/widget/Button;

    if-eqz v1, :cond_4

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V

    :cond_4
    return-void
.end method

.method private toggleFullscreen()V
    .locals 2

    .line 200
    iget-boolean v0, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreen:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreen:Z

    .line 201
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreen:Z

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->setVncImmersive(Z)V

    .line 202
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreenButton:Landroid/widget/Button;

    if-eqz v0, :cond_1

    .line 203
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreenButton:Landroid/widget/Button;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxVncPage;->mFullscreen:Z

    if-eqz v1, :cond_0

    const-string v1, "\u9000\u51fa\u5168\u5c4f"

    goto :goto_0

    :cond_0
    const-string v1, "\u5168\u5c4f"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 205
    :cond_1
    return-void
.end method

.method private upsertServer(Lcom/termux/app/ux/UxVncStore$Server;)V
    .locals 4
    .param p1, "server"    # Lcom/termux/app/ux/UxVncStore$Server;

    .line 109
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mServers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxVncStore$Server;

    .line 110
    .local v1, "existing":Lcom/termux/app/ux/UxVncStore$Server;
    iget-object v2, v1, Lcom/termux/app/ux/UxVncStore$Server;->host:Ljava/lang/String;

    iget-object v3, p1, Lcom/termux/app/ux/UxVncStore$Server;->host:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, v1, Lcom/termux/app/ux/UxVncStore$Server;->port:Ljava/lang/String;

    iget-object v3, p1, Lcom/termux/app/ux/UxVncStore$Server;->port:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 111
    iget-object v0, p1, Lcom/termux/app/ux/UxVncStore$Server;->password:Ljava/lang/String;

    iput-object v0, v1, Lcom/termux/app/ux/UxVncStore$Server;->password:Ljava/lang/String;

    .line 112
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxVncPage;->mServers:Ljava/util/List;

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxVncStore;->save(Landroid/content/Context;Ljava/util/List;)V

    .line 113
    return-void

    .line 115
    .end local v1    # "existing":Lcom/termux/app/ux/UxVncStore$Server;
    :cond_0
    goto :goto_0

    .line 116
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mServers:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 117
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mServers:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxVncStore;->save(Landroid/content/Context;Ljava/util/List;)V

    .line 118
    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 257
    iget-boolean v0, p0, Lcom/termux/app/ux/UxVncPage;->mConnecting:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mVncSurface:Lcom/termux/app/ux/vnc/VncSurfaceView;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 258
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mVncSurface:Lcom/termux/app/ux/vnc/VncSurfaceView;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/vnc/VncSurfaceView;->injectKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 260
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$buildOverlay$1$com-termux-app-ux-UxVncPage(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 153
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mVncSurface:Lcom/termux/app/ux/vnc/VncSurfaceView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mVncSurface:Lcom/termux/app/ux/vnc/VncSurfaceView;

    invoke-virtual {v0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->showKeyboard()V

    .line 154
    :cond_0
    return-void
.end method

.method synthetic lambda$buildOverlay$2$com-termux-app-ux-UxVncPage(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 165
    invoke-direct {p0}, Lcom/termux/app/ux/UxVncPage;->toggleFullscreen()V

    return-void
.end method

.method synthetic lambda$buildOverlay$3$com-termux-app-ux-UxVncPage(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 176
    invoke-direct {p0}, Lcom/termux/app/ux/UxVncPage;->closeViewer()V

    return-void
.end method

.method synthetic lambda$buildOverlay$4$com-termux-app-ux-UxVncPage(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    invoke-direct {p0}, Lcom/termux/app/ux/UxVncPage;->toggleMouseMode()V

    return-void
.end method

.method synthetic lambda$buildOverlay$5$com-termux-app-ux-UxVncPage(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    invoke-direct {p0}, Lcom/termux/app/ux/UxVncPage;->toggleMenu()V

    return-void
.end method

.method synthetic lambda$onCreate$0$com-termux-app-ux-UxVncPage(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxVncPage;->connectFromForm()V

    return-void
.end method

.method synthetic lambda$renderServers$4$com-termux-app-ux-UxVncPage(Lcom/termux/app/ux/UxVncStore$Server;Landroid/view/View;)V
    .locals 0
    .param p1, "server"    # Lcom/termux/app/ux/UxVncStore$Server;
    .param p2, "v"    # Landroid/view/View;

    .line 288
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxVncPage;->launchViewer(Lcom/termux/app/ux/UxVncStore$Server;)V

    return-void
.end method

.method synthetic lambda$renderServers$5$com-termux-app-ux-UxVncPage(Lcom/termux/app/ux/UxVncStore$Server;Landroid/view/View;)V
    .locals 6
    .param p1, "server"    # Lcom/termux/app/ux/UxVncStore$Server;
    .param p2, "v"    # Landroid/view/View;

    .line 291
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mServers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 292
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->mServers:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxVncStore;->save(Landroid/content/Context;Ljava/util/List;)V

    .line 293
    invoke-direct {p0}, Lcom/termux/app/ux/UxVncPage;->renderServers()V

    .line 294
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_vnc_deleted:I

    invoke-virtual {p1}, Lcom/termux/app/ux/UxVncStore$Server;->label()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    invoke-virtual {v1, v2, v4}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 295
    return-void
.end method

.method public onBackPressed()Z
    .locals 1

    .line 265
    iget-boolean v0, p0, Lcom/termux/app/ux/UxVncPage;->mConnecting:Z

    if-eqz v0, :cond_0

    .line 266
    invoke-direct {p0}, Lcom/termux/app/ux/UxVncPage;->closeViewer()V

    .line 267
    const/4 v0, 0x1

    return v0

    .line 269
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "parent"    # Landroid/view/ViewGroup;

    .line 57
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/termux/R$layout;->ux_page_vnc:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxVncPage;->root:Landroid/view/View;

    .line 58
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->root:Landroid/view/View;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    iput-object p2, p0, Lcom/termux/app/ux/UxVncPage;->mPageContainer:Landroid/view/ViewGroup;

    .line 62
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->root:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_vnc_host:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mHost:Landroid/widget/EditText;

    .line 63
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->root:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_vnc_port:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mPort:Landroid/widget/EditText;

    .line 64
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->root:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_vnc_password:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mPassword:Landroid/widget/EditText;

    .line 65
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->root:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_vnc_saved_container:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mSavedContainer:Landroid/widget/LinearLayout;

    .line 66
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->root:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_vnc_saved_empty:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mSavedEmpty:Landroid/widget/TextView;

    .line 68
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->mPort:Landroid/widget/EditText;

    const-string v1, "5901"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 70
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage;->root:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_vnc_connect:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxVncPage$$ExternalSyntheticLambda5;-><init>(Lcom/termux/app/ux/UxVncPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxVncPage;->reloadServers()V

    .line 73
    return-void
.end method

.method public onHide()V
    .locals 1

    .line 251
    iget-boolean v0, p0, Lcom/termux/app/ux/UxVncPage;->mConnecting:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/termux/app/ux/UxVncPage;->closeViewer()V

    .line 252
    :cond_0
    return-void
.end method

.method public onShow()V
    .locals 0

    .line 77
    invoke-direct {p0}, Lcom/termux/app/ux/UxVncPage;->reloadServers()V

    .line 78
    invoke-direct {p0}, Lcom/termux/app/ux/UxVncPage;->renderServers()V

    .line 79
    return-void
.end method
