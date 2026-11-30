.class Lcom/termux/app/ux/UxFilesPage$23;
.super Ljava/lang/Object;
.source "UxFilesPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesPage;->overflowMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesPage;)V
    .locals 0

    .line 1322
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage$23;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    if-eqz p2, :cond_5

    const/4 p1, 0x1

    if-eq p2, p1, :cond_4

    const/4 v0, 0x2

    if-eq p2, v0, :cond_1

    const/4 p1, 0x3

    if-eq p2, p1, :cond_0

    .line 1349
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$23;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesPage;->access$2700(Lcom/termux/app/ux/UxFilesPage;)V

    return-void

    .line 1346
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$23;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesPage;->access$3800(Lcom/termux/app/ux/UxFilesPage;)V

    return-void

    .line 1334
    :cond_1
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesPage$23;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p2}, Lcom/termux/app/ux/UxFilesPage;->access$2500(Lcom/termux/app/ux/UxFilesPage;)I

    move-result v0

    if-ne v0, p1, :cond_2

    const/4 p1, 0x0

    :cond_2
    invoke-static {p2, p1}, Lcom/termux/app/ux/UxFilesPage;->access$2502(Lcom/termux/app/ux/UxFilesPage;I)I

    .line 1335
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$23;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesPage;->access$2500(Lcom/termux/app/ux/UxFilesPage;)I

    move-result p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesPage;->access$3600(Lcom/termux/app/ux/UxFilesPage;I)Ljava/io/File;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesPage;->access$3502(Lcom/termux/app/ux/UxFilesPage;Ljava/io/File;)Ljava/io/File;

    .line 1336
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$23;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesPage;->access$3500(Lcom/termux/app/ux/UxFilesPage;)Ljava/io/File;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesPage;->access$502(Lcom/termux/app/ux/UxFilesPage;Ljava/io/File;)Ljava/io/File;

    .line 1337
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$23;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const-string p2, ""

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesPage;->access$802(Lcom/termux/app/ux/UxFilesPage;Ljava/lang/String;)Ljava/lang/String;

    .line 1338
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$23;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesPage;->access$1100(Lcom/termux/app/ux/UxFilesPage;)Landroid/widget/EditText;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1339
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$23;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesPage;->access$1100(Lcom/termux/app/ux/UxFilesPage;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1341
    :cond_3
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$23;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesPage;->access$3400(Lcom/termux/app/ux/UxFilesPage;)V

    .line 1342
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$23;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesPage;->access$3700(Lcom/termux/app/ux/UxFilesPage;)V

    .line 1343
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$23;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesPage;->access$200(Lcom/termux/app/ux/UxFilesPage;)V

    return-void

    .line 1329
    :cond_4
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesPage$23;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p2}, Lcom/termux/app/ux/UxFilesPage;->access$3300(Lcom/termux/app/ux/UxFilesPage;)Z

    move-result v0

    xor-int/2addr v0, p1

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxFilesPage;->access$3302(Lcom/termux/app/ux/UxFilesPage;Z)Z

    .line 1330
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesPage$23;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p2}, Lcom/termux/app/ux/UxFilesPage;->access$3400(Lcom/termux/app/ux/UxFilesPage;)V

    .line 1331
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesPage$23;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p2, p1}, Lcom/termux/app/ux/UxFilesPage;->access$1000(Lcom/termux/app/ux/UxFilesPage;Z)V

    return-void

    .line 1326
    :cond_5
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$23;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesPage;->access$100(Lcom/termux/app/ux/UxFilesPage;)V

    return-void
.end method
