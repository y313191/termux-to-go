.class public final Lorg/mozilla/gecko/crashhelper/CrashHelper$Pipes;
.super Ljava/lang/Object;
.source "CrashHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/crashhelper/CrashHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Pipes"
.end annotation


# instance fields
.field public final mBreakpadClient:Landroid/os/ParcelFileDescriptor;

.field public final mBreakpadServer:Landroid/os/ParcelFileDescriptor;

.field public final mClient:Landroid/os/ParcelFileDescriptor;

.field public final mServer:Landroid/os/ParcelFileDescriptor;


# direct methods
.method public constructor <init>(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 146
    invoke-static {p1}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$Pipes;->mBreakpadClient:Landroid/os/ParcelFileDescriptor;

    .line 147
    invoke-static {p2}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$Pipes;->mBreakpadServer:Landroid/os/ParcelFileDescriptor;

    .line 148
    invoke-static {p3}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$Pipes;->mClient:Landroid/os/ParcelFileDescriptor;

    .line 149
    invoke-static {p4}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$Pipes;->mServer:Landroid/os/ParcelFileDescriptor;

    .line 150
    return-void
.end method
