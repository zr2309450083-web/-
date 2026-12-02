.class public Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorageFactory;
.super Ljava/lang/Object;
.source "OverflowToDiskByteStorageFactory.java"

# interfaces
.implements Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;


# instance fields
.field private final memoryCacheSizeInBytes:Ljava/lang/Long;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final temporaryDirectoryFactory:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;


# direct methods
.method public constructor <init>(Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;)V
    .locals 1

    const/4 v0, 0x0

    .line 25
    invoke-direct {p0, v0, p1}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorageFactory;-><init>(Ljava/lang/Long;Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Long;Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorageFactory;->memoryCacheSizeInBytes:Ljava/lang/Long;

    .line 39
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorageFactory;->temporaryDirectoryFactory:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;

    return-void
.end method


# virtual methods
.method public create()Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorageFactory;->memoryCacheSizeInBytes:Ljava/lang/Long;

    if-nez v0, :cond_0

    .line 45
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorageFactory;->temporaryDirectoryFactory:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;-><init>(Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;)V

    return-object v0

    .line 47
    :cond_0
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorageFactory;->memoryCacheSizeInBytes:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorageFactory;->temporaryDirectoryFactory:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;

    invoke-direct {v0, v1, v2, p0}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorage;-><init>(JLcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;)V

    return-object v0
.end method
