.class public Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;
.super Ljava/lang/Object;
.source "ProcessedAndRawByteSources.java"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field private final processedSource:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

.field private final rawSource:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;


# direct methods
.method public constructor <init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->processedSource:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    .line 47
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->rawSource:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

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

    .line 72
    invoke-static {}, Lcom/google/common/io/Closer;->create()Lcom/google/common/io/Closer;

    move-result-object v0

    .line 73
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->processedSource:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    invoke-virtual {v0, v1}, Lcom/google/common/io/Closer;->register(Ljava/io/Closeable;)Ljava/io/Closeable;

    .line 74
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->rawSource:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    invoke-virtual {v0, p0}, Lcom/google/common/io/Closer;->register(Ljava/io/Closeable;)Ljava/io/Closeable;

    .line 75
    invoke-virtual {v0}, Lcom/google/common/io/Closer;->close()V

    return-void
.end method

.method public getProcessedByteSource()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->processedSource:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    return-object p0
.end method

.method public getRawByteSource()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->rawSource:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    return-object p0
.end method
