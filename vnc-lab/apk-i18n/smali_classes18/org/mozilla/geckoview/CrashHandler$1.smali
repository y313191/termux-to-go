.class Lorg/mozilla/geckoview/CrashHandler$1;
.super Lorg/mozilla/geckoview/CrashHandler;
.source "CrashHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/CrashHandler;->createDefaultCrashHandler(Landroid/content/Context;)Lorg/mozilla/geckoview/CrashHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Class;)V
    .locals 0

    .line 594
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public getCrashExtras(Ljava/lang/Thread;Ljava/lang/Throwable;)Landroid/os/Bundle;
    .locals 1

    .line 597
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->getCrashExtras(Ljava/lang/Thread;Ljava/lang/Throwable;)Landroid/os/Bundle;

    move-result-object p1

    .line 599
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->ProductName:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 600
    invoke-virtual {p2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object p2

    .line 599
    const-string v0, "Fennec"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 601
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->ProductID:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "{aa3c5121-dab2-40e2-81ca-7ea25febc110}"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 602
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Version:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "162.0"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 603
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->BuildID:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "20261204170453"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 604
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Vendor:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "Mozilla"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 605
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->ReleaseChannel:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 606
    invoke-virtual {p2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object p2

    .line 605
    const-string v0, "release"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 607
    return-object p1
.end method

.method public reportException(Ljava/lang/Thread;Ljava/lang/Throwable;)Z
    .locals 0

    .line 614
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->reportException(Ljava/lang/Thread;Ljava/lang/Throwable;)Z

    move-result p1

    return p1
.end method
