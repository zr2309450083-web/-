.class public Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorageFactory;
.super Ljava/lang/Object;
.source "ChunkBasedByteStorageFactory.java"

# interfaces
.implements Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;


# instance fields
.field private final delegate:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;

.field private final maxChunkSize:Ljava/lang/Long;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;)V
    .locals 1

    const/4 v0, 0x0

    .line 20
    invoke-direct {p0, p1, v0}, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorageFactory;-><init>(Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;Ljava/lang/Long;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;Ljava/lang/Long;)V
    .locals 0
    .param p2    # Ljava/lang/Long;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorageFactory;->delegate:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;

    .line 29
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorageFactory;->maxChunkSize:Ljava/lang/Long;

    return-void
.end method


# virtual methods
.method public create()Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorageFactory;->maxChunkSize:Ljava/lang/Long;

    if-nez v0, :cond_0

    .line 35
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorageFactory;->delegate:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;

    invoke-interface {p0}, Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;->create()Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;-><init>(Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V

    return-object v0

    .line 37
    :cond_0
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorageFactory;->maxChunkSize:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorageFactory;->delegate:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;

    invoke-interface {p0}, Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;->create()Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;-><init>(JLcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V

    return-object v0
.end method
