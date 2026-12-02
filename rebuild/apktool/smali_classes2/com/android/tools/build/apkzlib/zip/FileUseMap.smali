.class Lcom/android/tools/build/apkzlib/zip/FileUseMap;
.super Ljava/lang/Object;
.source "FileUseMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;
    }
.end annotation


# instance fields
.field private final freeBySize:Ljava/util/TreeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeSet<",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final freeByStart:Ljava/util/TreeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeSet<",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;>;"
        }
    .end annotation
.end field

.field private mMinFreeSize:I

.field private final map:Ljava/util/TreeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeSet<",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;>;"
        }
    .end annotation
.end field

.field private size:J


# direct methods
.method constructor <init>(JI)V
    .locals 7

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ltz v2, :cond_0

    move v5, v3

    goto :goto_0

    :cond_0
    move v5, v4

    .line 79
    :goto_0
    const-string v6, "size < 0"

    invoke-static {v5, v6}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    if-ltz p3, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    .line 80
    :goto_1
    const-string v4, "minFreeSize < 0"

    invoke-static {v3, v4}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 82
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size:J

    .line 83
    new-instance v3, Ljava/util/TreeSet;

    sget-object v4, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->COMPARE_BY_START:Ljava/util/Comparator;

    invoke-direct {v3, v4}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    iput-object v3, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    .line 84
    new-instance v3, Ljava/util/TreeSet;

    sget-object v4, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->COMPARE_BY_SIZE:Ljava/util/Comparator;

    invoke-direct {v3, v4}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    iput-object v3, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->freeBySize:Ljava/util/TreeSet;

    .line 85
    new-instance v3, Ljava/util/TreeSet;

    sget-object v4, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->COMPARE_BY_START:Ljava/util/Comparator;

    invoke-direct {v3, v4}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    iput-object v3, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->freeByStart:Ljava/util/TreeSet;

    .line 86
    iput p3, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->mMinFreeSize:I

    if-lez v2, :cond_2

    .line 89
    invoke-static {v0, v1, p1, p2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->makeFree(JJ)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->internalAdd(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    :cond_2
    return-void
.end method

.method private add(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;)V"
        }
    .end annotation

    .line 130
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size:J

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    const-string v3, "entry.getStart() >= size"

    invoke-static {v0, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 131
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getEnd()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size:J

    cmp-long v0, v3, v5

    if-gtz v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    const-string v3, "entry.getEnd() > size"

    invoke-static {v0, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 132
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v0

    xor-int/2addr v0, v1

    const-string v1, "entry.isFree()"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 134
    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->findContainer(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v0

    .line 135
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v1

    const-string v3, "!container.isFree()"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v3, v2}, Lcom/google/common/base/Verify;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 137
    invoke-static {v0, p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->split(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)Ljava/util/Set;

    move-result-object p1

    .line 138
    invoke-direct {p0, v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->internalRemove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    .line 139
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 140
    invoke-direct {p0, v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->internalAdd(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    goto :goto_2

    :cond_2
    return-void
.end method

.method private coalesce(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;)V"
        }
    .end annotation

    .line 243
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v0

    const-string v1, "!entry.isFree()"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 246
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    const-wide/16 v3, 0x1

    const/4 v5, 0x0

    if-lez v2, :cond_0

    .line 251
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    sub-long v6, v0, v3

    invoke-static {v6, v7, v0, v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->makeFree(JJ)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/TreeSet;->floor(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 252
    invoke-static {v2}, Lcom/google/common/base/Verify;->verifyNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 253
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v6

    if-nez v6, :cond_1

    :cond_0
    move-object v2, v5

    .line 259
    :cond_1
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getEnd()J

    move-result-wide v6

    .line 260
    iget-wide v8, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size:J

    cmp-long v8, v6, v8

    if-gez v8, :cond_3

    .line 264
    iget-object v8, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    add-long/2addr v3, v6

    invoke-static {v6, v7, v3, v4}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->makeFree(JJ)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v3

    invoke-virtual {v8, v3}, Ljava/util/TreeSet;->ceiling(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 265
    invoke-static {v3}, Lcom/google/common/base/Verify;->verifyNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    :cond_2
    move-object v5, v3

    :cond_3
    :goto_0
    if-nez v2, :cond_4

    if-nez v5, :cond_4

    return-void

    :cond_4
    if-eqz v2, :cond_5

    .line 277
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v0

    .line 278
    invoke-direct {p0, v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->internalRemove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    :cond_5
    if-eqz v5, :cond_6

    .line 283
    invoke-virtual {v5}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getEnd()J

    move-result-wide v6

    .line 284
    invoke-direct {p0, v5}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->internalRemove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    .line 287
    :cond_6
    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->internalRemove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    .line 288
    invoke-static {v0, v1, v6, v7}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->makeFree(JJ)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->internalAdd(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    return-void
.end method

.method private findContainer(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;)",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;"
        }
    .end annotation

    .line 191
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    invoke-virtual {p0, p1}, Ljava/util/TreeSet;->floor(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 192
    invoke-static {p0}, Lcom/google/common/base/Verify;->verifyNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v2

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gtz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 194
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getEnd()J

    move-result-wide v3

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getEnd()J

    move-result-wide v5

    cmp-long p1, v3, v5

    if-ltz p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-static {v1}, Lcom/google/common/base/Verify;->verify(Z)V

    return-object p0
.end method

.method private internalAdd(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;)V"
        }
    .end annotation

    .line 99
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 101
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 102
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->freeBySize:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 103
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->freeByStart:Ljava/util/TreeSet;

    invoke-virtual {p0, p1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private internalRemove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;)V"
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z

    move-result v0

    .line 114
    const-string v1, "entry not in map"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 116
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 117
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->freeBySize:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z

    .line 118
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->freeByStart:Ljava/util/TreeSet;

    invoke-virtual {p0, p1}, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private static split(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)Ljava/util/Set;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;)",
            "Ljava/util/Set<",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;>;"
        }
    .end annotation

    .line 211
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v0

    const-string v1, "!container.isFree()"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 213
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v0

    .line 214
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v2

    .line 215
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getEnd()J

    move-result-wide v4

    .line 216
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getEnd()J

    move-result-wide v6

    cmp-long p0, v0, v2

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-gtz p0, :cond_0

    move v10, v8

    goto :goto_0

    :cond_0
    move v10, v9

    .line 218
    :goto_0
    const-string v11, "farStart > start"

    new-array v12, v9, [Ljava/lang/Object;

    invoke-static {v10, v11, v12}, Lcom/google/common/base/Verify;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    cmp-long v10, v2, v4

    if-gez v10, :cond_1

    move v10, v8

    goto :goto_1

    :cond_1
    move v10, v9

    .line 219
    :goto_1
    const-string v11, "start >= end"

    new-array v12, v9, [Ljava/lang/Object;

    invoke-static {v10, v11, v12}, Lcom/google/common/base/Verify;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    cmp-long v10, v6, v4

    if-ltz v10, :cond_2

    goto :goto_2

    :cond_2
    move v8, v9

    .line 220
    :goto_2
    const-string v10, "farEnd < end"

    new-array v9, v9, [Ljava/lang/Object;

    invoke-static {v8, v10, v9}, Lcom/google/common/base/Verify;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 222
    invoke-static {}, Lcom/google/common/collect/Sets;->newHashSet()Ljava/util/HashSet;

    move-result-object v8

    if-gez p0, :cond_3

    .line 224
    invoke-static {v0, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->makeFree(JJ)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object p0

    invoke-interface {v8, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 227
    :cond_3
    invoke-interface {v8, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    cmp-long p0, v4, v6

    if-gez p0, :cond_4

    .line 230
    invoke-static {v4, v5, v6, v7}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->makeFree(JJ)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object p0

    invoke-interface {v8, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_4
    return-object v8
.end method


# virtual methods
.method add(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(JJTT;)",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "TT;>;"
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 159
    :goto_0
    const-string v3, "start < 0"

    invoke-static {v0, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    cmp-long v0, p3, p1

    if-lez v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    .line 160
    :goto_1
    const-string v0, "end < start"

    invoke-static {v1, v0}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 162
    invoke-static {p1, p2, p3, p4, p5}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->makeUsed(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object p1

    .line 163
    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->add(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    return-object p1
.end method

.method after(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;)",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 542
    const-string v0, "entry == null"

    invoke-static {p1, v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 544
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    invoke-virtual {p0, p1}, Ljava/util/TreeSet;->higher(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    return-object p0
.end method

.method at(J)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 556
    :goto_0
    const-string v3, "offset < 0"

    invoke-static {v0, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 557
    iget-wide v3, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size:J

    cmp-long v0, p1, v3

    if-gez v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    const-string v3, "offset >= size"

    invoke-static {v0, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 559
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    const-wide/16 v3, 0x1

    add-long/2addr v3, p1

    invoke-static {p1, p2, v3, v4}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->makeFree(JJ)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/TreeSet;->floor(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-nez p0, :cond_2

    const/4 p0, 0x0

    return-object p0

    .line 564
    :cond_2
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v3

    cmp-long v0, v3, p1

    if-gtz v0, :cond_3

    move v0, v1

    goto :goto_2

    :cond_3
    move v0, v2

    :goto_2
    invoke-static {v0}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 565
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getEnd()J

    move-result-wide v3

    cmp-long p1, v3, p1

    if-lez p1, :cond_4

    goto :goto_3

    :cond_4
    move v1, v2

    :goto_3
    invoke-static {v1}, Lcom/google/common/base/Verify;->verify(Z)V

    return-object p0
.end method

.method before(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;)",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 528
    const-string v0, "entry == null"

    invoke-static {p1, v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 530
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    invoke-virtual {p0, p1}, Ljava/util/TreeSet;->lower(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    return-object p0
.end method

.method extend(J)V
    .locals 3

    .line 348
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "size < size"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 350
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size:J

    cmp-long v2, v0, p1

    if-nez v2, :cond_1

    return-void

    .line 354
    :cond_1
    invoke-static {v0, v1, p1, p2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->makeFree(JJ)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v0

    .line 355
    invoke-direct {p0, v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->internalAdd(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    .line 357
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size:J

    .line 359
    invoke-direct {p0, v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->coalesce(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    return-void
.end method

.method getFreeAreas()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;>;"
        }
    .end annotation

    .line 508
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 510
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    invoke-virtual {v1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 511
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getEnd()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_0

    .line 512
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method locateFree(JJJLcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;)J
    .locals 18

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    const/4 v6, 0x1

    if-lez v5, :cond_0

    move v5, v6

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 379
    :goto_0
    const-string v7, "size <= 0"

    invoke-static {v5, v7}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 381
    invoke-static {v3, v4, v1, v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->makeFree(JJ)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v5

    .line 384
    invoke-virtual/range {p7 .. p7}, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;->ordinal()I

    move-result v7

    if-eqz v7, :cond_2

    if-ne v7, v6, :cond_1

    .line 389
    iget-object v5, v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->freeByStart:Ljava/util/TreeSet;

    goto :goto_1

    .line 392
    :cond_1
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 386
    :cond_2
    iget-object v6, v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->freeBySize:Ljava/util/TreeSet;

    invoke-virtual {v6, v5}, Ljava/util/TreeSet;->tailSet(Ljava/lang/Object;)Ljava/util/SortedSet;

    move-result-object v5

    .line 397
    :goto_1
    invoke-interface {v5}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    move-wide v7, v3

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-wide/16 v10, 0x1

    if-eqz v9, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 401
    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v12

    if-nez v12, :cond_3

    goto :goto_4

    :cond_3
    cmp-long v12, p5, v3

    if-nez v12, :cond_4

    move-wide v12, v3

    goto :goto_3

    .line 413
    :cond_4
    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v12

    add-long v12, v12, p3

    rem-long v12, v12, p5

    sub-long v12, p5, v12

    rem-long v12, v12, p5

    :goto_3
    cmp-long v14, v12, v3

    if-lez v14, :cond_5

    .line 422
    iget v14, v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->mMinFreeSize:I

    int-to-long v3, v14

    cmp-long v3, v12, v3

    if-gez v3, :cond_5

    int-to-long v3, v14

    sub-long/2addr v3, v12

    add-long v3, v3, p5

    sub-long/2addr v3, v10

    .line 423
    div-long v3, v3, p5

    invoke-static {v3, v4}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v3

    int-to-long v3, v3

    mul-long v3, v3, p5

    add-long/2addr v12, v3

    .line 430
    :cond_5
    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v3

    add-long v16, v1, v12

    cmp-long v3, v3, v16

    if-gez v3, :cond_6

    goto :goto_4

    .line 439
    :cond_6
    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v3

    sub-long v3, v3, v16

    const-wide/16 v14, 0x0

    cmp-long v16, v3, v14

    if-lez v16, :cond_7

    .line 440
    iget v14, v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->mMinFreeSize:I

    int-to-long v10, v14

    cmp-long v3, v3, v10

    if-gez v3, :cond_7

    .line 441
    iget-object v3, v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    invoke-virtual {v3, v9}, Ljava/util/TreeSet;->higher(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v3, :cond_7

    .line 442
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v3

    if-nez v3, :cond_7

    goto :goto_4

    :cond_7
    if-eqz v6, :cond_8

    .line 451
    invoke-virtual {v6}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v3

    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v10

    cmp-long v3, v3, v10

    if-gez v3, :cond_8

    :goto_4
    const-wide/16 v3, 0x0

    goto/16 :goto_2

    .line 461
    :cond_8
    sget-object v3, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;->FIRST_FIT:Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

    move-object/from16 v4, p7

    if-ne v4, v3, :cond_9

    move-object v6, v9

    move-wide v7, v12

    goto :goto_5

    :cond_9
    move-object v6, v9

    move-wide v7, v12

    goto :goto_4

    .line 469
    :cond_a
    :goto_5
    iget-wide v1, v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size:J

    if-nez v6, :cond_b

    .line 470
    iget-object v3, v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    invoke-virtual {v3}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b

    .line 471
    iget-object v3, v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    invoke-virtual {v3}, Ljava/util/TreeSet;->last()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 472
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v4

    if-eqz v4, :cond_b

    .line 473
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v1

    :cond_b
    if-nez v6, :cond_d

    add-long v3, v1, p3

    .line 482
    rem-long v3, v3, p5

    sub-long v3, p5, v3

    rem-long v3, v3, p5

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-lez v5, :cond_c

    .line 489
    iget v0, v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->mMinFreeSize:I

    int-to-long v5, v0

    cmp-long v5, v3, v5

    if-gez v5, :cond_c

    int-to-long v5, v0

    sub-long/2addr v5, v3

    const-wide/16 v7, 0x1

    sub-long v7, p5, v7

    add-long/2addr v5, v7

    .line 490
    div-long v5, v5, p5

    mul-long v5, v5, p5

    add-long/2addr v3, v5

    :cond_c
    add-long/2addr v1, v3

    return-wide v1

    .line 496
    :cond_d
    invoke-virtual {v6}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v0

    add-long/2addr v0, v7

    return-wide v0
.end method

.method remove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;)V"
        }
    .end annotation

    .line 174
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "!map.contains(entry)"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 175
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "entry.isFree()"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 177
    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->internalRemove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    .line 179
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getEnd()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->makeFree(JJ)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object p1

    .line 180
    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->internalAdd(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    .line 181
    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->coalesce(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    return-void
.end method

.method size()J
    .locals 2

    .line 314
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size:J

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 572
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 574
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    invoke-virtual {p0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x1

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    .line 578
    :cond_0
    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 581
    :goto_1
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 582
    const-string v3, " - "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 583
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getEnd()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 584
    const-string v3, ": "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 585
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 587
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method truncate()V
    .locals 4

    .line 293
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    return-void

    .line 300
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->last()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const/4 v1, 0x0

    .line 301
    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "last == null"

    invoke-static {v0, v2, v1}, Lcom/google/common/base/Verify;->verifyNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 303
    invoke-direct {p0, v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->internalRemove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    .line 304
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size:J

    :cond_1
    return-void
.end method

.method usedSize()J
    .locals 5

    .line 323
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    return-wide v2

    .line 331
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->map:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->last()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 332
    const-string v1, "last == null"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v3}, Lcom/google/common/base/Verify;->verifyNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 333
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 334
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v0

    return-wide v0

    .line 336
    :cond_1
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getEnd()J

    move-result-wide v0

    iget-wide v3, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size:J

    cmp-long v0, v0, v3

    if-nez v0, :cond_2

    const/4 v2, 0x1

    :cond_2
    invoke-static {v2}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 337
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size:J

    return-wide v0
.end method
