.class public Lcom/android/tools/build/apkzlib/zip/ZFile;
.super Ljava/lang/Object;
.source "ZFile.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final EOCD_SIGNATURE:[B

.field private static final IO_BUFFER_SIZE:I = 0x100000

.field private static final LAST_BYTES_TO_READ:I = 0x10015

.field private static final MAXIMUM_EXTENSION_CYCLE_COUNT:I = 0xa

.field private static final MAX_EOCD_COMMENT_SIZE:I = 0xffff

.field protected static final MAX_LOCAL_EXTRA_FIELD_CONTENTS_SIZE:I = 0x7fff

.field protected static final MINIMUM_EXTRA_FIELD_SIZE:I = 0x6

.field private static final MIN_EOCD_SIZE:I = 0x16

.field public static final SEPARATOR:C = '/'

.field private static final ZIP64_EOCD_LOCATOR_SIGNATURE:I = 0x7064b50

.field private static final ZIP64_EOCD_LOCATOR_SIZE:I = 0x14


# instance fields
.field private final alignmentRule:Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

.field private autoSortFiles:Z

.field private closedControl:Lcom/android/tools/build/apkzlib/utils/CachedFileContents;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/build/apkzlib/utils/CachedFileContents<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final compressor:Lcom/android/tools/build/apkzlib/zip/Compressor;

.field private coverEmptySpaceUsingExtraField:Z

.field private directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "Lcom/android/tools/build/apkzlib/zip/CentralDirectory;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private dirty:Z

.field private final entries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "Lcom/android/tools/build/apkzlib/zip/StoredEntry;",
            ">;>;"
        }
    .end annotation
.end field

.field private eocdComment:[B
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "Lcom/android/tools/build/apkzlib/zip/Eocd;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final extensions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/tools/build/apkzlib/zip/ZFileExtension;",
            ">;"
        }
    .end annotation
.end field

.field private extraDirectoryOffset:J

.field protected final file:Ljava/io/File;

.field private isNotifying:Z

.field private final linkingEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/tools/build/apkzlib/zip/StoredEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

.field private noTimestamps:Z

.field private raf:Ljava/io/RandomAccessFile;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private readOnly:Z

.field private final skipValidation:Z

.field private state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

.field private final storage:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

.field private final toRun:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;",
            ">;"
        }
    .end annotation
.end field

.field private final uncompressedEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/tools/build/apkzlib/zip/StoredEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

.field private final verifyLogFactory:Lcom/google/common/base/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/base/Supplier<",
            "Lcom/android/tools/build/apkzlib/zip/VerifyLog;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$vHjXn4I4T3Fi6kKiOB3-LgxuL4s(Lcom/android/tools/build/apkzlib/zip/ZFile;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->innerClose()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    .line 211
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->EOCD_SIGNATURE:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x6t
        0x5t
        0x4bt
        0x50t
    .end array-data
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 386
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;-><init>(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 403
    invoke-direct {p0, p1, p2, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;-><init>(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 421
    const-string v0, "\'."

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 422
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->file:Ljava/io/File;

    .line 423
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    .line 425
    invoke-virtual {p2}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->getCoverEmptySpaceUsingExtraField()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    const/4 v2, 0x6

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    const-wide/16 v4, 0x0

    invoke-direct {v1, v4, v5, v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;-><init>(JI)V

    iput-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    .line 426
    iput-boolean p3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->readOnly:Z

    .line 427
    iput-boolean v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    const/4 v2, 0x0

    .line 428
    iput-object v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->closedControl:Lcom/android/tools/build/apkzlib/utils/CachedFileContents;

    .line 429
    invoke-virtual {p2}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->getAlignmentRule()Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    move-result-object v6

    iput-object v6, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->alignmentRule:Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    .line 430
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v6

    iput-object v6, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->extensions:Ljava/util/List;

    .line 431
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v6

    iput-object v6, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->toRun:Ljava/util/List;

    .line 432
    invoke-virtual {p2}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->getNoTimestamps()Z

    move-result v6

    iput-boolean v6, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->noTimestamps:Z

    .line 433
    invoke-virtual {p2}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->getStorageFactory()Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;

    move-result-object v6

    invoke-interface {v6}, Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;->create()Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    move-result-object v6

    iput-object v6, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->storage:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    .line 434
    invoke-virtual {p2}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->getCompressor()Lcom/android/tools/build/apkzlib/zip/Compressor;

    move-result-object v6

    iput-object v6, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->compressor:Lcom/android/tools/build/apkzlib/zip/Compressor;

    .line 435
    invoke-virtual {p2}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->getCoverEmptySpaceUsingExtraField()Z

    move-result v6

    iput-boolean v6, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->coverEmptySpaceUsingExtraField:Z

    .line 436
    invoke-virtual {p2}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->getAutoSortFiles()Z

    move-result v6

    iput-boolean v6, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->autoSortFiles:Z

    .line 437
    invoke-virtual {p2}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->getVerifyLogFactory()Lcom/google/common/base/Supplier;

    move-result-object v6

    iput-object v6, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->verifyLogFactory:Lcom/google/common/base/Supplier;

    .line 438
    invoke-interface {v6}, Lcom/google/common/base/Supplier;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    iput-object v6, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    .line 439
    invoke-virtual {p2}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->getSkipValidation()Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->skipValidation:Z

    .line 444
    sget-object p2, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->CLOSED:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    .line 445
    iput-object v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    .line 447
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 448
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->openReadOnlyIfClosed()V

    goto :goto_1

    :cond_1
    if-nez p3, :cond_6

    const/4 p2, 0x1

    .line 452
    iput-boolean p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    .line 455
    :goto_1
    invoke-static {}, Lcom/google/common/collect/Maps;->newHashMap()Ljava/util/HashMap;

    move-result-object p2

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    .line 456
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object p2

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->uncompressedEntries:Ljava/util/List;

    .line 457
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object p2

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->linkingEntries:Ljava/util/List;

    .line 458
    iput-wide v4, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->extraDirectoryOffset:J

    .line 461
    :try_start_0
    iget-object p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object p3, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->CLOSED:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    if-eq p2, p3, :cond_3

    .line 464
    iget-object p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide p2

    const-wide v4, 0xffffffffL

    cmp-long p2, p2, v4

    if-gtz p2, :cond_2

    .line 469
    iget-object p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide p2

    invoke-virtual {v1, p2, p3}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->extend(J)V

    .line 470
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->readData()V

    goto :goto_2

    .line 466
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p2, "File exceeds size limit of 4294967295."

    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 474
    :cond_3
    :goto_2
    iget-object p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-nez p2, :cond_4

    .line 475
    new-array p2, v3, [B

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdComment:[B

    .line 479
    :cond_4
    iget-object p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object p3, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->CLOSED:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    if-eq p2, p3, :cond_5

    .line 480
    new-instance p2, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda5;

    invoke-direct {p2}, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda5;-><init>()V

    invoke-direct {p0, p2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->notify(Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;)V
    :try_end_0
    .catch Lcom/android/tools/build/apkzlib/zip/compress/Zip64NotSupportedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/google/common/base/VerifyException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    return-void

    :catch_0
    move-exception p0

    .line 487
    new-instance p2, Ljava/lang/RuntimeException;

    .line 488
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "Internal error when trying to read zip file \'"

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_1
    move-exception p0

    .line 485
    new-instance p2, Ljava/io/IOException;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "Failed to read zip file \'"

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_2
    move-exception p0

    .line 483
    throw p0

    .line 450
    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string p1, "File does not exist but read-only mode requested"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private add(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Lcom/android/tools/build/apkzlib/zip/StoredEntry;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1805
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->uncompressedEntries:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1806
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->processAllReadyEntries()V

    return-object p1
.end method

.method private add(Ljava/lang/String;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Z)Lcom/android/tools/build/apkzlib/zip/StoredEntry;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1760
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->checkNotInReadOnlyMode()V

    .line 1765
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->processAllReadyEntries()V

    .line 1767
    invoke-direct {p0, p1, p2, p3}, Lcom/android/tools/build/apkzlib/zip/ZFile;->makeStoredEntry(Ljava/lang/String;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Z)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    move-result-object p0

    return-object p0
.end method

.method private addAllRecursively(Ljava/io/File;Ljava/io/File;Lcom/google/common/base/Predicate;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Lcom/google/common/base/Predicate<",
            "-",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2574
    invoke-static {p1, p2}, Lcom/google/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2575
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 2576
    :cond_0
    invoke-virtual {p2}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/net/URI;->relativize(Ljava/net/URI;)Ljava/net/URI;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 2582
    :goto_0
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2583
    invoke-interface {p3, p1}, Lcom/google/common/base/Predicate;->apply(Ljava/lang/Object;)Z

    move-result p2

    .line 2585
    invoke-static {}, Lcom/google/common/io/Closer;->create()Lcom/google/common/io/Closer;

    move-result-object p3

    .line 2586
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {p3, v1}, Lcom/google/common/io/Closer;->register(Ljava/io/Closeable;)Ljava/io/Closeable;

    move-result-object p1

    check-cast p1, Ljava/io/FileInputStream;

    .line 2587
    invoke-virtual {p0, v0, p1, p2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;Z)Lcom/android/tools/build/apkzlib/zip/StoredEntry;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p3, :cond_1

    .line 2588
    invoke-virtual {p3}, Lcom/google/common/io/Closer;->close()V

    :cond_1
    return-void

    :catchall_0
    move-exception p0

    if-eqz p3, :cond_2

    .line 2585
    :try_start_1
    invoke-virtual {p3}, Lcom/google/common/io/Closer;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p0

    .line 2591
    :cond_3
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 2593
    invoke-virtual {p1, p2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_5

    .line 2594
    invoke-static {}, Lcom/google/common/io/Closer;->create()Lcom/google/common/io/Closer;

    move-result-object v1

    .line 2595
    :try_start_2
    new-instance v3, Ljava/io/ByteArrayInputStream;

    new-array v4, v2, [B

    invoke-direct {v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v1, v3}, Lcom/google/common/io/Closer;->register(Ljava/io/Closeable;)Ljava/io/Closeable;

    move-result-object v3

    check-cast v3, Ljava/io/InputStream;

    .line 2596
    invoke-virtual {p0, v0, v3, v2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;Z)Lcom/android/tools/build/apkzlib/zip/StoredEntry;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v1, :cond_5

    .line 2597
    invoke-virtual {v1}, Lcom/google/common/io/Closer;->close()V

    goto :goto_3

    :catchall_2
    move-exception p0

    if-eqz v1, :cond_4

    .line 2594
    :try_start_3
    invoke-virtual {v1}, Lcom/google/common/io/Closer;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw p0

    .line 2601
    :cond_5
    :goto_3
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 2603
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p1, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 2604
    array-length v0, p1

    :goto_4
    if-ge v2, v0, :cond_6

    aget-object v1, p1, v2

    .line 2605
    invoke-direct {p0, v1, p2, p3}, Lcom/android/tools/build/apkzlib/zip/ZFile;->addAllRecursively(Ljava/io/File;Ljava/io/File;Lcom/google/common/base/Predicate;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_6
    return-void
.end method

.method private addToEntries(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1969
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getDataDescriptorType()Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    move-result-object v0

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->NO_DATA_DESCRIPTOR:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    const-string v1, "newEntry has data descriptor"

    .line 1968
    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 1978
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    .line 1979
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v0, :cond_1

    .line 1982
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 1983
    const-string v4, "File to replace at %s is null"

    .line 1984
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v5

    .line 1983
    invoke-static {v1, v4, v5, v6}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;J)Ljava/lang/Object;

    .line 1985
    invoke-virtual {v1, v3}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->delete(Z)V

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 1990
    :goto_1
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;->ANYWHERE:Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    invoke-direct {p0, p1, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->positionInFile(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v0

    .line 1991
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1993
    iput-boolean v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    .line 1995
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda9;

    invoke-direct {v0, p1, v1}, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda9;-><init>(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V

    invoke-direct {p0, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->notify(Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;)V

    return-void
.end method

.method private appendCentralDirectory()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1481
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->OPEN_RW:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    const-string v1, "state != ZipFileState.OPEN_RW"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 1482
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    const-string v1, "raf == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1484
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    const-string v1, "directoryEntry != null"

    if-eqz v0, :cond_2

    .line 1485
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-static {v2, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    return-void

    .line 1489
    :cond_2
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1491
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;

    .line 1492
    const-string v1, "newDirectory != null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1494
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->toBytes()[B

    move-result-object v0

    .line 1495
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v1

    .line 1503
    invoke-virtual {p0, v1, v2, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directWrite(J[B)V

    return-void
.end method

.method private appendEocd()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1578
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->OPEN_RW:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "state != ZipFileState.OPEN_RW"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 1579
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    const-string v1, "raf == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1580
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const-string v1, "eocdEntry == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1582
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/Eocd;

    .line 1583
    const-string v1, "eocd == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1585
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->toBytes()[B

    move-result-object v0

    .line 1586
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v1

    .line 1588
    invoke-virtual {p0, v1, v2, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directWrite(J[B)V

    return-void
.end method

.method private checkNotInReadOnlyMode()V
    .locals 1

    .line 1006
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->readOnly:Z

    if-nez p0, :cond_0

    return-void

    .line 1007
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Illegal operation in read only model"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private chooseAlignment(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2050
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object p1

    .line 2051
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCompressionInfoWithWait()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    move-result-object v0

    .line 2053
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getMethod()Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    move-result-object v0

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->STORE:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    if-eq v0, v1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 2057
    :cond_0
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->alignmentRule:Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/tools/build/apkzlib/zip/AlignmentRule;->alignment(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private computeCentralDirectory()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1445
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->OPEN_RW:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    const-string v1, "state != ZipFileState.OPEN_RW"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 1446
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    const-string v1, "raf == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1447
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    const-string v0, "directoryEntry != null"

    invoke-static {v2, v0}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 1449
    invoke-static {}, Lcom/google/common/collect/Sets;->newHashSet()Ljava/util/HashSet;

    move-result-object v0

    .line 1450
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 1451
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1454
    :cond_2
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->linkingEntries:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1460
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->truncate()V

    .line 1462
    invoke-static {v0, p0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->makeFromEntries(Ljava/util/Set;Lcom/android/tools/build/apkzlib/zip/ZFile;)Lcom/android/tools/build/apkzlib/zip/CentralDirectory;

    move-result-object v7

    .line 1463
    invoke-virtual {v7}, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->toBytes()[B

    move-result-object v0

    .line 1464
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->extraDirectoryOffset:J

    add-long/2addr v3, v1

    .line 1466
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    array-length v2, v0

    int-to-long v5, v2

    add-long/2addr v5, v3

    invoke-virtual {v1, v5, v6}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->extend(J)V

    .line 1468
    array-length v1, v0

    if-lez v1, :cond_3

    .line 1469
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    array-length v0, v0

    int-to-long v0, v0

    add-long v5, v3, v0

    .line 1470
    invoke-virtual/range {v2 .. v7}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->add(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    :cond_3
    return-void
.end method

.method private computeEocd()V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1534
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object v2, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->OPEN_RW:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    const-string v2, "state != ZipFileState.OPEN_RW"

    invoke-static {v1, v2}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 1535
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    const-string v2, "raf == null"

    invoke-static {v1, v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1536
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-nez v1, :cond_1

    .line 1537
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    const-string v2, "directoryEntry == null && !entries.isEmpty()"

    invoke-static {v1, v2}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 1543
    :cond_1
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v1, :cond_3

    .line 1544
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;

    .line 1546
    const-string v2, "Central directory is null"

    invoke-static {v1, v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1548
    iget-object v2, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v5

    .line 1549
    iget-object v2, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v7

    .line 1550
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->getEntries()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    iget-object v2, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    iget-object v9, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->linkingEntries:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    add-int/2addr v2, v9

    if-ne v1, v2, :cond_2

    move v1, v3

    goto :goto_1

    :cond_2
    move v1, v4

    :goto_1
    invoke-static {v1}, Lcom/google/common/base/Verify;->verify(Z)V

    goto :goto_2

    .line 1555
    :cond_3
    iget-wide v5, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->extraDirectoryOffset:J

    const-wide/16 v7, 0x0

    :goto_2
    move-wide v12, v5

    move-wide v14, v7

    .line 1558
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdComment:[B

    if-eqz v1, :cond_4

    goto :goto_3

    :cond_4
    move v3, v4

    :goto_3
    invoke-static {v3}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 1559
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/Eocd;

    iget-object v2, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    iget-object v3, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->linkingEntries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v2, v3

    int-to-long v10, v2

    iget-object v2, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdComment:[B

    move-object v9, v1

    move-object/from16 v16, v2

    invoke-direct/range {v9 .. v16}, Lcom/android/tools/build/apkzlib/zip/Eocd;-><init>(JJJ[B)V

    const/4 v2, 0x0

    .line 1560
    iput-object v2, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdComment:[B

    .line 1562
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/Eocd;->toBytes()[B

    move-result-object v2

    .line 1563
    iget-object v3, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size()J

    move-result-wide v5

    .line 1565
    iget-object v3, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    array-length v4, v2

    int-to-long v7, v4

    add-long/2addr v7, v5

    invoke-virtual {v3, v7, v8}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->extend(J)V

    .line 1567
    iget-object v4, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    array-length v2, v2

    int-to-long v2, v2

    add-long v7, v5, v2

    invoke-virtual/range {v4 .. v9}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->add(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v1

    iput-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    return-void
.end method

.method private createSources(ZLcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/google/common/util/concurrent/SettableFuture;Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;)Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;",
            "Lcom/google/common/util/concurrent/SettableFuture<",
            "Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;",
            ">;",
            "Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;",
            ")",
            "Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 1862
    iget-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->compressor:Lcom/android/tools/build/apkzlib/zip/Compressor;

    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->storage:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    invoke-interface {p1, p2, v0}, Lcom/android/tools/build/apkzlib/zip/Compressor;->compress(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    .line 1863
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFile$2;

    invoke-direct {v0, p0, p3, p4}, Lcom/android/tools/build/apkzlib/zip/ZFile$2;-><init>(Lcom/android/tools/build/apkzlib/zip/ZFile;Lcom/google/common/util/concurrent/SettableFuture;Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;)V

    .line 1878
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object p0

    .line 1863
    invoke-static {p1, v0, p0}, Lcom/google/common/util/concurrent/Futures;->addCallback(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    .line 1880
    new-instance p0, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda4;

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda4;-><init>()V

    .line 1881
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object p3

    invoke-static {p1, p0, p3}, Lcom/google/common/util/concurrent/Futures;->transform(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/common/base/Function;Ljava/util/concurrent/Executor;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    .line 1882
    new-instance p1, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;

    invoke-direct {p1, p0}, Lcom/android/tools/build/apkzlib/zip/LazyDelegateByteSource;-><init>(Lcom/google/common/util/concurrent/ListenableFuture;)V

    .line 1884
    new-instance p0, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    invoke-direct {p0, p2, p1}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;-><init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)V

    return-object p0

    .line 1886
    :cond_0
    new-instance p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    sget-object p1, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->STORE:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    .line 1888
    invoke-virtual {p2}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->size()J

    move-result-wide v0

    invoke-direct {p0, p4, p1, v0, v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;-><init>(Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;Lcom/android/tools/build/apkzlib/zip/CompressionMethod;J)V

    .line 1886
    invoke-virtual {p3, p0}, Lcom/google/common/util/concurrent/SettableFuture;->set(Ljava/lang/Object;)Z

    .line 1889
    new-instance p0, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    invoke-direct {p0, p2, p2}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;-><init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)V

    return-object p0
.end method

.method private deleteDirectoryAndEocd()V
    .locals 3

    .line 1378
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1379
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v2, v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->remove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    .line 1380
    iput-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 1383
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v0, :cond_2

    .line 1384
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v2, v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->remove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    .line 1386
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/Eocd;

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 1387
    :goto_0
    invoke-static {v2}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 1388
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getComment()[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdComment:[B

    .line 1389
    iput-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    :cond_2
    return-void
.end method

.method private innerClose()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1612
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->CLOSED:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    if-ne v0, v1, :cond_0

    return-void

    .line 1616
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "raf == null"

    invoke-static {v0, v2, v1}, Lcom/google/common/base/Verify;->verifyNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1618
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    const/4 v0, 0x0

    .line 1619
    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    .line 1620
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->CLOSED:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    iput-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    .line 1621
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->closedControl:Lcom/android/tools/build/apkzlib/utils/CachedFileContents;

    if-nez v1, :cond_1

    .line 1622
    new-instance v1, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->file:Ljava/io/File;

    invoke-direct {v1, v2}, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;-><init>(Ljava/io/File;)V

    iput-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->closedControl:Lcom/android/tools/build/apkzlib/utils/CachedFileContents;

    .line 1625
    :cond_1
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->closedControl:Lcom/android/tools/build/apkzlib/utils/CachedFileContents;

    invoke-virtual {p0, v0}, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->closed(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$addAllRecursively$6(Ljava/io/File;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$addAllRecursively$7(Ljava/io/File;Ljava/io/File;)I
    .locals 0

    .line 2603
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$addToEntries$5(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/ZFileExtension;)Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1995
    invoke-virtual {p2, p0, p1}, Lcom/android/tools/build/apkzlib/zip/ZFileExtension;->added(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$close$4(Lcom/android/tools/build/apkzlib/zip/ZFileExtension;)Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1366
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ZFileExtension;->closed()V

    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$delete$1(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/ZFileExtension;)Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 996
    invoke-virtual {p1, p0}, Lcom/android/tools/build/apkzlib/zip/ZFileExtension;->removed(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readData$0(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 686
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v0

    .line 687
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getOffset()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 688
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getInFileSize()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 684
    const-string v0, "\'%s\' (offset: %d, size: %d)"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$recomputeAndWriteCentralDirectoryAndEocd$3(Lcom/android/tools/build/apkzlib/zip/ZFileExtension;)Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1248
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ZFileExtension;->entriesWritten()V

    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$update$2(Lcom/android/tools/build/apkzlib/zip/ZFileExtension;)Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1056
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ZFileExtension;->updated()V

    const/4 p0, 0x0

    return-object p0
.end method

.method private makeStoredEntry(Ljava/lang/String;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Z)Lcom/android/tools/build/apkzlib/zip/StoredEntry;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v8, p0

    move-object/from16 v9, p2

    .line 1822
    invoke-static {}, Lcom/google/common/hash/Hashing;->crc32()Lcom/google/common/hash/HashFunction;

    move-result-object v0

    invoke-virtual {v9, v0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->hash(Lcom/google/common/hash/HashFunction;)Lcom/google/common/hash/HashCode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/common/hash/HashCode;->padToLong()J

    move-result-wide v10

    .line 1824
    invoke-static/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/EncodeUtils;->canAsciiEncode(Ljava/lang/String;)Z

    move-result v0

    const/4 v12, 0x1

    xor-int/2addr v0, v12

    .line 1826
    invoke-static {}, Lcom/google/common/util/concurrent/SettableFuture;->create()Lcom/google/common/util/concurrent/SettableFuture;

    move-result-object v13

    .line 1827
    invoke-static {v0}, Lcom/android/tools/build/apkzlib/zip/GPFlags;->make(Z)Lcom/android/tools/build/apkzlib/zip/GPFlags;

    move-result-object v6

    .line 1828
    new-instance v14, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-object/from16 v1, p1

    .line 1830
    invoke-static {v1, v6}, Lcom/android/tools/build/apkzlib/zip/EncodeUtils;->encode(Ljava/lang/String;Lcom/android/tools/build/apkzlib/zip/GPFlags;)[B

    move-result-object v2

    invoke-virtual/range {p2 .. p2}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->size()J

    move-result-wide v3

    move-object v0, v14

    move-object v5, v13

    move-object v7, p0

    invoke-direct/range {v0 .. v7}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;-><init>(Ljava/lang/String;[BJLjava/util/concurrent/Future;Lcom/android/tools/build/apkzlib/zip/GPFlags;Lcom/android/tools/build/apkzlib/zip/ZFile;)V

    .line 1831
    invoke-virtual {v14, v10, v11}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->setCrc32(J)V

    .line 1839
    invoke-virtual {v14}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getOffset()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v12, 0x0

    :goto_0
    invoke-static {v12}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 1840
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    move/from16 v1, p3

    .line 1841
    invoke-direct {p0, v1, v9, v13, v14}, Lcom/android/tools/build/apkzlib/zip/ZFile;->createSources(ZLcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/google/common/util/concurrent/SettableFuture;Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;)Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    move-result-object v1

    iget-object v2, v8, Lcom/android/tools/build/apkzlib/zip/ZFile;->storage:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    invoke-direct {v0, v14, p0, v1, v2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;-><init>(Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;Lcom/android/tools/build/apkzlib/zip/ZFile;Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V

    return-object v0
.end method

.method private notify(Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction<",
            "Lcom/android/tools/build/apkzlib/zip/ZFileExtension;",
            "Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2341
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->extensions:Ljava/util/List;

    invoke-static {v0}, Lcom/google/common/collect/Lists;->newArrayList(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/ZFileExtension;

    .line 2342
    invoke-interface {p1, v1}, Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;

    if-eqz v1, :cond_0

    .line 2344
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->toRun:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2348
    :cond_1
    iget-boolean p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->isNotifying:Z

    if-nez p1, :cond_3

    const/4 p1, 0x1

    .line 2349
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->isNotifying:Z

    :goto_1
    const/4 p1, 0x0

    .line 2352
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->toRun:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 2353
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->toRun:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;

    .line 2354
    invoke-interface {v0}, Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 2357
    :cond_2
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->isNotifying:Z

    goto :goto_2

    :catchall_0
    move-exception v0

    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->isNotifying:Z

    .line 2358
    throw v0

    :cond_3
    :goto_2
    return-void
.end method

.method public static openReadOnly(Ljava/io/File;)Lcom/android/tools/build/apkzlib/zip/ZFile;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 511
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;-><init>()V

    invoke-static {p0, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->openReadOnly(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;)Lcom/android/tools/build/apkzlib/zip/ZFile;

    move-result-object p0

    return-object p0
.end method

.method public static openReadOnly(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;)Lcom/android/tools/build/apkzlib/zip/ZFile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 524
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFile;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;-><init>(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;Z)V

    return-object v0
.end method

.method public static openReadWrite(Ljava/io/File;)Lcom/android/tools/build/apkzlib/zip/ZFile;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 541
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;-><init>()V

    invoke-static {p0, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->openReadWrite(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;)Lcom/android/tools/build/apkzlib/zip/ZFile;

    move-result-object p0

    return-object p0
.end method

.method public static openReadWrite(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;)Lcom/android/tools/build/apkzlib/zip/ZFile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 559
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFile;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;-><init>(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;Z)V

    return-object v0
.end method

.method private packIfNecessary()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1277
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->coverEmptySpaceUsingExtraField:Z

    if-nez v0, :cond_0

    return-void

    .line 1281
    :cond_0
    new-instance v0, Ljava/util/TreeSet;

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->COMPARE_BY_START:Ljava/util/Comparator;

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    .line 1283
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/SortedSet;->addAll(Ljava/util/Collection;)Z

    .line 1285
    invoke-interface {v0}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 1286
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 1287
    const-string v3, "Entry at %s is null"

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;J)Ljava/lang/Object;

    .line 1289
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v3, v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->before(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1290
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    .line 1294
    :cond_2
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getLocalExtra()Lcom/android/tools/build/apkzlib/zip/ExtraField;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->size()I

    move-result v3

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v1

    add-int/2addr v3, v1

    const/16 v1, 0x7fff

    if-le v3, v1, :cond_1

    .line 1300
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;->LOWEST_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    invoke-direct {p0, v2, v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->reAdd(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method private positionInFile(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/build/apkzlib/zip/StoredEntry;",
            "Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;",
            ")",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "Lcom/android/tools/build/apkzlib/zip/StoredEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 2014
    invoke-direct/range {p0 .. p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->deleteDirectoryAndEocd()V

    .line 2015
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getInFileSize()J

    move-result-wide v2

    .line 2016
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getLocalHeaderSize()I

    move-result v1

    .line 2017
    invoke-direct/range {p0 .. p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->chooseAlignment(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)I

    move-result v4

    .line 2021
    invoke-virtual/range {p2 .. p2}, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;->ordinal()I

    move-result v5

    if-eqz v5, :cond_1

    const/4 v6, 0x1

    if-ne v5, v6, :cond_0

    .line 2023
    sget-object v5, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;->FIRST_FIT:Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

    goto :goto_0

    .line 2029
    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 2026
    :cond_1
    sget-object v5, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;->BEST_FIT:Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

    :goto_0
    move-object v8, v5

    .line 2032
    iget-object v5, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    int-to-long v6, v1

    int-to-long v9, v4

    move-object v1, v5

    move-wide v4, v6

    move-wide v6, v9

    invoke-virtual/range {v1 .. v8}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->locateFree(JJJLcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;)J

    move-result-wide v12

    .line 2033
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getInFileSize()J

    move-result-wide v1

    add-long v14, v12, v1

    .line 2034
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size()J

    move-result-wide v1

    cmp-long v1, v14, v1

    if-lez v1, :cond_2

    .line 2035
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v1, v14, v15}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->extend(J)V

    .line 2038
    :cond_2
    iget-object v11, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    move-object/from16 v16, p1

    invoke-virtual/range {v11 .. v16}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->add(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v0

    return-object v0
.end method

.method private processAllReadyEntries()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1911
    :goto_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->uncompressedEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1912
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->uncompressedEntries:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 1913
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v2

    .line 1914
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCompressionInfo()Ljava/util/concurrent/Future;

    move-result-object v2

    .line 1915
    invoke-interface {v2}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v3

    if-nez v3, :cond_0

    return-void

    .line 1922
    :cond_0
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->uncompressedEntries:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1925
    :try_start_0
    invoke-interface {v2}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1935
    invoke-direct {p0, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->addToEntries(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V

    goto :goto_0

    :catch_0
    move-exception p0

    .line 1932
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Failed to obtain compression information for entry"

    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p0

    .line 1927
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Impossible I/O exception: get for already computed future throws InterruptedException"

    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_1
    return-void
.end method

.method private processAllReadyEntriesWithWait()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1946
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->processAllReadyEntries()V

    .line 1947
    :goto_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->uncompressedEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1952
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->uncompressedEntries:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 1953
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v0

    .line 1954
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCompressionInfoWithWait()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    .line 1956
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->processAllReadyEntries()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private reAdd(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1315
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1316
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 1317
    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1318
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x1

    if-ne v2, p1, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 1320
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->loadSourceIntoMemory()V

    .line 1322
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v2, v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->remove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    .line 1323
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1324
    invoke-direct {p0, p1, p2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->positionInFile(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object p1

    .line 1325
    iget-object p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1326
    iput-boolean v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    return-void
.end method

.method private readCentralDirectory()V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 854
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const-string v1, "eocdEntry == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 855
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/Eocd;

    const-string v1, "eocdEntry.getStore() == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 856
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->CLOSED:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    const-string v1, "state == ZipFileState.CLOSED"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 857
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    const-string v1, "raf == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 858
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    const-string v0, "directoryEntry != null"

    invoke-static {v2, v0}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 860
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/Eocd;

    .line 862
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getDirectorySize()J

    move-result-wide v1

    const-wide/32 v3, 0x7fffffff

    cmp-long v3, v1, v3

    .line 863
    const-string v4, "."

    if-gtz v3, :cond_5

    .line 867
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getDirectoryOffset()J

    move-result-wide v5

    add-long/2addr v5, v1

    .line 868
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v7

    cmp-long v3, v5, v7

    if-eqz v3, :cond_3

    .line 871
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getDirectoryOffset()J

    move-result-wide v7

    const-wide/16 v9, 0x1

    sub-long v9, v5, v9

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 875
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v11

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v13, "Central directory is stored in ["

    invoke-direct {v3, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, " - "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "] and EOCD starts at "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 883
    iget-object v4, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v4}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v7

    cmp-long v4, v5, v7

    if-gtz v4, :cond_2

    .line 886
    iget-object v4, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    invoke-interface {v4, v3}, Lcom/android/tools/build/apkzlib/zip/VerifyLog;->log(Ljava/lang/String;)V

    goto :goto_2

    .line 884
    :cond_2
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 890
    :cond_3
    :goto_2
    invoke-static {v1, v2}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v1

    new-array v1, v1, [B

    .line 891
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getDirectoryOffset()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3, v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directFullyRead(J[B)V

    .line 895
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getTotalRecords()J

    move-result-wide v2

    iget-object v4, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->storage:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    .line 894
    invoke-static {v1, v2, v3, p0, v4}, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->makeFromData(Ljava/nio/ByteBuffer;JLcom/android/tools/build/apkzlib/zip/ZFile;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)Lcom/android/tools/build/apkzlib/zip/CentralDirectory;

    move-result-object v10

    .line 896
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getDirectorySize()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_4

    .line 897
    iget-object v5, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    .line 899
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getDirectoryOffset()J

    move-result-wide v6

    .line 900
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getDirectoryOffset()J

    move-result-wide v1

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getDirectorySize()J

    move-result-wide v3

    add-long v8, v1, v3

    .line 898
    invoke-virtual/range {v5 .. v10}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->add(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    :cond_4
    return-void

    .line 864
    :cond_5
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Cannot read central directory with size "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private readData()V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 629
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object v2, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->CLOSED:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    const-string v2, "state == ZipFileState.CLOSED"

    invoke-static {v1, v2}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 630
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    const-string v2, "raf == null"

    invoke-static {v1, v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 632
    invoke-direct/range {p0 .. p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->readEocd()V

    .line 633
    invoke-direct/range {p0 .. p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->readCentralDirectory()V

    .line 641
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const-wide/16 v5, 0x0

    if-eqz v1, :cond_b

    .line 642
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;

    .line 643
    const-string v2, "Central directory is null"

    invoke-static {v1, v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 647
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->getEntries()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-wide v7, v5

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 648
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getOffset()J

    move-result-wide v10

    .line 649
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getInFileSize()J

    move-result-wide v12

    add-long v15, v10, v12

    cmp-long v9, v10, v5

    if-ltz v9, :cond_2

    move v9, v3

    goto :goto_2

    :cond_2
    move v9, v4

    .line 664
    :goto_2
    const-string v12, "start < 0"

    new-array v13, v4, [Ljava/lang/Object;

    invoke-static {v9, v12, v13}, Lcom/google/common/base/Verify;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 665
    iget-object v9, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size()J

    move-result-wide v12

    cmp-long v9, v15, v12

    if-gez v9, :cond_3

    move v9, v3

    goto :goto_3

    :cond_3
    move v9, v4

    :goto_3
    const-string v12, "end >= map.size()"

    new-array v13, v4, [Ljava/lang/Object;

    invoke-static {v9, v12, v13}, Lcom/google/common/base/Verify;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 667
    iget-object v9, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v9, v10, v11}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->at(J)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v9

    .line 668
    invoke-static {v9}, Lcom/google/common/base/Verify;->verifyNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 672
    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getEnd()J

    move-result-wide v12

    cmp-long v12, v12, v15

    if-gez v12, :cond_4

    goto :goto_4

    .line 706
    :cond_4
    iget-object v9, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    move-wide v12, v15

    move-object v14, v2

    invoke-virtual/range {v9 .. v14}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->add(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v9

    .line 707
    iget-object v10, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v10, v2, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    cmp-long v2, v15, v7

    if-lez v2, :cond_1

    move-wide v7, v15

    goto :goto_1

    .line 673
    :cond_5
    :goto_4
    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 674
    iget-object v0, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v0, v9}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->after(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v9

    if-eqz v9, :cond_6

    .line 675
    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v0

    if-nez v0, :cond_6

    move v0, v3

    goto :goto_5

    :cond_6
    move v0, v4

    :goto_5
    invoke-static {v0}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 678
    :cond_7
    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_8

    goto :goto_6

    :cond_8
    move v3, v4

    .line 679
    :goto_6
    invoke-static {v3}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 682
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda8;-><init>()V

    .line 691
    instance-of v3, v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    if-eqz v3, :cond_9

    .line 692
    check-cast v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 693
    invoke-interface {v1, v0}, Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_7

    .line 696
    :cond_9
    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v3

    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getEnd()J

    move-result-wide v5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "Central Directory / EOCD: "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " - "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 699
    :goto_7
    new-instance v3, Ljava/io/IOException;

    .line 701
    invoke-interface {v1, v2}, Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Cannot read entry "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " because it overlaps with "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 714
    :cond_a
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v1

    goto :goto_8

    .line 720
    :cond_b
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-static {v1}, Lcom/google/common/base/Verify;->verifyNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 721
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const-string v2, "EOCD is null"

    invoke-static {v1, v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 722
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v1

    move-wide v7, v5

    :goto_8
    sub-long/2addr v1, v7

    cmp-long v5, v1, v5

    if-ltz v5, :cond_c

    goto :goto_9

    :cond_c
    move v3, v4

    .line 731
    :goto_9
    const-string v4, "extraOffset (%s) < 0"

    invoke-static {v3, v4, v1, v2}, Lcom/google/common/base/Verify;->verify(ZLjava/lang/String;J)V

    .line 732
    iput-wide v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->extraDirectoryOffset:J

    return-void
.end method

.method private readEocd()V
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 741
    iget-object v0, v1, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object v2, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->CLOSED:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v0, v2, :cond_0

    move v0, v4

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    const-string v2, "state == ZipFileState.CLOSED"

    invoke-static {v0, v2}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 742
    iget-object v0, v1, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    const-string v2, "raf == null"

    invoke-static {v0, v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, 0x10015

    int-to-long v5, v0

    .line 749
    iget-object v2, v1, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v7

    cmp-long v2, v5, v7

    if-lez v2, :cond_1

    .line 750
    iget-object v0, v1, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v0

    :cond_1
    move v2, v0

    .line 753
    new-array v5, v2, [B

    .line 754
    iget-object v0, v1, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v6

    int-to-long v8, v2

    sub-long/2addr v6, v8

    invoke-virtual {v1, v6, v7, v5}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directFullyRead(J[B)V

    add-int/lit8 v0, v2, -0x16

    const/4 v7, -0x1

    const-wide/16 v10, -0x1

    move-wide v12, v10

    const/4 v11, 0x0

    const/16 v16, 0x0

    move v10, v0

    move v0, v7

    :goto_1
    if-ltz v10, :cond_5

    if-ne v0, v7, :cond_5

    .line 776
    aget-byte v14, v5, v10

    sget-object v15, Lcom/android/tools/build/apkzlib/zip/ZFile;->EOCD_SIGNATURE:[B

    const/16 v17, 0x3

    aget-byte v6, v15, v17

    if-ne v14, v6, :cond_4

    add-int/lit8 v6, v10, 0x1

    aget-byte v6, v5, v6

    const/4 v14, 0x2

    aget-byte v14, v15, v14

    if-ne v6, v14, :cond_4

    add-int/lit8 v6, v10, 0x2

    aget-byte v6, v5, v6

    aget-byte v14, v15, v4

    if-ne v6, v14, :cond_4

    add-int/lit8 v6, v10, 0x3

    aget-byte v6, v5, v6

    aget-byte v14, v15, v3

    if-ne v6, v14, :cond_4

    sub-int v0, v2, v10

    .line 787
    invoke-static {v5, v10, v0}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 790
    :try_start_0
    new-instance v6, Lcom/android/tools/build/apkzlib/zip/Eocd;

    invoke-direct {v6, v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;-><init>(Ljava/nio/ByteBuffer;)V

    .line 791
    iget-object v0, v1, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v12

    sub-long/2addr v12, v8

    int-to-long v14, v10

    add-long/2addr v12, v14

    .line 797
    invoke-virtual {v6}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getEocdSize()J

    move-result-wide v14

    add-long/2addr v14, v12

    iget-object v0, v1, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v16

    cmp-long v0, v14, v16

    if-eqz v0, :cond_2

    .line 798
    iget-object v0, v1, Lcom/android/tools/build/apkzlib/zip/ZFile;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    .line 802
    invoke-virtual {v6}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getEocdSize()J

    move-result-wide v14

    iget-object v3, v1, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v18, v5

    .line 804
    :try_start_1
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "EOCD starts at "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, " and has "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, " bytes, but file ends at "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 798
    invoke-interface {v0, v3}, Lcom/android/tools/build/apkzlib/zip/VerifyLog;->log(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_3

    :cond_2
    move-object/from16 v18, v5

    :goto_2
    move-object/from16 v16, v6

    move v0, v10

    goto :goto_4

    :catch_1
    move-exception v0

    move-object/from16 v18, v5

    :goto_3
    if-eqz v11, :cond_3

    .line 809
    invoke-virtual {v0, v11}, Ljava/io/IOException;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    move-object v11, v0

    const/4 v0, -0x1

    const/16 v16, 0x0

    goto :goto_4

    :cond_4
    move-object/from16 v18, v5

    :goto_4
    add-int/lit8 v10, v10, -0x1

    move-object/from16 v5, v18

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v7, -0x1

    goto/16 :goto_1

    :cond_5
    move v3, v7

    if-eq v0, v3, :cond_9

    const-wide/16 v2, 0x0

    cmp-long v0, v12, v2

    if-ltz v0, :cond_6

    const/16 v17, 0x1

    goto :goto_5

    :cond_6
    const/16 v17, 0x0

    .line 825
    :goto_5
    invoke-static/range {v17 .. v17}, Lcom/google/common/base/Verify;->verify(Z)V

    const-wide/16 v4, 0x14

    sub-long v4, v12, v4

    cmp-long v0, v4, v2

    if-ltz v0, :cond_8

    const/4 v0, 0x4

    .line 833
    new-array v0, v0, [B

    .line 834
    invoke-virtual {v1, v4, v5, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directFullyRead(J[B)V

    .line 835
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->readUnsigned4Le(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    const-wide/32 v4, 0x7064b50

    cmp-long v0, v2, v4

    if-eqz v0, :cond_7

    goto :goto_6

    .line 837
    :cond_7
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/compress/Zip64NotSupportedException;

    const-string v1, "Zip64 EOCD locator found but Zip64 format is not supported."

    invoke-direct {v0, v1}, Lcom/android/tools/build/apkzlib/zip/compress/Zip64NotSupportedException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 842
    :cond_8
    :goto_6
    iget-object v11, v1, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual/range {v16 .. v16}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getEocdSize()J

    move-result-wide v2

    add-long v14, v12, v2

    invoke-virtual/range {v11 .. v16}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->add(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v0

    iput-object v0, v1, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    return-void

    .line 820
    :cond_9
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "EOCD signature not found in the last "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " bytes of the file."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private recomputeAndWriteCentralDirectoryAndEocd()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/16 v1, 0xa

    move v2, v0

    .line 1230
    :cond_0
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const/4 v4, 0x1

    if-nez v3, :cond_1

    .line 1231
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->reopenRw()V

    .line 1233
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->computeCentralDirectory()V

    move v2, v4

    .line 1236
    :cond_1
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-nez v3, :cond_2

    .line 1239
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->reopenRw()V

    .line 1241
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->computeEocd()V

    move v2, v4

    .line 1244
    :cond_2
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v3, :cond_3

    goto :goto_0

    :cond_3
    move v4, v0

    .line 1246
    :goto_0
    new-instance v3, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda7;

    invoke-direct {v3}, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda7;-><init>()V

    invoke-direct {p0, v3}, Lcom/android/tools/build/apkzlib/zip/ZFile;->notify(Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;)V

    add-int/lit8 v1, v1, -0x1

    if-eqz v1, :cond_6

    if-eqz v4, :cond_4

    .line 1256
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v3, :cond_0

    :cond_4
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v3, :cond_0

    if-eqz v2, :cond_5

    .line 1259
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->reopenRw()V

    .line 1260
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->appendCentralDirectory()V

    .line 1261
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->appendEocd()V

    :cond_5
    return-void

    .line 1253
    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Extensions keep resetting the central directory. This is probably a bug."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private reopenRw()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1654
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->readOnly:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 1656
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object v2, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->OPEN_RW:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    if-ne v0, v2, :cond_0

    return-void

    .line 1661
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object v2, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->OPEN_RO:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    const/4 v3, 0x0

    if-ne v0, v2, :cond_1

    .line 1666
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->innerClose()V

    move v0, v3

    goto :goto_0

    :cond_1
    move v0, v1

    .line 1672
    :goto_0
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object v4, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->CLOSED:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    if-ne v2, v4, :cond_2

    move v2, v1

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_1
    const-string v4, "state != ZpiFileState.CLOSED"

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v2, v4, v5}, Lcom/google/common/base/Verify;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 1673
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    if-nez v2, :cond_3

    goto :goto_2

    :cond_3
    move v1, v3

    :goto_2
    const-string v2, "raf != null"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lcom/google/common/base/Verify;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 1675
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->closedControl:Lcom/android/tools/build/apkzlib/utils/CachedFileContents;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->isValid()Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_3

    .line 1676
    :cond_4
    new-instance v0, Ljava/io/IOException;

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->file:Ljava/io/File;

    .line 1678
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "File \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\' has been modified by an external application."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1683
    :cond_5
    :goto_3
    new-instance v1, Ljava/io/RandomAccessFile;

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->file:Ljava/io/File;

    const-string v3, "rw"

    invoke-direct {v1, v2, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    .line 1684
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->OPEN_RW:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    iput-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    .line 1690
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 1691
    iget-boolean v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->removeDataDescriptor()Z

    move-result v2

    or-int/2addr v2, v3

    iput-boolean v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    goto :goto_4

    :cond_6
    if-eqz v0, :cond_7

    .line 1695
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda5;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->notify(Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;)V

    :cond_7
    return-void
.end method

.method private writeAllFilesToZip()V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1067
    invoke-direct/range {p0 .. p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->reopenRw()V

    .line 1074
    iget-boolean v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->autoSortFiles:Z

    if-eqz v1, :cond_0

    .line 1075
    invoke-virtual/range {p0 .. p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->sortZipContents()V

    goto :goto_0

    .line 1077
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->packIfNecessary()V

    .line 1084
    :goto_0
    invoke-direct/range {p0 .. p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->deleteDirectoryAndEocd()V

    .line 1085
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->truncate()V

    .line 1090
    iget-boolean v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->coverEmptySpaceUsingExtraField:Z

    const-string v4, "Entry at %s is null"

    if-eqz v1, :cond_7

    .line 1096
    new-instance v1, Ljava/util/HashSet;

    iget-object v5, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-direct {v1, v5}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 1097
    invoke-virtual {v5}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 1098
    invoke-virtual {v5}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v7

    invoke-static {v6, v4, v7, v8}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;J)Ljava/lang/Object;

    .line 1100
    iget-object v7, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v7, v5}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->before(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v7

    if-eqz v7, :cond_1

    .line 1101
    invoke-virtual {v7}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->isFree()Z

    move-result v8

    if-nez v8, :cond_2

    goto :goto_1

    .line 1111
    :cond_2
    invoke-virtual {v6}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getLocalExtra()Lcom/android/tools/build/apkzlib/zip/ExtraField;

    move-result-object v8

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->size()I

    move-result v8

    invoke-virtual {v7}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v9

    add-int/2addr v8, v9

    const/16 v9, 0x7fff

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-gt v8, v9, :cond_3

    move v8, v10

    goto :goto_2

    :cond_3
    move v8, v11

    .line 1112
    :goto_2
    invoke-static {v8}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 1117
    invoke-virtual {v6}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->loadSourceIntoMemory()V

    .line 1119
    invoke-virtual {v7}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v8

    .line 1120
    invoke-virtual {v5}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v12

    invoke-virtual {v7}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v14

    add-long/2addr v12, v14

    .line 1125
    invoke-virtual {v6}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v14

    invoke-virtual {v14}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v14

    .line 1126
    iget-object v15, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v15, v5}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->remove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    .line 1127
    iget-object v15, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v15, v14}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    if-ne v5, v15, :cond_4

    goto :goto_3

    :cond_4
    move v10, v11

    :goto_3
    invoke-static {v10}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 1136
    :try_start_0
    invoke-virtual {v6}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getLocalExtra()Lcom/android/tools/build/apkzlib/zip/ExtraField;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->getSegments()Lcom/google/common/collect/ImmutableList;

    move-result-object v5
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    .line 1142
    :catch_0
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object v5

    .line 1145
    :goto_4
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 1147
    invoke-virtual {v5}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object v5

    :cond_5
    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;

    .line 1148
    invoke-interface {v15}, Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;->getHeaderId()I

    move-result v2

    const v3, 0xd935

    if-eq v2, v3, :cond_5

    .line 1149
    invoke-interface {v10, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1150
    invoke-interface {v15}, Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;->size()I

    move-result v2

    add-int/2addr v11, v2

    goto :goto_5

    .line 1156
    :cond_6
    invoke-virtual {v7}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v2

    invoke-virtual {v6}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getLocalExtra()Lcom/android/tools/build/apkzlib/zip/ExtraField;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->size()I

    move-result v5

    move-object v15, v4

    int-to-long v4, v5

    add-long/2addr v2, v4

    int-to-long v4, v11

    sub-long/2addr v2, v4

    .line 1155
    invoke-static {v2, v3}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v2

    .line 1158
    new-instance v3, Lcom/android/tools/build/apkzlib/zip/ExtraField$AlignmentSegment;

    .line 1159
    invoke-direct {v0, v6}, Lcom/android/tools/build/apkzlib/zip/ZFile;->chooseAlignment(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)I

    move-result v4

    invoke-direct {v3, v4, v2}, Lcom/android/tools/build/apkzlib/zip/ExtraField$AlignmentSegment;-><init>(II)V

    .line 1158
    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1161
    new-instance v2, Lcom/android/tools/build/apkzlib/zip/ExtraField;

    invoke-static {v10}, Lcom/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/google/common/collect/ImmutableList;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/android/tools/build/apkzlib/zip/ExtraField;-><init>(Lcom/google/common/collect/ImmutableList;)V

    invoke-virtual {v6, v2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->setLocalExtraNoNotify(Lcom/android/tools/build/apkzlib/zip/ExtraField;)Z

    .line 1162
    iget-object v2, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    iget-object v7, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    add-long v10, v8, v12

    move-object v12, v6

    invoke-virtual/range {v7 .. v12}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->add(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v3

    invoke-interface {v2, v14, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1167
    invoke-virtual {v6}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v2

    const-wide/16 v3, -0x1

    invoke-virtual {v2, v3, v4}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->setOffset(J)V

    move-object v4, v15

    goto/16 :goto_1

    :cond_7
    move-object v15, v4

    .line 1181
    new-instance v1, Ljava/util/TreeMap;

    sget-object v2, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->COMPARE_BY_START:Ljava/util/Comparator;

    invoke-direct {v1, v2}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    .line 1184
    iget-object v2, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 1185
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 1186
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v5

    move-object v7, v15

    invoke-static {v4, v7, v5, v6}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;J)Ljava/lang/Object;

    .line 1187
    invoke-virtual {v4}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getOffset()J

    move-result-wide v5

    const-wide/16 v8, -0x1

    cmp-long v5, v5, v8

    if-nez v5, :cond_8

    .line 1188
    invoke-virtual {v1, v3, v4}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    move-object v15, v7

    goto :goto_6

    .line 1195
    :cond_9
    iget-object v2, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->getFreeAreas()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const/4 v4, 0x0

    .line 1196
    invoke-virtual {v1, v3, v4}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    :cond_a
    const/high16 v2, 0x100000

    .line 1202
    new-array v2, v2, [B

    .line 1203
    invoke-virtual {v1}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 1204
    invoke-virtual {v1, v4}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    if-nez v5, :cond_b

    .line 1206
    invoke-virtual {v4}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v5

    .line 1207
    invoke-virtual {v4}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v6

    new-array v4, v5, [B

    invoke-virtual {v0, v6, v7, v4}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directWrite(J[B)V

    goto :goto_8

    .line 1209
    :cond_b
    invoke-virtual {v4}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v6

    invoke-direct {v0, v5, v6, v7, v2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->writeEntry(Lcom/android/tools/build/apkzlib/zip/StoredEntry;J[B)V

    goto :goto_8

    :cond_c
    return-void
.end method

.method private writeEntry(Lcom/android/tools/build/apkzlib/zip/StoredEntry;J[B)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v7, p4

    .line 1404
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getDataDescriptorType()Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    move-result-object v1

    sget-object v2, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->NO_DATA_DESCRIPTOR:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    const/4 v3, 0x1

    const/4 v8, 0x0

    if-ne v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v8

    :goto_0
    const-string v2, "Cannot write entries with a data descriptor."

    .line 1403
    invoke-static {v1, v2}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 1406
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    const-string v2, "raf == null"

    invoke-static {v1, v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1407
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object v2, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->OPEN_RW:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    if-ne v1, v2, :cond_1

    goto :goto_1

    :cond_1
    move v3, v8

    :goto_1
    const-string v1, "state != ZipFileState.OPEN_RW"

    invoke-static {v3, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 1412
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getLocalHeaderSize()I

    move-result v1

    .line 1413
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getLocalExtra()Lcom/android/tools/build/apkzlib/zip/ExtraField;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->getSegments()Lcom/google/common/collect/ImmutableList;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;

    .line 1414
    instance-of v4, v3, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;

    if-eqz v4, :cond_2

    .line 1415
    check-cast v3, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;

    move-wide/from16 v9, p2

    invoke-virtual {v3, v1, v9, v10}, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->setOffset(IJ)V

    goto :goto_2

    :cond_2
    move-wide/from16 v9, p2

    goto :goto_2

    :cond_3
    move-object/from16 v11, p1

    move-wide/from16 v9, p2

    .line 1418
    invoke-virtual {v11, v7}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->toHeaderData([B)I

    move-result v1

    .line 1421
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getSource()Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->getRawByteSource()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->openStream()Ljava/io/InputStream;

    move-result-object v12

    move-wide v13, v9

    .line 1422
    :goto_3
    :try_start_0
    array-length v2, v7

    sub-int/2addr v2, v1

    invoke-virtual {v12, v7, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-gez v2, :cond_6

    if-lez v1, :cond_4

    goto :goto_4

    :cond_4
    if-eqz v12, :cond_5

    .line 1428
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V

    .line 1433
    :cond_5
    invoke-virtual/range {p1 .. p3}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->replaceSourceFromZip(J)V

    return-void

    :cond_6
    :goto_4
    const/4 v3, -0x1

    if-ne v2, v3, :cond_7

    move v2, v8

    :cond_7
    add-int v15, v2, v1

    const/4 v5, 0x0

    move-object/from16 v1, p0

    move-wide v2, v13

    move-object/from16 v4, p4

    move v6, v15

    .line 1424
    :try_start_1
    invoke-virtual/range {v1 .. v6}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directWrite(J[BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-long v1, v15

    add-long/2addr v13, v1

    move v1, v8

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v12, :cond_8

    .line 1421
    :try_start_2
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_5
    throw v1
.end method


# virtual methods
.method public add(Ljava/lang/String;Ljava/io/InputStream;Z)Lcom/android/tools/build/apkzlib/zip/StoredEntry;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1731
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->storage:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    invoke-interface {v0, p2}, Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;->fromStream(Ljava/io/InputStream;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p2

    invoke-direct {p0, p1, p2, p3}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Z)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    move-result-object p0

    return-object p0
.end method

.method public add(Ljava/lang/String;Lcom/google/common/io/ByteSource;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1751
    invoke-virtual {p2}, Lcom/google/common/io/ByteSource;->sizeIfKnown()Lcom/google/common/base/Optional;

    move-result-object v0

    .line 1752
    invoke-virtual {v0}, Lcom/google/common/base/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1755
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;

    invoke-virtual {v0}, Lcom/google/common/base/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-direct {v1, p2, v2, v3}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;-><init>(Lcom/google/common/io/ByteSource;J)V

    invoke-direct {p0, p1, v1, p3}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Z)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    return-void

    .line 1753
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Can only add ByteSources with known size"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public add(Ljava/lang/String;Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1710
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->checkNotInReadOnlyMode()V

    const/4 v0, 0x1

    .line 1711
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;Z)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    return-void
.end method

.method public addAllRecursively(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2540
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->checkNotInReadOnlyMode()V

    .line 2541
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->addAllRecursively(Ljava/io/File;Lcom/google/common/base/Predicate;)V

    return-void
.end method

.method public addAllRecursively(Ljava/io/File;Lcom/google/common/base/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lcom/google/common/base/Predicate<",
            "-",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2554
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->checkNotInReadOnlyMode()V

    .line 2556
    invoke-direct {p0, p1, p1, p2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->addAllRecursively(Ljava/io/File;Ljava/io/File;Lcom/google/common/base/Predicate;)V

    return-void
.end method

.method public addLink(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 1772
    invoke-virtual/range {v0 .. v6}, Lcom/android/tools/build/apkzlib/zip/ZFile;->addNestedLink(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Ljava/lang/String;Lcom/android/tools/build/apkzlib/zip/StoredEntry;JZ)V

    return-void
.end method

.method addNestedLink(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Ljava/lang/String;Lcom/android/tools/build/apkzlib/zip/StoredEntry;JZ)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v9, p0

    move-object v10, p1

    const/4 v0, 0x1

    const/4 v11, 0x0

    if-eqz v10, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    move v1, v11

    .line 1777
    :goto_0
    const-string v2, "linkedEntry is null"

    invoke-static {v1, v2}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 1778
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getOffset()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-gez v1, :cond_1

    move v1, v0

    goto :goto_1

    :cond_1
    move v1, v11

    :goto_1
    const-string v2, "linkedEntry is not new file"

    invoke-static {v1, v2}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 1779
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->isLinkingEntry()Z

    move-result v1

    xor-int/2addr v0, v1

    const-string v1, "linkedEntry is a linking entry"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 1780
    new-instance v12, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    iget-object v3, v9, Lcom/android/tools/build/apkzlib/zip/ZFile;->storage:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    move-object v0, v12

    move-object v1, p2

    move-object v2, p0

    move-object v4, p1

    move-object/from16 v5, p3

    move-wide/from16 v6, p4

    move/from16 v8, p6

    invoke-direct/range {v0 .. v8}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;-><init>(Ljava/lang/String;Lcom/android/tools/build/apkzlib/zip/ZFile;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/StoredEntry;JZ)V

    .line 1781
    iget-object v0, v9, Lcom/android/tools/build/apkzlib/zip/ZFile;->linkingEntries:Ljava/util/List;

    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1782
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ExtraField;

    invoke-static {}, Lcom/google/common/collect/ImmutableList;->builder()Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getLocalExtra()Lcom/android/tools/build/apkzlib/zip/ExtraField;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->getSegments()Lcom/google/common/collect/ImmutableList;

    move-result-object v2

    new-array v3, v11, [Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;

    invoke-virtual {v2, v3}, Lcom/google/common/collect/ImmutableList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;

    invoke-virtual {v1, v2}, Lcom/google/common/collect/ImmutableList$Builder;->add([Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v1

    new-instance v2, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;

    invoke-direct {v2, v12}, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;-><init>(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V

    invoke-virtual {v1, v2}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/tools/build/apkzlib/zip/ExtraField;-><init>(Lcom/google/common/collect/ImmutableList;)V

    invoke-virtual {p1, v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->setLocalExtraNoNotify(Lcom/android/tools/build/apkzlib/zip/ExtraField;)Z

    .line 1783
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;->LOWEST_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    invoke-direct {p0, p1, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->reAdd(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;)V

    return-void
.end method

.method public addNestedZip(Lcom/android/tools/build/apkzlib/zip/NestedZip$NameCallback;Ljava/io/File;Z)Lcom/android/tools/build/apkzlib/zip/NestedZip;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1787
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/NestedZip;

    invoke-direct {v0, p1, p0, p2, p3}, Lcom/android/tools/build/apkzlib/zip/NestedZip;-><init>(Lcom/android/tools/build/apkzlib/zip/NestedZip$NameCallback;Lcom/android/tools/build/apkzlib/zip/ZFile;Ljava/io/File;Z)V

    return-object v0
.end method

.method public addZFileExtension(Lcom/android/tools/build/apkzlib/zip/ZFileExtension;)V
    .locals 0

    .line 2317
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->checkNotInReadOnlyMode()V

    .line 2318
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->extensions:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public areTimestampsIgnored()Z
    .locals 0

    .line 2778
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->noTimestamps:Z

    return p0
.end method

.method public asDataSource()Lcom/android/apksig/util/DataSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2830
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    if-nez v0, :cond_0

    .line 2831
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->reopenRw()V

    .line 2832
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    const-string v1, "raf == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2834
    :cond_0
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-static {p0}, Lcom/android/apksig/util/DataSources;->asDataSource(Ljava/io/RandomAccessFile;)Lcom/android/apksig/util/DataSource;

    move-result-object p0

    return-object p0
.end method

.method public asDataSource(JJ)Lcom/android/apksig/util/DataSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2838
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    if-nez v0, :cond_0

    .line 2839
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->reopenRw()V

    .line 2840
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    const-string v1, "raf == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2842
    :cond_0
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/apksig/util/DataSources;->asDataSource(Ljava/io/RandomAccessFile;JJ)Lcom/android/apksig/util/DataSource;

    move-result-object p0

    return-object p0
.end method

.method centralDirectoryChanged()V
    .locals 1

    const/4 v0, 0x1

    .line 1347
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    .line 1348
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->deleteDirectoryAndEocd()V

    return-void
.end method

.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1356
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/zip/ZFile;)V

    .line 1357
    :try_start_0
    iget-boolean v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->readOnly:Z

    if-nez v1, :cond_0

    .line 1358
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->update()V

    .line 1361
    :cond_0
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->storage:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    invoke-interface {v1}, Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1362
    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    .line 1364
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda3;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->notify(Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;)V

    return-void

    :catchall_0
    move-exception p0

    .line 1356
    :try_start_1
    invoke-interface {v0}, Ljava/io/Closeable;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method delete(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 983
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->checkNotInReadOnlyMode()V

    .line 985
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v0

    .line 986
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 987
    const-string v2, "mapEntry == null"

    invoke-static {v1, v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 988
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x1

    if-ne p1, v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const-string v4, "entry != mapEntry.getStore()"

    invoke-static {v2, v4}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 990
    iput-boolean v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    .line 992
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v2, v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->remove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    .line 993
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_1

    .line 996
    new-instance p2, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda6;

    invoke-direct {p2, p1}, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda6;-><init>(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V

    invoke-direct {p0, p2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->notify(Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;)V

    :cond_1
    return-void
.end method

.method public directFullyRead(JLjava/nio/ByteBuffer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2503
    :goto_0
    const-string v1, "offset < 0"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 2505
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 2512
    :cond_1
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    if-nez v0, :cond_2

    .line 2513
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->reopenRw()V

    .line 2514
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    const-string v1, "raf == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2517
    :cond_2
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p0

    .line 2518
    :goto_1
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2519
    invoke-virtual {p0, p1, p2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 2520
    invoke-virtual {p0, p3}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    int-to-long v0, v0

    add-long/2addr p1, v0

    goto :goto_1

    .line 2522
    :cond_3
    new-instance p0, Ljava/io/EOFException;

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Failed to read "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " more bytes: premature EOF"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    return-void
.end method

.method public directFullyRead(J[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2491
    invoke-static {p3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directFullyRead(JLjava/nio/ByteBuffer;)V

    return-void
.end method

.method public directOpen(JJ)Ljava/io/InputStream;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 918
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->CLOSED:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    const-string v1, "state == ZipFileState.CLOSED"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 919
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    const-string v1, "raf == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_1

    move v0, v2

    goto :goto_1

    :cond_1
    move v0, v3

    .line 920
    :goto_1
    const-string v1, "start < 0"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    cmp-long v0, p3, p1

    if-ltz v0, :cond_2

    move v0, v2

    goto :goto_2

    :cond_2
    move v0, v3

    .line 921
    :goto_2
    const-string v1, "end < start"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 922
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0

    cmp-long v0, p3, v0

    if-gtz v0, :cond_3

    goto :goto_3

    :cond_3
    move v2, v3

    :goto_3
    const-string v0, "end > raf.length()"

    invoke-static {v2, v0}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 924
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFile$1;

    move-object v3, v0

    move-object v4, p0

    move-wide v5, p1

    move-wide v7, p3

    invoke-direct/range {v3 .. v8}, Lcom/android/tools/build/apkzlib/zip/ZFile$1;-><init>(Lcom/android/tools/build/apkzlib/zip/ZFile;JJ)V

    return-object v0
.end method

.method public directRead(JLjava/nio/ByteBuffer;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 2453
    :goto_0
    const-string v2, "offset < 0"

    invoke-static {v0, v2}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 2455
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 2462
    :cond_1
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    if-nez v0, :cond_2

    .line 2463
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->reopenRw()V

    .line 2464
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    const-string v1, "raf == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2467
    :cond_2
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 2468
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result p0

    return p0
.end method

.method public directRead(J[B)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v4, 0x0

    .line 2479
    array-length v5, p3

    move-object v0, p0

    move-wide v1, p1

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directRead(J[BII)I

    move-result p0

    return p0
.end method

.method public directRead(J[BII)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p4, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 2435
    :goto_0
    const-string v3, "start >= 0"

    invoke-static {v2, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    if-ltz p5, :cond_1

    move v2, v0

    goto :goto_1

    :cond_1
    move v2, v1

    .line 2436
    :goto_1
    const-string v3, "count >= 0"

    invoke-static {v2, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 2437
    array-length v2, p3

    if-gt p4, v2, :cond_2

    move v2, v0

    goto :goto_2

    :cond_2
    move v2, v1

    :goto_2
    const-string v3, "start > data.length"

    invoke-static {v2, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    add-int v2, p4, p5

    .line 2438
    array-length v3, p3

    if-gt v2, v3, :cond_3

    goto :goto_3

    :cond_3
    move v0, v1

    :goto_3
    const-string v1, "start + count > data.length"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 2439
    invoke-static {p3, p4, p5}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directRead(JLjava/nio/ByteBuffer;)I

    move-result p0

    return p0
.end method

.method public directSize()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2415
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    if-nez v0, :cond_0

    .line 2416
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->reopenRw()V

    .line 2417
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    const-string v1, "raf == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2419
    :cond_0
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0

    return-wide v0
.end method

.method public directWrite(J[B)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v4, 0x0

    .line 2403
    array-length v5, p3

    move-object v0, p0

    move-wide v1, p1

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directWrite(J[BII)V

    return-void
.end method

.method public directWrite(J[BII)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2374
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->checkNotInReadOnlyMode()V

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 2376
    :goto_0
    const-string v3, "offset < 0"

    invoke-static {v0, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    if-ltz p4, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v2

    .line 2377
    :goto_1
    const-string v3, "start >= 0"

    invoke-static {v0, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    if-ltz p5, :cond_2

    move v0, v1

    goto :goto_2

    :cond_2
    move v0, v2

    .line 2378
    :goto_2
    const-string v3, "count >= 0"

    invoke-static {v0, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 2380
    array-length v0, p3

    if-nez v0, :cond_3

    return-void

    .line 2384
    :cond_3
    array-length v0, p3

    if-gt p4, v0, :cond_4

    move v0, v1

    goto :goto_3

    :cond_4
    move v0, v2

    :goto_3
    const-string v3, "start > data.length"

    invoke-static {v0, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    add-int v0, p4, p5

    .line 2385
    array-length v3, p3

    if-gt v0, v3, :cond_5

    goto :goto_4

    :cond_5
    move v1, v2

    :goto_4
    const-string v0, "start + count > data.length"

    invoke-static {v1, v0}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 2387
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->reopenRw()V

    .line 2388
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    const-string v1, "raf == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2390
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 2391
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {p0, p3, p4, p5}, Ljava/io/RandomAccessFile;->write([BII)V

    return-void
.end method

.method public entries()Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/android/tools/build/apkzlib/zip/StoredEntry;",
            ">;"
        }
    .end annotation

    .line 573
    invoke-static {}, Lcom/google/common/collect/Maps;->newHashMap()Ljava/util/HashMap;

    move-result-object v0

    .line 575
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 576
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 577
    const-string v4, "Entry at %s is null"

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;J)Ljava/lang/Object;

    .line 578
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 585
    :cond_0
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->uncompressedEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 586
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 589
    :cond_1
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->linkingEntries:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 590
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 593
    :cond_2
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-static {p0}, Lcom/google/common/collect/Sets;->newHashSet(Ljava/lang/Iterable;)Ljava/util/HashSet;

    move-result-object p0

    return-object p0
.end method

.method public finishAllBackgroundTasks()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2185
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->processAllReadyEntriesWithWait()V

    return-void
.end method

.method public get(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/StoredEntry;
    .locals 3
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 608
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->uncompressedEntries:Ljava/util/List;

    invoke-static {v0}, Lcom/google/common/collect/Lists;->reverse(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 609
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 614
    :cond_1
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-nez p0, :cond_2

    const/4 p0, 0x0

    return-object p0

    .line 619
    :cond_2
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    return-object p0
.end method

.method public getCentralDirectoryBytes()[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1514
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1515
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    move p0, v0

    :goto_0
    const-string v1, "directoryEntry != null"

    invoke-static {p0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 1516
    new-array p0, v0, [B

    return-object p0

    .line 1519
    :cond_1
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const-string v1, "directoryEntry == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1521
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;

    .line 1522
    const-string v0, "cd == null"

    invoke-static {p0, v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1523
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->toBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public getCentralDirectoryOffset()J
    .locals 4

    .line 2619
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v0, :cond_0

    .line 2620
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v0

    return-wide v0

    .line 2626
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2627
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->extraDirectoryOffset:J

    return-wide v0

    .line 2634
    :cond_1
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->usedSize()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->extraDirectoryOffset:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getCentralDirectorySize()J
    .locals 2

    .line 2644
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->directoryEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v0, :cond_0

    .line 2645
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v0

    return-wide v0

    .line 2648
    :cond_0
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_1
    const-wide/16 v0, 0x1

    return-wide v0
.end method

.method public getEocdBytes()[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1599
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const-string v1, "eocdEntry == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1601
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/Eocd;

    .line 1602
    const-string v0, "eocd == null"

    invoke-static {p0, v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1603
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->toBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public getEocdComment()[B
    .locals 3

    .line 2687
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 2688
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdComment:[B

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-static {v1}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 2689
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdComment:[B

    array-length v0, p0

    new-array v0, v0, [B

    .line 2690
    array-length v1, p0

    invoke-static {p0, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0

    .line 2694
    :cond_1
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/Eocd;

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    .line 2695
    :goto_1
    invoke-static {v1}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 2696
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getComment()[B

    move-result-object p0

    return-object p0
.end method

.method public getEocdOffset()J
    .locals 2

    .line 2661
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-nez p0, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 2665
    :cond_0
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v0

    return-wide v0
.end method

.method public getEocdSize()J
    .locals 2

    .line 2674
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-nez p0, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 2678
    :cond_0
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public getExtraDirectoryOffset()J
    .locals 2

    .line 2769
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->extraDirectoryOffset:J

    return-wide v0
.end method

.method public getFile()Ljava/io/File;
    .locals 0

    .line 2826
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->file:Ljava/io/File;

    return-object p0
.end method

.method public getSkipValidation()Z
    .locals 0

    .line 563
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->skipValidation:Z

    return p0
.end method

.method public getStorage()Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;
    .locals 0

    .line 2882
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->storage:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    return-object p0
.end method

.method getVerifyLog()Lcom/android/tools/build/apkzlib/zip/VerifyLog;
    .locals 0

    .line 2862
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    return-object p0
.end method

.method public hasPendingChangesWithWait()Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2871
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->processAllReadyEntriesWithWait()V

    .line 2872
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    return p0
.end method

.method localHeaderChanged(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 1338
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    if-eqz p2, :cond_0

    .line 1341
    sget-object p2, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;->ANYWHERE:Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    invoke-direct {p0, p1, p2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->reAdd(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;)V

    :cond_0
    return-void
.end method

.method makeVerifyLog()Lcom/android/tools/build/apkzlib/zip/VerifyLog;
    .locals 1

    .line 2851
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->verifyLogFactory:Lcom/google/common/base/Supplier;

    invoke-interface {p0}, Lcom/google/common/base/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    .line 2852
    const-string v0, "log == null"

    invoke-static {p0, v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public mergeFrom(Lcom/android/tools/build/apkzlib/zip/ZFile;Lcom/google/common/base/Predicate;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/build/apkzlib/zip/ZFile;",
            "Lcom/google/common/base/Predicate<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2077
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->checkNotInReadOnlyMode()V

    .line 2079
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 2080
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1}, Lcom/google/common/base/Predicate;->apply(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 2085
    :cond_0
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v1

    .line 2086
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v1, :cond_1

    .line 2089
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getUncompressedSize()J

    move-result-wide v2

    .line 2090
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCrc32()J

    move-result-wide v4

    .line 2092
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 2093
    const-string v7, "Entry at %s is null"

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v8

    invoke-static {v6, v7, v8, v9}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;J)Ljava/lang/Object;

    .line 2095
    invoke-virtual {v6}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getUncompressedSize()J

    move-result-wide v7

    .line 2096
    invoke-virtual {v6}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCrc32()J

    move-result-wide v9

    cmp-long v1, v2, v7

    if-nez v1, :cond_1

    cmp-long v1, v4, v9

    if-nez v1, :cond_1

    goto :goto_0

    .line 2104
    :cond_1
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v1

    .line 2105
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCompressionInfoWithWait()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    move-result-object v2

    .line 2114
    :try_start_0
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->clone()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v1

    const-wide/16 v3, -0x1

    .line 2115
    invoke-virtual {v1, v3, v4}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->setOffset(J)V

    .line 2116
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->resetDeferredCrc()V
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2124
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getSource()Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    move-result-object v0

    .line 2125
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->getRawByteSource()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->openStream()Ljava/io/InputStream;

    move-result-object v3

    .line 2126
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->getRawByteSource()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->size()J

    move-result-wide v4

    const-wide/32 v6, 0x7fffffff

    cmp-long v6, v4, v6

    if-gtz v6, :cond_5

    .line 2131
    invoke-static {v4, v5}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v4

    new-array v5, v4, [B

    const/4 v6, 0x0

    move v7, v6

    :goto_1
    if-ge v7, v4, :cond_3

    sub-int v8, v4, v7

    .line 2134
    invoke-virtual {v3, v5, v7, v8}, Ljava/io/InputStream;->read([BII)I

    move-result v8

    if-ltz v8, :cond_2

    const/4 v9, 0x1

    goto :goto_2

    :cond_2
    move v9, v6

    .line 2135
    :goto_2
    const-string v10, "There should be at least \'size\' bytes in the stream."

    new-array v11, v6, [Ljava/lang/Object;

    invoke-static {v9, v10, v11}, Lcom/google/common/base/Verify;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    add-int/2addr v7, v8

    goto :goto_1

    .line 2143
    :cond_3
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->storage:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->getRawByteSource()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object v0

    invoke-interface {v3, v0}, Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;->fromSource(Lcom/google/common/io/ByteSource;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object v0

    .line 2145
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getMethod()Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    move-result-object v2

    sget-object v3, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->DEFLATE:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    if-ne v2, v3, :cond_4

    .line 2147
    new-instance v2, Lcom/android/tools/build/apkzlib/zip/InflaterByteSource;

    invoke-direct {v2, v0}, Lcom/android/tools/build/apkzlib/zip/InflaterByteSource;-><init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)V

    goto :goto_3

    :cond_4
    move-object v2, v0

    .line 2152
    :goto_3
    new-instance v3, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    invoke-direct {v3, v2, v0}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;-><init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)V

    .line 2158
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->storage:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    invoke-direct {v0, v1, p0, v3, v2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;-><init>(Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;Lcom/android/tools/build/apkzlib/zip/ZFile;Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V

    .line 2159
    invoke-direct {p0, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    goto/16 :goto_0

    .line 2128
    :cond_5
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Cannot read source with "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " bytes."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_0
    move-exception p0

    .line 2118
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Failed to clone CDR."

    invoke-direct {p1, p2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :cond_6
    return-void
.end method

.method public openReadOnly()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 500
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->openReadOnlyIfClosed()V

    return-void
.end method

.method public openReadOnlyIfClosed()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1637
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->CLOSED:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    if-eq v0, v1, :cond_0

    return-void

    .line 1641
    :cond_0
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->OPEN_RO:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->state:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    .line 1642
    new-instance v0, Ljava/io/RandomAccessFile;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->file:Ljava/io/File;

    const-string v2, "r"

    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    return-void
.end method

.method public realign()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2201
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->checkNotInReadOnlyMode()V

    .line 2204
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 2205
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->realign()Z

    move-result v2

    or-int/2addr v1, v2

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    const/4 v0, 0x1

    .line 2209
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    :cond_1
    return v1
.end method

.method realign(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Z
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 2225
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    .line 2226
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 2227
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object/from16 v11, p1

    if-ne v11, v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    invoke-static {v2}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 2228
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v5

    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getLocalHeaderSize()I

    move-result v2

    int-to-long v7, v2

    add-long/2addr v5, v7

    .line 2230
    invoke-direct/range {p0 .. p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->chooseAlignment(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)I

    move-result v2

    int-to-long v7, v2

    .line 2231
    rem-long/2addr v5, v7

    const-wide/16 v9, 0x0

    cmp-long v2, v5, v9

    if-nez v2, :cond_1

    return v4

    .line 2239
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getOffset()J

    move-result-wide v5

    const-wide/16 v9, -0x1

    cmp-long v2, v5, v9

    if-nez v2, :cond_2

    .line 2244
    iget-object v2, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v2, v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->remove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    .line 2245
    iget-object v12, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    .line 2247
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v13

    .line 2248
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getLocalHeaderSize()I

    move-result v1

    int-to-long v1, v1

    sget-object v19, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;->BEST_FIT:Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

    move-wide v15, v1

    move-wide/from16 v17, v7

    .line 2246
    invoke-virtual/range {v12 .. v19}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->locateFree(JJJLcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;)J

    move-result-wide v6

    .line 2251
    iget-object v5, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getInFileSize()J

    move-result-wide v1

    add-long v8, v6, v1

    move-object/from16 v10, p1

    invoke-virtual/range {v5 .. v10}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->add(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v1

    .line 2252
    iget-object v2, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2258
    iget-boolean v0, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    invoke-static {v0}, Lcom/google/common/base/Verify;->verify(Z)V

    return v4

    .line 2268
    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCompressionInfoWithWait()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    move-result-object v1

    .line 2270
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getSource()Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    move-result-object v2

    .line 2274
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->clone()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2286
    invoke-virtual {v4, v9, v10}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->setOffset(J)V

    .line 2287
    invoke-virtual {v4}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->resetDeferredCrc()V

    .line 2289
    iget-object v5, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->storage:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->getRawByteSource()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object v2

    invoke-interface {v5, v2}, Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;->fromSource(Lcom/google/common/io/ByteSource;)Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object v2

    .line 2292
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getMethod()Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    move-result-object v1

    sget-object v5, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->DEFLATE:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    if-ne v1, v5, :cond_3

    .line 2294
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/InflaterByteSource;

    invoke-direct {v1, v2}, Lcom/android/tools/build/apkzlib/zip/InflaterByteSource;-><init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)V

    goto :goto_1

    :cond_3
    move-object v1, v2

    .line 2299
    :goto_1
    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    invoke-direct {v5, v1, v2}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;-><init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)V

    .line 2305
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    iget-object v2, v0, Lcom/android/tools/build/apkzlib/zip/ZFile;->storage:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    invoke-direct {v1, v4, v0, v5, v2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;-><init>(Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;Lcom/android/tools/build/apkzlib/zip/ZFile;Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V

    .line 2306
    invoke-direct {v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    return v3

    .line 2276
    :catch_0
    invoke-static {v4}, Lcom/google/common/base/Verify;->verify(Z)V

    return v4
.end method

.method public removeZFileExtension(Lcom/android/tools/build/apkzlib/zip/ZFileExtension;)V
    .locals 0

    .line 2328
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->checkNotInReadOnlyMode()V

    .line 2329
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->extensions:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public setEocdComment([B)V
    .locals 6

    .line 2707
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->checkNotInReadOnlyMode()V

    .line 2709
    array-length v0, p1

    const v1, 0xffff

    if-gt v0, v1, :cond_3

    const/4 v0, 0x0

    move v1, v0

    .line 2720
    :goto_0
    array-length v2, p1

    add-int/lit8 v2, v2, -0x16

    const/4 v3, 0x1

    if-ge v1, v2, :cond_2

    .line 2722
    aget-byte v2, p1, v1

    sget-object v4, Lcom/android/tools/build/apkzlib/zip/ZFile;->EOCD_SIGNATURE:[B

    const/4 v5, 0x3

    aget-byte v5, v4, v5

    if-ne v2, v5, :cond_1

    add-int/lit8 v2, v1, 0x1

    aget-byte v2, p1, v2

    const/4 v5, 0x2

    aget-byte v5, v4, v5

    if-ne v2, v5, :cond_1

    add-int/lit8 v2, v1, 0x2

    aget-byte v2, p1, v2

    aget-byte v3, v4, v3

    if-ne v2, v3, :cond_1

    add-int/lit8 v2, v1, 0x3

    aget-byte v2, p1, v2

    aget-byte v3, v4, v0

    if-eq v2, v3, :cond_0

    goto :goto_1

    .line 2727
    :cond_0
    array-length v2, p1

    sub-int/2addr v2, v1

    invoke-static {p1, v1, v2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 2729
    :try_start_0
    new-instance v3, Lcom/android/tools/build/apkzlib/zip/Eocd;

    invoke-direct {v3, v2}, Lcom/android/tools/build/apkzlib/zip/Eocd;-><init>(Ljava/nio/ByteBuffer;)V

    .line 2730
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Position "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " of the comment contains a valid EOCD record."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2738
    :cond_2
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->deleteDirectoryAndEocd()V

    .line 2739
    array-length v1, p1

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->eocdComment:[B

    .line 2740
    array-length v2, p1

    invoke-static {p1, v0, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2741
    iput-boolean v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    return-void

    .line 2710
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    array-length p1, p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EOCD comment size ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ") is larger than the maximum allowed (65535)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setExtraDirectoryOffset(J)V
    .locals 4

    .line 2753
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->checkNotInReadOnlyMode()V

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x1

    if-ltz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2754
    :goto_0
    const-string v2, "offset < 0"

    invoke-static {v0, v2}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 2756
    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->extraDirectoryOffset:J

    cmp-long v0, v2, p1

    if-eqz v0, :cond_1

    .line 2757
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->extraDirectoryOffset:J

    .line 2758
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->deleteDirectoryAndEocd()V

    .line 2759
    iput-boolean v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    :cond_1
    return-void
.end method

.method public sortZipContents()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2791
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->checkNotInReadOnlyMode()V

    .line 2792
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->reopenRw()V

    .line 2794
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->processAllReadyEntriesWithWait()V

    .line 2796
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->uncompressedEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    invoke-static {v0}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 2798
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->COMPARE_BY_NAME:Ljava/util/Comparator;

    invoke-static {v0}, Lcom/google/common/collect/Sets;->newTreeSet(Ljava/util/Comparator;)Ljava/util/TreeSet;

    move-result-object v0

    .line 2799
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 2800
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 2801
    invoke-static {v3}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2802
    invoke-interface {v0, v3}, Ljava/util/SortedSet;->add(Ljava/lang/Object;)Z

    .line 2803
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->loadSourceIntoMemory()V

    .line 2805
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v3, v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->remove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    goto :goto_0

    .line 2808
    :cond_0
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 2809
    invoke-interface {v0}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 2810
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v2

    .line 2811
    sget-object v3, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;->LOWEST_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    invoke-direct {p0, v1, v3}, Lcom/android/tools/build/apkzlib/zip/ZFile;->positionInFile(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v1

    .line 2813
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries:Ljava/util/Map;

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    const/4 v0, 0x1

    .line 2816
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    return-void
.end method

.method public touch()V
    .locals 1

    .line 2171
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->checkNotInReadOnlyMode()V

    const/4 v0, 0x1

    .line 2172
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    return-void
.end method

.method public update()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1019
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->checkNotInReadOnlyMode()V

    .line 1024
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->processAllReadyEntriesWithWait()V

    .line 1025
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda10;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->notify(Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;)V

    .line 1030
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->processAllReadyEntriesWithWait()V

    .line 1032
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    if-eqz v0, :cond_0

    .line 1033
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->writeAllFilesToZip()V

    .line 1038
    :cond_0
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->recomputeAndWriteCentralDirectoryAndEocd()V

    .line 1043
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_1

    .line 1046
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 1047
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->raf:Ljava/io/RandomAccessFile;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->setLength(J)V

    :cond_1
    const/4 v0, 0x0

    .line 1052
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile;->dirty:Z

    .line 1054
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda11;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->notify(Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;)V

    return-void
.end method
