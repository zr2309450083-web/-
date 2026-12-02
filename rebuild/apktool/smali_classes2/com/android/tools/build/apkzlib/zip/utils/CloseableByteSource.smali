.class public abstract Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
.super Lcom/google/common/io/ByteSource;
.source "CloseableByteSource.java"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field private closed:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Lcom/google/common/io/ByteSource;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->closed:Z

    return-void
.end method


# virtual methods
.method public final declared-synchronized close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 41
    :try_start_0
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_0

    .line 42
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 46
    :try_start_1
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->innerClose()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 48
    :try_start_2
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->closed:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 50
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v1

    .line 48
    :try_start_3
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->closed:Z

    .line 49
    throw v1

    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method protected abstract innerClose()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
