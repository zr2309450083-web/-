.class Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$1;
.super Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;
.source "InMemoryByteStorage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->fromStream(Ljava/io/InputStream;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;


# direct methods
.method constructor <init>(Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;Lcom/google/common/io/ByteSource;J)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 40
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$1;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

    invoke-direct {p0, p2, p3, p4}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;-><init>(Lcom/google/common/io/ByteSource;J)V

    return-void
.end method


# virtual methods
.method public declared-synchronized innerClose()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 43
    :try_start_0
    invoke-super {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->innerClose()V

    .line 44
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$1;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$1;->sizeNoException()J

    move-result-wide v1

    neg-long v1, v1

    invoke-static {v0, v1, v2}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->-$$Nest$mupdateUsage(Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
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
