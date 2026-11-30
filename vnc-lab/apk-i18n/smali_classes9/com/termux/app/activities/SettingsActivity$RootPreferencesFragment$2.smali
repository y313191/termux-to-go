.class Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$2;
.super Ljava/lang/Thread;
.source "SettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;->configureAboutPreference(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;Landroid/content/Context;)V
    .locals 0
    .param p1, "this$0"    # Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;

    .line 116
    iput-object p1, p0, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$2;->this$0:Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment;

    iput-object p2, p0, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$2;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 119
    const-string v0, "About"

    .line 121
    .local v0, "title":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 122
    .local v1, "aboutString":Ljava/lang/StringBuilder;
    iget-object v2, p0, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$2;->val$context:Landroid/content/Context;

    sget-object v3, Lcom/termux/shared/termux/TermuxUtils$AppInfoMode;->TERMUX_AND_PLUGIN_PACKAGES:Lcom/termux/shared/termux/TermuxUtils$AppInfoMode;

    invoke-static {v2, v3}, Lcom/termux/shared/termux/TermuxUtils;->getAppInfoMarkdownString(Landroid/content/Context;Lcom/termux/shared/termux/TermuxUtils$AppInfoMode;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$2;->val$context:Landroid/content/Context;

    const/4 v5, 0x1

    invoke-static {v4, v5}, Lcom/termux/shared/android/AndroidUtils;->getDeviceInfoMarkdownString(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$2;->val$context:Landroid/content/Context;

    invoke-static {v3}, Lcom/termux/shared/termux/TermuxUtils;->getImportantLinksMarkdownString(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    sget-object v2, Lcom/termux/app/models/UserAction;->ABOUT:Lcom/termux/app/models/UserAction;

    invoke-virtual {v2}, Lcom/termux/app/models/UserAction;->getName()Ljava/lang/String;

    move-result-object v2

    .line 128
    .local v2, "userActionName":Ljava/lang/String;
    new-instance v3, Lcom/termux/shared/models/ReportInfo;

    const-string v4, "com.termux.app.activities.SettingsActivity"

    invoke-direct {v3, v2, v4, v0}, Lcom/termux/shared/models/ReportInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    .local v3, "reportInfo":Lcom/termux/shared/models/ReportInfo;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/termux/shared/models/ReportInfo;->setReportString(Ljava/lang/String;)V

    .line 131
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 132
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Termux-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".log"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 133
    invoke-static {v6, v5, v5}, Lcom/termux/shared/file/FileUtils;->sanitizeFileName(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 131
    invoke-virtual {v3, v2, v4}, Lcom/termux/shared/models/ReportInfo;->setReportSaveFileLabelAndPath(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    iget-object v4, p0, Lcom/termux/app/activities/SettingsActivity$RootPreferencesFragment$2;->val$context:Landroid/content/Context;

    invoke-static {v4, v3}, Lcom/termux/shared/activities/ReportActivity;->startReportActivity(Landroid/content/Context;Lcom/termux/shared/models/ReportInfo;)V

    .line 136
    return-void
.end method
