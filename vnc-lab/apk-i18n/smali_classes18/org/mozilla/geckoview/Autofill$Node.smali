.class public final Lorg/mozilla/geckoview/Autofill$Node;
.super Ljava/lang/Object;
.source "Autofill.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autofill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Node"
.end annotation


# instance fields
.field private final mAttributes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mChildren:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/Autofill$Node;",
            ">;"
        }
    .end annotation
.end field

.field private final mDatalist:[Ljava/lang/String;

.field private final mDimens:Landroid/graphics/Rect;

.field private final mDomain:Ljava/lang/String;

.field private final mEnabled:Z

.field private final mFocusable:Z

.field private final mHint:I

.field private final mInputType:I

.field private final mParent:Lorg/mozilla/geckoview/Autofill$Node;

.field private final mRoot:Lorg/mozilla/geckoview/Autofill$Node;

.field private final mScreenRect:Landroid/graphics/Rect;

.field private final mSessionId:Ljava/lang/String;

.field private final mTag:Ljava/lang/String;

.field private final mUuid:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmSessionId(Lorg/mozilla/geckoview/Autofill$Node;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mSessionId:Ljava/lang/String;

    return-object p0
.end method

.method constructor <init>(Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 2

    .line 834
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 835
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 836
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    .line 837
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mUuid:Ljava/lang/String;

    .line 838
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDimens:Landroid/graphics/Rect;

    .line 839
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mScreenRect:Landroid/graphics/Rect;

    .line 840
    iput-object p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mSessionId:Ljava/lang/String;

    .line 841
    new-instance p1, Landroidx/collection/ArrayMap;

    invoke-direct {p1}, Landroidx/collection/ArrayMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    .line 842
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    .line 843
    iput-boolean p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mFocusable:Z

    .line 844
    const/4 p1, -0x1

    iput p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mHint:I

    .line 845
    iput p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mInputType:I

    .line 846
    const-string p1, ""

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    .line 847
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDomain:Ljava/lang/String;

    .line 848
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    .line 849
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDatalist:[Ljava/lang/String;

    .line 850
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 6

    .line 913
    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/Autofill$Node;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$Node;Landroid/graphics/Rect;Ljava/lang/String;)V

    .line 914
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$Node;Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 16

    .line 930
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 931
    const-string v0, "bounds"

    invoke-virtual {v7, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 933
    move-object/from16 v8, p5

    iput-object v8, v6, Lorg/mozilla/geckoview/Autofill$Node;->mSessionId:Ljava/lang/String;

    .line 934
    const-string v1, "uuid"

    invoke-virtual {v7, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lorg/mozilla/geckoview/Autofill$Node;->mUuid:Ljava/lang/String;

    .line 935
    const-string v1, "origin"

    const-string v9, ""

    invoke-virtual {v7, v1, v9}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lorg/mozilla/geckoview/Autofill$Node;->mDomain:Ljava/lang/String;

    .line 936
    new-instance v1, Landroid/graphics/Rect;

    .line 938
    const-string v2, "left"

    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 939
    const-string v3, "top"

    invoke-virtual {v0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 940
    const-string v4, "right"

    invoke-virtual {v0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 941
    const-string v5, "bottom"

    invoke-virtual {v0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 942
    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 945
    move-object/from16 v10, p4

    iput-object v10, v6, Lorg/mozilla/geckoview/Autofill$Node;->mDimens:Landroid/graphics/Rect;

    goto :goto_0

    .line 947
    :cond_0
    move-object/from16 v10, p4

    iput-object v1, v6, Lorg/mozilla/geckoview/Autofill$Node;->mDimens:Landroid/graphics/Rect;

    .line 949
    :goto_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, v6, Lorg/mozilla/geckoview/Autofill$Node;->mScreenRect:Landroid/graphics/Rect;

    .line 951
    move-object/from16 v0, p3

    iput-object v0, v6, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    .line 953
    if-eqz p2, :cond_1

    move-object/from16 v0, p2

    goto :goto_1

    :cond_1
    move-object v0, v6

    :goto_1
    iput-object v0, v6, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 955
    const-string v0, "children"

    invoke-virtual {v7, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v11

    .line 956
    new-instance v12, Ljava/util/HashMap;

    const/4 v13, 0x0

    if-eqz v11, :cond_2

    array-length v0, v11

    goto :goto_2

    :cond_2
    move v0, v13

    :goto_2
    invoke-direct {v12, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 958
    if-eqz v11, :cond_3

    .line 959
    array-length v14, v11

    move v15, v13

    :goto_3
    if-ge v15, v14, :cond_3

    aget-object v1, v11, v15

    .line 960
    new-instance v5, Lorg/mozilla/geckoview/Autofill$Node;

    iget-object v2, v6, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    move-object v0, v5

    move-object/from16 v3, p0

    move-object/from16 v4, p4

    move-object/from16 p2, v5

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/Autofill$Node;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$Node;Landroid/graphics/Rect;Ljava/lang/String;)V

    .line 961
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, p2

    invoke-interface {v12, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 959
    add-int/lit8 v15, v15, 0x1

    goto :goto_3

    .line 965
    :cond_3
    iput-object v12, v6, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    .line 967
    const-string v0, "tag"

    invoke-virtual {v7, v0, v9}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    .line 969
    const-string v0, "attributes"

    invoke-virtual {v7, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 970
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 972
    invoke-virtual {v0}, Lorg/mozilla/gecko/util/GeckoBundle;->keys()[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    move v4, v13

    :goto_4
    if-ge v4, v3, :cond_4

    aget-object v5, v2, v4

    .line 973
    invoke-virtual {v0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v5, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 972
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 976
    :cond_4
    iput-object v1, v6, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    .line 978
    iget-object v0, v6, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    .line 980
    const-string v1, "editable"

    invoke-virtual {v7, v1, v13}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v2, "disabled"

    invoke-virtual {v7, v2, v13}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 979
    invoke-direct {v6, v0, v1, v2}, Lorg/mozilla/geckoview/Autofill$Node;->enabledFromBundle(Ljava/lang/String;ZZ)Z

    move-result v0

    iput-boolean v0, v6, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    .line 981
    iget-boolean v0, v6, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    iput-boolean v0, v6, Lorg/mozilla/geckoview/Autofill$Node;->mFocusable:Z

    .line 983
    const-string v0, "type"

    const-string v1, "text"

    invoke-virtual {v7, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 984
    const-string v1, "autofillhint"

    invoke-virtual {v7, v1, v9}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 985
    invoke-direct {v6, v0, v1}, Lorg/mozilla/geckoview/Autofill$Node;->typeFromBundle(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    iput v2, v6, Lorg/mozilla/geckoview/Autofill$Node;->mInputType:I

    .line 986
    iget-boolean v2, v6, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    invoke-direct {v6, v0, v1, v2}, Lorg/mozilla/geckoview/Autofill$Node;->hintFromBundle(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v0

    iput v0, v6, Lorg/mozilla/geckoview/Autofill$Node;->mHint:I

    .line 988
    const-string v0, "datalist"

    invoke-virtual {v7, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 989
    if-eqz v0, :cond_5

    array-length v1, v0

    if-lez v1, :cond_5

    .line 990
    iput-object v0, v6, Lorg/mozilla/geckoview/Autofill$Node;->mDatalist:[Ljava/lang/String;

    goto :goto_5

    .line 992
    :cond_5
    const/4 v0, 0x0

    iput-object v0, v6, Lorg/mozilla/geckoview/Autofill$Node;->mDatalist:[Ljava/lang/String;

    .line 994
    :goto_5
    return-void
.end method

.method private enabledFromBundle(Ljava/lang/String;ZZ)Z
    .locals 3

    .line 998
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "input"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v2

    goto :goto_1

    :sswitch_1
    const-string v0, "textarea"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v1

    goto :goto_1

    :goto_0
    const/4 p1, -0x1

    :goto_1
    packed-switch p1, :pswitch_data_0

    .line 1010
    return v2

    .line 1008
    :pswitch_0
    xor-int/lit8 p1, p3, 0x1

    return p1

    .line 1001
    :pswitch_1
    if-nez p2, :cond_1

    .line 1003
    return v2

    .line 1005
    :cond_1
    xor-int/lit8 p1, p3, 0x1

    return p1

    :sswitch_data_0
    .sparse-switch
        -0x3bcc48c6 -> :sswitch_1
        0x5fb57ca -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private hintFromBundle(Ljava/lang/String;Ljava/lang/String;Z)I
    .locals 3

    .line 1016
    if-eqz p3, :cond_0

    const-string p3, "username"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1017
    const/4 p1, 0x3

    return p1

    .line 1020
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    const/4 p3, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    sparse-switch p2, :sswitch_data_0

    :cond_1
    goto :goto_0

    :sswitch_0
    const-string p2, "password"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v0

    goto :goto_1

    :sswitch_1
    const-string p2, "email"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v1

    goto :goto_1

    :sswitch_2
    const-string p2, "url"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, p3

    goto :goto_1

    :goto_0
    move p1, v2

    :goto_1
    packed-switch p1, :pswitch_data_0

    .line 1028
    return v2

    .line 1026
    :pswitch_0
    return p3

    .line 1024
    :pswitch_1
    return v0

    .line 1022
    :pswitch_2
    return v1

    :sswitch_data_0
    .sparse-switch
        0x1c56f -> :sswitch_2
        0x5c24b9c -> :sswitch_1
        0x4889ba9b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static newDummyRoot(Landroid/graphics/Rect;Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 825
    new-instance v0, Lorg/mozilla/geckoview/Autofill$Node;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/Autofill$Node;-><init>(Landroid/graphics/Rect;Ljava/lang/String;)V

    return-object v0
.end method

.method private typeFromBundle(Ljava/lang/String;Ljava/lang/String;)I
    .locals 5

    .line 1033
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "password"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v3

    goto :goto_1

    :sswitch_1
    const-string v0, "email"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v1

    goto :goto_1

    :sswitch_2
    const-string v0, "text"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x5

    goto :goto_1

    :sswitch_3
    const-string v0, "url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v2

    goto :goto_1

    :sswitch_4
    const-string v0, "tel"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    goto :goto_1

    :sswitch_5
    const-string v0, "number"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    goto :goto_1

    :goto_0
    move p1, v4

    :goto_1
    packed-switch p1, :pswitch_data_0

    goto :goto_2

    .line 1044
    :pswitch_0
    const-string p1, "username"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1045
    return v3

    .line 1041
    :pswitch_1
    return v1

    .line 1039
    :pswitch_2
    return v2

    .line 1037
    :pswitch_3
    return v3

    .line 1051
    :cond_1
    :goto_2
    return v4

    :sswitch_data_0
    .sparse-switch
        -0x3da724b7 -> :sswitch_5
        0x1c01b -> :sswitch_4
        0x1c56f -> :sswitch_3
        0x36452d -> :sswitch_2
        0x5c24b9c -> :sswitch_1
        0x4889ba9b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method addChild(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$Node;
    .locals 2

    .line 722
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 723
    return-object p0
.end method

.method public getAttribute(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 744
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getAttributes()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 733
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    return-object v0
.end method

.method public getChildren()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/mozilla/geckoview/Autofill$Node;",
            ">;"
        }
    .end annotation

    .line 711
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getDatalist()[Ljava/lang/String;
    .locals 1

    .line 814
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDatalist:[Ljava/lang/String;

    return-object v0
.end method

.method getDimensions()Landroid/graphics/Rect;
    .locals 1

    .line 681
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDimens:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getDomain()Ljava/lang/String;
    .locals 1

    .line 804
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDomain:Ljava/lang/String;

    return-object v0
.end method

.method public getEnabled()Z
    .locals 1

    .line 754
    iget-boolean v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    return v0
.end method

.method public getFocusable()Z
    .locals 1

    .line 764
    iget-boolean v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mFocusable:Z

    return v0
.end method

.method public getHint()I
    .locals 1

    .line 774
    iget v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mHint:I

    return v0
.end method

.method public getInputType()I
    .locals 1

    .line 784
    iget v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mInputType:I

    return v0
.end method

.method getParent()Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 669
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    return-object v0
.end method

.method getRoot()Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 659
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    return-object v0
.end method

.method public getScreenRect()Landroid/graphics/Rect;
    .locals 1

    .line 692
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mScreenRect:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    .line 794
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    return-object v0
.end method

.method getUuid()Ljava/lang/String;
    .locals 1

    .line 649
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mUuid:Ljava/lang/String;

    return-object v0
.end method

.method setScreenRect(Landroid/graphics/RectF;)V
    .locals 1

    .line 701
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mScreenRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    .line 702
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    .line 855
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Node {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 856
    nop

    .line 857
    const-string v1, "uuid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mUuid:Ljava/lang/String;

    .line 858
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 859
    const-string v2, ", sessionId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mSessionId:Ljava/lang/String;

    .line 860
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 861
    const-string v2, ", parent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 862
    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v3

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 863
    const-string v2, ", root="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 864
    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v3

    :cond_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 865
    const-string v2, ", dims="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 866
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Node;->getDimensions()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 867
    const-string v2, ", screenRect="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 868
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Node;->getScreenRect()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 869
    const-string v2, ", children=["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 871
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/geckoview/Autofill$Node;

    .line 872
    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 873
    goto :goto_1

    .line 875
    :cond_2
    nop

    .line 876
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 877
    const-string v3, ", attrs="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    .line 878
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 879
    const-string v3, ", enabled="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    .line 880
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 881
    const-string v3, ", focusable="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lorg/mozilla/geckoview/Autofill$Node;->mFocusable:Z

    .line 882
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 883
    const-string v3, ", hint="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lorg/mozilla/geckoview/Autofill$Node;->mHint:I

    .line 884
    invoke-static {v3}, Lorg/mozilla/geckoview/Autofill$Hint;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 885
    const-string v3, ", type="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lorg/mozilla/geckoview/Autofill$Node;->mInputType:I

    .line 886
    invoke-static {v3}, Lorg/mozilla/geckoview/Autofill$InputType;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 887
    const-string v3, ", tag="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    .line 888
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 889
    const-string v3, ", domain="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDomain:Ljava/lang/String;

    .line 890
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 892
    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDatalist:[Ljava/lang/String;

    if-eqz v2, :cond_4

    .line 893
    const-string v2, ", datalist=["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 894
    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDatalist:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v3, :cond_3

    aget-object v5, v2, v4

    .line 895
    const-string v6, "\""

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\", "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 894
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 897
    :cond_3
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 900
    :cond_4
    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 902
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
