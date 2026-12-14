.class public Lorg/mozilla/gecko/GeckoThread$InitInfo;
.super Ljava/lang/Object;
.source "GeckoThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InitInfo"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;
    }
.end annotation


# instance fields
.field public final args:[Ljava/lang/String;

.field public final extras:Landroid/os/Bundle;

.field public final fds:[I

.field public final flags:I

.field public final outFilePath:Ljava/lang/String;

.field public final prefs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final userSerialNumber:Ljava/lang/String;

.field public final xpcshell:Z


# direct methods
.method private constructor <init>(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)V
    .locals 8

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 173
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->-$$Nest$fgetmArgs(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 175
    nop

    .line 176
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->-$$Nest$fgetmArgs(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v6, v1, v4

    .line 177
    const-string v7, "-xpcshell"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 178
    const/4 v5, 0x1

    goto :goto_1

    .line 180
    :cond_0
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 176
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 183
    :cond_1
    iput-boolean v5, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->xpcshell:Z

    .line 185
    new-array v1, v3, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->args:[Ljava/lang/String;

    .line 187
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->-$$Nest$fgetmExtras(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_2

    new-instance v0, Landroid/os/Bundle;

    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->-$$Nest$fgetmExtras(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)Landroid/os/Bundle;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    goto :goto_2

    :cond_2
    new-instance v0, Landroid/os/Bundle;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(I)V

    :goto_2
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    .line 188
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->-$$Nest$fgetmFlags(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    .line 189
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->-$$Nest$fgetmPrefs(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->prefs:Ljava/util/Map;

    .line 190
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->-$$Nest$fgetmUserSerialNumber(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->userSerialNumber:Ljava/lang/String;

    .line 192
    if-eqz v5, :cond_3

    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->-$$Nest$fgetmOutFilePath(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->outFilePath:Ljava/lang/String;

    .line 194
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->-$$Nest$fgetmFds(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)[I

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->fds:[I

    .line 195
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;Lorg/mozilla/gecko/GeckoThread$InitInfo-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoThread$InitInfo;-><init>(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;)V

    return-void
.end method

.method public static builder()Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;
    .locals 2

    .line 198
    new-instance v0, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;-><init>(Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder-IA;)V

    return-object v0
.end method
