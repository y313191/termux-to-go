.class final Lorg/mozilla/gecko/media/Codec$Output;
.super Ljava/lang/Object;
.source "Codec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/Codec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Output"
.end annotation


# instance fields
.field public final index:I

.field public final sample:Lorg/mozilla/gecko/media/Sample;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/media/Sample;I)V
    .locals 0

    .line 239
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 240
    iput-object p1, p0, Lorg/mozilla/gecko/media/Codec$Output;->sample:Lorg/mozilla/gecko/media/Sample;

    .line 241
    iput p2, p0, Lorg/mozilla/gecko/media/Codec$Output;->index:I

    .line 242
    return-void
.end method
