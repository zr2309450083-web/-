.class public interface abstract Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;
.super Ljava/lang/Object;
.source "TemporaryDirectoryFactory.java"


# direct methods
.method public static fixed(Ljava/io/File;)Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;
    .locals 1

    .line 29
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory$$ExternalSyntheticLambda0;-><init>(Ljava/io/File;)V

    return-object v0
.end method

.method public static synthetic lambda$fixed$0(Ljava/io/File;)Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    invoke-static {p0}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;->fixed(Ljava/io/File;)Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract make()Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
