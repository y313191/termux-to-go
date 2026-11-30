.class public Lcom/termux/app/ux/UxHomePage;
.super Lcom/termux/app/ux/UxBasePage;
.source "UxHomePage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxHomePage$ImageButtonHolder;
    }
.end annotation


# instance fields
.field private mSessionCount:Landroid/widget/TextView;

.field private mSessionsContainer:Landroid/view/ViewGroup;

.field private mSessionsEmpty:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 0
    .param p1, "activity"    # Lcom/termux/app/ux/UxShellActivity;

    .line 35
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 36
    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-termux-app-ux-UxHomePage(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 48
    iget-object v0, p0, Lcom/termux/app/ux/UxHomePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->openNewTerminal()V

    return-void
.end method

.method synthetic lambda$refreshSessions$1$com-termux-app-ux-UxHomePage(Lcom/termux/terminal/TerminalSession;Landroid/view/View;)V
    .locals 1
    .param p1, "target"    # Lcom/termux/terminal/TerminalSession;
    .param p2, "v"    # Landroid/view/View;

    .line 99
    iget-object v0, p0, Lcom/termux/app/ux/UxHomePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxShellActivity;->openSession(Lcom/termux/terminal/TerminalSession;)V

    return-void
.end method

.method synthetic lambda$refreshSessions$2$com-termux-app-ux-UxHomePage(Lcom/termux/terminal/TerminalSession;Landroid/view/View;)V
    .locals 1
    .param p1, "target"    # Lcom/termux/terminal/TerminalSession;
    .param p2, "v"    # Landroid/view/View;

    .line 102
    iget-object v0, p0, Lcom/termux/app/ux/UxHomePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxShellActivity;->closeSession(Lcom/termux/terminal/TerminalSession;)V

    return-void
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "parent"    # Landroid/view/ViewGroup;

    .line 40
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/termux/R$layout;->ux_page_home:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxHomePage;->root:Landroid/view/View;

    .line 41
    iget-object v0, p0, Lcom/termux/app/ux/UxHomePage;->root:Landroid/view/View;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 44
    iget-object v0, p0, Lcom/termux/app/ux/UxHomePage;->root:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_home_sessions_container:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/termux/app/ux/UxHomePage;->mSessionsContainer:Landroid/view/ViewGroup;

    .line 45
    iget-object v0, p0, Lcom/termux/app/ux/UxHomePage;->root:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_home_sessions_empty:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/termux/app/ux/UxHomePage;->mSessionsEmpty:Landroid/widget/TextView;

    .line 46
    iget-object v0, p0, Lcom/termux/app/ux/UxHomePage;->root:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_home_session_count:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/termux/app/ux/UxHomePage;->mSessionCount:Landroid/widget/TextView;

    .line 48
    iget-object v0, p0, Lcom/termux/app/ux/UxHomePage;->root:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_home_new_terminal:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxHomePage$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxHomePage$$ExternalSyntheticLambda0;-><init>(Lcom/termux/app/ux/UxHomePage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 50
    invoke-virtual {p0}, Lcom/termux/app/ux/UxHomePage;->refreshSessions()V

    iget-object v0, p0, Lcom/termux/app/ux/UxHomePage;->root:Landroid/view/View;

    invoke-static {v0}, Lcom/termux/app/ux/HomeDashboardView;->install(Landroid/view/View;)V

    .line 51
    return-void
.end method

.method public onSessionsChanged()V
    .locals 0

    .line 60
    invoke-virtual {p0}, Lcom/termux/app/ux/UxHomePage;->refreshSessions()V

    .line 61
    return-void
.end method

.method public onShow()V
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/termux/app/ux/UxHomePage;->refreshSessions()V

    .line 56
    return-void
.end method

.method public refreshSessions()V
    .locals 18

    .line 64
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/termux/app/ux/UxHomePage;->root:Landroid/view/View;

    if-eqz v1, :cond_a

    iget-object v1, v0, Lcom/termux/app/ux/UxHomePage;->mSessionsContainer:Landroid/view/ViewGroup;

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 66
    :cond_0
    iget-object v1, v0, Lcom/termux/app/ux/UxHomePage;->mSessionsContainer:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 68
    iget-object v1, v0, Lcom/termux/app/ux/UxHomePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getRunningSessions()Ljava/util/List;

    move-result-object v1

    .line 69
    .local v1, "sessions":Ljava/util/List;, "Ljava/util/List<Lcom/termux/terminal/TerminalSession;>;"
    iget-object v2, v0, Lcom/termux/app/ux/UxHomePage;->mSessionsEmpty:Landroid/widget/TextView;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    const/4 v3, 0x0

    goto :goto_0

    :cond_1
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 70
    iget-object v2, v0, Lcom/termux/app/ux/UxHomePage;->mSessionCount:Landroid/widget/TextView;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const-string v5, ""

    const/4 v6, 0x1

    if-eqz v3, :cond_2

    move-object v3, v5

    goto :goto_1

    :cond_2
    iget-object v3, v0, Lcom/termux/app/ux/UxHomePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v7, Lcom/termux/R$string;->ux_session_count:I

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-array v9, v6, [Ljava/lang/Object;

    aput-object v8, v9, v4

    invoke-virtual {v3, v7, v9}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    iget-object v2, v0, Lcom/termux/app/ux/UxHomePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    .line 73
    .local v2, "inflater":Landroid/view/LayoutInflater;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v3, v7, :cond_9

    .line 74
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/termux/terminal/TerminalSession;

    .line 75
    .local v7, "session":Lcom/termux/terminal/TerminalSession;
    sget v8, Lcom/termux/R$layout;->ux_item_session:I

    iget-object v9, v0, Lcom/termux/app/ux/UxHomePage;->mSessionsContainer:Landroid/view/ViewGroup;

    invoke-virtual {v2, v8, v9, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v8

    .line 77
    .local v8, "item":Landroid/view/View;
    sget v9, Lcom/termux/R$id;->ux_item_session_index:I

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    .line 78
    .local v9, "index":Landroid/widget/TextView;
    sget v10, Lcom/termux/R$id;->ux_item_session_title:I

    invoke-virtual {v8, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    .line 79
    .local v10, "title":Landroid/widget/TextView;
    sget v11, Lcom/termux/R$id;->ux_item_session_subtitle:I

    invoke-virtual {v8, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    .line 81
    .local v11, "subtitle":Landroid/widget/TextView;
    add-int/lit8 v12, v3, 0x1

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    iget-object v12, v7, Lcom/termux/terminal/TerminalSession;->mSessionName:Ljava/lang/String;

    .line 84
    .local v12, "name":Ljava/lang/String;
    if-eqz v12, :cond_3

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_4

    .line 85
    :cond_3
    invoke-virtual {v7}, Lcom/termux/terminal/TerminalSession;->getTitle()Ljava/lang/String;

    move-result-object v12

    .line 86
    :cond_4
    if-eqz v12, :cond_5

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_6

    .line 87
    :cond_5
    iget-object v13, v0, Lcom/termux/app/ux/UxHomePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v14, Lcom/termux/R$string;->ux_untitled_session:I

    invoke-virtual {v13, v14}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 88
    :cond_6
    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    invoke-virtual {v7}, Lcom/termux/terminal/TerminalSession;->getCwd()Ljava/lang/String;

    move-result-object v13

    .line 91
    .local v13, "cwd":Ljava/lang/String;
    invoke-virtual {v7}, Lcom/termux/terminal/TerminalSession;->isRunning()Z

    move-result v14

    if-nez v14, :cond_7

    .line 92
    iget-object v14, v0, Lcom/termux/app/ux/UxHomePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v15, Lcom/termux/R$string;->ux_session_dead:I

    invoke-virtual {v14, v15}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v17, v1

    const/16 v16, 0x0

    goto :goto_3

    .line 93
    :cond_7
    if-eqz v13, :cond_8

    .line 94
    iget-object v14, v0, Lcom/termux/app/ux/UxHomePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v15, Lcom/termux/R$string;->ux_session_cwd:I

    const/16 v16, 0x0

    iget-object v4, v0, Lcom/termux/app/ux/UxHomePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v4, v13}, Lcom/termux/app/ux/UxShellActivity;->prettyPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v17, v1

    .end local v1    # "sessions":Ljava/util/List;, "Ljava/util/List<Lcom/termux/terminal/TerminalSession;>;"
    .local v17, "sessions":Ljava/util/List;, "Ljava/util/List<Lcom/termux/terminal/TerminalSession;>;"
    new-array v1, v6, [Ljava/lang/Object;

    aput-object v4, v1, v16

    invoke-virtual {v14, v15, v1}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 96
    .end local v17    # "sessions":Ljava/util/List;, "Ljava/util/List<Lcom/termux/terminal/TerminalSession;>;"
    .restart local v1    # "sessions":Ljava/util/List;, "Ljava/util/List<Lcom/termux/terminal/TerminalSession;>;"
    :cond_8
    move-object/from16 v17, v1

    const/16 v16, 0x0

    .end local v1    # "sessions":Ljava/util/List;, "Ljava/util/List<Lcom/termux/terminal/TerminalSession;>;"
    .restart local v17    # "sessions":Ljava/util/List;, "Ljava/util/List<Lcom/termux/terminal/TerminalSession;>;"
    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    :goto_3
    move-object v1, v7

    .line 99
    .local v1, "target":Lcom/termux/terminal/TerminalSession;
    new-instance v4, Lcom/termux/app/ux/UxHomePage$$ExternalSyntheticLambda1;

    invoke-direct {v4, v0, v1}, Lcom/termux/app/ux/UxHomePage$$ExternalSyntheticLambda1;-><init>(Lcom/termux/app/ux/UxHomePage;Lcom/termux/terminal/TerminalSession;)V

    invoke-virtual {v8, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    new-instance v4, Lcom/termux/app/ux/UxHomePage$ImageButtonHolder;

    sget v14, Lcom/termux/R$id;->ux_item_session_close:I

    invoke-virtual {v8, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/ImageButton;

    invoke-direct {v4, v14}, Lcom/termux/app/ux/UxHomePage$ImageButtonHolder;-><init>(Landroid/widget/ImageButton;)V

    .line 102
    .local v4, "closeHolder":Lcom/termux/app/ux/UxHomePage$ImageButtonHolder;
    iget-object v14, v4, Lcom/termux/app/ux/UxHomePage$ImageButtonHolder;->button:Landroid/widget/ImageButton;

    new-instance v15, Lcom/termux/app/ux/UxHomePage$$ExternalSyntheticLambda2;

    invoke-direct {v15, v0, v1}, Lcom/termux/app/ux/UxHomePage$$ExternalSyntheticLambda2;-><init>(Lcom/termux/app/ux/UxHomePage;Lcom/termux/terminal/TerminalSession;)V

    invoke-virtual {v14, v15}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    iget-object v14, v0, Lcom/termux/app/ux/UxHomePage;->mSessionsContainer:Landroid/view/ViewGroup;

    invoke-virtual {v14, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 73
    .end local v1    # "target":Lcom/termux/terminal/TerminalSession;
    .end local v4    # "closeHolder":Lcom/termux/app/ux/UxHomePage$ImageButtonHolder;
    .end local v7    # "session":Lcom/termux/terminal/TerminalSession;
    .end local v8    # "item":Landroid/view/View;
    .end local v9    # "index":Landroid/widget/TextView;
    .end local v10    # "title":Landroid/widget/TextView;
    .end local v11    # "subtitle":Landroid/widget/TextView;
    .end local v12    # "name":Ljava/lang/String;
    .end local v13    # "cwd":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v1, v17

    const/4 v4, 0x0

    goto/16 :goto_2

    .line 106
    .end local v3    # "i":I
    .end local v17    # "sessions":Ljava/util/List;, "Ljava/util/List<Lcom/termux/terminal/TerminalSession;>;"
    .local v1, "sessions":Ljava/util/List;, "Ljava/util/List<Lcom/termux/terminal/TerminalSession;>;"
    :cond_9
    return-void

    .line 64
    .end local v1    # "sessions":Ljava/util/List;, "Ljava/util/List<Lcom/termux/terminal/TerminalSession;>;"
    .end local v2    # "inflater":Landroid/view/LayoutInflater;
    :cond_a
    :goto_4
    return-void
.end method
