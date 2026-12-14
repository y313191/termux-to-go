.class public interface abstract Lorg/mozilla/geckoview/WebExtension$Download$Info;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension$Download;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Info"
.end annotation


# virtual methods
.method public bytesReceived()J
    .locals 2

    .line 2831
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public canResume()Z
    .locals 1

    .line 2840
    const/4 v0, 0x0

    return v0
.end method

.method public endTime()Ljava/lang/Long;
    .locals 1

    .line 2850
    const/4 v0, 0x0

    return-object v0
.end method

.method public error()Ljava/lang/Integer;
    .locals 1

    .line 2861
    const/4 v0, 0x0

    return-object v0
.end method

.method public estimatedEndTime()Ljava/lang/Long;
    .locals 1

    .line 2871
    const/4 v0, 0x0

    return-object v0
.end method

.method public fileExists()Z
    .locals 1

    .line 2877
    const/4 v0, 0x0

    return v0
.end method

.method public fileSize()J
    .locals 2

    .line 2893
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public filename()Ljava/lang/String;
    .locals 1

    .line 2884
    const-string v0, ""

    return-object v0
.end method

.method public mime()Ljava/lang/String;
    .locals 1

    .line 2900
    const-string v0, ""

    return-object v0
.end method

.method public paused()Z
    .locals 1

    .line 2909
    const/4 v0, 0x0

    return v0
.end method

.method public referrer()Ljava/lang/String;
    .locals 1

    .line 2916
    const-string v0, ""

    return-object v0
.end method

.method public startTime()J
    .locals 2

    .line 2924
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public state()I
    .locals 1

    .line 2933
    const/4 v0, 0x0

    return v0
.end method

.method public totalBytes()J
    .locals 2

    .line 2943
    const-wide/16 v0, -0x1

    return-wide v0
.end method
