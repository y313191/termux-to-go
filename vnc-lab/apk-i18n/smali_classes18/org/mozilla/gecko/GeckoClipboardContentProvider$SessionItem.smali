.class final Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;
.super Ljava/lang/Object;
.source "GeckoClipboardContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoClipboardContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SessionItem"
.end annotation


# instance fields
.field final mIndex:I

.field final mSession:Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;I)V
    .locals 0

    .line 275
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 276
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;->mSession:Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;

    .line 277
    iput p2, p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;->mIndex:I

    .line 278
    return-void
.end method


# virtual methods
.method bytes()[B
    .locals 2

    .line 288
    iget v0, p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;->mIndex:I

    if-ltz v0, :cond_1

    iget v0, p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;->mIndex:I

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;->mSession:Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;

    iget-object v1, v1, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;->mPayloads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 291
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;->mSession:Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;->mPayloads:Ljava/util/List;

    iget v1, p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;->mIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Payload;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Payload;->mBytes:[B

    return-object v0

    .line 289
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method mimeType()Ljava/lang/String;
    .locals 2

    .line 281
    iget v0, p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;->mIndex:I

    if-ltz v0, :cond_1

    iget v0, p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;->mIndex:I

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;->mSession:Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;

    iget-object v1, v1, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;->mPayloads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 284
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;->mSession:Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;->mPayloads:Ljava/util/List;

    iget v1, p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;->mIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Payload;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Payload;->mMimeType:Ljava/lang/String;

    return-object v0

    .line 282
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method
