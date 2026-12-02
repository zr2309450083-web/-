.class public Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;
.super Ljava/lang/Object;
.source "InMemoryByteStorage.java"

# interfaces
.implements Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;


# instance fields
.field private bytesUsed:J

.field private maxBytesUsed:J


# direct methods
.method static bridge synthetic -$$Nest$mupdateUsage(Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->updateUsage(J)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private declared-synchronized updateUsage(J)V
    .locals 2

    monitor-enter p0

    .line 84
    :try_start_0
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->bytesUsed:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->bytesUsed:J

    .line 85
    iget-wide p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->maxBytesUsed:J

    cmp-long p1, p1, v0

    if-gez p1, :cond_0

    .line 86
    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->maxBytesUsed:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public fromSource(Lcom/google/common/io/ByteSource;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    invoke-virtual {p1}, Lcom/google/common/io/ByteSource;->openStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->fromStream(Ljava/io/InputStream;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    return-object p0
.end method

.method public fromStream(Ljava/io/InputStream;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    invoke-static {p1}, Lcom/google/common/io/ByteStreams;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object p1

    .line 39
    array-length v0, p1

    int-to-long v0, v0

    invoke-direct {p0, v0, v1}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->updateUsage(J)V

    .line 40
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$1;

    invoke-static {p1}, Lcom/google/common/io/ByteSource;->wrap([B)Lcom/google/common/io/ByteSource;

    move-result-object v1

    array-length p1, p1

    int-to-long v2, p1

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$1;-><init>(Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;Lcom/google/common/io/ByteSource;J)V

    return-object v0
.end method

.method public declared-synchronized getBytesUsed()J
    .locals 2

    monitor-enter p0

    .line 92
    :try_start_0
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->bytesUsed:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized getMaxBytesUsed()J
    .locals 2

    monitor-enter p0

    .line 97
    :try_start_0
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->maxBytesUsed:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public makeBuilder()Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 52
    new-instance v1, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2;

    invoke-direct {v1, p0, v0}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2;-><init>(Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;Ljava/io/ByteArrayOutputStream;)V

    return-object v1
.end method
