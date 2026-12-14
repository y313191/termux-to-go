.class public Lorg/mozilla/geckoview/WebExtension$InstallException;
.super Ljava/lang/Exception;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InstallException"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtension$InstallException$StateCodes;,
        Lorg/mozilla/geckoview/WebExtension$InstallException$ErrorCodes;,
        Lorg/mozilla/geckoview/WebExtension$InstallException$Codes;
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final code:I

.field public final extensionId:Ljava/lang/String;

.field public final extensionName:Ljava/lang/String;

.field public final extensionVersion:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 1749
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 1750
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    .line 1751
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 1752
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 1753
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    .line 1754
    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    .line 1789
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 1790
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    .line 1791
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 1792
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 1793
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    .line 1794
    return-void
.end method

.method constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 1782
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 1783
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    .line 1784
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 1785
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 1786
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    .line 1787
    return-void
.end method

.method constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1775
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 1776
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    .line 1777
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 1778
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 1779
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    .line 1780
    return-void
.end method

.method constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1765
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 1766
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    .line 1767
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 1768
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 1769
    iput-object p4, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    .line 1770
    return-void
.end method

.method static fromQueryException(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 3

    .line 1693
    check-cast p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;

    .line 1695
    iget-object p0, p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;->data:Ljava/lang/Object;

    .line 1696
    instance-of v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;

    if-eqz v0, :cond_2

    move-object v0, p0

    check-cast v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "installError"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1697
    nop

    .line 1698
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    .line 1699
    const-string v1, "state"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 1700
    if-nez p0, :cond_0

    const/16 v2, 0xc

    if-ne v1, v2, :cond_0

    .line 1702
    const-string v2, "cancelledByUser"

    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1703
    const/16 p0, -0x64

    goto :goto_0

    .line 1704
    :cond_0
    if-nez p0, :cond_1

    const/4 v0, 0x7

    if-ne v1, v0, :cond_1

    .line 1705
    const/16 p0, -0x65

    .line 1707
    :cond_1
    :goto_0
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$InstallException;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtension$InstallException;-><init>(I)V

    return-object v0

    .line 1709
    :cond_2
    new-instance v0, Ljava/lang/Exception;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 1758
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "InstallException: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
