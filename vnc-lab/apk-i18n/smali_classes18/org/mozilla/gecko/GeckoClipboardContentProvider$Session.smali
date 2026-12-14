.class final Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;
.super Ljava/lang/Object;
.source "GeckoClipboardContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoClipboardContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Session"
.end annotation


# instance fields
.field final mId:J

.field final mPayloads:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/gecko/GeckoClipboardContentProvider$Payload;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(J)V
    .locals 1

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;->mPayloads:Ljava/util/List;

    .line 104
    iput-wide p1, p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;->mId:J

    .line 105
    return-void
.end method
