.class public Lcom/termux/app/activities/SettingsActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 33
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 35
    invoke-static {}, Lcom/termux/shared/theme/NightMode;->getAppNightMode()Lcom/termux/shared/theme/NightMode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/shared/theme/NightMode;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/termux/shared/activity/media/AppCompatActivityUtils;->setNightMode(Landroidx/appcompat/app/AppCompatActivity;Ljava/lang/String;Z)V

    .line 37
    sget v0, Lcom/termux/R$layout;->activity_settings:I

    invoke-virtual {p0, v0}, Lcom/termux/app/activities/SettingsActivity;->setContentView(I)V

    .line 38
    if-nez p1, :cond_0

    .line 39
    invoke-virtual {p0}, Lcom/termux/app/activities/SettingsActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 40
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    sget v2, Lcom/termux/R$id;->settings:I

    new-instance v3, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;

    invoke-direct {v3}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;-><init>()V

    .line 41
    invoke-virtual {v0, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 42
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 45
    :cond_0
    sget v0, Lcom/termux/shared/R$id;->toolbar:I

    invoke-static {p0, v0}, Lcom/termux/shared/activity/media/AppCompatActivityUtils;->setToolbar(Landroidx/appcompat/app/AppCompatActivity;I)V

    .line 46
    invoke-static {p0, v1}, Lcom/termux/shared/activity/media/AppCompatActivityUtils;->setShowBackButtonInActionBar(Landroidx/appcompat/app/AppCompatActivity;Z)V

    .line 47
    return-void
.end method

.method public onSupportNavigateUp()Z
    .locals 1

    .line 51
    invoke-virtual {p0}, Lcom/termux/app/activities/SettingsActivity;->onBackPressed()V

    .line 52
    const/4 v0, 0x1

    return v0
.end method
