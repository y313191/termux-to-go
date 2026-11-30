.class public final Lcom/termux/app/ux/UxFileTypes;
.super Ljava/lang/Object;
.source "UxFileTypes.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxFileTypes$Kind;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    return-void
.end method

.method public static colorRes(Lcom/termux/app/ux/UxFileTypes$Kind;)I
    .locals 2
    .param p0, "kind"    # Lcom/termux/app/ux/UxFileTypes$Kind;

    .line 52
    sget-object v0, Lcom/termux/app/ux/UxFileTypes$1;->$SwitchMap$com$termux$app$ux$UxFileTypes$Kind:[I

    invoke-virtual {p0}, Lcom/termux/app/ux/UxFileTypes$Kind;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 60
    sget v0, Lcom/termux/R$color;->ux_file_text:I

    return v0

    .line 59
    :pswitch_0
    sget v0, Lcom/termux/R$color;->ux_file_text:I

    return v0

    .line 58
    :pswitch_1
    sget v0, Lcom/termux/R$color;->ux_file_video:I

    return v0

    .line 57
    :pswitch_2
    sget v0, Lcom/termux/R$color;->ux_file_music:I

    return v0

    .line 56
    :pswitch_3
    sget v0, Lcom/termux/R$color;->ux_file_code:I

    return v0

    .line 55
    :pswitch_4
    sget v0, Lcom/termux/R$color;->ux_file_image:I

    return v0

    .line 54
    :pswitch_5
    sget v0, Lcom/termux/R$color;->ux_file_archive:I

    return v0

    .line 53
    :pswitch_6
    sget v0, Lcom/termux/R$color;->ux_file_folder:I

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static iconRes(Lcom/termux/app/ux/UxFileTypes$Kind;)I
    .locals 2
    .param p0, "kind"    # Lcom/termux/app/ux/UxFileTypes$Kind;

    .line 42
    sget-object v0, Lcom/termux/app/ux/UxFileTypes$1;->$SwitchMap$com$termux$app$ux$UxFileTypes$Kind:[I

    invoke-virtual {p0}, Lcom/termux/app/ux/UxFileTypes$Kind;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 46
    sget v0, Lcom/termux/R$drawable;->ux_ic_file:I

    return v0

    .line 44
    :pswitch_0
    sget v0, Lcom/termux/R$drawable;->ux_ic_folder:I

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public static kindOf(Ljava/lang/String;Z)Lcom/termux/app/ux/UxFileTypes$Kind;
    .locals 5
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "isDirectory"    # Z

    .line 14
    if-eqz p1, :cond_0

    sget-object v0, Lcom/termux/app/ux/UxFileTypes$Kind;->FOLDER:Lcom/termux/app/ux/UxFileTypes$Kind;

    return-object v0

    .line 15
    :cond_0
    const-string v0, ""

    if-nez p0, :cond_1

    move-object v1, v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 16
    .local v1, "lower":Ljava/lang/String;
    :goto_0
    const/16 v2, 0x2e

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    .line 17
    .local v3, "dot":I
    if-gez v3, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v3, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 19
    .local v0, "ext":Ljava/lang/String;
    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    :cond_3
    goto/16 :goto_2

    :sswitch_0
    const-string v2, "yaml"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x21

    goto/16 :goto_3

    :sswitch_1
    const-string v2, "webp"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x10

    goto/16 :goto_3

    :sswitch_2
    const-string v2, "webm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x2f

    goto/16 :goto_3

    :sswitch_3
    const-string v2, "json"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x1f

    goto/16 :goto_3

    :sswitch_4
    const-string v2, "jpeg"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0xe

    goto/16 :goto_3

    :sswitch_5
    const-string v2, "java"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x13

    goto/16 :goto_3

    :sswitch_6
    const-string v2, "html"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x22

    goto/16 :goto_3

    :sswitch_7
    const-string v2, "flac"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x27

    goto/16 :goto_3

    :sswitch_8
    const-string v2, "conf"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x33

    goto/16 :goto_3

    :sswitch_9
    const-string v2, "zst"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0xb

    goto/16 :goto_3

    :sswitch_a
    const-string v2, "zip"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x0

    goto/16 :goto_3

    :sswitch_b
    const-string v2, "yml"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x20

    goto/16 :goto_3

    :sswitch_c
    const-string v2, "xml"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x1e

    goto/16 :goto_3

    :sswitch_d
    const-string v2, "wav"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x26

    goto/16 :goto_3

    :sswitch_e
    const-string v2, "txt"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x30

    goto/16 :goto_3

    :sswitch_f
    const-string v2, "tgz"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x3

    goto/16 :goto_3

    :sswitch_10
    const-string v2, "tar"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x1

    goto/16 :goto_3

    :sswitch_11
    const-string v2, "svg"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x12

    goto/16 :goto_3

    :sswitch_12
    const-string v2, "rar"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x7

    goto/16 :goto_3

    :sswitch_13
    const-string v2, "png"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0xc

    goto/16 :goto_3

    :sswitch_14
    const-string v2, "ogg"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x28

    goto/16 :goto_3

    :sswitch_15
    const-string v4, "mov"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto/16 :goto_3

    :sswitch_16
    const-string v2, "mp4"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x2b

    goto/16 :goto_3

    :sswitch_17
    const-string v2, "mp3"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x25

    goto/16 :goto_3

    :sswitch_18
    const-string v2, "mkv"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x2c

    goto/16 :goto_3

    :sswitch_19
    const-string v2, "log"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x32

    goto/16 :goto_3

    :sswitch_1a
    const-string v2, "m4a"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x29

    goto/16 :goto_3

    :sswitch_1b
    const-string v2, "jpg"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0xd

    goto/16 :goto_3

    :sswitch_1c
    const-string v2, "jar"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x8

    goto/16 :goto_3

    :sswitch_1d
    const-string v2, "ini"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x35

    goto/16 :goto_3

    :sswitch_1e
    const-string v2, "gif"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0xf

    goto/16 :goto_3

    :sswitch_1f
    const-string v2, "deb"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0xa

    goto/16 :goto_3

    :sswitch_20
    const-string v2, "css"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x23

    goto/16 :goto_3

    :sswitch_21
    const-string v2, "cpp"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x1a

    goto/16 :goto_3

    :sswitch_22
    const-string v2, "bz2"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x4

    goto/16 :goto_3

    :sswitch_23
    const-string v2, "bmp"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x11

    goto/16 :goto_3

    :sswitch_24
    const-string v2, "avi"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x2d

    goto/16 :goto_3

    :sswitch_25
    const-string v2, "apk"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x9

    goto/16 :goto_3

    :sswitch_26
    const-string v2, "aac"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x2a

    goto/16 :goto_3

    :sswitch_27
    const-string v2, "xz"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x5

    goto/16 :goto_3

    :sswitch_28
    const-string v2, "ts"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x17

    goto/16 :goto_3

    :sswitch_29
    const-string v2, "sh"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x1d

    goto/16 :goto_3

    :sswitch_2a
    const-string v2, "rs"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x1c

    goto/16 :goto_3

    :sswitch_2b
    const-string v2, "py"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x15

    goto/16 :goto_3

    :sswitch_2c
    const-string v2, "md"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x31

    goto/16 :goto_3

    :sswitch_2d
    const-string v2, "kt"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x14

    goto :goto_3

    :sswitch_2e
    const-string v2, "js"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x16

    goto :goto_3

    :sswitch_2f
    const-string v2, "gz"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x2

    goto :goto_3

    :sswitch_30
    const-string v2, "go"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x1b

    goto :goto_3

    :sswitch_31
    const-string v2, "7z"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x6

    goto :goto_3

    :sswitch_32
    const-string v2, "h"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x19

    goto :goto_3

    :sswitch_33
    const-string v2, "c"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x18

    goto :goto_3

    :sswitch_34
    const-string v2, "properties"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x34

    goto :goto_3

    :sswitch_35
    const-string v2, "gradle"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x24

    goto :goto_3

    :goto_2
    const/4 v2, -0x1

    :goto_3
    packed-switch v2, :pswitch_data_0

    .line 36
    sget-object v2, Lcom/termux/app/ux/UxFileTypes$Kind;->OTHER:Lcom/termux/app/ux/UxFileTypes$Kind;

    return-object v2

    .line 34
    :pswitch_0
    sget-object v2, Lcom/termux/app/ux/UxFileTypes$Kind;->TEXT:Lcom/termux/app/ux/UxFileTypes$Kind;

    return-object v2

    .line 32
    :pswitch_1
    sget-object v2, Lcom/termux/app/ux/UxFileTypes$Kind;->VIDEO:Lcom/termux/app/ux/UxFileTypes$Kind;

    return-object v2

    .line 30
    :pswitch_2
    sget-object v2, Lcom/termux/app/ux/UxFileTypes$Kind;->MUSIC:Lcom/termux/app/ux/UxFileTypes$Kind;

    return-object v2

    .line 28
    :pswitch_3
    sget-object v2, Lcom/termux/app/ux/UxFileTypes$Kind;->CODE:Lcom/termux/app/ux/UxFileTypes$Kind;

    return-object v2

    .line 24
    :pswitch_4
    sget-object v2, Lcom/termux/app/ux/UxFileTypes$Kind;->IMAGE:Lcom/termux/app/ux/UxFileTypes$Kind;

    return-object v2

    .line 22
    :pswitch_5
    sget-object v2, Lcom/termux/app/ux/UxFileTypes$Kind;->ARCHIVE:Lcom/termux/app/ux/UxFileTypes$Kind;

    return-object v2

    nop

    :sswitch_data_0
    .sparse-switch
        -0x49c8c3b9 -> :sswitch_35
        -0x373272cd -> :sswitch_34
        0x63 -> :sswitch_33
        0x68 -> :sswitch_32
        0x723 -> :sswitch_31
        0xce8 -> :sswitch_30
        0xcf3 -> :sswitch_2f
        0xd49 -> :sswitch_2e
        0xd69 -> :sswitch_2d
        0xd97 -> :sswitch_2c
        0xe09 -> :sswitch_2b
        0xe41 -> :sswitch_2a
        0xe55 -> :sswitch_29
        0xe7f -> :sswitch_28
        0xf02 -> :sswitch_27
        0x17843 -> :sswitch_26
        0x17a1c -> :sswitch_25
        0x17ad4 -> :sswitch_24
        0x17d85 -> :sswitch_23
        0x17eda -> :sswitch_22
        0x181a3 -> :sswitch_21
        0x18203 -> :sswitch_20
        0x18401 -> :sswitch_1f
        0x18fc4 -> :sswitch_1e
        0x197e4 -> :sswitch_1d
        0x19a1b -> :sswitch_1c
        0x19be1 -> :sswitch_1b
        0x19fda -> :sswitch_1a
        0x1a344 -> :sswitch_19
        0x1a698 -> :sswitch_18
        0x1a6f0 -> :sswitch_17
        0x1a6f1 -> :sswitch_16
        0x1a714 -> :sswitch_15
        0x1ad8f -> :sswitch_14
        0x1b229 -> :sswitch_13
        0x1b823 -> :sswitch_12
        0x1be64 -> :sswitch_11
        0x1bfa5 -> :sswitch_10
        0x1c067 -> :sswitch_f
        0x1c270 -> :sswitch_e
        0x1caec -> :sswitch_d
        0x1d017 -> :sswitch_c
        0x1d3d8 -> :sswitch_b
        0x1d721 -> :sswitch_a
        0x1d85b -> :sswitch_9
        0x2eaf24 -> :sswitch_8
        0x2fff68 -> :sswitch_7
        0x3107ab -> :sswitch_6
        0x31aa22 -> :sswitch_5
        0x31e068 -> :sswitch_4
        0x31ece8 -> :sswitch_3
        0x379f99 -> :sswitch_2
        0x379f9c -> :sswitch_1
        0x387aa7 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
