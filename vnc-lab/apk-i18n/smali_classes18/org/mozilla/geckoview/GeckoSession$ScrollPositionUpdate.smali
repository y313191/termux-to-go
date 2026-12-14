.class public Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ScrollPositionUpdate"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate$SourceType;
    }
.end annotation


# static fields
.field public static final SOURCE_OTHER:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SOURCE_USER_INTERACTION:I
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field


# instance fields
.field public final scrollX:F

.field public final scrollY:F

.field public final source:I

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;

.field public final zoom:F


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;FFFI)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 7120
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7121
    iput p2, p0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->scrollX:F

    .line 7122
    iput p3, p0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->scrollY:F

    .line 7123
    iput p4, p0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->zoom:F

    .line 7124
    iput p5, p0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->source:I

    .line 7125
    return-void
.end method
