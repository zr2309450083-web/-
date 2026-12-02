.class Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;
.super Ljava/io/InputStream;
.source "SwitchableDelegateInputStream.java"


# instance fields
.field private currentOffset:J

.field private delegate:Ljava/io/InputStream;

.field endOfStreamReached:Z

.field private needsSkipping:J


# direct methods
.method constructor <init>(Ljava/io/InputStream;)V
    .locals 2

    .line 40
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->delegate:Ljava/io/InputStream;

    const-wide/16 v0, 0x0

    .line 42
    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->currentOffset:J

    const/4 p1, 0x0

    .line 43
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->endOfStreamReached:Z

    .line 44
    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->needsSkipping:J

    return-void
.end method

.method private increaseOffset(I)I
    .locals 2

    int-to-long v0, p1

    .line 64
    invoke-direct {p0, v0, v1}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->increaseOffset(J)J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method private increaseOffset(J)J
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_0

    .line 74
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->currentOffset:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->currentOffset:J

    :cond_0
    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 78
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->endOfStreamReached:Z

    :cond_1
    return-wide p1
.end method

.method private skipDataIfNeeded()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    :goto_0
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->needsSkipping:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    .line 53
    iget-object v4, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->delegate:Ljava/io/InputStream;

    invoke-virtual {v4, v0, v1}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 58
    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->needsSkipping:J

    sub-long/2addr v2, v0

    iput-wide v2, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->needsSkipping:J

    goto :goto_0

    .line 55
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Skipping InputStream after switching failed"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    return-void
.end method


# virtual methods
.method public declared-synchronized available()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 133
    :try_start_0
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->endOfStreamReached:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 134
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    .line 137
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->skipDataIfNeeded()V

    .line 138
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->delegate:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public declared-synchronized close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x1

    .line 143
    :try_start_0
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->endOfStreamReached:Z

    .line 144
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->delegate:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 145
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

.method public mark(I)V
    .locals 0

    return-void
.end method

.method public markSupported()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public declared-synchronized read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 106
    :try_start_0
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->endOfStreamReached:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 107
    monitor-exit p0

    return v1

    .line 110
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->skipDataIfNeeded()V

    .line 111
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->delegate:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    .line 113
    iput-boolean v2, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->endOfStreamReached:Z

    goto :goto_0

    .line 115
    :cond_1
    invoke-direct {p0, v2}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->increaseOffset(I)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 118
    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public declared-synchronized read([B)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 86
    :try_start_0
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->endOfStreamReached:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 87
    monitor-exit p0

    const/4 p0, -0x1

    return p0

    .line 90
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->skipDataIfNeeded()V

    .line 91
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->delegate:Ljava/io/InputStream;

    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->increaseOffset(I)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized read([BII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 96
    :try_start_0
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->endOfStreamReached:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 97
    monitor-exit p0

    const/4 p0, -0x1

    return p0

    .line 100
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->skipDataIfNeeded()V

    .line 101
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->delegate:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->increaseOffset(I)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public reset()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 154
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Mark not supported"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public declared-synchronized skip(J)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 123
    :try_start_0
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->endOfStreamReached:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 124
    monitor-exit p0

    const-wide/16 p0, 0x0

    return-wide p0

    .line 127
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->skipDataIfNeeded()V

    .line 128
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->delegate:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide p1

    invoke-direct {p0, p1, p2}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->increaseOffset(J)J

    move-result-wide p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-wide p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method declared-synchronized switchStream(Ljava/io/InputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 172
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->delegate:Ljava/io/InputStream;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-ne p1, v0, :cond_0

    .line 173
    monitor-exit p0

    return-void

    .line 177
    :cond_0
    :try_start_1
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->delegate:Ljava/io/InputStream;

    .line 178
    iget-wide v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->currentOffset:J

    iput-wide v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->needsSkipping:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    .line 179
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 180
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    if-eqz v0, :cond_2

    .line 176
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw p1

    :catchall_2
    move-exception p1

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw p1
.end method
