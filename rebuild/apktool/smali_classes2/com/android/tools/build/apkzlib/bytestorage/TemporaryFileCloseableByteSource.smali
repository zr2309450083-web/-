.class Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFileCloseableByteSource;
.super Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;
.source "TemporaryFileCloseableByteSource.java"


# instance fields
.field private final closeCallback:Ljava/lang/Runnable;

.field private final temporaryFile:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;


# direct methods
.method constructor <init>(Ljava/io/File;Ljava/lang/Runnable;)V
    .locals 3

    .line 26
    invoke-static {p1}, Lcom/google/common/io/Files;->asByteSource(Ljava/io/File;)Lcom/google/common/io/ByteSource;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-direct {p0, v0, v1, v2}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;-><init>(Lcom/google/common/io/ByteSource;J)V

    .line 27
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;

    invoke-direct {v0, p1}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFileCloseableByteSource;->temporaryFile:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;

    .line 28
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFileCloseableByteSource;->closeCallback:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method protected declared-synchronized innerClose()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 33
    :try_start_0
    invoke-super {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->innerClose()V

    .line 34
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFileCloseableByteSource;->temporaryFile:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;->close()V

    .line 35
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFileCloseableByteSource;->closeCallback:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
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
