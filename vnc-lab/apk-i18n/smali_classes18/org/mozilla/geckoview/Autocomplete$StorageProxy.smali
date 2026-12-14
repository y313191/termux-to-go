.class final Lorg/mozilla/geckoview/Autocomplete$StorageProxy;
.super Ljava/lang/Object;
.source "Autocomplete.java"

# interfaces
.implements Lorg/mozilla/gecko/util/BundleEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "StorageProxy"
.end annotation


# static fields
.field private static final FETCH_ADDRESS_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Fetch:Address"

.field private static final FETCH_CREDIT_CARD_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Fetch:CreditCard"

.field private static final FETCH_LOGIN_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Fetch:Login"

.field private static final SAVE_ADDRESS_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Save:Address"

.field private static final SAVE_CREDIT_CARD_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Save:CreditCard"

.field private static final SAVE_LOGIN_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Save:Login"

.field private static final USED_LOGIN_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Used:Login"


# instance fields
.field private mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1683
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$handleMessage$0([Lorg/mozilla/geckoview/Autocomplete$LoginEntry;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1770
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1771
    new-array p0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p0

    .line 1775
    :cond_0
    array-length v1, p0

    new-array v1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1776
    nop

    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 1777
    aget-object v2, p0, v0

    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    aput-object v2, v1, v0

    .line 1776
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1780
    :cond_1
    return-object v1
.end method

.method static synthetic lambda$handleMessage$1([Lorg/mozilla/geckoview/Autocomplete$CreditCard;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1793
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1794
    new-array p0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p0

    .line 1798
    :cond_0
    array-length v1, p0

    new-array v1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1799
    nop

    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 1800
    aget-object v2, p0, v0

    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    aput-object v2, v1, v0

    .line 1799
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1803
    :cond_1
    return-object v1
.end method

.method static synthetic lambda$handleMessage$2([Lorg/mozilla/geckoview/Autocomplete$Address;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1816
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1817
    new-array p0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p0

    .line 1821
    :cond_0
    array-length v1, p0

    new-array v1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1822
    nop

    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 1823
    aget-object v2, p0, v0

    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autocomplete$Address;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    aput-object v2, v1, v0

    .line 1822
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1826
    :cond_1
    return-object v1
.end method

.method private registerListener()V
    .locals 8

    .line 1687
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:StorageDelegate:Attached"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1688
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v6, "GeckoView:Autocomplete:Save:Address"

    const-string v7, "GeckoView:Autocomplete:Used:Login"

    const-string v1, "GeckoView:Autocomplete:Fetch:Login"

    const-string v2, "GeckoView:Autocomplete:Fetch:CreditCard"

    const-string v3, "GeckoView:Autocomplete:Fetch:Address"

    const-string v4, "GeckoView:Autocomplete:Save:Login"

    const-string v5, "GeckoView:Autocomplete:Save:CreditCard"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    .line 1689
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 1698
    return-void
.end method

.method private unregisterListener()V
    .locals 8

    .line 1702
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v6, "GeckoView:Autocomplete:Save:Address"

    const-string v7, "GeckoView:Autocomplete:Used:Login"

    const-string v1, "GeckoView:Autocomplete:Fetch:Login"

    const-string v2, "GeckoView:Autocomplete:Fetch:CreditCard"

    const-string v3, "GeckoView:Autocomplete:Fetch:Address"

    const-string v4, "GeckoView:Autocomplete:Save:Login"

    const-string v5, "GeckoView:Autocomplete:Save:CreditCard"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    .line 1703
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 1712
    return-void
.end method


# virtual methods
.method public declared-synchronized getDelegate()Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;
    .locals 1

    monitor-enter p0

    .line 1740
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 1740
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    monitor-enter p0

    .line 1750
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    if-nez v0, :cond_1

    .line 1751
    if-eqz p3, :cond_0

    .line 1752
    const-string p1, "No StorageDelegate attached"

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1754
    :cond_0
    monitor-exit p0

    return-void

    .line 1757
    :cond_1
    :try_start_1
    const-string v0, "GeckoView:Autocomplete:Fetch:Login"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 1758
    const-string p1, "domain"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1760
    if-eqz p1, :cond_2

    iget-object p2, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p2, p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onLoginFetch(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onLoginFetch()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1762
    :goto_0
    if-nez p1, :cond_3

    .line 1763
    new-array p1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1764
    monitor-exit p0

    return-void

    .line 1767
    :cond_3
    :try_start_2
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda0;-><init>()V

    .line 1768
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1767
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1782
    goto/16 :goto_2

    :cond_4
    const-string v0, "GeckoView:Autocomplete:Fetch:CreditCard"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1783
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onCreditCardFetch()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1785
    if-nez p1, :cond_5

    .line 1786
    new-array p1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1787
    monitor-exit p0

    return-void

    .line 1790
    :cond_5
    :try_start_3
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda1;-><init>()V

    .line 1791
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1790
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1805
    goto/16 :goto_2

    :cond_6
    const-string v0, "GeckoView:Autocomplete:Fetch:Address"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1806
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onAddressFetch()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1808
    if-nez p1, :cond_7

    .line 1809
    new-array p1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1810
    monitor-exit p0

    return-void

    .line 1813
    :cond_7
    :try_start_4
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda2;

    invoke-direct {p2}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda2;-><init>()V

    .line 1814
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1813
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1828
    goto :goto_2

    :cond_8
    const-string p3, "GeckoView:Autocomplete:Save:Login"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_9

    .line 1829
    const-string p1, "login"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1830
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;

    invoke-direct {p2, p1}, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1832
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onLoginSave(Lorg/mozilla/geckoview/Autocomplete$LoginEntry;)V

    .line 1833
    goto :goto_2

    :cond_9
    const-string p3, "GeckoView:Autocomplete:Save:CreditCard"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_a

    .line 1834
    const-string p1, "creditCard"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1835
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$CreditCard;

    invoke-direct {p2, p1}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1837
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onCreditCardSave(Lorg/mozilla/geckoview/Autocomplete$CreditCard;)V

    .line 1838
    goto :goto_2

    :cond_a
    const-string p3, "GeckoView:Autocomplete:Save:Address"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_b

    .line 1839
    const-string p1, "address"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1840
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$Address;

    invoke-direct {p2, p1}, Lorg/mozilla/geckoview/Autocomplete$Address;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1842
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onAddressSave(Lorg/mozilla/geckoview/Autocomplete$Address;)V

    goto :goto_1

    .line 1843
    :cond_b
    const-string p3, "GeckoView:Autocomplete:Used:Login"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 1844
    const-string p1, "login"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1845
    new-instance p3, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;

    invoke-direct {p3, p1}, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1846
    const-string p1, "usedFields"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 1848
    iget-object p2, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p2, p3, p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onLoginUsed(Lorg/mozilla/geckoview/Autocomplete$LoginEntry;I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    .line 1843
    :cond_c
    :goto_1
    nop

    .line 1850
    :goto_2
    monitor-exit p0

    return-void

    .line 1749
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setDelegate(Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;)V
    .locals 1

    monitor-enter p0

    .line 1720
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, p1, :cond_0

    .line 1721
    monitor-exit p0

    return-void

    .line 1723
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    if-eqz v0, :cond_1

    .line 1724
    invoke-direct {p0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->unregisterListener()V

    .line 1727
    :cond_1
    iput-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    .line 1729
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    if-eqz p1, :cond_2

    .line 1730
    invoke-direct {p0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->registerListener()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1732
    :cond_2
    monitor-exit p0

    return-void

    .line 1719
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
