.class public Lorg/mozilla/geckoview/Autocomplete$LoginEntry;
.super Ljava/lang/Object;
.source "Autocomplete.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LoginEntry"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/Autocomplete$LoginEntry$Builder;
    }
.end annotation


# static fields
.field private static final FORM_ACTION_ORIGIN_KEY:Ljava/lang/String; = "formActionOrigin"

.field private static final GUID_KEY:Ljava/lang/String; = "guid"

.field private static final HTTP_REALM_KEY:Ljava/lang/String; = "httpRealm"

.field private static final ORIGIN_KEY:Ljava/lang/String; = "origin"

.field private static final PASSWORD_KEY:Ljava/lang/String; = "password"

.field private static final USERNAME_KEY:Ljava/lang/String; = "username"


# instance fields
.field public final formActionOrigin:Ljava/lang/String;

.field public final guid:Ljava/lang/String;

.field public final httpRealm:Ljava/lang/String;

.field public final origin:Ljava/lang/String;

.field public final password:Ljava/lang/String;

.field public final username:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 2

    .line 932
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 933
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->guid:Ljava/lang/String;

    .line 934
    const-string v1, ""

    iput-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->origin:Ljava/lang/String;

    .line 935
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->formActionOrigin:Ljava/lang/String;

    .line 936
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->httpRealm:Ljava/lang/String;

    .line 937
    iput-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->username:Ljava/lang/String;

    .line 938
    iput-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->password:Ljava/lang/String;

    .line 939
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 947
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 948
    const-string v0, "guid"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->guid:Ljava/lang/String;

    .line 949
    const-string v0, "origin"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->origin:Ljava/lang/String;

    .line 950
    const-string v0, "formActionOrigin"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->formActionOrigin:Ljava/lang/String;

    .line 951
    const-string v0, "httpRealm"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->httpRealm:Ljava/lang/String;

    .line 952
    const-string v0, "username"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->username:Ljava/lang/String;

    .line 953
    const-string v0, "password"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->password:Ljava/lang/String;

    .line 954
    return-void
.end method


# virtual methods
.method toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 985
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 986
    const-string v1, "guid"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->guid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 987
    const-string v1, "origin"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->origin:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 988
    const-string v1, "formActionOrigin"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->formActionOrigin:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 989
    const-string v1, "httpRealm"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->httpRealm:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 990
    const-string v1, "username"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->username:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 991
    const-string v1, "password"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->password:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 993
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 959
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LoginEntry {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 960
    nop

    .line 961
    const-string v1, "guid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->guid:Ljava/lang/String;

    .line 962
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 963
    const-string v2, ", origin="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->origin:Ljava/lang/String;

    .line 964
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 965
    const-string v2, ", formActionOrigin="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->formActionOrigin:Ljava/lang/String;

    .line 966
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 967
    const-string v2, ", httpRealm="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->httpRealm:Ljava/lang/String;

    .line 968
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 969
    const-string v2, ", username="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->username:Ljava/lang/String;

    .line 970
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 971
    const-string v2, ", password="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->password:Ljava/lang/String;

    .line 972
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 973
    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 974
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
