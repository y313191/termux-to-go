.class Lcom/google/common/collect/Maps$SortedKeySet;
.super Lcom/google/common/collect/Maps$KeySet;
.source "Maps.java"

# interfaces
.implements Ljava/util/SortedSet;
.implements Lj$/util/SortedSet;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/common/collect/Maps;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SortedKeySet"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/google/common/collect/Maps$KeySet<",
        "TK;TV;>;",
        "Ljava/util/SortedSet<",
        "TK;>;",
        "Lj$/util/SortedSet;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/util/SortedMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/SortedMap<",
            "TK;TV;>;)V"
        }
    .end annotation

    .line 3760
    .local p0, "this":Lcom/google/common/collect/Maps$SortedKeySet;, "Lcom/google/common/collect/Maps$SortedKeySet<TK;TV;>;"
    .local p1, "map":Ljava/util/SortedMap;, "Ljava/util/SortedMap<TK;TV;>;"
    invoke-direct {p0, p1}, Lcom/google/common/collect/Maps$KeySet;-><init>(Ljava/util/Map;)V

    .line 3761
    return-void
.end method


# virtual methods
.method public synthetic addFirst(Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1}, Lj$/util/SortedSet$-CC;->$default$addFirst(Ljava/util/SortedSet;Ljava/lang/Object;)V

    return-void
.end method

.method public synthetic addLast(Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1}, Lj$/util/SortedSet$-CC;->$default$addLast(Ljava/util/SortedSet;Ljava/lang/Object;)V

    return-void
.end method

.method public comparator()Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Comparator<",
            "-TK;>;"
        }
    .end annotation

    .line 3770
    .local p0, "this":Lcom/google/common/collect/Maps$SortedKeySet;, "Lcom/google/common/collect/Maps$SortedKeySet<TK;TV;>;"
    invoke-virtual {p0}, Lcom/google/common/collect/Maps$SortedKeySet;->map()Ljava/util/SortedMap;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/SortedMap;->comparator()Ljava/util/Comparator;

    move-result-object v0

    return-object v0
.end method

.method public first()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK;"
        }
    .end annotation

    .line 3790
    .local p0, "this":Lcom/google/common/collect/Maps$SortedKeySet;, "Lcom/google/common/collect/Maps$SortedKeySet<TK;TV;>;"
    invoke-virtual {p0}, Lcom/google/common/collect/Maps$SortedKeySet;->map()Ljava/util/SortedMap;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/SortedMap;->firstKey()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public synthetic getFirst()Ljava/lang/Object;
    .locals 1

    invoke-static {p0}, Lj$/util/SortedSet$-CC;->$default$getFirst(Ljava/util/SortedSet;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public synthetic getLast()Ljava/lang/Object;
    .locals 1

    invoke-static {p0}, Lj$/util/SortedSet$-CC;->$default$getLast(Ljava/util/SortedSet;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public headSet(Ljava/lang/Object;)Ljava/util/SortedSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)",
            "Ljava/util/SortedSet<",
            "TK;>;"
        }
    .end annotation

    .line 3780
    .local p0, "this":Lcom/google/common/collect/Maps$SortedKeySet;, "Lcom/google/common/collect/Maps$SortedKeySet<TK;TV;>;"
    .local p1, "toElement":Ljava/lang/Object;, "TK;"
    new-instance v0, Lcom/google/common/collect/Maps$SortedKeySet;

    invoke-virtual {p0}, Lcom/google/common/collect/Maps$SortedKeySet;->map()Ljava/util/SortedMap;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/SortedMap;->headMap(Ljava/lang/Object;)Ljava/util/SortedMap;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/google/common/collect/Maps$SortedKeySet;-><init>(Ljava/util/SortedMap;)V

    return-object v0
.end method

.method public last()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK;"
        }
    .end annotation

    .line 3795
    .local p0, "this":Lcom/google/common/collect/Maps$SortedKeySet;, "Lcom/google/common/collect/Maps$SortedKeySet<TK;TV;>;"
    invoke-virtual {p0}, Lcom/google/common/collect/Maps$SortedKeySet;->map()Ljava/util/SortedMap;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/SortedMap;->lastKey()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method bridge synthetic map()Ljava/util/Map;
    .locals 1

    .line 3758
    .local p0, "this":Lcom/google/common/collect/Maps$SortedKeySet;, "Lcom/google/common/collect/Maps$SortedKeySet<TK;TV;>;"
    invoke-virtual {p0}, Lcom/google/common/collect/Maps$SortedKeySet;->map()Ljava/util/SortedMap;

    move-result-object v0

    return-object v0
.end method

.method map()Ljava/util/SortedMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/SortedMap<",
            "TK;TV;>;"
        }
    .end annotation

    .line 3765
    .local p0, "this":Lcom/google/common/collect/Maps$SortedKeySet;, "Lcom/google/common/collect/Maps$SortedKeySet<TK;TV;>;"
    invoke-super {p0}, Lcom/google/common/collect/Maps$KeySet;->map()Ljava/util/Map;

    move-result-object v0

    check-cast v0, Ljava/util/SortedMap;

    return-object v0
.end method

.method public synthetic removeFirst()Ljava/lang/Object;
    .locals 1

    invoke-static {p0}, Lj$/util/SortedSet$-CC;->$default$removeFirst(Ljava/util/SortedSet;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public synthetic removeLast()Ljava/lang/Object;
    .locals 1

    invoke-static {p0}, Lj$/util/SortedSet$-CC;->$default$removeLast(Ljava/util/SortedSet;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic reversed()Ljava/util/SequencedCollection;
    .locals 1

    invoke-static {p0}, Lj$/util/SortedSet$-CC;->$default$reversed(Ljava/util/SortedSet;)Ljava/util/SequencedCollection;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic reversed()Ljava/util/SequencedSet;
    .locals 1

    invoke-static {p0}, Lj$/util/SortedSet$-CC;->$default$reversed(Ljava/util/SortedSet;)Ljava/util/SequencedSet;

    move-result-object v0

    return-object v0
.end method

.method public synthetic reversed()Ljava/util/SortedSet;
    .locals 1

    invoke-static {p0}, Lj$/util/SortedSet$-CC;->$default$reversed(Ljava/util/SortedSet;)Ljava/util/SortedSet;

    move-result-object v0

    return-object v0
.end method

.method public synthetic spliterator()Lj$/util/Spliterator;
    .locals 1

    invoke-static {p0}, Lj$/util/SortedSet$-CC;->$default$spliterator(Ljava/util/SortedSet;)Lj$/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public synthetic spliterator()Ljava/util/Spliterator;
    .locals 1

    invoke-virtual {p0}, Lcom/google/common/collect/Maps$SortedKeySet;->spliterator()Lj$/util/Spliterator;

    move-result-object v0

    invoke-static {v0}, Lj$/util/Spliterator$Wrapper;->convert(Lj$/util/Spliterator;)Ljava/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public subSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TK;)",
            "Ljava/util/SortedSet<",
            "TK;>;"
        }
    .end annotation

    .line 3775
    .local p0, "this":Lcom/google/common/collect/Maps$SortedKeySet;, "Lcom/google/common/collect/Maps$SortedKeySet<TK;TV;>;"
    .local p1, "fromElement":Ljava/lang/Object;, "TK;"
    .local p2, "toElement":Ljava/lang/Object;, "TK;"
    new-instance v0, Lcom/google/common/collect/Maps$SortedKeySet;

    invoke-virtual {p0}, Lcom/google/common/collect/Maps$SortedKeySet;->map()Ljava/util/SortedMap;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Ljava/util/SortedMap;->subMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedMap;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/google/common/collect/Maps$SortedKeySet;-><init>(Ljava/util/SortedMap;)V

    return-object v0
.end method

.method public tailSet(Ljava/lang/Object;)Ljava/util/SortedSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)",
            "Ljava/util/SortedSet<",
            "TK;>;"
        }
    .end annotation

    .line 3785
    .local p0, "this":Lcom/google/common/collect/Maps$SortedKeySet;, "Lcom/google/common/collect/Maps$SortedKeySet<TK;TV;>;"
    .local p1, "fromElement":Ljava/lang/Object;, "TK;"
    new-instance v0, Lcom/google/common/collect/Maps$SortedKeySet;

    invoke-virtual {p0}, Lcom/google/common/collect/Maps$SortedKeySet;->map()Ljava/util/SortedMap;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/SortedMap;->tailMap(Ljava/lang/Object;)Ljava/util/SortedMap;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/google/common/collect/Maps$SortedKeySet;-><init>(Ljava/util/SortedMap;)V

    return-object v0
.end method
