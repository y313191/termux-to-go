.class public Lorg/mozilla/geckoview/WebExtension$MessageSender;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MessageSender"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtension$MessageSender$EnvType;
    }
.end annotation


# static fields
.field public static final ENV_TYPE_CONTENT_SCRIPT:I = 0x2

.field public static final ENV_TYPE_EXTENSION:I = 0x1

.field static final ENV_TYPE_UNKNOWN:I


# instance fields
.field public final environmentType:I

.field final isTopLevel:Z

.field public final session:Lorg/mozilla/geckoview/GeckoSession;

.field public final url:Ljava/lang/String;

.field public final webExtension:Lorg/mozilla/geckoview/WebExtension;


# direct methods
.method protected constructor <init>()V
    .locals 2

    .line 1227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1228
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 1229
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1230
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->isTopLevel:Z

    .line 1231
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->url:Ljava/lang/String;

    .line 1232
    iput v1, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->environmentType:I

    .line 1233
    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;IZ)V
    .locals 0

    .line 1218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1219
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 1220
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1221
    iput-boolean p5, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->isTopLevel:Z

    .line 1222
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->url:Ljava/lang/String;

    .line 1223
    iput p4, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->environmentType:I

    .line 1224
    return-void
.end method


# virtual methods
.method public isTopLevel()Z
    .locals 1

    .line 1241
    iget-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->isTopLevel:Z

    return v0
.end method
