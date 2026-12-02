.class public Lcom/android/tools/build/apkzlib/sign/SigningExtension;
.super Ljava/lang/Object;
.source "SigningExtension.java"


# static fields
.field static final DEPENDENCY_INFO_BLOCK_ID:I = 0x504b4453

.field private static final MAX_READ_CHUNK_SIZE:I = 0x10000


# instance fields
.field private cachedApkSigningBlock:[B
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final digestBuffer:Lcom/google/common/base/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/base/Supplier<",
            "[B>;"
        }
    .end annotation
.end field

.field private dirty:Z

.field private extension:Lcom/android/tools/build/apkzlib/zip/ZFileExtension;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final options:Lcom/android/tools/build/apkzlib/sign/SigningOptions;

.field private sdkDependencyData:[B
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final signer:Lcom/android/apksig/ApkSignerEngine;

.field private final signerProcessedOutputEntryNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$monOutputClosed(Lcom/android/tools/build/apkzlib/sign/SigningExtension;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->onOutputClosed()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monOutputZipEntriesWritten(Lcom/android/tools/build/apkzlib/sign/SigningExtension;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->onOutputZipEntriesWritten()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monOutputZipReadyForUpdate(Lcom/android/tools/build/apkzlib/sign/SigningExtension;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->onOutputZipReadyForUpdate()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monZipEntryOutput(Lcom/android/tools/build/apkzlib/sign/SigningExtension;Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->onZipEntryOutput(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monZipEntryRemovedFromOutput(Lcom/android/tools/build/apkzlib/sign/SigningExtension;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->onZipEntryRemovedFromOutput(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/build/apkzlib/sign/SigningOptions;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->signerProcessedOutputEntryNames:Ljava/util/Set;

    .line 117
    new-instance v0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/sign/SigningExtension$$ExternalSyntheticLambda0;-><init>()V

    .line 118
    invoke-static {v0}, Lcom/google/common/base/Suppliers;->memoize(Lcom/google/common/base/Supplier;)Lcom/google/common/base/Supplier;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->digestBuffer:Lcom/google/common/base/Supplier;

    .line 124
    new-instance v0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;

    .line 126
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getKey()Ljava/security/PrivateKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getCertificates()Lcom/google/common/collect/ImmutableList;

    move-result-object v2

    const-string v3, "CERT"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;-><init>(Ljava/lang/String;Ljava/security/PrivateKey;Ljava/util/List;)V

    .line 127
    invoke-virtual {v0}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;->build()Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;

    move-result-object v0

    .line 128
    new-instance v1, Lcom/android/apksig/DefaultApkSignerEngine$Builder;

    .line 129
    invoke-static {v0}, Lcom/google/common/collect/ImmutableList;->of(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getMinSdkVersion()I

    move-result v2

    invoke-direct {v1, v0, v2}, Lcom/android/apksig/DefaultApkSignerEngine$Builder;-><init>(Ljava/util/List;I)V

    const/4 v0, 0x0

    .line 130
    invoke-virtual {v1, v0}, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->setOtherSignersSignaturesPreserved(Z)Lcom/android/apksig/DefaultApkSignerEngine$Builder;

    move-result-object v1

    .line 131
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->isV1SigningEnabled()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->setV1SigningEnabled(Z)Lcom/android/apksig/DefaultApkSignerEngine$Builder;

    move-result-object v1

    .line 132
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->isV2SigningEnabled()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->setV2SigningEnabled(Z)Lcom/android/apksig/DefaultApkSignerEngine$Builder;

    move-result-object v1

    .line 133
    invoke-virtual {v1, v0}, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->setV3SigningEnabled(Z)Lcom/android/apksig/DefaultApkSignerEngine$Builder;

    move-result-object v0

    const-string v1, "1.0 (Android)"

    .line 134
    invoke-virtual {v0, v1}, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->setCreatedBy(Ljava/lang/String;)Lcom/android/apksig/DefaultApkSignerEngine$Builder;

    move-result-object v0

    .line 135
    invoke-virtual {v0}, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->build()Lcom/android/apksig/DefaultApkSignerEngine;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->signer:Lcom/android/apksig/ApkSignerEngine;

    .line 136
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getSdkDependencyData()[B

    move-result-object v1

    if-eqz v1, :cond_0

    .line 137
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getSdkDependencyData()[B

    move-result-object v1

    iput-object v1, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->sdkDependencyData:[B

    .line 139
    :cond_0
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getExecutor()Lcom/android/apksig/util/RunnablesExecutor;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 140
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getExecutor()Lcom/android/apksig/util/RunnablesExecutor;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/apksig/ApkSignerEngine;->setExecutor(Lcom/android/apksig/util/RunnablesExecutor;)V

    .line 142
    :cond_1
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->options:Lcom/android/tools/build/apkzlib/sign/SigningOptions;

    return-void
.end method

.method private copyStreamToDataSink(Ljava/io/InputStream;Lcom/android/apksig/util/DataSink;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 277
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->digestBuffer:Lcom/google/common/base/Supplier;

    invoke-interface {p0}, Lcom/google/common/base/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    .line 278
    :goto_0
    invoke-virtual {p1, p0}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x0

    .line 279
    invoke-interface {p2, p0, v1, v0}, Lcom/android/apksig/util/DataSink;->consume([BII)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private isCurrentSignatureAsRequested()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 211
    :try_start_0
    new-instance v1, Lcom/android/apksig/ApkVerifier$Builder;

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    .line 212
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->asDataSource()Lcom/android/apksig/util/DataSource;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/apksig/ApkVerifier$Builder;-><init>(Lcom/android/apksig/util/DataSource;)V

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->options:Lcom/android/tools/build/apkzlib/sign/SigningOptions;

    .line 213
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getMinSdkVersion()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/apksig/ApkVerifier$Builder;->setMinCheckedPlatformVersion(I)Lcom/android/apksig/ApkVerifier$Builder;

    move-result-object v1

    .line 214
    invoke-virtual {v1}, Lcom/android/apksig/ApkVerifier$Builder;->build()Lcom/android/apksig/ApkVerifier;

    move-result-object v1

    .line 215
    invoke-virtual {v1}, Lcom/android/apksig/ApkVerifier;->verify()Lcom/android/apksig/ApkVerifier$Result;

    move-result-object v1
    :try_end_0
    .catch Lcom/android/apksig/apk/ApkFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 221
    invoke-virtual {v1}, Lcom/android/apksig/ApkVerifier$Result;->isVerified()Z

    move-result v2

    if-nez v2, :cond_0

    return v0

    .line 226
    :cond_0
    invoke-virtual {v1}, Lcom/android/apksig/ApkVerifier$Result;->isVerifiedUsingV1Scheme()Z

    move-result v2

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->options:Lcom/android/tools/build/apkzlib/sign/SigningOptions;

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->isV1SigningEnabled()Z

    move-result v3

    if-ne v2, v3, :cond_4

    .line 227
    invoke-virtual {v1}, Lcom/android/apksig/ApkVerifier$Result;->isVerifiedUsingV2Scheme()Z

    move-result v2

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->options:Lcom/android/tools/build/apkzlib/sign/SigningOptions;

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->isV2SigningEnabled()Z

    move-result v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 232
    :cond_1
    invoke-virtual {v1}, Lcom/android/apksig/ApkVerifier$Result;->getSignerCertificates()Ljava/util/List;

    move-result-object v1

    .line 233
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    return v0

    .line 241
    :cond_2
    :try_start_1
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->options:Lcom/android/tools/build/apkzlib/sign/SigningOptions;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getCertificates()Lcom/google/common/collect/ImmutableList;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/security/cert/X509Certificate;

    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getEncoded()[B

    move-result-object p0

    .line 242
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getEncoded()[B

    move-result-object v1
    :try_end_1
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_1 .. :try_end_1} :catch_0

    .line 248
    invoke-static {p0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-nez p0, :cond_3

    return v0

    :cond_3
    return v3

    :catch_0
    :cond_4
    :goto_0
    return v0
.end method

.method static synthetic lambda$new$0()[B
    .locals 1

    const/high16 v0, 0x10000

    .line 118
    new-array v0, v0, [B

    return-object v0
.end method

.method static synthetic lambda$register$1(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Ljava/lang/String;
    .locals 0

    .line 157
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private onOutputClosed()V
    .locals 1

    .line 426
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->dirty:Z

    if-nez v0, :cond_0

    return-void

    .line 429
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->signer:Lcom/android/apksig/ApkSignerEngine;

    invoke-interface {v0}, Lcom/android/apksig/ApkSignerEngine;->outputDone()V

    const/4 v0, 0x0

    .line 430
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->dirty:Z

    return-void
.end method

.method private onOutputZipEntriesWritten()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 355
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->dirty:Z

    if-nez v0, :cond_0

    return-void

    .line 361
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->getCentralDirectoryBytes()[B

    move-result-object v0

    .line 362
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->getEocdBytes()[B

    move-result-object v1

    .line 367
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->cachedApkSigningBlock:[B

    if-eqz v2, :cond_1

    const/4 v0, 0x0

    goto/16 :goto_2

    .line 371
    :cond_1
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Lcom/android/apksig/util/DataSources;->asDataSource(Ljava/nio/ByteBuffer;)Lcom/android/apksig/util/DataSource;

    move-result-object v0

    .line 372
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {v1}, Lcom/android/apksig/util/DataSources;->asDataSource(Ljava/nio/ByteBuffer;)Lcom/android/apksig/util/DataSource;

    move-result-object v1

    .line 373
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    .line 374
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->getCentralDirectoryOffset()J

    move-result-wide v2

    iget-object v4, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v4}, Lcom/android/tools/build/apkzlib/zip/ZFile;->getExtraDirectoryOffset()J

    move-result-wide v4

    sub-long/2addr v2, v4

    .line 375
    iget-object v4, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    const-wide/16 v5, 0x0

    invoke-virtual {v4, v5, v6, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZFile;->asDataSource(JJ)Lcom/android/apksig/util/DataSource;

    move-result-object v2

    .line 377
    :try_start_0
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->signer:Lcom/android/apksig/ApkSignerEngine;

    invoke-interface {v3, v2, v0, v1}, Lcom/android/apksig/ApkSignerEngine;->outputZipSections2(Lcom/android/apksig/util/DataSource;Lcom/android/apksig/util/DataSource;Lcom/android/apksig/util/DataSource;)Lcom/android/apksig/ApkSignerEngine$OutputApkSigningBlockRequest2;

    move-result-object v0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/security/SignatureException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/android/apksig/apk/ApkFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const v1, 0x504b4453

    if-eqz v0, :cond_3

    .line 387
    invoke-interface {v0}, Lcom/android/apksig/ApkSignerEngine$OutputApkSigningBlockRequest2;->getApkSigningBlock()[B

    move-result-object v2

    .line 388
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->sdkDependencyData:[B

    if-eqz v3, :cond_2

    .line 390
    invoke-static {v2, v3, v1}, Lcom/android/tools/build/apkzlib/utils/SigningBlockUtils;->addToSigningBlock([B[BI)[B

    move-result-object v2

    .line 395
    :cond_2
    invoke-interface {v0}, Lcom/android/apksig/ApkSignerEngine$OutputApkSigningBlockRequest2;->getPaddingSizeBeforeApkSigningBlock()I

    move-result v1

    new-array v1, v1, [B

    filled-new-array {v1, v2}, [[B

    move-result-object v1

    .line 394
    invoke-static {v1}, Lcom/google/common/primitives/Bytes;->concat([[B)[B

    move-result-object v1

    goto :goto_0

    :cond_3
    const/4 v3, 0x0

    .line 398
    new-array v3, v3, [B

    .line 399
    iget-object v4, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->sdkDependencyData:[B

    if-eqz v4, :cond_4

    .line 401
    invoke-static {v3, v4, v1}, Lcom/android/tools/build/apkzlib/utils/SigningBlockUtils;->addToSigningBlock([B[BI)[B

    move-result-object v1

    const/4 v3, 0x1

    .line 404
    invoke-static {v2, v3}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtils;->generateApkSigningBlockPadding(Lcom/android/apksig/util/DataSource;Z)Lcom/android/apksig/internal/util/Pair;

    move-result-object v2

    .line 406
    invoke-virtual {v2}, Lcom/android/apksig/internal/util/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 407
    new-array v2, v2, [B

    filled-new-array {v2, v1}, [[B

    move-result-object v1

    invoke-static {v1}, Lcom/google/common/primitives/Bytes;->concat([[B)[B

    move-result-object v1

    :goto_0
    move-object v2, v1

    goto :goto_1

    :cond_4
    move-object v2, v3

    .line 410
    :goto_1
    iput-object v2, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->cachedApkSigningBlock:[B

    .line 416
    :goto_2
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    .line 417
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->getCentralDirectoryOffset()J

    move-result-wide v3

    iget-object v5, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v5}, Lcom/android/tools/build/apkzlib/zip/ZFile;->getExtraDirectoryOffset()J

    move-result-wide v5

    sub-long/2addr v3, v5

    .line 416
    invoke-virtual {v1, v3, v4, v2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directWrite(J[B)V

    .line 418
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    array-length v1, v2

    int-to-long v1, v1

    invoke-virtual {p0, v1, v2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->setExtraDirectoryOffset(J)V

    if-eqz v0, :cond_5

    .line 421
    invoke-interface {v0}, Lcom/android/apksig/ApkSignerEngine$OutputApkSigningBlockRequest2;->done()V

    :cond_5
    return-void

    :catch_0
    move-exception p0

    .line 383
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Failed to generate v2 signature"

    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private onOutputZipReadyForUpdate()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 290
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->dirty:Z

    if-nez v0, :cond_0

    return-void

    .line 297
    :cond_0
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->signerProcessedOutputEntryNames:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 298
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 299
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v3

    .line 300
    invoke-interface {v0, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 301
    iget-object v4, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->signerProcessedOutputEntryNames:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 303
    invoke-direct {p0, v2}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->onZipEntryOutput(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V

    goto :goto_0

    .line 309
    :cond_2
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 310
    invoke-direct {p0, v1}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->onZipEntryRemovedFromOutput(Ljava/lang/String;)V

    goto :goto_1

    .line 316
    :cond_3
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->signer:Lcom/android/apksig/ApkSignerEngine;

    invoke-interface {v0}, Lcom/android/apksig/ApkSignerEngine;->outputJarEntries()Lcom/android/apksig/ApkSignerEngine$OutputJarSignatureRequest;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_4

    return-void

    .line 325
    :cond_4
    new-instance v1, Ljava/util/ArrayList;

    .line 326
    invoke-interface {v0}, Lcom/android/apksig/ApkSignerEngine$OutputJarSignatureRequest;->getAdditionalJarEntries()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 v2, 0x0

    move v3, v2

    .line 331
    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_6

    .line 332
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/apksig/ApkSignerEngine$OutputJarSignatureRequest$JarEntry;

    .line 333
    invoke-virtual {v4}, Lcom/android/apksig/ApkSignerEngine$OutputJarSignatureRequest$JarEntry;->getName()Ljava/lang/String;

    move-result-object v5

    .line 334
    const-string v6, "META-INF/MANIFEST.MF"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_5
    if-eqz v3, :cond_6

    .line 338
    invoke-interface {v1, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 339
    invoke-interface {v1, v2, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 345
    :cond_6
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/apksig/ApkSignerEngine$OutputJarSignatureRequest$JarEntry;

    .line 346
    invoke-virtual {v2}, Lcom/android/apksig/ApkSignerEngine$OutputJarSignatureRequest$JarEntry;->getName()Ljava/lang/String;

    move-result-object v3

    .line 347
    invoke-virtual {v2}, Lcom/android/apksig/ApkSignerEngine$OutputJarSignatureRequest$JarEntry;->getData()[B

    move-result-object v2

    .line 348
    iget-object v4, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    new-instance v5, Ljava/io/ByteArrayInputStream;

    invoke-direct {v5, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v4, v3, v5}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;)V

    goto :goto_3

    .line 351
    :cond_7
    invoke-interface {v0}, Lcom/android/apksig/ApkSignerEngine$OutputJarSignatureRequest;->done()V

    return-void

    :catch_0
    move-exception p0

    .line 318
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Failed to generate v1 signature"

    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private onZipEntryOutput(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 258
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->setDirty()V

    .line 259
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v0

    .line 262
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->isDeleted()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 265
    :cond_0
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->signer:Lcom/android/apksig/ApkSignerEngine;

    invoke-interface {v1, v0}, Lcom/android/apksig/ApkSignerEngine;->outputJarEntry(Ljava/lang/String;)Lcom/android/apksig/ApkSignerEngine$InspectJarEntryRequest;

    move-result-object v1

    .line 266
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->signerProcessedOutputEntryNames:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    if-eqz v1, :cond_1

    .line 268
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->open()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 269
    :try_start_0
    invoke-interface {v1}, Lcom/android/apksig/ApkSignerEngine$InspectJarEntryRequest;->getDataSink()Lcom/android/apksig/util/DataSink;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->copyStreamToDataSink(Ljava/io/InputStream;Lcom/android/apksig/util/DataSink;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 270
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 271
    invoke-interface {v1}, Lcom/android/apksig/ApkSignerEngine$InspectJarEntryRequest;->done()V

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 268
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0

    :cond_1
    :goto_1
    return-void
.end method

.method private onZipEntryRemovedFromOutput(Ljava/lang/String;)V
    .locals 1

    .line 284
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->setDirty()V

    .line 285
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->signer:Lcom/android/apksig/ApkSignerEngine;

    invoke-interface {v0, p1}, Lcom/android/apksig/ApkSignerEngine;->outputJarEntryRemoved(Ljava/lang/String;)V

    .line 286
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->signerProcessedOutputEntryNames:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method private setDirty()V
    .locals 1

    const/4 v0, 0x1

    .line 434
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->dirty:Z

    const/4 v0, 0x0

    .line 435
    iput-object v0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->cachedApkSigningBlock:[B

    return-void
.end method


# virtual methods
.method public register(Lcom/android/tools/build/apkzlib/zip/ZFile;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->extension:Lcom/android/tools/build/apkzlib/zip/ZFileExtension;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    const-string v3, "register() already invoked"

    invoke-static {v0, v3}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 147
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    .line 148
    sget-object v0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$2;->$SwitchMap$com$android$tools$build$apkzlib$sign$SigningOptions$Validation:[I

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->options:Lcom/android/tools/build/apkzlib/sign/SigningOptions;

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getValidation()Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->ordinal()I

    move-result v3

    aget v0, v0, v3

    if-eq v0, v2, :cond_4

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    const/4 p1, 0x3

    if-eq v0, p1, :cond_1

    goto :goto_1

    .line 170
    :cond_1
    iput-boolean v2, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->dirty:Z

    goto :goto_1

    .line 153
    :cond_2
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->options:Lcom/android/tools/build/apkzlib/sign/SigningOptions;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->isV1SigningEnabled()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 157
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries()Ljava/util/Set;

    move-result-object v0

    new-instance v2, Lcom/android/tools/build/apkzlib/sign/SigningExtension$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/android/tools/build/apkzlib/sign/SigningExtension$$ExternalSyntheticLambda1;-><init>()V

    .line 156
    invoke-static {v0, v2}, Lcom/google/common/collect/Iterables;->transform(Ljava/lang/Iterable;Lcom/google/common/base/Function;)Ljava/lang/Iterable;

    move-result-object v0

    .line 155
    invoke-static {v0}, Lcom/google/common/collect/ImmutableSet;->copyOf(Ljava/lang/Iterable;)Lcom/google/common/collect/ImmutableSet;

    move-result-object v0

    .line 158
    const-string v2, "META-INF/MANIFEST.MF"

    invoke-virtual {p1, v2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->get(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    move-result-object p1

    .line 160
    const-string v2, "No manifest found in apk for incremental build with enabled v1 signature"

    invoke-static {p1, v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->signerProcessedOutputEntryNames:Ljava/util/Set;

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->signer:Lcom/android/apksig/ApkSignerEngine;

    .line 164
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->read()[B

    move-result-object p1

    invoke-interface {v3, p1, v0}, Lcom/android/apksig/ApkSignerEngine;->initWith([BLjava/util/Set;)Ljava/util/Set;

    move-result-object p1

    .line 163
    invoke-interface {v2, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 167
    :cond_3
    iput-boolean v1, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->dirty:Z

    goto :goto_1

    .line 150
    :cond_4
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->isCurrentSignatureAsRequested()Z

    move-result p1

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->dirty:Z

    .line 173
    :goto_1
    new-instance p1, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;

    invoke-direct {p1, p0}, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;-><init>(Lcom/android/tools/build/apkzlib/sign/SigningExtension;)V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->extension:Lcom/android/tools/build/apkzlib/zip/ZFileExtension;

    .line 201
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->addZFileExtension(Lcom/android/tools/build/apkzlib/zip/ZFileExtension;)V

    return-void
.end method
