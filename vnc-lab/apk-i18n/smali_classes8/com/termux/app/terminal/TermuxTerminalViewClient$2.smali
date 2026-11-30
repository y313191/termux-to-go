.class Lcom/termux/app/terminal/TermuxTerminalViewClient$2;
.super Ljava/lang/Thread;
.source "TermuxTerminalViewClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/terminal/TermuxTerminalViewClient;->reportIssueFromTranscript(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/terminal/TermuxTerminalViewClient;

.field final synthetic val$addTermuxDebugInfo:Z

.field final synthetic val$transcriptText:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/terminal/TermuxTerminalViewClient;Ljava/lang/String;Z)V
    .locals 0
    .param p1, "this$0"    # Lcom/termux/app/terminal/TermuxTerminalViewClient;

    .line 756
    iput-object p1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient$2;->this$0:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    iput-object p2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient$2;->val$transcriptText:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient$2;->val$addTermuxDebugInfo:Z

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 759
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 761
    .local v0, "reportString":Ljava/lang/StringBuilder;
    const-string v1, "Termux Report Issue"

    .line 763
    .local v1, "title":Ljava/lang/String;
    const-string v2, "## Transcript\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 764
    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient$2;->val$transcriptText:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/termux/shared/markdown/MarkdownUtils;->getMarkdownCodeForString(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 765
    const-string v2, "\n##\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 767
    iget-boolean v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient$2;->val$addTermuxDebugInfo:Z

    const-string v3, "\n\n"

    if-eqz v2, :cond_0

    .line 768
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient$2;->this$0:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    iget-object v5, v5, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    sget-object v6, Lcom/termux/shared/termux/TermuxUtils$AppInfoMode;->TERMUX_AND_PLUGIN_PACKAGES:Lcom/termux/shared/termux/TermuxUtils$AppInfoMode;

    invoke-static {v5, v6}, Lcom/termux/shared/termux/TermuxUtils;->getAppInfoMarkdownString(Landroid/content/Context;Lcom/termux/shared/termux/TermuxUtils$AppInfoMode;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 770
    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient$2;->this$0:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    iget-object v5, v5, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    sget-object v6, Lcom/termux/shared/termux/TermuxUtils$AppInfoMode;->TERMUX_PACKAGE:Lcom/termux/shared/termux/TermuxUtils$AppInfoMode;

    invoke-static {v5, v6}, Lcom/termux/shared/termux/TermuxUtils;->getAppInfoMarkdownString(Landroid/content/Context;Lcom/termux/shared/termux/TermuxUtils$AppInfoMode;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 773
    :goto_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient$2;->this$0:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    iget-object v5, v5, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v5, v4}, Lcom/termux/shared/android/AndroidUtils;->getDeviceInfoMarkdownString(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 775
    invoke-static {}, Lcom/termux/shared/termux/TermuxBootstrap;->isAppPackageManagerAPT()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 776
    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient$2;->this$0:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    iget-object v2, v2, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v2}, Lcom/termux/shared/termux/TermuxUtils;->geAPTInfoMarkdownString(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 777
    .local v2, "termuxAptInfo":Ljava/lang/String;
    if-eqz v2, :cond_1

    .line 778
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 781
    .end local v2    # "termuxAptInfo":Ljava/lang/String;
    :cond_1
    iget-boolean v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient$2;->val$addTermuxDebugInfo:Z

    if-eqz v2, :cond_2

    .line 782
    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient$2;->this$0:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    iget-object v2, v2, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v2}, Lcom/termux/shared/termux/TermuxUtils;->getTermuxDebugMarkdownString(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 783
    .local v2, "termuxDebugInfo":Ljava/lang/String;
    if-eqz v2, :cond_2

    .line 784
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 787
    .end local v2    # "termuxDebugInfo":Ljava/lang/String;
    :cond_2
    sget-object v2, Lcom/termux/app/models/UserAction;->REPORT_ISSUE_FROM_TRANSCRIPT:Lcom/termux/app/models/UserAction;

    invoke-virtual {v2}, Lcom/termux/app/models/UserAction;->getName()Ljava/lang/String;

    move-result-object v2

    .line 789
    .local v2, "userActionName":Ljava/lang/String;
    new-instance v5, Lcom/termux/shared/models/ReportInfo;

    const-string v6, "com.termux.app.TermuxActivity"

    invoke-direct {v5, v2, v6, v1}, Lcom/termux/shared/models/ReportInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 791
    .local v5, "reportInfo":Lcom/termux/shared/models/ReportInfo;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/termux/shared/models/ReportInfo;->setReportString(Ljava/lang/String;)V

    .line 792
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v6, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient$2;->this$0:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    iget-object v6, v6, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v6}, Lcom/termux/shared/termux/TermuxUtils;->getReportIssueMarkdownString(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Lcom/termux/shared/models/ReportInfo;->setReportStringSuffix(Ljava/lang/String;)V

    .line 793
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 794
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "/"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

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

    .line 795
    invoke-static {v6, v4, v4}, Lcom/termux/shared/file/FileUtils;->sanitizeFileName(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 793
    invoke-virtual {v5, v2, v3}, Lcom/termux/shared/models/ReportInfo;->setReportSaveFileLabelAndPath(Ljava/lang/String;Ljava/lang/String;)V

    .line 797
    iget-object v3, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient$2;->this$0:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    iget-object v3, v3, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v3, v5}, Lcom/termux/shared/activities/ReportActivity;->startReportActivity(Landroid/content/Context;Lcom/termux/shared/models/ReportInfo;)V

    .line 798
    return-void
.end method
