.class final Lcom/termux/app/ux/UxFtpClient$Reply;
.super Ljava/lang/Object;
.source "UxFtpClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxFtpClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Reply"
.end annotation


# instance fields
.field final code:I

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .locals 0
    .param p1, "code"    # I
    .param p2, "text"    # Ljava/lang/String;

    .line 676
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 677
    iput p1, p0, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    .line 678
    iput-object p2, p0, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    .line 679
    return-void
.end method
