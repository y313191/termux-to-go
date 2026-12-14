.class public final Lnet/openvpn/ovpn3/DnsServer$Transport;
.super Ljava/lang/Object;
.source "DnsServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/openvpn/ovpn3/DnsServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Transport"
.end annotation


# static fields
.field public static final HTTPS:Lnet/openvpn/ovpn3/DnsServer$Transport;

.field public static final Plain:Lnet/openvpn/ovpn3/DnsServer$Transport;

.field public static final TLS:Lnet/openvpn/ovpn3/DnsServer$Transport;

.field public static final Unset:Lnet/openvpn/ovpn3/DnsServer$Transport;

.field private static swigNext:I

.field private static swigValues:[Lnet/openvpn/ovpn3/DnsServer$Transport;


# instance fields
.field private final swigName:Ljava/lang/String;

.field private final swigValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 176
    new-instance v0, Lnet/openvpn/ovpn3/DnsServer$Transport;

    const-string v1, "Unset"

    invoke-direct {v0, v1}, Lnet/openvpn/ovpn3/DnsServer$Transport;-><init>(Ljava/lang/String;)V

    sput-object v0, Lnet/openvpn/ovpn3/DnsServer$Transport;->Unset:Lnet/openvpn/ovpn3/DnsServer$Transport;

    .line 177
    new-instance v0, Lnet/openvpn/ovpn3/DnsServer$Transport;

    const-string v1, "Plain"

    invoke-direct {v0, v1}, Lnet/openvpn/ovpn3/DnsServer$Transport;-><init>(Ljava/lang/String;)V

    sput-object v0, Lnet/openvpn/ovpn3/DnsServer$Transport;->Plain:Lnet/openvpn/ovpn3/DnsServer$Transport;

    .line 178
    new-instance v0, Lnet/openvpn/ovpn3/DnsServer$Transport;

    const-string v1, "HTTPS"

    invoke-direct {v0, v1}, Lnet/openvpn/ovpn3/DnsServer$Transport;-><init>(Ljava/lang/String;)V

    sput-object v0, Lnet/openvpn/ovpn3/DnsServer$Transport;->HTTPS:Lnet/openvpn/ovpn3/DnsServer$Transport;

    .line 179
    new-instance v0, Lnet/openvpn/ovpn3/DnsServer$Transport;

    const-string v1, "TLS"

    invoke-direct {v0, v1}, Lnet/openvpn/ovpn3/DnsServer$Transport;-><init>(Ljava/lang/String;)V

    sput-object v0, Lnet/openvpn/ovpn3/DnsServer$Transport;->TLS:Lnet/openvpn/ovpn3/DnsServer$Transport;

    .line 215
    sget-object v0, Lnet/openvpn/ovpn3/DnsServer$Transport;->Unset:Lnet/openvpn/ovpn3/DnsServer$Transport;

    sget-object v1, Lnet/openvpn/ovpn3/DnsServer$Transport;->Plain:Lnet/openvpn/ovpn3/DnsServer$Transport;

    sget-object v2, Lnet/openvpn/ovpn3/DnsServer$Transport;->HTTPS:Lnet/openvpn/ovpn3/DnsServer$Transport;

    sget-object v3, Lnet/openvpn/ovpn3/DnsServer$Transport;->TLS:Lnet/openvpn/ovpn3/DnsServer$Transport;

    filled-new-array {v0, v1, v2, v3}, [Lnet/openvpn/ovpn3/DnsServer$Transport;

    move-result-object v0

    sput-object v0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValues:[Lnet/openvpn/ovpn3/DnsServer$Transport;

    .line 216
    const/4 v0, 0x0

    sput v0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 199
    iput-object p1, p0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigName:Ljava/lang/String;

    .line 200
    sget p1, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigNext:I

    add-int/lit8 v0, p1, 0x1

    sput v0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigNext:I

    iput p1, p0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValue:I

    .line 201
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 203
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 204
    iput-object p1, p0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigName:Ljava/lang/String;

    .line 205
    iput p2, p0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValue:I

    .line 206
    add-int/lit8 p2, p2, 0x1

    sput p2, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigNext:I

    .line 207
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lnet/openvpn/ovpn3/DnsServer$Transport;)V
    .locals 0

    .line 209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 210
    iput-object p1, p0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigName:Ljava/lang/String;

    .line 211
    iget p1, p2, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValue:I

    iput p1, p0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValue:I

    .line 212
    iget p1, p0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValue:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigNext:I

    .line 213
    return-void
.end method

.method public static swigToEnum(I)Lnet/openvpn/ovpn3/DnsServer$Transport;
    .locals 3

    .line 190
    sget-object v0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValues:[Lnet/openvpn/ovpn3/DnsServer$Transport;

    array-length v0, v0

    if-ge p0, v0, :cond_0

    if-ltz p0, :cond_0

    sget-object v0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValues:[Lnet/openvpn/ovpn3/DnsServer$Transport;

    aget-object v0, v0, p0

    iget v0, v0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValue:I

    if-ne v0, p0, :cond_0

    .line 191
    sget-object v0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValues:[Lnet/openvpn/ovpn3/DnsServer$Transport;

    aget-object p0, v0, p0

    return-object p0

    .line 192
    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValues:[Lnet/openvpn/ovpn3/DnsServer$Transport;

    array-length v1, v1

    if-ge v0, v1, :cond_2

    .line 193
    sget-object v1, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValues:[Lnet/openvpn/ovpn3/DnsServer$Transport;

    aget-object v1, v1, v0

    iget v1, v1, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValue:I

    if-ne v1, p0, :cond_1

    .line 194
    sget-object p0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValues:[Lnet/openvpn/ovpn3/DnsServer$Transport;

    aget-object p0, p0, v0

    return-object p0

    .line 192
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 195
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No enum "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-class v2, Lnet/openvpn/ovpn3/DnsServer$Transport;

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

    .line 182
    iget v0, p0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigValue:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 186
    iget-object v0, p0, Lnet/openvpn/ovpn3/DnsServer$Transport;->swigName:Ljava/lang/String;

    return-object v0
.end method
