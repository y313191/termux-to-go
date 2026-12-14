.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoSession;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda10;->f$0:Lorg/mozilla/geckoview/GeckoSession;

    iput-boolean p2, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda10;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda10;->f$0:Lorg/mozilla/geckoview/GeckoSession;

    iget-boolean v1, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda10;->f$1:Z

    invoke-static {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->$r8$lambda$oeYoDYYGB2u4IteVkpbiT8x-Cjk(Lorg/mozilla/geckoview/GeckoSession;Z)V

    return-void
.end method
