.class final Lcom/termux/app/ux/UxWebDebug$Channel;
.super Ljava/lang/Object;
.source "UxWebDebug.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxWebDebug;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Channel"
.end annotation


# instance fields
.field final logs:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/termux/app/ux/UxWebDebug$Entry;",
            ">;"
        }
    .end annotation
.end field

.field final net:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field volatile port:Lorg/mozilla/geckoview/WebExtension$Port;

.field final session:Lorg/mozilla/geckoview/GeckoSession;

.field volatile url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->url:Ljava/lang/String;

    .line 117
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->logs:Ljava/util/ArrayDeque;

    .line 119
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->net:Ljava/util/ArrayList;

    .line 122
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 123
    return-void
.end method
