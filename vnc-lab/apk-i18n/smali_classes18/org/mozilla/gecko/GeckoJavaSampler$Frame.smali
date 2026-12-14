.class Lorg/mozilla/gecko/GeckoJavaSampler$Frame;
.super Ljava/lang/Object;
.source "GeckoJavaSampler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoJavaSampler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Frame"
.end annotation


# instance fields
.field public final className:Ljava/lang/String;

.field public final lineNumber:I

.field public final methodName:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 158
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 159
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Frame;->methodName:Ljava/lang/String;

    .line 160
    iput-object p2, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Frame;->className:Ljava/lang/String;

    .line 161
    iput p3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Frame;->lineNumber:I

    .line 162
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;ILorg/mozilla/gecko/GeckoJavaSampler$Frame-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/GeckoJavaSampler$Frame;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
