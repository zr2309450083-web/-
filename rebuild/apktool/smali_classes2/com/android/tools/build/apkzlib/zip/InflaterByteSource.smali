.class public Lcom/android/tools/build/apkzlib/zip/InflaterByteSource;
.super Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
.source "InflaterByteSource.java"


# instance fields
.field private final deflatedSource:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;


# direct methods
.method public constructor <init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/InflaterByteSource;->deflatedSource:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    return-void
.end method


# virtual methods
.method public innerClose()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/InflaterByteSource;->deflatedSource:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->close()V

    return-void
.end method

.method public openStream()Ljava/io/InputStream;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    new-instance v0, Ljava/io/ByteArrayInputStream;

    const/4 v1, 0x1

    new-array v2, v1, [B

    const/4 v3, 0x0

    aput-byte v3, v2, v3

    invoke-direct {v0, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 53
    new-instance v2, Ljava/util/zip/InflaterInputStream;

    new-instance v3, Ljava/io/SequenceInputStream;

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/InflaterByteSource;->deflatedSource:Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    .line 54
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->openStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v3, p0, v0}, Ljava/io/SequenceInputStream;-><init>(Ljava/io/InputStream;Ljava/io/InputStream;)V

    new-instance p0, Ljava/util/zip/Inflater;

    invoke-direct {p0, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    invoke-direct {v2, v3, p0}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;)V

    return-object v2
.end method
