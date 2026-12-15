.class public final Lcom/termux/app/ux/UxDialog$Opts;
.super Ljava/lang/Object;
.source "UxDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Opts"
.end annotation


# instance fields
.field public negative:Ljava/lang/String;

.field public neutral:Ljava/lang/String;

.field public neutralAsLink:Z

.field public onNegative:Landroid/content/DialogInterface$OnClickListener;

.field public onNeutral:Landroid/content/DialogInterface$OnClickListener;

.field public onPositive:Landroid/content/DialogInterface$OnClickListener;

.field public positive:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    const-string v0, "\u786e\u5b9a"

    iput-object v0, p0, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    .line 41
    const-string v0, "\u53d6\u6d88"

    iput-object v0, p0, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    .line 42
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxDialog$Opts;->neutral:Ljava/lang/String;

    .line 43
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxDialog$Opts;->neutralAsLink:Z

    .line 49
    return-void
.end method
