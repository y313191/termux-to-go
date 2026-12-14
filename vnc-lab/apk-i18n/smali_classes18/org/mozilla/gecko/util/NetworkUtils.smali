.class public Lorg/mozilla/gecko/util/NetworkUtils;
.super Ljava/lang/Object;
.source "NetworkUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;,
        Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;,
        Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getConnectionSubType(Landroid/net/ConnectivityManager;)Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;
    .locals 1

    .line 84
    if-nez p0, :cond_0

    .line 85
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 88
    :cond_0
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    .line 90
    if-nez p0, :cond_1

    .line 91
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 94
    :cond_1
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 104
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 96
    :sswitch_0
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->ETHERNET:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 100
    :sswitch_1
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->WIMAX:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 102
    :sswitch_2
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->WIFI:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 98
    :sswitch_3
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->getSubtype()I

    move-result p0

    invoke-static {p0}, Lorg/mozilla/gecko/util/NetworkUtils;->getGenericMobileSubtype(I)Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    move-result-object p0

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_3
        0x1 -> :sswitch_2
        0x6 -> :sswitch_1
        0x9 -> :sswitch_0
    .end sparse-switch
.end method

.method public static getConnectionType(Landroid/net/ConnectivityManager;)Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;
    .locals 0

    .line 109
    if-nez p0, :cond_0

    .line 110
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->NONE:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    return-object p0

    .line 113
    :cond_0
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    .line 114
    if-nez p0, :cond_1

    .line 115
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->NONE:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    return-object p0

    .line 118
    :cond_1
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->getType()I

    move-result p0

    sparse-switch p0, :sswitch_data_0

    .line 130
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->OTHER:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    return-object p0

    .line 122
    :sswitch_0
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->ETHERNET:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    return-object p0

    .line 120
    :sswitch_1
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->BLUETOOTH:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    return-object p0

    .line 128
    :sswitch_2
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->WIFI:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    return-object p0

    .line 126
    :sswitch_3
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->CELLULAR:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_3
        0x1 -> :sswitch_2
        0x6 -> :sswitch_3
        0x7 -> :sswitch_1
        0x9 -> :sswitch_0
    .end sparse-switch
.end method

.method private static getGenericMobileSubtype(I)Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;
    .locals 0

    .line 146
    packed-switch p0, :pswitch_data_0

    .line 169
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 167
    :pswitch_0
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->CELL_4G:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 164
    :pswitch_1
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->CELL_3G:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 153
    :pswitch_2
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->CELL_2G:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public static getNetworkStatus(Landroid/net/ConnectivityManager;)Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;
    .locals 0

    .line 135
    if-nez p0, :cond_0

    .line 136
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    return-object p0

    .line 139
    :cond_0
    invoke-static {p0}, Lorg/mozilla/gecko/util/NetworkUtils;->isConnected(Landroid/net/ConnectivityManager;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 140
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;->UP:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    return-object p0

    .line 142
    :cond_1
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;->DOWN:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    return-object p0
.end method

.method public static isConnected(Landroid/net/ConnectivityManager;)Z
    .locals 1

    .line 68
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 69
    return v0

    .line 72
    :cond_0
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    .line 73
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method
