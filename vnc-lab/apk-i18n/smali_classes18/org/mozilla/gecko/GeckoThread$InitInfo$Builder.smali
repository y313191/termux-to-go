.class public Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;
.super Ljava/lang/Object;
.source "GeckoThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoThread$InitInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mArgs:[Ljava/lang/String;

.field private mExtras:Landroid/os/Bundle;

.field private mFds:[I

.field private mFlags:I

.field private mOutFilePath:Ljava/lang/String;

.field private mPrefs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mUserSerialNumber:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmArgs(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)[Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->mArgs:[Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmExtras(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)Landroid/os/Bundle;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->mExtras:Landroid/os/Bundle;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFds(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)[I
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->mFds:[I

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFlags(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->mFlags:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmOutFilePath(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->mOutFilePath:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPrefs(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->mPrefs:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserSerialNumber(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->mUserSerialNumber:Ljava/lang/String;

    return-object p0
.end method

.method private constructor <init>()V
    .locals 0

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public args([Ljava/lang/String;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;
    .locals 0

    .line 220
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->mArgs:[Ljava/lang/String;

    .line 221
    return-object p0
.end method

.method public build()Lorg/mozilla/gecko/GeckoThread$InitInfo;
    .locals 2

    .line 216
    new-instance v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/gecko/GeckoThread$InitInfo;-><init>(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;Lorg/mozilla/gecko/GeckoThread$InitInfo-IA;)V

    return-object v0
.end method

.method public extras(Landroid/os/Bundle;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;
    .locals 0

    .line 225
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->mExtras:Landroid/os/Bundle;

    .line 226
    return-object p0
.end method

.method public fds([I)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;
    .locals 0

    .line 250
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->mFds:[I

    .line 251
    return-object p0
.end method

.method public flags(I)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;
    .locals 0

    .line 230
    iput p1, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->mFlags:I

    .line 231
    return-object p0
.end method

.method public outFilePath(Ljava/lang/String;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;
    .locals 0

    .line 245
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->mOutFilePath:Ljava/lang/String;

    .line 246
    return-object p0
.end method

.method public prefs(Ljava/util/Map;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;"
        }
    .end annotation

    .line 235
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->mPrefs:Ljava/util/Map;

    .line 236
    return-object p0
.end method

.method public userSerialNumber(Ljava/lang/String;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;
    .locals 0

    .line 240
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->mUserSerialNumber:Ljava/lang/String;

    .line 241
    return-object p0
.end method
