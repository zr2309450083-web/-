.class Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;
.super Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
.source "SwitchableDelegateCloseableByteSource.java"


# instance fields
.field private closed:Z

.field private delegate:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

.field private final nonClosedStreams:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetnonClosedStreams(Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->nonClosedStreams:Ljava/util/List;

    return-object p0
.end method

.method constructor <init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->delegate:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    .line 34
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->nonClosedStreams:Ljava/util/List;

    return-void
.end method

.method static synthetic lambda$switchSource$0(Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;Ljava/io/InputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->switchStream(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method protected declared-synchronized innerClose()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x1

    .line 39
    :try_start_0
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->closed:Z

    .line 41
    invoke-static {}, Lcom/google/common/io/Closer;->create()Lcom/google/common/io/Closer;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 42
    :try_start_1
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->nonClosedStreams:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;

    .line 43
    invoke-virtual {v0, v2}, Lcom/google/common/io/Closer;->register(Ljava/io/Closeable;)Ljava/io/Closeable;

    goto :goto_0

    .line 46
    :cond_0
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->nonClosedStreams:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    .line 47
    :try_start_2
    invoke-virtual {v0}, Lcom/google/common/io/Closer;->close()V

    .line 49
    :cond_1
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->delegate:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 50
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v1

    if-eqz v0, :cond_2

    .line 41
    :try_start_3
    invoke-virtual {v0}, Lcom/google/common/io/Closer;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v1

    :catchall_2
    move-exception v0

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw v0
.end method

.method public declared-synchronized openStream()Ljava/io/InputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 54
    :try_start_0
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource$1;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->delegate:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    .line 55
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->openStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource$1;-><init>(Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;Ljava/io/InputStream;)V

    .line 72
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->nonClosedStreams:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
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

.method declared-synchronized switchSource(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 90
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->delegate:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-ne p1, v0, :cond_0

    .line 91
    monitor-exit p0

    return-void

    .line 94
    :cond_0
    :try_start_1
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->closed:Z

    if-eqz v0, :cond_1

    .line 95
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 96
    monitor-exit p0

    return-void

    .line 99
    :cond_1
    :try_start_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 100
    :goto_0
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->nonClosedStreams:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 101
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->openStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 104
    :cond_2
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->delegate:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    .line 105
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->delegate:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    .line 112
    invoke-static {}, Lcom/google/common/io/Closer;->create()Lcom/google/common/io/Closer;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 113
    :goto_1
    :try_start_3
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->nonClosedStreams:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 114
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->nonClosedStreams:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;

    .line 115
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/InputStream;

    .line 116
    new-instance v5, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource$$ExternalSyntheticLambda0;

    invoke-direct {v5, v3, v4}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;Ljava/io/InputStream;)V

    invoke-virtual {p1, v5}, Lcom/google/common/io/Closer;->register(Ljava/io/Closeable;)Ljava/io/Closeable;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 119
    :cond_3
    invoke-virtual {p1, v2}, Lcom/google/common/io/Closer;->register(Ljava/io/Closeable;)Ljava/io/Closeable;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz p1, :cond_4

    .line 120
    :try_start_4
    invoke-virtual {p1}, Lcom/google/common/io/Closer;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 121
    :cond_4
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    if-eqz p1, :cond_5

    .line 112
    :try_start_5
    invoke-virtual {p1}, Lcom/google/common/io/Closer;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    throw v0

    :catchall_2
    move-exception p1

    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw p1
.end method
