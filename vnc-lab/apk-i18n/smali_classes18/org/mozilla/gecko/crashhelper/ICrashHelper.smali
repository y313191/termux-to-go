.class public interface abstract Lorg/mozilla/gecko/crashhelper/ICrashHelper;
.super Ljava/lang/Object;
.source "ICrashHelper.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/crashhelper/ICrashHelper$_Parcel;,
        Lorg/mozilla/gecko/crashhelper/ICrashHelper$Stub;,
        Lorg/mozilla/gecko/crashhelper/ICrashHelper$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "org.mozilla.gecko.crashhelper.ICrashHelper"


# virtual methods
.method public abstract start(ILandroid/os/ParcelFileDescriptor;Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
