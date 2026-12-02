.class public Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;
.super Ljava/lang/Object;
.source "TemporaryDirectoryStorage.java"

# interfaces
.implements Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;


# instance fields
.field private bytesUsed:J

.field private maxBytesUsed:J

.field final temporaryDirectory:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;


# direct methods
.method public static synthetic $r8$lambda$I1FjDDxsCSxA2Vq7NUV9d7cjZbs(Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->lambda$fromStream$0(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mincrementBytesUsed(Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->incrementBytesUsed(J)V

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    invoke-interface {p1}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;->make()Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->temporaryDirectory:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;

    return-void
.end method

.method private declared-synchronized incrementBytesUsed(J)V
    .locals 2

    monitor-enter p0

    .line 92
    :try_start_0
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->bytesUsed:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->bytesUsed:J

    .line 93
    iget-wide p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->maxBytesUsed:J

    cmp-long p1, v0, p1

    if-lez p1, :cond_0

    .line 94
    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->maxBytesUsed:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 96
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

.method private synthetic lambda$fromStream$0(J)V
    .locals 0

    neg-long p1, p1

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->incrementBytesUsed(J)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->temporaryDirectory:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;

    invoke-interface {p0}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;->close()V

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

    .line 76
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->fromStream(Ljava/io/InputStream;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    .line 77
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_0
    return-object p0

    :catchall_0
    move-exception p0

    if-eqz p1, :cond_1

    .line 75
    :try_start_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p0
.end method

.method public fromStream(Ljava/io/InputStream;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->temporaryDirectory:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;

    invoke-interface {v0}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;->newFile()Ljava/io/File;

    move-result-object v0

    .line 43
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 44
    :try_start_0
    invoke-static {p1, v1}, Lcom/google/common/io/ByteStreams;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 47
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 48
    invoke-direct {p0, v1, v2}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->incrementBytesUsed(J)V

    .line 49
    new-instance p1, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFileCloseableByteSource;

    new-instance v3, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v1, v2}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;J)V

    invoke-direct {p1, v0, v3}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFileCloseableByteSource;-><init>(Ljava/io/File;Ljava/lang/Runnable;)V

    return-object p1

    :catchall_0
    move-exception p0

    .line 43
    :try_start_1
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method public declared-synchronized getBytesUsed()J
    .locals 2

    monitor-enter p0

    .line 82
    :try_start_0
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->bytesUsed:J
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

    .line 87
    :try_start_0
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->maxBytesUsed:J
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

    .line 54
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->temporaryDirectory:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;

    invoke-interface {v0}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;->newFile()Ljava/io/File;

    move-result-object v0

    .line 55
    new-instance v1, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1;

    invoke-direct {v1, p0, v0}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1;-><init>(Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;Ljava/io/File;)V

    return-object v1
.end method
