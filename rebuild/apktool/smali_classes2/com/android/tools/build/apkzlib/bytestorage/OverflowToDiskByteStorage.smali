.class public Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;
.super Ljava/lang/Object;
.source "OverflowToDiskByteStorage.java"

# interfaces
.implements Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;


# static fields
.field private static final DEFAULT_MEMORY_CACHE_BYTES:J = 0x3200000L


# instance fields
.field final diskStorage:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;

.field private maxBytesUsed:J

.field private final memoryCacheSize:J

.field private final memorySourcesTracker:Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/build/apkzlib/bytestorage/LruTracker<",
            "Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;",
            ">;"
        }
    .end annotation
.end field

.field private final memoryStorage:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;


# direct methods
.method static bridge synthetic -$$Nest$fgetmemorySourcesTracker(Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;)Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;
    .locals 0

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->memorySourcesTracker:Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcheckMaxUsage(Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->checkMaxUsage()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreviewSources(Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->reviewSources()V

    return-void
.end method

.method public constructor <init>(JLcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;-><init>()V

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->memoryStorage:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

    .line 70
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;

    invoke-direct {v0, p3}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;-><init>(Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;)V

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->diskStorage:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;

    .line 71
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->memoryCacheSize:J

    .line 72
    new-instance p1, Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;

    invoke-direct {p1}, Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;-><init>()V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->memorySourcesTracker:Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/32 v0, 0x3200000

    .line 52
    invoke-direct {p0, v0, v1, p1}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;-><init>(JLcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;)V

    return-void
.end method

.method private declared-synchronized checkMaxUsage()V
    .locals 4

    monitor-enter p0

    .line 125
    :try_start_0
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->getBytesUsed()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->maxBytesUsed:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 126
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->getBytesUsed()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->maxBytesUsed:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 128
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private declared-synchronized reviewSources()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 133
    :cond_0
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->memoryStorage:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->getBytesUsed()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->memoryCacheSize:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    .line 134
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->memorySourcesTracker:Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;->last()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;

    if-eqz v0, :cond_0

    .line 137
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->diskStorage:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;

    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;->move(Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 140
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->memoryStorage:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->close()V

    .line 165
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->diskStorage:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->close()V

    return-void
.end method

.method public fromSource(Lcom/google/common/io/ByteSource;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->memoryStorage:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

    .line 107
    invoke-virtual {v1, p1}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->fromSource(Lcom/google/common/io/ByteSource;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p1

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->memorySourcesTracker:Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;

    invoke-direct {v0, p1, v1}, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;-><init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;)V

    .line 108
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->checkMaxUsage()V

    .line 109
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->reviewSources()V

    return-object v0
.end method

.method public fromStream(Ljava/io/InputStream;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->memoryStorage:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

    .line 78
    invoke-virtual {v1, p1}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->fromStream(Ljava/io/InputStream;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p1

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->memorySourcesTracker:Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;

    invoke-direct {v0, p1, v1}, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;-><init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;)V

    .line 79
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->checkMaxUsage()V

    .line 80
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->reviewSources()V

    return-object v0
.end method

.method public declared-synchronized getBytesUsed()J
    .locals 4

    monitor-enter p0

    .line 115
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->memoryStorage:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->getBytesUsed()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->diskStorage:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->getBytesUsed()J

    move-result-wide v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-long/2addr v0, v2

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

.method public getDiskBytesUsed()J
    .locals 2

    .line 154
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->diskStorage:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->getBytesUsed()J

    move-result-wide v0

    return-wide v0
.end method

.method public declared-synchronized getMaxBytesUsed()J
    .locals 2

    monitor-enter p0

    .line 120
    :try_start_0
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->maxBytesUsed:J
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

.method public getMaxDiskBytesUsed()J
    .locals 2

    .line 159
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->diskStorage:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->getMaxBytesUsed()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMaxMemoryBytesUsed()J
    .locals 2

    .line 149
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->memoryStorage:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->getMaxBytesUsed()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMemoryBytesUsed()J
    .locals 2

    .line 144
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->memoryStorage:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->getBytesUsed()J

    move-result-wide v0

    return-wide v0
.end method

.method public makeBuilder()Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->memoryStorage:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->makeBuilder()Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;

    move-result-object v0

    .line 87
    new-instance v1, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage$1;

    invoke-direct {v1, p0, v0}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage$1;-><init>(Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;)V

    return-object v1
.end method
