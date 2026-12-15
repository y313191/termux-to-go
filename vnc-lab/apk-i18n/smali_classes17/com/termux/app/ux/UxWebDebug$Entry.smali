.class public final Lcom/termux/app/ux/UxWebDebug$Entry;
.super Ljava/lang/Object;
.source "UxWebDebug.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxWebDebug;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Entry"
.end annotation


# instance fields
.field public final level:Ljava/lang/String;

.field public final text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Entry;->level:Ljava/lang/String;

    .line 109
    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    iput-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Entry;->text:Ljava/lang/String;

    .line 110
    return-void
.end method
