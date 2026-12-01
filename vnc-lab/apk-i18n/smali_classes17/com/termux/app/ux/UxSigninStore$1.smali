.class Lcom/termux/app/ux/UxSigninStore$1;
.super Ljava/lang/Object;
.source "UxSigninStore.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninStore;->tasks()[Lcom/termux/app/ux/UxSigninStore$Task;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/termux/app/ux/UxSigninStore$Task;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/termux/app/ux/UxSigninStore$Task;Lcom/termux/app/ux/UxSigninStore$Task;)I
    .locals 0

    .line 175
    iget-object p1, p1, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    iget-object p2, p2, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 172
    check-cast p1, Lcom/termux/app/ux/UxSigninStore$Task;

    check-cast p2, Lcom/termux/app/ux/UxSigninStore$Task;

    invoke-virtual {p0, p1, p2}, Lcom/termux/app/ux/UxSigninStore$1;->compare(Lcom/termux/app/ux/UxSigninStore$Task;Lcom/termux/app/ux/UxSigninStore$Task;)I

    move-result p1

    return p1
.end method
