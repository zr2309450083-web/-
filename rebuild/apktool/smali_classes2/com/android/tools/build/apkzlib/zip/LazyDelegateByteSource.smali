.class public Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;
.super Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
.source "LazyDelegateByteSource.java"


# instance fields
.field private final delegate:Lcom/google/common/util/concurrent/ListenableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/google/common/util/concurrent/ListenableFuture;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;",
            ">;)V"
        }
    .end annotation

    .line 47
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;->delegate:Lcom/google/common/util/concurrent/ListenableFuture;

    return-void
.end method

.method private get()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    :try_start_0
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;->delegate:Lcom/google/common/util/concurrent/ListenableFuture;

    invoke-interface {p0}, Lcom/google/common/util/concurrent/ListenableFuture;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    if-eqz p0, :cond_0

    return-object p0

    .line 70
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Delegate byte source computation resulted in null."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    .line 77
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Failed to compute byte source."

    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p0

    .line 75
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Interrupted while waiting for byte source computation."

    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public asCharSource(Ljava/nio/charset/Charset;)Lcom/google/common/io/CharSource;
    .locals 0

    .line 84
    :try_start_0
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;->get()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->asCharSource(Ljava/nio/charset/Charset;)Lcom/google/common/io/CharSource;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 86
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public contentEquals(Lcom/google/common/io/ByteSource;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;->get()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->contentEquals(Lcom/google/common/io/ByteSource;)Z

    move-result p0

    return p0
.end method

.method public copyTo(Lcom/google/common/io/ByteSink;)J
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 121
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;->get()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->copyTo(Lcom/google/common/io/ByteSink;)J

    move-result-wide p0

    return-wide p0
.end method

.method public copyTo(Ljava/io/OutputStream;)J
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;->get()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->copyTo(Ljava/io/OutputStream;)J

    move-result-wide p0

    return-wide p0
.end method

.method public getDelegate()Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;",
            ">;"
        }
    .end annotation

    .line 57
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;->delegate:Lcom/google/common/util/concurrent/ListenableFuture;

    return-object p0
.end method

.method public hash(Lcom/google/common/hash/HashFunction;)Lcom/google/common/hash/HashCode;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;->get()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->hash(Lcom/google/common/hash/HashFunction;)Lcom/google/common/hash/HashCode;

    move-result-object p0

    return-object p0
.end method

.method public innerClose()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 151
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;->get()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->close()V

    return-void
.end method

.method public isEmpty()Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;->get()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public openBufferedStream()Ljava/io/InputStream;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;->get()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->openBufferedStream()Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public openStream()Ljava/io/InputStream;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;->get()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->openStream()Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public read(Lcom/google/common/io/ByteProcessor;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/common/io/ByteProcessor<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;->get()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->read(Lcom/google/common/io/ByteProcessor;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public read()[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;->get()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->read()[B

    move-result-object p0

    return-object p0
.end method

.method public size()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;->get()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->size()J

    move-result-wide v0

    return-wide v0
.end method

.method public slice(JJ)Lcom/google/common/io/ByteSource;
    .locals 0

    .line 98
    :try_start_0
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;->get()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->slice(JJ)Lcom/google/common/io/ByteSource;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 100
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method
