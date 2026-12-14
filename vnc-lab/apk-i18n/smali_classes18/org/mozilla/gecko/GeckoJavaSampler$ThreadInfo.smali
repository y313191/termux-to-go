.class Lorg/mozilla/gecko/GeckoJavaSampler$ThreadInfo;
.super Ljava/lang/Object;
.source "GeckoJavaSampler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoJavaSampler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ThreadInfo"
.end annotation


# instance fields
.field private final mId:J

.field private final mName:Ljava/lang/String;


# direct methods
.method public constructor <init>(JLjava/lang/String;)V
    .locals 0

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    iput-wide p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$ThreadInfo;->mId:J

    .line 172
    iput-object p3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$ThreadInfo;->mName:Ljava/lang/String;

    .line 173
    return-void
.end method


# virtual methods
.method public getId()J
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 177
    iget-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$ThreadInfo;->mId:J

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 182
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$ThreadInfo;->mName:Ljava/lang/String;

    return-object v0
.end method
