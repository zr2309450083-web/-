.class public interface abstract Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;
.super Ljava/lang/Object;
.source "TemporaryDirectory.java"

# interfaces
.implements Ljava/io/Closeable;


# direct methods
.method public static fixed(Ljava/io/File;)Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;
    .locals 1

    .line 62
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory$2;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory$2;-><init>(Ljava/io/File;)V

    return-object v0
.end method

.method public static newSystemTemporaryDirectory()Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 34
    new-array v0, v0, [Ljava/nio/file/attribute/FileAttribute;

    const-string v1, "tempdir_"

    invoke-static {v1, v0}, Ljava/nio/file/Files;->createTempDirectory(Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object v0

    .line 35
    new-instance v1, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;

    invoke-interface {v0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;-><init>(Ljava/io/File;)V

    .line 36
    new-instance v2, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory$1;

    invoke-direct {v2, v0, v1}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory$1;-><init>(Ljava/nio/file/Path;Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;)V

    return-object v2
.end method


# virtual methods
.method public abstract getDirectory()Ljava/io/File;
.end method

.method public abstract newFile()Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
