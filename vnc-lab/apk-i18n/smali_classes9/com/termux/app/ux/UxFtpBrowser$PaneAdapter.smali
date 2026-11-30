.class final Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;
.super Landroid/widget/BaseAdapter;
.source "UxFtpBrowser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxFtpBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PaneAdapter"
.end annotation


# instance fields
.field private final mLocalSide:Z

.field private final mRows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxFtpBrowser$Row;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/termux/app/ux/UxFtpBrowser;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFtpBrowser;Ljava/util/List;Z)V
    .locals 0
    .param p3, "localSide"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxFtpBrowser$Row;",
            ">;Z)V"
        }
    .end annotation

    .line 880
    .local p2, "rows":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpBrowser$Row;>;"
    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->this$0:Lcom/termux/app/ux/UxFtpBrowser;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 881
    iput-object p2, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->mRows:Ljava/util/List;

    .line 882
    iput-boolean p3, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->mLocalSide:Z

    .line 883
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 885
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->mRows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1
    .param p1, "position"    # I

    .line 887
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->mRows:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2
    .param p1, "position"    # I

    .line 889
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 11
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .line 893
    move-object v0, p2

    .line 894
    .local v0, "view":Landroid/view/View;
    if-nez v0, :cond_0

    .line 895
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->this$0:Lcom/termux/app/ux/UxFtpBrowser;

    invoke-static {v1}, Lcom/termux/app/ux/UxFtpBrowser;->access$000(Lcom/termux/app/ux/UxFtpBrowser;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/termux/R$layout;->ux_item_pane:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 897
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->mRows:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 898
    .local v1, "row":Lcom/termux/app/ux/UxFtpBrowser$Row;
    sget v2, Lcom/termux/R$id;->ux_pane_icon:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 899
    .local v2, "icon":Landroid/widget/ImageView;
    sget v3, Lcom/termux/R$id;->ux_pane_name:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 900
    .local v3, "name":Landroid/widget/TextView;
    sget v4, Lcom/termux/R$id;->ux_pane_meta:I

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 902
    .local v4, "meta":Landroid/widget/TextView;
    iget-object v5, v1, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    iget-boolean v6, v1, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    invoke-static {v5, v6}, Lcom/termux/app/ux/UxFileTypes;->kindOf(Ljava/lang/String;Z)Lcom/termux/app/ux/UxFileTypes$Kind;

    move-result-object v5

    .line 903
    .local v5, "kind":Lcom/termux/app/ux/UxFileTypes$Kind;
    invoke-static {v5}, Lcom/termux/app/ux/UxFileTypes;->iconRes(Lcom/termux/app/ux/UxFileTypes$Kind;)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 904
    iget-object v6, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->this$0:Lcom/termux/app/ux/UxFtpBrowser;

    .line 905
    invoke-static {v6}, Lcom/termux/app/ux/UxFtpBrowser;->access$000(Lcom/termux/app/ux/UxFtpBrowser;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object v6

    invoke-static {v5}, Lcom/termux/app/ux/UxFileTypes;->colorRes(Lcom/termux/app/ux/UxFileTypes$Kind;)I

    move-result v7

    invoke-static {v6, v7}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v6

    .line 904
    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 907
    iget-object v6, v1, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 909
    iget-wide v6, v1, Lcom/termux/app/ux/UxFtpBrowser$Row;->modified:J

    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-lez v10, :cond_1

    .line 910
    new-instance v6, Ljava/text/SimpleDateFormat;

    const-string v7, "MM-dd HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v7, Ljava/util/Date;

    iget-wide v8, v1, Lcom/termux/app/ux/UxFtpBrowser$Row;->modified:J

    invoke-direct {v7, v8, v9}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v6, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    .line 911
    :cond_1
    const-string v6, ""

    :goto_0
    nop

    .line 912
    .local v6, "time":Ljava/lang/String;
    iget-boolean v7, v1, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    if-eqz v7, :cond_2

    .line 913
    const-string v7, "\u6587\u4ef6\u5939"

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 914
    :cond_2
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 915
    iget-wide v7, v1, Lcom/termux/app/ux/UxFtpBrowser$Row;->size:J

    invoke-static {v7, v8}, Lcom/termux/app/ux/UxFtpBrowser;->access$100(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 917
    :cond_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v8, v1, Lcom/termux/app/ux/UxFtpBrowser$Row;->size:J

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxFtpBrowser;->access$100(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u00b7 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 920
    :goto_1
    iget-boolean v7, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->mLocalSide:Z

    if-eqz v7, :cond_4

    iget-object v7, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->this$0:Lcom/termux/app/ux/UxFtpBrowser;

    invoke-static {v7}, Lcom/termux/app/ux/UxFtpBrowser;->access$200(Lcom/termux/app/ux/UxFtpBrowser;)Lcom/termux/app/ux/UxFtpBrowser$Row;

    move-result-object v7

    goto :goto_2

    :cond_4
    iget-object v7, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->this$0:Lcom/termux/app/ux/UxFtpBrowser;

    invoke-static {v7}, Lcom/termux/app/ux/UxFtpBrowser;->access$300(Lcom/termux/app/ux/UxFtpBrowser;)Lcom/termux/app/ux/UxFtpBrowser$Row;

    move-result-object v7

    .line 921
    .local v7, "selected":Lcom/termux/app/ux/UxFtpBrowser$Row;
    :goto_2
    iget-object v8, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->this$0:Lcom/termux/app/ux/UxFtpBrowser;

    if-ne v1, v7, :cond_5

    invoke-static {v8}, Lcom/termux/app/ux/UxFtpBrowser;->access$400(Lcom/termux/app/ux/UxFtpBrowser;)I

    move-result v8

    goto :goto_3

    :cond_5
    invoke-static {v8}, Lcom/termux/app/ux/UxFtpBrowser;->access$500(Lcom/termux/app/ux/UxFtpBrowser;)I

    move-result v8

    :goto_3
    invoke-virtual {v0, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 926
    const/4 v8, 0x1

    invoke-virtual {v0, v8}, Landroid/view/View;->setClickable(Z)V

    .line 927
    new-instance v8, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v8, p0, v1}, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    invoke-virtual {v0, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 931
    new-instance v8, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v8, p0, v1}, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    invoke-virtual {v0, v8}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 937
    return-object v0
.end method

.method synthetic lambda$getView$0$com-termux-app-ux-UxFtpBrowser$PaneAdapter(Lcom/termux/app/ux/UxFtpBrowser$Row;Landroid/view/View;)V
    .locals 1
    .param p1, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;
    .param p2, "v"    # Landroid/view/View;

    .line 928
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->mLocalSide:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->this$0:Lcom/termux/app/ux/UxFtpBrowser;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxFtpBrowser;->access$800(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    goto :goto_0

    .line 929
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->this$0:Lcom/termux/app/ux/UxFtpBrowser;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxFtpBrowser;->access$900(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    .line 930
    :goto_0
    return-void
.end method

.method synthetic lambda$getView$1$com-termux-app-ux-UxFtpBrowser$PaneAdapter(Lcom/termux/app/ux/UxFtpBrowser$Row;Landroid/view/View;)Z
    .locals 1
    .param p1, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;
    .param p2, "v"    # Landroid/view/View;

    .line 932
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->mLocalSide:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->this$0:Lcom/termux/app/ux/UxFtpBrowser;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxFtpBrowser;->access$600(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    goto :goto_0

    .line 933
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->this$0:Lcom/termux/app/ux/UxFtpBrowser;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxFtpBrowser;->access$700(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    .line 934
    :goto_0
    const/4 v0, 0x1

    return v0
.end method
