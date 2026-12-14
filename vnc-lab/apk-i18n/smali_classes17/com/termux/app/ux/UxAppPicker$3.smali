.class Lcom/termux/app/ux/UxAppPicker$3;
.super Ljava/lang/Object;
.source "UxAppPicker.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAppPicker;->installed()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Landroid/content/pm/ApplicationInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAppPicker;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAppPicker;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lcom/termux/app/ux/UxAppPicker$3;->this$0:Lcom/termux/app/ux/UxAppPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/termux/app/ux/UxAppPicker$3;->this$0:Lcom/termux/app/ux/UxAppPicker;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxAppPicker;->access$600(Lcom/termux/app/ux/UxAppPicker;Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/termux/app/ux/UxAppPicker$3;->this$0:Lcom/termux/app/ux/UxAppPicker;

    invoke-static {v0, p2}, Lcom/termux/app/ux/UxAppPicker;->access$600(Lcom/termux/app/ux/UxAppPicker;Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 183
    check-cast p1, Landroid/content/pm/ApplicationInfo;

    check-cast p2, Landroid/content/pm/ApplicationInfo;

    invoke-virtual {p0, p1, p2}, Lcom/termux/app/ux/UxAppPicker$3;->compare(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I

    move-result p1

    return p1
.end method
