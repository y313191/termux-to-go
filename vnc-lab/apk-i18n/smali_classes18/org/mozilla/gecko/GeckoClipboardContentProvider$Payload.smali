.class final Lorg/mozilla/gecko/GeckoClipboardContentProvider$Payload;
.super Ljava/lang/Object;
.source "GeckoClipboardContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoClipboardContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Payload"
.end annotation


# instance fields
.field final mBytes:[B

.field final mMimeType:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;[B)V
    .locals 0

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Payload;->mMimeType:Ljava/lang/String;

    .line 114
    iput-object p2, p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Payload;->mBytes:[B

    .line 115
    return-void
.end method
