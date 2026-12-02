.class Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory$2;
.super Ljava/lang/Object;
.source "TemporaryDirectory.java"

# interfaces
.implements Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;->fixed(Ljava/io/File;)Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$directory:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 62
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory$2;->val$directory:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public getDirectory()Ljava/io/File;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory$2;->val$directory:Ljava/io/File;

    return-object p0
.end method

.method public newFile()Ljava/io/File;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory$2;->val$directory:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/attribute/FileAttribute;

    const-string v1, "temp_"

    const-string v2, ".data"

    invoke-static {p0, v1, v2, v0}, Ljava/nio/file/Files;->createTempFile(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method
