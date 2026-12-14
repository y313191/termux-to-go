.class Lorg/mozilla/gecko/crashhelper/CrashHelper$CrashHelperBinder;
.super Lorg/mozilla/gecko/crashhelper/ICrashHelper$Stub;
.source "CrashHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/crashhelper/CrashHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CrashHelperBinder"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Lorg/mozilla/gecko/crashhelper/ICrashHelper$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/crashhelper/CrashHelper$CrashHelperBinder-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/crashhelper/CrashHelper$CrashHelperBinder;-><init>()V

    return-void
.end method


# virtual methods
.method public start(ILandroid/os/ParcelFileDescriptor;Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)Z
    .locals 1

    .line 58
    nop

    .line 61
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result p2

    .line 63
    invoke-virtual {p4}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result p4

    .line 58
    const-string v0, "20261204170453"

    invoke-static {v0, p1, p2, p3, p4}, Lorg/mozilla/gecko/crashhelper/CrashHelper;->crash_generator(Ljava/lang/String;IILjava/lang/String;I)V

    .line 65
    const/4 p1, 0x0

    return p1
.end method
