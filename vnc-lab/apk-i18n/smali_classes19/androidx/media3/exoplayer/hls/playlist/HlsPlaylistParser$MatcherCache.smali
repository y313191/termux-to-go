.class final Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
.super Ljava/util/LinkedHashMap;
.source "HlsPlaylistParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MatcherCache"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Ljava/util/regex/Pattern;",
        "Ljava/util/regex/Matcher;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 1883
    const/high16 v0, 0x3f400000    # 0.75f

    const/4 v1, 0x1

    const/16 v2, 0x10

    invoke-direct {p0, v2, v0, v1}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    .line 1884
    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$1;)V
    .locals 0
    .param p1, "x0"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$1;

    .line 1881
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;-><init>()V

    return-void
.end method

.method static synthetic access$100(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;Ljava/util/regex/Pattern;Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    .param p1, "x1"    # Ljava/util/regex/Pattern;
    .param p2, "x2"    # Ljava/lang/CharSequence;

    .line 1881
    invoke-direct {p0, p1, p2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;->obtainMatcher(Ljava/util/regex/Pattern;Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    return-object v0
.end method

.method private obtainMatcher(Ljava/util/regex/Pattern;Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    .locals 1
    .param p1, "pattern"    # Ljava/util/regex/Pattern;
    .param p2, "input"    # Ljava/lang/CharSequence;

    .line 1899
    invoke-virtual {p0, p1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/regex/Matcher;

    .line 1900
    .local v0, "matcher":Ljava/util/regex/Matcher;
    if-nez v0, :cond_0

    .line 1901
    invoke-virtual {p1, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 1902
    invoke-virtual {p0, p1, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1904
    :cond_0
    invoke-virtual {v0, p2}, Ljava/util/regex/Matcher;->reset(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 1906
    :goto_0
    return-object v0
.end method


# virtual methods
.method protected removeEldestEntry(Ljava/util/Map$Entry;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/util/regex/Pattern;",
            "Ljava/util/regex/Matcher;",
            ">;)Z"
        }
    .end annotation

    .line 1888
    .local p1, "eldest":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/util/regex/Pattern;Ljava/util/regex/Matcher;>;"
    invoke-virtual {p0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;->size()I

    move-result v0

    const/16 v1, 0x20

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
