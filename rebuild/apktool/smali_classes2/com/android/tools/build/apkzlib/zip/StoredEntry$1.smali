.class Lcom/android/tools/build/apkzlib/zip/StoredEntry$1;
.super Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
.source "StoredEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/build/apkzlib/zip/StoredEntry;->createSourceFromZip(J)Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

.field final synthetic val$compressInfo:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

.field final synthetic val$zipOffset:J


# direct methods
.method constructor <init>(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;J)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 550
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry$1;->this$0:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry$1;->val$compressInfo:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    iput-wide p3, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry$1;->val$zipOffset:J

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;-><init>()V

    return-void
.end method


# virtual methods
.method protected innerClose()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public openStream()Ljava/io/InputStream;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 558
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry$1;->this$0:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    invoke-static {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->-$$Nest$fgetdeleted(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "deleted"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 560
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry$1;->val$zipOffset:J

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry$1;->this$0:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getLocalHeaderSize()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    .line 561
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry$1;->val$compressInfo:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getCompressedSize()J

    move-result-wide v2

    add-long/2addr v2, v0

    .line 563
    iget-object v4, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry$1;->this$0:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    invoke-static {v4}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->-$$Nest$fgetfile(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Lcom/android/tools/build/apkzlib/zip/ZFile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/tools/build/apkzlib/zip/ZFile;->openReadOnlyIfClosed()V

    .line 564
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry$1;->this$0:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    invoke-static {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->-$$Nest$fgetfile(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Lcom/android/tools/build/apkzlib/zip/ZFile;

    move-result-object p0

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directOpen(JJ)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public size()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 553
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry$1;->val$compressInfo:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getCompressedSize()J

    move-result-wide v0

    return-wide v0
.end method
