.class Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage$1;
.super Lcom/android/tools/build/apkzlib/bytestorage/AbstractCloseableByteSourceFromOutputStreamBuilder;
.source "OverflowToDiskByteStorage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->makeBuilder()Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;

.field final synthetic val$memBuilder:Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;


# direct methods
.method constructor <init>(Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage$1;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage$1;->val$memBuilder:Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/AbstractCloseableByteSourceFromOutputStreamBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method protected doBuild()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 95
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage$1;->val$memBuilder:Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;

    .line 96
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;->build()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object v1

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage$1;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;

    invoke-static {v2}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->-$$Nest$fgetmemorySourcesTracker(Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;)Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/android/tools/build/apkzlib/bytestorage/LruTrackedCloseableByteSource;-><init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/LruTracker;)V

    .line 97
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage$1;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;

    invoke-static {v1}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->-$$Nest$mcheckMaxUsage(Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;)V

    .line 98
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage$1;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;

    invoke-static {p0}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;->-$$Nest$mreviewSources(Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;)V

    return-object v0
.end method

.method protected doWrite([BII)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage$1;->val$memBuilder:Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;->write([BII)V

    return-void
.end method
