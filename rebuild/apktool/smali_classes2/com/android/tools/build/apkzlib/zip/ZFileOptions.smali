.class public Lcom/android/tools/build/apkzlib/zip/ZFileOptions;
.super Ljava/lang/Object;
.source "ZFileOptions.java"


# instance fields
.field private alignmentRule:Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

.field private alwaysGenerateJarManifest:Z

.field private autoSortFiles:Z

.field private compressor:Lcom/android/tools/build/apkzlib/zip/Compressor;

.field private coverEmptySpaceUsingExtraField:Z

.field private noTimestamps:Z

.field private skipValidation:Z

.field private storageFactory:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;

.field private verifyLogFactory:Lcom/google/common/base/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/base/Supplier<",
            "Lcom/android/tools/build/apkzlib/zip/VerifyLog;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorageFactory;

    new-instance v1, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorageFactory;

    new-instance v2, Lcom/android/tools/build/apkzlib/zip/ZFileOptions$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v1, v2}, Lcom/android/tools/build/apkzlib/bytestorage/OverflowToDiskByteStorageFactory;-><init>(Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;)V

    invoke-direct {v0, v1}, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorageFactory;-><init>(Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;)V

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->storageFactory:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;

    .line 72
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;

    new-instance v1, Landroidx/profileinstaller/ProfileInstallReceiver$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroidx/profileinstaller/ProfileInstallReceiver$$ExternalSyntheticLambda0;-><init>()V

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Lcom/android/tools/build/apkzlib/zip/compress/DeflateExecutionCompressor;-><init>(Ljava/util/concurrent/Executor;I)V

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->compressor:Lcom/android/tools/build/apkzlib/zip/Compressor;

    const/4 v0, 0x0

    .line 73
    new-array v1, v0, [Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    invoke-static {v1}, Lcom/android/tools/build/apkzlib/zip/AlignmentRules;->compose([Lcom/android/tools/build/apkzlib/zip/AlignmentRule;)Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    move-result-object v1

    iput-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->alignmentRule:Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    .line 74
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZFileOptions$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions$$ExternalSyntheticLambda1;-><init>()V

    iput-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->verifyLogFactory:Lcom/google/common/base/Supplier;

    const/4 v1, 0x1

    .line 78
    iput-boolean v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->coverEmptySpaceUsingExtraField:Z

    .line 79
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->skipValidation:Z

    .line 81
    iput-boolean v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->alwaysGenerateJarManifest:Z

    return-void
.end method


# virtual methods
.method public getAlignmentRule()Lcom/android/tools/build/apkzlib/zip/AlignmentRule;
    .locals 0

    .line 153
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->alignmentRule:Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    return-object p0
.end method

.method public getAlwaysGenerateJarManifest()Z
    .locals 0

    .line 258
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->alwaysGenerateJarManifest:Z

    return p0
.end method

.method public getAutoSortFiles()Z
    .locals 0

    .line 194
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->autoSortFiles:Z

    return p0
.end method

.method public getCompressor()Lcom/android/tools/build/apkzlib/zip/Compressor;
    .locals 0

    .line 115
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->compressor:Lcom/android/tools/build/apkzlib/zip/Compressor;

    return-object p0
.end method

.method public getCoverEmptySpaceUsingExtraField()Z
    .locals 0

    .line 173
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->coverEmptySpaceUsingExtraField:Z

    return p0
.end method

.method public getNoTimestamps()Z
    .locals 0

    .line 134
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->noTimestamps:Z

    return p0
.end method

.method public getSkipValidation()Z
    .locals 0

    .line 244
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->skipValidation:Z

    return p0
.end method

.method public getStorageFactory()Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->storageFactory:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;

    return-object p0
.end method

.method public getTracker()Lcom/android/tools/build/apkzlib/zip/utils/ByteTracker;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 95
    new-instance p0, Lcom/android/tools/build/apkzlib/zip/utils/ByteTracker;

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/ByteTracker;-><init>()V

    return-object p0
.end method

.method public getVerifyLogFactory()Lcom/google/common/base/Supplier;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/base/Supplier<",
            "Lcom/android/tools/build/apkzlib/zip/VerifyLog;",
            ">;"
        }
    .end annotation

    .line 225
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->verifyLogFactory:Lcom/google/common/base/Supplier;

    return-object p0
.end method

.method public setAlignmentRule(Lcom/android/tools/build/apkzlib/zip/AlignmentRule;)Lcom/android/tools/build/apkzlib/zip/ZFileOptions;
    .locals 0

    .line 162
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->alignmentRule:Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    return-object p0
.end method

.method public setAlwaysGenerateJarManifest(Z)Lcom/android/tools/build/apkzlib/zip/ZFileOptions;
    .locals 0

    .line 252
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->alwaysGenerateJarManifest:Z

    return-object p0
.end method

.method public setAutoSortFiles(Z)Lcom/android/tools/build/apkzlib/zip/ZFileOptions;
    .locals 0

    .line 204
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->autoSortFiles:Z

    return-object p0
.end method

.method public setCompressor(Lcom/android/tools/build/apkzlib/zip/Compressor;)Lcom/android/tools/build/apkzlib/zip/ZFileOptions;
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->compressor:Lcom/android/tools/build/apkzlib/zip/Compressor;

    return-object p0
.end method

.method public setCoverEmptySpaceUsingExtraField(Z)Lcom/android/tools/build/apkzlib/zip/ZFileOptions;
    .locals 0

    .line 183
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->coverEmptySpaceUsingExtraField:Z

    return-object p0
.end method

.method public setNoTimestamps(Z)Lcom/android/tools/build/apkzlib/zip/ZFileOptions;
    .locals 0

    .line 143
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->noTimestamps:Z

    return-object p0
.end method

.method public setSkipValidation(Z)Lcom/android/tools/build/apkzlib/zip/ZFileOptions;
    .locals 0

    .line 234
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->skipValidation:Z

    return-object p0
.end method

.method public setStorageFactory(Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;)Lcom/android/tools/build/apkzlib/zip/ZFileOptions;
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->storageFactory:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;

    return-object p0
.end method

.method public setVerifyLogFactory(Lcom/google/common/base/Supplier;)Lcom/android/tools/build/apkzlib/zip/ZFileOptions;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/base/Supplier<",
            "Lcom/android/tools/build/apkzlib/zip/VerifyLog;",
            ">;)",
            "Lcom/android/tools/build/apkzlib/zip/ZFileOptions;"
        }
    .end annotation

    .line 214
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->verifyLogFactory:Lcom/google/common/base/Supplier;

    return-object p0
.end method
