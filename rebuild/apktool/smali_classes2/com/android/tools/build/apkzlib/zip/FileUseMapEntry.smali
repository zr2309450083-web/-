.class Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;
.super Ljava/lang/Object;
.source "FileUseMapEntry.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final COMPARE_BY_SIZE:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;>;"
        }
    .end annotation
.end field

.field public static final COMPARE_BY_START:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "*>;>;"
        }
    .end annotation
.end field


# instance fields
.field private final end:J

.field private final start:J

.field private final store:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->COMPARE_BY_START:Ljava/util/Comparator;

    .line 43
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->COMPARE_BY_SIZE:Ljava/util/Comparator;

    return-void
.end method

.method private constructor <init>(JJLjava/lang/Object;)V
    .locals 4
    .param p5    # Ljava/lang/Object;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJTT;)V"
        }
    .end annotation

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 63
    :goto_0
    const-string v3, "start < 0"

    invoke-static {v0, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    cmp-long v0, p3, p1

    if-lez v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    .line 64
    :goto_1
    const-string v0, "end <= start"

    invoke-static {v1, v0}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 66
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->start:J

    .line 67
    iput-wide p3, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->end:J

    .line 68
    iput-object p5, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->store:Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$static$0(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)I
    .locals 2

    .line 40
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide p0

    sub-long/2addr v0, p0

    invoke-static {v0, v1}, Lcom/google/common/primitives/Ints;->saturatedCast(J)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$static$1(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)I
    .locals 2

    .line 44
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide p0

    sub-long/2addr v0, p0

    invoke-static {v0, v1}, Lcom/google/common/primitives/Ints;->saturatedCast(J)I

    move-result p0

    return p0
.end method

.method public static makeFree(JJ)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 79
    new-instance v6, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const/4 v5, 0x0

    move-object v0, v6

    move-wide v1, p0

    move-wide v3, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;-><init>(JJLjava/lang/Object;)V

    return-object v6
.end method

.method public static makeUsed(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(JJTT;)",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "TT;>;"
        }
    .end annotation

    .line 92
    const-string v0, "store == null"

    invoke-static {p4, v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-object v1, v0

    move-wide v2, p0

    move-wide v4, p2

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;-><init>(JJLjava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method getEnd()J
    .locals 2

    .line 112
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->end:J

    return-wide v0
.end method

.method getSize()J
    .locals 4

    .line 121
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->end:J

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->start:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method getStart()J
    .locals 2

    .line 103
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->start:J

    return-wide v0
.end method

.method getStore()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 140
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->store:Ljava/lang/Object;

    return-object p0
.end method

.method isFree()Z
    .locals 0

    .line 130
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->store:Ljava/lang/Object;

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 145
    invoke-static {p0}, Lcom/google/common/base/MoreObjects;->toStringHelper(Ljava/lang/Object;)Lcom/google/common/base/MoreObjects$ToStringHelper;

    move-result-object v0

    const-string v1, "start"

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->start:J

    .line 146
    invoke-virtual {v0, v1, v2, v3}, Lcom/google/common/base/MoreObjects$ToStringHelper;->add(Ljava/lang/String;J)Lcom/google/common/base/MoreObjects$ToStringHelper;

    move-result-object v0

    const-string v1, "end"

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->end:J

    .line 147
    invoke-virtual {v0, v1, v2, v3}, Lcom/google/common/base/MoreObjects$ToStringHelper;->add(Ljava/lang/String;J)Lcom/google/common/base/MoreObjects$ToStringHelper;

    move-result-object v0

    const-string v1, "store"

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->store:Ljava/lang/Object;

    .line 148
    invoke-virtual {v0, v1, p0}, Lcom/google/common/base/MoreObjects$ToStringHelper;->add(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/common/base/MoreObjects$ToStringHelper;

    move-result-object p0

    .line 149
    invoke-virtual {p0}, Lcom/google/common/base/MoreObjects$ToStringHelper;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
