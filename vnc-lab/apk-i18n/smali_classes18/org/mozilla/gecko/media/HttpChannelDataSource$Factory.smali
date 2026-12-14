.class public final Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;
.super Ljava/lang/Object;
.source "HttpChannelDataSource.java"

# interfaces
.implements Landroidx/media3/datasource/HttpDataSource$Factory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/HttpChannelDataSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Factory"
.end annotation


# instance fields
.field private final mChannelProvider:Lorg/mozilla/gecko/media/HttpChannelDataSource$ChannelProvider;

.field private mContentTypePredicate:Lcom/google/common/base/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/base/Predicate<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mDefaultRequestProperties:Landroidx/media3/datasource/HttpDataSource$RequestProperties;

.field private mTransferListener:Landroidx/media3/datasource/TransferListener;

.field private mUserAgent:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/media/HttpChannelDataSource$ChannelProvider;)V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;->mChannelProvider:Lorg/mozilla/gecko/media/HttpChannelDataSource$ChannelProvider;

    .line 61
    new-instance p1, Landroidx/media3/datasource/HttpDataSource$RequestProperties;

    invoke-direct {p1}, Landroidx/media3/datasource/HttpDataSource$RequestProperties;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;->mDefaultRequestProperties:Landroidx/media3/datasource/HttpDataSource$RequestProperties;

    .line 62
    return-void
.end method


# virtual methods
.method public bridge synthetic createDataSource()Landroidx/media3/datasource/DataSource;
    .locals 1

    .line 50
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;->createDataSource()Landroidx/media3/datasource/HttpDataSource;

    move-result-object v0

    return-object v0
.end method

.method public createDataSource()Landroidx/media3/datasource/HttpDataSource;
    .locals 7

    .line 87
    new-instance v6, Lorg/mozilla/gecko/media/HttpChannelDataSource;

    iget-object v1, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;->mChannelProvider:Lorg/mozilla/gecko/media/HttpChannelDataSource$ChannelProvider;

    iget-object v2, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;->mUserAgent:Ljava/lang/String;

    iget-object v3, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;->mDefaultRequestProperties:Landroidx/media3/datasource/HttpDataSource$RequestProperties;

    iget-object v4, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;->mContentTypePredicate:Lcom/google/common/base/Predicate;

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/gecko/media/HttpChannelDataSource;-><init>(Lorg/mozilla/gecko/media/HttpChannelDataSource$ChannelProvider;Ljava/lang/String;Landroidx/media3/datasource/HttpDataSource$RequestProperties;Lcom/google/common/base/Predicate;Lorg/mozilla/gecko/media/HttpChannelDataSource-IA;)V

    .line 90
    iget-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;->mTransferListener:Landroidx/media3/datasource/TransferListener;

    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;->mTransferListener:Landroidx/media3/datasource/TransferListener;

    invoke-virtual {v6, v0}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->addTransferListener(Landroidx/media3/datasource/TransferListener;)V

    .line 93
    :cond_0
    return-object v6
.end method

.method public setContentTypePredicate(Lcom/google/common/base/Predicate;)Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/base/Predicate<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;"
        }
    .end annotation

    .line 76
    iput-object p1, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;->mContentTypePredicate:Lcom/google/common/base/Predicate;

    .line 77
    return-object p0
.end method

.method public bridge synthetic setDefaultRequestProperties(Ljava/util/Map;)Landroidx/media3/datasource/HttpDataSource$Factory;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 50
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;->setDefaultRequestProperties(Ljava/util/Map;)Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;

    move-result-object p1

    return-object p1
.end method

.method public setDefaultRequestProperties(Ljava/util/Map;)Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;"
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;->mDefaultRequestProperties:Landroidx/media3/datasource/HttpDataSource$RequestProperties;

    invoke-virtual {v0, p1}, Landroidx/media3/datasource/HttpDataSource$RequestProperties;->clearAndSet(Ljava/util/Map;)V

    .line 67
    return-object p0
.end method

.method public setTransferListener(Landroidx/media3/datasource/TransferListener;)Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;
    .locals 0

    .line 81
    iput-object p1, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;->mTransferListener:Landroidx/media3/datasource/TransferListener;

    .line 82
    return-object p0
.end method

.method public setUserAgent(Ljava/lang/String;)Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;
    .locals 0

    .line 71
    iput-object p1, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;->mUserAgent:Ljava/lang/String;

    .line 72
    return-object p0
.end method
