.class public Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;
.super Ljava/lang/Object;
.source "IntentUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/IntentUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ContentMetaData"
.end annotation


# instance fields
.field public final displayName:Ljava/lang/String;

.field public final filePath:Ljava/lang/String;

.field public final lastModified:J

.field public final mimeType:Ljava/lang/String;

.field public final relativePath:Ljava/lang/String;

.field public final size:J

.field public final uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;JJ)V
    .locals 0

    .line 237
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 238
    if-nez p1, :cond_0

    .line 239
    const-string p1, ""

    iput-object p1, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->filePath:Ljava/lang/String;

    goto :goto_0

    .line 241
    :cond_0
    iput-object p1, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->filePath:Ljava/lang/String;

    .line 243
    :goto_0
    iput-object p3, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->uri:Landroid/net/Uri;

    .line 244
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->relativePath:Ljava/lang/String;

    .line 245
    iput-object p4, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->displayName:Ljava/lang/String;

    .line 246
    iput-object p5, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->mimeType:Ljava/lang/String;

    .line 247
    iput-wide p6, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->lastModified:J

    .line 248
    iput-wide p8, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->size:J

    .line 249
    return-void
.end method


# virtual methods
.method public toGeckoBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 4

    .line 253
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 256
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-ge v1, v2, :cond_0

    .line 257
    const-string v1, "filePath"

    iget-object v2, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->filePath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->uri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "uri"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    const-string v1, "relativePath"

    iget-object v2, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->relativePath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    const-string v1, "name"

    iget-object v2, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->displayName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    const-string v1, "type"

    iget-object v2, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->mimeType:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    const-string v1, "lastModified"

    iget-wide v2, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->lastModified:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->putLong(Ljava/lang/String;J)V

    .line 264
    const-string v1, "size"

    iget-wide v2, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->size:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->putLong(Ljava/lang/String;J)V

    .line 266
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 271
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 272
    iget-object v1, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->filePath:Ljava/lang/String;

    const-string v2, ""

    if-eq v1, v2, :cond_0

    .line 273
    const-string v1, "filePath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->filePath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    :cond_0
    const-string v1, "uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->uri:Landroid/net/Uri;

    .line 276
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 277
    const-string v2, ", relativePath="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->relativePath:Ljava/lang/String;

    .line 278
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 279
    const-string v2, ", displayName="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->displayName:Ljava/lang/String;

    .line 280
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 281
    const-string v2, ", mimeType="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->mimeType:Ljava/lang/String;

    .line 282
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 283
    const-string v2, ", lastModified="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->lastModified:J

    .line 284
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 285
    const-string v2, ", size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->size:J

    .line 286
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 287
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
