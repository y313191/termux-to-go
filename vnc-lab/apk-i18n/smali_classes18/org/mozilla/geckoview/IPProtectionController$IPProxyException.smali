.class public Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;
.super Ljava/lang/RuntimeException;
.source "IPProtectionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/IPProtectionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IPProxyException"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/IPProtectionController$IPProxyException$Code;
    }
.end annotation


# static fields
.field public static final ERROR_ACTIVATION_CANCELED:I = -0x6

.field public static final ERROR_AUTH_REQUIRED:I = -0xc

.field public static final ERROR_CATASTROPHIC:I = -0x7

.field public static final ERROR_CONNECTION_FAILED:I = -0x10

.field public static final ERROR_ENROLLMENT_FAILED:I = -0xd

.field public static final ERROR_GENERIC:I = -0x9

.field public static final ERROR_INTERNAL:I = -0x12

.field public static final ERROR_INVALID_RESPONSE:I = -0xf

.field public static final ERROR_NETWORK:I = -0x2

.field public static final ERROR_NOT_ENTITLED:I = -0x13

.field public static final ERROR_NOT_READY:I = -0xa

.field public static final ERROR_NO_AUTH_PROVIDER:I = -0xe

.field public static final ERROR_NO_GPI_PROVIDER:I = -0x14

.field public static final ERROR_NO_GPI_TOKEN:I = -0x15

.field public static final ERROR_PASS_UNAVAILABLE:I = -0x4

.field public static final ERROR_QUOTA_EXHAUSTED:I = -0xb

.field public static final ERROR_SERVERLIST_UNAVAILABLE:I = -0x11

.field public static final ERROR_SERVER_NOT_FOUND:I = -0x5

.field public static final ERROR_TIMEOUT:I = -0x3

.field public static final ERROR_UNKNOWN:I = -0x1

.field public static final ERROR_VPN_UNAVAILABLE:I = -0x8

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final code:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    .line 699
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    .line 700
    iput p1, p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;->code:I

    .line 701
    return-void
.end method

.method public static fromErrorString(Ljava/lang/String;)Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;
    .locals 2

    .line 711
    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    :cond_1
    goto/16 :goto_1

    :sswitch_0
    const-string v0, "enrollment_failed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0xc

    goto/16 :goto_2

    :sswitch_1
    const-string v0, "connection-failed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x14

    goto/16 :goto_2

    :sswitch_2
    const-string v0, "invalid_response"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x11

    goto/16 :goto_2

    :sswitch_3
    const-string v0, "missing-abort-controller"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x17

    goto/16 :goto_2

    :sswitch_4
    const-string v0, "no_gpi_provider"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0xe

    goto/16 :goto_2

    :sswitch_5
    const-string v0, "unexpected_status"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x13

    goto/16 :goto_2

    :sswitch_6
    const-string v0, "unauthorized"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0xb

    goto/16 :goto_2

    :sswitch_7
    const-string v0, "no_auth_provider"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0xd

    goto/16 :goto_2

    :sswitch_8
    const-string v0, "not_entitled"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x10

    goto/16 :goto_2

    :sswitch_9
    const-string v0, "missing-activation-promise"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x16

    goto/16 :goto_2

    :sswitch_a
    const-string v0, "timeout-error"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto/16 :goto_2

    :sswitch_b
    const-string v0, "no_gpi_token"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0xf

    goto/16 :goto_2

    :sswitch_c
    const-string v0, "login_needed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0xa

    goto/16 :goto_2

    :sswitch_d
    const-string v0, "parse_error"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x12

    goto/16 :goto_2

    :sswitch_e
    const-string v0, "vpn-unavailable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x6

    goto/16 :goto_2

    :sswitch_f
    const-string v0, "catastrophic-error"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x5

    goto :goto_2

    :sswitch_10
    const-string v0, "activation-canceled"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x4

    goto :goto_2

    :sswitch_11
    const-string v0, "generic-error"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x7

    goto :goto_2

    :sswitch_12
    const-string v0, "not-ready-error"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x8

    goto :goto_2

    :sswitch_13
    const-string v0, "missing-pass"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x18

    goto :goto_2

    :sswitch_14
    const-string v0, "server-not-found"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x3

    goto :goto_2

    :sswitch_15
    const-string v0, "serverlist-unavailable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x15

    goto :goto_2

    :sswitch_16
    const-string v0, "pass-unavailable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x2

    goto :goto_2

    :sswitch_17
    const-string v0, "network-error"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    goto :goto_2

    :sswitch_18
    const-string v0, "quota-exhausted"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x9

    goto :goto_2

    :goto_1
    move p0, v1

    :goto_2
    packed-switch p0, :pswitch_data_0

    .line 758
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 756
    :pswitch_0
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/16 v0, -0x12

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 752
    :pswitch_1
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/16 v0, -0x11

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 750
    :pswitch_2
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/16 v0, -0x10

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 748
    :pswitch_3
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/16 v0, -0xf

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 744
    :pswitch_4
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/16 v0, -0x13

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 742
    :pswitch_5
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/16 v0, -0x15

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 740
    :pswitch_6
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/16 v0, -0x14

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 738
    :pswitch_7
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/16 v0, -0xe

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 736
    :pswitch_8
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/16 v0, -0xd

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 734
    :pswitch_9
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/16 v0, -0xc

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 731
    :pswitch_a
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/16 v0, -0xb

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 729
    :pswitch_b
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/16 v0, -0xa

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 727
    :pswitch_c
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/16 v0, -0x9

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 725
    :pswitch_d
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/4 v0, -0x8

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 723
    :pswitch_e
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/4 v0, -0x7

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 721
    :pswitch_f
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/4 v0, -0x6

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 719
    :pswitch_10
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/4 v0, -0x5

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 717
    :pswitch_11
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/4 v0, -0x4

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 715
    :pswitch_12
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/4 v0, -0x3

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    .line 713
    :pswitch_13
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    const/4 v0, -0x2

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x7ea7d5cc -> :sswitch_18
        -0x7a1c9a57 -> :sswitch_17
        -0x75fe436c -> :sswitch_16
        -0x6cae191c -> :sswitch_15
        -0x5ff03a02 -> :sswitch_14
        -0x47190be8 -> :sswitch_13
        -0x42df2e9c -> :sswitch_12
        -0x3b870d6e -> :sswitch_11
        -0x3169a090 -> :sswitch_10
        -0x23d52b8a -> :sswitch_f
        -0x14f81b09 -> :sswitch_e
        -0x14c6c284 -> :sswitch_d
        -0x12a1a2b5 -> :sswitch_c
        -0x612bf64 -> :sswitch_b
        0x100ce69c -> :sswitch_a
        0x13981f2b -> :sswitch_9
        0x16df56e1 -> :sswitch_8
        0x17f470aa -> :sswitch_7
        0x250258f4 -> :sswitch_6
        0x452bd3a0 -> :sswitch_5
        0x4741d86e -> :sswitch_4
        0x49678be0 -> :sswitch_3
        0x4b879989 -> :sswitch_2
        0x5325aa0c -> :sswitch_1
        0x739a81d8 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
