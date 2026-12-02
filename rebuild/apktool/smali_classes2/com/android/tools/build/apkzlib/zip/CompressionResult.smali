.class public Lcom/android/tools/build/apkzlib/zip/CompressionResult;
.super Ljava/lang/Object;
.source "CompressionResult.java"


# instance fields
.field private final compressionMethod:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

.field private final mSize:J

.field private final source:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;


# direct methods
.method public constructor <init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/zip/CompressionMethod;J)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/CompressionResult;->compressionMethod:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    .line 44
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/CompressionResult;->source:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    .line 45
    iput-wide p3, p0, Lcom/android/tools/build/apkzlib/zip/CompressionResult;->mSize:J

    return-void
.end method


# virtual methods
.method public getCompressionMethod()Lcom/android/tools/build/apkzlib/zip/CompressionMethod;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/CompressionResult;->compressionMethod:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    return-object p0
.end method

.method public getSize()J
    .locals 2

    .line 72
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/CompressionResult;->mSize:J

    return-wide v0
.end method

.method public getSource()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/CompressionResult;->source:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    return-object p0
.end method
