.class public Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;
.super Ljava/lang/Object;
.source "GeckoDragAndDrop.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoDragAndDrop;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DropData"
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field public final mimeType:Ljava/lang/String;

.field public final text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        skip = true
    .end annotation

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    const-string v0, "application/x-moz-draganddrop"

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;->mimeType:Ljava/lang/String;

    .line 84
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;->text:Ljava/lang/String;

    .line 85
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        skip = true
    .end annotation

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;->mimeType:Ljava/lang/String;

    .line 90
    const-string p1, ""

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;->text:Ljava/lang/String;

    .line 91
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        skip = true
    .end annotation

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;->mimeType:Ljava/lang/String;

    .line 96
    iput-object p2, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;->text:Ljava/lang/String;

    .line 97
    return-void
.end method
