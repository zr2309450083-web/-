.class Lcom/android/tools/build/apkzlib/zip/ZFile$2;
.super Ljava/lang/Object;
.source "ZFile.java"

# interfaces
.implements Lcom/google/common/util/concurrent/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/build/apkzlib/zip/ZFile;->createSources(ZLcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/google/common/util/concurrent/SettableFuture;Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;)Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/common/util/concurrent/FutureCallback<",
        "Lcom/android/tools/build/apkzlib/zip/CompressionResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$compressInfo:Lcom/google/common/util/concurrent/SettableFuture;

.field final synthetic val$newFileData:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;


# direct methods
.method constructor <init>(Lcom/android/tools/build/apkzlib/zip/ZFile;Lcom/google/common/util/concurrent/SettableFuture;Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;)V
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1865
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$2;->val$compressInfo:Lcom/google/common/util/concurrent/SettableFuture;

    iput-object p3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$2;->val$newFileData:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Throwable;)V
    .locals 0

    .line 1875
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$2;->val$compressInfo:Lcom/google/common/util/concurrent/SettableFuture;

    invoke-virtual {p0, p1}, Lcom/google/common/util/concurrent/SettableFuture;->setException(Ljava/lang/Throwable;)Z

    return-void
.end method

.method public onSuccess(Lcom/android/tools/build/apkzlib/zip/CompressionResult;)V
    .locals 5

    .line 1868
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$2;->val$compressInfo:Lcom/google/common/util/concurrent/SettableFuture;

    new-instance v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$2;->val$newFileData:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    .line 1870
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CompressionResult;->getCompressionMethod()Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    move-result-object v2

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CompressionResult;->getSize()J

    move-result-wide v3

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;-><init>(Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;Lcom/android/tools/build/apkzlib/zip/CompressionMethod;J)V

    .line 1868
    invoke-virtual {v0, v1}, Lcom/google/common/util/concurrent/SettableFuture;->set(Ljava/lang/Object;)Z

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 1865
    check-cast p1, Lcom/android/tools/build/apkzlib/zip/CompressionResult;

    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/zip/ZFile$2;->onSuccess(Lcom/android/tools/build/apkzlib/zip/CompressionResult;)V

    return-void
.end method
