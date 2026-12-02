.class public final synthetic Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;

.field public final synthetic f$1:Lcom/google/common/util/concurrent/SettableFuture;

.field public final synthetic f$2:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

.field public final synthetic f$3:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;


# direct methods
.method public synthetic constructor <init>(Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;Lcom/google/common/util/concurrent/SettableFuture;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor$$ExternalSyntheticLambda0;->f$0:Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor$$ExternalSyntheticLambda0;->f$1:Lcom/google/common/util/concurrent/SettableFuture;

    iput-object p3, p0, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor$$ExternalSyntheticLambda0;->f$2:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    iput-object p4, p0, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor$$ExternalSyntheticLambda0;->f$3:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor$$ExternalSyntheticLambda0;->f$0:Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor$$ExternalSyntheticLambda0;->f$1:Lcom/google/common/util/concurrent/SettableFuture;

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor$$ExternalSyntheticLambda0;->f$2:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor$$ExternalSyntheticLambda0;->f$3:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    invoke-static {v0, v1, v2, p0}, Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;->$r8$lambda$jSl86KB-xUzpxlEb8cG4orVCQco(Lcom/android/tools/build/apkzlib/zip/compress/ExecutorCompressor;Lcom/google/common/util/concurrent/SettableFuture;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V

    return-void
.end method
