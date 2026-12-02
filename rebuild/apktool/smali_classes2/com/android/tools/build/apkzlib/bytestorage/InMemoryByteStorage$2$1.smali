.class Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2$1;
.super Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;
.source "InMemoryByteStorage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2;->doBuild()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2;

.field final synthetic val$data:[B


# direct methods
.method constructor <init>(Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2;Lcom/google/common/io/ByteSource;J[B)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 62
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2$1;->this$1:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2;

    iput-object p5, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2$1;->val$data:[B

    invoke-direct {p0, p2, p3, p4}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;-><init>(Lcom/google/common/io/ByteSource;J)V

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

    .line 65
    :try_start_0
    invoke-super {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;->innerClose()V

    .line 66
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2$1;->this$1:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2;

    iget-object v0, v0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2$1;->val$data:[B

    array-length v1, v1

    neg-int v1, v1

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->-$$Nest$mupdateUsage(Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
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
