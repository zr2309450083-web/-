.class public Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;
.super Ljava/lang/Object;
.source "TemporaryFile.java"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field private deleted:Z

.field private final file:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;->deleted:Z

    .line 29
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;->file:Ljava/io/File;

    return-void
.end method

.method private deleteFile(Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 52
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 54
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 55
    invoke-direct {p0, v3}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;->deleteFile(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 60
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    .line 61
    :cond_1
    new-instance p0, Ljava/io/IOException;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to delete \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;->deleted:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 44
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;->deleted:Z

    .line 46
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;->file:Ljava/io/File;

    invoke-direct {p0, v0}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;->deleteFile(Ljava/io/File;)V

    return-void
.end method

.method public getFile()Ljava/io/File;
    .locals 2

    .line 34
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;->deleted:Z

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "File already deleted"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 35
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFile;->file:Ljava/io/File;

    return-object p0
.end method
