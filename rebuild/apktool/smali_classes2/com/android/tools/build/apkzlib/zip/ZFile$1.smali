.class Lcom/android/tools/build/apkzlib/zip/ZFile$1;
.super Ljava/io/InputStream;
.source "ZFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/build/apkzlib/zip/ZFile;->directOpen(JJ)Ljava/io/InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private mCurr:J

.field final synthetic this$0:Lcom/android/tools/build/apkzlib/zip/ZFile;

.field final synthetic val$end:J

.field final synthetic val$start:J


# direct methods
.method constructor <init>(Lcom/android/tools/build/apkzlib/zip/ZFile;JJ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 924
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$1;->this$0:Lcom/android/tools/build/apkzlib/zip/ZFile;

    iput-wide p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$1;->val$start:J

    iput-wide p4, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$1;->val$end:J

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 925
    iput-wide p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$1;->mCurr:J

    return-void
.end method


# virtual methods
.method public read()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 929
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$1;->mCurr:J

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$1;->val$end:J

    cmp-long v2, v0, v2

    const/4 v3, -0x1

    if-nez v2, :cond_0

    return v3

    :cond_0
    const/4 v2, 0x1

    .line 933
    new-array v2, v2, [B

    .line 934
    iget-object v4, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$1;->this$0:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v4, v0, v1, v2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directRead(J[B)I

    move-result v0

    if-lez v0, :cond_1

    .line 936
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$1;->mCurr:J

    const-wide/16 v3, 0x1

    add-long/2addr v0, v3

    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$1;->mCurr:J

    const/4 p0, 0x0

    .line 937
    aget-byte p0, v2, p0

    return p0

    :cond_1
    return v3
.end method

.method public read([BII)I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 945
    const-string v0, "b == null"

    invoke-static {p1, v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 946
    :goto_0
    const-string v3, "off < 0"

    invoke-static {v2, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 947
    array-length v2, p1

    if-gt p2, v2, :cond_1

    move v2, v0

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    const-string v3, "off > b.length"

    invoke-static {v2, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    if-ltz p3, :cond_2

    move v2, v0

    goto :goto_2

    :cond_2
    move v2, v1

    .line 948
    :goto_2
    const-string v3, "len < 0"

    invoke-static {v2, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    add-int v2, p2, p3

    .line 949
    array-length v3, p1

    if-gt v2, v3, :cond_3

    goto :goto_3

    :cond_3
    move v0, v1

    :goto_3
    const-string v1, "off + len > b.length"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 951
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$1;->val$end:J

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$1;->mCurr:J

    sub-long/2addr v0, v2

    int-to-long v2, p3

    .line 952
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p3, v0, v2

    if-nez p3, :cond_4

    const/4 p0, -0x1

    return p0

    :cond_4
    const-wide/32 v2, 0x7fffffff

    cmp-long p3, v0, v2

    if-gtz p3, :cond_6

    .line 962
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$1;->this$0:Lcom/android/tools/build/apkzlib/zip/ZFile;

    iget-wide v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$1;->mCurr:J

    invoke-static {v0, v1}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v7

    move-object v5, p1

    move v6, p2

    invoke-virtual/range {v2 .. v7}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directRead(J[BII)I

    move-result p1

    if-lez p1, :cond_5

    .line 964
    iget-wide p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$1;->mCurr:J

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$1;->mCurr:J

    :cond_5
    return p1

    .line 959
    :cond_6
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Cannot read "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " bytes."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
