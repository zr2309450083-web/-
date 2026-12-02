.class public Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;
.super Ljava/lang/Object;
.source "ChunkBasedByteStorage.java"

# interfaces
.implements Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;


# static fields
.field private static final DEFAULT_CHUNK_SIZE_BYTES:J = 0xa00000L


# instance fields
.field private final delegate:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

.field private final maxChunkSize:J


# direct methods
.method static bridge synthetic -$$Nest$fgetdelegate(Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;)Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;
    .locals 0

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;->delegate:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmaxChunkSize(Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;)J
    .locals 2

    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;->maxChunkSize:J

    return-wide v0
.end method

.method constructor <init>(JLcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;->maxChunkSize:J

    .line 42
    iput-object p3, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;->delegate:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    return-void
.end method

.method constructor <init>(Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V
    .locals 2

    const-wide/32 v0, 0xa00000

    .line 33
    invoke-direct {p0, v0, v1, p1}, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;-><init>(JLcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V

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

    .line 141
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;->delegate:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    invoke-interface {p0}, Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;->close()V

    return-void
.end method

.method public fromSource(Lcom/google/common/io/ByteSource;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 118
    invoke-virtual {p1}, Lcom/google/common/io/ByteSource;->size()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    :goto_0
    cmp-long v5, v3, v1

    if-gez v5, :cond_0

    sub-long v5, v1, v3

    .line 121
    iget-wide v7, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;->maxChunkSize:J

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    .line 122
    iget-object v7, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;->delegate:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    invoke-virtual {p1, v3, v4, v5, v6}, Lcom/google/common/io/ByteSource;->slice(JJ)Lcom/google/common/io/ByteSource;

    move-result-object v8

    invoke-interface {v7, v8}, Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;->fromSource(Lcom/google/common/io/ByteSource;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-long/2addr v3, v5

    goto :goto_0

    .line 126
    :cond_0
    new-instance p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedCloseableByteSource;

    invoke-direct {p0, v0}, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedCloseableByteSource;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method public fromStream(Ljava/io/InputStream;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 55
    :cond_0
    new-instance v1, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;->maxChunkSize:J

    invoke-direct {v1, p1, v2, v3}, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;-><init>(Ljava/io/InputStream;J)V

    .line 56
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;->delegate:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    invoke-interface {v2, v1}, Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;->fromStream(Ljava/io/InputStream;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 57
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;->isInputFinished()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 62
    new-instance p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedCloseableByteSource;

    invoke-direct {p0, v0}, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedCloseableByteSource;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method public getBytesUsed()J
    .locals 2

    .line 131
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;->delegate:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    invoke-interface {p0}, Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;->getBytesUsed()J

    move-result-wide v0

    return-wide v0
.end method

.method public getDelegate()Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;->delegate:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    return-object p0
.end method

.method public getMaxBytesUsed()J
    .locals 2

    .line 136
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;->delegate:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    invoke-interface {p0}, Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;->getMaxBytesUsed()J

    move-result-wide v0

    return-wide v0
.end method

.method public makeBuilder()Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;-><init>(Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;)V

    return-object v0
.end method
