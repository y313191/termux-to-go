.class Lcom/termux/app/ux/UxFilesView$13;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->applyFilter(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/termux/app/ux/UxFilesView$Entry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;

.field final synthetic val$asc:Z

.field final synthetic val$key:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 904
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$13;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput p2, p0, Lcom/termux/app/ux/UxFilesView$13;->val$key:I

    iput-boolean p3, p0, Lcom/termux/app/ux/UxFilesView$13;->val$asc:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/termux/app/ux/UxFilesView$Entry;Lcom/termux/app/ux/UxFilesView$Entry;)I
    .locals 3

    .line 906
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    iget-boolean v1, p2, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1

    .line 907
    iget-boolean p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-eqz p1, :cond_0

    const/4 v2, -0x1

    :cond_0
    return v2

    .line 910
    :cond_1
    iget v0, p0, Lcom/termux/app/ux/UxFilesView$13;->val$key:I

    if-ne v0, v2, :cond_2

    .line 911
    iget-wide v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->size:J

    iget-wide p1, p2, Lcom/termux/app/ux/UxFilesView$Entry;->size:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    goto :goto_0

    .line 912
    :cond_2
    iget v0, p0, Lcom/termux/app/ux/UxFilesView$13;->val$key:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 913
    iget-wide v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->mtime:J

    iget-wide p1, p2, Lcom/termux/app/ux/UxFilesView$Entry;->mtime:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    goto :goto_0

    .line 915
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$13;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$2500(Lcom/termux/app/ux/UxFilesView;)Ljava/text/Collator;

    move-result-object v0

    iget-object v1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    iget-object v2, p2, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 916
    if-nez v0, :cond_4

    .line 917
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    iget-object p2, p2, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    .line 916
    :cond_4
    move p1, v0

    .line 920
    :goto_0
    iget-boolean p2, p0, Lcom/termux/app/ux/UxFilesView$13;->val$asc:Z

    if-eqz p2, :cond_5

    goto :goto_1

    :cond_5
    neg-int p1, p1

    :goto_1
    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 904
    check-cast p1, Lcom/termux/app/ux/UxFilesView$Entry;

    check-cast p2, Lcom/termux/app/ux/UxFilesView$Entry;

    invoke-virtual {p0, p1, p2}, Lcom/termux/app/ux/UxFilesView$13;->compare(Lcom/termux/app/ux/UxFilesView$Entry;Lcom/termux/app/ux/UxFilesView$Entry;)I

    move-result p1

    return p1
.end method
