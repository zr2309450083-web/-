.class public Lcom/android/tools/build/apkzlib/zip/compress/BestAndDefaultDeflateExecutorCompressor;
.super Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;
.source "BestAndDefaultDeflateExecutorCompressor.java"


# instance fields
.field private final bestDeflater:Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;

.field private final defaultDeflater:Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;

.field private final minRatio:D


# direct methods
.method public constructor <init>(Ljava/util/concurrent/Executor;D)V
    .locals 5

    .line 55
    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;-><init>(Ljava/util/concurrent/Executor;)V

    const-wide/16 v0, 0x0

    cmpl-double v0, p2, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 57
    :goto_0
    const-string v3, "minRatio < 0.0"

    invoke-static {v0, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    cmpg-double v0, p2, v3

    if-gtz v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    .line 58
    :goto_1
    const-string v0, "minRatio > 1.0"

    invoke-static {v1, v0}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 60
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;

    const/4 v1, -0x1

    invoke-direct {v0, p1, v1}, Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;-><init>(Ljava/util/concurrent/Executor;I)V

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/compress/BestAndDefaultDeflateExecutorCompressor;->defaultDeflater:Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;

    .line 61
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;

    const/16 v1, 0x9

    invoke-direct {v0, p1, v1}, Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;-><init>(Ljava/util/concurrent/Executor;I)V

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/compress/BestAndDefaultDeflateExecutorCompressor;->bestDeflater:Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;

    .line 62
    iput-wide p2, p0, Lcom/android/tools/build/apkzlib/zip/compress/BestAndDefaultDeflateExecutorCompressor;->minRatio:D

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/Executor;Lcom/android/tools/build/apkzlib/zip/utils/ByteTracker;D)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 68
    invoke-direct {p0, p1, p3, p4}, Lcom/android/tools/build/apkzlib/zip/compress/BestAndDefaultDeflateExecutorCompressor;-><init>(Ljava/util/concurrent/Executor;D)V

    return-void
.end method


# virtual methods
.method protected immediateCompress(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)Lcom/android/tools/build/apkzlib/zip/CompressionResult;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/compress/BestAndDefaultDeflateExecutorCompressor;->defaultDeflater:Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;

    invoke-virtual {v0, p1, p2}, Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;->immediateCompress(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)Lcom/android/tools/build/apkzlib/zip/CompressionResult;

    move-result-object v0

    .line 75
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/compress/BestAndDefaultDeflateExecutorCompressor;->bestDeflater:Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;

    invoke-virtual {v1, p1, p2}, Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;->immediateCompress(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)Lcom/android/tools/build/apkzlib/zip/CompressionResult;

    move-result-object p1

    .line 77
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CompressionResult;->getSize()J

    move-result-wide v1

    long-to-double v1, v1

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CompressionResult;->getSize()J

    move-result-wide v3

    long-to-double v3, v3

    div-double/2addr v1, v3

    .line 78
    iget-wide v3, p0, Lcom/android/tools/build/apkzlib/zip/compress/BestAndDefaultDeflateExecutorCompressor;->minRatio:D

    cmpl-double p0, v1, v3

    if-ltz p0, :cond_0

    return-object v0

    :cond_0
    return-object p1
.end method
