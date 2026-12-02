.class Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;
.super Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;
.source "LruTrackedCloseableByteSource.java"


# instance fields
.field private closed:Z

.field private final tracker:Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/build/apkzlib/bytestorage/LruTracker<",
            "Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;",
            ">;"
        }
    .end annotation
.end field

.field private tracking:Z


# direct methods
.method constructor <init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;",
            "Lcom/android/tools/build/apkzlib/bytestorage/LruTracker<",
            "Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;-><init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)V

    .line 32
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;->tracker:Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;

    .line 33
    invoke-virtual {p2, p0}, Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;->track(Ljava/lang/Object;)V

    const/4 p1, 0x1

    .line 34
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;->tracking:Z

    const/4 p1, 0x0

    .line 35
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;->closed:Z

    return-void
.end method

.method private declared-synchronized untrack()V
    .locals 1

    monitor-enter p0

    .line 61
    :try_start_0
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;->tracking:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 62
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;->tracking:Z

    .line 63
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;->tracker:Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;

    invoke-virtual {v0, p0}, Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;->untrack(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 65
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


# virtual methods
.method protected declared-synchronized innerClose()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x1

    .line 50
    :try_start_0
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;->closed:Z

    .line 52
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;->untrack()V

    .line 53
    invoke-super {p0}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->innerClose()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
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

.method declared-synchronized move(Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 72
    :try_start_0
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 73
    monitor-exit p0

    return-void

    .line 76
    :cond_0
    :try_start_1
    invoke-interface {p1, p0}, Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;->fromSource(Lcom/google/common/io/ByteSource;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p1

    .line 77
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;->untrack()V

    .line 78
    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;->switchSource(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 79
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized openStream()Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 40
    :try_start_0
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;->closed:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 41
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;->tracking:Z

    if-eqz v0, :cond_0

    .line 42
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;->tracker:Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;

    invoke-virtual {v0, p0}, Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;->access(Ljava/lang/Object;)V

    .line 45
    :cond_0
    invoke-super {p0}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->openStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
