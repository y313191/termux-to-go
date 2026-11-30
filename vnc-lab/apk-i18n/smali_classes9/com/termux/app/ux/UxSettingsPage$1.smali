.class Lcom/termux/app/ux/UxSettingsPage$1;
.super Ljava/lang/Object;
.source "UxSettingsPage.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSettingsPage;->onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSettingsPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSettingsPage;)V
    .locals 0
    .param p1, "this$0"    # Lcom/termux/app/ux/UxSettingsPage;

    .line 73
    iput-object p1, p0, Lcom/termux/app/ux/UxSettingsPage$1;->this$0:Lcom/termux/app/ux/UxSettingsPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 7
    .param p1, "seekBar"    # Landroid/widget/SeekBar;
    .param p2, "progress"    # I
    .param p3, "fromUser"    # Z

    .line 76
    add-int/lit8 v0, p2, 0x8

    .line 77
    .local v0, "size":I
    iget-object v1, p0, Lcom/termux/app/ux/UxSettingsPage$1;->this$0:Lcom/termux/app/ux/UxSettingsPage;

    invoke-static {v1}, Lcom/termux/app/ux/UxSettingsPage;->access$000(Lcom/termux/app/ux/UxSettingsPage;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxSettingsPage$1;->this$0:Lcom/termux/app/ux/UxSettingsPage;

    iget-object v2, v2, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v3, Lcom/termux/R$string;->ux_settings_font_size_value:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v4, v5, v6

    invoke-virtual {v2, v3, v5}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .line 82
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 3
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .line 86
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage$1;->this$0:Lcom/termux/app/ux/UxSettingsPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxSettingsPage;->access$100(Lcom/termux/app/ux/UxSettingsPage;)Lcom/termux/app/ux/UxPrefs;

    move-result-object v0

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    add-int/lit8 v1, v1, 0x8

    const-string v2, "term_font_size"

    invoke-virtual {v0, v2, v1}, Lcom/termux/app/ux/UxPrefs;->putInt(Ljava/lang/String;I)V

    .line 87
    iget-object v0, p0, Lcom/termux/app/ux/UxSettingsPage$1;->this$0:Lcom/termux/app/ux/UxSettingsPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxSettingsPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->applyTerminalAppearance()V

    .line 88
    return-void
.end method
