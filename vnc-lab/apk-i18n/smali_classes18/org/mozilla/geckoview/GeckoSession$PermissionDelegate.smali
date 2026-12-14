.class public interface abstract Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "PermissionDelegate"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;,
        Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;,
        Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;,
        Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;
    }
.end annotation


# static fields
.field public static final PERMISSION_AUTOPLAY_AUDIBLE:I = 0x5

.field public static final PERMISSION_AUTOPLAY_INAUDIBLE:I = 0x4

.field public static final PERMISSION_DESKTOP_NOTIFICATION:I = 0x1

.field public static final PERMISSION_GEOLOCATION:I = 0x0

.field public static final PERMISSION_LOCAL_DEVICE_ACCESS:I = 0x9

.field public static final PERMISSION_LOCAL_NETWORK_ACCESS:I = 0xa

.field public static final PERMISSION_MEDIA_KEY_SYSTEM_ACCESS:I = 0x6

.field public static final PERMISSION_PERSISTENT_STORAGE:I = 0x2

.field public static final PERMISSION_STORAGE_ACCESS:I = 0x8

.field public static final PERMISSION_TRACKING:I = 0x7

.field public static final PERMISSION_XR:I = 0x3


# virtual methods
.method public onAndroidPermissionsRequest(Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;)V
    .locals 0

    .line 7693
    invoke-interface {p3}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;->reject()V

    .line 7694
    return-void
.end method

.method public onContentPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 7714
    const/4 p1, 0x3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public onMediaPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;)V
    .locals 0

    .line 7879
    invoke-interface {p5}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;->reject()V

    .line 7880
    return-void
.end method
