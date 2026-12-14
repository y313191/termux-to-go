.class public final Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;
.super Ljava/lang/Object;
.source "HlsPlaylistParser.java"

# interfaces
.implements Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;,
        Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;,
        Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$DeltaUpdateException;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<",
        "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;",
        ">;"
    }
.end annotation


# static fields
.field private static final ATTR_CLOSED_CAPTIONS_NONE:Ljava/lang/String; = "CLOSED-CAPTIONS=NONE"

.field private static final ATTR_QUOTED_STRING_VALUE_PATTERN:Ljava/lang/String; = "\"((?:.|\u000c)+?)\""

.field private static final BOOLEAN_FALSE:Ljava/lang/String; = "NO"

.field private static final BOOLEAN_TRUE:Ljava/lang/String; = "YES"

.field private static final DATERANGE_CLASS_INTERSTITIALS:Ljava/lang/String; = "com.apple.hls.interstitial"

.field private static final KEYFORMAT_IDENTITY:Ljava/lang/String; = "identity"

.field private static final KEYFORMAT_PLAYREADY:Ljava/lang/String; = "com.microsoft.playready"

.field private static final KEYFORMAT_WIDEVINE_PSSH_BINARY:Ljava/lang/String; = "urn:uuid:edef8ba9-79d6-4ace-a3c8-27dcd51d21ed"

.field private static final KEYFORMAT_WIDEVINE_PSSH_JSON:Ljava/lang/String; = "com.widevine"

.field private static final LOG_TAG:Ljava/lang/String; = "HlsPlaylistParser"

.field private static final METHOD_AES_128:Ljava/lang/String; = "AES-128"

.field private static final METHOD_NONE:Ljava/lang/String; = "NONE"

.field private static final METHOD_SAMPLE_AES:Ljava/lang/String; = "SAMPLE-AES"

.field private static final METHOD_SAMPLE_AES_CENC:Ljava/lang/String; = "SAMPLE-AES-CENC"

.field private static final METHOD_SAMPLE_AES_CTR:Ljava/lang/String; = "SAMPLE-AES-CTR"

.field private static final PLAYLIST_HEADER:Ljava/lang/String; = "#EXTM3U"

.field private static final REGEX_ASSET_LIST_URI:Ljava/util/regex/Pattern;

.field private static final REGEX_ASSET_URI:Ljava/util/regex/Pattern;

.field private static final REGEX_ATTR_BYTERANGE:Ljava/util/regex/Pattern;

.field private static final REGEX_ATTR_DURATION:Ljava/util/regex/Pattern;

.field private static final REGEX_ATTR_DURATION_PREFIXED:Ljava/util/regex/Pattern;

.field private static final REGEX_AUDIO:Ljava/util/regex/Pattern;

.field private static final REGEX_AUTOSELECT:Ljava/util/regex/Pattern;

.field private static final REGEX_AVERAGE_BANDWIDTH:Ljava/util/regex/Pattern;

.field private static final REGEX_BANDWIDTH:Ljava/util/regex/Pattern;

.field private static final REGEX_BYTERANGE:Ljava/util/regex/Pattern;

.field private static final REGEX_BYTERANGE_LENGTH:Ljava/util/regex/Pattern;

.field private static final REGEX_BYTERANGE_START:Ljava/util/regex/Pattern;

.field private static final REGEX_CAN_BLOCK_RELOAD:Ljava/util/regex/Pattern;

.field private static final REGEX_CAN_SKIP_DATE_RANGES:Ljava/util/regex/Pattern;

.field private static final REGEX_CAN_SKIP_UNTIL:Ljava/util/regex/Pattern;

.field private static final REGEX_CHANNELS:Ljava/util/regex/Pattern;

.field private static final REGEX_CHARACTERISTICS:Ljava/util/regex/Pattern;

.field private static final REGEX_CLASS:Ljava/util/regex/Pattern;

.field private static final REGEX_CLIENT_DEFINED_ATTRIBUTE_PREFIX:Ljava/util/regex/Pattern;

.field private static final REGEX_CLOSED_CAPTIONS:Ljava/util/regex/Pattern;

.field private static final REGEX_CODECS:Ljava/util/regex/Pattern;

.field private static final REGEX_CONTENT_MAY_VARY:Ljava/util/regex/Pattern;

.field private static final REGEX_CUE:Ljava/util/regex/Pattern;

.field private static final REGEX_DEFAULT:Ljava/util/regex/Pattern;

.field private static final REGEX_END_DATE:Ljava/util/regex/Pattern;

.field private static final REGEX_END_ON_NEXT:Ljava/util/regex/Pattern;

.field private static final REGEX_FORCED:Ljava/util/regex/Pattern;

.field private static final REGEX_FRAME_RATE:Ljava/util/regex/Pattern;

.field private static final REGEX_GAP:Ljava/util/regex/Pattern;

.field private static final REGEX_GROUP_ID:Ljava/util/regex/Pattern;

.field private static final REGEX_HOLD_BACK:Ljava/util/regex/Pattern;

.field private static final REGEX_ID:Ljava/util/regex/Pattern;

.field private static final REGEX_IMPORT:Ljava/util/regex/Pattern;

.field private static final REGEX_INDEPENDENT:Ljava/util/regex/Pattern;

.field private static final REGEX_INSTREAM_ID:Ljava/util/regex/Pattern;

.field private static final REGEX_IV:Ljava/util/regex/Pattern;

.field private static final REGEX_KEYFORMAT:Ljava/util/regex/Pattern;

.field private static final REGEX_KEYFORMATVERSIONS:Ljava/util/regex/Pattern;

.field private static final REGEX_LANGUAGE:Ljava/util/regex/Pattern;

.field private static final REGEX_LAST_MSN:Ljava/util/regex/Pattern;

.field private static final REGEX_LAST_PART:Ljava/util/regex/Pattern;

.field private static final REGEX_MEDIA_DURATION:Ljava/util/regex/Pattern;

.field private static final REGEX_MEDIA_SEQUENCE:Ljava/util/regex/Pattern;

.field private static final REGEX_MEDIA_TITLE:Ljava/util/regex/Pattern;

.field private static final REGEX_METHOD:Ljava/util/regex/Pattern;

.field private static final REGEX_NAME:Ljava/util/regex/Pattern;

.field private static final REGEX_PART_HOLD_BACK:Ljava/util/regex/Pattern;

.field private static final REGEX_PART_TARGET_DURATION:Ljava/util/regex/Pattern;

.field private static final REGEX_PATHWAY_ID:Ljava/util/regex/Pattern;

.field private static final REGEX_PLANNED_DURATION:Ljava/util/regex/Pattern;

.field private static final REGEX_PLAYLIST_TYPE:Ljava/util/regex/Pattern;

.field private static final REGEX_PLAYOUT_LIMIT:Ljava/util/regex/Pattern;

.field private static final REGEX_PRECISE:Ljava/util/regex/Pattern;

.field private static final REGEX_PRELOAD_HINT_TYPE:Ljava/util/regex/Pattern;

.field private static final REGEX_QUERY_PARAM:Ljava/util/regex/Pattern;

.field private static final REGEX_RESOLUTION:Ljava/util/regex/Pattern;

.field private static final REGEX_RESTRICT:Ljava/util/regex/Pattern;

.field private static final REGEX_RESUME_OFFSET:Ljava/util/regex/Pattern;

.field private static final REGEX_SAMPLE_RATE:Ljava/util/regex/Pattern;

.field private static final REGEX_SCORE:Ljava/util/regex/Pattern;

.field private static final REGEX_SERVER_URI:Ljava/util/regex/Pattern;

.field private static final REGEX_SKIPPED_SEGMENTS:Ljava/util/regex/Pattern;

.field private static final REGEX_SKIP_CONTROL_DURATION:Ljava/util/regex/Pattern;

.field private static final REGEX_SKIP_CONTROL_LABEL_ID:Ljava/util/regex/Pattern;

.field private static final REGEX_SKIP_CONTROL_OFFSET:Ljava/util/regex/Pattern;

.field private static final REGEX_SNAP:Ljava/util/regex/Pattern;

.field private static final REGEX_STABLE_RENDITION_ID:Ljava/util/regex/Pattern;

.field private static final REGEX_STABLE_VARIANT_ID:Ljava/util/regex/Pattern;

.field private static final REGEX_START_DATE:Ljava/util/regex/Pattern;

.field private static final REGEX_SUBTITLES:Ljava/util/regex/Pattern;

.field private static final REGEX_SUPPLEMENTAL_CODECS:Ljava/util/regex/Pattern;

.field private static final REGEX_TARGET_DURATION:Ljava/util/regex/Pattern;

.field private static final REGEX_TIMELINE_OCCUPIES:Ljava/util/regex/Pattern;

.field private static final REGEX_TIMELINE_STYLE:Ljava/util/regex/Pattern;

.field private static final REGEX_TIME_OFFSET:Ljava/util/regex/Pattern;

.field private static final REGEX_TYPE:Ljava/util/regex/Pattern;

.field private static final REGEX_URI:Ljava/util/regex/Pattern;

.field private static final REGEX_VALUE:Ljava/util/regex/Pattern;

.field private static final REGEX_VARIABLE_REFERENCE:Ljava/util/regex/Pattern;

.field private static final REGEX_VERSION:Ljava/util/regex/Pattern;

.field private static final REGEX_VIDEO:Ljava/util/regex/Pattern;

.field private static final REGEX_VIDEO_RANGE:Ljava/util/regex/Pattern;

.field private static final TAG_BYTERANGE:Ljava/lang/String; = "#EXT-X-BYTERANGE"

.field private static final TAG_CONTENT_STEERING:Ljava/lang/String; = "#EXT-X-CONTENT-STEERING"

.field private static final TAG_DATERANGE:Ljava/lang/String; = "#EXT-X-DATERANGE"

.field private static final TAG_DEFINE:Ljava/lang/String; = "#EXT-X-DEFINE"

.field private static final TAG_DISCONTINUITY:Ljava/lang/String; = "#EXT-X-DISCONTINUITY"

.field private static final TAG_DISCONTINUITY_SEQUENCE:Ljava/lang/String; = "#EXT-X-DISCONTINUITY-SEQUENCE"

.field private static final TAG_ENDLIST:Ljava/lang/String; = "#EXT-X-ENDLIST"

.field private static final TAG_GAP:Ljava/lang/String; = "#EXT-X-GAP"

.field private static final TAG_IFRAME:Ljava/lang/String; = "#EXT-X-I-FRAMES-ONLY"

.field private static final TAG_INDEPENDENT_SEGMENTS:Ljava/lang/String; = "#EXT-X-INDEPENDENT-SEGMENTS"

.field private static final TAG_INIT_SEGMENT:Ljava/lang/String; = "#EXT-X-MAP"

.field private static final TAG_I_FRAME_STREAM_INF:Ljava/lang/String; = "#EXT-X-I-FRAME-STREAM-INF"

.field private static final TAG_KEY:Ljava/lang/String; = "#EXT-X-KEY"

.field private static final TAG_MEDIA:Ljava/lang/String; = "#EXT-X-MEDIA"

.field private static final TAG_MEDIA_DURATION:Ljava/lang/String; = "#EXTINF"

.field private static final TAG_MEDIA_SEQUENCE:Ljava/lang/String; = "#EXT-X-MEDIA-SEQUENCE"

.field private static final TAG_PART:Ljava/lang/String; = "#EXT-X-PART"

.field private static final TAG_PART_INF:Ljava/lang/String; = "#EXT-X-PART-INF"

.field private static final TAG_PLAYLIST_TYPE:Ljava/lang/String; = "#EXT-X-PLAYLIST-TYPE"

.field private static final TAG_PREFIX:Ljava/lang/String; = "#EXT"

.field private static final TAG_PRELOAD_HINT:Ljava/lang/String; = "#EXT-X-PRELOAD-HINT"

.field private static final TAG_PROGRAM_DATE_TIME:Ljava/lang/String; = "#EXT-X-PROGRAM-DATE-TIME"

.field private static final TAG_RENDITION_REPORT:Ljava/lang/String; = "#EXT-X-RENDITION-REPORT"

.field private static final TAG_SERVER_CONTROL:Ljava/lang/String; = "#EXT-X-SERVER-CONTROL"

.field private static final TAG_SESSION_KEY:Ljava/lang/String; = "#EXT-X-SESSION-KEY"

.field private static final TAG_SKIP:Ljava/lang/String; = "#EXT-X-SKIP"

.field private static final TAG_START:Ljava/lang/String; = "#EXT-X-START"

.field private static final TAG_STREAM_INF:Ljava/lang/String; = "#EXT-X-STREAM-INF"

.field private static final TAG_TARGET_DURATION:Ljava/lang/String; = "#EXT-X-TARGETDURATION"

.field private static final TAG_VERSION:Ljava/lang/String; = "#EXT-X-VERSION"

.field private static final TYPE_AUDIO:Ljava/lang/String; = "AUDIO"

.field private static final TYPE_CLOSED_CAPTIONS:Ljava/lang/String; = "CLOSED-CAPTIONS"

.field private static final TYPE_MAP:Ljava/lang/String; = "MAP"

.field private static final TYPE_PART:Ljava/lang/String; = "PART"

.field private static final TYPE_SUBTITLES:Ljava/lang/String; = "SUBTITLES"

.field private static final TYPE_VIDEO:Ljava/lang/String; = "VIDEO"


# instance fields
.field private final multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

.field private final previousMediaPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 147
    nop

    .line 148
    const-string v0, "AVERAGE-BANDWIDTH=(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_AVERAGE_BANDWIDTH:Ljava/util/regex/Pattern;

    .line 149
    nop

    .line 150
    const-string v0, "VIDEO=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_VIDEO:Ljava/util/regex/Pattern;

    .line 151
    nop

    .line 152
    const-string v0, "AUDIO=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_AUDIO:Ljava/util/regex/Pattern;

    .line 153
    nop

    .line 154
    const-string v0, "SUBTITLES=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SUBTITLES:Ljava/util/regex/Pattern;

    .line 155
    nop

    .line 156
    const-string v0, "CLOSED-CAPTIONS=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CLOSED_CAPTIONS:Ljava/util/regex/Pattern;

    .line 157
    const-string v0, "[^-]BANDWIDTH=(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_BANDWIDTH:Ljava/util/regex/Pattern;

    .line 158
    nop

    .line 159
    const-string v0, "CHANNELS=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CHANNELS:Ljava/util/regex/Pattern;

    .line 160
    const-string v0, "SAMPLE-RATE=(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SAMPLE_RATE:Ljava/util/regex/Pattern;

    .line 161
    const-string v0, "VIDEO-RANGE=(SDR|PQ|HLG)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_VIDEO_RANGE:Ljava/util/regex/Pattern;

    .line 162
    nop

    .line 163
    const-string v0, "CODECS=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CODECS:Ljava/util/regex/Pattern;

    .line 164
    nop

    .line 165
    const-string v0, "SUPPLEMENTAL-CODECS=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SUPPLEMENTAL_CODECS:Ljava/util/regex/Pattern;

    .line 166
    const-string v0, "RESOLUTION=(\\d+x\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_RESOLUTION:Ljava/util/regex/Pattern;

    .line 167
    const-string v0, "FRAME-RATE=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_FRAME_RATE:Ljava/util/regex/Pattern;

    .line 168
    const-string v0, "SCORE=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SCORE:Ljava/util/regex/Pattern;

    .line 169
    nop

    .line 170
    const-string v0, "SERVER-URI=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SERVER_URI:Ljava/util/regex/Pattern;

    .line 171
    nop

    .line 172
    const-string v0, "PATHWAY-ID=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PATHWAY_ID:Ljava/util/regex/Pattern;

    .line 173
    nop

    .line 174
    const-string v0, "STABLE-VARIANT-ID=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_STABLE_VARIANT_ID:Ljava/util/regex/Pattern;

    .line 175
    nop

    .line 176
    const-string v0, "STABLE-RENDITION-ID=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_STABLE_RENDITION_ID:Ljava/util/regex/Pattern;

    .line 177
    nop

    .line 178
    const-string v0, "#EXT-X-TARGETDURATION:(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_TARGET_DURATION:Ljava/util/regex/Pattern;

    .line 179
    const-string v0, "DURATION=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_ATTR_DURATION:Ljava/util/regex/Pattern;

    .line 180
    nop

    .line 181
    const-string v0, "[:,]DURATION=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_ATTR_DURATION_PREFIXED:Ljava/util/regex/Pattern;

    .line 182
    nop

    .line 183
    const-string v0, "PART-TARGET=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PART_TARGET_DURATION:Ljava/util/regex/Pattern;

    .line 184
    const-string v0, "#EXT-X-VERSION:(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_VERSION:Ljava/util/regex/Pattern;

    .line 185
    nop

    .line 186
    const-string v0, "#EXT-X-PLAYLIST-TYPE:(.+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PLAYLIST_TYPE:Ljava/util/regex/Pattern;

    .line 187
    nop

    .line 188
    const-string v0, "CAN-SKIP-UNTIL=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CAN_SKIP_UNTIL:Ljava/util/regex/Pattern;

    .line 189
    nop

    .line 190
    const-string v0, "CAN-SKIP-DATERANGES"

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->compileBooleanAttrPattern(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CAN_SKIP_DATE_RANGES:Ljava/util/regex/Pattern;

    .line 191
    nop

    .line 192
    const-string v0, "SKIPPED-SEGMENTS=(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SKIPPED_SEGMENTS:Ljava/util/regex/Pattern;

    .line 193
    const-string v0, "[:|,]HOLD-BACK=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_HOLD_BACK:Ljava/util/regex/Pattern;

    .line 194
    nop

    .line 195
    const-string v0, "PART-HOLD-BACK=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PART_HOLD_BACK:Ljava/util/regex/Pattern;

    .line 196
    nop

    .line 197
    const-string v0, "CAN-BLOCK-RELOAD"

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->compileBooleanAttrPattern(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CAN_BLOCK_RELOAD:Ljava/util/regex/Pattern;

    .line 198
    nop

    .line 199
    const-string v0, "#EXT-X-MEDIA-SEQUENCE:(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_MEDIA_SEQUENCE:Ljava/util/regex/Pattern;

    .line 200
    nop

    .line 201
    const-string v0, "#EXTINF:([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_MEDIA_DURATION:Ljava/util/regex/Pattern;

    .line 202
    nop

    .line 203
    const-string v0, "#EXTINF:[\\d\\.]+\\b,(.+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_MEDIA_TITLE:Ljava/util/regex/Pattern;

    .line 204
    const-string v0, "LAST-MSN=(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_LAST_MSN:Ljava/util/regex/Pattern;

    .line 205
    const-string v0, "LAST-PART=(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_LAST_PART:Ljava/util/regex/Pattern;

    .line 206
    const-string v0, "TIME-OFFSET=(-?[\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_TIME_OFFSET:Ljava/util/regex/Pattern;

    .line 207
    nop

    .line 208
    const-string v0, "#EXT-X-BYTERANGE:(\\d+(?:@\\d+)?)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_BYTERANGE:Ljava/util/regex/Pattern;

    .line 209
    nop

    .line 210
    const-string v0, "BYTERANGE=\"(\\d+(?:@\\d+)?)\\b\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_ATTR_BYTERANGE:Ljava/util/regex/Pattern;

    .line 211
    const-string v0, "BYTERANGE-START=(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_BYTERANGE_START:Ljava/util/regex/Pattern;

    .line 212
    nop

    .line 213
    const-string v0, "BYTERANGE-LENGTH=(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_BYTERANGE_LENGTH:Ljava/util/regex/Pattern;

    .line 214
    nop

    .line 215
    const-string v0, "METHOD=(NONE|AES-128|SAMPLE-AES|SAMPLE-AES-CENC|SAMPLE-AES-CTR)\\s*(?:,|$)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_METHOD:Ljava/util/regex/Pattern;

    .line 228
    nop

    .line 229
    const-string v0, "KEYFORMAT=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_KEYFORMAT:Ljava/util/regex/Pattern;

    .line 230
    nop

    .line 231
    const-string v0, "KEYFORMATVERSIONS=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_KEYFORMATVERSIONS:Ljava/util/regex/Pattern;

    .line 232
    nop

    .line 233
    const-string v0, "URI=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_URI:Ljava/util/regex/Pattern;

    .line 234
    const-string v0, "IV=([^,.*]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_IV:Ljava/util/regex/Pattern;

    .line 235
    nop

    .line 236
    const-string v0, "TYPE=(AUDIO|VIDEO|SUBTITLES|CLOSED-CAPTIONS)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_TYPE:Ljava/util/regex/Pattern;

    .line 246
    nop

    .line 247
    const-string v0, "TYPE=(PART|MAP)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PRELOAD_HINT_TYPE:Ljava/util/regex/Pattern;

    .line 248
    nop

    .line 249
    const-string v0, "LANGUAGE=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_LANGUAGE:Ljava/util/regex/Pattern;

    .line 250
    nop

    .line 251
    const-string v0, "NAME=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_NAME:Ljava/util/regex/Pattern;

    .line 252
    nop

    .line 253
    const-string v0, "QUERYPARAM=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_QUERY_PARAM:Ljava/util/regex/Pattern;

    .line 254
    nop

    .line 255
    const-string v0, "GROUP-ID=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_GROUP_ID:Ljava/util/regex/Pattern;

    .line 256
    nop

    .line 257
    const-string v0, "CHARACTERISTICS=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CHARACTERISTICS:Ljava/util/regex/Pattern;

    .line 258
    nop

    .line 259
    const-string v0, "INSTREAM-ID=\"((?:CC|SERVICE)\\d+)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_INSTREAM_ID:Ljava/util/regex/Pattern;

    .line 260
    const-string v0, "AUTOSELECT"

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->compileBooleanAttrPattern(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_AUTOSELECT:Ljava/util/regex/Pattern;

    .line 261
    const-string v0, "DEFAULT"

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->compileBooleanAttrPattern(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_DEFAULT:Ljava/util/regex/Pattern;

    .line 262
    const-string v0, "FORCED"

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->compileBooleanAttrPattern(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_FORCED:Ljava/util/regex/Pattern;

    .line 263
    const-string v0, "INDEPENDENT"

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->compileBooleanAttrPattern(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_INDEPENDENT:Ljava/util/regex/Pattern;

    .line 264
    const-string v0, "GAP"

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->compileBooleanAttrPattern(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_GAP:Ljava/util/regex/Pattern;

    .line 265
    const-string v0, "PRECISE"

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->compileBooleanAttrPattern(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PRECISE:Ljava/util/regex/Pattern;

    .line 266
    nop

    .line 267
    const-string v0, "VALUE=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_VALUE:Ljava/util/regex/Pattern;

    .line 268
    nop

    .line 269
    const-string v0, "IMPORT=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_IMPORT:Ljava/util/regex/Pattern;

    .line 270
    nop

    .line 271
    const-string v0, "[:,]ID=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_ID:Ljava/util/regex/Pattern;

    .line 272
    nop

    .line 273
    const-string v0, "CLASS=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CLASS:Ljava/util/regex/Pattern;

    .line 274
    nop

    .line 275
    const-string v0, "START-DATE=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_START_DATE:Ljava/util/regex/Pattern;

    .line 276
    nop

    .line 277
    const-string v0, "CUE=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CUE:Ljava/util/regex/Pattern;

    .line 278
    nop

    .line 279
    const-string v0, "END-DATE=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_END_DATE:Ljava/util/regex/Pattern;

    .line 280
    nop

    .line 281
    const-string v0, "PLANNED-DURATION=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PLANNED_DURATION:Ljava/util/regex/Pattern;

    .line 282
    const-string v0, "END-ON-NEXT"

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->compileBooleanAttrPattern(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_END_ON_NEXT:Ljava/util/regex/Pattern;

    .line 283
    nop

    .line 284
    const-string v0, "X-ASSET-URI=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_ASSET_URI:Ljava/util/regex/Pattern;

    .line 285
    nop

    .line 286
    const-string v0, "X-ASSET-LIST=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_ASSET_LIST_URI:Ljava/util/regex/Pattern;

    .line 287
    nop

    .line 288
    const-string v0, "X-RESUME-OFFSET=(-?[\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_RESUME_OFFSET:Ljava/util/regex/Pattern;

    .line 289
    nop

    .line 290
    const-string v0, "X-PLAYOUT-LIMIT=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PLAYOUT_LIMIT:Ljava/util/regex/Pattern;

    .line 291
    nop

    .line 292
    const-string v0, "X-SNAP=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SNAP:Ljava/util/regex/Pattern;

    .line 293
    nop

    .line 294
    const-string v0, "X-RESTRICT=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_RESTRICT:Ljava/util/regex/Pattern;

    .line 295
    nop

    .line 296
    const-string v0, "X-CONTENT-MAY-VARY=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CONTENT_MAY_VARY:Ljava/util/regex/Pattern;

    .line 297
    nop

    .line 298
    const-string v0, "X-TIMELINE-OCCUPIES=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_TIMELINE_OCCUPIES:Ljava/util/regex/Pattern;

    .line 299
    nop

    .line 300
    const-string v0, "X-TIMELINE-STYLE=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_TIMELINE_STYLE:Ljava/util/regex/Pattern;

    .line 301
    nop

    .line 302
    const-string v0, "X-SKIP-CONTROL-OFFSET=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SKIP_CONTROL_OFFSET:Ljava/util/regex/Pattern;

    .line 303
    nop

    .line 304
    const-string v0, "X-SKIP-CONTROL-DURATION=([\\d\\.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SKIP_CONTROL_DURATION:Ljava/util/regex/Pattern;

    .line 305
    nop

    .line 306
    const-string v0, "X-SKIP-CONTROL-LABEL-ID=\"((?:.|\u000c)+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SKIP_CONTROL_LABEL_ID:Ljava/util/regex/Pattern;

    .line 307
    nop

    .line 308
    const-string v0, "\\{\\$([a-zA-Z0-9\\-_]+)\\}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_VARIABLE_REFERENCE:Ljava/util/regex/Pattern;

    .line 309
    nop

    .line 310
    const-string v0, "\\b(X-[A-Z0-9-]+)="

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CLIENT_DEFINED_ATTRIBUTE_PREFIX:Ljava/util/regex/Pattern;

    .line 309
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 322
    sget-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->EMPTY:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;-><init>(Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)V

    .line 323
    return-void
.end method

.method public constructor <init>(Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)V
    .locals 0
    .param p1, "multivariantPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .param p2, "previousMediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    .line 336
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 337
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    .line 338
    iput-object p2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->previousMediaPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    .line 339
    return-void
.end method

.method private static checkPlaylistHeader(Ljava/io/BufferedReader;)Z
    .locals 6
    .param p0, "reader"    # Ljava/io/BufferedReader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 386
    invoke-virtual {p0}, Ljava/io/BufferedReader;->read()I

    move-result v0

    .line 387
    .local v0, "last":I
    const/16 v1, 0xef

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    .line 388
    invoke-virtual {p0}, Ljava/io/BufferedReader;->read()I

    move-result v1

    const/16 v3, 0xbb

    if-ne v1, v3, :cond_1

    invoke-virtual {p0}, Ljava/io/BufferedReader;->read()I

    move-result v1

    const/16 v3, 0xbf

    if-eq v1, v3, :cond_0

    goto :goto_0

    .line 392
    :cond_0
    invoke-virtual {p0}, Ljava/io/BufferedReader;->read()I

    move-result v0

    goto :goto_1

    .line 389
    :cond_1
    :goto_0
    return v2

    .line 394
    :cond_2
    :goto_1
    const/4 v1, 0x1

    invoke-static {p0, v1, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->skipIgnorableWhitespace(Ljava/io/BufferedReader;ZI)I

    move-result v0

    .line 395
    const-string v1, "#EXTM3U"

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    .line 396
    .local v3, "playlistHeaderLength":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_2
    if-ge v4, v3, :cond_4

    .line 397
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-eq v0, v5, :cond_3

    .line 398
    return v2

    .line 400
    :cond_3
    invoke-virtual {p0}, Ljava/io/BufferedReader;->read()I

    move-result v0

    .line 396
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 402
    .end local v4    # "i":I
    :cond_4
    invoke-static {p0, v2, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->skipIgnorableWhitespace(Ljava/io/BufferedReader;ZI)I

    move-result v0

    .line 403
    invoke-static {v0}, Landroidx/media3/common/util/Util;->isLinebreak(I)Z

    move-result v1

    return v1
.end method

.method private static compileBooleanAttrPattern(Ljava/lang/String;)Ljava/util/regex/Pattern;
    .locals 2
    .param p0, "attribute"    # Ljava/lang/String;

    .line 1836
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "=("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "NO"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "YES"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    return-object v0
.end method

.method private static getPlaylistProtectionSchemes(Ljava/lang/String;[Landroidx/media3/common/DrmInitData$SchemeData;)Landroidx/media3/common/DrmInitData;
    .locals 4
    .param p0, "encryptionScheme"    # Ljava/lang/String;
    .param p1, "schemeDatas"    # [Landroidx/media3/common/DrmInitData$SchemeData;

    .line 1559
    array-length v0, p1

    new-array v0, v0, [Landroidx/media3/common/DrmInitData$SchemeData;

    .line 1560
    .local v0, "playlistSchemeDatas":[Landroidx/media3/common/DrmInitData$SchemeData;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    .line 1561
    aget-object v2, p1, v1

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroidx/media3/common/DrmInitData$SchemeData;->copyWithData([B)Landroidx/media3/common/DrmInitData$SchemeData;

    move-result-object v2

    aput-object v2, v0, v1

    .line 1560
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1563
    .end local v1    # "i":I
    :cond_0
    new-instance v1, Landroidx/media3/common/DrmInitData;

    invoke-direct {v1, p0, v0}, Landroidx/media3/common/DrmInitData;-><init>(Ljava/lang/String;[Landroidx/media3/common/DrmInitData$SchemeData;)V

    return-object v1
.end method

.method private static getSegmentEncryptionIV(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "segmentMediaSequence"    # J
    .param p2, "fullSegmentEncryptionKeyUri"    # Ljava/lang/String;
    .param p3, "fullSegmentEncryptionIV"    # Ljava/lang/String;

    .line 1571
    if-nez p2, :cond_0

    .line 1572
    const/4 v0, 0x0

    return-object v0

    .line 1573
    :cond_0
    if-eqz p3, :cond_1

    .line 1574
    return-object p3

    .line 1576
    :cond_1
    invoke-static {p0, p1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getVariantWithAudioGroup(Ljava/util/ArrayList;Ljava/lang/String;)Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    .locals 3
    .param p1, "groupId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;"
        }
    .end annotation

    .line 817
    .local p0, "variants":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 818
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;

    .line 819
    .local v1, "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    iget-object v2, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->audioGroupId:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 820
    return-object v1

    .line 817
    .end local v1    # "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 823
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private static getVariantWithSubtitleGroup(Ljava/util/ArrayList;Ljava/lang/String;)Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    .locals 3
    .param p1, "groupId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;"
        }
    .end annotation

    .line 839
    .local p0, "variants":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 840
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;

    .line 841
    .local v1, "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    iget-object v2, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->subtitleGroupId:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 842
    return-object v1

    .line 839
    .end local v1    # "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 845
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private static getVariantWithVideoGroup(Ljava/util/ArrayList;Ljava/lang/String;)Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    .locals 3
    .param p1, "groupId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;"
        }
    .end annotation

    .line 828
    .local p0, "variants":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 829
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;

    .line 830
    .local v1, "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    iget-object v2, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->videoGroupId:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 831
    return-object v1

    .line 828
    .end local v1    # "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 834
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private static isDolbyVisionFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3
    .param p0, "videoRange"    # Ljava/lang/String;
    .param p1, "codecs"    # Ljava/lang/String;
    .param p2, "supplementalCodecs"    # Ljava/lang/String;
    .param p3, "supplementalProfiles"    # Ljava/lang/String;

    .line 419
    invoke-static {p1, p2}, Landroidx/media3/common/MimeTypes;->isDolbyVisionCodec(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 420
    return v1

    .line 422
    :cond_0
    const/4 v0, 0x1

    if-nez p2, :cond_1

    .line 424
    return v0

    .line 426
    :cond_1
    if-eqz p0, :cond_7

    if-nez p3, :cond_2

    goto :goto_0

    .line 430
    :cond_2
    const-string v2, "PQ"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "db1p"

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 431
    :cond_3
    const-string v2, "SDR"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "db2g"

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 432
    :cond_4
    const-string v2, "HLG"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "db4"

    invoke-virtual {p3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 433
    :cond_5
    return v1

    .line 435
    :cond_6
    return v0

    .line 428
    :cond_7
    :goto_0
    return v1
.end method

.method private static parseClientDefinedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;
    .locals 9
    .param p0, "attributes"    # Ljava/lang/String;
    .param p1, "clientAttribute"    # Ljava/lang/String;
    .param p3, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;",
            ")",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 1775
    .local p2, "variableDefinitions":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1776
    .local v0, "prefix":Ljava/lang/String;
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 1777
    .local v2, "index":I
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v3, v2

    .line 1778
    .local v3, "valueBeginIndex":I
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v5, v3, 0x1

    const/4 v6, 0x1

    if-ne v4, v5, :cond_0

    move v4, v6

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    .line 1779
    .local v4, "valueBeginMaxLength":I
    :goto_0
    add-int v5, v3, v4

    .line 1780
    invoke-virtual {p0, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 1781
    .local v5, "valueBegin":Ljava/lang/String;
    const-string v7, "\""

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 1783
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "\"((?:.|\u000c)+?)\""

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 1784
    .local v1, "pattern":Ljava/util/regex/Pattern;
    invoke-static {p0, v1, p2, p3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v6

    .line 1785
    .local v6, "value":Ljava/lang/String;
    new-instance v7, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;

    const/4 v8, 0x0

    invoke-direct {v7, p1, v6, v8}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    return-object v7

    .line 1787
    .end local v1    # "pattern":Ljava/util/regex/Pattern;
    .end local v6    # "value":Ljava/lang/String;
    :cond_1
    const-string v1, "0x"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "0X"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 1795
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "=([\\d\\.]+)\\b"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 1796
    .restart local v1    # "pattern":Ljava/util/regex/Pattern;
    new-instance v6, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;

    .line 1797
    invoke-static {p0, v1, p3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseDoubleAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)D

    move-result-wide v7

    invoke-direct {v6, p1, v7, v8}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;-><init>(Ljava/lang/String;D)V

    .line 1796
    return-object v6

    .line 1789
    .end local v1    # "pattern":Ljava/util/regex/Pattern;
    :cond_3
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, "=(0[xX][A-F0-9]+)"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 1790
    .restart local v1    # "pattern":Ljava/util/regex/Pattern;
    invoke-static {p0, v1, p2, p3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v7

    .line 1791
    .local v7, "value":Ljava/lang/String;
    new-instance v8, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;

    invoke-direct {v8, p1, v7, v6}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    return-object v8
.end method

.method private static parseDoubleAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)D
    .locals 2
    .param p0, "line"    # Ljava/lang/String;
    .param p1, "pattern"    # Ljava/util/regex/Pattern;
    .param p2, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 1720
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    invoke-static {p0, p1, v0, p2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    return-wide v0
.end method

.method private static parseDrmSchemeData(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Landroidx/media3/common/DrmInitData$SchemeData;
    .locals 7
    .param p0, "line"    # Ljava/lang/String;
    .param p1, "keyFormat"    # Ljava/lang/String;
    .param p3, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;",
            ")",
            "Landroidx/media3/common/DrmInitData$SchemeData;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 1624
    .local p2, "variableDefinitions":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_KEYFORMATVERSIONS:Ljava/util/regex/Pattern;

    .line 1625
    const-string v1, "1"

    invoke-static {p0, v0, v1, p2, p3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v0

    .line 1627
    .local v0, "keyFormatVersions":Ljava/lang/String;
    const-string v2, "urn:uuid:edef8ba9-79d6-4ace-a3c8-27dcd51d21ed"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const/16 v4, 0x2c

    const-string v5, "video/mp4"

    if-eqz v2, :cond_0

    .line 1628
    sget-object v1, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_URI:Ljava/util/regex/Pattern;

    invoke-static {p0, v1, p2, p3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v1

    .line 1629
    .local v1, "uriString":Ljava/lang/String;
    new-instance v2, Landroidx/media3/common/DrmInitData$SchemeData;

    sget-object v6, Landroidx/media3/common/C;->WIDEVINE_UUID:Ljava/util/UUID;

    .line 1632
    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    invoke-direct {v2, v6, v5, v3}, Landroidx/media3/common/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;[B)V

    .line 1629
    return-object v2

    .line 1633
    .end local v1    # "uriString":Ljava/lang/String;
    :cond_0
    const-string v2, "com.widevine"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1634
    new-instance v1, Landroidx/media3/common/DrmInitData$SchemeData;

    sget-object v2, Landroidx/media3/common/C;->WIDEVINE_UUID:Ljava/util/UUID;

    const-string v3, "hls"

    invoke-static {p0}, Landroidx/media3/common/util/Util;->getUtf8Bytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Landroidx/media3/common/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;[B)V

    return-object v1

    .line 1635
    :cond_1
    const-string v2, "com.microsoft.playready"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1636
    sget-object v1, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_URI:Ljava/util/regex/Pattern;

    invoke-static {p0, v1, p2, p3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v1

    .line 1637
    .restart local v1    # "uriString":Ljava/lang/String;
    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    .line 1638
    .local v2, "data":[B
    sget-object v3, Landroidx/media3/common/C;->PLAYREADY_UUID:Ljava/util/UUID;

    invoke-static {v3, v2}, Landroidx/media3/extractor/mp4/PsshAtomUtil;->buildPsshAtom(Ljava/util/UUID;[B)[B

    move-result-object v3

    .line 1639
    .local v3, "psshData":[B
    new-instance v4, Landroidx/media3/common/DrmInitData$SchemeData;

    sget-object v6, Landroidx/media3/common/C;->PLAYREADY_UUID:Ljava/util/UUID;

    invoke-direct {v4, v6, v5, v3}, Landroidx/media3/common/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;[B)V

    return-object v4

    .line 1641
    .end local v1    # "uriString":Ljava/lang/String;
    .end local v2    # "data":[B
    .end local v3    # "psshData":[B
    :cond_2
    const/4 v1, 0x0

    return-object v1
.end method

.method private static parseEncryptionScheme(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "method"    # Ljava/lang/String;

    .line 1678
    const-string v0, "SAMPLE-AES-CENC"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "SAMPLE-AES-CTR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1680
    :cond_0
    const-string v0, "cbcs"

    goto :goto_1

    .line 1679
    :cond_1
    :goto_0
    const-string v0, "cenc"

    .line 1678
    :goto_1
    return-object v0
.end method

.method private static parseIntAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)I
    .locals 1
    .param p0, "line"    # Ljava/lang/String;
    .param p1, "pattern"    # Ljava/util/regex/Pattern;
    .param p2, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 1685
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    invoke-static {p0, p1, v0, p2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private static parseLongAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)J
    .locals 2
    .param p0, "line"    # Ljava/lang/String;
    .param p1, "pattern"    # Ljava/util/regex/Pattern;
    .param p2, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 1699
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    invoke-static {p0, p1, v0, p2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method private static parseMediaPlaylist(Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;Landroid/net/Uri;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .locals 117
    .param p0, "multivariantPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .param p1, "previousMediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p2, "iterator"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;
    .param p3, "playlistUri"    # Landroid/net/Uri;
    .param p4, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 855
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    invoke-virtual/range {p3 .. p3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    .line 856
    .local v3, "baseUri":Ljava/lang/String;
    const/4 v4, 0x0

    .line 857
    .local v4, "playlistType":I
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 858
    .local v5, "startOffsetUs":J
    const-wide/16 v7, 0x0

    .line 859
    .local v7, "mediaSequence":J
    const/4 v9, 0x1

    .line 860
    .local v9, "version":I
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 861
    .local v10, "targetDurationUs":J
    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    .line 862
    .local v12, "partTargetDurationUs":J
    iget-boolean v14, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->hasIndependentSegments:Z

    .line 863
    .local v14, "hasIndependentSegmentsTag":Z
    const/4 v15, 0x0

    .line 866
    .local v15, "hasEndTag":Z
    move/from16 v16, v4

    .end local v4    # "playlistType":I
    .local v16, "playlistType":I
    if-eqz v1, :cond_0

    iget-object v4, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->lastSeenInitSegment:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 867
    .local v4, "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    :goto_0
    new-instance v18, Ljava/util/HashMap;

    invoke-direct/range {v18 .. v18}, Ljava/util/HashMap;-><init>()V

    move-object/from16 v19, v18

    .line 868
    .local v19, "variableDefinitions":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v18, Ljava/util/HashMap;

    invoke-direct/range {v18 .. v18}, Ljava/util/HashMap;-><init>()V

    move-object/from16 v20, v18

    .line 869
    .local v20, "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    new-instance v18, Ljava/util/ArrayList;

    invoke-direct/range {v18 .. v18}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v49, v18

    .line 870
    .local v49, "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    new-instance v18, Ljava/util/ArrayList;

    invoke-direct/range {v18 .. v18}, Ljava/util/ArrayList;-><init>()V

    .line 871
    .local v18, "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    const/16 v21, 0x0

    .line 872
    .local v21, "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    new-instance v22, Ljava/util/ArrayList;

    invoke-direct/range {v22 .. v22}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v50, v22

    .line 873
    .local v50, "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    new-instance v22, Ljava/util/ArrayList;

    invoke-direct/range {v22 .. v22}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v51, v22

    .line 874
    .local v51, "tags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v22, Ljava/util/LinkedHashMap;

    invoke-direct/range {v22 .. v22}, Ljava/util/LinkedHashMap;-><init>()V

    move-object/from16 v52, v22

    .line 876
    .local v52, "interstitialBuilderMap":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;>;"
    const-wide/16 v22, 0x0

    .line 877
    .local v22, "segmentDurationUs":J
    const-string v24, ""

    .line 878
    .local v24, "segmentTitle":Ljava/lang/String;
    const/16 v25, 0x0

    .line 879
    .local v25, "hasDiscontinuitySequence":Z
    const/16 v26, 0x0

    .line 880
    .local v26, "playlistDiscontinuitySequence":I
    const/16 v27, 0x0

    .line 881
    .local v27, "relativeDiscontinuitySequence":I
    const-wide/16 v28, 0x0

    .line 882
    .local v28, "playlistStartTimeUs":J
    const-wide/16 v30, 0x0

    .line 883
    .local v30, "segmentStartTimeUs":J
    const/16 v32, 0x0

    .line 884
    .local v32, "preciseStart":Z
    const-wide/16 v33, 0x0

    .line 885
    .local v33, "segmentByteRangeOffset":J
    const-wide/16 v35, -0x1

    .line 886
    .local v35, "segmentByteRangeLength":J
    const-wide/16 v37, 0x0

    .line 887
    .local v37, "partStartTimeUs":J
    const-wide/16 v39, 0x0

    .line 888
    .local v39, "partByteRangeOffset":J
    const/16 v41, 0x0

    .line 889
    .local v41, "isIFrameOnly":Z
    const-wide/16 v42, 0x0

    .line 890
    .local v42, "segmentMediaSequence":J
    const/16 v44, 0x0

    .line 891
    .local v44, "hasGapTag":Z
    new-instance v45, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ServerControl;

    const-wide v59, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v61, 0x0

    const-wide v54, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v56, 0x0

    const-wide v57, -0x7fffffffffffffffL    # -4.9E-324

    move-object/from16 v53, v45

    invoke-direct/range {v53 .. v61}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ServerControl;-><init>(JZJJZ)V

    .line 899
    .local v45, "serverControl":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ServerControl;
    const/16 v46, 0x0

    .line 900
    .local v46, "playlistProtectionSchemes":Landroidx/media3/common/DrmInitData;
    const/16 v47, 0x0

    .line 901
    .local v47, "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    const/16 v48, 0x0

    .line 902
    .local v48, "fullSegmentEncryptionIV":Ljava/lang/String;
    new-instance v53, Ljava/util/TreeMap;

    invoke-direct/range {v53 .. v53}, Ljava/util/TreeMap;-><init>()V

    move-object/from16 v54, v53

    .line 903
    .local v54, "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    const/16 v53, 0x0

    .line 904
    .local v53, "encryptionScheme":Ljava/lang/String;
    const/16 v55, 0x0

    move-wide/from16 v73, v5

    move/from16 v78, v9

    move-wide/from16 v80, v12

    move/from16 v79, v16

    move-wide/from16 v57, v22

    move-object/from16 v12, v24

    move/from16 v59, v26

    move/from16 v60, v27

    move-wide/from16 v61, v30

    move/from16 v63, v32

    move-wide/from16 v64, v33

    move-wide/from16 v66, v35

    move-wide/from16 v68, v37

    move-wide/from16 v70, v39

    move/from16 v72, v41

    move/from16 v75, v44

    move-object/from16 v76, v45

    move-object/from16 v77, v46

    move-object/from16 v13, v53

    move-object v5, v4

    move-wide v8, v7

    move/from16 v16, v15

    move/from16 v53, v25

    move-wide/from16 v39, v28

    move-wide/from16 v6, v42

    move-object/from16 v4, v48

    move v15, v14

    move-object/from16 v14, v55

    move-wide/from16 v55, v10

    move-object/from16 v11, v21

    move-object/from16 v10, v47

    .line 907
    .end local v7    # "mediaSequence":J
    .end local v9    # "version":I
    .end local v21    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .end local v22    # "segmentDurationUs":J
    .end local v24    # "segmentTitle":Ljava/lang/String;
    .end local v25    # "hasDiscontinuitySequence":Z
    .end local v26    # "playlistDiscontinuitySequence":I
    .end local v27    # "relativeDiscontinuitySequence":I
    .end local v28    # "playlistStartTimeUs":J
    .end local v30    # "segmentStartTimeUs":J
    .end local v32    # "preciseStart":Z
    .end local v33    # "segmentByteRangeOffset":J
    .end local v35    # "segmentByteRangeLength":J
    .end local v37    # "partStartTimeUs":J
    .end local v41    # "isIFrameOnly":Z
    .end local v42    # "segmentMediaSequence":J
    .end local v44    # "hasGapTag":Z
    .end local v45    # "serverControl":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ServerControl;
    .end local v46    # "playlistProtectionSchemes":Landroidx/media3/common/DrmInitData;
    .end local v47    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .end local v48    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .local v4, "fullSegmentEncryptionIV":Ljava/lang/String;
    .local v5, "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .local v6, "segmentMediaSequence":J
    .local v8, "mediaSequence":J
    .local v10, "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .local v11, "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .local v12, "segmentTitle":Ljava/lang/String;
    .local v13, "encryptionScheme":Ljava/lang/String;
    .local v14, "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .local v15, "hasIndependentSegmentsTag":Z
    .local v16, "hasEndTag":Z
    .local v39, "playlistStartTimeUs":J
    .local v53, "hasDiscontinuitySequence":Z
    .local v55, "targetDurationUs":J
    .local v57, "segmentDurationUs":J
    .local v59, "playlistDiscontinuitySequence":I
    .local v60, "relativeDiscontinuitySequence":I
    .local v61, "segmentStartTimeUs":J
    .local v63, "preciseStart":Z
    .local v64, "segmentByteRangeOffset":J
    .local v66, "segmentByteRangeLength":J
    .local v68, "partStartTimeUs":J
    .local v70, "partByteRangeOffset":J
    .local v72, "isIFrameOnly":Z
    .local v73, "startOffsetUs":J
    .local v75, "hasGapTag":Z
    .local v76, "serverControl":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ServerControl;
    .local v77, "playlistProtectionSchemes":Landroidx/media3/common/DrmInitData;
    .local v78, "version":I
    .local v79, "playlistType":I
    .local v80, "partTargetDurationUs":J
    :goto_1
    invoke-virtual/range {p2 .. p2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;->hasNext()Z

    move-result v21

    const-wide/16 v22, 0x0

    move-object/from16 v82, v12

    .end local v12    # "segmentTitle":Ljava/lang/String;
    .local v82, "segmentTitle":Ljava/lang/String;
    move-object/from16 v83, v13

    .end local v13    # "encryptionScheme":Ljava/lang/String;
    .local v83, "encryptionScheme":Ljava/lang/String;
    if-eqz v21, :cond_67

    .line 908
    invoke-virtual/range {p2 .. p2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;->next()Ljava/lang/String;

    move-result-object v13

    .line 910
    .local v13, "line":Ljava/lang/String;
    const-string v12, "#EXT"

    invoke-virtual {v13, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_1

    .line 912
    move-object/from16 v12, v51

    .end local v51    # "tags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v12, "tags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 910
    .end local v12    # "tags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v51    # "tags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_1
    move-object/from16 v12, v51

    .line 915
    .end local v51    # "tags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v12    # "tags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_2
    move-object/from16 v51, v12

    .end local v12    # "tags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v51    # "tags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v12, "#EXT-X-PLAYLIST-TYPE"

    invoke-virtual {v13, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_4

    .line 916
    sget-object v12, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PLAYLIST_TYPE:Ljava/util/regex/Pattern;

    .line 917
    move/from16 v84, v15

    move-object/from16 v15, v19

    .end local v19    # "variableDefinitions":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .local v15, "variableDefinitions":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .local v84, "hasIndependentSegmentsTag":Z
    invoke-static {v13, v12, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v12

    .line 918
    .local v12, "playlistTypeString":Ljava/lang/String;
    move-object/from16 v19, v5

    .end local v5    # "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .local v19, "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    const-string v5, "VOD"

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 919
    const/4 v5, 0x1

    move/from16 v79, v5

    .end local v79    # "playlistType":I
    .local v5, "playlistType":I
    goto :goto_3

    .line 920
    .end local v5    # "playlistType":I
    .restart local v79    # "playlistType":I
    :cond_2
    const-string v5, "EVENT"

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 921
    const/4 v5, 0x2

    move/from16 v79, v5

    .line 923
    .end local v12    # "playlistTypeString":Ljava/lang/String;
    :cond_3
    :goto_3
    move-object/from16 v5, v19

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-object/from16 v19, v15

    move/from16 v15, v84

    goto :goto_1

    .end local v84    # "hasIndependentSegmentsTag":Z
    .local v5, "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .local v15, "hasIndependentSegmentsTag":Z
    .local v19, "variableDefinitions":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_4
    move/from16 v84, v15

    move-object/from16 v15, v19

    move-object/from16 v19, v5

    .end local v5    # "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .local v15, "variableDefinitions":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .local v19, "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .restart local v84    # "hasIndependentSegmentsTag":Z
    const-string v5, "#EXT-X-I-FRAMES-ONLY"

    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 924
    const/16 v72, 0x1

    move-object/from16 v5, v19

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-object/from16 v19, v15

    move/from16 v15, v84

    goto :goto_1

    .line 925
    :cond_5
    const-string v5, "#EXT-X-START"

    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const-wide v25, 0x412e848000000000L    # 1000000.0

    if-eqz v5, :cond_6

    .line 926
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_TIME_OFFSET:Ljava/util/regex/Pattern;

    .line 927
    invoke-static {v13, v5, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseDoubleAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)D

    move-result-wide v21

    move-wide/from16 v85, v6

    .end local v6    # "segmentMediaSequence":J
    .local v85, "segmentMediaSequence":J
    mul-double v5, v21, v25

    double-to-long v5, v5

    .line 928
    .end local v73    # "startOffsetUs":J
    .local v5, "startOffsetUs":J
    sget-object v7, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PRECISE:Ljava/util/regex/Pattern;

    .line 929
    const/4 v12, 0x0

    invoke-static {v13, v7, v12, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalBooleanAttribute(Ljava/lang/String;Ljava/util/regex/Pattern;ZLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Z

    move-result v63

    move-wide/from16 v73, v5

    move-object/from16 v5, v19

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-wide/from16 v6, v85

    move-object/from16 v19, v15

    move/from16 v15, v84

    goto/16 :goto_1

    .line 931
    .end local v5    # "startOffsetUs":J
    .end local v85    # "segmentMediaSequence":J
    .restart local v6    # "segmentMediaSequence":J
    .restart local v73    # "startOffsetUs":J
    :cond_6
    move-wide/from16 v85, v6

    .end local v6    # "segmentMediaSequence":J
    .restart local v85    # "segmentMediaSequence":J
    const-string v5, "#EXT-X-SERVER-CONTROL"

    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 932
    invoke-static {v13, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseServerControl(Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ServerControl;

    move-result-object v76

    move-object/from16 v5, v19

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-wide/from16 v6, v85

    move-object/from16 v19, v15

    move/from16 v15, v84

    goto/16 :goto_1

    .line 933
    :cond_7
    const-string v5, "#EXT-X-PART-INF"

    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 934
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PART_TARGET_DURATION:Ljava/util/regex/Pattern;

    .line 935
    invoke-static {v13, v5, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseDoubleAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)D

    move-result-wide v5

    .line 936
    .local v5, "partTargetDurationSeconds":D
    move-object v7, v11

    .end local v11    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .local v7, "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    mul-double v11, v5, v25

    double-to-long v5, v11

    .line 937
    .end local v80    # "partTargetDurationUs":J
    .local v5, "partTargetDurationUs":J
    move-wide/from16 v80, v5

    move-object v11, v7

    move-object/from16 v5, v19

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-wide/from16 v6, v85

    move-object/from16 v19, v15

    move/from16 v15, v84

    goto/16 :goto_1

    .end local v5    # "partTargetDurationUs":J
    .end local v7    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .restart local v11    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .restart local v80    # "partTargetDurationUs":J
    :cond_8
    move-object v7, v11

    .end local v11    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .restart local v7    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    const-string v5, "#EXT-X-MAP"

    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const-string v6, "@"

    if-eqz v5, :cond_f

    .line 938
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_URI:Ljava/util/regex/Pattern;

    invoke-static {v13, v5, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v5

    .line 939
    .local v5, "uri":Ljava/lang/String;
    sget-object v11, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_ATTR_BYTERANGE:Ljava/util/regex/Pattern;

    .line 940
    invoke-static {v13, v11, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v11

    .line 941
    .local v11, "byteRange":Ljava/lang/String;
    if-eqz v11, :cond_9

    .line 942
    invoke-static {v11, v6}, Landroidx/media3/common/util/Util;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 943
    .local v6, "splitByteRange":[Ljava/lang/String;
    const/4 v12, 0x0

    aget-object v12, v6, v12

    invoke-static {v12}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v66

    .line 944
    array-length v12, v6

    move-object/from16 v29, v11

    const/4 v11, 0x1

    .end local v11    # "byteRange":Ljava/lang/String;
    .local v29, "byteRange":Ljava/lang/String;
    if-le v12, v11, :cond_a

    .line 945
    aget-object v11, v6, v11

    invoke-static {v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v64

    goto :goto_4

    .line 941
    .end local v6    # "splitByteRange":[Ljava/lang/String;
    .end local v29    # "byteRange":Ljava/lang/String;
    .restart local v11    # "byteRange":Ljava/lang/String;
    :cond_9
    move-object/from16 v29, v11

    .line 948
    .end local v11    # "byteRange":Ljava/lang/String;
    .restart local v29    # "byteRange":Ljava/lang/String;
    :cond_a
    :goto_4
    const-wide/16 v11, -0x1

    cmp-long v6, v66, v11

    if-nez v6, :cond_b

    .line 950
    const-wide/16 v64, 0x0

    .line 952
    :cond_b
    if-eqz v10, :cond_d

    if-eqz v4, :cond_c

    goto :goto_5

    .line 954
    :cond_c
    const-string v6, "The encryption IV attribute must be present when an initialization segment is encrypted with METHOD=AES-128."

    const/4 v11, 0x0

    invoke-static {v6, v11}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v6

    throw v6

    .line 959
    :cond_d
    :goto_5
    new-instance v6, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    move-object/from16 v21, v6

    move-object/from16 v22, v5

    move-wide/from16 v23, v64

    move-wide/from16 v25, v66

    move-object/from16 v27, v10

    move-object/from16 v28, v4

    invoke-direct/range {v21 .. v28}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;-><init>(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;)V

    .line 966
    .end local v19    # "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .local v6, "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    const-wide/16 v11, -0x1

    cmp-long v11, v66, v11

    if-eqz v11, :cond_e

    .line 967
    add-long v64, v64, v66

    .line 969
    :cond_e
    const-wide/16 v66, -0x1

    .line 970
    .end local v5    # "uri":Ljava/lang/String;
    .end local v29    # "byteRange":Ljava/lang/String;
    move-object v5, v6

    move-object v11, v7

    move-object/from16 v19, v15

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move/from16 v15, v84

    move-wide/from16 v6, v85

    goto/16 :goto_1

    .end local v6    # "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .restart local v19    # "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    :cond_f
    const-string v5, "#EXT-X-TARGETDURATION"

    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_10

    .line 971
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_TARGET_DURATION:Ljava/util/regex/Pattern;

    .line 972
    invoke-static {v13, v5, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseIntAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)I

    move-result v5

    int-to-long v5, v5

    const-wide/32 v11, 0xf4240

    mul-long v55, v5, v11

    move-object v11, v7

    move-object/from16 v5, v19

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-wide/from16 v6, v85

    move-object/from16 v19, v15

    move/from16 v15, v84

    goto/16 :goto_1

    .line 973
    :cond_10
    const-string v5, "#EXT-X-MEDIA-SEQUENCE"

    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_11

    .line 974
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_MEDIA_SEQUENCE:Ljava/util/regex/Pattern;

    invoke-static {v13, v5, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseLongAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)J

    move-result-wide v8

    .line 975
    move-wide v5, v8

    move-object v11, v7

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-wide v6, v5

    move-object/from16 v5, v19

    move-object/from16 v19, v15

    move/from16 v15, v84

    .end local v85    # "segmentMediaSequence":J
    .local v5, "segmentMediaSequence":J
    goto/16 :goto_1

    .line 976
    .end local v5    # "segmentMediaSequence":J
    .restart local v85    # "segmentMediaSequence":J
    :cond_11
    const-string v5, "#EXT-X-VERSION"

    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_12

    .line 977
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_VERSION:Ljava/util/regex/Pattern;

    invoke-static {v13, v5, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseIntAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)I

    move-result v78

    move-object v11, v7

    move-object/from16 v5, v19

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-wide/from16 v6, v85

    move-object/from16 v19, v15

    move/from16 v15, v84

    goto/16 :goto_1

    .line 978
    :cond_12
    const-string v5, "#EXT-X-DEFINE"

    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_17

    .line 980
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_NAME:Ljava/util/regex/Pattern;

    .line 981
    invoke-static {v13, v5, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v5

    .line 983
    .local v5, "variableName":Ljava/lang/String;
    sget-object v6, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_QUERY_PARAM:Ljava/util/regex/Pattern;

    .line 984
    invoke-static {v13, v6, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v6

    .line 985
    .local v6, "queryParam":Ljava/lang/String;
    if-eqz v5, :cond_13

    .line 986
    invoke-static {v5, v15}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->verifyVariableNameNotContainedOrThrow(Ljava/lang/String;Ljava/util/Map;)V

    .line 987
    sget-object v11, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_VALUE:Ljava/util/regex/Pattern;

    .line 988
    invoke-static {v13, v11, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v11

    .line 987
    invoke-virtual {v15, v5, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v11, 0x0

    goto :goto_6

    .line 989
    :cond_13
    if-eqz v6, :cond_15

    .line 990
    invoke-static {v6, v15}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->verifyVariableNameNotContainedOrThrow(Ljava/lang/String;Ljava/util/Map;)V

    .line 991
    move-object/from16 v11, p3

    invoke-virtual {v11, v6}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 992
    .local v12, "value":Ljava/lang/String;
    if-eqz v12, :cond_14

    .line 996
    invoke-virtual {v15, v6, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 997
    .end local v12    # "value":Ljava/lang/String;
    const/4 v11, 0x0

    goto :goto_6

    .line 993
    .restart local v12    # "value":Ljava/lang/String;
    :cond_14
    move-object/from16 v21, v5

    .end local v5    # "variableName":Ljava/lang/String;
    .local v21, "variableName":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "QUERYPARAM \""

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v11, "\" not found in playlist URI"

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v11, 0x0

    invoke-static {v5, v11}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v5

    throw v5

    .line 998
    .end local v12    # "value":Ljava/lang/String;
    .end local v21    # "variableName":Ljava/lang/String;
    .restart local v5    # "variableName":Ljava/lang/String;
    :cond_15
    move-object/from16 v21, v5

    const/4 v11, 0x0

    .end local v5    # "variableName":Ljava/lang/String;
    .restart local v21    # "variableName":Ljava/lang/String;
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_IMPORT:Ljava/util/regex/Pattern;

    .line 999
    invoke-static {v13, v5, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v5

    .line 1000
    .local v5, "importName":Ljava/lang/String;
    invoke-static {v5, v15}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->verifyVariableNameNotContainedOrThrow(Ljava/lang/String;Ljava/util/Map;)V

    .line 1001
    iget-object v12, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->variableDefinitions:Ljava/util/Map;

    invoke-interface {v12, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 1002
    .restart local v12    # "value":Ljava/lang/String;
    if-eqz v12, :cond_16

    .line 1003
    invoke-virtual {v15, v5, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1008
    .end local v5    # "importName":Ljava/lang/String;
    .end local v6    # "queryParam":Ljava/lang/String;
    .end local v12    # "value":Ljava/lang/String;
    .end local v21    # "variableName":Ljava/lang/String;
    :cond_16
    :goto_6
    move-wide/from16 v87, v8

    move-object/from16 v93, v14

    move-object/from16 v5, v20

    move-object/from16 v12, v49

    move-object/from16 v11, v52

    move-object/from16 v13, v83

    move-object/from16 v49, v3

    move-object/from16 v83, v50

    move-object/from16 v50, v7

    move-wide/from16 v6, v85

    move-object/from16 v86, v54

    goto/16 :goto_33

    :cond_17
    const/4 v11, 0x0

    const-string v5, "#EXTINF"

    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const-string v12, ""

    if-eqz v5, :cond_18

    .line 1009
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_MEDIA_DURATION:Ljava/util/regex/Pattern;

    invoke-static {v13, v5, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseTimeSecondsToUs(Ljava/lang/String;Ljava/util/regex/Pattern;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)J

    move-result-wide v57

    .line 1010
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_MEDIA_TITLE:Ljava/util/regex/Pattern;

    .line 1011
    invoke-static {v13, v5, v12, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v12

    move-object v11, v7

    move-object/from16 v5, v19

    move-object/from16 v13, v83

    move-wide/from16 v6, v85

    move-object/from16 v19, v15

    move/from16 v15, v84

    .end local v82    # "segmentTitle":Ljava/lang/String;
    .local v12, "segmentTitle":Ljava/lang/String;
    goto/16 :goto_1

    .line 1012
    .end local v12    # "segmentTitle":Ljava/lang/String;
    .restart local v82    # "segmentTitle":Ljava/lang/String;
    :cond_18
    const-string v5, "#EXT-X-SKIP"

    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const-wide/16 v27, 0x1

    if-eqz v5, :cond_20

    .line 1013
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SKIPPED_SEGMENTS:Ljava/util/regex/Pattern;

    invoke-static {v13, v5, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseIntAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)I

    move-result v5

    .line 1014
    .local v5, "skippedSegmentCount":I
    if-eqz v1, :cond_19

    invoke-interface/range {v49 .. v49}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_19

    const/4 v12, 0x1

    goto :goto_7

    :cond_19
    const/4 v12, 0x0

    :goto_7
    invoke-static {v12}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 1015
    invoke-static/range {p1 .. p1}, Landroidx/media3/common/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    iget-wide v11, v6, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    sub-long v11, v8, v11

    long-to-int v6, v11

    .line 1016
    .local v6, "startIndex":I
    add-int v11, v6, v5

    .line 1017
    .local v11, "endIndex":I
    if-ltz v6, :cond_1f

    iget-object v12, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    if-gt v11, v12, :cond_1f

    .line 1021
    move v12, v6

    move-object/from16 v21, v4

    move/from16 v22, v5

    move-wide/from16 v4, v61

    .end local v5    # "skippedSegmentCount":I
    .end local v61    # "segmentStartTimeUs":J
    .local v4, "segmentStartTimeUs":J
    .local v12, "i":I
    .local v21, "fullSegmentEncryptionIV":Ljava/lang/String;
    .local v22, "skippedSegmentCount":I
    :goto_8
    if-ge v12, v11, :cond_1e

    .line 1022
    iget-object v0, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    .line 1023
    .local v0, "segment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    move-object/from16 v24, v10

    move/from16 v23, v11

    .end local v10    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .end local v11    # "endIndex":I
    .local v23, "endIndex":I
    .local v24, "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    iget-wide v10, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    cmp-long v10, v8, v10

    if-eqz v10, :cond_1a

    .line 1027
    iget v10, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->discontinuitySequence:I

    sub-int v10, v10, v59

    iget v11, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->relativeDiscontinuitySequence:I

    add-int/2addr v10, v11

    .line 1031
    .local v10, "newRelativeDiscontinuitySequence":I
    invoke-virtual {v0, v4, v5, v10}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->copyWith(JI)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    move-result-object v0

    .line 1033
    .end local v10    # "newRelativeDiscontinuitySequence":I
    :cond_1a
    move-object/from16 v11, v49

    .end local v49    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .local v11, "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1034
    move-wide/from16 v87, v8

    .end local v8    # "mediaSequence":J
    .local v87, "mediaSequence":J
    iget-wide v8, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->durationUs:J

    add-long/2addr v4, v8

    .line 1035
    move-wide/from16 v68, v4

    .line 1036
    iget-wide v8, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->byteRangeLength:J

    const-wide/16 v25, -0x1

    cmp-long v8, v8, v25

    if-eqz v8, :cond_1b

    .line 1037
    iget-wide v8, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->byteRangeOffset:J

    move-wide/from16 v25, v4

    .end local v4    # "segmentStartTimeUs":J
    .local v25, "segmentStartTimeUs":J
    iget-wide v4, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->byteRangeLength:J

    add-long v64, v8, v4

    goto :goto_9

    .line 1036
    .end local v25    # "segmentStartTimeUs":J
    .restart local v4    # "segmentStartTimeUs":J
    :cond_1b
    move-wide/from16 v25, v4

    .line 1039
    .end local v4    # "segmentStartTimeUs":J
    .restart local v25    # "segmentStartTimeUs":J
    :goto_9
    iget v4, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->relativeDiscontinuitySequence:I

    .line 1040
    .end local v60    # "relativeDiscontinuitySequence":I
    .local v4, "relativeDiscontinuitySequence":I
    iget-object v5, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->initializationSegment:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    .line 1041
    .end local v19    # "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .local v5, "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    iget-object v14, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->drmInitData:Landroidx/media3/common/DrmInitData;

    .line 1042
    iget-object v10, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->fullSegmentEncryptionKeyUri:Ljava/lang/String;

    .line 1043
    .end local v24    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .local v10, "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    iget-object v8, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->encryptionIV:Ljava/lang/String;

    if-eqz v8, :cond_1c

    iget-object v8, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->encryptionIV:Ljava/lang/String;

    .line 1044
    invoke-static/range {v85 .. v86}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1d

    .line 1045
    :cond_1c
    iget-object v8, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->encryptionIV:Ljava/lang/String;

    move-object/from16 v21, v8

    .line 1047
    :cond_1d
    add-long v85, v85, v27

    .line 1021
    .end local v0    # "segment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p0

    move/from16 v60, v4

    move-object/from16 v19, v5

    move-object/from16 v49, v11

    move/from16 v11, v23

    move-wide/from16 v4, v25

    move-wide/from16 v8, v87

    goto :goto_8

    .end local v5    # "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .end local v23    # "endIndex":I
    .end local v25    # "segmentStartTimeUs":J
    .end local v87    # "mediaSequence":J
    .local v4, "segmentStartTimeUs":J
    .restart local v8    # "mediaSequence":J
    .local v11, "endIndex":I
    .restart local v19    # "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .restart local v49    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .restart local v60    # "relativeDiscontinuitySequence":I
    :cond_1e
    move-wide/from16 v87, v8

    move-object/from16 v24, v10

    move/from16 v23, v11

    move-object/from16 v11, v49

    .line 1049
    .end local v6    # "startIndex":I
    .end local v8    # "mediaSequence":J
    .end local v10    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .end local v12    # "i":I
    .end local v22    # "skippedSegmentCount":I
    .end local v49    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .local v11, "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .restart local v24    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .restart local v87    # "mediaSequence":J
    move-object/from16 v0, p0

    move-wide/from16 v61, v4

    move-object/from16 v5, v19

    move-object/from16 v4, v21

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-object v11, v7

    move-object/from16 v19, v15

    move/from16 v15, v84

    move-wide/from16 v6, v85

    goto/16 :goto_1

    .line 1017
    .end local v21    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .end local v24    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .end local v87    # "mediaSequence":J
    .local v4, "fullSegmentEncryptionIV":Ljava/lang/String;
    .local v5, "skippedSegmentCount":I
    .restart local v6    # "startIndex":I
    .restart local v8    # "mediaSequence":J
    .restart local v10    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .local v11, "endIndex":I
    .restart local v49    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .restart local v61    # "segmentStartTimeUs":J
    :cond_1f
    move/from16 v22, v5

    move-wide/from16 v87, v8

    move/from16 v23, v11

    move-object/from16 v11, v49

    .line 1019
    .end local v5    # "skippedSegmentCount":I
    .end local v8    # "mediaSequence":J
    .end local v49    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .local v11, "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .restart local v22    # "skippedSegmentCount":I
    .restart local v23    # "endIndex":I
    .restart local v87    # "mediaSequence":J
    new-instance v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$DeltaUpdateException;

    invoke-direct {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$DeltaUpdateException;-><init>()V

    throw v0

    .line 1049
    .end local v6    # "startIndex":I
    .end local v11    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .end local v22    # "skippedSegmentCount":I
    .end local v23    # "endIndex":I
    .end local v87    # "mediaSequence":J
    .restart local v8    # "mediaSequence":J
    .restart local v49    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    :cond_20
    move-wide/from16 v87, v8

    move-object/from16 v11, v49

    .end local v8    # "mediaSequence":J
    .end local v49    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .restart local v11    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .restart local v87    # "mediaSequence":J
    const-string v0, "#EXT-X-KEY"

    invoke-virtual {v13, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 1050
    sget-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_METHOD:Ljava/util/regex/Pattern;

    invoke-static {v13, v0, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v0

    .line 1051
    .local v0, "method":Ljava/lang/String;
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_KEYFORMAT:Ljava/util/regex/Pattern;

    .line 1052
    const-string v6, "identity"

    invoke-static {v13, v5, v6, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v5

    .line 1054
    .local v5, "keyFormat":Ljava/lang/String;
    const/4 v8, 0x0

    .line 1055
    .end local v10    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .local v8, "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    const/4 v4, 0x0

    .line 1056
    const-string v9, "NONE"

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_21

    .line 1057
    invoke-virtual/range {v54 .. v54}, Ljava/util/TreeMap;->clear()V

    .line 1058
    const/4 v6, 0x0

    move-object v14, v6

    move-object/from16 v10, v54

    .end local v14    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .local v6, "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    goto :goto_a

    .line 1060
    .end local v6    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .restart local v14    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    :cond_21
    sget-object v9, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_IV:Ljava/util/regex/Pattern;

    .line 1061
    invoke-static {v13, v9, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v4

    .line 1062
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_23

    .line 1063
    const-string v6, "AES-128"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_22

    .line 1065
    sget-object v6, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_URI:Ljava/util/regex/Pattern;

    .line 1066
    invoke-static {v13, v6, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v6

    move-object v8, v6

    move-object/from16 v10, v54

    .end local v8    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .local v6, "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    goto :goto_a

    .line 1063
    .end local v6    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .restart local v8    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    :cond_22
    move-object/from16 v10, v54

    goto :goto_a

    .line 1072
    :cond_23
    if-nez v83, :cond_24

    .line 1073
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseEncryptionScheme(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v83, v6

    .line 1075
    :cond_24
    nop

    .line 1076
    invoke-static {v13, v5, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseDrmSchemeData(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Landroidx/media3/common/DrmInitData$SchemeData;

    move-result-object v6

    .line 1077
    .local v6, "schemeData":Landroidx/media3/common/DrmInitData$SchemeData;
    if-eqz v6, :cond_25

    .line 1078
    const/4 v9, 0x0

    .line 1079
    .end local v14    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .local v9, "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    move-object/from16 v10, v54

    .end local v54    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .local v10, "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    invoke-virtual {v10, v5, v6}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v14, v9

    goto :goto_a

    .line 1077
    .end local v9    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .end local v10    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .restart local v14    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .restart local v54    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    :cond_25
    move-object/from16 v10, v54

    .line 1083
    .end local v0    # "method":Ljava/lang/String;
    .end local v5    # "keyFormat":Ljava/lang/String;
    .end local v6    # "schemeData":Landroidx/media3/common/DrmInitData$SchemeData;
    .end local v54    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .restart local v10    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    :goto_a
    move-object/from16 v0, p0

    move-object/from16 v54, v10

    move-object/from16 v49, v11

    move-object/from16 v5, v19

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-object v11, v7

    move-object v10, v8

    move-object/from16 v19, v15

    move/from16 v15, v84

    move-wide/from16 v6, v85

    move-wide/from16 v8, v87

    goto/16 :goto_1

    .end local v8    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .local v10, "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .restart local v54    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    :cond_26
    move-object/from16 v0, v54

    .end local v54    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .local v0, "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    const-string v5, "#EXT-X-BYTERANGE"

    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_28

    .line 1084
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_BYTERANGE:Ljava/util/regex/Pattern;

    .line 1085
    invoke-static {v13, v5, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v5

    .line 1086
    .local v5, "byteRange":Ljava/lang/String;
    invoke-static {v5, v6}, Landroidx/media3/common/util/Util;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 1087
    .local v6, "splitByteRange":[Ljava/lang/String;
    const/4 v8, 0x0

    aget-object v8, v6, v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v66

    .line 1088
    array-length v8, v6

    const/4 v9, 0x1

    if-le v8, v9, :cond_27

    .line 1089
    aget-object v8, v6, v9

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    move-wide/from16 v64, v8

    .line 1091
    .end local v5    # "byteRange":Ljava/lang/String;
    .end local v6    # "splitByteRange":[Ljava/lang/String;
    :cond_27
    move-object/from16 v54, v0

    move-object/from16 v49, v11

    move-object/from16 v5, v19

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-wide/from16 v8, v87

    move-object/from16 v0, p0

    move-object v11, v7

    move-object/from16 v19, v15

    move/from16 v15, v84

    move-wide/from16 v6, v85

    goto/16 :goto_1

    :cond_28
    const-string v5, "#EXT-X-DISCONTINUITY-SEQUENCE"

    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const/16 v8, 0x3a

    if-eqz v5, :cond_29

    .line 1092
    const/16 v53, 0x1

    .line 1093
    invoke-virtual {v13, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    const/4 v6, 0x1

    add-int/2addr v5, v6

    invoke-virtual {v13, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v59

    move-object/from16 v54, v0

    move-object/from16 v49, v11

    move-object/from16 v5, v19

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-wide/from16 v8, v87

    move-object/from16 v0, p0

    move-object v11, v7

    move-object/from16 v19, v15

    move/from16 v15, v84

    move-wide/from16 v6, v85

    goto/16 :goto_1

    .line 1094
    :cond_29
    const-string v5, "#EXT-X-DISCONTINUITY"

    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2a

    .line 1095
    add-int/lit8 v60, v60, 0x1

    move-object/from16 v54, v0

    move-object/from16 v49, v11

    move-object/from16 v5, v19

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-wide/from16 v8, v87

    move-object/from16 v0, p0

    move-object v11, v7

    move-object/from16 v19, v15

    move/from16 v15, v84

    move-wide/from16 v6, v85

    goto/16 :goto_1

    .line 1096
    :cond_2a
    const-string v5, "#EXT-X-PROGRAM-DATE-TIME"

    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2c

    .line 1097
    cmp-long v5, v39, v22

    if-nez v5, :cond_2b

    .line 1098
    nop

    .line 1099
    invoke-virtual {v13, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    const/4 v6, 0x1

    add-int/2addr v5, v6

    invoke-virtual {v13, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroidx/media3/common/util/Util;->parseXsDateTime(Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v5, v6}, Landroidx/media3/common/util/Util;->msToUs(J)J

    move-result-wide v5

    .line 1100
    .local v5, "programDatetimeUs":J
    sub-long v39, v5, v61

    .line 1101
    .end local v5    # "programDatetimeUs":J
    move-object/from16 v54, v0

    move-object/from16 v49, v11

    move-object/from16 v5, v19

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-wide/from16 v8, v87

    move-object/from16 v0, p0

    move-object v11, v7

    move-object/from16 v19, v15

    move/from16 v15, v84

    move-wide/from16 v6, v85

    goto/16 :goto_1

    .line 1097
    :cond_2b
    move-object/from16 v49, v3

    move-object v12, v11

    move-object/from16 v93, v14

    move-object/from16 v5, v20

    move-object/from16 v11, v52

    move-object/from16 v13, v83

    move-object/from16 v83, v50

    move-object/from16 v50, v7

    move-wide/from16 v6, v85

    move-object/from16 v86, v0

    goto/16 :goto_33

    .line 1102
    :cond_2c
    const-string v5, "#EXT-X-GAP"

    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2d

    .line 1103
    const/16 v75, 0x1

    move-object/from16 v54, v0

    move-object/from16 v49, v11

    move-object/from16 v5, v19

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-wide/from16 v8, v87

    move-object/from16 v0, p0

    move-object v11, v7

    move-object/from16 v19, v15

    move/from16 v15, v84

    move-wide/from16 v6, v85

    goto/16 :goto_1

    .line 1104
    :cond_2d
    const-string v5, "#EXT-X-INDEPENDENT-SEGMENTS"

    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2e

    .line 1105
    const/4 v5, 0x1

    move-object/from16 v54, v0

    move-object/from16 v49, v11

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-wide/from16 v8, v87

    move-object/from16 v0, p0

    move-object v11, v7

    move-wide/from16 v6, v85

    move-object/from16 v116, v15

    move v15, v5

    move-object/from16 v5, v19

    move-object/from16 v19, v116

    .end local v84    # "hasIndependentSegmentsTag":Z
    .local v5, "hasIndependentSegmentsTag":Z
    goto/16 :goto_1

    .line 1106
    .end local v5    # "hasIndependentSegmentsTag":Z
    .restart local v84    # "hasIndependentSegmentsTag":Z
    :cond_2e
    const-string v5, "#EXT-X-ENDLIST"

    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2f

    .line 1107
    const/16 v16, 0x1

    move-object/from16 v54, v0

    move-object/from16 v49, v11

    move-object/from16 v5, v19

    move-object/from16 v12, v82

    move-object/from16 v13, v83

    move-wide/from16 v8, v87

    move-object/from16 v0, p0

    move-object v11, v7

    move-object/from16 v19, v15

    move/from16 v15, v84

    move-wide/from16 v6, v85

    goto/16 :goto_1

    .line 1108
    :cond_2f
    const-string v5, "#EXT-X-RENDITION-REPORT"

    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_30

    .line 1109
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_LAST_MSN:Ljava/util/regex/Pattern;

    .line 1110
    const-wide/16 v8, -0x1

    invoke-static {v13, v5, v8, v9, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalLongAttr(Ljava/lang/String;Ljava/util/regex/Pattern;JLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)J

    move-result-wide v5

    .line 1111
    .local v5, "lastMediaSequence":J
    sget-object v8, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_LAST_PART:Ljava/util/regex/Pattern;

    .line 1112
    const/4 v9, -0x1

    invoke-static {v13, v8, v9, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalIntAttr(Ljava/lang/String;Ljava/util/regex/Pattern;ILandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)I

    move-result v8

    .line 1113
    .local v8, "lastPartIndex":I
    sget-object v9, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_URI:Ljava/util/regex/Pattern;

    invoke-static {v13, v9, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v9

    .line 1114
    .local v9, "uri":Ljava/lang/String;
    invoke-static {v3, v9}, Landroidx/media3/common/util/UriUtil;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v12

    .line 1115
    .local v12, "renditionReportUri":Landroid/net/Uri;
    move-object/from16 v49, v3

    .end local v3    # "baseUri":Ljava/lang/String;
    .local v49, "baseUri":Ljava/lang/String;
    new-instance v3, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;

    invoke-direct {v3, v12, v5, v6, v8}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;-><init>(Landroid/net/Uri;JI)V

    move-wide/from16 v21, v5

    move-object/from16 v5, v50

    .end local v50    # "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .local v5, "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .local v21, "lastMediaSequence":J
    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1117
    .end local v8    # "lastPartIndex":I
    .end local v9    # "uri":Ljava/lang/String;
    .end local v12    # "renditionReportUri":Landroid/net/Uri;
    .end local v21    # "lastMediaSequence":J
    move-object/from16 v50, v7

    move-object v12, v11

    move-object/from16 v93, v14

    move-object/from16 v11, v52

    move-object/from16 v13, v83

    move-wide/from16 v6, v85

    move-object/from16 v86, v0

    move-object/from16 v83, v5

    move-object/from16 v5, v20

    goto/16 :goto_33

    .end local v5    # "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .end local v49    # "baseUri":Ljava/lang/String;
    .restart local v3    # "baseUri":Ljava/lang/String;
    .restart local v50    # "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    :cond_30
    move-object/from16 v49, v3

    move-object/from16 v5, v50

    .end local v3    # "baseUri":Ljava/lang/String;
    .end local v50    # "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .restart local v5    # "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .restart local v49    # "baseUri":Ljava/lang/String;
    const-string v3, "#EXT-X-PRELOAD-HINT"

    invoke-virtual {v13, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_38

    .line 1118
    if-eqz v7, :cond_31

    .line 1119
    move-object/from16 v50, v7

    move-object v12, v11

    move-object/from16 v93, v14

    move-object/from16 v11, v52

    move-object/from16 v13, v83

    move-wide/from16 v6, v85

    move-object/from16 v86, v0

    move-object/from16 v83, v5

    move-object/from16 v5, v20

    goto/16 :goto_33

    .line 1121
    :cond_31
    sget-object v3, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PRELOAD_HINT_TYPE:Ljava/util/regex/Pattern;

    .line 1122
    invoke-static {v13, v3, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v3

    .line 1123
    .local v3, "type":Ljava/lang/String;
    const-string v6, "PART"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_32

    .line 1124
    move-object/from16 v50, v7

    move-object v12, v11

    move-object/from16 v93, v14

    move-object/from16 v11, v52

    move-object/from16 v13, v83

    move-wide/from16 v6, v85

    move-object/from16 v86, v0

    move-object/from16 v83, v5

    move-object/from16 v5, v20

    goto/16 :goto_33

    .line 1126
    :cond_32
    sget-object v6, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_URI:Ljava/util/regex/Pattern;

    invoke-static {v13, v6, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v6

    .line 1127
    .local v6, "url":Ljava/lang/String;
    sget-object v8, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_BYTERANGE_START:Ljava/util/regex/Pattern;

    .line 1128
    move-object v9, v11

    const-wide/16 v11, -0x1

    .end local v11    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .local v9, "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    invoke-static {v13, v8, v11, v12, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalLongAttr(Ljava/lang/String;Ljava/util/regex/Pattern;JLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)J

    move-result-wide v43

    .line 1130
    .local v43, "byteRangeStart":J
    sget-object v8, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_BYTERANGE_LENGTH:Ljava/util/regex/Pattern;

    .line 1131
    invoke-static {v13, v8, v11, v12, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalLongAttr(Ljava/lang/String;Ljava/util/regex/Pattern;JLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)J

    move-result-wide v45

    .line 1134
    .local v45, "byteRangeLength":J
    nop

    .line 1135
    move-wide/from16 v11, v85

    .end local v85    # "segmentMediaSequence":J
    .local v11, "segmentMediaSequence":J
    invoke-static {v11, v12, v10, v4}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->getSegmentEncryptionIV(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1137
    .local v8, "segmentEncryptionIV":Ljava/lang/String;
    if-nez v14, :cond_34

    invoke-virtual {v0}, Ljava/util/TreeMap;->isEmpty()Z

    move-result v21

    if-nez v21, :cond_34

    .line 1138
    move-object/from16 v47, v3

    .end local v3    # "type":Ljava/lang/String;
    .local v47, "type":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v3

    move-wide/from16 v85, v11

    const/4 v11, 0x0

    .end local v11    # "segmentMediaSequence":J
    .restart local v85    # "segmentMediaSequence":J
    new-array v11, v11, [Landroidx/media3/common/DrmInitData$SchemeData;

    invoke-interface {v3, v11}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroidx/media3/common/DrmInitData$SchemeData;

    .line 1139
    .local v3, "schemeDatas":[Landroidx/media3/common/DrmInitData$SchemeData;
    new-instance v11, Landroidx/media3/common/DrmInitData;

    move-object/from16 v12, v83

    .end local v83    # "encryptionScheme":Ljava/lang/String;
    .local v12, "encryptionScheme":Ljava/lang/String;
    invoke-direct {v11, v12, v3}, Landroidx/media3/common/DrmInitData;-><init>(Ljava/lang/String;[Landroidx/media3/common/DrmInitData$SchemeData;)V

    .line 1140
    .end local v14    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .local v11, "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    if-nez v77, :cond_33

    .line 1141
    invoke-static {v12, v3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->getPlaylistProtectionSchemes(Ljava/lang/String;[Landroidx/media3/common/DrmInitData$SchemeData;)Landroidx/media3/common/DrmInitData;

    move-result-object v14

    move-object/from16 v77, v14

    move-object v14, v11

    .end local v77    # "playlistProtectionSchemes":Landroidx/media3/common/DrmInitData;
    .local v14, "playlistProtectionSchemes":Landroidx/media3/common/DrmInitData;
    goto :goto_b

    .line 1140
    .end local v14    # "playlistProtectionSchemes":Landroidx/media3/common/DrmInitData;
    .restart local v77    # "playlistProtectionSchemes":Landroidx/media3/common/DrmInitData;
    :cond_33
    move-object v14, v11

    goto :goto_b

    .line 1137
    .end local v12    # "encryptionScheme":Ljava/lang/String;
    .end local v47    # "type":Ljava/lang/String;
    .end local v85    # "segmentMediaSequence":J
    .local v3, "type":Ljava/lang/String;
    .local v11, "segmentMediaSequence":J
    .local v14, "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .restart local v83    # "encryptionScheme":Ljava/lang/String;
    :cond_34
    move-object/from16 v47, v3

    move-wide/from16 v85, v11

    move-object/from16 v12, v83

    .line 1144
    .end local v3    # "type":Ljava/lang/String;
    .end local v11    # "segmentMediaSequence":J
    .end local v83    # "encryptionScheme":Ljava/lang/String;
    .restart local v12    # "encryptionScheme":Ljava/lang/String;
    .restart local v47    # "type":Ljava/lang/String;
    .restart local v85    # "segmentMediaSequence":J
    :goto_b
    const-wide/16 v24, -0x1

    cmp-long v3, v43, v24

    if-eqz v3, :cond_36

    cmp-long v3, v45, v24

    if-eqz v3, :cond_35

    goto :goto_c

    :cond_35
    move-object v11, v7

    goto :goto_e

    .line 1146
    :cond_36
    :goto_c
    new-instance v3, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;

    .line 1156
    cmp-long v11, v43, v24

    if-eqz v11, :cond_37

    move-wide/from16 v32, v43

    goto :goto_d

    :cond_37
    move-wide/from16 v32, v22

    :goto_d
    const/16 v37, 0x0

    const/16 v38, 0x1

    const-wide/16 v24, 0x0

    const/16 v36, 0x0

    move-object/from16 v21, v3

    move-object/from16 v22, v6

    move-object/from16 v23, v19

    move/from16 v26, v60

    move-wide/from16 v27, v68

    move-object/from16 v29, v14

    move-object/from16 v30, v10

    move-object/from16 v31, v8

    move-wide/from16 v34, v45

    invoke-direct/range {v21 .. v38}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;-><init>(Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;JIJLandroidx/media3/common/DrmInitData;Ljava/lang/String;Ljava/lang/String;JJZZZ)V

    move-object v11, v3

    .line 1162
    .end local v6    # "url":Ljava/lang/String;
    .end local v7    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .end local v8    # "segmentEncryptionIV":Ljava/lang/String;
    .end local v43    # "byteRangeStart":J
    .end local v45    # "byteRangeLength":J
    .end local v47    # "type":Ljava/lang/String;
    .local v11, "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    :goto_e
    move-object/from16 v54, v0

    move-object/from16 v50, v5

    move-object v13, v12

    move-object/from16 v5, v19

    move-object/from16 v3, v49

    move-object/from16 v12, v82

    move-wide/from16 v6, v85

    move-object/from16 v0, p0

    move-object/from16 v49, v9

    move-object/from16 v19, v15

    move/from16 v15, v84

    move-wide/from16 v8, v87

    goto/16 :goto_1

    .end local v9    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .end local v12    # "encryptionScheme":Ljava/lang/String;
    .restart local v7    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .local v11, "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .restart local v83    # "encryptionScheme":Ljava/lang/String;
    :cond_38
    move-object v3, v7

    move-object v9, v11

    move-object/from16 v11, v83

    move-wide/from16 v7, v85

    .end local v83    # "encryptionScheme":Ljava/lang/String;
    .end local v85    # "segmentMediaSequence":J
    .local v3, "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .local v7, "segmentMediaSequence":J
    .restart local v9    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .local v11, "encryptionScheme":Ljava/lang/String;
    const-string v1, "#EXT-X-PART"

    invoke-virtual {v13, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_40

    .line 1164
    nop

    .line 1165
    invoke-static {v7, v8, v10, v4}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->getSegmentEncryptionIV(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1167
    .local v1, "segmentEncryptionIV":Ljava/lang/String;
    sget-object v12, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_URI:Ljava/util/regex/Pattern;

    invoke-static {v13, v12, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v12

    .line 1168
    .local v12, "url":Ljava/lang/String;
    move-object/from16 v50, v3

    .end local v3    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .local v50, "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    sget-object v3, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_ATTR_DURATION:Ljava/util/regex/Pattern;

    .line 1169
    invoke-static {v13, v3, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseDoubleAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)D

    move-result-wide v22

    move-object/from16 v54, v4

    .end local v4    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .local v54, "fullSegmentEncryptionIV":Ljava/lang/String;
    mul-double v3, v22, v25

    double-to-long v3, v3

    .line 1170
    .local v3, "partDurationUs":J
    move-object/from16 v83, v5

    .end local v5    # "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .local v83, "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_INDEPENDENT:Ljava/util/regex/Pattern;

    .line 1171
    move-object/from16 v85, v9

    const/4 v9, 0x0

    .end local v9    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .local v85, "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    invoke-static {v13, v5, v9, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalBooleanAttribute(Ljava/lang/String;Ljava/util/regex/Pattern;ZLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Z

    move-result v5

    .line 1174
    .local v5, "isIndependent":Z
    if-eqz v84, :cond_39

    invoke-interface/range {v18 .. v18}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_39

    const/4 v9, 0x1

    goto :goto_f

    :cond_39
    const/4 v9, 0x0

    :goto_f
    or-int/2addr v5, v9

    .line 1175
    sget-object v9, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_GAP:Ljava/util/regex/Pattern;

    .line 1176
    move-wide/from16 v89, v7

    const/4 v7, 0x0

    .end local v7    # "segmentMediaSequence":J
    .local v89, "segmentMediaSequence":J
    invoke-static {v13, v9, v7, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalBooleanAttribute(Ljava/lang/String;Ljava/util/regex/Pattern;ZLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Z

    move-result v8

    .line 1178
    .local v8, "isGap":Z
    sget-object v7, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_ATTR_BYTERANGE:Ljava/util/regex/Pattern;

    .line 1179
    invoke-static {v13, v7, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v7

    .line 1180
    .local v7, "byteRange":Ljava/lang/String;
    const-wide/16 v22, -0x1

    .line 1181
    .local v22, "partByteRangeLength":J
    if-eqz v7, :cond_3b

    .line 1182
    invoke-static {v7, v6}, Landroidx/media3/common/util/Util;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 1183
    .local v6, "splitByteRange":[Ljava/lang/String;
    const/4 v9, 0x0

    aget-object v24, v6, v9

    invoke-static/range {v24 .. v24}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v22

    .line 1184
    array-length v9, v6

    move-object/from16 v43, v7

    const/4 v7, 0x1

    .end local v7    # "byteRange":Ljava/lang/String;
    .local v43, "byteRange":Ljava/lang/String;
    if-le v9, v7, :cond_3a

    .line 1185
    aget-object v7, v6, v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v70

    move-wide/from16 v6, v22

    goto :goto_10

    .line 1184
    :cond_3a
    move-wide/from16 v6, v22

    goto :goto_10

    .line 1181
    .end local v6    # "splitByteRange":[Ljava/lang/String;
    .end local v43    # "byteRange":Ljava/lang/String;
    .restart local v7    # "byteRange":Ljava/lang/String;
    :cond_3b
    move-object/from16 v43, v7

    .end local v7    # "byteRange":Ljava/lang/String;
    .restart local v43    # "byteRange":Ljava/lang/String;
    move-wide/from16 v6, v22

    .line 1188
    .end local v22    # "partByteRangeLength":J
    .local v6, "partByteRangeLength":J
    :goto_10
    const-wide/16 v21, -0x1

    cmp-long v9, v6, v21

    if-nez v9, :cond_3c

    .line 1189
    const-wide/16 v70, 0x0

    .line 1191
    :cond_3c
    if-nez v14, :cond_3e

    invoke-virtual {v0}, Ljava/util/TreeMap;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_3e

    .line 1192
    invoke-virtual {v0}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v9

    move-object/from16 v86, v0

    const/4 v0, 0x0

    .end local v0    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .local v86, "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    new-array v0, v0, [Landroidx/media3/common/DrmInitData$SchemeData;

    invoke-interface {v9, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroidx/media3/common/DrmInitData$SchemeData;

    .line 1193
    .local v0, "schemeDatas":[Landroidx/media3/common/DrmInitData$SchemeData;
    new-instance v9, Landroidx/media3/common/DrmInitData;

    invoke-direct {v9, v11, v0}, Landroidx/media3/common/DrmInitData;-><init>(Ljava/lang/String;[Landroidx/media3/common/DrmInitData$SchemeData;)V

    .line 1194
    .end local v14    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .local v9, "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    if-nez v77, :cond_3d

    .line 1195
    invoke-static {v11, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->getPlaylistProtectionSchemes(Ljava/lang/String;[Landroidx/media3/common/DrmInitData$SchemeData;)Landroidx/media3/common/DrmInitData;

    move-result-object v14

    move-object/from16 v77, v14

    move-object v14, v9

    .end local v77    # "playlistProtectionSchemes":Landroidx/media3/common/DrmInitData;
    .local v14, "playlistProtectionSchemes":Landroidx/media3/common/DrmInitData;
    goto :goto_11

    .line 1194
    .end local v14    # "playlistProtectionSchemes":Landroidx/media3/common/DrmInitData;
    .restart local v77    # "playlistProtectionSchemes":Landroidx/media3/common/DrmInitData;
    :cond_3d
    move-object v14, v9

    goto :goto_11

    .line 1191
    .end local v9    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .end local v86    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .local v0, "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .local v14, "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    :cond_3e
    move-object/from16 v86, v0

    .line 1198
    .end local v0    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .restart local v86    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    :goto_11
    new-instance v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;

    move-object/from16 v21, v0

    const/16 v38, 0x0

    move-object/from16 v22, v12

    move-object/from16 v23, v19

    move-wide/from16 v24, v3

    move/from16 v26, v60

    move-wide/from16 v27, v68

    move-object/from16 v29, v14

    move-object/from16 v30, v10

    move-object/from16 v31, v1

    move-wide/from16 v32, v70

    move-wide/from16 v34, v6

    move/from16 v36, v8

    move/from16 v37, v5

    invoke-direct/range {v21 .. v38}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;-><init>(Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;JIJLandroidx/media3/common/DrmInitData;Ljava/lang/String;Ljava/lang/String;JJZZZ)V

    move-object/from16 v9, v18

    .end local v18    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .local v9, "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1213
    add-long v68, v68, v3

    .line 1214
    const-wide/16 v21, -0x1

    cmp-long v0, v6, v21

    if-eqz v0, :cond_3f

    .line 1215
    add-long v70, v70, v6

    .line 1217
    .end local v1    # "segmentEncryptionIV":Ljava/lang/String;
    .end local v3    # "partDurationUs":J
    .end local v5    # "isIndependent":Z
    .end local v6    # "partByteRangeLength":J
    .end local v8    # "isGap":Z
    .end local v12    # "url":Ljava/lang/String;
    .end local v43    # "byteRange":Ljava/lang/String;
    :cond_3f
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v18, v9

    move-object v13, v11

    move-object/from16 v5, v19

    move-object/from16 v3, v49

    move-object/from16 v11, v50

    move-object/from16 v4, v54

    move-object/from16 v12, v82

    move-object/from16 v50, v83

    move-object/from16 v49, v85

    move-object/from16 v54, v86

    move-wide/from16 v8, v87

    move-wide/from16 v6, v89

    move-object/from16 v19, v15

    move/from16 v15, v84

    goto/16 :goto_1

    .end local v50    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .end local v54    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .end local v83    # "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .end local v85    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .end local v86    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .end local v89    # "segmentMediaSequence":J
    .restart local v0    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .local v3, "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .restart local v4    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .local v5, "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .local v7, "segmentMediaSequence":J
    .local v9, "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .restart local v18    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    :cond_40
    move-object/from16 v86, v0

    move-object/from16 v50, v3

    move-object/from16 v54, v4

    move-object/from16 v83, v5

    move-wide/from16 v89, v7

    move-object/from16 v85, v9

    move-object/from16 v9, v18

    .end local v0    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .end local v3    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .end local v4    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .end local v5    # "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .end local v7    # "segmentMediaSequence":J
    .end local v18    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .local v9, "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .restart local v50    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .restart local v54    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .restart local v83    # "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .restart local v85    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .restart local v86    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .restart local v89    # "segmentMediaSequence":J
    const-string v0, "#EXT-X-DATERANGE"

    invoke-virtual {v13, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5f

    sget-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CLASS:Ljava/util/regex/Pattern;

    .line 1218
    invoke-static {v13, v0, v12, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v0

    .line 1220
    const-string v1, "com.apple.hls.interstitial"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 1221
    sget-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_ID:Ljava/util/regex/Pattern;

    invoke-static {v13, v0, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v0

    .line 1222
    .local v0, "id":Ljava/lang/String;
    const/4 v1, 0x0

    .line 1223
    .local v1, "assetUri":Landroid/net/Uri;
    sget-object v3, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_ASSET_URI:Ljava/util/regex/Pattern;

    .line 1224
    invoke-static {v13, v3, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v3

    .line 1225
    .local v3, "assetUriString":Ljava/lang/String;
    if-eqz v3, :cond_41

    .line 1226
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 1228
    :cond_41
    const/4 v4, 0x0

    .line 1229
    .local v4, "assetListUri":Landroid/net/Uri;
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_ASSET_LIST_URI:Ljava/util/regex/Pattern;

    .line 1230
    invoke-static {v13, v5, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v5

    .line 1231
    .local v5, "assetListUriString":Ljava/lang/String;
    if-eqz v5, :cond_42

    .line 1232
    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 1234
    :cond_42
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 1236
    .local v6, "startDateUnixUs":J
    sget-object v8, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_START_DATE:Ljava/util/regex/Pattern;

    .line 1237
    invoke-static {v13, v8, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v8

    .line 1238
    .local v8, "startDateUnixMsString":Ljava/lang/String;
    if-eqz v8, :cond_43

    .line 1239
    invoke-static {v8}, Landroidx/media3/common/util/Util;->parseXsDateTime(Ljava/lang/String;)J

    move-result-wide v22

    invoke-static/range {v22 .. v23}, Landroidx/media3/common/util/Util;->msToUs(J)J

    move-result-wide v6

    .line 1241
    :cond_43
    const-wide v22, -0x7fffffffffffffffL    # -4.9E-324

    .line 1243
    .local v22, "endDateUnixUs":J
    sget-object v12, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_END_DATE:Ljava/util/regex/Pattern;

    .line 1244
    invoke-static {v13, v12, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v12

    .line 1245
    .local v12, "endDateUnixMsString":Ljava/lang/String;
    if-eqz v12, :cond_44

    .line 1246
    invoke-static {v12}, Landroidx/media3/common/util/Util;->parseXsDateTime(Ljava/lang/String;)J

    move-result-wide v27

    invoke-static/range {v27 .. v28}, Landroidx/media3/common/util/Util;->msToUs(J)J

    move-result-wide v22

    move-object/from16 v27, v8

    move-object/from16 v18, v9

    move-wide/from16 v8, v22

    goto :goto_12

    .line 1245
    :cond_44
    move-object/from16 v27, v8

    move-object/from16 v18, v9

    move-wide/from16 v8, v22

    .line 1248
    .end local v9    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .end local v22    # "endDateUnixUs":J
    .local v8, "endDateUnixUs":J
    .restart local v18    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .local v27, "startDateUnixMsString":Ljava/lang/String;
    :goto_12
    new-instance v22, Ljava/util/ArrayList;

    invoke-direct/range {v22 .. v22}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v23, v22

    .line 1249
    .local v23, "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v22, v3

    .end local v3    # "assetUriString":Ljava/lang/String;
    .local v22, "assetUriString":Ljava/lang/String;
    sget-object v3, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CUE:Ljava/util/regex/Pattern;

    .line 1250
    invoke-static {v13, v3, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v3

    .line 1251
    .local v3, "cueString":Ljava/lang/String;
    const/16 v28, 0x2

    move-object/from16 v30, v5

    .end local v5    # "assetListUriString":Ljava/lang/String;
    .local v30, "assetListUriString":Ljava/lang/String;
    const-string v5, ","

    if-eqz v3, :cond_47

    .line 1252
    move-object/from16 v31, v12

    .end local v12    # "endDateUnixMsString":Ljava/lang/String;
    .local v31, "endDateUnixMsString":Ljava/lang/String;
    invoke-static {v3, v5}, Landroidx/media3/common/util/Util;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    .line 1253
    .local v12, "identifiers":[Ljava/lang/String;
    move-object/from16 v32, v3

    .end local v3    # "cueString":Ljava/lang/String;
    .local v32, "cueString":Ljava/lang/String;
    array-length v3, v12

    move-object/from16 v91, v11

    const/4 v11, 0x0

    .end local v11    # "encryptionScheme":Ljava/lang/String;
    .local v91, "encryptionScheme":Ljava/lang/String;
    :goto_13
    if-ge v11, v3, :cond_46

    aget-object v33, v12, v11

    .line 1254
    .local v33, "identifier":Ljava/lang/String;
    move/from16 v34, v3

    invoke-virtual/range {v33 .. v33}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 1255
    .end local v33    # "identifier":Ljava/lang/String;
    .local v3, "identifier":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v33

    sparse-switch v33, :sswitch_data_0

    move-object/from16 v33, v12

    .end local v12    # "identifiers":[Ljava/lang/String;
    .local v33, "identifiers":[Ljava/lang/String;
    goto :goto_14

    .end local v33    # "identifiers":[Ljava/lang/String;
    .restart local v12    # "identifiers":[Ljava/lang/String;
    :sswitch_0
    move-object/from16 v33, v12

    .end local v12    # "identifiers":[Ljava/lang/String;
    .restart local v33    # "identifiers":[Ljava/lang/String;
    const-string v12, "POST"

    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_45

    const/4 v12, 0x1

    goto :goto_15

    .end local v33    # "identifiers":[Ljava/lang/String;
    .restart local v12    # "identifiers":[Ljava/lang/String;
    :sswitch_1
    move-object/from16 v33, v12

    .end local v12    # "identifiers":[Ljava/lang/String;
    .restart local v33    # "identifiers":[Ljava/lang/String;
    const-string v12, "ONCE"

    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_45

    const/4 v12, 0x0

    goto :goto_15

    .end local v33    # "identifiers":[Ljava/lang/String;
    .restart local v12    # "identifiers":[Ljava/lang/String;
    :sswitch_2
    move-object/from16 v33, v12

    .end local v12    # "identifiers":[Ljava/lang/String;
    .restart local v33    # "identifiers":[Ljava/lang/String;
    const-string v12, "PRE"

    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_45

    move/from16 v12, v28

    goto :goto_15

    :cond_45
    :goto_14
    const/4 v12, -0x1

    :goto_15
    packed-switch v12, :pswitch_data_0

    move-object/from16 v12, v23

    .end local v23    # "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v12, "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    goto :goto_16

    .line 1259
    .end local v12    # "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v23    # "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :pswitch_0
    move-object/from16 v12, v23

    .end local v23    # "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v12    # "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v12, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1260
    nop

    .line 1253
    .end local v3    # "identifier":Ljava/lang/String;
    :goto_16
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v23, v12

    move-object/from16 v12, v33

    move/from16 v3, v34

    goto :goto_13

    .end local v33    # "identifiers":[Ljava/lang/String;
    .local v12, "identifiers":[Ljava/lang/String;
    .restart local v23    # "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_46
    move-object/from16 v33, v12

    move-object/from16 v12, v23

    .end local v23    # "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v12, "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v33    # "identifiers":[Ljava/lang/String;
    goto :goto_17

    .line 1251
    .end local v31    # "endDateUnixMsString":Ljava/lang/String;
    .end local v32    # "cueString":Ljava/lang/String;
    .end local v33    # "identifiers":[Ljava/lang/String;
    .end local v91    # "encryptionScheme":Ljava/lang/String;
    .local v3, "cueString":Ljava/lang/String;
    .restart local v11    # "encryptionScheme":Ljava/lang/String;
    .local v12, "endDateUnixMsString":Ljava/lang/String;
    .restart local v23    # "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_47
    move-object/from16 v32, v3

    move-object/from16 v91, v11

    move-object/from16 v31, v12

    move-object/from16 v12, v23

    .line 1266
    .end local v3    # "cueString":Ljava/lang/String;
    .end local v11    # "encryptionScheme":Ljava/lang/String;
    .end local v23    # "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v12, "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v31    # "endDateUnixMsString":Ljava/lang/String;
    .restart local v32    # "cueString":Ljava/lang/String;
    .restart local v91    # "encryptionScheme":Ljava/lang/String;
    :goto_17
    sget-object v3, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_ATTR_DURATION_PREFIXED:Ljava/util/regex/Pattern;

    .line 1267
    move-object/from16 v92, v10

    .end local v10    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .local v92, "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    const-wide/high16 v10, -0x4010000000000000L    # -1.0

    invoke-static {v13, v3, v10, v11, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalDoubleAttr(Ljava/lang/String;Ljava/util/regex/Pattern;DLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)D

    move-result-wide v33

    .line 1268
    .local v33, "durationSec":D
    const-wide v35, -0x7fffffffffffffffL    # -4.9E-324

    .line 1269
    .local v35, "durationUs":J
    const-wide/16 v37, 0x0

    cmpl-double v3, v33, v37

    if-ltz v3, :cond_48

    .line 1270
    mul-double v10, v33, v25

    double-to-long v10, v10

    .end local v35    # "durationUs":J
    .local v10, "durationUs":J
    goto :goto_18

    .line 1269
    .end local v10    # "durationUs":J
    .restart local v35    # "durationUs":J
    :cond_48
    move-wide/from16 v10, v35

    .line 1272
    .end local v35    # "durationUs":J
    .restart local v10    # "durationUs":J
    :goto_18
    sget-object v3, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PLANNED_DURATION:Ljava/util/regex/Pattern;

    .line 1273
    move-wide/from16 v35, v10

    const-wide/high16 v10, -0x4010000000000000L    # -1.0

    .end local v10    # "durationUs":J
    .restart local v35    # "durationUs":J
    invoke-static {v13, v3, v10, v11, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalDoubleAttr(Ljava/lang/String;Ljava/util/regex/Pattern;DLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)D

    move-result-wide v43

    .line 1274
    .local v43, "plannedDurationSec":D
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 1275
    .local v10, "plannedDurationUs":J
    cmpl-double v3, v43, v37

    if-ltz v3, :cond_49

    .line 1276
    move-wide/from16 v45, v10

    .end local v10    # "plannedDurationUs":J
    .local v45, "plannedDurationUs":J
    mul-double v10, v43, v25

    double-to-long v10, v10

    .end local v45    # "plannedDurationUs":J
    .restart local v10    # "plannedDurationUs":J
    goto :goto_19

    .line 1275
    :cond_49
    move-wide/from16 v45, v10

    .line 1278
    :goto_19
    sget-object v3, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_END_ON_NEXT:Ljava/util/regex/Pattern;

    .line 1279
    move-object/from16 v93, v14

    const/4 v14, 0x0

    .end local v14    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .local v93, "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    invoke-static {v13, v3, v14, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalBooleanAttribute(Ljava/lang/String;Ljava/util/regex/Pattern;ZLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Z

    move-result v3

    .line 1280
    .local v3, "endOnNext":Z
    sget-object v14, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_RESUME_OFFSET:Ljava/util/regex/Pattern;

    .line 1281
    move-wide/from16 v45, v10

    .end local v10    # "plannedDurationUs":J
    .restart local v45    # "plannedDurationUs":J
    const-wide/16 v10, 0x1

    invoke-static {v13, v14, v10, v11, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalDoubleAttr(Ljava/lang/String;Ljava/util/regex/Pattern;DLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)D

    move-result-wide v47

    .line 1282
    .local v47, "resumeOffsetUsDouble":D
    const-wide v94, -0x7fffffffffffffffL    # -4.9E-324

    .line 1283
    .local v94, "resumeOffsetUs":J
    cmpl-double v10, v47, v10

    if-eqz v10, :cond_4a

    .line 1284
    mul-double v10, v47, v25

    double-to-long v10, v10

    .end local v94    # "resumeOffsetUs":J
    .local v10, "resumeOffsetUs":J
    goto :goto_1a

    .line 1283
    .end local v10    # "resumeOffsetUs":J
    .restart local v94    # "resumeOffsetUs":J
    :cond_4a
    move-wide/from16 v10, v94

    .line 1286
    .end local v94    # "resumeOffsetUs":J
    .restart local v10    # "resumeOffsetUs":J
    :goto_1a
    sget-object v14, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PLAYOUT_LIMIT:Ljava/util/regex/Pattern;

    .line 1287
    move-wide/from16 v94, v10

    const-wide/high16 v10, -0x4010000000000000L    # -1.0

    .end local v10    # "resumeOffsetUs":J
    .restart local v94    # "resumeOffsetUs":J
    invoke-static {v13, v14, v10, v11, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalDoubleAttr(Ljava/lang/String;Ljava/util/regex/Pattern;DLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)D

    move-result-wide v96

    .line 1288
    .local v96, "playoutLimitSec":D
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 1289
    .local v10, "playoutLimitUs":J
    cmpl-double v14, v96, v37

    if-ltz v14, :cond_4b

    .line 1290
    move-wide/from16 v98, v10

    .end local v10    # "playoutLimitUs":J
    .local v98, "playoutLimitUs":J
    mul-double v10, v96, v25

    double-to-long v10, v10

    .end local v98    # "playoutLimitUs":J
    .restart local v10    # "playoutLimitUs":J
    goto :goto_1b

    .line 1289
    :cond_4b
    move-wide/from16 v98, v10

    .line 1292
    :goto_1b
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 1293
    .local v14, "snapTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-wide/from16 v98, v10

    .end local v10    # "playoutLimitUs":J
    .restart local v98    # "playoutLimitUs":J
    sget-object v10, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SNAP:Ljava/util/regex/Pattern;

    .line 1294
    invoke-static {v13, v10, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v10

    .line 1295
    .local v10, "snapTypesString":Ljava/lang/String;
    if-eqz v10, :cond_4e

    .line 1296
    invoke-static {v10, v5}, Landroidx/media3/common/util/Util;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    .line 1297
    .local v11, "snapTypesSplit":[Ljava/lang/String;
    move-object/from16 v23, v10

    .end local v10    # "snapTypesString":Ljava/lang/String;
    .local v23, "snapTypesString":Ljava/lang/String;
    array-length v10, v11

    move/from16 v100, v3

    const/4 v3, 0x0

    .end local v3    # "endOnNext":Z
    .local v100, "endOnNext":Z
    :goto_1c
    if-ge v3, v10, :cond_4d

    aget-object v101, v11, v3

    .line 1298
    .local v101, "snapType":Ljava/lang/String;
    move/from16 v102, v10

    invoke-virtual/range {v101 .. v101}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 1299
    .end local v101    # "snapType":Ljava/lang/String;
    .local v10, "snapType":Ljava/lang/String;
    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v101

    sparse-switch v101, :sswitch_data_1

    move-object/from16 v101, v11

    .end local v11    # "snapTypesSplit":[Ljava/lang/String;
    .local v101, "snapTypesSplit":[Ljava/lang/String;
    goto :goto_1d

    .end local v101    # "snapTypesSplit":[Ljava/lang/String;
    .restart local v11    # "snapTypesSplit":[Ljava/lang/String;
    :sswitch_3
    move-object/from16 v101, v11

    .end local v11    # "snapTypesSplit":[Ljava/lang/String;
    .restart local v101    # "snapTypesSplit":[Ljava/lang/String;
    const-string v11, "OUT"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4c

    const/4 v11, 0x1

    goto :goto_1e

    .end local v101    # "snapTypesSplit":[Ljava/lang/String;
    .restart local v11    # "snapTypesSplit":[Ljava/lang/String;
    :sswitch_4
    move-object/from16 v101, v11

    .end local v11    # "snapTypesSplit":[Ljava/lang/String;
    .restart local v101    # "snapTypesSplit":[Ljava/lang/String;
    const-string v11, "IN"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4c

    const/4 v11, 0x0

    goto :goto_1e

    :cond_4c
    :goto_1d
    const/4 v11, -0x1

    :goto_1e
    packed-switch v11, :pswitch_data_1

    goto :goto_1f

    .line 1302
    :pswitch_1
    invoke-interface {v14, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1303
    nop

    .line 1297
    .end local v10    # "snapType":Ljava/lang/String;
    :goto_1f
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v11, v101

    move/from16 v10, v102

    goto :goto_1c

    .end local v101    # "snapTypesSplit":[Ljava/lang/String;
    .restart local v11    # "snapTypesSplit":[Ljava/lang/String;
    :cond_4d
    move-object/from16 v101, v11

    .end local v11    # "snapTypesSplit":[Ljava/lang/String;
    .restart local v101    # "snapTypesSplit":[Ljava/lang/String;
    goto :goto_20

    .line 1295
    .end local v23    # "snapTypesString":Ljava/lang/String;
    .end local v100    # "endOnNext":Z
    .end local v101    # "snapTypesSplit":[Ljava/lang/String;
    .restart local v3    # "endOnNext":Z
    .local v10, "snapTypesString":Ljava/lang/String;
    :cond_4e
    move/from16 v100, v3

    move-object/from16 v23, v10

    .line 1309
    .end local v3    # "endOnNext":Z
    .end local v10    # "snapTypesString":Ljava/lang/String;
    .restart local v23    # "snapTypesString":Ljava/lang/String;
    .restart local v100    # "endOnNext":Z
    :goto_20
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1310
    .local v3, "restrictions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v10, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_RESTRICT:Ljava/util/regex/Pattern;

    .line 1311
    invoke-static {v13, v10, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v10

    .line 1312
    .local v10, "restrictionsString":Ljava/lang/String;
    if-eqz v10, :cond_51

    .line 1313
    invoke-static {v10, v5}, Landroidx/media3/common/util/Util;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1314
    .local v5, "restrictionsSplit":[Ljava/lang/String;
    array-length v11, v5

    move-object/from16 v101, v10

    const/4 v10, 0x0

    .end local v10    # "restrictionsString":Ljava/lang/String;
    .local v101, "restrictionsString":Ljava/lang/String;
    :goto_21
    if-ge v10, v11, :cond_50

    aget-object v102, v5, v10

    .line 1315
    .local v102, "restriction":Ljava/lang/String;
    move-object/from16 v103, v5

    .end local v5    # "restrictionsSplit":[Ljava/lang/String;
    .local v103, "restrictionsSplit":[Ljava/lang/String;
    invoke-virtual/range {v102 .. v102}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 1316
    .end local v102    # "restriction":Ljava/lang/String;
    .local v5, "restriction":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v102

    sparse-switch v102, :sswitch_data_2

    move/from16 v102, v11

    goto :goto_22

    :sswitch_5
    move/from16 v102, v11

    const-string v11, "SKIP"

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4f

    const/4 v11, 0x1

    goto :goto_23

    :sswitch_6
    move/from16 v102, v11

    const-string v11, "JUMP"

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4f

    const/4 v11, 0x0

    goto :goto_23

    :cond_4f
    :goto_22
    const/4 v11, -0x1

    :goto_23
    packed-switch v11, :pswitch_data_2

    goto :goto_24

    .line 1319
    :pswitch_2
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1320
    nop

    .line 1314
    .end local v5    # "restriction":Ljava/lang/String;
    :goto_24
    add-int/lit8 v10, v10, 0x1

    move/from16 v11, v102

    move-object/from16 v5, v103

    goto :goto_21

    .end local v103    # "restrictionsSplit":[Ljava/lang/String;
    .local v5, "restrictionsSplit":[Ljava/lang/String;
    :cond_50
    move-object/from16 v103, v5

    .end local v5    # "restrictionsSplit":[Ljava/lang/String;
    .restart local v103    # "restrictionsSplit":[Ljava/lang/String;
    goto :goto_25

    .line 1312
    .end local v101    # "restrictionsString":Ljava/lang/String;
    .end local v103    # "restrictionsSplit":[Ljava/lang/String;
    .restart local v10    # "restrictionsString":Ljava/lang/String;
    :cond_51
    move-object/from16 v101, v10

    .line 1327
    .end local v10    # "restrictionsString":Ljava/lang/String;
    .restart local v101    # "restrictionsString":Ljava/lang/String;
    :goto_25
    const/4 v5, 0x0

    .line 1328
    .local v5, "contentMayVary":Ljava/lang/Boolean;
    sget-object v10, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CONTENT_MAY_VARY:Ljava/util/regex/Pattern;

    .line 1329
    invoke-static {v13, v10, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v10

    .line 1331
    .local v10, "contentMayVaryString":Ljava/lang/String;
    if-eqz v10, :cond_52

    .line 1332
    const-string v11, "NO"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const/16 v21, 0x1

    xor-int/lit8 v11, v11, 0x1

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    .line 1335
    :cond_52
    const/4 v11, 0x0

    .line 1336
    .local v11, "timelineOccupies":Ljava/lang/String;
    move-object/from16 v102, v10

    .end local v10    # "contentMayVaryString":Ljava/lang/String;
    .local v102, "contentMayVaryString":Ljava/lang/String;
    sget-object v10, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_TIMELINE_OCCUPIES:Ljava/util/regex/Pattern;

    .line 1337
    invoke-static {v13, v10, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v10

    .line 1339
    .local v10, "timelineOccupiesString":Ljava/lang/String;
    if-eqz v10, :cond_54

    .line 1340
    move-object/from16 v103, v11

    .end local v11    # "timelineOccupies":Ljava/lang/String;
    .local v103, "timelineOccupies":Ljava/lang/String;
    const-string v11, "RANGE"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_53

    .line 1341
    const-string v11, "RANGE"

    .end local v103    # "timelineOccupies":Ljava/lang/String;
    .restart local v11    # "timelineOccupies":Ljava/lang/String;
    goto :goto_26

    .line 1342
    .end local v11    # "timelineOccupies":Ljava/lang/String;
    .restart local v103    # "timelineOccupies":Ljava/lang/String;
    :cond_53
    const-string v11, "POINT"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_55

    .line 1343
    const-string v11, "POINT"

    .end local v103    # "timelineOccupies":Ljava/lang/String;
    .restart local v11    # "timelineOccupies":Ljava/lang/String;
    goto :goto_26

    .line 1339
    :cond_54
    move-object/from16 v103, v11

    .line 1347
    .end local v11    # "timelineOccupies":Ljava/lang/String;
    .restart local v103    # "timelineOccupies":Ljava/lang/String;
    :cond_55
    move-object/from16 v11, v103

    .end local v103    # "timelineOccupies":Ljava/lang/String;
    .restart local v11    # "timelineOccupies":Ljava/lang/String;
    :goto_26
    const/16 v103, 0x0

    .line 1348
    .local v103, "timelineStyle":Ljava/lang/String;
    move-object/from16 v104, v10

    .end local v10    # "timelineOccupiesString":Ljava/lang/String;
    .local v104, "timelineOccupiesString":Ljava/lang/String;
    sget-object v10, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_TIMELINE_STYLE:Ljava/util/regex/Pattern;

    .line 1349
    invoke-static {v13, v10, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v10

    .line 1350
    .local v10, "timelineStyleString":Ljava/lang/String;
    if-eqz v10, :cond_57

    .line 1351
    move-object/from16 v105, v11

    .end local v11    # "timelineOccupies":Ljava/lang/String;
    .local v105, "timelineOccupies":Ljava/lang/String;
    const-string v11, "PRIMARY"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_56

    .line 1352
    const-string v103, "PRIMARY"

    move-object/from16 v11, v103

    goto :goto_27

    .line 1353
    :cond_56
    const-string v11, "HIGHLIGHT"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_58

    .line 1354
    const-string v103, "HIGHLIGHT"

    move-object/from16 v11, v103

    goto :goto_27

    .line 1350
    .end local v105    # "timelineOccupies":Ljava/lang/String;
    .restart local v11    # "timelineOccupies":Ljava/lang/String;
    :cond_57
    move-object/from16 v105, v11

    .line 1358
    .end local v11    # "timelineOccupies":Ljava/lang/String;
    .restart local v105    # "timelineOccupies":Ljava/lang/String;
    :cond_58
    move-object/from16 v11, v103

    .end local v103    # "timelineStyle":Ljava/lang/String;
    .local v11, "timelineStyle":Ljava/lang/String;
    :goto_27
    move-object/from16 v103, v10

    .end local v10    # "timelineStyleString":Ljava/lang/String;
    .local v103, "timelineStyleString":Ljava/lang/String;
    sget-object v10, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SKIP_CONTROL_OFFSET:Ljava/util/regex/Pattern;

    .line 1359
    move-object/from16 v107, v11

    move-object/from16 v106, v12

    const-wide/high16 v11, -0x4010000000000000L    # -1.0

    .end local v11    # "timelineStyle":Ljava/lang/String;
    .end local v12    # "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v106, "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v107, "timelineStyle":Ljava/lang/String;
    invoke-static {v13, v10, v11, v12, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalDoubleAttr(Ljava/lang/String;Ljava/util/regex/Pattern;DLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)D

    move-result-wide v108

    .line 1360
    .local v108, "skipControlOffsetSec":D
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 1361
    .local v10, "skipControlOffsetUs":J
    cmpl-double v12, v108, v37

    if-ltz v12, :cond_59

    .line 1362
    move-wide/from16 v110, v10

    .end local v10    # "skipControlOffsetUs":J
    .local v110, "skipControlOffsetUs":J
    mul-double v10, v108, v25

    double-to-long v10, v10

    .end local v110    # "skipControlOffsetUs":J
    .restart local v10    # "skipControlOffsetUs":J
    goto :goto_28

    .line 1361
    :cond_59
    move-wide/from16 v110, v10

    .line 1364
    :goto_28
    sget-object v12, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SKIP_CONTROL_DURATION:Ljava/util/regex/Pattern;

    .line 1365
    move-wide/from16 v110, v10

    const-wide/high16 v10, -0x4010000000000000L    # -1.0

    .end local v10    # "skipControlOffsetUs":J
    .restart local v110    # "skipControlOffsetUs":J
    invoke-static {v13, v12, v10, v11, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalDoubleAttr(Ljava/lang/String;Ljava/util/regex/Pattern;DLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)D

    move-result-wide v10

    .line 1366
    .local v10, "skipControlDurationSec":D
    const-wide v41, -0x7fffffffffffffffL    # -4.9E-324

    .line 1367
    .local v41, "skipControlDurationUs":J
    cmpl-double v12, v10, v37

    if-ltz v12, :cond_5a

    .line 1368
    move-wide/from16 v37, v8

    .end local v8    # "endDateUnixUs":J
    .local v37, "endDateUnixUs":J
    mul-double v8, v10, v25

    double-to-long v8, v8

    .end local v41    # "skipControlDurationUs":J
    .local v8, "skipControlDurationUs":J
    goto :goto_29

    .line 1367
    .end local v37    # "endDateUnixUs":J
    .local v8, "endDateUnixUs":J
    .restart local v41    # "skipControlDurationUs":J
    :cond_5a
    move-wide/from16 v37, v8

    .end local v8    # "endDateUnixUs":J
    .restart local v37    # "endDateUnixUs":J
    move-wide/from16 v8, v41

    .line 1371
    .end local v41    # "skipControlDurationUs":J
    .local v8, "skipControlDurationUs":J
    :goto_29
    sget-object v12, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SKIP_CONTROL_LABEL_ID:Ljava/util/regex/Pattern;

    .line 1372
    invoke-static {v13, v12, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v12

    .line 1375
    .local v12, "skipControlLabelId":Ljava/lang/String;
    new-instance v25, Ljava/util/ArrayList;

    invoke-direct/range {v25 .. v25}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v26, v25

    .line 1376
    .local v26, "clientDefinedAttributes":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;>;"
    const-string v25, "#EXT-X-DATERANGE:"

    move-wide/from16 v41, v10

    .end local v10    # "skipControlDurationSec":D
    .local v41, "skipControlDurationSec":D
    invoke-virtual/range {v25 .. v25}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {v13, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    .line 1377
    .local v10, "attributes":Ljava/lang/String;
    sget-object v11, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CLIENT_DEFINED_ATTRIBUTE_PREFIX:Ljava/util/regex/Pattern;

    .line 1378
    invoke-static {v2, v11, v10}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;->access$100(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;Ljava/util/regex/Pattern;Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    .line 1379
    .local v11, "matcher":Ljava/util/regex/Matcher;
    :goto_2a
    invoke-virtual {v11}, Ljava/util/regex/Matcher;->find()Z

    move-result v25

    if-eqz v25, :cond_5c

    .line 1380
    move-object/from16 v112, v13

    .end local v13    # "line":Ljava/lang/String;
    .local v112, "line":Ljava/lang/String;
    invoke-virtual {v11}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v13

    .line 1381
    .local v13, "attributePrefix":Ljava/lang/String;
    invoke-virtual {v13}, Ljava/lang/String;->hashCode()I

    move-result v25

    sparse-switch v25, :sswitch_data_3

    move-object/from16 v25, v11

    .end local v11    # "matcher":Ljava/util/regex/Matcher;
    .local v25, "matcher":Ljava/util/regex/Matcher;
    goto/16 :goto_2b

    .end local v25    # "matcher":Ljava/util/regex/Matcher;
    .restart local v11    # "matcher":Ljava/util/regex/Matcher;
    :sswitch_7
    move-object/from16 v25, v11

    .end local v11    # "matcher":Ljava/util/regex/Matcher;
    .restart local v25    # "matcher":Ljava/util/regex/Matcher;
    const-string v11, "X-SKIP-CONTROL-LABEL-ID="

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5b

    const/16 v11, 0xb

    goto/16 :goto_2c

    .end local v25    # "matcher":Ljava/util/regex/Matcher;
    .restart local v11    # "matcher":Ljava/util/regex/Matcher;
    :sswitch_8
    move-object/from16 v25, v11

    .end local v11    # "matcher":Ljava/util/regex/Matcher;
    .restart local v25    # "matcher":Ljava/util/regex/Matcher;
    const-string v11, "X-ASSET-URI="

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5b

    const/4 v11, 0x0

    goto/16 :goto_2c

    .end local v25    # "matcher":Ljava/util/regex/Matcher;
    .restart local v11    # "matcher":Ljava/util/regex/Matcher;
    :sswitch_9
    move-object/from16 v25, v11

    .end local v11    # "matcher":Ljava/util/regex/Matcher;
    .restart local v25    # "matcher":Ljava/util/regex/Matcher;
    const-string v11, "X-RESUME-OFFSET="

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5b

    move/from16 v11, v28

    goto/16 :goto_2c

    .end local v25    # "matcher":Ljava/util/regex/Matcher;
    .restart local v11    # "matcher":Ljava/util/regex/Matcher;
    :sswitch_a
    move-object/from16 v25, v11

    .end local v11    # "matcher":Ljava/util/regex/Matcher;
    .restart local v25    # "matcher":Ljava/util/regex/Matcher;
    const-string v11, "X-RESTRICT="

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5b

    const/4 v11, 0x5

    goto/16 :goto_2c

    .end local v25    # "matcher":Ljava/util/regex/Matcher;
    .restart local v11    # "matcher":Ljava/util/regex/Matcher;
    :sswitch_b
    move-object/from16 v25, v11

    .end local v11    # "matcher":Ljava/util/regex/Matcher;
    .restart local v25    # "matcher":Ljava/util/regex/Matcher;
    const-string v11, "X-SKIP-CONTROL-OFFSET="

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5b

    const/16 v11, 0x9

    goto :goto_2c

    .end local v25    # "matcher":Ljava/util/regex/Matcher;
    .restart local v11    # "matcher":Ljava/util/regex/Matcher;
    :sswitch_c
    move-object/from16 v25, v11

    .end local v11    # "matcher":Ljava/util/regex/Matcher;
    .restart local v25    # "matcher":Ljava/util/regex/Matcher;
    const-string v11, "X-SKIP-CONTROL-DURATION="

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5b

    const/16 v11, 0xa

    goto :goto_2c

    .end local v25    # "matcher":Ljava/util/regex/Matcher;
    .restart local v11    # "matcher":Ljava/util/regex/Matcher;
    :sswitch_d
    move-object/from16 v25, v11

    .end local v11    # "matcher":Ljava/util/regex/Matcher;
    .restart local v25    # "matcher":Ljava/util/regex/Matcher;
    const-string v11, "X-TIMELINE-OCCUPIES="

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5b

    const/4 v11, 0x7

    goto :goto_2c

    .end local v25    # "matcher":Ljava/util/regex/Matcher;
    .restart local v11    # "matcher":Ljava/util/regex/Matcher;
    :sswitch_e
    move-object/from16 v25, v11

    .end local v11    # "matcher":Ljava/util/regex/Matcher;
    .restart local v25    # "matcher":Ljava/util/regex/Matcher;
    const-string v11, "X-ASSET-LIST="

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5b

    const/4 v11, 0x1

    goto :goto_2c

    .end local v25    # "matcher":Ljava/util/regex/Matcher;
    .restart local v11    # "matcher":Ljava/util/regex/Matcher;
    :sswitch_f
    move-object/from16 v25, v11

    .end local v11    # "matcher":Ljava/util/regex/Matcher;
    .restart local v25    # "matcher":Ljava/util/regex/Matcher;
    const-string v11, "X-TIMELINE-STYLE="

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5b

    const/16 v11, 0x8

    goto :goto_2c

    .end local v25    # "matcher":Ljava/util/regex/Matcher;
    .restart local v11    # "matcher":Ljava/util/regex/Matcher;
    :sswitch_10
    move-object/from16 v25, v11

    .end local v11    # "matcher":Ljava/util/regex/Matcher;
    .restart local v25    # "matcher":Ljava/util/regex/Matcher;
    const-string v11, "X-PLAYOUT-LIMIT="

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5b

    const/4 v11, 0x3

    goto :goto_2c

    .end local v25    # "matcher":Ljava/util/regex/Matcher;
    .restart local v11    # "matcher":Ljava/util/regex/Matcher;
    :sswitch_11
    move-object/from16 v25, v11

    .end local v11    # "matcher":Ljava/util/regex/Matcher;
    .restart local v25    # "matcher":Ljava/util/regex/Matcher;
    const-string v11, "X-CONTENT-MAY-VARY="

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5b

    const/4 v11, 0x6

    goto :goto_2c

    .end local v25    # "matcher":Ljava/util/regex/Matcher;
    .restart local v11    # "matcher":Ljava/util/regex/Matcher;
    :sswitch_12
    move-object/from16 v25, v11

    .end local v11    # "matcher":Ljava/util/regex/Matcher;
    .restart local v25    # "matcher":Ljava/util/regex/Matcher;
    const-string v11, "X-SNAP="

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5b

    const/4 v11, 0x4

    goto :goto_2c

    :cond_5b
    :goto_2b
    const/4 v11, -0x1

    :goto_2c
    packed-switch v11, :pswitch_data_3

    .line 1397
    nop

    .line 1400
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v11

    const/16 v21, 0x1

    add-int/lit8 v11, v11, -0x1

    move-object/from16 v113, v12

    const/4 v12, 0x0

    .end local v12    # "skipControlLabelId":Ljava/lang/String;
    .local v113, "skipControlLabelId":Ljava/lang/String;
    invoke-virtual {v13, v12, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    .line 1398
    invoke-static {v10, v11, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseClientDefinedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;

    move-result-object v11

    .line 1397
    move-object/from16 v12, v26

    .end local v26    # "clientDefinedAttributes":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;>;"
    .local v12, "clientDefinedAttributes":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;>;"
    invoke-interface {v12, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    .line 1395
    .end local v113    # "skipControlLabelId":Ljava/lang/String;
    .local v12, "skipControlLabelId":Ljava/lang/String;
    .restart local v26    # "clientDefinedAttributes":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;>;"
    :pswitch_3
    move-object/from16 v113, v12

    move-object/from16 v12, v26

    .line 1405
    .end local v13    # "attributePrefix":Ljava/lang/String;
    .end local v26    # "clientDefinedAttributes":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;>;"
    .local v12, "clientDefinedAttributes":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;>;"
    .restart local v113    # "skipControlLabelId":Ljava/lang/String;
    :goto_2d
    move-object/from16 v26, v12

    move-object/from16 v11, v25

    move-object/from16 v13, v112

    move-object/from16 v12, v113

    goto/16 :goto_2a

    .line 1408
    .end local v25    # "matcher":Ljava/util/regex/Matcher;
    .end local v112    # "line":Ljava/lang/String;
    .end local v113    # "skipControlLabelId":Ljava/lang/String;
    .restart local v11    # "matcher":Ljava/util/regex/Matcher;
    .local v12, "skipControlLabelId":Ljava/lang/String;
    .local v13, "line":Ljava/lang/String;
    .restart local v26    # "clientDefinedAttributes":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;>;"
    :cond_5c
    move-object/from16 v25, v11

    move-object/from16 v113, v12

    move-object/from16 v112, v13

    move-object/from16 v12, v26

    .end local v11    # "matcher":Ljava/util/regex/Matcher;
    .end local v13    # "line":Ljava/lang/String;
    .end local v26    # "clientDefinedAttributes":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;>;"
    .local v12, "clientDefinedAttributes":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;>;"
    .restart local v25    # "matcher":Ljava/util/regex/Matcher;
    .restart local v112    # "line":Ljava/lang/String;
    .restart local v113    # "skipControlLabelId":Ljava/lang/String;
    move-object/from16 v11, v52

    .end local v52    # "interstitialBuilderMap":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;>;"
    .local v11, "interstitialBuilderMap":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;>;"
    invoke-virtual {v11, v0}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5d

    .line 1409
    invoke-virtual {v11, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    goto :goto_2e

    .line 1410
    :cond_5d
    new-instance v13, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    invoke-direct {v13, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;-><init>(Ljava/lang/String;)V

    .line 1411
    :goto_2e
    invoke-virtual {v13, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setAssetUri(Landroid/net/Uri;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1412
    invoke-virtual {v13, v4}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setAssetListUri(Landroid/net/Uri;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1413
    invoke-virtual {v13, v6, v7}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setStartDateUnixUs(J)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1414
    move-wide/from16 v114, v6

    move-wide/from16 v6, v37

    .end local v37    # "endDateUnixUs":J
    .local v6, "endDateUnixUs":J
    .local v114, "startDateUnixUs":J
    invoke-virtual {v13, v6, v7}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setEndDateUnixUs(J)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1415
    move-wide/from16 v6, v35

    .end local v35    # "durationUs":J
    .local v6, "durationUs":J
    .restart local v37    # "endDateUnixUs":J
    invoke-virtual {v13, v6, v7}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setDurationUs(J)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1416
    move-wide/from16 v6, v45

    .end local v45    # "plannedDurationUs":J
    .local v6, "plannedDurationUs":J
    .restart local v35    # "durationUs":J
    invoke-virtual {v13, v6, v7}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setPlannedDurationUs(J)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1417
    move-object/from16 v26, v1

    move-object/from16 v1, v106

    .end local v106    # "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v1, "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v26, "assetUri":Landroid/net/Uri;
    invoke-virtual {v13, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setCue(Ljava/util/List;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1418
    move/from16 v1, v100

    .end local v100    # "endOnNext":Z
    .local v1, "endOnNext":Z
    .restart local v106    # "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v13, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setEndOnNext(Z)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1419
    move-wide/from16 v6, v94

    .end local v94    # "resumeOffsetUs":J
    .local v6, "resumeOffsetUs":J
    .restart local v45    # "plannedDurationUs":J
    invoke-virtual {v13, v6, v7}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setResumeOffsetUs(J)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1420
    move-wide/from16 v6, v98

    .end local v98    # "playoutLimitUs":J
    .local v6, "playoutLimitUs":J
    .restart local v94    # "resumeOffsetUs":J
    invoke-virtual {v13, v6, v7}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setPlayoutLimitUs(J)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1421
    invoke-virtual {v13, v14}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setSnapTypes(Ljava/util/List;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1422
    invoke-virtual {v13, v3}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setRestrictions(Ljava/util/List;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1423
    invoke-virtual {v13, v12}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setClientDefinedAttributes(Ljava/util/List;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1424
    invoke-virtual {v13, v5}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setContentMayVary(Ljava/lang/Boolean;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1425
    move-object/from16 v1, v105

    .end local v105    # "timelineOccupies":Ljava/lang/String;
    .local v1, "timelineOccupies":Ljava/lang/String;
    .restart local v100    # "endOnNext":Z
    invoke-virtual {v13, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setTimelineOccupies(Ljava/lang/String;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1426
    move-object/from16 v1, v107

    .end local v107    # "timelineStyle":Ljava/lang/String;
    .local v1, "timelineStyle":Ljava/lang/String;
    .restart local v105    # "timelineOccupies":Ljava/lang/String;
    invoke-virtual {v13, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setTimelineStyle(Ljava/lang/String;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1427
    move-object/from16 v52, v3

    move-object/from16 v28, v4

    move-wide/from16 v3, v110

    .end local v4    # "assetListUri":Landroid/net/Uri;
    .end local v110    # "skipControlOffsetUs":J
    .local v3, "skipControlOffsetUs":J
    .local v28, "assetListUri":Landroid/net/Uri;
    .local v52, "restrictions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v13, v3, v4}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setSkipControlOffsetUs(J)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1428
    invoke-virtual {v13, v8, v9}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setSkipControlDurationUs(J)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1429
    move-object/from16 v1, v113

    .end local v113    # "skipControlLabelId":Ljava/lang/String;
    .local v1, "skipControlLabelId":Ljava/lang/String;
    .restart local v107    # "timelineStyle":Ljava/lang/String;
    invoke-virtual {v13, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->setSkipControlLabelId(Ljava/lang/String;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    move-result-object v13

    .line 1430
    .local v13, "interstitialBuilder":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;
    invoke-virtual {v11, v0, v13}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1431
    .end local v0    # "id":Ljava/lang/String;
    .end local v1    # "skipControlLabelId":Ljava/lang/String;
    .end local v3    # "skipControlOffsetUs":J
    .end local v5    # "contentMayVary":Ljava/lang/Boolean;
    .end local v6    # "playoutLimitUs":J
    .end local v8    # "skipControlDurationUs":J
    .end local v10    # "attributes":Ljava/lang/String;
    .end local v12    # "clientDefinedAttributes":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ClientDefinedAttribute;>;"
    .end local v13    # "interstitialBuilder":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;
    .end local v14    # "snapTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v22    # "assetUriString":Ljava/lang/String;
    .end local v23    # "snapTypesString":Ljava/lang/String;
    .end local v25    # "matcher":Ljava/util/regex/Matcher;
    .end local v26    # "assetUri":Landroid/net/Uri;
    .end local v27    # "startDateUnixMsString":Ljava/lang/String;
    .end local v28    # "assetListUri":Landroid/net/Uri;
    .end local v30    # "assetListUriString":Ljava/lang/String;
    .end local v31    # "endDateUnixMsString":Ljava/lang/String;
    .end local v32    # "cueString":Ljava/lang/String;
    .end local v33    # "durationSec":D
    .end local v35    # "durationUs":J
    .end local v37    # "endDateUnixUs":J
    .end local v41    # "skipControlDurationSec":D
    .end local v43    # "plannedDurationSec":D
    .end local v45    # "plannedDurationUs":J
    .end local v47    # "resumeOffsetUsDouble":D
    .end local v52    # "restrictions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v94    # "resumeOffsetUs":J
    .end local v96    # "playoutLimitSec":D
    .end local v100    # "endOnNext":Z
    .end local v101    # "restrictionsString":Ljava/lang/String;
    .end local v102    # "contentMayVaryString":Ljava/lang/String;
    .end local v103    # "timelineStyleString":Ljava/lang/String;
    .end local v104    # "timelineOccupiesString":Ljava/lang/String;
    .end local v105    # "timelineOccupies":Ljava/lang/String;
    .end local v106    # "cue":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v107    # "timelineStyle":Ljava/lang/String;
    .end local v108    # "skipControlOffsetSec":D
    .end local v114    # "startDateUnixUs":J
    move-object/from16 v5, v20

    move-object/from16 v4, v54

    move-object/from16 v12, v85

    move-wide/from16 v6, v89

    move-object/from16 v13, v91

    move-object/from16 v10, v92

    goto/16 :goto_33

    .line 1220
    .end local v18    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .end local v91    # "encryptionScheme":Ljava/lang/String;
    .end local v92    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .end local v93    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .end local v112    # "line":Ljava/lang/String;
    .restart local v9    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .local v10, "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .local v11, "encryptionScheme":Ljava/lang/String;
    .local v13, "line":Ljava/lang/String;
    .local v14, "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .local v52, "interstitialBuilderMap":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;>;"
    :cond_5e
    move-object/from16 v18, v9

    move-object/from16 v92, v10

    move-object/from16 v91, v11

    move-object/from16 v112, v13

    move-object/from16 v93, v14

    move-object/from16 v11, v52

    .end local v9    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .end local v10    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .end local v13    # "line":Ljava/lang/String;
    .end local v14    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .end local v52    # "interstitialBuilderMap":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;>;"
    .local v11, "interstitialBuilderMap":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;>;"
    .restart local v18    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .restart local v91    # "encryptionScheme":Ljava/lang/String;
    .restart local v92    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .restart local v93    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .restart local v112    # "line":Ljava/lang/String;
    goto :goto_2f

    .line 1217
    .end local v18    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .end local v91    # "encryptionScheme":Ljava/lang/String;
    .end local v92    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .end local v93    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .end local v112    # "line":Ljava/lang/String;
    .restart local v9    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .restart local v10    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .local v11, "encryptionScheme":Ljava/lang/String;
    .restart local v13    # "line":Ljava/lang/String;
    .restart local v14    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .restart local v52    # "interstitialBuilderMap":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;>;"
    :cond_5f
    move-object/from16 v18, v9

    move-object/from16 v92, v10

    move-object/from16 v91, v11

    move-object/from16 v112, v13

    move-object/from16 v93, v14

    move-object/from16 v11, v52

    .line 1431
    .end local v9    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .end local v10    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .end local v13    # "line":Ljava/lang/String;
    .end local v14    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .end local v52    # "interstitialBuilderMap":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;>;"
    .local v11, "interstitialBuilderMap":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;>;"
    .restart local v18    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .restart local v91    # "encryptionScheme":Ljava/lang/String;
    .restart local v92    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .restart local v93    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .restart local v112    # "line":Ljava/lang/String;
    :goto_2f
    const-string v0, "#"

    move-object/from16 v1, v112

    .end local v112    # "line":Ljava/lang/String;
    .local v1, "line":Ljava/lang/String;
    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_66

    .line 1433
    nop

    .line 1434
    move-object/from16 v4, v54

    move-wide/from16 v6, v89

    move-object/from16 v10, v92

    .end local v54    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .end local v89    # "segmentMediaSequence":J
    .end local v92    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .local v4, "fullSegmentEncryptionIV":Ljava/lang/String;
    .local v6, "segmentMediaSequence":J
    .restart local v10    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    invoke-static {v6, v7, v10, v4}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->getSegmentEncryptionIV(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1436
    .local v0, "segmentEncryptionIV":Ljava/lang/String;
    add-long v6, v6, v27

    .line 1437
    invoke-static {v1, v15, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->replaceVariableReferences(Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v3

    .line 1438
    .local v3, "segmentUri":Ljava/lang/String;
    move-object/from16 v5, v20

    .end local v20    # "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .local v5, "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    invoke-virtual {v5, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    .line 1439
    .local v8, "inferredInitSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    const-wide/16 v12, -0x1

    cmp-long v9, v66, v12

    if-nez v9, :cond_60

    .line 1441
    const-wide/16 v64, 0x0

    goto :goto_30

    .line 1442
    :cond_60
    if-eqz v72, :cond_61

    if-nez v19, :cond_61

    if-nez v8, :cond_61

    .line 1448
    new-instance v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    const/16 v27, 0x0

    const/16 v28, 0x0

    const-wide/16 v23, 0x0

    move-object/from16 v21, v9

    move-object/from16 v22, v3

    move-wide/from16 v25, v64

    invoke-direct/range {v21 .. v28}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;-><init>(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;)V

    move-object v8, v9

    .line 1455
    invoke-virtual {v5, v3, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1458
    :cond_61
    :goto_30
    if-nez v93, :cond_63

    invoke-virtual/range {v86 .. v86}, Ljava/util/TreeMap;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_63

    .line 1459
    invoke-virtual/range {v86 .. v86}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v9

    const/4 v12, 0x0

    new-array v12, v12, [Landroidx/media3/common/DrmInitData$SchemeData;

    invoke-interface {v9, v12}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [Landroidx/media3/common/DrmInitData$SchemeData;

    .line 1460
    .local v9, "schemeDatas":[Landroidx/media3/common/DrmInitData$SchemeData;
    new-instance v12, Landroidx/media3/common/DrmInitData;

    move-object/from16 v13, v91

    .end local v91    # "encryptionScheme":Ljava/lang/String;
    .local v13, "encryptionScheme":Ljava/lang/String;
    invoke-direct {v12, v13, v9}, Landroidx/media3/common/DrmInitData;-><init>(Ljava/lang/String;[Landroidx/media3/common/DrmInitData$SchemeData;)V

    .line 1461
    .end local v93    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .local v12, "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    if-nez v77, :cond_62

    .line 1462
    invoke-static {v13, v9}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->getPlaylistProtectionSchemes(Ljava/lang/String;[Landroidx/media3/common/DrmInitData$SchemeData;)Landroidx/media3/common/DrmInitData;

    move-result-object v14

    move-object/from16 v77, v14

    move-object v14, v12

    .end local v77    # "playlistProtectionSchemes":Landroidx/media3/common/DrmInitData;
    .local v14, "playlistProtectionSchemes":Landroidx/media3/common/DrmInitData;
    goto :goto_31

    .line 1461
    .end local v14    # "playlistProtectionSchemes":Landroidx/media3/common/DrmInitData;
    .restart local v77    # "playlistProtectionSchemes":Landroidx/media3/common/DrmInitData;
    :cond_62
    move-object v14, v12

    goto :goto_31

    .line 1458
    .end local v9    # "schemeDatas":[Landroidx/media3/common/DrmInitData$SchemeData;
    .end local v12    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .end local v13    # "encryptionScheme":Ljava/lang/String;
    .restart local v91    # "encryptionScheme":Ljava/lang/String;
    .restart local v93    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    :cond_63
    move-object/from16 v13, v91

    .line 1466
    .end local v91    # "encryptionScheme":Ljava/lang/String;
    .restart local v13    # "encryptionScheme":Ljava/lang/String;
    move-object/from16 v14, v93

    .end local v93    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .local v14, "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    :goto_31
    new-instance v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    .line 1469
    if-eqz v19, :cond_64

    move-object/from16 v23, v19

    goto :goto_32

    :cond_64
    move-object/from16 v23, v8

    :goto_32
    move-object/from16 v21, v9

    move-object/from16 v22, v3

    move-object/from16 v24, v82

    move-wide/from16 v25, v57

    move/from16 v27, v60

    move-wide/from16 v28, v61

    move-object/from16 v30, v14

    move-object/from16 v31, v10

    move-object/from16 v32, v0

    move-wide/from16 v33, v64

    move-wide/from16 v35, v66

    move/from16 v37, v75

    move-object/from16 v38, v18

    invoke-direct/range {v21 .. v38}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;-><init>(Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;Ljava/lang/String;JIJLandroidx/media3/common/DrmInitData;Ljava/lang/String;Ljava/lang/String;JJZLjava/util/List;)V

    .line 1466
    move-object/from16 v12, v85

    .end local v85    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .local v12, "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    invoke-interface {v12, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1481
    add-long v61, v61, v57

    .line 1482
    move-wide/from16 v68, v61

    .line 1483
    const-wide/16 v57, 0x0

    .line 1484
    const-string v9, ""

    .line 1485
    .end local v82    # "segmentTitle":Ljava/lang/String;
    .local v9, "segmentTitle":Ljava/lang/String;
    new-instance v20, Ljava/util/ArrayList;

    invoke-direct/range {v20 .. v20}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v18, v20

    .line 1486
    const-wide/16 v20, -0x1

    cmp-long v20, v66, v20

    if-eqz v20, :cond_65

    .line 1487
    add-long v64, v64, v66

    .line 1489
    :cond_65
    const-wide/16 v66, -0x1

    .line 1490
    const/16 v75, 0x0

    .line 1491
    .end local v0    # "segmentEncryptionIV":Ljava/lang/String;
    .end local v3    # "segmentUri":Ljava/lang/String;
    .end local v8    # "inferredInitSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v20, v5

    move-object/from16 v52, v11

    move-object/from16 v5, v19

    move-object/from16 v3, v49

    move-object/from16 v11, v50

    move-object/from16 v50, v83

    move-object/from16 v54, v86

    move-object/from16 v49, v12

    move-object/from16 v19, v15

    move/from16 v15, v84

    move-object v12, v9

    move-wide/from16 v8, v87

    goto/16 :goto_1

    .line 1431
    .end local v4    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .end local v5    # "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .end local v6    # "segmentMediaSequence":J
    .end local v9    # "segmentTitle":Ljava/lang/String;
    .end local v10    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .end local v12    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .end local v13    # "encryptionScheme":Ljava/lang/String;
    .end local v14    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .restart local v20    # "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .restart local v54    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .restart local v82    # "segmentTitle":Ljava/lang/String;
    .restart local v85    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .restart local v89    # "segmentMediaSequence":J
    .restart local v91    # "encryptionScheme":Ljava/lang/String;
    .restart local v92    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .restart local v93    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    :cond_66
    move-object/from16 v5, v20

    move-object/from16 v4, v54

    move-object/from16 v12, v85

    move-wide/from16 v6, v89

    move-object/from16 v13, v91

    move-object/from16 v10, v92

    .line 907
    .end local v1    # "line":Ljava/lang/String;
    .end local v11    # "interstitialBuilderMap":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;>;"
    .end local v86    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .end local v87    # "mediaSequence":J
    .end local v89    # "segmentMediaSequence":J
    .end local v91    # "encryptionScheme":Ljava/lang/String;
    .end local v92    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .end local v93    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .local v3, "baseUri":Ljava/lang/String;
    .restart local v4    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .local v7, "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .local v8, "mediaSequence":J
    .restart local v10    # "fullSegmentEncryptionKeyUri":Ljava/lang/String;
    .restart local v14    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .local v49, "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .local v50, "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .restart local v52    # "interstitialBuilderMap":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;>;"
    .local v54, "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .local v83, "encryptionScheme":Ljava/lang/String;
    .local v85, "segmentMediaSequence":J
    :goto_33
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v20, v5

    move-object/from16 v52, v11

    move-object/from16 v5, v19

    move-object/from16 v3, v49

    move-object/from16 v11, v50

    move-object/from16 v50, v83

    move-object/from16 v54, v86

    move-wide/from16 v8, v87

    move-object/from16 v14, v93

    move-object/from16 v49, v12

    move-object/from16 v19, v15

    move-object/from16 v12, v82

    move/from16 v15, v84

    .end local v3    # "baseUri":Ljava/lang/String;
    .end local v7    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .end local v8    # "mediaSequence":J
    .end local v14    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .end local v20    # "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .end local v52    # "interstitialBuilderMap":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;>;"
    .end local v54    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .end local v85    # "segmentMediaSequence":J
    .restart local v5    # "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .restart local v6    # "segmentMediaSequence":J
    .restart local v11    # "interstitialBuilderMap":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;>;"
    .restart local v12    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .restart local v13    # "encryptionScheme":Ljava/lang/String;
    .local v49, "baseUri":Ljava/lang/String;
    .local v50, "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .local v83, "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .restart local v86    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .restart local v87    # "mediaSequence":J
    .restart local v93    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    goto/16 :goto_1

    .line 1494
    .end local v12    # "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .end local v13    # "encryptionScheme":Ljava/lang/String;
    .end local v84    # "hasIndependentSegmentsTag":Z
    .end local v86    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .end local v87    # "mediaSequence":J
    .end local v93    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .restart local v3    # "baseUri":Ljava/lang/String;
    .local v5, "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .restart local v8    # "mediaSequence":J
    .local v11, "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .restart local v14    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .local v15, "hasIndependentSegmentsTag":Z
    .local v19, "variableDefinitions":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v20    # "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .local v49, "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .local v50, "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .restart local v52    # "interstitialBuilderMap":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;>;"
    .restart local v54    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .local v83, "encryptionScheme":Ljava/lang/String;
    :cond_67
    move-wide/from16 v87, v8

    move-object/from16 v93, v14

    move/from16 v84, v15

    move-object/from16 v15, v19

    move-object/from16 v0, v49

    move-object/from16 v86, v54

    move-object/from16 v13, v83

    const/4 v12, 0x0

    move-object/from16 v49, v3

    move-object/from16 v19, v5

    move-object/from16 v5, v20

    move-object/from16 v83, v50

    move-object/from16 v50, v11

    move-object/from16 v11, v52

    .end local v3    # "baseUri":Ljava/lang/String;
    .end local v8    # "mediaSequence":J
    .end local v14    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    .end local v20    # "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .end local v52    # "interstitialBuilderMap":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;>;"
    .end local v54    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .local v0, "segments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .local v5, "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .local v11, "interstitialBuilderMap":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;>;"
    .restart local v13    # "encryptionScheme":Ljava/lang/String;
    .local v15, "variableDefinitions":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .local v19, "initializationSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .local v49, "baseUri":Ljava/lang/String;
    .local v50, "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .local v83, "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .restart local v84    # "hasIndependentSegmentsTag":Z
    .restart local v86    # "currentSchemeDatas":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData$SchemeData;>;"
    .restart local v87    # "mediaSequence":J
    .restart local v93    # "cachedDrmInitData":Landroidx/media3/common/DrmInitData;
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 1495
    .local v1, "renditionReportMap":Ljava/util/Map;, "Ljava/util/Map<Landroid/net/Uri;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_34
    invoke-interface/range {v83 .. v83}, Ljava/util/List;->size()I

    move-result v8

    if-ge v3, v8, :cond_6b

    .line 1496
    move-object/from16 v8, v83

    .end local v83    # "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .local v8, "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;

    .line 1497
    .local v9, "renditionReport":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;
    move-object/from16 v83, v13

    .end local v13    # "encryptionScheme":Ljava/lang/String;
    .local v83, "encryptionScheme":Ljava/lang/String;
    iget-wide v12, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;->lastMediaSequence:J

    .line 1498
    .local v12, "lastMediaSequence":J
    const-wide/16 v25, -0x1

    cmp-long v14, v12, v25

    if-nez v14, :cond_68

    .line 1499
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v14

    move-object/from16 v54, v4

    move-object/from16 v17, v5

    .end local v4    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .end local v5    # "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .local v17, "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .local v54, "fullSegmentEncryptionIV":Ljava/lang/String;
    int-to-long v4, v14

    add-long v4, v87, v4

    invoke-interface/range {v18 .. v18}, Ljava/util/List;->isEmpty()Z

    move-result v14

    move-wide/from16 v89, v6

    .end local v6    # "segmentMediaSequence":J
    .restart local v89    # "segmentMediaSequence":J
    int-to-long v6, v14

    sub-long v12, v4, v6

    goto :goto_35

    .line 1498
    .end local v17    # "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .end local v54    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .end local v89    # "segmentMediaSequence":J
    .restart local v4    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .restart local v5    # "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .restart local v6    # "segmentMediaSequence":J
    :cond_68
    move-object/from16 v54, v4

    move-object/from16 v17, v5

    move-wide/from16 v89, v6

    .line 1501
    .end local v4    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .end local v5    # "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .end local v6    # "segmentMediaSequence":J
    .restart local v17    # "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .restart local v54    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .restart local v89    # "segmentMediaSequence":J
    :goto_35
    iget v4, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;->lastPartIndex:I

    .line 1502
    .local v4, "lastPartIndex":I
    const/4 v5, -0x1

    if-ne v4, v5, :cond_6a

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v80, v6

    if-eqz v6, :cond_6a

    .line 1504
    invoke-interface/range {v18 .. v18}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_69

    invoke-static {v0}, Lcom/google/common/collect/Iterables;->getLast(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    iget-object v6, v6, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->parts:Ljava/util/List;

    goto :goto_36

    :cond_69
    move-object/from16 v6, v18

    .line 1505
    .local v6, "lastParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    :goto_36
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    const/4 v14, 0x1

    add-int/lit8 v4, v7, -0x1

    goto :goto_37

    .line 1502
    .end local v6    # "lastParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    :cond_6a
    const/4 v14, 0x1

    .line 1507
    :goto_37
    iget-object v6, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;->playlistUri:Landroid/net/Uri;

    new-instance v7, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;

    iget-object v5, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;->playlistUri:Landroid/net/Uri;

    invoke-direct {v7, v5, v12, v13, v4}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;-><init>(Landroid/net/Uri;JI)V

    invoke-interface {v1, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1495
    .end local v4    # "lastPartIndex":I
    .end local v9    # "renditionReport":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;
    .end local v12    # "lastMediaSequence":J
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v5, v17

    move-object/from16 v4, v54

    move-object/from16 v13, v83

    move-wide/from16 v6, v89

    const/4 v12, 0x0

    move-object/from16 v83, v8

    goto :goto_34

    .end local v8    # "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .end local v17    # "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .end local v54    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .end local v89    # "segmentMediaSequence":J
    .local v4, "fullSegmentEncryptionIV":Ljava/lang/String;
    .restart local v5    # "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .local v6, "segmentMediaSequence":J
    .restart local v13    # "encryptionScheme":Ljava/lang/String;
    .local v83, "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    :cond_6b
    move-object/from16 v54, v4

    move-object/from16 v17, v5

    move-wide/from16 v89, v6

    move-object/from16 v8, v83

    const/4 v14, 0x1

    move-object/from16 v83, v13

    .line 1512
    .end local v3    # "i":I
    .end local v4    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .end local v5    # "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .end local v6    # "segmentMediaSequence":J
    .end local v13    # "encryptionScheme":Ljava/lang/String;
    .restart local v8    # "renditionReports":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$RenditionReport;>;"
    .restart local v17    # "urlToInferredInitSegment":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    .restart local v54    # "fullSegmentEncryptionIV":Ljava/lang/String;
    .local v83, "encryptionScheme":Ljava/lang/String;
    .restart local v89    # "segmentMediaSequence":J
    if-eqz v50, :cond_6c

    .line 1513
    move-object/from16 v9, v18

    move-object/from16 v7, v50

    .end local v18    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .end local v50    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .restart local v7    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .local v9, "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_38

    .line 1512
    .end local v7    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .end local v9    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .restart local v18    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .restart local v50    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    :cond_6c
    move-object/from16 v9, v18

    move-object/from16 v7, v50

    .line 1516
    .end local v18    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .end local v50    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .restart local v7    # "preloadPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .restart local v9    # "trailingParts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    :goto_38
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1517
    .local v3, "interstitials":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;"
    invoke-virtual {v11}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_39
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;

    .line 1518
    .local v5, "interstitialBuilder":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;
    invoke-virtual {v5}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;->build()Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;

    move-result-object v6

    .line 1519
    .local v6, "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    if-eqz v6, :cond_6d

    .line 1520
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1522
    .end local v5    # "interstitialBuilder":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial$Builder;
    .end local v6    # "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    :cond_6d
    goto :goto_39

    .line 1524
    :cond_6e
    cmp-long v4, v39, v22

    if-nez v4, :cond_6f

    move-object/from16 v4, p1

    if-eqz v4, :cond_70

    iget-boolean v5, v4, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->hasProgramDateTime:Z

    if-eqz v5, :cond_70

    .line 1530
    iget-wide v5, v4, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    .end local v39    # "playlistStartTimeUs":J
    .local v5, "playlistStartTimeUs":J
    goto :goto_3a

    .line 1524
    .end local v5    # "playlistStartTimeUs":J
    .restart local v39    # "playlistStartTimeUs":J
    :cond_6f
    move-object/from16 v4, p1

    .line 1532
    :cond_70
    move-wide/from16 v5, v39

    .end local v39    # "playlistStartTimeUs":J
    .restart local v5    # "playlistStartTimeUs":J
    :goto_3a
    new-instance v12, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    .line 1534
    invoke-virtual/range {p3 .. p3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v13

    cmp-long v18, v5, v22

    if-eqz v18, :cond_71

    move/from16 v41, v14

    goto :goto_3b

    :cond_71
    const/16 v41, 0x0

    :goto_3b
    move-object/from16 v21, v12

    move/from16 v22, v79

    move-object/from16 v23, v13

    move-object/from16 v24, v51

    move-wide/from16 v25, v73

    move/from16 v27, v63

    move-wide/from16 v28, v5

    move/from16 v30, v53

    move/from16 v31, v59

    move-wide/from16 v32, v87

    move/from16 v34, v78

    move-wide/from16 v35, v55

    move-wide/from16 v37, v80

    move/from16 v39, v84

    move/from16 v40, v16

    move-object/from16 v42, v77

    move-object/from16 v43, v0

    move-object/from16 v44, v9

    move-object/from16 v45, v76

    move-object/from16 v46, v1

    move-object/from16 v47, v3

    move-object/from16 v48, v19

    invoke-direct/range {v21 .. v48}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;-><init>(ILjava/lang/String;Ljava/util/List;JZJZIJIJJZZZLandroidx/media3/common/DrmInitData;Ljava/util/List;Ljava/util/List;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ServerControl;Ljava/util/Map;Ljava/util/List;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;)V

    .line 1532
    return-object v12

    nop

    :sswitch_data_0
    .sparse-switch
        0x13683 -> :sswitch_2
        0x251681 -> :sswitch_1
        0x2590a0 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        0x925 -> :sswitch_4
        0x1332e -> :sswitch_3
    .end sparse-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :sswitch_data_2
    .sparse-switch
        0x22ec2e -> :sswitch_6
        0x26dd7f -> :sswitch_5
    .end sparse-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
    .end packed-switch

    :sswitch_data_3
    .sparse-switch
        -0x7f5b7c02 -> :sswitch_12
        -0x6ddab8e6 -> :sswitch_11
        -0x8e0f436 -> :sswitch_10
        -0x22a979d -> :sswitch_f
        0x17ad642d -> :sswitch_e
        0x32acec39 -> :sswitch_d
        0x3f8488e0 -> :sswitch_c
        0x4bf74f81 -> :sswitch_b
        0x57c501cc -> :sswitch_a
        0x6837ce7f -> :sswitch_9
        0x6c2295e3 -> :sswitch_8
        0x7c029fc0 -> :sswitch_7
    .end sparse-switch

    :pswitch_data_3
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
    .end packed-switch
.end method

.method private static parseMultivariantPlaylist(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;Landroid/net/Uri;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .locals 63
    .param p0, "iterator"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;
    .param p1, "playlistUri"    # Landroid/net/Uri;
    .param p2, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 440
    move-object/from16 v0, p2

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 441
    .local v1, "baseUri":Ljava/lang/String;
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 442
    .local v2, "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 443
    .local v3, "variableDefinitions":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object v15, v4

    .line 444
    .local v15, "variants":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;>;"
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object v14, v4

    .line 445
    .local v14, "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object v13, v4

    .line 446
    .local v13, "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object v12, v4

    .line 447
    .local v12, "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 448
    .local v11, "closedCaptions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object v10, v4

    .line 449
    .local v10, "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object v9, v4

    .line 450
    .local v9, "sessionKeyDrmInitData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/common/DrmInitData;>;"
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object v8, v4

    .line 451
    .local v8, "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const/4 v4, 0x0

    .line 452
    .local v4, "muxedAudioFormat":Landroidx/media3/common/Format;
    const/4 v5, 0x0

    .line 453
    .local v5, "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Format;>;"
    const/4 v6, 0x0

    .line 454
    .local v6, "noClosedCaptions":Z
    const/4 v7, 0x0

    .line 455
    .local v7, "hasIndependentSegmentsTag":Z
    const/16 v16, 0x0

    move/from16 v18, v6

    move/from16 v19, v7

    move-object/from16 v20, v16

    .line 458
    .end local v6    # "noClosedCaptions":Z
    .end local v7    # "hasIndependentSegmentsTag":Z
    .local v18, "noClosedCaptions":Z
    .local v19, "hasIndependentSegmentsTag":Z
    .local v20, "contentSteeringInfo":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$ContentSteeringInfo;
    :goto_0
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;->hasNext()Z

    move-result v6

    const-string v7, "/"

    move-object/from16 v16, v4

    .end local v4    # "muxedAudioFormat":Landroidx/media3/common/Format;
    .local v16, "muxedAudioFormat":Landroidx/media3/common/Format;
    const-string v4, "application/x-mpegURL"

    move-object/from16 v17, v5

    .end local v5    # "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Format;>;"
    .local v17, "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Format;>;"
    const/16 v23, 0x0

    if-eqz v6, :cond_1a

    .line 459
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;->next()Ljava/lang/String;

    move-result-object v6

    .line 461
    .local v6, "line":Ljava/lang/String;
    const-string v5, "#EXT"

    invoke-virtual {v6, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 463
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 465
    :cond_0
    const-string v5, "#EXT-X-I-FRAME-STREAM-INF"

    invoke-virtual {v6, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    .line 467
    .local v5, "isIFrameOnlyVariant":Z
    move-object/from16 v26, v11

    .end local v11    # "closedCaptions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v26, "closedCaptions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    const-string v11, "#EXT-X-DEFINE"

    invoke-virtual {v6, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 469
    sget-object v4, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_NAME:Ljava/util/regex/Pattern;

    .line 470
    invoke-static {v6, v4, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v4

    .line 471
    .local v4, "variableName":Ljava/lang/String;
    if-eqz v4, :cond_1

    .line 472
    invoke-static {v4, v3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->verifyVariableNameNotContainedOrThrow(Ljava/lang/String;Ljava/util/Map;)V

    .line 473
    sget-object v7, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_VALUE:Ljava/util/regex/Pattern;

    .line 475
    invoke-static {v6, v7, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v7

    .line 473
    invoke-virtual {v3, v4, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v11, p1

    goto :goto_1

    .line 477
    :cond_1
    sget-object v7, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_QUERY_PARAM:Ljava/util/regex/Pattern;

    .line 478
    invoke-static {v6, v7, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v4

    .line 479
    invoke-static {v4, v3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->verifyVariableNameNotContainedOrThrow(Ljava/lang/String;Ljava/util/Map;)V

    .line 480
    move-object/from16 v11, p1

    invoke-virtual {v11, v4}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 481
    .local v7, "value":Ljava/lang/String;
    if-eqz v7, :cond_2

    .line 485
    invoke-virtual {v3, v4, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 487
    .end local v4    # "variableName":Ljava/lang/String;
    .end local v7    # "value":Ljava/lang/String;
    :goto_1
    move-object/from16 v27, v8

    goto/16 :goto_3

    .line 482
    .restart local v4    # "variableName":Ljava/lang/String;
    .restart local v7    # "value":Ljava/lang/String;
    :cond_2
    move-object/from16 v21, v7

    .end local v7    # "value":Ljava/lang/String;
    .local v21, "value":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "QUERYPARAM \""

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, "\" not found in playlist URI"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v11, 0x0

    invoke-static {v7, v11}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v7

    throw v7

    .line 487
    .end local v4    # "variableName":Ljava/lang/String;
    .end local v21    # "value":Ljava/lang/String;
    :cond_3
    const-string v11, "#EXT-X-INDEPENDENT-SEGMENTS"

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 488
    const/4 v4, 0x1

    move-object/from16 v61, v1

    move-object v1, v2

    move/from16 v19, v4

    move-object/from16 v27, v8

    move-object/from16 v35, v9

    move-object/from16 v39, v10

    move-object/from16 v38, v12

    move-object/from16 v37, v13

    move-object/from16 v36, v14

    .end local v19    # "hasIndependentSegmentsTag":Z
    .local v4, "hasIndependentSegmentsTag":Z
    goto/16 :goto_f

    .line 489
    .end local v4    # "hasIndependentSegmentsTag":Z
    .restart local v19    # "hasIndependentSegmentsTag":Z
    :cond_4
    const-string v11, "#EXT-X-MEDIA"

    invoke-virtual {v6, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_5

    .line 492
    invoke-virtual {v10, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v27, v8

    goto/16 :goto_3

    .line 493
    :cond_5
    const-string v11, "#EXT-X-SESSION-KEY"

    invoke-virtual {v6, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 494
    sget-object v4, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_KEYFORMAT:Ljava/util/regex/Pattern;

    .line 495
    const-string v7, "identity"

    invoke-static {v6, v4, v7, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v4

    .line 497
    .local v4, "keyFormat":Ljava/lang/String;
    nop

    .line 498
    invoke-static {v6, v4, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseDrmSchemeData(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Landroidx/media3/common/DrmInitData$SchemeData;

    move-result-object v7

    .line 499
    .local v7, "schemeData":Landroidx/media3/common/DrmInitData$SchemeData;
    if-eqz v7, :cond_6

    .line 500
    sget-object v11, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_METHOD:Ljava/util/regex/Pattern;

    invoke-static {v6, v11, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v11

    .line 501
    .local v11, "method":Ljava/lang/String;
    move-object/from16 v21, v4

    .end local v4    # "keyFormat":Ljava/lang/String;
    .local v21, "keyFormat":Ljava/lang/String;
    invoke-static {v11}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseEncryptionScheme(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 502
    .local v4, "scheme":Ljava/lang/String;
    move-object/from16 v22, v11

    .end local v11    # "method":Ljava/lang/String;
    .local v22, "method":Ljava/lang/String;
    new-instance v11, Landroidx/media3/common/DrmInitData;

    move-object/from16 v27, v8

    const/4 v8, 0x1

    .end local v8    # "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v27, "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    new-array v8, v8, [Landroidx/media3/common/DrmInitData$SchemeData;

    aput-object v7, v8, v23

    invoke-direct {v11, v4, v8}, Landroidx/media3/common/DrmInitData;-><init>(Ljava/lang/String;[Landroidx/media3/common/DrmInitData$SchemeData;)V

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 499
    .end local v21    # "keyFormat":Ljava/lang/String;
    .end local v22    # "method":Ljava/lang/String;
    .end local v27    # "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v4, "keyFormat":Ljava/lang/String;
    .restart local v8    # "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_6
    move-object/from16 v21, v4

    move-object/from16 v27, v8

    .line 504
    .end local v4    # "keyFormat":Ljava/lang/String;
    .end local v7    # "schemeData":Landroidx/media3/common/DrmInitData$SchemeData;
    .end local v8    # "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v27    # "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :goto_2
    goto :goto_3

    .end local v27    # "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v8    # "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_7
    move-object/from16 v27, v8

    .end local v8    # "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v27    # "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v8, "#EXT-X-CONTENT-STEERING"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 505
    if-nez v20, :cond_8

    .line 511
    sget-object v4, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SERVER_URI:Ljava/util/regex/Pattern;

    .line 512
    invoke-static {v6, v4, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v4

    .line 513
    .local v4, "serverUriString":Ljava/lang/String;
    invoke-static {v1, v4}, Landroidx/media3/common/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    .line 515
    .local v7, "serverUri":Landroid/net/Uri;
    sget-object v8, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PATHWAY_ID:Ljava/util/regex/Pattern;

    .line 516
    invoke-static {v6, v8, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v8

    .line 517
    .local v8, "pathwayId":Ljava/lang/String;
    new-instance v11, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$ContentSteeringInfo;

    invoke-direct {v11, v7, v8}, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$ContentSteeringInfo;-><init>(Landroid/net/Uri;Ljava/lang/String;)V

    move-object v4, v11

    .line 518
    .end local v7    # "serverUri":Landroid/net/Uri;
    .end local v8    # "pathwayId":Ljava/lang/String;
    .end local v20    # "contentSteeringInfo":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$ContentSteeringInfo;
    .local v4, "contentSteeringInfo":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$ContentSteeringInfo;
    move-object/from16 v61, v1

    move-object v1, v2

    move-object/from16 v20, v4

    move-object/from16 v35, v9

    move-object/from16 v39, v10

    move-object/from16 v38, v12

    move-object/from16 v37, v13

    move-object/from16 v36, v14

    goto/16 :goto_f

    .line 506
    .end local v4    # "contentSteeringInfo":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$ContentSteeringInfo;
    .restart local v20    # "contentSteeringInfo":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$ContentSteeringInfo;
    :cond_8
    const-string v4, "The #EXT-X-CONTENT-STEERING tag must not appear more than once in a multivariant playlist"

    const/4 v7, 0x0

    invoke-static {v4, v7}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v4

    throw v4

    .line 518
    :cond_9
    const-string v8, "#EXT-X-STREAM-INF"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_b

    if-eqz v5, :cond_a

    goto :goto_4

    .line 650
    .end local v5    # "isIFrameOnlyVariant":Z
    .end local v27    # "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v8, "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_a
    :goto_3
    move-object/from16 v61, v1

    move-object v1, v2

    move-object/from16 v35, v9

    move-object/from16 v39, v10

    move-object/from16 v38, v12

    move-object/from16 v37, v13

    move-object/from16 v36, v14

    .end local v8    # "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v27    # "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    goto/16 :goto_f

    .line 519
    .restart local v5    # "isIFrameOnlyVariant":Z
    :cond_b
    :goto_4
    const-string v8, "CLOSED-CAPTIONS=NONE"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    or-int v8, v18, v8

    .line 520
    .end local v18    # "noClosedCaptions":Z
    .local v8, "noClosedCaptions":Z
    if-eqz v5, :cond_c

    const/16 v11, 0x4000

    goto :goto_5

    :cond_c
    move/from16 v11, v23

    .line 521
    .local v11, "roleFlags":I
    :goto_5
    move/from16 v18, v8

    .end local v8    # "noClosedCaptions":Z
    .restart local v18    # "noClosedCaptions":Z
    sget-object v8, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_BANDWIDTH:Ljava/util/regex/Pattern;

    invoke-static {v6, v8, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseIntAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)I

    move-result v8

    .line 522
    .local v8, "peakBitrate":I
    move-object/from16 v35, v9

    .end local v9    # "sessionKeyDrmInitData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/common/DrmInitData;>;"
    .local v35, "sessionKeyDrmInitData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/common/DrmInitData;>;"
    sget-object v9, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_AVERAGE_BANDWIDTH:Ljava/util/regex/Pattern;

    move-object/from16 v36, v14

    const/4 v14, -0x1

    .end local v14    # "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v36, "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    invoke-static {v6, v9, v14, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalIntAttr(Ljava/lang/String;Ljava/util/regex/Pattern;ILandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)I

    move-result v9

    .line 523
    .local v9, "averageBitrate":I
    sget-object v14, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_VIDEO_RANGE:Ljava/util/regex/Pattern;

    .line 524
    invoke-static {v6, v14, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v14

    .line 525
    .local v14, "videoRange":Ljava/lang/String;
    move-object/from16 v37, v13

    .end local v13    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v37, "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    sget-object v13, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CODECS:Ljava/util/regex/Pattern;

    .line 526
    invoke-static {v6, v13, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v13

    .line 527
    .local v13, "codecs":Ljava/lang/String;
    move-object/from16 v38, v12

    .end local v12    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v38, "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    sget-object v12, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SUPPLEMENTAL_CODECS:Ljava/util/regex/Pattern;

    .line 528
    invoke-static {v6, v12, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v12

    .line 530
    .local v12, "supplementalCodecsStrings":Ljava/lang/String;
    const/16 v21, 0x0

    .line 531
    .local v21, "supplementalCodecs":Ljava/lang/String;
    const/16 v28, 0x0

    .line 532
    .local v28, "supplementalProfiles":Ljava/lang/String;
    move-object/from16 v39, v10

    .end local v10    # "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v39, "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v10, ","

    if-eqz v12, :cond_e

    .line 533
    invoke-static {v12, v10}, Landroidx/media3/common/util/Util;->splitAtFirst(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v29

    .line 535
    .local v29, "supplementalCodecsString":[Ljava/lang/String;
    move-object/from16 v40, v12

    .end local v12    # "supplementalCodecsStrings":Ljava/lang/String;
    .local v40, "supplementalCodecsStrings":Ljava/lang/String;
    aget-object v12, v29, v23

    invoke-static {v12, v7}, Landroidx/media3/common/util/Util;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 536
    .local v7, "codecsAndProfiles":[Ljava/lang/String;
    aget-object v21, v7, v23

    .line 537
    array-length v12, v7

    move-object/from16 v41, v2

    const/4 v2, 0x1

    .end local v2    # "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    .local v41, "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    if-le v12, v2, :cond_d

    .line 538
    aget-object v28, v7, v2

    move-object/from16 v2, v21

    move-object/from16 v7, v28

    goto :goto_6

    .line 537
    :cond_d
    move-object/from16 v2, v21

    move-object/from16 v7, v28

    goto :goto_6

    .line 532
    .end local v7    # "codecsAndProfiles":[Ljava/lang/String;
    .end local v29    # "supplementalCodecsString":[Ljava/lang/String;
    .end local v40    # "supplementalCodecsStrings":Ljava/lang/String;
    .end local v41    # "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    .restart local v2    # "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    .restart local v12    # "supplementalCodecsStrings":Ljava/lang/String;
    :cond_e
    move-object/from16 v41, v2

    move-object/from16 v40, v12

    .end local v2    # "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    .end local v12    # "supplementalCodecsStrings":Ljava/lang/String;
    .restart local v40    # "supplementalCodecsStrings":Ljava/lang/String;
    .restart local v41    # "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    move-object/from16 v2, v21

    move-object/from16 v7, v28

    .line 541
    .end local v21    # "supplementalCodecs":Ljava/lang/String;
    .end local v28    # "supplementalProfiles":Ljava/lang/String;
    .local v2, "supplementalCodecs":Ljava/lang/String;
    .local v7, "supplementalProfiles":Ljava/lang/String;
    :goto_6
    const/4 v12, 0x0

    .line 542
    .local v12, "colorInfo":Landroidx/media3/common/ColorInfo;
    move/from16 v42, v11

    move-object/from16 v21, v12

    const/4 v12, 0x2

    .end local v11    # "roleFlags":I
    .end local v12    # "colorInfo":Landroidx/media3/common/ColorInfo;
    .local v21, "colorInfo":Landroidx/media3/common/ColorInfo;
    .local v42, "roleFlags":I
    invoke-static {v13, v12}, Landroidx/media3/common/util/Util;->getCodecsOfType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    .line 543
    .local v11, "videoCodecs":Ljava/lang/String;
    invoke-static {v14, v11, v2, v7}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->isDolbyVisionFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_11

    .line 545
    nop

    .line 546
    invoke-static {v13, v2, v7}, Landroidx/media3/common/util/Util;->getColorInfoForDolbyVision(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroidx/media3/common/ColorInfo;

    move-result-object v12

    .line 548
    .end local v21    # "colorInfo":Landroidx/media3/common/ColorInfo;
    .restart local v12    # "colorInfo":Landroidx/media3/common/ColorInfo;
    if-eqz v2, :cond_f

    move-object/from16 v21, v2

    goto :goto_7

    :cond_f
    move-object/from16 v21, v11

    :goto_7
    move-object/from16 v11, v21

    .line 549
    move-object/from16 v43, v2

    const/4 v2, 0x2

    .end local v2    # "supplementalCodecs":Ljava/lang/String;
    .local v43, "supplementalCodecs":Ljava/lang/String;
    invoke-static {v13, v2}, Landroidx/media3/common/util/Util;->getCodecsWithoutType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 550
    .local v2, "nonVideoCodecs":Ljava/lang/String;
    if-eqz v2, :cond_10

    move-object/from16 v22, v7

    .end local v7    # "supplementalProfiles":Ljava/lang/String;
    .local v22, "supplementalProfiles":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_8

    .end local v22    # "supplementalProfiles":Ljava/lang/String;
    .restart local v7    # "supplementalProfiles":Ljava/lang/String;
    :cond_10
    move-object/from16 v22, v7

    .end local v7    # "supplementalProfiles":Ljava/lang/String;
    .restart local v22    # "supplementalProfiles":Ljava/lang/String;
    move-object v7, v11

    :goto_8
    move-object v13, v7

    goto :goto_9

    .line 543
    .end local v12    # "colorInfo":Landroidx/media3/common/ColorInfo;
    .end local v22    # "supplementalProfiles":Ljava/lang/String;
    .end local v43    # "supplementalCodecs":Ljava/lang/String;
    .local v2, "supplementalCodecs":Ljava/lang/String;
    .restart local v7    # "supplementalProfiles":Ljava/lang/String;
    .restart local v21    # "colorInfo":Landroidx/media3/common/ColorInfo;
    :cond_11
    move-object/from16 v43, v2

    move-object/from16 v22, v7

    .end local v2    # "supplementalCodecs":Ljava/lang/String;
    .end local v7    # "supplementalProfiles":Ljava/lang/String;
    .restart local v22    # "supplementalProfiles":Ljava/lang/String;
    .restart local v43    # "supplementalCodecs":Ljava/lang/String;
    move-object/from16 v12, v21

    .line 553
    .end local v21    # "colorInfo":Landroidx/media3/common/ColorInfo;
    .restart local v12    # "colorInfo":Landroidx/media3/common/ColorInfo;
    :goto_9
    sget-object v2, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_RESOLUTION:Ljava/util/regex/Pattern;

    .line 554
    invoke-static {v6, v2, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v2

    .line 557
    .local v2, "resolutionString":Ljava/lang/String;
    if-eqz v2, :cond_14

    .line 558
    const-string v7, "x"

    invoke-static {v2, v7}, Landroidx/media3/common/util/Util;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 559
    .local v7, "widthAndHeight":[Ljava/lang/String;
    aget-object v10, v7, v23

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    .line 560
    .local v10, "width":I
    const/16 v21, 0x1

    aget-object v21, v7, v21

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v21

    .line 561
    .local v21, "height":I
    if-lez v10, :cond_12

    if-gtz v21, :cond_13

    .line 563
    :cond_12
    const/4 v10, -0x1

    .line 564
    const/16 v21, -0x1

    .line 566
    .end local v7    # "widthAndHeight":[Ljava/lang/String;
    :cond_13
    move/from16 v7, v21

    goto :goto_a

    .line 567
    .end local v10    # "width":I
    .end local v21    # "height":I
    :cond_14
    const/4 v10, -0x1

    .line 568
    .restart local v10    # "width":I
    const/16 v21, -0x1

    move/from16 v7, v21

    .line 570
    .local v7, "height":I
    :goto_a
    const/high16 v21, -0x40800000    # -1.0f

    .line 571
    .local v21, "frameRate":F
    move-object/from16 v25, v2

    .end local v2    # "resolutionString":Ljava/lang/String;
    .local v25, "resolutionString":Ljava/lang/String;
    sget-object v2, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_FRAME_RATE:Ljava/util/regex/Pattern;

    .line 572
    invoke-static {v6, v2, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v2

    .line 573
    .local v2, "frameRateString":Ljava/lang/String;
    if-eqz v2, :cond_15

    .line 574
    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v21

    move-object/from16 v23, v2

    move/from16 v2, v21

    goto :goto_b

    .line 573
    :cond_15
    move-object/from16 v23, v2

    move/from16 v2, v21

    .line 576
    .end local v21    # "frameRate":F
    .local v2, "frameRate":F
    .local v23, "frameRateString":Ljava/lang/String;
    :goto_b
    const/high16 v21, -0x40800000    # -1.0f

    .line 577
    .local v21, "selectionPriority":F
    move-object/from16 v44, v11

    .end local v11    # "videoCodecs":Ljava/lang/String;
    .local v44, "videoCodecs":Ljava/lang/String;
    sget-object v11, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SCORE:Ljava/util/regex/Pattern;

    .line 578
    invoke-static {v6, v11, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v11

    .line 579
    .local v11, "selectionPriorityString":Ljava/lang/String;
    if-eqz v11, :cond_16

    .line 580
    invoke-static {v11}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v21

    move-object/from16 v45, v11

    move/from16 v11, v21

    goto :goto_c

    .line 579
    :cond_16
    move-object/from16 v45, v11

    move/from16 v11, v21

    .line 583
    .end local v21    # "selectionPriority":F
    .local v11, "selectionPriority":F
    .local v45, "selectionPriorityString":Ljava/lang/String;
    :goto_c
    move-object/from16 v21, v14

    .end local v14    # "videoRange":Ljava/lang/String;
    .local v21, "videoRange":Ljava/lang/String;
    sget-object v14, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PATHWAY_ID:Ljava/util/regex/Pattern;

    .line 584
    invoke-static {v6, v14, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v14

    .line 585
    .local v14, "pathwayId":Ljava/lang/String;
    move-object/from16 v55, v14

    .end local v14    # "pathwayId":Ljava/lang/String;
    .local v55, "pathwayId":Ljava/lang/String;
    sget-object v14, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_VIDEO:Ljava/util/regex/Pattern;

    .line 586
    invoke-static {v6, v14, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v14

    .line 587
    .local v14, "videoGroupId":Ljava/lang/String;
    move-object/from16 v56, v14

    .end local v14    # "videoGroupId":Ljava/lang/String;
    .local v56, "videoGroupId":Ljava/lang/String;
    sget-object v14, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_AUDIO:Ljava/util/regex/Pattern;

    .line 588
    invoke-static {v6, v14, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v14

    .line 589
    .local v14, "audioGroupId":Ljava/lang/String;
    move-object/from16 v57, v14

    .end local v14    # "audioGroupId":Ljava/lang/String;
    .local v57, "audioGroupId":Ljava/lang/String;
    sget-object v14, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SUBTITLES:Ljava/util/regex/Pattern;

    .line 590
    invoke-static {v6, v14, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v14

    .line 591
    .local v14, "subtitlesGroupId":Ljava/lang/String;
    move-object/from16 v58, v14

    .end local v14    # "subtitlesGroupId":Ljava/lang/String;
    .local v58, "subtitlesGroupId":Ljava/lang/String;
    sget-object v14, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CLOSED_CAPTIONS:Ljava/util/regex/Pattern;

    .line 592
    invoke-static {v6, v14, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v14

    .line 594
    .local v14, "closedCaptionsGroupId":Ljava/lang/String;
    move-object/from16 v59, v14

    .end local v14    # "closedCaptionsGroupId":Ljava/lang/String;
    .local v59, "closedCaptionsGroupId":Ljava/lang/String;
    sget-object v14, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_STABLE_VARIANT_ID:Ljava/util/regex/Pattern;

    .line 595
    invoke-static {v6, v14, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v14

    .line 598
    .local v14, "stableVariantId":Ljava/lang/String;
    if-eqz v5, :cond_17

    .line 599
    move/from16 v60, v5

    .end local v5    # "isIFrameOnlyVariant":Z
    .local v60, "isIFrameOnlyVariant":Z
    sget-object v5, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_URI:Ljava/util/regex/Pattern;

    .line 601
    invoke-static {v6, v5, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v5

    .line 600
    invoke-static {v1, v5}, Landroidx/media3/common/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .local v5, "uri":Landroid/net/Uri;
    goto :goto_d

    .line 602
    .end local v60    # "isIFrameOnlyVariant":Z
    .local v5, "isIFrameOnlyVariant":Z
    :cond_17
    move/from16 v60, v5

    .end local v5    # "isIFrameOnlyVariant":Z
    .restart local v60    # "isIFrameOnlyVariant":Z
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_19

    .line 607
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;->next()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->replaceVariableReferences(Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v5

    .line 608
    .end local v6    # "line":Ljava/lang/String;
    .local v5, "line":Ljava/lang/String;
    invoke-static {v1, v5}, Landroidx/media3/common/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    move-object/from16 v62, v6

    move-object v6, v5

    move-object/from16 v5, v62

    .line 611
    .local v5, "uri":Landroid/net/Uri;
    .restart local v6    # "line":Ljava/lang/String;
    :goto_d
    move-object/from16 v24, v6

    .end local v6    # "line":Ljava/lang/String;
    .local v24, "line":Ljava/lang/String;
    new-instance v6, Landroidx/media3/common/Format$Builder;

    invoke-direct {v6}, Landroidx/media3/common/Format$Builder;-><init>()V

    .line 613
    move-object/from16 v61, v1

    .end local v1    # "baseUri":Ljava/lang/String;
    .local v61, "baseUri":Ljava/lang/String;
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v6, v1}, Landroidx/media3/common/Format$Builder;->setId(I)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 614
    invoke-virtual {v1, v4}, Landroidx/media3/common/Format$Builder;->setContainerMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 615
    invoke-virtual {v1, v13}, Landroidx/media3/common/Format$Builder;->setCodecs(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 616
    invoke-virtual {v1, v9}, Landroidx/media3/common/Format$Builder;->setAverageBitrate(I)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 617
    invoke-virtual {v1, v8}, Landroidx/media3/common/Format$Builder;->setPeakBitrate(I)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 618
    invoke-virtual {v1, v10}, Landroidx/media3/common/Format$Builder;->setWidth(I)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 619
    invoke-virtual {v1, v7}, Landroidx/media3/common/Format$Builder;->setHeight(I)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 620
    invoke-virtual {v1, v2}, Landroidx/media3/common/Format$Builder;->setFrameRate(F)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 621
    invoke-virtual {v1, v11}, Landroidx/media3/common/Format$Builder;->setSelectionPriority(F)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 622
    move/from16 v4, v42

    .end local v42    # "roleFlags":I
    .local v4, "roleFlags":I
    invoke-virtual {v1, v4}, Landroidx/media3/common/Format$Builder;->setRoleFlags(I)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 623
    invoke-virtual {v1, v12}, Landroidx/media3/common/Format$Builder;->setColorInfo(Landroidx/media3/common/ColorInfo;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 624
    invoke-virtual {v1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v1

    .line 625
    .local v1, "format":Landroidx/media3/common/Format;
    new-instance v6, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;

    move-object/from16 v46, v6

    move-object/from16 v47, v5

    move-object/from16 v48, v1

    move-object/from16 v49, v56

    move-object/from16 v50, v57

    move-object/from16 v51, v58

    move-object/from16 v52, v59

    move-object/from16 v53, v55

    move-object/from16 v54, v14

    invoke-direct/range {v46 .. v54}, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;-><init>(Landroid/net/Uri;Landroidx/media3/common/Format;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 635
    .local v6, "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    invoke-virtual {v15, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 636
    move-object/from16 v42, v1

    move-object/from16 v1, v41

    .end local v41    # "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    .local v1, "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    .local v42, "format":Landroidx/media3/common/Format;
    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v28

    check-cast v28, Ljava/util/ArrayList;

    .line 637
    .local v28, "variantInfosForUrl":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;"
    if-nez v28, :cond_18

    .line 638
    new-instance v29, Ljava/util/ArrayList;

    invoke-direct/range {v29 .. v29}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v28, v29

    .line 639
    move/from16 v41, v2

    move-object/from16 v2, v28

    .end local v28    # "variantInfosForUrl":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;"
    .local v2, "variantInfosForUrl":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;"
    .local v41, "frameRate":F
    invoke-virtual {v1, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    .line 637
    .end local v41    # "frameRate":F
    .local v2, "frameRate":F
    .restart local v28    # "variantInfosForUrl":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;"
    :cond_18
    move/from16 v41, v2

    .end local v2    # "frameRate":F
    .restart local v41    # "frameRate":F
    move-object/from16 v2, v28

    .line 641
    .end local v28    # "variantInfosForUrl":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;"
    .local v2, "variantInfosForUrl":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;"
    :goto_e
    move/from16 v46, v4

    .end local v4    # "roleFlags":I
    .local v46, "roleFlags":I
    new-instance v4, Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;

    move-object/from16 v28, v4

    move/from16 v29, v9

    move/from16 v30, v8

    move-object/from16 v31, v56

    move-object/from16 v32, v57

    move-object/from16 v33, v58

    move-object/from16 v34, v59

    invoke-direct/range {v28 .. v34}, Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v6, v24

    .line 650
    .end local v2    # "variantInfosForUrl":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;"
    .end local v5    # "uri":Landroid/net/Uri;
    .end local v7    # "height":I
    .end local v8    # "peakBitrate":I
    .end local v9    # "averageBitrate":I
    .end local v10    # "width":I
    .end local v11    # "selectionPriority":F
    .end local v12    # "colorInfo":Landroidx/media3/common/ColorInfo;
    .end local v13    # "codecs":Ljava/lang/String;
    .end local v14    # "stableVariantId":Ljava/lang/String;
    .end local v21    # "videoRange":Ljava/lang/String;
    .end local v22    # "supplementalProfiles":Ljava/lang/String;
    .end local v23    # "frameRateString":Ljava/lang/String;
    .end local v24    # "line":Ljava/lang/String;
    .end local v25    # "resolutionString":Ljava/lang/String;
    .end local v40    # "supplementalCodecsStrings":Ljava/lang/String;
    .end local v41    # "frameRate":F
    .end local v42    # "format":Landroidx/media3/common/Format;
    .end local v43    # "supplementalCodecs":Ljava/lang/String;
    .end local v44    # "videoCodecs":Ljava/lang/String;
    .end local v45    # "selectionPriorityString":Ljava/lang/String;
    .end local v46    # "roleFlags":I
    .end local v55    # "pathwayId":Ljava/lang/String;
    .end local v56    # "videoGroupId":Ljava/lang/String;
    .end local v57    # "audioGroupId":Ljava/lang/String;
    .end local v58    # "subtitlesGroupId":Ljava/lang/String;
    .end local v59    # "closedCaptionsGroupId":Ljava/lang/String;
    .end local v60    # "isIFrameOnlyVariant":Z
    .local v6, "line":Ljava/lang/String;
    :goto_f
    move-object v2, v1

    move-object/from16 v4, v16

    move-object/from16 v5, v17

    move-object/from16 v11, v26

    move-object/from16 v8, v27

    move-object/from16 v9, v35

    move-object/from16 v14, v36

    move-object/from16 v13, v37

    move-object/from16 v12, v38

    move-object/from16 v10, v39

    move-object/from16 v1, v61

    goto/16 :goto_0

    .line 603
    .end local v61    # "baseUri":Ljava/lang/String;
    .local v1, "baseUri":Ljava/lang/String;
    .local v2, "frameRate":F
    .restart local v7    # "height":I
    .restart local v8    # "peakBitrate":I
    .restart local v9    # "averageBitrate":I
    .restart local v10    # "width":I
    .restart local v11    # "selectionPriority":F
    .restart local v12    # "colorInfo":Landroidx/media3/common/ColorInfo;
    .restart local v13    # "codecs":Ljava/lang/String;
    .restart local v14    # "stableVariantId":Ljava/lang/String;
    .restart local v21    # "videoRange":Ljava/lang/String;
    .restart local v22    # "supplementalProfiles":Ljava/lang/String;
    .restart local v23    # "frameRateString":Ljava/lang/String;
    .restart local v25    # "resolutionString":Ljava/lang/String;
    .restart local v40    # "supplementalCodecsStrings":Ljava/lang/String;
    .local v41, "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    .local v42, "roleFlags":I
    .restart local v43    # "supplementalCodecs":Ljava/lang/String;
    .restart local v44    # "videoCodecs":Ljava/lang/String;
    .restart local v45    # "selectionPriorityString":Ljava/lang/String;
    .restart local v55    # "pathwayId":Ljava/lang/String;
    .restart local v56    # "videoGroupId":Ljava/lang/String;
    .restart local v57    # "audioGroupId":Ljava/lang/String;
    .restart local v58    # "subtitlesGroupId":Ljava/lang/String;
    .restart local v59    # "closedCaptionsGroupId":Ljava/lang/String;
    .restart local v60    # "isIFrameOnlyVariant":Z
    :cond_19
    move-object/from16 v61, v1

    move-object/from16 v1, v41

    move/from16 v41, v2

    .end local v2    # "frameRate":F
    .local v1, "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    .local v41, "frameRate":F
    .restart local v61    # "baseUri":Ljava/lang/String;
    const-string v2, "#EXT-X-STREAM-INF must be followed by another line"

    const/4 v4, 0x0

    invoke-static {v2, v4}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v2

    throw v2

    .line 653
    .end local v6    # "line":Ljava/lang/String;
    .end local v7    # "height":I
    .end local v21    # "videoRange":Ljava/lang/String;
    .end local v22    # "supplementalProfiles":Ljava/lang/String;
    .end local v23    # "frameRateString":Ljava/lang/String;
    .end local v25    # "resolutionString":Ljava/lang/String;
    .end local v26    # "closedCaptions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v27    # "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v35    # "sessionKeyDrmInitData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/common/DrmInitData;>;"
    .end local v36    # "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v37    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v38    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v39    # "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v40    # "supplementalCodecsStrings":Ljava/lang/String;
    .end local v41    # "frameRate":F
    .end local v42    # "roleFlags":I
    .end local v43    # "supplementalCodecs":Ljava/lang/String;
    .end local v44    # "videoCodecs":Ljava/lang/String;
    .end local v45    # "selectionPriorityString":Ljava/lang/String;
    .end local v55    # "pathwayId":Ljava/lang/String;
    .end local v56    # "videoGroupId":Ljava/lang/String;
    .end local v57    # "audioGroupId":Ljava/lang/String;
    .end local v58    # "subtitlesGroupId":Ljava/lang/String;
    .end local v59    # "closedCaptionsGroupId":Ljava/lang/String;
    .end local v60    # "isIFrameOnlyVariant":Z
    .end local v61    # "baseUri":Ljava/lang/String;
    .local v1, "baseUri":Ljava/lang/String;
    .local v2, "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    .local v8, "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v9, "sessionKeyDrmInitData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/common/DrmInitData;>;"
    .local v10, "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v11, "closedCaptions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v12, "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v13, "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v14, "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    :cond_1a
    move-object/from16 v61, v1

    move-object v1, v2

    move-object/from16 v27, v8

    move-object/from16 v35, v9

    move-object/from16 v39, v10

    move-object/from16 v26, v11

    move-object/from16 v38, v12

    move-object/from16 v37, v13

    move-object/from16 v36, v14

    .end local v2    # "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    .end local v8    # "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v9    # "sessionKeyDrmInitData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/common/DrmInitData;>;"
    .end local v10    # "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v11    # "closedCaptions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v12    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v13    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v14    # "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v1, "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    .restart local v26    # "closedCaptions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v27    # "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v35    # "sessionKeyDrmInitData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/common/DrmInitData;>;"
    .restart local v36    # "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v37    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v38    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v39    # "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v61    # "baseUri":Ljava/lang/String;
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 654
    .local v2, "deduplicatedVariants":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;>;"
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    move-object v11, v5

    .line 655
    .local v11, "urlsInDeduplicatedVariants":Ljava/util/HashSet;, "Ljava/util/HashSet<Landroid/net/Uri;>;"
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_10
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_1d

    .line 656
    invoke-virtual {v15, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;

    .line 657
    .local v6, "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    iget-object v8, v6, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->url:Landroid/net/Uri;

    invoke-virtual {v11, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1c

    .line 658
    iget-object v8, v6, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->format:Landroidx/media3/common/Format;

    iget-object v8, v8, Landroidx/media3/common/Format;->metadata:Landroidx/media3/common/Metadata;

    if-nez v8, :cond_1b

    const/4 v8, 0x1

    goto :goto_11

    :cond_1b
    move/from16 v8, v23

    :goto_11
    invoke-static {v8}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 659
    new-instance v8, Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry;

    iget-object v9, v6, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->url:Landroid/net/Uri;

    .line 663
    invoke-virtual {v1, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/ArrayList;

    invoke-static {v9}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    const/4 v10, 0x0

    invoke-direct {v8, v10, v10, v9}, Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 664
    .local v8, "hlsMetadataEntry":Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry;
    new-instance v9, Landroidx/media3/common/Metadata;

    const/4 v12, 0x1

    new-array v13, v12, [Landroidx/media3/common/Metadata$Entry;

    aput-object v8, v13, v23

    invoke-direct {v9, v13}, Landroidx/media3/common/Metadata;-><init>([Landroidx/media3/common/Metadata$Entry;)V

    .line 665
    .local v9, "metadata":Landroidx/media3/common/Metadata;
    iget-object v12, v6, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->format:Landroidx/media3/common/Format;

    invoke-virtual {v12}, Landroidx/media3/common/Format;->buildUpon()Landroidx/media3/common/Format$Builder;

    move-result-object v12

    invoke-virtual {v12, v9}, Landroidx/media3/common/Format$Builder;->setMetadata(Landroidx/media3/common/Metadata;)Landroidx/media3/common/Format$Builder;

    move-result-object v12

    invoke-virtual {v12}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v12

    .line 666
    .local v12, "format":Landroidx/media3/common/Format;
    invoke-virtual {v6, v12}, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->copyWithFormat(Landroidx/media3/common/Format;)Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;

    move-result-object v13

    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 657
    .end local v8    # "hlsMetadataEntry":Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry;
    .end local v9    # "metadata":Landroidx/media3/common/Metadata;
    .end local v12    # "format":Landroidx/media3/common/Format;
    :cond_1c
    const/4 v10, 0x0

    .line 655
    .end local v6    # "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    :goto_12
    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    :cond_1d
    const/4 v10, 0x0

    .line 670
    .end local v5    # "i":I
    const/4 v5, 0x0

    move-object/from16 v24, v16

    .end local v16    # "muxedAudioFormat":Landroidx/media3/common/Format;
    .restart local v5    # "i":I
    .local v24, "muxedAudioFormat":Landroidx/media3/common/Format;
    :goto_13
    invoke-virtual/range {v39 .. v39}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_2d

    .line 671
    move-object/from16 v12, v39

    .end local v39    # "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v12, "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {v12, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 672
    .local v6, "line":Ljava/lang/String;
    sget-object v8, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_GROUP_ID:Ljava/util/regex/Pattern;

    invoke-static {v6, v8, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v8

    .line 673
    .local v8, "groupId":Ljava/lang/String;
    sget-object v9, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_NAME:Ljava/util/regex/Pattern;

    invoke-static {v6, v9, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v9

    .line 675
    .local v9, "name":Ljava/lang/String;
    sget-object v13, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_STABLE_RENDITION_ID:Ljava/util/regex/Pattern;

    .line 676
    invoke-static {v6, v13, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v13

    .line 678
    .local v13, "stableRenditionId":Ljava/lang/String;
    new-instance v14, Landroidx/media3/common/Format$Builder;

    invoke-direct {v14}, Landroidx/media3/common/Format$Builder;-><init>()V

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    move-object/from16 v41, v1

    .end local v1    # "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    .local v41, "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    const-string v1, ":"

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 680
    invoke-virtual {v14, v1}, Landroidx/media3/common/Format$Builder;->setId(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 681
    invoke-virtual {v1, v9}, Landroidx/media3/common/Format$Builder;->setLabel(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 682
    invoke-virtual {v1, v4}, Landroidx/media3/common/Format$Builder;->setContainerMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 683
    invoke-static {v6, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseSelectionFlags(Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)I

    move-result v10

    invoke-virtual {v1, v10}, Landroidx/media3/common/Format$Builder;->setSelectionFlags(I)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 684
    invoke-static {v6, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseRoleFlags(Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)I

    move-result v10

    invoke-virtual {v1, v10}, Landroidx/media3/common/Format$Builder;->setRoleFlags(I)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    sget-object v10, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_LANGUAGE:Ljava/util/regex/Pattern;

    .line 686
    invoke-static {v6, v10, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v10

    .line 685
    invoke-virtual {v1, v10}, Landroidx/media3/common/Format$Builder;->setLanguage(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 689
    .local v1, "formatBuilder":Landroidx/media3/common/Format$Builder;
    sget-object v10, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_URI:Ljava/util/regex/Pattern;

    .line 690
    invoke-static {v6, v10, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v10

    .line 691
    .local v10, "referenceUri":Ljava/lang/String;
    move-object/from16 v14, v61

    if-nez v10, :cond_1e

    const/16 v28, 0x0

    goto :goto_14

    .end local v61    # "baseUri":Ljava/lang/String;
    .local v14, "baseUri":Ljava/lang/String;
    :cond_1e
    invoke-static {v14, v10}, Landroidx/media3/common/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v28

    :goto_14
    move-object/from16 v34, v28

    .line 692
    .local v34, "uri":Landroid/net/Uri;
    move-object/from16 v39, v4

    new-instance v4, Landroidx/media3/common/Metadata;

    move-object/from16 v40, v10

    move-object/from16 v42, v11

    const/4 v10, 0x1

    .end local v10    # "referenceUri":Ljava/lang/String;
    .end local v11    # "urlsInDeduplicatedVariants":Ljava/util/HashSet;, "Ljava/util/HashSet<Landroid/net/Uri;>;"
    .local v40, "referenceUri":Ljava/lang/String;
    .local v42, "urlsInDeduplicatedVariants":Ljava/util/HashSet;, "Ljava/util/HashSet<Landroid/net/Uri;>;"
    new-array v11, v10, [Landroidx/media3/common/Metadata$Entry;

    new-instance v10, Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry;

    .line 693
    move-object/from16 v43, v12

    .end local v12    # "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v43, "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v12

    invoke-direct {v10, v8, v9, v12}, Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    aput-object v10, v11, v23

    invoke-direct {v4, v11}, Landroidx/media3/common/Metadata;-><init>([Landroidx/media3/common/Metadata$Entry;)V

    .line 694
    .local v4, "metadata":Landroidx/media3/common/Metadata;
    sget-object v10, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_TYPE:Ljava/util/regex/Pattern;

    invoke-static {v6, v10, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v11

    const/4 v12, 0x3

    sparse-switch v11, :sswitch_data_0

    :cond_1f
    goto :goto_15

    :sswitch_0
    const-string v11, "VIDEO"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1f

    move/from16 v10, v23

    goto :goto_16

    :sswitch_1
    const-string v11, "AUDIO"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1f

    const/4 v10, 0x1

    goto :goto_16

    :sswitch_2
    const-string v11, "CLOSED-CAPTIONS"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1f

    move v10, v12

    goto :goto_16

    :sswitch_3
    const-string v11, "SUBTITLES"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1f

    const/4 v10, 0x2

    goto :goto_16

    :goto_15
    const/4 v10, -0x1

    :goto_16
    packed-switch v10, :pswitch_data_0

    move-object/from16 v61, v14

    move-object/from16 v11, v36

    move-object/from16 v0, v37

    move-object/from16 v14, v38

    move-object/from16 v37, v6

    move-object/from16 v38, v7

    .end local v6    # "line":Ljava/lang/String;
    .end local v36    # "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v38    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v0, "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v11, "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v14, "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v37, "line":Ljava/lang/String;
    .restart local v61    # "baseUri":Ljava/lang/String;
    goto/16 :goto_1c

    .line 770
    .end local v0    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v11    # "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v61    # "baseUri":Ljava/lang/String;
    .restart local v6    # "line":Ljava/lang/String;
    .local v14, "baseUri":Ljava/lang/String;
    .restart local v36    # "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v37, "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v38    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    :pswitch_0
    sget-object v10, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_INSTREAM_ID:Ljava/util/regex/Pattern;

    .line 771
    invoke-static {v6, v10, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v10

    .line 773
    .local v10, "instreamId":Ljava/lang/String;
    const-string v11, "CC"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_20

    .line 774
    const-string v11, "application/cea-608"

    .line 775
    .local v11, "sampleMimeType":Ljava/lang/String;
    const/4 v12, 0x2

    invoke-virtual {v10, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v28

    invoke-static/range {v28 .. v28}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    .local v12, "accessibilityChannel":I
    goto :goto_17

    .line 777
    .end local v11    # "sampleMimeType":Ljava/lang/String;
    .end local v12    # "accessibilityChannel":I
    :cond_20
    const-string v11, "application/cea-708"

    .line 778
    .restart local v11    # "sampleMimeType":Ljava/lang/String;
    const/4 v12, 0x7

    invoke-virtual {v10, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    .line 780
    .restart local v12    # "accessibilityChannel":I
    :goto_17
    if-nez v17, :cond_21

    .line 781
    new-instance v28, Ljava/util/ArrayList;

    invoke-direct/range {v28 .. v28}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v17, v28

    move-object/from16 v28, v10

    move-object/from16 v10, v17

    goto :goto_18

    .line 780
    :cond_21
    move-object/from16 v28, v10

    move-object/from16 v10, v17

    .line 783
    .end local v17    # "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Format;>;"
    .local v10, "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Format;>;"
    .local v28, "instreamId":Ljava/lang/String;
    :goto_18
    nop

    .line 784
    move-object/from16 v61, v14

    .end local v14    # "baseUri":Ljava/lang/String;
    .restart local v61    # "baseUri":Ljava/lang/String;
    invoke-virtual {v1, v11}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v14

    .line 785
    invoke-virtual {v14, v12}, Landroidx/media3/common/Format$Builder;->setAccessibilityChannel(I)Landroidx/media3/common/Format$Builder;

    .line 786
    invoke-virtual {v1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v14

    invoke-interface {v10, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 788
    move-object/from16 v17, v10

    move-object/from16 v11, v36

    move-object/from16 v0, v37

    move-object/from16 v14, v38

    move-object/from16 v37, v6

    move-object/from16 v38, v7

    goto/16 :goto_1c

    .line 750
    .end local v10    # "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Format;>;"
    .end local v11    # "sampleMimeType":Ljava/lang/String;
    .end local v12    # "accessibilityChannel":I
    .end local v28    # "instreamId":Ljava/lang/String;
    .end local v61    # "baseUri":Ljava/lang/String;
    .restart local v14    # "baseUri":Ljava/lang/String;
    .restart local v17    # "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Format;>;"
    :pswitch_1
    move-object/from16 v61, v14

    .end local v14    # "baseUri":Ljava/lang/String;
    .restart local v61    # "baseUri":Ljava/lang/String;
    const/4 v10, 0x0

    .line 751
    .local v10, "sampleMimeType":Ljava/lang/String;
    invoke-static {v15, v8}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->getVariantWithSubtitleGroup(Ljava/util/ArrayList;Ljava/lang/String;)Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;

    move-result-object v11

    .line 752
    .local v11, "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    if-eqz v11, :cond_22

    .line 754
    iget-object v14, v11, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->format:Landroidx/media3/common/Format;

    iget-object v14, v14, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;

    invoke-static {v14, v12}, Landroidx/media3/common/util/Util;->getCodecsOfType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v12

    .line 755
    .local v12, "codecs":Ljava/lang/String;
    invoke-virtual {v1, v12}, Landroidx/media3/common/Format$Builder;->setCodecs(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    .line 756
    invoke-static {v12}, Landroidx/media3/common/MimeTypes;->getMediaMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 758
    .end local v12    # "codecs":Ljava/lang/String;
    :cond_22
    if-nez v10, :cond_23

    .line 759
    const-string v10, "text/vtt"

    .line 761
    :cond_23
    invoke-virtual {v1, v10}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v12

    invoke-virtual {v12, v4}, Landroidx/media3/common/Format$Builder;->setMetadata(Landroidx/media3/common/Metadata;)Landroidx/media3/common/Format$Builder;

    .line 762
    if-eqz v34, :cond_24

    .line 763
    new-instance v12, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;

    .line 764
    invoke-virtual {v1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v30

    move-object/from16 v28, v12

    move-object/from16 v29, v34

    move-object/from16 v31, v8

    move-object/from16 v32, v9

    move-object/from16 v33, v13

    invoke-direct/range {v28 .. v33}, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;-><init>(Landroid/net/Uri;Landroidx/media3/common/Format;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 763
    move-object/from16 v14, v38

    .end local v38    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v14, "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    invoke-virtual {v14, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v38, v7

    move-object/from16 v11, v36

    move-object/from16 v0, v37

    move-object/from16 v37, v6

    goto/16 :goto_1c

    .line 766
    .end local v14    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v38    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    :cond_24
    move-object/from16 v14, v38

    .end local v38    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v14    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    const-string v12, "HlsPlaylistParser"

    move-object/from16 v28, v10

    .end local v10    # "sampleMimeType":Ljava/lang/String;
    .local v28, "sampleMimeType":Ljava/lang/String;
    const-string v10, "EXT-X-MEDIA tag with missing mandatory URI attribute: skipping"

    invoke-static {v12, v10}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 768
    move-object/from16 v38, v7

    move-object/from16 v11, v36

    move-object/from16 v0, v37

    move-object/from16 v37, v6

    goto/16 :goto_1c

    .line 716
    .end local v11    # "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    .end local v28    # "sampleMimeType":Ljava/lang/String;
    .end local v61    # "baseUri":Ljava/lang/String;
    .local v14, "baseUri":Ljava/lang/String;
    .restart local v38    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    :pswitch_2
    move-object/from16 v61, v14

    move-object/from16 v14, v38

    .end local v38    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v14, "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v61    # "baseUri":Ljava/lang/String;
    const/4 v10, 0x0

    .line 717
    .restart local v10    # "sampleMimeType":Ljava/lang/String;
    invoke-static {v15, v8}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->getVariantWithAudioGroup(Ljava/util/ArrayList;Ljava/lang/String;)Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;

    move-result-object v11

    .line 718
    .restart local v11    # "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    if-eqz v11, :cond_25

    .line 720
    iget-object v12, v11, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->format:Landroidx/media3/common/Format;

    iget-object v12, v12, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;

    move-object/from16 v28, v10

    const/4 v10, 0x1

    .end local v10    # "sampleMimeType":Ljava/lang/String;
    .restart local v28    # "sampleMimeType":Ljava/lang/String;
    invoke-static {v12, v10}, Landroidx/media3/common/util/Util;->getCodecsOfType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v12

    .line 721
    .restart local v12    # "codecs":Ljava/lang/String;
    invoke-virtual {v1, v12}, Landroidx/media3/common/Format$Builder;->setCodecs(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    .line 722
    invoke-static {v12}, Landroidx/media3/common/MimeTypes;->getMediaMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v12, v25

    .end local v28    # "sampleMimeType":Ljava/lang/String;
    .local v25, "sampleMimeType":Ljava/lang/String;
    goto :goto_19

    .line 718
    .end local v12    # "codecs":Ljava/lang/String;
    .end local v25    # "sampleMimeType":Ljava/lang/String;
    .restart local v10    # "sampleMimeType":Ljava/lang/String;
    :cond_25
    move-object/from16 v28, v10

    const/4 v10, 0x1

    .end local v10    # "sampleMimeType":Ljava/lang/String;
    .restart local v28    # "sampleMimeType":Ljava/lang/String;
    move-object/from16 v12, v28

    .line 725
    .end local v28    # "sampleMimeType":Ljava/lang/String;
    .local v12, "sampleMimeType":Ljava/lang/String;
    :goto_19
    sget-object v10, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CHANNELS:Ljava/util/regex/Pattern;

    .line 726
    invoke-static {v6, v10, v3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v10

    .line 727
    .local v10, "channelsString":Ljava/lang/String;
    if-eqz v10, :cond_26

    .line 728
    invoke-static {v10, v7}, Landroidx/media3/common/util/Util;->splitAtFirst(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v28

    aget-object v28, v28, v23

    move-object/from16 v38, v7

    invoke-static/range {v28 .. v28}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 729
    .local v7, "channelCount":I
    invoke-virtual {v1, v7}, Landroidx/media3/common/Format$Builder;->setChannelCount(I)Landroidx/media3/common/Format$Builder;

    .line 730
    move/from16 v28, v7

    .end local v7    # "channelCount":I
    .local v28, "channelCount":I
    const-string v7, "audio/eac3"

    invoke-virtual {v7, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_27

    const-string v7, "/JOC"

    invoke-virtual {v10, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_27

    .line 731
    const-string v12, "audio/eac3-joc"

    .line 732
    const-string v7, "ec+3"

    invoke-virtual {v1, v7}, Landroidx/media3/common/Format$Builder;->setCodecs(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    goto :goto_1a

    .line 727
    .end local v28    # "channelCount":I
    :cond_26
    move-object/from16 v38, v7

    .line 735
    :cond_27
    :goto_1a
    sget-object v7, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_SAMPLE_RATE:Ljava/util/regex/Pattern;

    .line 736
    move-object/from16 v44, v10

    const/4 v10, -0x1

    .end local v10    # "channelsString":Ljava/lang/String;
    .local v44, "channelsString":Ljava/lang/String;
    invoke-static {v6, v7, v10, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalIntAttr(Ljava/lang/String;Ljava/util/regex/Pattern;ILandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)I

    move-result v7

    .line 737
    .local v7, "sampleRate":I
    if-eq v7, v10, :cond_28

    .line 738
    invoke-virtual {v1, v7}, Landroidx/media3/common/Format$Builder;->setSampleRate(I)Landroidx/media3/common/Format$Builder;

    .line 740
    :cond_28
    invoke-virtual {v1, v12}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    .line 741
    if-eqz v34, :cond_29

    .line 742
    invoke-virtual {v1, v4}, Landroidx/media3/common/Format$Builder;->setMetadata(Landroidx/media3/common/Metadata;)Landroidx/media3/common/Format$Builder;

    .line 743
    new-instance v10, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;

    invoke-virtual {v1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v30

    move-object/from16 v28, v10

    move-object/from16 v29, v34

    move-object/from16 v31, v8

    move-object/from16 v32, v9

    move-object/from16 v33, v13

    invoke-direct/range {v28 .. v33}, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;-><init>(Landroid/net/Uri;Landroidx/media3/common/Format;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v37

    .end local v37    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v0    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v37, v6

    move-object/from16 v11, v36

    goto/16 :goto_1c

    .line 744
    .end local v0    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v37    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    :cond_29
    move-object/from16 v0, v37

    .end local v37    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v0    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    if-eqz v11, :cond_2a

    .line 746
    invoke-virtual {v1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v10

    move-object/from16 v37, v6

    move-object/from16 v24, v10

    move-object/from16 v11, v36

    .end local v24    # "muxedAudioFormat":Landroidx/media3/common/Format;
    .local v10, "muxedAudioFormat":Landroidx/media3/common/Format;
    goto :goto_1c

    .line 744
    .end local v10    # "muxedAudioFormat":Landroidx/media3/common/Format;
    .restart local v24    # "muxedAudioFormat":Landroidx/media3/common/Format;
    :cond_2a
    move-object/from16 v37, v6

    move-object/from16 v11, v36

    goto :goto_1c

    .line 696
    .end local v0    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v7    # "sampleRate":I
    .end local v11    # "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    .end local v12    # "sampleMimeType":Ljava/lang/String;
    .end local v44    # "channelsString":Ljava/lang/String;
    .end local v61    # "baseUri":Ljava/lang/String;
    .local v14, "baseUri":Ljava/lang/String;
    .restart local v37    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v38    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    :pswitch_3
    move-object/from16 v61, v14

    move-object/from16 v0, v37

    move-object/from16 v14, v38

    move-object/from16 v38, v7

    .end local v37    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v38    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v0    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v14, "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v61    # "baseUri":Ljava/lang/String;
    invoke-static {v15, v8}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->getVariantWithVideoGroup(Ljava/util/ArrayList;Ljava/lang/String;)Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;

    move-result-object v7

    .line 697
    .local v7, "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    if-eqz v7, :cond_2b

    .line 698
    iget-object v10, v7, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->format:Landroidx/media3/common/Format;

    .line 700
    .local v10, "variantFormat":Landroidx/media3/common/Format;
    iget-object v11, v10, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;

    const/4 v12, 0x2

    invoke-static {v11, v12}, Landroidx/media3/common/util/Util;->getCodecsOfType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    .line 701
    .local v11, "codecs":Ljava/lang/String;
    nop

    .line 702
    invoke-virtual {v1, v11}, Landroidx/media3/common/Format$Builder;->setCodecs(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v12

    .line 703
    move-object/from16 v37, v6

    .end local v6    # "line":Ljava/lang/String;
    .local v37, "line":Ljava/lang/String;
    invoke-static {v11}, Landroidx/media3/common/MimeTypes;->getMediaMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v12, v6}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v6

    iget v12, v10, Landroidx/media3/common/Format;->width:I

    .line 704
    invoke-virtual {v6, v12}, Landroidx/media3/common/Format$Builder;->setWidth(I)Landroidx/media3/common/Format$Builder;

    move-result-object v6

    iget v12, v10, Landroidx/media3/common/Format;->height:I

    .line 705
    invoke-virtual {v6, v12}, Landroidx/media3/common/Format$Builder;->setHeight(I)Landroidx/media3/common/Format$Builder;

    move-result-object v6

    iget v12, v10, Landroidx/media3/common/Format;->frameRate:F

    .line 706
    invoke-virtual {v6, v12}, Landroidx/media3/common/Format$Builder;->setFrameRate(F)Landroidx/media3/common/Format$Builder;

    goto :goto_1b

    .line 697
    .end local v10    # "variantFormat":Landroidx/media3/common/Format;
    .end local v11    # "codecs":Ljava/lang/String;
    .end local v37    # "line":Ljava/lang/String;
    .restart local v6    # "line":Ljava/lang/String;
    :cond_2b
    move-object/from16 v37, v6

    .line 708
    .end local v6    # "line":Ljava/lang/String;
    .restart local v37    # "line":Ljava/lang/String;
    :goto_1b
    if-nez v34, :cond_2c

    move-object/from16 v11, v36

    goto :goto_1c

    .line 711
    :cond_2c
    invoke-virtual {v1, v4}, Landroidx/media3/common/Format$Builder;->setMetadata(Landroidx/media3/common/Metadata;)Landroidx/media3/common/Format$Builder;

    .line 712
    new-instance v6, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;

    invoke-virtual {v1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v30

    move-object/from16 v28, v6

    move-object/from16 v29, v34

    move-object/from16 v31, v8

    move-object/from16 v32, v9

    move-object/from16 v33, v13

    invoke-direct/range {v28 .. v33}, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;-><init>(Landroid/net/Uri;Landroidx/media3/common/Format;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v11, v36

    .end local v36    # "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v11, "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 714
    nop

    .line 670
    .end local v1    # "formatBuilder":Landroidx/media3/common/Format$Builder;
    .end local v4    # "metadata":Landroidx/media3/common/Metadata;
    .end local v7    # "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    .end local v8    # "groupId":Ljava/lang/String;
    .end local v9    # "name":Ljava/lang/String;
    .end local v13    # "stableRenditionId":Ljava/lang/String;
    .end local v34    # "uri":Landroid/net/Uri;
    .end local v40    # "referenceUri":Ljava/lang/String;
    :goto_1c
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v37, v0

    move-object/from16 v36, v11

    move-object/from16 v7, v38

    move-object/from16 v4, v39

    move-object/from16 v1, v41

    move-object/from16 v11, v42

    move-object/from16 v39, v43

    const/4 v10, 0x0

    move-object/from16 v0, p2

    move-object/from16 v38, v14

    goto/16 :goto_13

    .end local v0    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v14    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v41    # "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    .end local v42    # "urlsInDeduplicatedVariants":Ljava/util/HashSet;, "Ljava/util/HashSet<Landroid/net/Uri;>;"
    .end local v43    # "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v1, "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    .local v11, "urlsInDeduplicatedVariants":Ljava/util/HashSet;, "Ljava/util/HashSet<Landroid/net/Uri;>;"
    .restart local v36    # "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v37, "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v38    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v39    # "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_2d
    move-object/from16 v41, v1

    move-object/from16 v42, v11

    move-object/from16 v11, v36

    move-object/from16 v0, v37

    move-object/from16 v14, v38

    move-object/from16 v43, v39

    .line 795
    .end local v1    # "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    .end local v5    # "i":I
    .end local v36    # "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v37    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v38    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v39    # "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v0    # "audios":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v11, "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v14    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .restart local v41    # "urlToVariantInfos":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/net/Uri;Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsTrackMetadataEntry$VariantInfo;>;>;"
    .restart local v42    # "urlsInDeduplicatedVariants":Ljava/util/HashSet;, "Ljava/util/HashSet<Landroid/net/Uri;>;"
    .restart local v43    # "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    if-eqz v18, :cond_2e

    .line 796
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v17

    move-object/from16 v1, v17

    goto :goto_1d

    .line 795
    :cond_2e
    move-object/from16 v1, v17

    .line 799
    .end local v17    # "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Format;>;"
    .local v1, "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Format;>;"
    :goto_1d
    new-instance v21, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    .line 800
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v4, v21

    move-object/from16 v6, v27

    move-object v7, v2

    move-object/from16 v22, v27

    .end local v27    # "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v22, "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    move-object v8, v11

    move-object/from16 v23, v35

    .end local v35    # "sessionKeyDrmInitData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/common/DrmInitData;>;"
    .local v23, "sessionKeyDrmInitData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/common/DrmInitData;>;"
    move-object v9, v0

    move-object/from16 v25, v43

    .end local v43    # "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v25, "mediaTags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    move-object v10, v14

    move-object/from16 v27, v14

    .end local v14    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v27, "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    move-object/from16 v12, v24

    move-object v13, v1

    move-object/from16 v29, v11

    move-object/from16 v28, v61

    .end local v11    # "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .end local v61    # "baseUri":Ljava/lang/String;
    .local v28, "baseUri":Ljava/lang/String;
    .local v29, "videos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    move/from16 v14, v19

    move-object/from16 v30, v15

    .end local v15    # "variants":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;>;"
    .local v30, "variants":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;>;"
    move-object v15, v3

    move-object/from16 v16, v23

    move-object/from16 v17, v20

    move-object/from16 v11, v26

    move-object/from16 v26, v42

    .end local v42    # "urlsInDeduplicatedVariants":Ljava/util/HashSet;, "Ljava/util/HashSet<Landroid/net/Uri;>;"
    .local v11, "closedCaptions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local v26, "urlsInDeduplicatedVariants":Ljava/util/HashSet;, "Ljava/util/HashSet<Landroid/net/Uri;>;"
    invoke-direct/range {v4 .. v17}, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroidx/media3/common/Format;Ljava/util/List;ZLjava/util/Map;Ljava/util/List;Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$ContentSteeringInfo;)V

    .line 799
    return-object v21

    nop

    :sswitch_data_0
    .sparse-switch
        -0x392db8c5 -> :sswitch_3
        -0x13dc6572 -> :sswitch_2
        0x3bba3b6 -> :sswitch_1
        0x4de1c5b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static parseOptionalBooleanAttribute(Ljava/lang/String;Ljava/util/regex/Pattern;ZLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Z
    .locals 3
    .param p0, "line"    # Ljava/lang/String;
    .param p1, "pattern"    # Ljava/util/regex/Pattern;
    .param p2, "defaultValue"    # Z
    .param p3, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;

    .line 1828
    invoke-static {p3, p1, p0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;->access$100(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;Ljava/util/regex/Pattern;Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 1829
    .local v0, "matcher":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1830
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "YES"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 1832
    :cond_0
    return p2
.end method

.method private static parseOptionalDoubleAttr(Ljava/lang/String;Ljava/util/regex/Pattern;DLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)D
    .locals 3
    .param p0, "line"    # Ljava/lang/String;
    .param p1, "pattern"    # Ljava/util/regex/Pattern;
    .param p2, "defaultValue"    # D
    .param p4, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;

    .line 1762
    invoke-static {p4, p1, p0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;->access$100(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;Ljava/util/regex/Pattern;Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 1763
    .local v0, "matcher":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1764
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    return-wide v1

    .line 1766
    :cond_0
    return-wide p2
.end method

.method private static parseOptionalIntAttr(Ljava/lang/String;Ljava/util/regex/Pattern;ILandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)I
    .locals 2
    .param p0, "line"    # Ljava/lang/String;
    .param p1, "pattern"    # Ljava/util/regex/Pattern;
    .param p2, "defaultValue"    # I
    .param p3, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;

    .line 1690
    invoke-static {p3, p1, p0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;->access$100(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;Ljava/util/regex/Pattern;Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 1691
    .local v0, "matcher":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1692
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    return v1

    .line 1694
    :cond_0
    return p2
.end method

.method private static parseOptionalLongAttr(Ljava/lang/String;Ljava/util/regex/Pattern;JLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)J
    .locals 3
    .param p0, "line"    # Ljava/lang/String;
    .param p1, "pattern"    # Ljava/util/regex/Pattern;
    .param p2, "defaultValue"    # J
    .param p4, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;

    .line 1704
    invoke-static {p4, p1, p0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;->access$100(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;Ljava/util/regex/Pattern;Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 1705
    .local v0, "matcher":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1706
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    return-wide v1

    .line 1708
    :cond_0
    return-wide p2
.end method

.method private static parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;
    .locals 3
    .param p0, "line"    # Ljava/lang/String;
    .param p1, "pattern"    # Ljava/util/regex/Pattern;
    .param p2, "defaultValue"    # Ljava/lang/String;
    .param p4, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/regex/Pattern;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1753
    .local p3, "variableDefinitions":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {p4, p1, p0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;->access$100(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;Ljava/util/regex/Pattern;Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 1754
    .local v0, "matcher":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v1, p2

    .line 1755
    .local v1, "value":Ljava/lang/String;
    :goto_0
    invoke-interface {p3}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    if-nez v1, :cond_1

    goto :goto_1

    .line 1757
    :cond_1
    invoke-static {v1, p3, p4}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->replaceVariableReferences(Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    .line 1756
    :cond_2
    :goto_1
    move-object v2, v1

    .line 1755
    :goto_2
    return-object v2
.end method

.method private static parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;
    .locals 1
    .param p0, "line"    # Ljava/lang/String;
    .param p1, "pattern"    # Ljava/util/regex/Pattern;
    .param p3, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/regex/Pattern;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1744
    .local p2, "variableDefinitions":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v0, 0x0

    invoke-static {p0, p1, v0, p2, p3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static parseRoleFlags(Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)I
    .locals 4
    .param p0, "line"    # Ljava/lang/String;
    .param p2, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;",
            ")I"
        }
    .end annotation

    .line 1595
    .local p1, "variableDefinitions":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CHARACTERISTICS:Ljava/util/regex/Pattern;

    .line 1596
    invoke-static {p0, v0, p1, p2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v0

    .line 1597
    .local v0, "concatenatedCharacteristics":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1598
    const/4 v1, 0x0

    return v1

    .line 1600
    :cond_0
    const-string v1, ","

    invoke-static {v0, v1}, Landroidx/media3/common/util/Util;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1601
    .local v1, "characteristics":[Ljava/lang/String;
    const/4 v2, 0x0

    .line 1602
    .local v2, "roleFlags":I
    const-string v3, "public.accessibility.describes-video"

    invoke-static {v1, v3}, Landroidx/media3/common/util/Util;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1603
    or-int/lit16 v2, v2, 0x200

    .line 1605
    :cond_1
    const-string v3, "public.accessibility.transcribes-spoken-dialog"

    invoke-static {v1, v3}, Landroidx/media3/common/util/Util;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1606
    or-int/lit16 v2, v2, 0x1000

    .line 1608
    :cond_2
    const-string v3, "public.accessibility.describes-music-and-sound"

    invoke-static {v1, v3}, Landroidx/media3/common/util/Util;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1609
    or-int/lit16 v2, v2, 0x400

    .line 1611
    :cond_3
    const-string v3, "public.easy-to-read"

    invoke-static {v1, v3}, Landroidx/media3/common/util/Util;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1612
    or-int/lit16 v2, v2, 0x2000

    .line 1614
    :cond_4
    return v2
.end method

.method private static parseSelectionFlags(Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)I
    .locals 3
    .param p0, "line"    # Ljava/lang/String;
    .param p1, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;

    .line 1580
    const/4 v0, 0x0

    .line 1581
    .local v0, "flags":I
    sget-object v1, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_DEFAULT:Ljava/util/regex/Pattern;

    const/4 v2, 0x0

    invoke-static {p0, v1, v2, p1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalBooleanAttribute(Ljava/lang/String;Ljava/util/regex/Pattern;ZLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1582
    or-int/lit8 v0, v0, 0x1

    .line 1584
    :cond_0
    sget-object v1, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_FORCED:Ljava/util/regex/Pattern;

    invoke-static {p0, v1, v2, p1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalBooleanAttribute(Ljava/lang/String;Ljava/util/regex/Pattern;ZLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1585
    or-int/lit8 v0, v0, 0x2

    .line 1587
    :cond_1
    sget-object v1, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_AUTOSELECT:Ljava/util/regex/Pattern;

    invoke-static {p0, v1, v2, p1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalBooleanAttribute(Ljava/lang/String;Ljava/util/regex/Pattern;ZLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1588
    or-int/lit8 v0, v0, 0x4

    .line 1590
    :cond_2
    return v0
.end method

.method private static parseServerControl(Ljava/lang/String;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ServerControl;
    .locals 26
    .param p0, "line"    # Ljava/lang/String;
    .param p1, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;

    .line 1646
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CAN_SKIP_UNTIL:Ljava/util/regex/Pattern;

    .line 1647
    const-wide/high16 v3, -0x3c20000000000000L    # -9.223372036854776E18

    invoke-static {v0, v2, v3, v4, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalDoubleAttr(Ljava/lang/String;Ljava/util/regex/Pattern;DLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)D

    move-result-wide v5

    .line 1650
    .local v5, "skipUntilSeconds":D
    cmpl-double v2, v5, v3

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v9, 0x412e848000000000L    # 1000000.0

    if-nez v2, :cond_0

    .line 1651
    move-wide v14, v7

    goto :goto_0

    .line 1652
    :cond_0
    mul-double v11, v5, v9

    double-to-long v11, v11

    move-wide v14, v11

    :goto_0
    nop

    .line 1653
    .local v14, "skipUntilUs":J
    sget-object v2, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CAN_SKIP_DATE_RANGES:Ljava/util/regex/Pattern;

    .line 1654
    const/4 v11, 0x0

    invoke-static {v0, v2, v11, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalBooleanAttribute(Ljava/lang/String;Ljava/util/regex/Pattern;ZLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Z

    move-result v2

    .line 1656
    .local v2, "canSkipDateRanges":Z
    sget-object v12, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_HOLD_BACK:Ljava/util/regex/Pattern;

    .line 1657
    invoke-static {v0, v12, v3, v4, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalDoubleAttr(Ljava/lang/String;Ljava/util/regex/Pattern;DLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)D

    move-result-wide v22

    .line 1660
    .local v22, "holdBackSeconds":D
    cmpl-double v12, v22, v3

    if-nez v12, :cond_1

    .line 1661
    move-wide/from16 v17, v7

    goto :goto_1

    .line 1662
    :cond_1
    mul-double v12, v22, v9

    double-to-long v12, v12

    move-wide/from16 v17, v12

    :goto_1
    nop

    .line 1663
    .local v17, "holdBackUs":J
    sget-object v12, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_PART_HOLD_BACK:Ljava/util/regex/Pattern;

    .line 1664
    invoke-static {v0, v12, v3, v4, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalDoubleAttr(Ljava/lang/String;Ljava/util/regex/Pattern;DLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)D

    move-result-wide v24

    .line 1666
    .local v24, "partHoldBackSeconds":D
    cmpl-double v3, v24, v3

    if-nez v3, :cond_2

    .line 1667
    move-wide/from16 v19, v7

    goto :goto_2

    .line 1668
    :cond_2
    mul-double v9, v9, v24

    double-to-long v7, v9

    move-wide/from16 v19, v7

    :goto_2
    nop

    .line 1669
    .local v19, "partHoldBackUs":J
    sget-object v3, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_CAN_BLOCK_RELOAD:Ljava/util/regex/Pattern;

    .line 1670
    invoke-static {v0, v3, v11, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalBooleanAttribute(Ljava/lang/String;Ljava/util/regex/Pattern;ZLandroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Z

    move-result v3

    .line 1673
    .local v3, "canBlockReload":Z
    new-instance v4, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ServerControl;

    move-object v13, v4

    move/from16 v16, v2

    move/from16 v21, v3

    invoke-direct/range {v13 .. v21}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$ServerControl;-><init>(JZJJZ)V

    return-object v4
.end method

.method private static parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;
    .locals 3
    .param p0, "line"    # Ljava/lang/String;
    .param p1, "pattern"    # Ljava/util/regex/Pattern;
    .param p3, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/regex/Pattern;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 1729
    .local p2, "variableDefinitions":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {p0, p1, p2, p3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseOptionalStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v0

    .line 1730
    .local v0, "value":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 1731
    return-object v0

    .line 1733
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Couldn\'t match "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1734
    invoke-virtual {p1}, Ljava/util/regex/Pattern;->pattern()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1733
    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v1

    throw v1
.end method

.method private static parseTimeSecondsToUs(Ljava/lang/String;Ljava/util/regex/Pattern;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)J
    .locals 5
    .param p0, "line"    # Ljava/lang/String;
    .param p1, "pattern"    # Ljava/util/regex/Pattern;
    .param p2, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 1713
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    invoke-static {p0, p1, v0, p2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseStringAttr(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;

    move-result-object v0

    .line 1714
    .local v0, "timeValueSeconds":Ljava/lang/String;
    new-instance v1, Ljava/math/BigDecimal;

    invoke-direct {v1, v0}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    .line 1715
    .local v1, "timeValue":Ljava/math/BigDecimal;
    new-instance v2, Ljava/math/BigDecimal;

    const-wide/32 v3, 0xf4240

    invoke-direct {v2, v3, v4}, Ljava/math/BigDecimal;-><init>(J)V

    invoke-virtual {v1, v2}, Ljava/math/BigDecimal;->multiply(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object v2

    invoke-virtual {v2}, Ljava/math/BigDecimal;->longValue()J

    move-result-wide v2

    return-wide v2
.end method

.method private static replaceVariableReferences(Ljava/lang/String;Ljava/util/Map;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Ljava/lang/String;
    .locals 4
    .param p0, "string"    # Ljava/lang/String;
    .param p2, "matcherCache"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1803
    .local p1, "variableDefinitions":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->REGEX_VARIABLE_REFERENCE:Ljava/util/regex/Pattern;

    invoke-static {p2, v0, p0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;->access$100(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;Ljava/util/regex/Pattern;Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 1804
    .local v0, "matcher":Ljava/util/regex/Matcher;
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 1805
    .local v1, "stringWithReplacements":Ljava/lang/StringBuffer;
    :goto_0
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1806
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    .line 1807
    .local v2, "groupName":Ljava/lang/String;
    invoke-interface {p1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1808
    nop

    .line 1809
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/util/regex/Matcher;->quoteReplacement(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1808
    invoke-virtual {v0, v1, v3}, Ljava/util/regex/Matcher;->appendReplacement(Ljava/lang/StringBuffer;Ljava/lang/String;)Ljava/util/regex/Matcher;

    .line 1813
    .end local v2    # "groupName":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 1814
    :cond_1
    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->appendTail(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    .line 1815
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private static skipIgnorableWhitespace(Ljava/io/BufferedReader;ZI)I
    .locals 1
    .param p0, "reader"    # Ljava/io/BufferedReader;
    .param p1, "skipLinebreaks"    # Z
    .param p2, "c"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 408
    nop

    :goto_0
    const/4 v0, -0x1

    if-eq p2, v0, :cond_1

    invoke-static {p2}, Ljava/lang/Character;->isWhitespace(I)Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    invoke-static {p2}, Landroidx/media3/common/util/Util;->isLinebreak(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 409
    :cond_0
    invoke-virtual {p0}, Ljava/io/BufferedReader;->read()I

    move-result p2

    goto :goto_0

    .line 411
    :cond_1
    return p2
.end method

.method private static verifyVariableNameNotContainedOrThrow(Ljava/lang/String;Ljava/util/Map;)V
    .locals 2
    .param p0, "variableName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 1820
    .local p1, "variableDefinitions":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {p1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1824
    return-void

    .line 1821
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "duplicate variable name \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v0

    throw v0
.end method


# virtual methods
.method public parse(Landroid/net/Uri;Ljava/io/InputStream;)Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;
    .locals 7
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "inputStream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 343
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 344
    .local v0, "reader":Ljava/io/BufferedReader;
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    .line 345
    .local v1, "extraLines":Ljava/util/Queue;, "Ljava/util/Queue<Ljava/lang/String;>;"
    new-instance v2, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;-><init>(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$1;)V

    .line 348
    .local v2, "matcherCache":Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    :try_start_0
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->checkPlaylistHeader(Ljava/io/BufferedReader;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 352
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    .local v5, "line":Ljava/lang/String;
    if-eqz v4, :cond_4

    .line 353
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 354
    .end local v5    # "line":Ljava/lang/String;
    .local v4, "line":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_0

    .line 356
    :cond_0
    const-string v5, "#EXT-X-STREAM-INF"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 357
    invoke-interface {v1, v4}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 358
    new-instance v3, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;

    invoke-direct {v3, v1, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;-><init>(Ljava/util/Queue;Ljava/io/BufferedReader;)V

    invoke-static {v3, p1, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseMultivariantPlaylist(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;Landroid/net/Uri;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 379
    invoke-static {v0}, Landroidx/media3/common/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 358
    return-object v3

    .line 359
    :cond_1
    :try_start_1
    const-string v5, "#EXT-X-TARGETDURATION"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "#EXT-X-MEDIA-SEQUENCE"

    .line 360
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "#EXTINF"

    .line 361
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "#EXT-X-KEY"

    .line 362
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "#EXT-X-BYTERANGE"

    .line 363
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "#EXT-X-DISCONTINUITY"

    .line 364
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "#EXT-X-DISCONTINUITY-SEQUENCE"

    .line 365
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "#EXT-X-ENDLIST"

    .line 366
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_1

    .line 375
    :cond_2
    invoke-interface {v1, v4}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 367
    :cond_3
    :goto_1
    invoke-interface {v1, v4}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 368
    iget-object v3, p0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    iget-object v5, p0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->previousMediaPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    new-instance v6, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;

    invoke-direct {v6, v1, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;-><init>(Ljava/util/Queue;Ljava/io/BufferedReader;)V

    invoke-static {v3, v5, v6, p1, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parseMediaPlaylist(Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$LineIterator;Landroid/net/Uri;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 379
    invoke-static {v0}, Landroidx/media3/common/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 368
    return-object v3

    .line 379
    .end local v4    # "line":Ljava/lang/String;
    .restart local v5    # "line":Ljava/lang/String;
    :cond_4
    invoke-static {v0}, Landroidx/media3/common/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 380
    nop

    .line 381
    const-string v4, "Failed to parse the playlist, could not identify any tags."

    invoke-static {v4, v3}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v3

    throw v3

    .line 349
    .end local v5    # "line":Ljava/lang/String;
    :cond_5
    :try_start_2
    const-string v4, "Input does not start with the #EXTM3U header."

    invoke-static {v4, v3}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v3

    .end local v0    # "reader":Ljava/io/BufferedReader;
    .end local v1    # "extraLines":Ljava/util/Queue;, "Ljava/util/Queue<Ljava/lang/String;>;"
    .end local v2    # "matcherCache":Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    .end local p1    # "uri":Landroid/net/Uri;
    .end local p2    # "inputStream":Ljava/io/InputStream;
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 379
    .restart local v0    # "reader":Ljava/io/BufferedReader;
    .restart local v1    # "extraLines":Ljava/util/Queue;, "Ljava/util/Queue<Ljava/lang/String;>;"
    .restart local v2    # "matcherCache":Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser$MatcherCache;
    .restart local p1    # "uri":Landroid/net/Uri;
    .restart local p2    # "inputStream":Ljava/io/InputStream;
    :catchall_0
    move-exception v3

    invoke-static {v0}, Landroidx/media3/common/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 380
    throw v3
.end method

.method public bridge synthetic parse(Landroid/net/Uri;Ljava/io/InputStream;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    invoke-virtual {p0, p1, p2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;->parse(Landroid/net/Uri;Ljava/io/InputStream;)Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;

    move-result-object p1

    return-object p1
.end method
