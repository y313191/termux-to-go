.class public Lorg/webrtc/videoengine/VideoCaptureDeviceInfoAndroid;
.super Ljava/lang/Object;
.source "VideoCaptureDeviceInfoAndroid.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "WEBRTC-JC"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createDeviceList(Lorg/webrtc/CameraEnumerator;)[Lorg/webrtc/videoengine/CaptureCapabilityAndroid;
    .locals 13

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 50
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 52
    invoke-interface {p0}, Lorg/webrtc/CameraEnumerator;->getDeviceNames()[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_9

    aget-object v6, v2, v5

    .line 53
    invoke-interface {p0, v6}, Lorg/webrtc/CameraEnumerator;->getSupportedFormats(Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    .line 54
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    .line 55
    if-gtz v8, :cond_0

    .line 56
    goto/16 :goto_3

    .line 59
    :cond_0
    new-instance v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;

    invoke-direct {v9}, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;-><init>()V

    .line 69
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Facing "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-interface {p0, v6}, Lorg/webrtc/CameraEnumerator;->isFrontFacing(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1

    const-string v11, "front"

    goto :goto_1

    :cond_1
    const-string v11, "back"

    :goto_1
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ":"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->name:Ljava/lang/String;

    .line 72
    invoke-interface {p0, v6}, Lorg/webrtc/CameraEnumerator;->isInfrared(Ljava/lang/String;)Z

    move-result v10

    .line 73
    iput-boolean v10, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->infrared:Z

    .line 74
    if-eqz v10, :cond_2

    .line 75
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->name:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " (infrared)"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->name:Ljava/lang/String;

    .line 80
    :cond_2
    iput v4, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->orientation:I

    .line 82
    new-array v10, v8, [I

    iput-object v10, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->width:[I

    .line 83
    new-array v8, v8, [I

    iput-object v8, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->height:[I

    .line 84
    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat;

    iget-object v8, v8, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat;->framerate:Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat$FramerateRange;

    iget v8, v8, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat$FramerateRange;->min:I

    iput v8, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->minMilliFPS:I

    .line 85
    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat;

    iget-object v8, v8, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat;->framerate:Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat$FramerateRange;

    iget v8, v8, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat$FramerateRange;->max:I

    iput v8, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->maxMilliFPS:I

    .line 86
    nop

    .line 87
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move v8, v4

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat;

    .line 88
    iget-object v11, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->width:[I

    iget v12, v10, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat;->width:I

    aput v12, v11, v8

    .line 89
    iget-object v11, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->height:[I

    iget v12, v10, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat;->height:I

    aput v12, v11, v8

    .line 90
    iget-object v11, v10, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat;->framerate:Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat$FramerateRange;

    iget v11, v11, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat$FramerateRange;->min:I

    iget v12, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->minMilliFPS:I

    if-ge v11, v12, :cond_3

    .line 91
    iget-object v11, v10, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat;->framerate:Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat$FramerateRange;

    iget v11, v11, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat$FramerateRange;->min:I

    iput v11, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->minMilliFPS:I

    .line 93
    :cond_3
    iget-object v11, v10, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat;->framerate:Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat$FramerateRange;

    iget v11, v11, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat$FramerateRange;->max:I

    iget v12, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->maxMilliFPS:I

    if-le v11, v12, :cond_4

    .line 94
    iget-object v10, v10, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat;->framerate:Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat$FramerateRange;

    iget v10, v10, Lorg/webrtc/CameraEnumerationAndroid$CaptureFormat$FramerateRange;->max:I

    iput v10, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->maxMilliFPS:I

    .line 96
    :cond_4
    add-int/lit8 v8, v8, 0x1

    .line 97
    goto :goto_2

    .line 98
    :cond_5
    invoke-interface {p0, v6}, Lorg/webrtc/CameraEnumerator;->isFrontFacing(Ljava/lang/String;)Z

    move-result v6

    iput-boolean v6, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->frontFacing:Z

    .line 102
    iget-boolean v6, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->infrared:Z

    if-nez v6, :cond_7

    .line 103
    iget-boolean v6, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->frontFacing:Z

    if-eqz v6, :cond_6

    .line 104
    invoke-virtual {v0, v4, v9}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_3

    .line 106
    :cond_6
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 109
    :cond_7
    iget-boolean v6, v9, Lorg/webrtc/videoengine/CaptureCapabilityAndroid;->frontFacing:Z

    if-eqz v6, :cond_8

    .line 110
    invoke-virtual {v1, v4, v9}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_3

    .line 112
    :cond_8
    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 117
    :cond_9
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 119
    new-array p0, v4, [Lorg/webrtc/videoengine/CaptureCapabilityAndroid;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lorg/webrtc/videoengine/CaptureCapabilityAndroid;

    return-object p0
.end method

.method private static getDeviceInfo()[Lorg/webrtc/videoengine/CaptureCapabilityAndroid;
    .locals 2

    .line 38
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 40
    invoke-static {v0}, Lorg/webrtc/Camera2Enumerator;->isSupported(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 41
    new-instance v1, Lorg/webrtc/Camera2Enumerator;

    invoke-direct {v1, v0}, Lorg/webrtc/Camera2Enumerator;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Lorg/webrtc/videoengine/VideoCaptureDeviceInfoAndroid;->createDeviceList(Lorg/webrtc/CameraEnumerator;)[Lorg/webrtc/videoengine/CaptureCapabilityAndroid;

    move-result-object v0

    return-object v0

    .line 43
    :cond_0
    new-instance v0, Lorg/webrtc/Camera1Enumerator;

    invoke-direct {v0}, Lorg/webrtc/Camera1Enumerator;-><init>()V

    invoke-static {v0}, Lorg/webrtc/videoengine/VideoCaptureDeviceInfoAndroid;->createDeviceList(Lorg/webrtc/CameraEnumerator;)[Lorg/webrtc/videoengine/CaptureCapabilityAndroid;

    move-result-object v0

    return-object v0
.end method
