.class public abstract Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;
.super Ljava/lang/Object;
.source "ExecutorCompressor.java"

# interfaces
.implements Lcom/android/tools/build/apkzlib/zip/Compressor;


# instance fields
.field private final executor:Ljava/util/concurrent/Executor;


# direct methods
.method public static synthetic $r8$lambda$jSl86KB-xUzpxlEb8cG4orVCQco(Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;Lcom/google/common/util/concurrent/SettableFuture;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;->lambda$compress$0(Lcom/google/common/util/concurrent/SettableFuture;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/Executor;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;->executor:Ljava/util/concurrent/Executor;

    return-void
.end method

.method private synthetic lambda$compress$0(Lcom/google/common/util/concurrent/SettableFuture;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V
    .locals 0

    .line 52
    :try_start_0
    invoke-virtual {p0, p2, p3}, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;->immediateCompress(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)Lcom/android/tools/build/apkzlib/zip/CompressionResult;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/google/common/util/concurrent/SettableFuture;->set(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 54
    invoke-virtual {p1, p0}, Lcom/google/common/util/concurrent/SettableFuture;->setException(Ljava/lang/Throwable;)Z

    :goto_0
    return-void
.end method


# virtual methods
.method public compress(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;",
            "Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;",
            ")",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Lcom/android/tools/build/apkzlib/zip/CompressionResult;",
            ">;"
        }
    .end annotation

    .line 48
    invoke-static {}, Lcom/google/common/util/concurrent/SettableFuture;->create()Lcom/google/common/util/concurrent/SettableFuture;

    move-result-object v0

    .line 49
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;->executor:Ljava/util/concurrent/Executor;

    new-instance v2, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, p1, p2}, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;Lcom/google/common/util/concurrent/SettableFuture;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-object v0
.end method

.method protected abstract immediateCompress(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)Lcom/android/tools/build/apkzlib/zip/CompressionResult;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method
