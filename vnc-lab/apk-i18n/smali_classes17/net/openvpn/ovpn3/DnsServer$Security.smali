.class public final Lnet/openvpn/ovpn3/DnsServer$Security;
.super Ljava/lang/Object;
.source "DnsServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/openvpn/ovpn3/DnsServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Security"
.end annotation


# static fields
.field public static final No:Lnet/openvpn/ovpn3/DnsServer$Security;

.field public static final Optional:Lnet/openvpn/ovpn3/DnsServer$Security;

.field public static final Unset:Lnet/openvpn/ovpn3/DnsServer$Security;

.field public static final Yes:Lnet/openvpn/ovpn3/DnsServer$Security;

.field private static swigNext:I

.field private static swigValues:[Lnet/openvpn/ovpn3/DnsServer$Security;


# instance fields
.field private final swigName:Ljava/lang/String;

.field private final swigValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 130
    new-instance v0, Lnet/openvpn/ovpn3/DnsServer$Security;

    const-string v1, "Unset"

    invoke-direct {v0, v1}, Lnet/openvpn/ovpn3/DnsServer$Security;-><init>(Ljava/lang/String;)V

    sput-object v0, Lnet/openvpn/ovpn3/DnsServer$Security;->Unset:Lnet/openvpn/ovpn3/DnsServer$Security;

    .line 131
    new-instance v0, Lnet/openvpn/ovpn3/DnsServer$Security;

    const-string v1, "No"

    invoke-direct {v0, v1}, Lnet/openvpn/ovpn3/DnsServer$Security;-><init>(Ljava/lang/String;)V

    sput-object v0, Lnet/openvpn/ovpn3/DnsServer$Security;->No:Lnet/openvpn/ovpn3/DnsServer$Security;

    .line 132
    new-instance v0, Lnet/openvpn/ovpn3/DnsServer$Security;

    const-string v1, "Yes"

    invoke-direct {v0, v1}, Lnet/openvpn/ovpn3/DnsServer$Security;-><init>(Ljava/lang/String;)V

    sput-object v0, Lnet/openvpn/ovpn3/DnsServer$Security;->Yes:Lnet/openvpn/ovpn3/DnsServer$Security;

    .line 133
    new-instance v0, Lnet/openvpn/ovpn3/DnsServer$Security;

    const-string v1, "Optional"

    invoke-direct {v0, v1}, Lnet/openvpn/ovpn3/DnsServer$Security;-><init>(Ljava/lang/String;)V

    sput-object v0, Lnet/openvpn/ovpn3/DnsServer$Security;->Optional:Lnet/openvpn/ovpn3/DnsServer$Security;

    .line 169
    sget-object v0, Lnet/openvpn/ovpn3/DnsServer$Security;->Unset:Lnet/openvpn/ovpn3/DnsServer$Security;

    sget-object v1, Lnet/openvpn/ovpn3/DnsServer$Security;->No:Lnet/openvpn/ovpn3/DnsServer$Security;

    sget-object v2, Lnet/openvpn/ovpn3/DnsServer$Security;->Yes:Lnet/openvpn/ovpn3/DnsServer$Security;

    sget-object v3, Lnet/openvpn/ovpn3/DnsServer$Security;->Optional:Lnet/openvpn/ovpn3/DnsServer$Security;

    filled-new-array {v0, v1, v2, v3}, [Lnet/openvpn/ovpn3/DnsServer$Security;

    move-result-object v0

    sput-object v0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValues:[Lnet/openvpn/ovpn3/DnsServer$Security;

    .line 170
    const/4 v0, 0x0

    sput v0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    iput-object p1, p0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigName:Ljava/lang/String;

    .line 154
    sget p1, Lnet/openvpn/ovpn3/DnsServer$Security;->swigNext:I

    add-int/lit8 v0, p1, 0x1

    sput v0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigNext:I

    iput p1, p0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValue:I

    .line 155
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 158
    iput-object p1, p0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigName:Ljava/lang/String;

    .line 159
    iput p2, p0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValue:I

    .line 160
    add-int/lit8 p2, p2, 0x1

    sput p2, Lnet/openvpn/ovpn3/DnsServer$Security;->swigNext:I

    .line 161
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lnet/openvpn/ovpn3/DnsServer$Security;)V
    .locals 0

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 164
    iput-object p1, p0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigName:Ljava/lang/String;

    .line 165
    iget p1, p2, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValue:I

    iput p1, p0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValue:I

    .line 166
    iget p1, p0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValue:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lnet/openvpn/ovpn3/DnsServer$Security;->swigNext:I

    .line 167
    return-void
.end method

.method public static swigToEnum(I)Lnet/openvpn/ovpn3/DnsServer$Security;
    .locals 3

    .line 144
    sget-object v0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValues:[Lnet/openvpn/ovpn3/DnsServer$Security;

    array-length v0, v0

    if-ge p0, v0, :cond_0

    if-ltz p0, :cond_0

    sget-object v0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValues:[Lnet/openvpn/ovpn3/DnsServer$Security;

    aget-object v0, v0, p0

    iget v0, v0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValue:I

    if-ne v0, p0, :cond_0

    .line 145
    sget-object v0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValues:[Lnet/openvpn/ovpn3/DnsServer$Security;

    aget-object p0, v0, p0

    return-object p0

    .line 146
    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValues:[Lnet/openvpn/ovpn3/DnsServer$Security;

    array-length v1, v1

    if-ge v0, v1, :cond_2

    .line 147
    sget-object v1, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValues:[Lnet/openvpn/ovpn3/DnsServer$Security;

    aget-object v1, v1, v0

    iget v1, v1, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValue:I

    if-ne v1, p0, :cond_1

    .line 148
    sget-object p0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValues:[Lnet/openvpn/ovpn3/DnsServer$Security;

    aget-object p0, p0, v0

    return-object p0

    .line 146
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 149
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No enum "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-class v2, Lnet/openvpn/ovpn3/DnsServer$Security;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " with value "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final swigValue()I
    .locals 1

    .line 136
    iget v0, p0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigValue:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 140
    iget-object v0, p0, Lnet/openvpn/ovpn3/DnsServer$Security;->swigName:Ljava/lang/String;

    return-object v0
.end method
