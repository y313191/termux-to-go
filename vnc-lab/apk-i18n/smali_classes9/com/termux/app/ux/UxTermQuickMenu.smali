.class public final Lcom/termux/app/ux/UxTermQuickMenu;
.super Ljava/lang/Object;
.source "UxTermQuickMenu.java"


# static fields
.field private static final PREFS_NAME:Ljava/lang/String; = "termux_to_go_prefs"


# instance fields
.field private final mActivity:Lcom/termux/app/TermuxActivity;

.field private mEmpty:Landroid/widget/TextView;

.field private mList:Landroid/widget/LinearLayout;

.field private mPanel:Landroid/view/View;

.field private mPopup:Landroid/widget/PopupWindow;

.field private mScroll:Landroid/widget/ScrollView;


# direct methods
.method public constructor <init>(Lcom/termux/app/TermuxActivity;)V
    .locals 0
    .param p1, "activity"    # Lcom/termux/app/TermuxActivity;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    .line 47
    return-void
.end method

.method private dp(I)I
    .locals 2
    .param p1, "value"    # I

    .line 298
    int-to-float v0, p1

    iget-object v1, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 288
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    const-string v1, "termux_to_go_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/TermuxActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private render()V
    .locals 11

    .line 110
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 111
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 113
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxQuickCommands;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 114
    .local v0, "commands":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxQuickCommands$Command;>;"
    iget-object v1, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mEmpty:Landroid/widget/TextView;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    const/16 v2, 0x8

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 115
    iget-object v1, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mScroll:Landroid/widget/ScrollView;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x8

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 119
    iget-object v1, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mScroll:Landroid/widget/ScrollView;

    new-instance v2, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda1;-><init>(Lcom/termux/app/ux/UxTermQuickMenu;)V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 132
    iget-object v1, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 133
    .local v1, "inflater":Landroid/view/LayoutInflater;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v2, v5, :cond_5

    .line 134
    move v5, v2

    .line 135
    .local v5, "index":I
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/termux/app/ux/UxQuickCommands$Command;

    .line 137
    .local v6, "command":Lcom/termux/app/ux/UxQuickCommands$Command;
    sget v7, Lcom/termux/R$layout;->ux_item_quick_command:I

    iget-object v8, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v7, v8, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    .line 138
    .local v7, "item":Landroid/view/View;
    sget v8, Lcom/termux/R$id;->ux_quick_item_label:I

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    .line 139
    .local v8, "label":Landroid/widget/TextView;
    sget v9, Lcom/termux/R$id;->ux_quick_item_desc:I

    invoke-virtual {v7, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    .line 141
    .local v9, "desc":Landroid/widget/TextView;
    iget-object v10, v6, Lcom/termux/app/ux/UxQuickCommands$Command;->label:Ljava/lang/String;

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    iget-object v10, v6, Lcom/termux/app/ux/UxQuickCommands$Command;->description:Ljava/lang/String;

    if-eqz v10, :cond_4

    iget-object v10, v6, Lcom/termux/app/ux/UxQuickCommands$Command;->description:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_3

    goto :goto_3

    .line 145
    :cond_3
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 146
    iget-object v10, v6, Lcom/termux/app/ux/UxQuickCommands$Command;->description:Ljava/lang/String;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 143
    :cond_4
    :goto_3
    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 149
    :goto_4
    new-instance v10, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda2;

    invoke-direct {v10, p0, v6}, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda2;-><init>(Lcom/termux/app/ux/UxTermQuickMenu;Lcom/termux/app/ux/UxQuickCommands$Command;)V

    invoke-virtual {v7, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    new-instance v10, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda3;

    invoke-direct {v10, p0, v5, v6}, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda3;-><init>(Lcom/termux/app/ux/UxTermQuickMenu;ILcom/termux/app/ux/UxQuickCommands$Command;)V

    invoke-virtual {v7, v10}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 160
    iget-object v10, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    .end local v5    # "index":I
    .end local v6    # "command":Lcom/termux/app/ux/UxQuickCommands$Command;
    .end local v7    # "item":Landroid/view/View;
    .end local v8    # "label":Landroid/widget/TextView;
    .end local v9    # "desc":Landroid/widget/TextView;
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 162
    .end local v2    # "i":I
    :cond_5
    return-void
.end method

.method private runCommand(Ljava/lang/String;)V
    .locals 6
    .param p1, "text"    # Ljava/lang/String;

    .line 166
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 168
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    .line 169
    .local v0, "session":Lcom/termux/terminal/TerminalSession;
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalSession;->isRunning()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 176
    :cond_1
    const/4 v1, 0x1

    new-array v2, v1, [B

    const/16 v3, 0x15

    const/4 v4, 0x0

    aput-byte v3, v2, v4

    invoke-virtual {v0, v2, v4, v1}, Lcom/termux/terminal/TerminalSession;->write([BII)V

    .line 177
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    .line 178
    .local v2, "bytes":[B
    array-length v3, v2

    invoke-virtual {v0, v2, v4, v3}, Lcom/termux/terminal/TerminalSession;->write([BII)V

    .line 179
    new-array v3, v1, [B

    const/16 v5, 0xd

    aput-byte v5, v3, v4

    invoke-virtual {v0, v3, v4, v1}, Lcom/termux/terminal/TerminalSession;->write([BII)V

    .line 180
    return-void

    .line 170
    .end local v2    # "bytes":[B
    :cond_2
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v2, Lcom/termux/R$string;->ux_quick_no_session:I

    invoke-virtual {v1, v2}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxTermQuickMenu;->toast(Ljava/lang/String;)V

    .line 171
    return-void

    .line 166
    .end local v0    # "session":Lcom/termux/terminal/TerminalSession;
    :cond_3
    :goto_1
    return-void
.end method

.method private showAddDialog()V
    .locals 2

    .line 200
    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxTermQuickMenu;->showAddDialog(ILcom/termux/app/ux/UxQuickCommands$Command;)V

    .line 201
    return-void
.end method

.method private showAddDialog(ILcom/termux/app/ux/UxQuickCommands$Command;)V
    .locals 7
    .param p1, "index"    # I
    .param p2, "existing"    # Lcom/termux/app/ux/UxQuickCommands$Command;

    .line 208
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 209
    .local v0, "container":Landroid/widget/LinearLayout;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 210
    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxTermQuickMenu;->dp(I)I

    move-result v2

    .line 211
    .local v2, "padding":I
    div-int/lit8 v3, v2, 0x2

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v3, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 213
    new-instance v3, Landroid/widget/EditText;

    iget-object v5, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-direct {v3, v5}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 214
    .local v3, "commandInput":Landroid/widget/EditText;
    sget v5, Lcom/termux/R$string;->ux_quick_field_command:I

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setHint(I)V

    .line 215
    const v5, 0x80001

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setInputType(I)V

    .line 216
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 217
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 219
    new-instance v4, Landroid/widget/EditText;

    iget-object v5, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-direct {v4, v5}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 220
    .local v4, "descInput":Landroid/widget/EditText;
    sget v5, Lcom/termux/R$string;->ux_quick_field_desc:I

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHint(I)V

    .line 221
    invoke-virtual {v4, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 222
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 224
    if-eqz p2, :cond_0

    .line 225
    iget-object v1, p2, Lcom/termux/app/ux/UxQuickCommands$Command;->label:Ljava/lang/String;

    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 226
    iget-object v1, p2, Lcom/termux/app/ux/UxQuickCommands$Command;->description:Ljava/lang/String;

    invoke-virtual {v4, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 227
    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 230
    :cond_0
    new-instance v1, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v5, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-direct {v1, v5}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;)V

    .line 231
    if-ltz p1, :cond_1

    sget v5, Lcom/termux/R$string;->ux_quick_edit:I

    goto :goto_0

    :cond_1
    sget v5, Lcom/termux/R$string;->ux_quick_add:I

    :goto_0
    invoke-virtual {v1, v5}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(I)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    .line 232
    invoke-virtual {v1, v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setView(Landroid/view/View;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    sget v5, Lcom/termux/R$string;->ux_confirm:I

    new-instance v6, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0, v3, v4, p1}, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda0;-><init>(Lcom/termux/app/ux/UxTermQuickMenu;Landroid/widget/EditText;Landroid/widget/EditText;I)V

    .line 233
    invoke-virtual {v1, v5, v6}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    sget v5, Lcom/termux/R$string;->ux_cancel:I

    .line 250
    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    .line 251
    invoke-virtual {v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 252
    return-void
.end method

.method private showItemActions(ILcom/termux/app/ux/UxQuickCommands$Command;)V
    .locals 4
    .param p1, "index"    # I
    .param p2, "command"    # Lcom/termux/app/ux/UxQuickCommands$Command;

    .line 183
    new-instance v0, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v1, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-direct {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;)V

    .line 184
    invoke-virtual {p2}, Lcom/termux/app/ux/UxQuickCommands$Command;->displayName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/CharSequence;

    iget-object v2, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v3, Lcom/termux/R$string;->ux_quick_edit:I

    .line 186
    invoke-virtual {v2, v3}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v3, Lcom/termux/R$string;->ux_quick_delete:I

    .line 187
    invoke-virtual {v2, v3}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    new-instance v2, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, p1, p2}, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda7;-><init>(Lcom/termux/app/ux/UxTermQuickMenu;ILcom/termux/app/ux/UxQuickCommands$Command;)V

    .line 185
    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 196
    invoke-virtual {v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 197
    return-void
.end method

.method private showManageDialog()V
    .locals 5

    .line 256
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxQuickCommands;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 257
    .local v0, "commands":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxQuickCommands$Command;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/CharSequence;

    .line 258
    .local v1, "labels":[Ljava/lang/CharSequence;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 259
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/termux/app/ux/UxQuickCommands$Command;

    iget-object v3, v3, Lcom/termux/app/ux/UxQuickCommands$Command;->label:Ljava/lang/String;

    aput-object v3, v1, v2

    .line 258
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 262
    .end local v2    # "i":I
    :cond_0
    array-length v2, v1

    if-nez v2, :cond_1

    .line 263
    iget-object v2, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v3, Lcom/termux/R$string;->ux_quick_empty:I

    invoke-virtual {v2, v3}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxTermQuickMenu;->toast(Ljava/lang/String;)V

    .line 264
    return-void

    .line 267
    :cond_1
    new-instance v2, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v3, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-direct {v2, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;)V

    sget v3, Lcom/termux/R$string;->ux_quick_manage_title:I

    .line 268
    invoke-virtual {v2, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(I)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    new-instance v3, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda4;-><init>(Lcom/termux/app/ux/UxTermQuickMenu;)V

    .line 269
    invoke-virtual {v2, v1, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    sget v3, Lcom/termux/R$string;->ux_quick_add:I

    new-instance v4, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda5;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda5;-><init>(Lcom/termux/app/ux/UxTermQuickMenu;)V

    .line 274
    invoke-virtual {v2, v3, v4}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    sget v3, Lcom/termux/R$string;->ux_quick_restore_defaults:I

    new-instance v4, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda6;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda6;-><init>(Lcom/termux/app/ux/UxTermQuickMenu;)V

    .line 275
    invoke-virtual {v2, v3, v4}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    sget v3, Lcom/termux/R$string;->ux_cancel:I

    .line 279
    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v2

    .line 280
    invoke-virtual {v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 281
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2
    .param p1, "message"    # Ljava/lang/String;

    .line 292
    if-eqz p1, :cond_0

    .line 293
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 295
    :cond_0
    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 1

    .line 97
    invoke-virtual {p0}, Lcom/termux/app/ux/UxTermQuickMenu;->hide()V

    .line 98
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPopup:Landroid/widget/PopupWindow;

    .line 99
    iput-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPanel:Landroid/view/View;

    .line 100
    iput-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mList:Landroid/widget/LinearLayout;

    .line 101
    iput-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mEmpty:Landroid/widget/TextView;

    .line 102
    iput-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mScroll:Landroid/widget/ScrollView;

    .line 103
    return-void
.end method

.method public hasCommands()Z
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxQuickCommands;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public hide()V
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPopup:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPopup:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPopup:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 93
    :cond_0
    return-void
.end method

.method synthetic lambda$render$2$com-termux-app-ux-UxTermQuickMenu()V
    .locals 5

    .line 120
    const/16 v0, 0x140

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxTermQuickMenu;->dp(I)I

    move-result v0

    .line 121
    .local v0, "maxListHeight":I
    iget-object v1, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v1

    .line 122
    .local v1, "content":I
    if-gtz v1, :cond_0

    return-void

    .line 123
    :cond_0
    iget-object v2, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mScroll:Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 124
    .local v2, "lp":Landroid/view/ViewGroup$LayoutParams;
    if-nez v2, :cond_1

    return-void

    .line 125
    :cond_1
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 126
    .local v3, "wanted":I
    iget v4, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v4, v3, :cond_2

    .line 127
    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 128
    iget-object v4, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mScroll:Landroid/widget/ScrollView;

    invoke-virtual {v4, v2}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    :cond_2
    return-void
.end method

.method synthetic lambda$render$3$com-termux-app-ux-UxTermQuickMenu(Lcom/termux/app/ux/UxQuickCommands$Command;Landroid/view/View;)V
    .locals 1
    .param p1, "command"    # Lcom/termux/app/ux/UxQuickCommands$Command;
    .param p2, "v"    # Landroid/view/View;

    .line 150
    invoke-virtual {p0}, Lcom/termux/app/ux/UxTermQuickMenu;->hide()V

    .line 151
    iget-object v0, p1, Lcom/termux/app/ux/UxQuickCommands$Command;->label:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxTermQuickMenu;->runCommand(Ljava/lang/String;)V

    .line 152
    return-void
.end method

.method synthetic lambda$render$4$com-termux-app-ux-UxTermQuickMenu(ILcom/termux/app/ux/UxQuickCommands$Command;Landroid/view/View;)Z
    .locals 1
    .param p1, "index"    # I
    .param p2, "command"    # Lcom/termux/app/ux/UxQuickCommands$Command;
    .param p3, "v"    # Landroid/view/View;

    .line 156
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxTermQuickMenu;->showItemActions(ILcom/termux/app/ux/UxQuickCommands$Command;)V

    .line 157
    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$show$0$com-termux-app-ux-UxTermQuickMenu(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxTermQuickMenu;->showAddDialog()V

    return-void
.end method

.method synthetic lambda$show$1$com-termux-app-ux-UxTermQuickMenu(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 71
    invoke-direct {p0}, Lcom/termux/app/ux/UxTermQuickMenu;->showManageDialog()V

    return-void
.end method

.method synthetic lambda$showAddDialog$6$com-termux-app-ux-UxTermQuickMenu(Landroid/widget/EditText;Landroid/widget/EditText;ILandroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "commandInput"    # Landroid/widget/EditText;
    .param p2, "descInput"    # Landroid/widget/EditText;
    .param p3, "index"    # I
    .param p4, "dialog"    # Landroid/content/DialogInterface;
    .param p5, "which"    # I

    .line 234
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 235
    .local v0, "command":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 236
    .local v1, "description":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 237
    iget-object v2, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v3, Lcom/termux/R$string;->ux_quick_field_required:I

    invoke-virtual {v2, v3}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxTermQuickMenu;->toast(Ljava/lang/String;)V

    .line 238
    return-void

    .line 241
    :cond_0
    iget-object v2, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxQuickCommands;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 242
    .local v2, "commands":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxQuickCommands$Command;>;"
    if-ltz p3, :cond_1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ge p3, v3, :cond_1

    .line 243
    new-instance v3, Lcom/termux/app/ux/UxQuickCommands$Command;

    invoke-direct {v3, v0, v1}, Lcom/termux/app/ux/UxQuickCommands$Command;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, p3, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 245
    :cond_1
    new-instance v3, Lcom/termux/app/ux/UxQuickCommands$Command;

    invoke-direct {v3, v0, v1}, Lcom/termux/app/ux/UxQuickCommands$Command;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 247
    :goto_0
    iget-object v3, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v3, v2}, Lcom/termux/app/ux/UxQuickCommands;->save(Landroid/content/Context;Ljava/util/List;)V

    .line 248
    invoke-direct {p0}, Lcom/termux/app/ux/UxTermQuickMenu;->render()V

    .line 249
    return-void
.end method

.method synthetic lambda$showItemActions$5$com-termux-app-ux-UxTermQuickMenu(ILcom/termux/app/ux/UxQuickCommands$Command;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "index"    # I
    .param p2, "command"    # Lcom/termux/app/ux/UxQuickCommands$Command;
    .param p3, "dialog"    # Landroid/content/DialogInterface;
    .param p4, "which"    # I

    .line 189
    if-nez p4, :cond_0

    .line 190
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxTermQuickMenu;->showAddDialog(ILcom/termux/app/ux/UxQuickCommands$Command;)V

    goto :goto_0

    .line 192
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxQuickCommands;->remove(Landroid/content/Context;I)V

    .line 193
    invoke-direct {p0}, Lcom/termux/app/ux/UxTermQuickMenu;->render()V

    .line 195
    :goto_0
    return-void
.end method

.method synthetic lambda$showManageDialog$7$com-termux-app-ux-UxTermQuickMenu(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 270
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v0, p2}, Lcom/termux/app/ux/UxQuickCommands;->remove(Landroid/content/Context;I)V

    .line 271
    invoke-direct {p0}, Lcom/termux/app/ux/UxTermQuickMenu;->render()V

    .line 272
    invoke-direct {p0}, Lcom/termux/app/ux/UxTermQuickMenu;->showManageDialog()V

    .line 273
    return-void
.end method

.method synthetic lambda$showManageDialog$8$com-termux-app-ux-UxTermQuickMenu(Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 274
    invoke-direct {p0}, Lcom/termux/app/ux/UxTermQuickMenu;->showAddDialog()V

    return-void
.end method

.method synthetic lambda$showManageDialog$9$com-termux-app-ux-UxTermQuickMenu(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 276
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {}, Lcom/termux/app/ux/UxQuickCommands;->defaults()Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxQuickCommands;->save(Landroid/content/Context;Ljava/util/List;)V

    .line 277
    invoke-direct {p0}, Lcom/termux/app/ux/UxTermQuickMenu;->render()V

    .line 278
    return-void
.end method

.method public show()V
    .locals 6

    .line 59
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPopup:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPopup:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 60
    invoke-direct {p0}, Lcom/termux/app/ux/UxTermQuickMenu;->render()V

    .line 61
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPopup:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->update()V

    .line 62
    return-void

    .line 65
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/termux/R$layout;->ux_term_quick_menu:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPanel:Landroid/view/View;

    .line 66
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPanel:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_quick_list:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mList:Landroid/widget/LinearLayout;

    .line 67
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPanel:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_quick_empty:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mEmpty:Landroid/widget/TextView;

    .line 68
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPanel:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_quick_scroll:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    iput-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mScroll:Landroid/widget/ScrollView;

    .line 70
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPanel:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_quick_add:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda8;-><init>(Lcom/termux/app/ux/UxTermQuickMenu;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPanel:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_quick_manage:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxTermQuickMenu$$ExternalSyntheticLambda9;-><init>(Lcom/termux/app/ux/UxTermQuickMenu;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    new-instance v0, Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPanel:Landroid/view/View;

    .line 74
    const/16 v3, 0x140

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxTermQuickMenu;->dp(I)I

    move-result v3

    iget-object v4, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v4}, Lcom/termux/app/TermuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    const v5, 0x3f3851ec    # 0.72f

    mul-float v4, v4, v5

    float-to-int v4, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, -0x2

    const/4 v5, 0x1

    invoke-direct {v0, v1, v3, v4, v5}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    iput-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPopup:Landroid/widget/PopupWindow;

    .line 76
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPopup:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 77
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPopup:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v5}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 78
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPopup:Landroid/widget/PopupWindow;

    const/16 v1, 0x8

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxTermQuickMenu;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 79
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPopup:Landroid/widget/PopupWindow;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    .line 81
    invoke-direct {p0}, Lcom/termux/app/ux/UxTermQuickMenu;->render()V

    .line 85
    iget-object v0, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Lcom/termux/app/TermuxActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 86
    .local v0, "anchor":Landroid/view/View;
    if-nez v0, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 87
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxTermQuickMenu;->mPopup:Landroid/widget/PopupWindow;

    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxTermQuickMenu;->dp(I)I

    move-result v2

    const/16 v3, 0x38

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxTermQuickMenu;->dp(I)I

    move-result v3

    const v4, 0x800053

    invoke-virtual {v1, v0, v4, v2, v3}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 88
    return-void
.end method
