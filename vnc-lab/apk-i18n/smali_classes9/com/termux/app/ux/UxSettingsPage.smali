.class public Lcom/termux/app/ux/UxSettingsPage;
.super Lcom/termux/app/ux/UxBasePage;
.source "UxSettingsPage.java"


# instance fields
.field private mDarkMode:Landroid/widget/Switch;

.field private mExtraKeys:Landroid/widget/Switch;

.field private mFontSize:Landroid/widget/SeekBar;

.field private mFontSizeValue:Landroid/widget/TextView;

.field private mKeepScreenOn:Landroid/widget/Switch;

.field private mPrefs:Lcom/termux/app/ux/UxPrefs;

.field private mSelectedTheme:I

.field private mThemeContainer:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 1
    .param p1, "activity"    # Lcom/termux/app/ux/UxShellActivity;

    .line 41
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 38
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mSelectedTheme:I

    .line 42
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxSettingsPage;)Landroid/widget/TextView;
    .locals 1
    .param p0, "x0"    # Lcom/termux/app/ux/UxSettingsPage;

    .line 27
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mFontSizeValue:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxSettingsPage;)Lcom/termux/app/ux/UxPrefs;
    .locals 1
    .param p0, "x0"    # Lcom/termux/app/ux/UxSettingsPage;

    .line 27
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    return-object v0
.end method

.method private bindValues()V
    .locals 7

    .line 101
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mDarkMode:Landroid/widget/Switch;

    iget-object v1, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxPrefs;->isFollowSystemDarkMode()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 102
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mExtraKeys:Landroid/widget/Switch;

    iget-object v1, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxPrefs;->isExtraKeysEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 103
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mKeepScreenOn:Landroid/widget/Switch;

    iget-object v1, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxPrefs;->isKeepScreenOn()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 110
    iget-object v1, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxPrefs;->getTerminalBackground()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxPrefs;->getTerminalForeground()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxSettingsPage;->findThemeIndex(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxSettingsPage;->mSelectedTheme:I

    .line 111
    invoke-direct {p0}, Lcom/termux/app/ux/UxSettingsPage;->renderThemes()V

    .line 112
    return-void
.end method

.method private buildSwatchBg(Ljava/lang/String;Z)Landroid/graphics/drawable/GradientDrawable;
    .locals 4
    .param p1, "color"    # Ljava/lang/String;
    .param p2, "selected"    # Z

    .line 168
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 169
    .local v0, "drawable":Landroid/graphics/drawable/GradientDrawable;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 170
    const/16 v1, 0xc

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSettingsPage;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 171
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 172
    if-eqz p2, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSettingsPage;->dp(I)I

    move-result v1

    .line 173
    if-eqz p2, :cond_1

    iget-object v2, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v3, Lcom/termux/R$color;->ux_accent:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    goto :goto_1

    .line 174
    :cond_1
    iget-object v2, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v3, Lcom/termux/R$attr;->uxDivider:I

    invoke-virtual {v2, v3}, Lcom/termux/app/ux/UxShellActivity;->getColorFromAttr(I)I

    move-result v2

    .line 172
    :goto_1
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 175
    return-object v0
.end method

.method private confirmRestore()V
    .locals 3

    .line 179
    new-instance v0, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v1, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/termux/R$string;->ux_settings_restore:I

    .line 180
    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(I)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 181
    const-string v1, "\u662f\u5426\u6062\u590d\u9ed8\u8ba4\u5916\u89c2\u8bbe\u7f6e\uff1f"

    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setMessage(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->ux_confirm:I

    new-instance v2, Lcom/termux/app/ux/UxSettingsPage$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxSettingsPage$$ExternalSyntheticLambda0;-><init>(Lcom/termux/app/ux/UxSettingsPage;)V

    .line 182
    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->ux_cancel:I

    .line 192
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 193
    invoke-virtual {v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 194
    return-void
.end method

.method private dp(I)I
    .locals 2
    .param p1, "value"    # I

    .line 197
    int-to-float v0, p1

    iget-object v1, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private findThemeIndex(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3
    .param p1, "bg"    # Ljava/lang/String;
    .param p2, "fg"    # Ljava/lang/String;

    .line 115
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    sget-object v1, Lcom/termux/app/ux/UxPrefs;->TERMINAL_THEMES:[[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 116
    sget-object v1, Lcom/termux/app/ux/UxPrefs;->TERMINAL_THEMES:[[Ljava/lang/String;

    aget-object v1, v1, v0

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    .line 115
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 118
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private renderThemes()V
    .locals 0

    return-void
.end method


# virtual methods
.method synthetic lambda$confirmRestore$6$com-termux-app-ux-UxSettingsPage(Landroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 183
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    const-string v1, "term_background"

    const-string v2, "#000000"

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxPrefs;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    const-string v1, "term_foreground"

    const-string v2, "#FFFFFF"

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxPrefs;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    const-string v1, "term_font_size"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxPrefs;->putInt(Ljava/lang/String;I)V

    .line 186
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    const-string v1, "extra_keys_enabled"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3}, Lcom/termux/app/ux/UxPrefs;->putBoolean(Ljava/lang/String;Z)V

    .line 187
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    const-string v1, "keep_screen_on"

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxPrefs;->putBoolean(Ljava/lang/String;Z)V

    .line 188
    invoke-direct {p0}, Lcom/termux/app/ux/UxSettingsPage;->bindValues()V

    .line 189
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->applyTerminalAppearance()V

    .line 190
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_settings_restored:I

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 191
    return-void
.end method

.method synthetic lambda$onCreate$0$com-termux-app-ux-UxSettingsPage(Landroid/widget/CompoundButton;Z)V
    .locals 2
    .param p1, "buttonView"    # Landroid/widget/CompoundButton;
    .param p2, "isChecked"    # Z

    .line 62
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    const-string v1, "follow_system_dark"

    invoke-virtual {v0, v1, p2}, Lcom/termux/app/ux/UxPrefs;->putBoolean(Ljava/lang/String;Z)V

    .line 63
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxShellActivity;->applyNightModePreference(Landroid/content/Context;)V

    .line 64
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->recreate()V

    .line 65
    return-void
.end method

.method synthetic lambda$onCreate$1$com-termux-app-ux-UxSettingsPage(Landroid/widget/CompoundButton;Z)V
    .locals 2
    .param p1, "buttonView"    # Landroid/widget/CompoundButton;
    .param p2, "isChecked"    # Z

    .line 68
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    const-string v1, "extra_keys_enabled"

    invoke-virtual {v0, v1, p2}, Lcom/termux/app/ux/UxPrefs;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$onCreate$2$com-termux-app-ux-UxSettingsPage(Landroid/widget/CompoundButton;Z)V
    .locals 2
    .param p1, "buttonView"    # Landroid/widget/CompoundButton;
    .param p2, "isChecked"    # Z

    .line 71
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    const-string v1, "keep_screen_on"

    invoke-virtual {v0, v1, p2}, Lcom/termux/app/ux/UxPrefs;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$onCreate$3$com-termux-app-ux-UxSettingsPage(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .line 92
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-class v3, Lcom/termux/app/activities/SettingsActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$onCreate$4$com-termux-app-ux-UxSettingsPage(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 94
    invoke-direct {p0}, Lcom/termux/app/ux/UxSettingsPage;->confirmRestore()V

    return-void
.end method

.method synthetic lambda$renderThemes$5$com-termux-app-ux-UxSettingsPage(I[Ljava/lang/String;Landroid/view/View;)V
    .locals 3
    .param p1, "index"    # I
    .param p2, "theme"    # [Ljava/lang/String;
    .param p3, "v"    # Landroid/view/View;

    .line 145
    iput p1, p0, Lcom/termux/app/ux/UxSettingsPage;->mSelectedTheme:I

    .line 146
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    const/4 v1, 0x1

    aget-object v1, p2, v1

    const-string v2, "term_background"

    invoke-virtual {v0, v2, v1}, Lcom/termux/app/ux/UxPrefs;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    const/4 v1, 0x2

    aget-object v1, p2, v1

    const-string v2, "term_foreground"

    invoke-virtual {v0, v2, v1}, Lcom/termux/app/ux/UxPrefs;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    invoke-direct {p0}, Lcom/termux/app/ux/UxSettingsPage;->renderThemes()V

    .line 149
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->applyTerminalAppearance()V

    .line 150
    return-void
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "parent"    # Landroid/view/ViewGroup;

    .line 46
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/termux/R$layout;->ux_page_settings:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->root:Landroid/view/View;

    .line 47
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->root:Landroid/view/View;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 50
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxPrefs;->get(Landroid/content/Context;)Lcom/termux/app/ux/UxPrefs;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    .line 52
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->root:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_settings_dark_mode:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mDarkMode:Landroid/widget/Switch;

    .line 53
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->root:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_settings_extra_keys:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mExtraKeys:Landroid/widget/Switch;

    .line 54
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->root:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_settings_keep_screen_on:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mKeepScreenOn:Landroid/widget/Switch;

    .line 57
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->root:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_settings_theme_container:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mThemeContainer:Landroid/widget/LinearLayout;

    .line 59
    invoke-direct {p0}, Lcom/termux/app/ux/UxSettingsPage;->bindValues()V

    .line 61
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mDarkMode:Landroid/widget/Switch;

    new-instance v1, Lcom/termux/app/ux/UxSettingsPage$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxSettingsPage$$ExternalSyntheticLambda1;-><init>(Lcom/termux/app/ux/UxSettingsPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 67
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mExtraKeys:Landroid/widget/Switch;

    new-instance v1, Lcom/termux/app/ux/UxSettingsPage$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxSettingsPage$$ExternalSyntheticLambda2;-><init>(Lcom/termux/app/ux/UxSettingsPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 70
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->mKeepScreenOn:Landroid/widget/Switch;

    new-instance v1, Lcom/termux/app/ux/UxSettingsPage$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxSettingsPage$$ExternalSyntheticLambda3;-><init>(Lcom/termux/app/ux/UxSettingsPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 91
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->root:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_settings_advanced:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxSettingsPage$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxSettingsPage$$ExternalSyntheticLambda4;-><init>(Lcom/termux/app/ux/UxSettingsPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 96
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->root:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_settings_version:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 97
    .local v0, "version":Landroid/widget/TextView;
    iget-object v1, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v3, Lcom/termux/R$string;->ux_settings_version:I

    iget-object v4, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v4}, Lcom/termux/app/ux/UxShellActivity;->getAppVersionName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v4, v5, v2

    invoke-virtual {v1, v3, v5}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxSettingsPage;->root:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxDarkModeHelper;->install(Landroid/app/Activity;Landroid/view/View;)V

    .line 99
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxSettingsPage;->root:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->install(Landroid/app/Activity;Landroid/view/View;)V

    .line 100
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxSettingsPage;->root:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxHostsEntry;->install(Landroid/app/Activity;Landroid/view/View;)V

    .line 101
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxSettingsPage;->root:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxBackNav;->installBack(Landroid/app/Activity;Landroid/view/View;)V

    return-void
.end method

.method public onBackPressed()Z
    .locals 1

    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxBackNav;->goMore(Landroid/app/Activity;)V

    const/4 v0, 0x1

    return v0
.end method
