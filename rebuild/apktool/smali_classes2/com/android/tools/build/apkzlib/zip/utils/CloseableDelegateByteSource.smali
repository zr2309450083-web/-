.class public Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;
.super Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
.source "CloseableDelegateByteSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource$ByteSourceDisposedException;
    }
.end annotation


# instance fields
.field private inner:Lcom/google/common/io/ByteSource;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final mSize:J


# direct methods
.method public constructor <init>(Lcom/google/common/io/ByteSource;J)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->inner:Lcom/google/common/io/ByteSource;

    .line 52
    iput-wide p2, p0, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->mSize:J

    return-void
.end method

.method private declared-synchronized get()Lcom/google/common/io/ByteSource;
    .locals 2

    monitor-enter p0

    .line 62
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->inner:Lcom/google/common/io/ByteSource;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 66
    monitor-exit p0

    return-object v0

    .line 63
    :cond_0
    :try_start_1
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource$ByteSourceDisposedException;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource$ByteSourceDisposedException;-><init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource-IA;)V

    throw v0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method public asCharSource(Ljava/nio/charset/Charset;)Lcom/google/common/io/CharSource;
    .locals 0

    .line 91
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->get()Lcom/google/common/io/ByteSource;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/google/common/io/ByteSource;->asCharSource(Ljava/nio/charset/Charset;)Lcom/google/common/io/CharSource;

    move-result-object p0

    return-object p0
.end method

.method public contentEquals(Lcom/google/common/io/ByteSource;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->get()Lcom/google/common/io/ByteSource;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/google/common/io/ByteSource;->contentEquals(Lcom/google/common/io/ByteSource;)Z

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
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->get()Lcom/google/common/io/ByteSource;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/google/common/io/ByteSource;->copyTo(Lcom/google/common/io/ByteSink;)J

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
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->get()Lcom/google/common/io/ByteSource;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/google/common/io/ByteSource;->copyTo(Ljava/io/OutputStream;)J

    move-result-wide p0

    return-wide p0
.end method

.method public hash(Lcom/google/common/hash/HashFunction;)Lcom/google/common/hash/HashCode;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->get()Lcom/google/common/io/ByteSource;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/google/common/io/ByteSource;->hash(Lcom/google/common/hash/HashFunction;)Lcom/google/common/hash/HashCode;

    move-result-object p0

    return-object p0
.end method

.method protected declared-synchronized innerClose()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 72
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->inner:Lcom/google/common/io/ByteSource;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 73
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 76
    :try_start_1
    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->inner:Lcom/google/common/io/ByteSource;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 77
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public isEmpty()Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->get()Lcom/google/common/io/ByteSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/common/io/ByteSource;->isEmpty()Z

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

    .line 96
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->get()Lcom/google/common/io/ByteSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/common/io/ByteSource;->openBufferedStream()Ljava/io/InputStream;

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
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->get()Lcom/google/common/io/ByteSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/common/io/ByteSource;->openStream()Ljava/io/InputStream;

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
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->get()Lcom/google/common/io/ByteSource;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/google/common/io/ByteSource;->read(Lcom/google/common/io/ByteProcessor;)Ljava/lang/Object;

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
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->get()Lcom/google/common/io/ByteSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/common/io/ByteSource;->read()[B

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
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->get()Lcom/google/common/io/ByteSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/common/io/ByteSource;->size()J

    move-result-wide v0

    return-wide v0
.end method

.method public sizeNoException()J
    .locals 2

    .line 86
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->mSize:J

    return-wide v0
.end method

.method public slice(JJ)Lcom/google/common/io/ByteSource;
    .locals 0

    .line 101
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->get()Lcom/google/common/io/ByteSource;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/google/common/io/ByteSource;->slice(JJ)Lcom/google/common/io/ByteSource;

    move-result-object p0

    return-object p0
.end method
