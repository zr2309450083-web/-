.class Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource$1;
.super Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;
.source "SwitchableDelegateCloseableByteSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->openStream()Ljava/io/InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;


# direct methods
.method constructor <init>(Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;Ljava/io/InputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource$1;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;

    invoke-direct {p0, p2}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;-><init>(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource$1;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;

    monitor-enter v0

    .line 65
    :try_start_0
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource$1;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;

    invoke-static {v1}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->-$$Nest$fgetnonClosedStreams(Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 66
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    invoke-super {p0}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;->close()V

    return-void

    :catchall_0
    move-exception p0

    .line 66
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
