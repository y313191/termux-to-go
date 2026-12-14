.class public Lorg/mozilla/gecko/GeckoDragAndDrop;
.super Ljava/lang/Object;
.source "GeckoDragAndDrop.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;,
        Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "GeckoDragAndDrop"

.field private static final MIMETYPE_NATIVE:Ljava/lang/String; = "application/x-moz-draganddrop"

.field private static mEndingSession:Z

.field private static sDragClipData:Landroid/content/ClipData;

.field private static final sSupportedMimeType:[Ljava/lang/String;

.field private static sX:F

.field private static sY:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 27
    const-string v0, "text/html"

    const-string v1, "text/plain"

    const-string v2, "application/x-moz-draganddrop"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->sSupportedMimeType:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createDropData(Landroid/view/DragEvent;)Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;
    .locals 6

    .line 163
    invoke-virtual {p0}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object v0

    .line 165
    invoke-virtual {p0}, Landroid/view/DragEvent;->getAction()I

    move-result v1

    const/4 v2, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-ne v1, v2, :cond_2

    .line 167
    sget-object p0, Lorg/mozilla/gecko/GeckoDragAndDrop;->sSupportedMimeType:[Ljava/lang/String;

    array-length v1, p0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v2, p0, v3

    .line 168
    invoke-virtual {v0, v2}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 169
    new-instance p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;

    invoke-direct {p0, v2}, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;-><init>(Ljava/lang/String;)V

    return-object p0

    .line 167
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 172
    :cond_1
    return-object v4

    .line 175
    :cond_2
    invoke-virtual {p0}, Landroid/view/DragEvent;->getAction()I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_3

    .line 176
    return-object v4

    .line 179
    :cond_3
    invoke-virtual {p0}, Landroid/view/DragEvent;->getClipData()Landroid/content/ClipData;

    move-result-object p0

    .line 180
    if-eqz p0, :cond_9

    invoke-virtual {p0}, Landroid/content/ClipData;->getItemCount()I

    move-result v1

    if-nez v1, :cond_4

    goto :goto_1

    .line 184
    :cond_4
    const-string v1, "application/x-moz-draganddrop"

    invoke-virtual {v0, v1}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 188
    new-instance p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;

    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;-><init>()V

    return-object p0

    .line 190
    :cond_5
    const-string v1, "text/html"

    invoke-virtual {v0, v1}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 191
    invoke-virtual {p0, v3}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ClipData$Item;->getHtmlText()Ljava/lang/String;

    move-result-object p0

    .line 192
    if-nez p0, :cond_6

    .line 193
    return-object v4

    .line 198
    :cond_6
    new-instance v0, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 201
    :cond_7
    invoke-virtual {p0, v3}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p0

    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 202
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 206
    new-instance v0, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;

    const-string v1, "text/plain"

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 208
    :cond_8
    return-object v4

    .line 181
    :cond_9
    :goto_1
    return-object v4
.end method

.method private static endDragSession()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 260
    const/4 v0, 0x1

    sput-boolean v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->mEndingSession:Z

    .line 261
    return-void
.end method

.method private static getDragClipData()Landroid/content/ClipData;
    .locals 1

    .line 216
    sget-object v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->sDragClipData:Landroid/content/ClipData;

    return-object v0
.end method

.method public static getLocationX()F
    .locals 1

    .line 147
    sget v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->sX:F

    return v0
.end method

.method public static getLocationY()F
    .locals 1

    .line 151
    sget v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->sY:F

    return v0
.end method

.method public static onDragEvent(Landroid/view/DragEvent;)Z
    .locals 3

    .line 120
    invoke-virtual {p0}, Landroid/view/DragEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 135
    :pswitch_0
    sput-boolean v2, Lorg/mozilla/gecko/GeckoDragAndDrop;->mEndingSession:Z

    .line 136
    return v2

    .line 131
    :pswitch_1
    invoke-virtual {p0}, Landroid/view/DragEvent;->getX()F

    move-result v0

    sput v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->sX:F

    .line 132
    invoke-virtual {p0}, Landroid/view/DragEvent;->getY()F

    move-result p0

    sput p0, Lorg/mozilla/gecko/GeckoDragAndDrop;->sY:F

    .line 133
    goto :goto_0

    .line 127
    :pswitch_2
    invoke-virtual {p0}, Landroid/view/DragEvent;->getX()F

    move-result v0

    sput v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->sX:F

    .line 128
    invoke-virtual {p0}, Landroid/view/DragEvent;->getY()F

    move-result p0

    sput p0, Lorg/mozilla/gecko/GeckoDragAndDrop;->sY:F

    .line 129
    goto :goto_0

    .line 122
    :pswitch_3
    sput-boolean v1, Lorg/mozilla/gecko/GeckoDragAndDrop;->mEndingSession:Z

    .line 123
    invoke-virtual {p0}, Landroid/view/DragEvent;->getX()F

    move-result v0

    sput v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->sX:F

    .line 124
    invoke-virtual {p0}, Landroid/view/DragEvent;->getY()F

    move-result p0

    sput p0, Lorg/mozilla/gecko/GeckoDragAndDrop;->sY:F

    .line 125
    nop

    .line 140
    :goto_0
    sget-boolean p0, Lorg/mozilla/gecko/GeckoDragAndDrop;->mEndingSession:Z

    if-eqz p0, :cond_0

    .line 141
    return v1

    .line 143
    :cond_0
    return v2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static setDragClipData(Landroid/content/ClipData;)V
    .locals 0

    .line 212
    sput-object p0, Lorg/mozilla/gecko/GeckoDragAndDrop;->sDragClipData:Landroid/content/ClipData;

    .line 213
    return-void
.end method

.method private static setDragData(Ljava/lang/CharSequence;Ljava/lang/String;)V
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 225
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "application/x-moz-draganddrop"

    const-string v2, "drag item"

    if-eqz v0, :cond_0

    .line 226
    new-instance p0, Landroid/content/ClipDescription;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v2, p1}, Landroid/content/ClipDescription;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;)V

    .line 228
    new-instance p1, Landroid/content/ClipData$Item;

    const-string v0, ""

    invoke-direct {p1, v0}, Landroid/content/ClipData$Item;-><init>(Ljava/lang/CharSequence;)V

    .line 229
    new-instance v0, Landroid/content/ClipData;

    invoke-direct {v0, p0, p1}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    .line 230
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoDragAndDrop;->setDragClipData(Landroid/content/ClipData;)V

    .line 231
    return-void

    .line 234
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v3, "text/plain"

    if-eqz v0, :cond_1

    .line 235
    new-instance p1, Landroid/content/ClipDescription;

    filled-new-array {v1, v3}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v2, v0}, Landroid/content/ClipDescription;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;)V

    .line 238
    new-instance v0, Landroid/content/ClipData$Item;

    invoke-direct {v0, p0}, Landroid/content/ClipData$Item;-><init>(Ljava/lang/CharSequence;)V

    .line 239
    new-instance p0, Landroid/content/ClipData;

    invoke-direct {p0, p1, v0}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    .line 240
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoDragAndDrop;->setDragClipData(Landroid/content/ClipData;)V

    .line 241
    return-void

    .line 244
    :cond_1
    new-instance v0, Landroid/content/ClipDescription;

    const-string v4, "text/html"

    filled-new-array {v1, v4, v3}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/content/ClipDescription;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;)V

    .line 252
    new-instance v1, Landroid/content/ClipData$Item;

    invoke-direct {v1, p0, p1}, Landroid/content/ClipData$Item;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    .line 253
    new-instance p0, Landroid/content/ClipData;

    invoke-direct {p0, v0, v1}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    .line 254
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoDragAndDrop;->setDragClipData(Landroid/content/ClipData;)V

    .line 255
    return-void
.end method

.method public static startDragAndDrop(Landroid/view/View;Landroid/graphics/Bitmap;)V
    .locals 3

    .line 101
    sget-object v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->sDragClipData:Landroid/content/ClipData;

    new-instance v1, Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;

    invoke-direct {v1, p1}, Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;-><init>(Landroid/graphics/Bitmap;)V

    const/16 p1, 0x100

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2, p1}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    .line 102
    sput-object v2, Lorg/mozilla/gecko/GeckoDragAndDrop;->sDragClipData:Landroid/content/ClipData;

    .line 103
    return-void
.end method

.method public static updateDragImage(Landroid/view/View;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 106
    new-instance v0, Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->updateDragShadow(Landroid/view/View$DragShadowBuilder;)V

    .line 107
    return-void
.end method
