.class Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2;
.super Lcom/android/tools/build/apkzlib/bytestorage/AbstractCloseableByteSourceFromOutputStreamBuilder;
.source "InMemoryByteStorage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->makeBuilder()Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

.field final synthetic val$output:Ljava/io/ByteArrayOutputStream;


# direct methods
.method constructor <init>(Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;Ljava/io/ByteArrayOutputStream;)V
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

    .line 52
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2;->val$output:Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/AbstractCloseableByteSourceFromOutputStreamBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method protected doBuild()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2;->val$output:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    .line 62
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2$1;

    invoke-static {v6}, Lcom/google/common/io/ByteSource;->wrap([B)Lcom/google/common/io/ByteSource;

    move-result-object v3

    array-length v1, v6

    int-to-long v4, v1

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2$1;-><init>(Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2;Lcom/google/common/io/ByteSource;J[B)V

    return-object v0
.end method

.method protected doWrite([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2;->val$output:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 56
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage$2;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

    int-to-long p1, p3

    invoke-static {p0, p1, p2}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;->-$$Nest$mupdateUsage(Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;J)V

    return-void
.end method
