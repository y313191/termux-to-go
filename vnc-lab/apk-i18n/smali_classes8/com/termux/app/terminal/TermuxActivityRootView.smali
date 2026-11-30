.class public Lcom/termux/app/terminal/TermuxActivityRootView;
.super Landroid/widget/LinearLayout;
.source "TermuxActivityRootView.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/terminal/TermuxActivityRootView$WindowInsetsListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "TermuxActivityRootView"

.field private static mStatusBarHeight:I


# instance fields
.field private ROOT_VIEW_LOGGING_ENABLED:Z

.field public lastMarginBottom:Ljava/lang/Integer;

.field public lastMarginBottomExtraTime:J

.field public lastMarginBottomTime:J

.field public mActivity:Lcom/termux/app/TermuxActivity;

.field public marginBottom:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 80
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 73
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/terminal/TermuxActivityRootView;->ROOT_VIEW_LOGGING_ENABLED:Z

    .line 81
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .line 84
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 73
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/terminal/TermuxActivityRootView;->ROOT_VIEW_LOGGING_ENABLED:Z

    .line 85
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"    # I

    .line 88
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 73
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/terminal/TermuxActivityRootView;->ROOT_VIEW_LOGGING_ENABLED:Z

    .line 89
    return-void
.end method

.method static synthetic access$002(I)I
    .locals 0
    .param p0, "x0"    # I

    .line 64
    sput p0, Lcom/termux/app/terminal/TermuxActivityRootView;->mStatusBarHeight:I

    return p0
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 19

    .line 121
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/termux/app/terminal/TermuxActivityRootView;->mActivity:Lcom/termux/app/TermuxActivity;

    if-eqz v1, :cond_21

    iget-object v1, v0, Lcom/termux/app/terminal/TermuxActivityRootView;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->isVisible()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_a

    .line 123
    :cond_0
    iget-object v1, v0, Lcom/termux/app/terminal/TermuxActivityRootView;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTermuxActivityBottomSpaceView()Landroid/view/View;

    move-result-object v1

    .line 124
    .local v1, "bottomSpaceView":Landroid/view/View;
    if-nez v1, :cond_1

    return-void

    .line 126
    :cond_1
    iget-boolean v2, v0, Lcom/termux/app/terminal/TermuxActivityRootView;->ROOT_VIEW_LOGGING_ENABLED:Z

    .line 128
    .local v2, "root_view_logging_enabled":Z
    const-string v3, "TermuxActivityRootView"

    if-eqz v2, :cond_2

    .line 129
    const-string v4, ":\nonGlobalLayout:"

    invoke-static {v3, v4}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    :cond_2
    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxActivityRootView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 135
    .local v4, "params":Landroid/widget/FrameLayout$LayoutParams;
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x18

    const/4 v7, 0x0

    const/4 v8, 0x0

    if-lt v5, v6, :cond_5

    iget-object v5, v0, Lcom/termux/app/terminal/TermuxActivityRootView;->mActivity:Lcom/termux/app/TermuxActivity;

    .line 136
    invoke-virtual {v5}, Lcom/termux/app/TermuxActivity;->isInMultiWindowMode()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 137
    iget v5, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    if-eqz v5, :cond_4

    .line 138
    if-eqz v2, :cond_3

    .line 139
    const-string v5, "Resetting bottom margin in multi-window mode"

    invoke-static {v3, v5}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    :cond_3
    invoke-virtual {v4, v8, v8, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 141
    invoke-virtual {v0, v4}, Lcom/termux/app/terminal/TermuxActivityRootView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    :cond_4
    iput-object v7, v0, Lcom/termux/app/terminal/TermuxActivityRootView;->marginBottom:Ljava/lang/Integer;

    .line 144
    iput-object v7, v0, Lcom/termux/app/terminal/TermuxActivityRootView;->lastMarginBottom:Ljava/lang/Integer;

    .line 145
    return-void

    .line 149
    :cond_5
    sget v5, Lcom/termux/app/terminal/TermuxActivityRootView;->mStatusBarHeight:I

    invoke-static {v1, v5}, Lcom/termux/shared/view/ViewUtils;->getWindowAndViewRects(Landroid/view/View;I)[Landroid/graphics/Rect;

    move-result-object v5

    .line 150
    .local v5, "windowAndViewRects":[Landroid/graphics/Rect;
    if-nez v5, :cond_6

    .line 151
    return-void

    .line 153
    :cond_6
    aget-object v6, v5, v8

    .line 154
    .local v6, "windowAvailableRect":Landroid/graphics/Rect;
    const/4 v9, 0x1

    aget-object v10, v5, v9

    .line 158
    .local v10, "bottomSpaceViewRect":Landroid/graphics/Rect;
    invoke-static {v6, v10}, Lcom/termux/shared/view/ViewUtils;->isRectAbove(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v11

    .line 159
    .local v11, "isVisible":Z
    iget v12, v6, Landroid/graphics/Rect;->bottom:I

    iget v13, v10, Landroid/graphics/Rect;->bottom:I

    if-ne v12, v13, :cond_7

    iget v12, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    if-lez v12, :cond_7

    const/4 v12, 0x1

    goto :goto_0

    :cond_7
    const/4 v12, 0x0

    .line 160
    .local v12, "isVisibleBecauseMargin":Z
    :goto_0
    iget v13, v10, Landroid/graphics/Rect;->bottom:I

    iget v14, v6, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v13, v14

    if-gez v13, :cond_8

    const/4 v13, 0x1

    goto :goto_1

    :cond_8
    const/4 v13, 0x0

    .line 162
    .local v13, "isVisibleBecauseExtraMargin":Z
    :goto_1
    const-string v14, ", bottom "

    if-eqz v2, :cond_9

    .line 163
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "windowAvailableRect "

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {v6}, Lcom/termux/shared/view/ViewUtils;->toRectString(Landroid/graphics/Rect;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v15, ", bottomSpaceViewRect "

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {v10}, Lcom/termux/shared/view/ViewUtils;->toRectString(Landroid/graphics/Rect;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "windowAvailableRect.bottom "

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v15, v6, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v15, ", bottomSpaceViewRect.bottom "

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v15, v10, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v15, ", diff "

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v15, v10, Landroid/graphics/Rect;->bottom:I

    const/16 v16, 0x0

    iget v8, v6, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v15, v8

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", isVisible "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 167
    invoke-virtual {v6, v10}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", isRectAbove "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v6, v10}, Lcom/termux/shared/view/ViewUtils;->isRectAbove(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", isVisibleBecauseMargin "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", isVisibleBecauseExtraMargin "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 164
    invoke-static {v3, v8}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 162
    :cond_9
    const/16 v16, 0x0

    .line 172
    :goto_2
    if-eqz v11, :cond_15

    .line 182
    if-eqz v12, :cond_d

    .line 183
    if-eqz v2, :cond_a

    .line 184
    const-string v7, "Visible due to margin"

    invoke-static {v3, v7}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    :cond_a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    const-wide/16 v17, 0x28

    iget-wide v8, v0, Lcom/termux/app/terminal/TermuxActivityRootView;->lastMarginBottomTime:J

    sub-long/2addr v14, v8

    cmp-long v7, v14, v17

    if-lez v7, :cond_b

    .line 195
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, v0, Lcom/termux/app/terminal/TermuxActivityRootView;->lastMarginBottomTime:J

    .line 196
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v0, Lcom/termux/app/terminal/TermuxActivityRootView;->marginBottom:Ljava/lang/Integer;

    goto :goto_3

    .line 198
    :cond_b
    if-eqz v2, :cond_c

    .line 199
    const-string v7, "Ignoring restoring marginBottom to 0 since called to quickly"

    invoke-static {v3, v7}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    :cond_c
    :goto_3
    return-void

    .line 205
    :cond_d
    const-wide/16 v17, 0x28

    iget v8, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    if-eqz v8, :cond_e

    const/4 v9, 0x1

    goto :goto_4

    :cond_e
    const/4 v9, 0x0

    .line 210
    .local v9, "setMargin":Z
    :goto_4
    if-eqz v13, :cond_11

    .line 212
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    iget-wide v7, v0, Lcom/termux/app/terminal/TermuxActivityRootView;->lastMarginBottomExtraTime:J

    sub-long/2addr v14, v7

    cmp-long v7, v14, v17

    if-lez v7, :cond_10

    .line 213
    if-eqz v2, :cond_f

    .line 214
    const-string v7, "Resetting margin since visible due to extra margin"

    invoke-static {v3, v7}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    :cond_f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, v0, Lcom/termux/app/terminal/TermuxActivityRootView;->lastMarginBottomExtraTime:J

    .line 217
    const/4 v7, 0x0

    iput-object v7, v0, Lcom/termux/app/terminal/TermuxActivityRootView;->lastMarginBottom:Ljava/lang/Integer;

    .line 218
    const/4 v9, 0x1

    goto :goto_5

    .line 220
    :cond_10
    if-eqz v2, :cond_11

    .line 221
    const-string v7, "Ignoring resetting margin since visible due to extra margin since called to quickly"

    invoke-static {v3, v7}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    :cond_11
    :goto_5
    if-eqz v9, :cond_13

    .line 226
    if-eqz v2, :cond_12

    .line 227
    const-string v7, "Setting bottom margin to 0"

    invoke-static {v3, v7}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    :cond_12
    const/4 v3, 0x0

    invoke-virtual {v4, v3, v3, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 229
    invoke-virtual {v0, v4}, Lcom/termux/app/terminal/TermuxActivityRootView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_6

    .line 231
    :cond_13
    if-eqz v2, :cond_14

    .line 232
    const-string v7, "Bottom margin already equals 0"

    invoke-static {v3, v7}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 239
    :cond_14
    iget-object v3, v0, Lcom/termux/app/terminal/TermuxActivityRootView;->lastMarginBottom:Ljava/lang/Integer;

    iput-object v3, v0, Lcom/termux/app/terminal/TermuxActivityRootView;->marginBottom:Ljava/lang/Integer;

    .line 241
    .end local v9    # "setMargin":Z
    :goto_6
    goto/16 :goto_9

    .line 244
    :cond_15
    iget v7, v10, Landroid/graphics/Rect;->bottom:I

    iget v8, v6, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v7, v8

    .line 246
    .local v7, "pxHidden":I
    if-eqz v2, :cond_16

    .line 247
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "pxHidden "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    :cond_16
    iget v8, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    if-eq v8, v7, :cond_17

    const/4 v9, 0x1

    goto :goto_7

    :cond_17
    const/4 v9, 0x0

    .line 258
    .restart local v9    # "setMargin":Z
    :goto_7
    if-lez v7, :cond_1b

    iget v8, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    if-lez v8, :cond_1b

    .line 259
    iget v8, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    if-eq v7, v8, :cond_19

    .line 260
    if-eqz v2, :cond_18

    .line 261
    const-string v8, "Force setting margin to 0 since not visible due to wrong margin"

    invoke-static {v3, v8}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    :cond_18
    const/4 v7, 0x0

    goto :goto_8

    .line 264
    :cond_19
    if-eqz v2, :cond_1a

    .line 265
    const-string v8, "Force setting margin since not visible despite required margin"

    invoke-static {v3, v8}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    :cond_1a
    :goto_8
    const/4 v9, 0x1

    .line 270
    :cond_1b
    if-gez v7, :cond_1d

    .line 271
    if-eqz v2, :cond_1c

    .line 272
    const-string v8, "Force setting margin to 0 since new margin is negative"

    invoke-static {v3, v8}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    :cond_1c
    const/4 v7, 0x0

    .line 277
    :cond_1d
    if-eqz v9, :cond_1f

    .line 278
    if-eqz v2, :cond_1e

    .line 279
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Setting bottom margin to "

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    :cond_1e
    const/4 v3, 0x0

    invoke-virtual {v4, v3, v3, v3, v7}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 281
    invoke-virtual {v0, v4}, Lcom/termux/app/terminal/TermuxActivityRootView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 282
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v0, Lcom/termux/app/terminal/TermuxActivityRootView;->lastMarginBottom:Ljava/lang/Integer;

    goto :goto_9

    .line 284
    :cond_1f
    if-eqz v2, :cond_20

    .line 285
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Bottom margin already equals "

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    .end local v7    # "pxHidden":I
    .end local v9    # "setMargin":Z
    :cond_20
    :goto_9
    return-void

    .line 121
    .end local v1    # "bottomSpaceView":Landroid/view/View;
    .end local v2    # "root_view_logging_enabled":Z
    .end local v4    # "params":Landroid/widget/FrameLayout$LayoutParams;
    .end local v5    # "windowAndViewRects":[Landroid/graphics/Rect;
    .end local v6    # "windowAvailableRect":Landroid/graphics/Rect;
    .end local v10    # "bottomSpaceViewRect":Landroid/graphics/Rect;
    .end local v11    # "isVisible":Z
    .end local v12    # "isVisibleBecauseMargin":Z
    .end local v13    # "isVisibleBecauseExtraMargin":Z
    :cond_21
    :goto_a
    return-void
.end method

.method protected onMeasure(II)V
    .locals 3
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .line 106
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 108
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxActivityRootView;->marginBottom:Ljava/lang/Integer;

    if-eqz v0, :cond_1

    .line 109
    iget-boolean v0, p0, Lcom/termux/app/terminal/TermuxActivityRootView;->ROOT_VIEW_LOGGING_ENABLED:Z

    if-eqz v0, :cond_0

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onMeasure: Setting bottom margin to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/terminal/TermuxActivityRootView;->marginBottom:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TermuxActivityRootView"

    invoke-static {v1, v0}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxActivityRootView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 112
    .local v0, "params":Landroid/view/ViewGroup$MarginLayoutParams;
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxActivityRootView;->marginBottom:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v2, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 113
    invoke-virtual {p0, v0}, Lcom/termux/app/terminal/TermuxActivityRootView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/termux/app/terminal/TermuxActivityRootView;->marginBottom:Ljava/lang/Integer;

    .line 115
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxActivityRootView;->requestLayout()V

    .line 117
    .end local v0    # "params":Landroid/view/ViewGroup$MarginLayoutParams;
    :cond_1
    return-void
.end method

.method public setActivity(Lcom/termux/app/TermuxActivity;)V
    .locals 0
    .param p1, "activity"    # Lcom/termux/app/TermuxActivity;

    .line 92
    iput-object p1, p0, Lcom/termux/app/terminal/TermuxActivityRootView;->mActivity:Lcom/termux/app/TermuxActivity;

    .line 93
    return-void
.end method

.method public setIsRootViewLoggingEnabled(Z)V
    .locals 0
    .param p1, "value"    # Z

    .line 101
    iput-boolean p1, p0, Lcom/termux/app/terminal/TermuxActivityRootView;->ROOT_VIEW_LOGGING_ENABLED:Z

    .line 102
    return-void
.end method
