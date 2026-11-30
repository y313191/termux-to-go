.class Lcom/termux/app/ux/UxFilesView$23;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->sortDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;

.field final synthetic val$hidden:[Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;[Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1387
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$23;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$23;->val$hidden:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 1389
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$23;->val$hidden:[Z

    const/4 v0, 0x0

    aput-boolean p2, p1, v0

    .line 1390
    return-void
.end method
