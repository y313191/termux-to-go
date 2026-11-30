.class public Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;
.super Landroidx/preference/PreferenceFragmentCompat;
.source "SettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/activities/SettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RootPreferencesFragment"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Landroidx/preference/PreferenceFragmentCompat;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;Landroid/content/Context;)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;
    .param p1, "x1"    # Landroid/content/Context;

    .line 55
    invoke-direct {p0, p1}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;->configureTermuxAPIPreference(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;Landroid/content/Context;)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;
    .param p1, "x1"    # Landroid/content/Context;

    .line 55
    invoke-direct {p0, p1}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;->configureTermuxFloatPreference(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;Landroid/content/Context;)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;
    .param p1, "x1"    # Landroid/content/Context;

    .line 55
    invoke-direct {p0, p1}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;->configureTermuxTaskerPreference(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$300(Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;Landroid/content/Context;)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;
    .param p1, "x1"    # Landroid/content/Context;

    .line 55
    invoke-direct {p0, p1}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;->configureTermuxWidgetPreference(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;Landroid/content/Context;)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;
    .param p1, "x1"    # Landroid/content/Context;

    .line 55
    invoke-direct {p0, p1}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;->configureAboutPreference(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;Landroid/content/Context;)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;
    .param p1, "x1"    # Landroid/content/Context;

    .line 55
    invoke-direct {p0, p1}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;->configureDonatePreference(Landroid/content/Context;)V

    return-void
.end method

.method private configureAboutPreference(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 113
    const-string v0, "about"

    invoke-virtual {p0, v0}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 114
    .local v0, "aboutPreference":Landroidx/preference/Preference;
    if-eqz v0, :cond_0

    .line 115
    new-instance v1, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$$ExternalSyntheticLambda1;-><init>(Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 142
    :cond_0
    return-void
.end method

.method private configureDonatePreference(Landroid/content/Context;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;

    .line 145
    const-string v0, "donate"

    invoke-virtual {p0, v0}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 146
    .local v0, "donatePreference":Landroidx/preference/Preference;
    if-eqz v0, :cond_3

    .line 147
    invoke-static {p1}, Lcom/termux/shared/android/PackageUtils;->getSigningCertificateSHA256DigestForPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 148
    .local v1, "signingCertificateSHA256Digest":Ljava/lang/String;
    if-eqz v1, :cond_2

    .line 152
    invoke-static {v1}, Lcom/termux/shared/termux/TermuxUtils;->getAPKRelease(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 153
    .local v2, "apkRelease":Ljava/lang/String;
    if-eqz v2, :cond_1

    const-string v3, "738F0A30A04D3C8A1BE304AF18D0779BCF3EA88FB60808F657A3521861C2EBF9"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 157
    :cond_0
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroidx/preference/Preference;->setVisible(Z)V

    goto :goto_1

    .line 154
    :cond_1
    :goto_0
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 155
    return-void

    .line 161
    .end local v2    # "apkRelease":Ljava/lang/String;
    :cond_2
    :goto_1
    new-instance v2, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 166
    .end local v1    # "signingCertificateSHA256Digest":Ljava/lang/String;
    :cond_3
    return-void
.end method

.method private configureTermuxAPIPreference(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 77
    const-string v0, "termux_api"

    invoke-virtual {p0, v0}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 78
    .local v0, "termuxAPIPreference":Landroidx/preference/Preference;
    if-eqz v0, :cond_1

    .line 79
    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/termux/shared/termux/settings/preferences/TermuxAPIAppSharedPreferences;->build(Landroid/content/Context;Z)Lcom/termux/shared/termux/settings/preferences/TermuxAPIAppSharedPreferences;

    move-result-object v2

    .line 81
    .local v2, "preferences":Lcom/termux/shared/termux/settings/preferences/TermuxAPIAppSharedPreferences;
    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 83
    .end local v2    # "preferences":Lcom/termux/shared/termux/settings/preferences/TermuxAPIAppSharedPreferences;
    :cond_1
    return-void
.end method

.method private configureTermuxFloatPreference(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 86
    const-string v0, "termux_float"

    invoke-virtual {p0, v0}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 87
    .local v0, "termuxFloatPreference":Landroidx/preference/Preference;
    if-eqz v0, :cond_1

    .line 88
    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/termux/shared/termux/settings/preferences/TermuxFloatAppSharedPreferences;->build(Landroid/content/Context;Z)Lcom/termux/shared/termux/settings/preferences/TermuxFloatAppSharedPreferences;

    move-result-object v2

    .line 90
    .local v2, "preferences":Lcom/termux/shared/termux/settings/preferences/TermuxFloatAppSharedPreferences;
    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 92
    .end local v2    # "preferences":Lcom/termux/shared/termux/settings/preferences/TermuxFloatAppSharedPreferences;
    :cond_1
    return-void
.end method

.method private configureTermuxTaskerPreference(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 95
    const-string v0, "termux_tasker"

    invoke-virtual {p0, v0}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 96
    .local v0, "termuxTaskerPreference":Landroidx/preference/Preference;
    if-eqz v0, :cond_1

    .line 97
    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/termux/shared/termux/settings/preferences/TermuxTaskerAppSharedPreferences;->build(Landroid/content/Context;Z)Lcom/termux/shared/termux/settings/preferences/TermuxTaskerAppSharedPreferences;

    move-result-object v2

    .line 99
    .local v2, "preferences":Lcom/termux/shared/termux/settings/preferences/TermuxTaskerAppSharedPreferences;
    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 101
    .end local v2    # "preferences":Lcom/termux/shared/termux/settings/preferences/TermuxTaskerAppSharedPreferences;
    :cond_1
    return-void
.end method

.method private configureTermuxWidgetPreference(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 104
    const-string v0, "termux_widget"

    invoke-virtual {p0, v0}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 105
    .local v0, "termuxWidgetPreference":Landroidx/preference/Preference;
    if-eqz v0, :cond_1

    .line 106
    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/termux/shared/termux/settings/preferences/TermuxWidgetAppSharedPreferences;->build(Landroid/content/Context;Z)Lcom/termux/shared/termux/settings/preferences/TermuxWidgetAppSharedPreferences;

    move-result-object v2

    .line 108
    .local v2, "preferences":Lcom/termux/shared/termux/settings/preferences/TermuxWidgetAppSharedPreferences;
    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 110
    .end local v2    # "preferences":Lcom/termux/shared/termux/settings/preferences/TermuxWidgetAppSharedPreferences;
    :cond_1
    return-void
.end method

.method static synthetic lambda$configureDonatePreference$1(Landroid/content/Context;Landroidx/preference/Preference;)Z
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "preference"    # Landroidx/preference/Preference;

    .line 162
    const-string v0, "https://termux.dev/donate"

    invoke-static {p0, v0}, Lcom/termux/shared/interact/ShareUtils;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    .line 163
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method synthetic lambda$configureAboutPreference$0$com-termux-app-activities-SettingsActivity$RootPreferencesFragment(Landroid/content/Context;Landroidx/preference/Preference;)Z
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "preference"    # Landroidx/preference/Preference;

    .line 116
    new-instance v0, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$2;

    invoke-direct {v0, p0, p1}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$2;-><init>(Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;Landroid/content/Context;)V

    .line 137
    invoke-virtual {v0}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$2;->start()V

    .line 139
    const/4 v0, 0x1

    return v0
.end method

.method public onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;
    .param p2, "rootKey"    # Ljava/lang/String;

    .line 58
    invoke-virtual {p0}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 59
    .local v0, "context":Landroid/content/Context;
    if-nez v0, :cond_0

    return-void

    .line 61
    :cond_0
    sget v1, Lcom/termux/R$xml;->root_preferences:I

    invoke-virtual {p0, v1, p2}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;->setPreferencesFromResource(ILjava/lang/String;)V

    .line 63
    new-instance v1, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$1;

    invoke-direct {v1, p0, v0}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$1;-><init>(Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;Landroid/content/Context;)V

    .line 73
    invoke-virtual {v1}, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$1;->start()V

    .line 74
    return-void
.end method
