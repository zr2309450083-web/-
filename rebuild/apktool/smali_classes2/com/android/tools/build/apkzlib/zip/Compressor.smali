.class public interface abstract Lcom/android/tools/build/apkzlib/zip/Compressor;
.super Ljava/lang/Object;
.source "Compressor.java"


# virtual methods
.method public abstract compress(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)Lcom/google/common/util/concurrent/ListenableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;",
            "Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;",
            ")",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Lcom/android/tools/build/apkzlib/zip/CompressionResult;",
            ">;"
        }
    .end annotation
.end method
