.class public final Lorg/mozilla/gecko/util/GeckoBundle;
.super Ljava/lang/Object;
.source "GeckoBundle.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEBUG:Z = false

.field private static final EMPTY_BOOLEAN_ARRAY:[Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation
.end field

.field private static final EMPTY_BUNDLE_ARRAY:[Lorg/mozilla/gecko/util/GeckoBundle;

.field private static final EMPTY_BYTE_ARRAY:[B

.field private static final EMPTY_DOUBLE_ARRAY:[D

.field private static final EMPTY_INT_ARRAY:[I

.field private static final EMPTY_LONG_ARRAY:[J

.field private static final EMPTY_STRING_ARRAY:[Ljava/lang/String;

.field private static final LOGTAG:Ljava/lang/String; = "GeckoBundle"


# instance fields
.field private mMap:Landroidx/collection/SimpleArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/SimpleArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 32
    const/4 v0, 0x0

    new-array v1, v0, [Z

    sput-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_BOOLEAN_ARRAY:[Z

    .line 34
    new-array v1, v0, [B

    sput-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_BYTE_ARRAY:[B

    .line 35
    new-array v1, v0, [I

    sput-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_INT_ARRAY:[I

    .line 36
    new-array v1, v0, [J

    sput-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_LONG_ARRAY:[J

    .line 37
    new-array v1, v0, [D

    sput-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_DOUBLE_ARRAY:[D

    .line 38
    new-array v1, v0, [Ljava/lang/String;

    sput-object v1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    .line 39
    new-array v0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    sput-object v0, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_BUNDLE_ARRAY:[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1164
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle$1;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle$1;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/util/GeckoBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    invoke-direct {v0}, Landroidx/collection/SimpleArrayMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    .line 46
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    invoke-direct {v0, p1}, Landroidx/collection/SimpleArrayMap;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    .line 55
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    iget-object p1, p1, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-direct {v0, p1}, Landroidx/collection/SimpleArrayMap;-><init>(Landroidx/collection/SimpleArrayMap;)V

    iput-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    .line 64
    return-void
.end method

.method private constructor <init>([Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    array-length v0, p1

    .line 69
    new-instance v1, Landroidx/collection/SimpleArrayMap;

    invoke-direct {v1, v0}, Landroidx/collection/SimpleArrayMap;-><init>(I)V

    iput-object v1, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    .line 70
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 71
    iget-object v2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    aget-object v3, p1, v1

    aget-object v4, p2, v1

    invoke-virtual {v2, v3, v4}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 73
    :cond_0
    return-void
.end method

.method public static fromBundle(Landroid/os/Bundle;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 9

    .line 1013
    if-nez p0, :cond_0

    .line 1014
    const/4 p0, 0x0

    return-object p0

    .line 1017
    :cond_0
    invoke-virtual {p0}, Landroid/os/Bundle;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 1018
    invoke-virtual {p0}, Landroid/os/Bundle;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/Object;

    .line 1019
    nop

    .line 1021
    invoke-virtual {p0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1023
    invoke-virtual {p0, v5}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 1024
    aput-object v5, v0, v4

    .line 1026
    instance-of v5, v6, Landroid/os/Bundle;

    if-nez v5, :cond_c

    if-nez v6, :cond_1

    goto/16 :goto_6

    .line 1028
    :cond_1
    instance-of v5, v6, [Landroid/os/Parcelable;

    if-eqz v5, :cond_3

    .line 1029
    check-cast v6, [Landroid/os/Parcelable;

    .line 1030
    array-length v5, v6

    new-array v5, v5, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1031
    move v7, v3

    :goto_1
    array-length v8, v6

    if-ge v7, v8, :cond_2

    .line 1032
    aget-object v8, v6, v7

    check-cast v8, Landroid/os/Bundle;

    invoke-static {v8}, Lorg/mozilla/gecko/util/GeckoBundle;->fromBundle(Landroid/os/Bundle;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v8

    aput-object v8, v5, v7

    .line 1031
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 1034
    :cond_2
    aput-object v5, v1, v4

    .line 1035
    goto/16 :goto_7

    :cond_3
    instance-of v5, v6, Ljava/lang/Boolean;

    if-nez v5, :cond_b

    instance-of v5, v6, Ljava/lang/Integer;

    if-nez v5, :cond_b

    instance-of v5, v6, Ljava/lang/Double;

    if-nez v5, :cond_b

    instance-of v5, v6, Ljava/lang/String;

    if-nez v5, :cond_b

    instance-of v5, v6, [Z

    if-nez v5, :cond_b

    instance-of v5, v6, [I

    if-nez v5, :cond_b

    instance-of v5, v6, [D

    if-nez v5, :cond_b

    instance-of v5, v6, [Ljava/lang/String;

    if-eqz v5, :cond_4

    goto :goto_5

    .line 1044
    :cond_4
    instance-of v5, v6, Ljava/lang/Byte;

    if-nez v5, :cond_a

    instance-of v5, v6, Ljava/lang/Short;

    if-eqz v5, :cond_5

    goto :goto_4

    .line 1046
    :cond_5
    instance-of v5, v6, Ljava/lang/Float;

    if-nez v5, :cond_9

    instance-of v5, v6, Ljava/lang/Long;

    if-eqz v5, :cond_6

    goto :goto_3

    .line 1048
    :cond_6
    instance-of v5, v6, Ljava/lang/CharSequence;

    if-nez v5, :cond_8

    instance-of v5, v6, Ljava/lang/Character;

    if-eqz v5, :cond_7

    goto :goto_2

    .line 1051
    :cond_7
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    .line 1049
    :cond_8
    :goto_2
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v4

    goto :goto_7

    .line 1047
    :cond_9
    :goto_3
    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v1, v4

    goto :goto_7

    .line 1045
    :cond_a
    :goto_4
    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v4

    goto :goto_7

    .line 1043
    :cond_b
    :goto_5
    aput-object v6, v1, v4

    goto :goto_7

    .line 1027
    :cond_c
    :goto_6
    check-cast v6, Landroid/os/Bundle;

    invoke-static {v6}, Lorg/mozilla/gecko/util/GeckoBundle;->fromBundle(Landroid/os/Bundle;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v5

    aput-object v5, v1, v4

    .line 1054
    :goto_7
    add-int/lit8 v4, v4, 0x1

    .line 1055
    goto/16 :goto_0

    .line 1056
    :cond_d
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>([Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0
.end method

.method public static fromJSONObject(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 1112
    if-eqz p0, :cond_2

    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-ne p0, v0, :cond_0

    goto :goto_1

    .line 1116
    :cond_0
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 1117
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v1

    new-array v1, v1, [Ljava/lang/Object;

    .line 1119
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 1120
    const/4 v3, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1121
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1122
    aput-object v4, v0, v3

    .line 1123
    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/gecko/util/GeckoBundle;->fromJSONValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    aput-object v4, v1, v3

    .line 1120
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1125
    :cond_1
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>([Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0

    .line 1113
    :cond_2
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static fromJSONValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 1060
    const/4 v0, 0x0

    if-eqz p0, :cond_11

    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-ne p0, v1, :cond_0

    goto/16 :goto_6

    .line 1062
    :cond_0
    instance-of v1, p0, Lorg/json/JSONObject;

    if-eqz v1, :cond_1

    .line 1063
    check-cast p0, Lorg/json/JSONObject;

    invoke-static {p0}, Lorg/mozilla/gecko/util/GeckoBundle;->fromJSONObject(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    return-object p0

    .line 1065
    :cond_1
    instance-of v1, p0, Lorg/json/JSONArray;

    if-eqz v1, :cond_a

    .line 1066
    check-cast p0, Lorg/json/JSONArray;

    .line 1067
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    .line 1068
    if-nez v1, :cond_2

    .line 1069
    sget-object p0, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_BOOLEAN_ARRAY:[Z

    return-object p0

    .line 1071
    :cond_2
    nop

    .line 1072
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_8

    .line 1073
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/gecko/util/GeckoBundle;->fromJSONValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 1074
    if-nez v3, :cond_3

    .line 1075
    goto :goto_2

    .line 1077
    :cond_3
    if-nez v0, :cond_7

    .line 1078
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 1079
    const-class v4, Ljava/lang/Boolean;

    if-ne v0, v4, :cond_4

    .line 1080
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    goto :goto_1

    .line 1081
    :cond_4
    const-class v4, Ljava/lang/Integer;

    if-ne v0, v4, :cond_5

    .line 1082
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    goto :goto_1

    .line 1083
    :cond_5
    const-class v4, Ljava/lang/Double;

    if-ne v0, v4, :cond_6

    .line 1084
    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    .line 1086
    :cond_6
    :goto_1
    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v0

    .line 1088
    :cond_7
    invoke-static {v0, v2, v3}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 1072
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1090
    :cond_8
    if-nez v0, :cond_9

    .line 1092
    new-array p0, v1, [Ljava/lang/String;

    return-object p0

    .line 1094
    :cond_9
    return-object v0

    .line 1096
    :cond_a
    instance-of v0, p0, Ljava/lang/Boolean;

    if-nez v0, :cond_10

    instance-of v0, p0, Ljava/lang/Integer;

    if-nez v0, :cond_10

    instance-of v0, p0, Ljava/lang/Double;

    if-nez v0, :cond_10

    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_b

    goto :goto_5

    .line 1102
    :cond_b
    instance-of v0, p0, Ljava/lang/Byte;

    if-nez v0, :cond_f

    instance-of v0, p0, Ljava/lang/Short;

    if-eqz v0, :cond_c

    goto :goto_4

    .line 1105
    :cond_c
    instance-of v0, p0, Ljava/lang/Float;

    if-nez v0, :cond_e

    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_d

    goto :goto_3

    .line 1108
    :cond_d
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1106
    :cond_e
    :goto_3
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    .line 1103
    :cond_f
    :goto_4
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 1100
    :cond_10
    :goto_5
    return-object p0

    .line 1061
    :cond_11
    :goto_6
    return-object v0
.end method

.method private static getDoubleArray([I)[D
    .locals 5

    .line 184
    array-length v0, p0

    .line 185
    new-array v1, v0, [D

    .line 186
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 187
    aget v3, p0, v2

    int-to-double v3, v3

    aput-wide v3, v1, v2

    .line 186
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 189
    :cond_0
    return-object v1
.end method

.method private static getIntArray([D)[I
    .locals 5

    .line 281
    array-length v0, p0

    .line 282
    new-array v1, v0, [I

    .line 283
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 284
    aget-wide v3, p0, v2

    double-to-int v3, v3

    aput v3, v1, v2

    .line 283
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 286
    :cond_0
    return-object v1
.end method

.method private static getLongArray(Ljava/lang/Object;)[J
    .locals 5

    .line 340
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    .line 341
    new-array v1, v0, [J

    .line 342
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 343
    invoke-static {p0, v2}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    aput-wide v3, v1, v2

    .line 342
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 345
    :cond_0
    return-object v1
.end method

.method private static getNullArrayLength(Ljava/lang/Object;)I
    .locals 3

    .line 391
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    .line 392
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 393
    invoke-static {p0, v1}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    .line 392
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 394
    :cond_0
    new-instance p0, Ljava/lang/ClassCastException;

    const-string v0, "Cannot cast array type"

    invoke-direct {p0, v0}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 397
    :cond_1
    return v0
.end method

.method private static normalizeValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 855
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 857
    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    .line 859
    :cond_0
    instance-of v0, p0, [I

    if-eqz v0, :cond_2

    .line 861
    check-cast p0, [I

    .line 862
    array-length v0, p0

    if-nez v0, :cond_1

    sget-object p0, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lorg/mozilla/gecko/util/GeckoBundle;->getDoubleArray([I)[D

    move-result-object p0

    :goto_0
    return-object p0

    .line 864
    :cond_2
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 866
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    .line 867
    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_4

    .line 868
    invoke-static {p0, v1}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 869
    return-object p0

    .line 867
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 872
    :cond_4
    if-nez v0, :cond_5

    sget-object p0, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    goto :goto_2

    :cond_5
    new-array p0, v0, [Ljava/lang/String;

    :goto_2
    return-object p0

    .line 874
    :cond_6
    return-object p0
.end method

.method private put(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 543
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method private values()[Ljava/lang/Object;
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 521
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v0

    .line 522
    new-array v1, v0, [Ljava/lang/Object;

    .line 523
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 524
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v3, v2}, Landroidx/collection/SimpleArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v1, v2

    .line 523
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 526
    :cond_0
    return-object v1
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 77
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->clear()V

    .line 78
    return-void
.end method

.method public containsKey(Ljava/lang/String;)Z
    .locals 1

    .line 87
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public describeContents()I
    .locals 1

    .line 1130
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 9

    .line 879
    instance-of v0, p1, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 880
    return v1

    .line 884
    :cond_0
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object p1, p1, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    .line 885
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v2, 0x1

    if-ne v0, p1, :cond_1

    .line 886
    return v2

    .line 888
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v0

    invoke-virtual {p1}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v3

    if-eq v0, v3, :cond_2

    .line 889
    return v1

    .line 892
    :cond_2
    move v0, v1

    :goto_0
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v3}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v3

    if-ge v0, v3, :cond_d

    .line 893
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v3, v0}, Landroidx/collection/SimpleArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 894
    invoke-virtual {p1, v3}, Landroidx/collection/SimpleArrayMap;->indexOfKey(Ljava/lang/Object;)I

    move-result v3

    .line 895
    if-gez v3, :cond_3

    .line 896
    return v1

    .line 898
    :cond_3
    iget-object v4, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v4, v0}, Landroidx/collection/SimpleArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/gecko/util/GeckoBundle;->normalizeValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 899
    invoke-virtual {p1, v3}, Landroidx/collection/SimpleArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/gecko/util/GeckoBundle;->normalizeValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 900
    if-ne v4, v3, :cond_4

    .line 901
    goto :goto_2

    .line 902
    :cond_4
    if-eqz v4, :cond_c

    if-nez v3, :cond_5

    goto :goto_3

    .line 906
    :cond_5
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    .line 907
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    .line 908
    if-eq v5, v6, :cond_6

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    .line 909
    return v1

    .line 910
    :cond_6
    invoke-virtual {v5}, Ljava/lang/Class;->isArray()Z

    move-result v5

    if-nez v5, :cond_7

    .line 911
    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    .line 912
    return v1

    .line 918
    :cond_7
    invoke-static {v4}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v5

    .line 919
    invoke-static {v3}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v6

    .line 920
    if-eq v5, v6, :cond_8

    .line 921
    return v1

    .line 923
    :cond_8
    move v6, v1

    :goto_1
    if-ge v6, v5, :cond_b

    .line 924
    invoke-static {v4, v6}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v7

    .line 925
    invoke-static {v3, v6}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v8

    .line 926
    if-eq v7, v8, :cond_a

    if-eqz v7, :cond_9

    if-eqz v8, :cond_9

    .line 927
    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_a

    .line 928
    :cond_9
    return v1

    .line 923
    :cond_a
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 892
    :cond_b
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 903
    :cond_c
    :goto_3
    return v1

    .line 932
    :cond_d
    return v2
.end method

.method public get(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 97
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getBoolean(Ljava/lang/String;)Z
    .locals 1

    .line 120
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public getBoolean(Ljava/lang/String;Z)Z
    .locals 1

    .line 109
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 110
    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    :goto_0
    return p2
.end method

.method public getBooleanArray(Ljava/lang/String;)[Z
    .locals 1

    .line 154
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 155
    if-nez p1, :cond_0

    .line 156
    const/4 p1, 0x0

    goto :goto_0

    .line 157
    :cond_0
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_1

    sget-object p1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_BOOLEAN_ARRAY:[Z

    goto :goto_0

    :cond_1
    check-cast p1, [Z

    .line 155
    :goto_0
    return-object p1
.end method

.method public getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    .line 143
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getBooleanObject(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 1

    .line 132
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 133
    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    move-object p2, p1

    check-cast p2, Ljava/lang/Boolean;

    :goto_0
    return-object p2
.end method

.method public getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 1

    .line 474
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p1
.end method

.method public getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 1

    .line 485
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 486
    if-nez p1, :cond_0

    .line 487
    const/4 p1, 0x0

    goto :goto_0

    .line 488
    :cond_0
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_1

    .line 489
    sget-object p1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_BUNDLE_ARRAY:[Lorg/mozilla/gecko/util/GeckoBundle;

    goto :goto_0

    .line 490
    :cond_1
    instance-of v0, p1, [Lorg/mozilla/gecko/util/GeckoBundle;

    if-nez v0, :cond_2

    .line 491
    invoke-static {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getNullArrayLength(Ljava/lang/Object;)I

    move-result p1

    new-array p1, p1, [Lorg/mozilla/gecko/util/GeckoBundle;

    goto :goto_0

    .line 492
    :cond_2
    check-cast p1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 486
    :goto_0
    return-object p1
.end method

.method public getByteArray(Ljava/lang/String;)[B
    .locals 1

    .line 311
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 312
    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_1

    sget-object p1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_BYTE_ARRAY:[B

    goto :goto_0

    :cond_1
    check-cast p1, [B

    :goto_0
    return-object p1
.end method

.method public getDouble(Ljava/lang/String;)D
    .locals 2

    .line 180
    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v0

    return-wide v0
.end method

.method public getDouble(Ljava/lang/String;D)D
    .locals 1

    .line 169
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 170
    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p2

    :goto_0
    return-wide p2
.end method

.method public getDoubleArray(Ljava/lang/String;)[D
    .locals 1

    .line 200
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 201
    if-nez p1, :cond_0

    .line 202
    const/4 p1, 0x0

    goto :goto_0

    .line 203
    :cond_0
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_1

    .line 204
    sget-object p1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_DOUBLE_ARRAY:[D

    goto :goto_0

    .line 205
    :cond_1
    instance-of v0, p1, [I

    if-eqz v0, :cond_2

    check-cast p1, [I

    invoke-static {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getDoubleArray([I)[D

    move-result-object p1

    goto :goto_0

    :cond_2
    check-cast p1, [D

    .line 201
    :goto_0
    return-object p1
.end method

.method public getDoubleObject(Ljava/lang/String;)Ljava/lang/Double;
    .locals 1

    .line 215
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getDoubleObject(Ljava/lang/String;Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public getDoubleObject(Ljava/lang/String;Ljava/lang/Double;)Ljava/lang/Double;
    .locals 1

    .line 227
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 228
    if-nez p1, :cond_0

    .line 229
    return-object p2

    .line 231
    :cond_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public getInt(Ljava/lang/String;)I
    .locals 1

    .line 254
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public getInt(Ljava/lang/String;I)I
    .locals 1

    .line 243
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 244
    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p2

    :goto_0
    return p2
.end method

.method public getIntArray(Ljava/lang/String;)[I
    .locals 1

    .line 296
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 297
    if-nez p1, :cond_0

    .line 298
    const/4 p1, 0x0

    goto :goto_0

    .line 299
    :cond_0
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_1

    .line 300
    sget-object p1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_INT_ARRAY:[I

    goto :goto_0

    .line 301
    :cond_1
    instance-of v0, p1, [D

    if-eqz v0, :cond_2

    check-cast p1, [D

    invoke-static {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getIntArray([D)[I

    move-result-object p1

    goto :goto_0

    :cond_2
    check-cast p1, [I

    .line 297
    :goto_0
    return-object p1
.end method

.method public getInteger(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 1

    .line 277
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInteger(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getInteger(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;
    .locals 1

    .line 266
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 267
    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    move-object p2, p1

    check-cast p2, Ljava/lang/Integer;

    :goto_0
    return-object p2
.end method

.method public getLong(Ljava/lang/String;)J
    .locals 2

    .line 336
    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getLong(Ljava/lang/String;J)J
    .locals 1

    .line 324
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 325
    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p2

    :goto_0
    return-wide p2
.end method

.method public getLongArray(Ljava/lang/String;)[J
    .locals 1

    .line 356
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 357
    if-nez p1, :cond_0

    .line 358
    const/4 p1, 0x0

    goto :goto_0

    .line 359
    :cond_0
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_1

    sget-object p1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_LONG_ARRAY:[J

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getLongArray(Ljava/lang/Object;)[J

    move-result-object p1

    .line 357
    :goto_0
    return-object p1
.end method

.method public getPoint(Ljava/lang/String;)Landroid/graphics/Point;
    .locals 3

    .line 444
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 445
    if-nez p1, :cond_0

    .line 446
    const/4 p1, 0x0

    return-object p1

    .line 449
    :cond_0
    new-instance v0, Landroid/graphics/Point;

    const-string v1, "x"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "y"

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method public getPointF(Ljava/lang/String;)Landroid/graphics/PointF;
    .locals 4

    .line 459
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 460
    if-nez p1, :cond_0

    .line 461
    const/4 p1, 0x0

    return-object p1

    .line 464
    :cond_0
    new-instance v0, Landroid/graphics/PointF;

    const-string v1, "x"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v1, v1

    const-string v2, "y"

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float p1, v2

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method public getRectF(Ljava/lang/String;)Landroid/graphics/RectF;
    .locals 6

    .line 425
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 426
    if-nez p1, :cond_0

    .line 427
    const/4 p1, 0x0

    return-object p1

    .line 430
    :cond_0
    new-instance v0, Landroid/graphics/RectF;

    .line 431
    const-string v1, "left"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v1, v1

    .line 432
    const-string v2, "top"

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float v2, v2

    .line 433
    const-string v3, "right"

    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v3

    double-to-float v3, v3

    .line 434
    const-string v4, "bottom"

    invoke-virtual {p1, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v4

    double-to-float p1, v4

    invoke-direct {v0, v1, v2, v3, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 430
    return-object v0
.end method

.method public getString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 385
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 374
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 375
    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    move-object p2, p1

    check-cast p2, Ljava/lang/String;

    :goto_0
    return-object p2
.end method

.method public getStringArray(Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    .line 408
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 409
    if-nez p1, :cond_0

    .line 410
    const/4 p1, 0x0

    goto :goto_0

    .line 411
    :cond_0
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_1

    .line 412
    sget-object p1, Lorg/mozilla/gecko/util/GeckoBundle;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    goto :goto_0

    .line 413
    :cond_1
    instance-of v0, p1, [Ljava/lang/String;

    if-nez v0, :cond_2

    .line 414
    invoke-static {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getNullArrayLength(Ljava/lang/Object;)I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    goto :goto_0

    .line 415
    :cond_2
    check-cast p1, [Ljava/lang/String;

    .line 409
    :goto_0
    return-object p1
.end method

.method public hashCode()I
    .locals 1

    .line 937
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->hashCode()I

    move-result v0

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 501
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public keys()[Ljava/lang/String;
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 511
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v0

    .line 512
    new-array v1, v0, [Ljava/lang/String;

    .line 513
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 514
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v3, v2}, Landroidx/collection/SimpleArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v1, v2

    .line 513
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 516
    :cond_0
    return-object v1
.end method

.method public putBoolean(Ljava/lang/String;Z)V
    .locals 1

    .line 553
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 554
    return-void
.end method

.method public putBooleanArray(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 591
    if-nez p2, :cond_0

    .line 592
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 593
    return-void

    .line 595
    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [Z

    .line 596
    nop

    .line 597
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    .line 598
    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    aput-boolean v2, v0, v1

    .line 599
    move v1, v3

    goto :goto_0

    .line 600
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 601
    return-void
.end method

.method public putBooleanArray(Ljava/lang/String;[Ljava/lang/Boolean;)V
    .locals 3

    .line 573
    if-nez p2, :cond_0

    .line 574
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 575
    return-void

    .line 577
    :cond_0
    array-length v0, p2

    new-array v0, v0, [Z

    .line 578
    const/4 v1, 0x0

    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_1

    .line 579
    aget-object v2, p2, v1

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    aput-boolean v2, v0, v1

    .line 578
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 581
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 582
    return-void
.end method

.method public putBooleanArray(Ljava/lang/String;[Z)V
    .locals 1

    .line 563
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 564
    return-void
.end method

.method public putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 804
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 805
    return-void
.end method

.method public putBundleArray(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ">;)V"
        }
    .end annotation

    .line 824
    if-nez p2, :cond_0

    .line 825
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 826
    return-void

    .line 828
    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 829
    nop

    .line 830
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 831
    add-int/lit8 v3, v1, 0x1

    aput-object v2, v0, v1

    .line 832
    move v1, v3

    goto :goto_0

    .line 833
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 834
    return-void
.end method

.method public putBundleArray(Ljava/lang/String;[Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 814
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 815
    return-void
.end method

.method public putDouble(Ljava/lang/String;D)V
    .locals 1

    .line 610
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 611
    return-void
.end method

.method public putDoubleArray(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 640
    if-nez p2, :cond_0

    .line 641
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 642
    return-void

    .line 644
    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [D

    .line 645
    nop

    .line 646
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    .line 647
    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    aput-wide v4, v0, v1

    .line 648
    move v1, v3

    goto :goto_0

    .line 649
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 650
    return-void
.end method

.method public putDoubleArray(Ljava/lang/String;[D)V
    .locals 1

    .line 620
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 621
    return-void
.end method

.method public putDoubleArray(Ljava/lang/String;[Ljava/lang/Double;)V
    .locals 0

    .line 630
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putDoubleArray(Ljava/lang/String;Ljava/util/Collection;)V

    .line 631
    return-void
.end method

.method public putInt(Ljava/lang/String;I)V
    .locals 1

    .line 659
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 660
    return-void
.end method

.method public putIntArray(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 689
    if-nez p2, :cond_0

    .line 690
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 691
    return-void

    .line 693
    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 694
    nop

    .line 695
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 696
    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    .line 697
    move v1, v3

    goto :goto_0

    .line 698
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 699
    return-void
.end method

.method public putIntArray(Ljava/lang/String;[I)V
    .locals 1

    .line 669
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 670
    return-void
.end method

.method public putIntArray(Ljava/lang/String;[Ljava/lang/Integer;)V
    .locals 0

    .line 679
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putIntArray(Ljava/lang/String;Ljava/util/Collection;)V

    .line 680
    return-void
.end method

.method public putLong(Ljava/lang/String;J)V
    .locals 1

    .line 708
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    long-to-double p2, p2

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 709
    return-void
.end method

.method public putLongArray(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 746
    if-nez p2, :cond_0

    .line 747
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 748
    return-void

    .line 750
    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [D

    .line 751
    nop

    .line 752
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 753
    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    long-to-double v4, v4

    aput-wide v4, v0, v1

    .line 754
    move v1, v3

    goto :goto_0

    .line 755
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 756
    return-void
.end method

.method public putLongArray(Ljava/lang/String;[J)V
    .locals 4

    .line 718
    if-nez p2, :cond_0

    .line 719
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 720
    return-void

    .line 722
    :cond_0
    array-length v0, p2

    new-array v0, v0, [D

    .line 723
    const/4 v1, 0x0

    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_1

    .line 724
    aget-wide v2, p2, v1

    long-to-double v2, v2

    aput-wide v2, v0, v1

    .line 723
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 726
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 727
    return-void
.end method

.method public putLongArray(Ljava/lang/String;[Ljava/lang/Long;)V
    .locals 0

    .line 736
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putLongArray(Ljava/lang/String;Ljava/util/Collection;)V

    .line 737
    return-void
.end method

.method public putString(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 765
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 766
    return-void
.end method

.method public putStringArray(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 785
    if-nez p2, :cond_0

    .line 786
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 787
    return-void

    .line 789
    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 790
    nop

    .line 791
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 792
    add-int/lit8 v3, v1, 0x1

    aput-object v2, v0, v1

    .line 793
    move v1, v3

    goto :goto_0

    .line 794
    :cond_1
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 795
    return-void
.end method

.method public putStringArray(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    .line 775
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 776
    return-void
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 7

    .line 1146
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 1147
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1148
    iget-object v2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v2}, Landroidx/collection/SimpleArrayMap;->clear()V

    .line 1149
    iget-object v2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v2, v1}, Landroidx/collection/SimpleArrayMap;->ensureCapacity(I)V

    .line 1151
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 1152
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1153
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v4

    .line 1155
    instance-of v5, v4, [Landroid/os/Parcelable;

    if-eqz v5, :cond_0

    .line 1156
    check-cast v4, [Landroid/os/Parcelable;

    .line 1157
    array-length v5, v4

    const-class v6, [Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-static {v4, v5, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;ILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v4

    .line 1160
    :cond_0
    iget-object v5, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v5, v3, v4}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1151
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1162
    :cond_1
    return-void
.end method

.method public remove(Ljava/lang/String;)V
    .locals 1

    .line 842
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 843
    return-void
.end method

.method public size()I
    .locals 1

    .line 851
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v0

    return v0
.end method

.method public toBundle()Landroid/os/Bundle;
    .locals 8

    .line 971
    new-instance v0, Landroid/os/Bundle;

    iget-object v1, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v1}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(I)V

    .line 972
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v3}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v3

    if-ge v2, v3, :cond_10

    .line 973
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v3, v2}, Landroidx/collection/SimpleArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 974
    iget-object v4, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v4, v2}, Landroidx/collection/SimpleArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    .line 976
    if-nez v4, :cond_0

    .line 977
    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 978
    :cond_0
    instance-of v5, v4, Lorg/mozilla/gecko/util/GeckoBundle;

    if-eqz v5, :cond_1

    .line 979
    check-cast v4, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v4}, Lorg/mozilla/gecko/util/GeckoBundle;->toBundle()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    goto/16 :goto_5

    .line 980
    :cond_1
    instance-of v5, v4, [Lorg/mozilla/gecko/util/GeckoBundle;

    if-eqz v5, :cond_4

    .line 981
    check-cast v4, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 982
    array-length v5, v4

    new-array v5, v5, [Landroid/os/Parcelable;

    .line 983
    move v6, v1

    :goto_1
    array-length v7, v4

    if-ge v6, v7, :cond_3

    .line 984
    aget-object v7, v4, v6

    if-eqz v7, :cond_2

    .line 985
    aget-object v7, v4, v6

    invoke-virtual {v7}, Lorg/mozilla/gecko/util/GeckoBundle;->toBundle()Landroid/os/Bundle;

    move-result-object v7

    aput-object v7, v5, v6

    .line 983
    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 988
    :cond_3
    invoke-virtual {v0, v3, v5}, Landroid/os/Bundle;->putParcelableArray(Ljava/lang/String;[Landroid/os/Parcelable;)V

    .line 989
    goto/16 :goto_5

    :cond_4
    instance-of v5, v4, Ljava/lang/Boolean;

    if-eqz v5, :cond_5

    .line 990
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto/16 :goto_5

    .line 991
    :cond_5
    instance-of v5, v4, [Z

    if-eqz v5, :cond_6

    .line 992
    check-cast v4, [Z

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putBooleanArray(Ljava/lang/String;[Z)V

    goto/16 :goto_5

    .line 993
    :cond_6
    instance-of v5, v4, Ljava/lang/Byte;

    if-nez v5, :cond_f

    instance-of v5, v4, Ljava/lang/Short;

    if-nez v5, :cond_f

    instance-of v5, v4, Ljava/lang/Integer;

    if-eqz v5, :cond_7

    goto :goto_4

    .line 995
    :cond_7
    instance-of v5, v4, [I

    if-eqz v5, :cond_8

    .line 996
    check-cast v4, [I

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    goto :goto_5

    .line 997
    :cond_8
    instance-of v5, v4, Ljava/lang/Float;

    if-nez v5, :cond_e

    instance-of v5, v4, Ljava/lang/Double;

    if-nez v5, :cond_e

    instance-of v5, v4, Ljava/lang/Long;

    if-eqz v5, :cond_9

    goto :goto_3

    .line 999
    :cond_9
    instance-of v5, v4, [D

    if-eqz v5, :cond_a

    .line 1000
    check-cast v4, [D

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putDoubleArray(Ljava/lang/String;[D)V

    goto :goto_5

    .line 1001
    :cond_a
    instance-of v5, v4, Ljava/lang/CharSequence;

    if-nez v5, :cond_d

    instance-of v5, v4, Ljava/lang/Character;

    if-eqz v5, :cond_b

    goto :goto_2

    .line 1003
    :cond_b
    instance-of v5, v4, [Ljava/lang/String;

    if-eqz v5, :cond_c

    .line 1004
    check-cast v4, [Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_5

    .line 1006
    :cond_c
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    .line 1002
    :cond_d
    :goto_2
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 998
    :cond_e
    :goto_3
    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    goto :goto_5

    .line 994
    :cond_f
    :goto_4
    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 972
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 1009
    :cond_10
    return-object v0
.end method

.method public toJSONObject()Lorg/json/JSONObject;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 946
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 947
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v3}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 948
    iget-object v3, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v3, v2}, Landroidx/collection/SimpleArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    .line 951
    instance-of v4, v3, Lorg/mozilla/gecko/util/GeckoBundle;

    if-eqz v4, :cond_0

    .line 952
    check-cast v3, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v3}, Lorg/mozilla/gecko/util/GeckoBundle;->toJSONObject()Lorg/json/JSONObject;

    move-result-object v3

    goto :goto_3

    .line 953
    :cond_0
    instance-of v4, v3, [Lorg/mozilla/gecko/util/GeckoBundle;

    if-eqz v4, :cond_3

    .line 954
    check-cast v3, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 955
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 956
    array-length v5, v3

    move v6, v1

    :goto_1
    if-ge v6, v5, :cond_2

    aget-object v7, v3, v6

    .line 957
    if-nez v7, :cond_1

    sget-object v7, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_2

    :cond_1
    invoke-virtual {v7}, Lorg/mozilla/gecko/util/GeckoBundle;->toJSONObject()Lorg/json/JSONObject;

    move-result-object v7

    :goto_2
    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 956
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 959
    :cond_2
    nop

    .line 960
    move-object v3, v4

    goto :goto_3

    .line 961
    :cond_3
    invoke-static {v3}, Lorg/json/JSONObject;->wrap(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 962
    if-eqz v4, :cond_4

    move-object v3, v4

    goto :goto_3

    :cond_4
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 965
    :goto_3
    iget-object v4, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v4, v2}, Landroidx/collection/SimpleArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 947
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 967
    :cond_5
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 942
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 1135
    iget-object p2, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p2}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result p2

    .line 1136
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1138
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    .line 1139
    iget-object v1, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v1, v0}, Landroidx/collection/SimpleArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1140
    iget-object v1, p0, Lorg/mozilla/gecko/util/GeckoBundle;->mMap:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v1, v0}, Landroidx/collection/SimpleArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 1138
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1142
    :cond_0
    return-void
.end method
