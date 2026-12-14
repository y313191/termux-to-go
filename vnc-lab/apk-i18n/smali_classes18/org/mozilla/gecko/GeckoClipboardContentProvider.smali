.class public final Lorg/mozilla/gecko/GeckoClipboardContentProvider;
.super Landroid/content/ContentProvider;
.source "GeckoClipboardContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;,
        Lorg/mozilla/gecko/GeckoClipboardContentProvider$Payload;,
        Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;
    }
.end annotation


# static fields
.field private static final AUTHORITY_SUFFIX:Ljava/lang/String; = ".clipboard"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoClipboardCP"

.field private static final sCommittedSessions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;",
            ">;"
        }
    .end annotation
.end field

.field private static final sLock:Ljava/lang/Object;

.field private static final sNextSessionId:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final sOpenSessions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 92
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x1

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sNextSessionId:Ljava/util/concurrent/atomic/AtomicLong;

    .line 94
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sCommittedSessions:Ljava/util/Map;

    .line 96
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sOpenSessions:Ljava/util/Map;

    .line 97
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method

.method static addPayload(JLjava/lang/String;[B)V
    .locals 3

    .line 130
    sget-object v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 131
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sOpenSessions:Ljava/util/Map;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;

    .line 132
    if-nez v1, :cond_0

    .line 133
    const-string p2, "GeckoClipboardCP"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addPayload: no open session for id "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    monitor-exit v0

    return-void

    .line 136
    :cond_0
    iget-object p0, v1, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;->mPayloads:Ljava/util/List;

    new-instance p1, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Payload;

    invoke-direct {p1, p2, p3}, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Payload;-><init>(Ljava/lang/String;[B)V

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 137
    monitor-exit v0

    .line 138
    return-void

    .line 137
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static buildAuthority(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".clipboard"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static buildItemUri(Ljava/lang/String;JI)Landroid/net/Uri;
    .locals 2

    .line 240
    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    .line 241
    const-string v1, "content"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 242
    invoke-virtual {v0, p0}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    .line 243
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    .line 244
    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    .line 245
    invoke-virtual {p0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p0

    .line 240
    return-object p0
.end method

.method private static commitSessionToClipData(Landroid/content/Context;JLjava/lang/CharSequence;Ljava/lang/String;)Landroid/content/ClipData;
    .locals 8

    .line 156
    sget-object v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 157
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sOpenSessions:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;

    .line 158
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 159
    const-string p0, "GeckoClipboardCP"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "commitSession: no open session for id "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    monitor-exit v0

    return-object v2

    .line 162
    :cond_0
    iget-object v3, v1, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;->mPayloads:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 163
    const-string p0, "GeckoClipboardCP"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "commitSession: session has no payloads, id "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    monitor-exit v0

    return-object v2

    .line 169
    :cond_1
    sget-object p1, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sCommittedSessions:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 172
    sget-object p1, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sCommittedSessions:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 174
    :cond_2
    sget-object p1, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sCommittedSessions:Ljava/util/Map;

    iget-wide v3, v1, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;->mId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {p1, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 177
    const/4 p1, 0x1

    const/4 p2, 0x0

    if-eqz p3, :cond_3

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_3

    move v0, p1

    goto :goto_0

    :cond_3
    move v0, p2

    .line 178
    :goto_0
    if-eqz p4, :cond_4

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_4

    move v3, p1

    goto :goto_1

    :cond_4
    move v3, p2

    .line 180
    :goto_1
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 181
    if-eqz v0, :cond_5

    .line 182
    const-string v5, "text/plain"

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 184
    :cond_5
    if-eqz v3, :cond_6

    .line 185
    const-string v5, "text/html"

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 187
    :cond_6
    iget-object v5, v1, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;->mPayloads:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Payload;

    .line 188
    iget-object v6, v6, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Payload;->mMimeType:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 189
    goto :goto_2

    .line 191
    :cond_7
    new-instance v5, Landroid/content/ClipDescription;

    const-string v6, "gecko-clipboard"

    new-array v7, p2, [Ljava/lang/String;

    .line 192
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    invoke-direct {v5, v6, v4}, Landroid/content/ClipDescription;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;)V

    .line 200
    if-eqz v0, :cond_8

    goto :goto_3

    :cond_8
    const-string p3, ""

    .line 201
    :goto_3
    if-eqz v3, :cond_9

    goto :goto_4

    :cond_9
    move-object p4, v2

    .line 202
    :goto_4
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->buildAuthority(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 203
    iget-wide v3, v1, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;->mId:J

    invoke-static {p0, v3, v4, p2}, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->buildItemUri(Ljava/lang/String;JI)Landroid/net/Uri;

    move-result-object p2

    .line 204
    new-instance v0, Landroid/content/ClipData$Item;

    move-object v3, v2

    check-cast v3, Landroid/content/Intent;

    invoke-direct {v0, p3, p4, v2, p2}, Landroid/content/ClipData$Item;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;Landroid/content/Intent;Landroid/net/Uri;)V

    .line 205
    new-instance p2, Landroid/content/ClipData;

    invoke-direct {p2, v5, v0}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    .line 206
    nop

    :goto_5
    iget-object p3, v1, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;->mPayloads:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ge p1, p3, :cond_a

    .line 207
    iget-wide p3, v1, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;->mId:J

    invoke-static {p0, p3, p4, p1}, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->buildItemUri(Ljava/lang/String;JI)Landroid/net/Uri;

    move-result-object p3

    .line 208
    new-instance p4, Landroid/content/ClipData$Item;

    invoke-direct {p4, p3}, Landroid/content/ClipData$Item;-><init>(Landroid/net/Uri;)V

    invoke-virtual {p2, p4}, Landroid/content/ClipData;->addItem(Landroid/content/ClipData$Item;)V

    .line 206
    add-int/lit8 p1, p1, 0x1

    goto :goto_5

    .line 210
    :cond_a
    return-object p2

    .line 175
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static commitSessionToClipboard(Landroid/content/Context;JLjava/lang/CharSequence;Ljava/lang/String;Z)Z
    .locals 1

    .line 224
    sget-object v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 225
    :try_start_0
    invoke-static {p0, p1, p2, p3, p4}, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->commitSessionToClipData(Landroid/content/Context;JLjava/lang/CharSequence;Ljava/lang/String;)Landroid/content/ClipData;

    move-result-object p3

    .line 226
    if-eqz p3, :cond_0

    .line 227
    invoke-static {p0, p3, p5}, Lorg/mozilla/gecko/Clipboard;->setData(Landroid/content/Context;Landroid/content/ClipData;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 228
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 232
    :cond_0
    sget-object p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sOpenSessions:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-interface {p0, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    sget-object p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sCommittedSessions:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 235
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method static synthetic lambda$openAssetFile$0([Landroid/os/ParcelFileDescriptor;[B)V
    .locals 2

    .line 364
    :try_start_0
    new-instance v0, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;

    const/4 v1, 0x1

    aget-object p0, p0, v1

    invoke-direct {v0, p0}, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 365
    :try_start_1
    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 366
    :try_start_2
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 368
    goto :goto_1

    .line 364
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 366
    :catch_0
    move-exception p0

    .line 367
    const-string p1, "GeckoClipboardCP"

    const-string v0, "Failed to write payload to pipe"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 369
    :goto_1
    return-void
.end method

.method private static mimeMatches(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    .line 326
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 327
    return v1

    .line 329
    :cond_0
    const-string v0, "*/*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 330
    return v1

    .line 333
    :cond_1
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 334
    const/4 v2, 0x0

    if-lez v0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x2

    if-ne v0, v3, :cond_3

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x2a

    if-eq v1, v3, :cond_2

    goto :goto_0

    .line 337
    :cond_2
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 335
    :cond_3
    :goto_0
    return v2
.end method

.method static onPrimaryClipChanged(Landroid/content/Context;)V
    .locals 4

    .line 64
    sget-object v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 65
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sCommittedSessions:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 66
    monitor-exit v0

    return-void

    .line 68
    :cond_0
    const-string v1, "clipboard"

    .line 69
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    .line 70
    nop

    .line 71
    invoke-virtual {v1}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    .line 73
    :try_start_1
    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 78
    goto :goto_0

    .line 74
    :catch_0
    move-exception v1

    .line 77
    :try_start_2
    const-string v2, "GeckoClipboardCP"

    const-string v3, "onPrimaryClipChanged: getPrimaryClip failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 80
    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->buildAuthority(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 81
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    .line 85
    :cond_2
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v1

    .line 86
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    .line 87
    :cond_3
    sget-object p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sCommittedSessions:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 89
    :cond_4
    monitor-exit v0

    .line 90
    return-void

    .line 82
    :cond_5
    :goto_1
    sget-object p0, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sCommittedSessions:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 83
    monitor-exit v0

    return-void

    .line 89
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method static openSession()J
    .locals 6

    .line 120
    sget-object v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sNextSessionId:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide v0

    .line 121
    sget-object v2, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sLock:Ljava/lang/Object;

    monitor-enter v2

    .line 122
    :try_start_0
    sget-object v3, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sOpenSessions:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    new-instance v5, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;

    invoke-direct {v5, v0, v1}, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;-><init>(J)V

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    monitor-exit v2

    .line 124
    return-wide v0

    .line 123
    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private static resolveUri(Landroid/net/Uri;)Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;
    .locals 5

    .line 250
    invoke-virtual {p0}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p0

    .line 251
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 257
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 258
    const/4 v3, 0x1

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 261
    nop

    .line 262
    sget-object v3, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sLock:Ljava/lang/Object;

    monitor-enter v3

    .line 263
    :try_start_1
    sget-object v4, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->sCommittedSessions:Ljava/util/Map;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;

    .line 264
    if-nez v1, :cond_1

    .line 265
    monitor-exit v3

    return-object v0

    .line 267
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;

    invoke-direct {v0, v1, p0}, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;-><init>(Lorg/mozilla/gecko/GeckoClipboardContentProvider$Session;I)V

    monitor-exit v3

    return-object v0

    .line 268
    :catchall_0
    move-exception p0

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 259
    :catch_0
    move-exception p0

    .line 260
    return-object v0

    .line 252
    :cond_2
    :goto_0
    return-object v0
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 0

    .line 406
    const/4 p1, 0x0

    return-object p1
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    .line 401
    const/4 p1, 0x0

    return p1
.end method

.method public getStreamTypes(Landroid/net/Uri;Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    .line 310
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->resolveUri(Landroid/net/Uri;)Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;

    move-result-object p1

    .line 311
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 312
    return-object v0

    .line 314
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;->mimeType()Ljava/lang/String;

    move-result-object p1

    .line 315
    if-nez p1, :cond_1

    .line 316
    return-object v0

    .line 319
    :cond_1
    if-eqz p2, :cond_2

    invoke-static {p2, p1}, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->mimeMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 320
    return-object v0

    .line 322
    :cond_2
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    .line 304
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->resolveUri(Landroid/net/Uri;)Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;

    move-result-object p1

    .line 305
    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;->mimeType()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 0

    .line 387
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()Z
    .locals 1

    .line 299
    const/4 v0, 0x1

    return v0
.end method

.method public openAssetFile(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 343
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->resolveUri(Landroid/net/Uri;)Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;

    move-result-object p2

    .line 344
    if-eqz p2, :cond_1

    .line 347
    invoke-virtual {p2}, Lorg/mozilla/gecko/GeckoClipboardContentProvider$SessionItem;->bytes()[B

    move-result-object p2

    .line 348
    if-eqz p2, :cond_0

    .line 355
    :try_start_0
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 361
    nop

    .line 362
    new-instance v0, Lorg/mozilla/gecko/GeckoClipboardContentProvider$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p2}, Lorg/mozilla/gecko/GeckoClipboardContentProvider$$ExternalSyntheticLambda0;-><init>([Landroid/os/ParcelFileDescriptor;[B)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->postToBackgroundThread(Ljava/lang/Runnable;)V

    .line 370
    new-instance v0, Landroid/content/res/AssetFileDescriptor;

    const/4 v1, 0x0

    aget-object v2, p1, v1

    array-length p1, p2

    int-to-long v5, p1

    const-wide/16 v3, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Landroid/content/res/AssetFileDescriptor;-><init>(Landroid/os/ParcelFileDescriptor;JJ)V

    return-object v0

    .line 356
    :catch_0
    move-exception p2

    .line 357
    new-instance v0, Ljava/io/FileNotFoundException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to create pipe for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    .line 359
    invoke-virtual {v0, p2}, Ljava/io/FileNotFoundException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 360
    throw v0

    .line 349
    :cond_0
    new-instance p2, Ljava/io/FileNotFoundException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "No bytes for URI: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 345
    :cond_1
    new-instance p2, Ljava/io/FileNotFoundException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown URI: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 0

    .line 382
    const/4 p1, 0x0

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    .line 396
    const/4 p1, 0x0

    return p1
.end method
