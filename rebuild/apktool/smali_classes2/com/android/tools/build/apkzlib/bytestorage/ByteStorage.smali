.class public interface abstract Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;
.super Ljava/lang/Object;
.source "ByteStorage.java"

# interfaces
.implements Ljava/io/Closeable;


# virtual methods
.method public abstract fromSource(Lcom/google/common/io/ByteSource;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract fromStream(Ljava/io/InputStream;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getBytesUsed()J
.end method

.method public abstract getMaxBytesUsed()J
.end method

.method public abstract makeBuilder()Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
