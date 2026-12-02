.class public Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;
.super Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;
.source "DeflateExecutionCompressor.java"


# instance fields
.field private final level:I


# direct methods
.method public constructor <init>(Ljava/util/concurrent/Executor;I)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;-><init>(Ljava/util/concurrent/Executor;)V

    .line 46
    iput p2, p0, Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;->level:I

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/Executor;Lcom/android/tools/build/apkzlib/zip/utils/ByteTracker;I)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 51
    invoke-direct {p0, p1, p3}, Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;-><init>(Ljava/util/concurrent/Executor;I)V

    return-void
.end method


# virtual methods
.method protected immediateCompress(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)Lcom/android/tools/build/apkzlib/zip/CompressionResult;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 57
    new-instance v0, Ljava/util/zip/Deflater;

    iget p0, p0, Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;->level:I

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Ljava/util/zip/Deflater;-><init>(IZ)V

    .line 58
    invoke-interface {p2}, Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;->makeBuilder()Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;

    move-result-object p0

    .line 60
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->openBufferedStream()Ljava/io/InputStream;

    move-result-object p2

    .line 61
    :try_start_0
    new-instance v1, Ljava/util/zip/DeflaterOutputStream;

    invoke-direct {v1, p0, v0}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Deflater;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 62
    :try_start_1
    invoke-static {p2, v1}, Lcom/google/common/io/ByteStreams;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 63
    :try_start_2
    invoke-virtual {v1}, Ljava/util/zip/DeflaterOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 65
    :cond_0
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;->build()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    .line 66
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->size()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->size()J

    move-result-wide v2

    cmp-long p2, v0, v2

    if-ltz p2, :cond_1

    .line 67
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->close()V

    .line 68
    new-instance p0, Lcom/android/tools/build/apkzlib/zip/CompressionResult;

    sget-object p2, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->STORE:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->size()J

    move-result-wide v0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/tools/build/apkzlib/zip/CompressionResult;-><init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/zip/CompressionMethod;J)V

    return-object p0

    .line 70
    :cond_1
    new-instance p1, Lcom/android/tools/build/apkzlib/zip/CompressionResult;

    sget-object p2, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->DEFLATE:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->size()J

    move-result-wide v0

    invoke-direct {p1, p0, p2, v0, v1}, Lcom/android/tools/build/apkzlib/zip/CompressionResult;-><init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/zip/CompressionMethod;J)V

    return-object p1

    :catchall_0
    move-exception p0

    .line 60
    :try_start_3
    invoke-virtual {v1}, Ljava/util/zip/DeflaterOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    if-eqz p2, :cond_2

    :try_start_5
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p0
.end method
