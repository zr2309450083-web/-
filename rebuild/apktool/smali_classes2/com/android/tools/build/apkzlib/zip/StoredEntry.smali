.class public Lcom/android/tools/build/apkzlib/zip/StoredEntry;
.super Ljava/lang/Object;
.source "StoredEntry.java"


# static fields
.field static final COMPARE_BY_NAME:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/android/tools/build/apkzlib/zip/StoredEntry;",
            ">;"
        }
    .end annotation
.end field

.field private static final DATA_DESC_SIGNATURE:I = 0x8074b50

.field static final FIXED_LOCAL_FILE_HEADER_SIZE:I

.field private static final F_COMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field private static final F_CRC32:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field private static final F_EXTRA_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_FILE_NAME_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_GP_BIT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_LAST_MOD_DATE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_LAST_MOD_TIME:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_LOCAL_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field private static final F_METHOD:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_UNCOMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field static final F_VERSION_EXTRACT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;


# instance fields
.field private final cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

.field private dataDescriptorType:Lcom/google/common/base/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/base/Supplier<",
            "Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;",
            ">;"
        }
    .end annotation
.end field

.field private deleted:Z

.field private final dummy:Z

.field private final file:Lcom/android/tools/build/apkzlib/zip/ZFile;

.field private final linkedEntry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

.field private localExtra:Lcom/android/tools/build/apkzlib/zip/ExtraField;

.field private final nestedOffset:J

.field private source:Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

.field private final storage:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

.field private final type:Lcom/android/tools/build/apkzlib/zip/StoredEntryType;

.field private final verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;


# direct methods
.method public static synthetic $r8$lambda$ry4tQAnuIs4GO-OiPuizpk0pGHw(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;
    .locals 0

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->lambda$new$1()Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdeleted(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->deleted:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetfile(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Lcom/android/tools/build/apkzlib/zip/ZFile;
    .locals 0

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 55
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->COMPARE_BY_NAME:Ljava/util/Comparator;

    .line 78
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    const-wide/32 v1, 0x4034b50

    const-string v3, "Signature"

    const/4 v4, 0x0

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(IJLjava/lang/String;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_LOCAL_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 82
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 84
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v0

    const/4 v2, 0x1

    new-array v3, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v3, v4

    const-string v5, "Version to extract"

    invoke-direct {v1, v0, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_VERSION_EXTRACT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 87
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 88
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v1

    const-string v3, "GP bit flag"

    new-array v5, v4, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    invoke-direct {v0, v1, v3, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_GP_BIT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 91
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 93
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    new-array v3, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v3, v4

    const-string v5, "Compression method"

    invoke-direct {v1, v0, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_METHOD:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 96
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 97
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v1

    const-string v3, "Last modification time"

    new-array v5, v4, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    invoke-direct {v0, v1, v3, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_LAST_MOD_TIME:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 100
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 101
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    const-string v3, "Last modification date"

    new-array v5, v4, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    invoke-direct {v1, v0, v3, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_LAST_MOD_DATE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 104
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v1

    const-string v3, "CRC32"

    new-array v5, v4, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    invoke-direct {v0, v1, v3, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_CRC32:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 107
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 108
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v0

    new-array v3, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v3, v4

    const-string v5, "Compressed size"

    invoke-direct {v1, v0, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_COMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 111
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 113
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v1

    new-array v3, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v3, v4

    const-string v5, "Uncompressed size"

    invoke-direct {v0, v1, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_UNCOMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 116
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 118
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v0

    new-array v3, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v3, v4

    const-string v5, "@File name length"

    invoke-direct {v1, v0, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_FILE_NAME_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 121
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 123
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v1

    new-array v2, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v3, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v3}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v3, v2, v4

    const-string v3, "Extra length"

    invoke-direct {v0, v1, v3, v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_EXTRA_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 126
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    sput v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->FIXED_LOCAL_FILE_HEADER_SIZE:I

    return-void
.end method

.method constructor <init>(Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;Lcom/android/tools/build/apkzlib/zip/ZFile;Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V
    .locals 9
    .param p3    # Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 182
    invoke-direct/range {v0 .. v8}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;-><init>(Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;Lcom/android/tools/build/apkzlib/zip/ZFile;Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;Lcom/android/tools/build/apkzlib/zip/StoredEntry;JZ)V

    return-void
.end method

.method private constructor <init>(Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;Lcom/android/tools/build/apkzlib/zip/ZFile;Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;Lcom/android/tools/build/apkzlib/zip/StoredEntry;JZ)V
    .locals 3
    .param p3    # Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 212
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 213
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    .line 214
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    const/4 v0, 0x0

    .line 215
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->deleted:Z

    .line 216
    invoke-virtual {p2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->makeVerifyLog()Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    move-result-object p2

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    .line 217
    iput-object p4, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->storage:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    .line 218
    iput-object p5, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->linkedEntry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 219
    iput-wide p6, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->nestedOffset:J

    .line 220
    iput-boolean p8, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->dummy:Z

    .line 222
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getOffset()J

    move-result-wide p4

    const-wide/16 p6, 0x0

    cmp-long p4, p4, p6

    const/4 p5, 0x1

    if-ltz p4, :cond_1

    .line 223
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->readLocalHeader()V

    if-nez p3, :cond_0

    move p3, p5

    goto :goto_0

    :cond_0
    move p3, v0

    .line 225
    :goto_0
    const-string p4, "Source was defined but contents already exist on file."

    invoke-static {p3, p4}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 233
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getOffset()J

    move-result-wide p3

    invoke-direct {p0, p3, p4}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->createSourceFromZip(J)Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    move-result-object p3

    iput-object p3, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->source:Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    goto :goto_1

    .line 238
    :cond_1
    new-instance p4, Lcom/android/tools/build/apkzlib/zip/ExtraField;

    invoke-direct {p4}, Lcom/android/tools/build/apkzlib/zip/ExtraField;-><init>()V

    iput-object p4, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->localExtra:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    .line 240
    const-string p4, "Source was not defined, but contents are not on file."

    invoke-static {p3, p4}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    iput-object p3, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->source:Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    .line 249
    :goto_1
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object p3

    const/16 p4, 0x2f

    invoke-static {p4}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_6

    .line 250
    sget-object p3, Lcom/android/tools/build/apkzlib/zip/StoredEntryType;->DIRECTORY:Lcom/android/tools/build/apkzlib/zip/StoredEntryType;

    iput-object p3, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->type:Lcom/android/tools/build/apkzlib/zip/StoredEntryType;

    .line 251
    iget-object p3, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->source:Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    .line 252
    invoke-virtual {p3}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->getProcessedByteSource()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p3

    invoke-virtual {p3}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->isEmpty()Z

    move-result p3

    const-string p4, "Directory source is not empty."

    new-array p8, v0, [Ljava/lang/Object;

    .line 251
    invoke-interface {p2, p3, p4, p8}, Lcom/android/tools/build/apkzlib/zip/VerifyLog;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 253
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCrc32()J

    move-result-wide p3

    cmp-long p3, p3, p6

    if-nez p3, :cond_2

    move p3, p5

    goto :goto_2

    :cond_2
    move p3, v0

    :goto_2
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCrc32()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    filled-new-array {p4}, [Ljava/lang/Object;

    move-result-object p4

    const-string p8, "Directory has CRC32 = %s."

    invoke-interface {p2, p3, p8, p4}, Lcom/android/tools/build/apkzlib/zip/VerifyLog;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 255
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getUncompressedSize()J

    move-result-wide p3

    cmp-long p3, p3, p6

    if-nez p3, :cond_3

    move p3, p5

    goto :goto_3

    :cond_3
    move p3, v0

    .line 257
    :goto_3
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getUncompressedSize()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    filled-new-array {p4}, [Ljava/lang/Object;

    move-result-object p4

    .line 254
    const-string p8, "Directory has uncompressed size = %s."

    invoke-interface {p2, p3, p8, p4}, Lcom/android/tools/build/apkzlib/zip/VerifyLog;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 264
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCompressionInfoWithWait()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    move-result-object p3

    invoke-virtual {p3}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getCompressedSize()J

    move-result-wide p3

    cmp-long p8, p3, p6

    if-eqz p8, :cond_5

    const-wide/16 v1, 0x2

    cmp-long p8, p3, v1

    if-nez p8, :cond_4

    goto :goto_4

    :cond_4
    move p8, v0

    goto :goto_5

    :cond_5
    :goto_4
    move p8, p5

    .line 268
    :goto_5
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    .line 265
    const-string p4, "Directory has compressed size = %s."

    invoke-interface {p2, p8, p4, p3}, Lcom/android/tools/build/apkzlib/zip/VerifyLog;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    goto :goto_6

    .line 270
    :cond_6
    sget-object p2, Lcom/android/tools/build/apkzlib/zip/StoredEntryType;->FILE:Lcom/android/tools/build/apkzlib/zip/StoredEntryType;

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->type:Lcom/android/tools/build/apkzlib/zip/StoredEntryType;

    .line 277
    :goto_6
    sget-object p2, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->NO_DATA_DESCRIPTOR:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    invoke-static {p2}, Lcom/google/common/base/Suppliers;->ofInstance(Ljava/lang/Object;)Lcom/google/common/base/Supplier;

    move-result-object p2

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->dataDescriptorType:Lcom/google/common/base/Supplier;

    .line 278
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getGpBit()Lcom/android/tools/build/apkzlib/zip/GPFlags;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/tools/build/apkzlib/zip/GPFlags;->isDeferredCrc()Z

    move-result p2

    if-eqz p2, :cond_8

    .line 284
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getOffset()J

    move-result-wide p1

    cmp-long p1, p1, p6

    if-ltz p1, :cond_7

    goto :goto_7

    :cond_7
    move p5, v0

    :goto_7
    const-string p1, "Files that are not on disk cannot have the deferred CRC bit set."

    new-array p2, v0, [Ljava/lang/Object;

    .line 283
    invoke-static {p5, p1, p2}, Lcom/google/common/base/Verify;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 287
    new-instance p1, Lcom/android/tools/build/apkzlib/zip/StoredEntry$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry$$ExternalSyntheticLambda1;-><init>(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V

    .line 288
    invoke-static {p1}, Lcom/google/common/base/Suppliers;->memoize(Lcom/google/common/base/Supplier;)Lcom/google/common/base/Supplier;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->dataDescriptorType:Lcom/google/common/base/Supplier;

    :cond_8
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Lcom/android/tools/build/apkzlib/zip/ZFile;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/StoredEntry;JZ)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v0, p1

    move-object v2, p2

    if-nez p5, :cond_0

    move-object v1, p4

    goto :goto_0

    :cond_0
    move-object v1, p5

    .line 194
    :goto_0
    invoke-direct {v1, p1, p2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->linkingCentralDirectoryHeader(Ljava/lang/String;Lcom/android/tools/build/apkzlib/zip/ZFile;)Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v1

    if-nez p5, :cond_1

    move-object v0, p4

    goto :goto_1

    :cond_1
    move-object v0, p5

    .line 195
    :goto_1
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getSource()Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    move-result-object v3

    move-object v0, p0

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    move-wide v6, p6

    move/from16 v8, p8

    .line 194
    invoke-direct/range {v0 .. v8}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;-><init>(Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;Lcom/android/tools/build/apkzlib/zip/ZFile;Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;Lcom/android/tools/build/apkzlib/zip/StoredEntry;JZ)V

    return-void
.end method

.method private createSourceFromZip(J)Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;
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

    .line 534
    :goto_0
    const-string v1, "zipOffset < 0"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 538
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCompressionInfoWithWait()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 549
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry$1;

    invoke-direct {v1, p0, v0, p1, p2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry$1;-><init>(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;J)V

    .line 575
    invoke-direct {p0, v1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->createSourcesFromRawContents(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    move-result-object p0

    return-object p0

    :catch_0
    move-exception p0

    .line 540
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "IOException should never occur here because compression information should be immediately available if reading from zip."

    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private createSourcesFromRawContents(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;
    .locals 1

    .line 589
    :try_start_0
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCompressionInfoWithWait()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 604
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getMethod()Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    move-result-object p0

    sget-object v0, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->DEFLATE:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    if-ne p0, v0, :cond_0

    .line 605
    new-instance p0, Lcom/android/tools/build/apkzlib/zip/InflaterByteSource;

    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/zip/InflaterByteSource;-><init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)V

    goto :goto_0

    :cond_0
    move-object p0, p1

    .line 610
    :goto_0
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    invoke-direct {v0, p0, p1}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;-><init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)V

    return-object v0

    :catch_0
    move-exception p0

    .line 591
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "IOException should never occur here because compression information should be immediately available if creating from raw contents."

    invoke-direct {p1, v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private synthetic lambda$new$1()Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;
    .locals 3

    .line 291
    :try_start_0
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->readDataDescriptorRecord()Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 293
    new-instance v0, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;

    new-instance v1, Ljava/io/IOException;

    const-string v2, "Failed to read data descriptor record."

    invoke-direct {v1, v2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {v0, v1}, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method static synthetic lambda$static$0(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/StoredEntry;)I
    .locals 0

    if-nez p0, :cond_0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-nez p0, :cond_1

    const/4 p0, -0x1

    return p0

    :cond_1
    if-nez p1, :cond_2

    const/4 p0, 0x1

    return p0

    .line 69
    :cond_2
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object p0

    .line 70
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object p1

    .line 71
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private linkingCentralDirectoryHeader(Ljava/lang/String;Lcom/android/tools/build/apkzlib/zip/ZFile;)Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;
    .locals 2

    .line 199
    invoke-static {p1}, Lcom/android/tools/build/apkzlib/zip/EncodeUtils;->canAsciiEncode(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 200
    invoke-static {v0}, Lcom/android/tools/build/apkzlib/zip/GPFlags;->make(Z)Lcom/android/tools/build/apkzlib/zip/GPFlags;

    move-result-object v0

    .line 201
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-static {p1, v0}, Lcom/android/tools/build/apkzlib/zip/EncodeUtils;->encode(Ljava/lang/String;Lcom/android/tools/build/apkzlib/zip/GPFlags;)[B

    move-result-object v1

    invoke-virtual {p0, p1, v1, v0, p2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->link(Ljava/lang/String;[BLcom/android/tools/build/apkzlib/zip/GPFlags;Lcom/android/tools/build/apkzlib/zip/ZFile;)Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object p0

    return-object p0
.end method

.method private readDataDescriptorRecord()Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 491
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCompressionInfoWithWait()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    move-result-object v0

    .line 493
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    .line 494
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getOffset()J

    move-result-wide v1

    sget v3, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->FIXED_LOCAL_FILE_HEADER_SIZE:I

    int-to-long v3, v3

    add-long/2addr v1, v3

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    .line 496
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->localExtra:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    .line 497
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->size()I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    .line 498
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getCompressedSize()J

    move-result-wide v3

    add-long/2addr v1, v3

    .line 499
    sget-object v3, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->DATA_DESCRIPTOR_WITH_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    iget v3, v3, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->size:I

    new-array v3, v3, [B

    .line 500
    iget-object v4, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v4, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directFullyRead(J[B)V

    .line 502
    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 504
    new-instance v2, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    const-string v3, "Data descriptor signature"

    const/4 v4, 0x0

    new-array v5, v4, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    invoke-direct {v2, v4, v3, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    .line 505
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    .line 506
    invoke-virtual {v2, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v5

    const-wide/32 v7, 0x8074b50

    cmp-long v2, v5, v7

    if-nez v2, :cond_0

    .line 509
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->DATA_DESCRIPTOR_WITH_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    goto :goto_0

    .line 511
    :cond_0
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->DATA_DESCRIPTOR_WITHOUT_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    .line 512
    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    .line 515
    :goto_0
    new-instance v3, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    const-string v5, "CRC32"

    new-array v6, v4, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    invoke-direct {v3, v4, v5, v6}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    .line 516
    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v6

    const-string v7, "Compressed size"

    new-array v8, v4, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    invoke-direct {v5, v6, v7, v8}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    .line 517
    new-instance v6, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 518
    invoke-virtual {v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v7

    const-string v8, "Uncompressed size"

    new-array v4, v4, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    invoke-direct {v6, v7, v8, v4}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    .line 520
    iget-object v4, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v4}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCrc32()J

    move-result-wide v7

    iget-object v4, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    invoke-virtual {v3, v1, v7, v8, v4}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->verify(Ljava/nio/ByteBuffer;JLcom/android/tools/build/apkzlib/zip/VerifyLog;)V

    .line 521
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getCompressedSize()J

    move-result-wide v3

    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    invoke-virtual {v5, v1, v3, v4, v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->verify(Ljava/nio/ByteBuffer;JLcom/android/tools/build/apkzlib/zip/VerifyLog;)V

    .line 522
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getUncompressedSize()J

    move-result-wide v3

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    invoke-virtual {v6, v1, v3, v4, p0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->verify(Ljava/nio/ByteBuffer;JLcom/android/tools/build/apkzlib/zip/VerifyLog;)V

    return-object v2
.end method

.method private readLocalHeader()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 425
    sget v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->FIXED_LOCAL_FILE_HEADER_SIZE:I

    new-array v0, v0, [B

    .line 426
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getOffset()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directFullyRead(J[B)V

    .line 428
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCompressionInfoWithWait()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    move-result-object v1

    .line 430
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 431
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_LOCAL_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v2, v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->verify(Ljava/nio/ByteBuffer;)V

    .line 432
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_VERSION_EXTRACT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getVersionExtract()J

    move-result-wide v3

    iget-object v5, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->verify(Ljava/nio/ByteBuffer;JLcom/android/tools/build/apkzlib/zip/VerifyLog;)V

    .line 433
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_GP_BIT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getGpBit()Lcom/android/tools/build/apkzlib/zip/GPFlags;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/GPFlags;->getValue()J

    move-result-wide v3

    iget-object v5, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->verify(Ljava/nio/ByteBuffer;JLcom/android/tools/build/apkzlib/zip/VerifyLog;)V

    .line 434
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_METHOD:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getMethod()Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    move-result-object v3

    iget v3, v3, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->methodCode:I

    int-to-long v3, v3

    iget-object v5, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->verify(Ljava/nio/ByteBuffer;JLcom/android/tools/build/apkzlib/zip/VerifyLog;)V

    .line 436
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->areTimestampsIgnored()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 437
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_LAST_MOD_TIME:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v2, v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->skip(Ljava/nio/ByteBuffer;)V

    .line 438
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_LAST_MOD_DATE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v2, v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->skip(Ljava/nio/ByteBuffer;)V

    goto :goto_0

    .line 440
    :cond_0
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_LAST_MOD_TIME:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getLastModTime()J

    move-result-wide v3

    iget-object v5, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->verify(Ljava/nio/ByteBuffer;JLcom/android/tools/build/apkzlib/zip/VerifyLog;)V

    .line 441
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_LAST_MOD_DATE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getLastModDate()J

    move-result-wide v3

    iget-object v5, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->verify(Ljava/nio/ByteBuffer;JLcom/android/tools/build/apkzlib/zip/VerifyLog;)V

    .line 449
    :goto_0
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getGpBit()Lcom/android/tools/build/apkzlib/zip/GPFlags;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/GPFlags;->isDeferredCrc()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 450
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_CRC32:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v1, v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->skip(Ljava/nio/ByteBuffer;)V

    .line 451
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_COMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v1, v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->skip(Ljava/nio/ByteBuffer;)V

    .line 452
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_UNCOMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v1, v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->skip(Ljava/nio/ByteBuffer;)V

    goto :goto_1

    .line 454
    :cond_1
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_CRC32:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCrc32()J

    move-result-wide v3

    iget-object v5, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->verify(Ljava/nio/ByteBuffer;JLcom/android/tools/build/apkzlib/zip/VerifyLog;)V

    .line 455
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_COMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getCompressedSize()J

    move-result-wide v3

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    invoke-virtual {v2, v0, v3, v4, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->verify(Ljava/nio/ByteBuffer;JLcom/android/tools/build/apkzlib/zip/VerifyLog;)V

    .line 456
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_UNCOMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getUncompressedSize()J

    move-result-wide v2

    iget-object v4, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->verify(Ljava/nio/ByteBuffer;JLcom/android/tools/build/apkzlib/zip/VerifyLog;)V

    .line 459
    :goto_1
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_FILE_NAME_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getEncodedFileName()[B

    move-result-object v2

    array-length v2, v2

    int-to-long v2, v2

    invoke-virtual {v1, v0, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->verify(Ljava/nio/ByteBuffer;J)V

    .line 460
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_EXTRA_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v1, v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    .line 461
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getOffset()J

    move-result-wide v4

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    int-to-long v0, v0

    add-long/2addr v4, v0

    .line 462
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getEncodedFileName()[B

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [B

    .line 463
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v1, v4, v5, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directFullyRead(J[B)V

    .line 465
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getGpBit()Lcom/android/tools/build/apkzlib/zip/GPFlags;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/tools/build/apkzlib/zip/EncodeUtils;->decode([BLcom/android/tools/build/apkzlib/zip/GPFlags;)Ljava/lang/String;

    move-result-object v0

    .line 466
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 467
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    iget-object v6, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    .line 471
    invoke-virtual {v6}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 468
    const-string v6, "Central directory reports file as being named \'%s\' but local headerreports file being named \'%s\'."

    invoke-static {v6, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 467
    invoke-interface {v1, v0}, Lcom/android/tools/build/apkzlib/zip/VerifyLog;->log(Ljava/lang/String;)V

    .line 474
    :cond_2
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getEncodedFileName()[B

    move-result-object v0

    array-length v0, v0

    int-to-long v0, v0

    add-long/2addr v4, v0

    .line 475
    invoke-static {v2, v3}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v0

    new-array v0, v0, [B

    .line 476
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v1, v4, v5, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directFullyRead(J[B)V

    .line 477
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ExtraField;

    invoke-direct {v1, v0}, Lcom/android/tools/build/apkzlib/zip/ExtraField;-><init>([B)V

    iput-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->localExtra:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    return-void
.end method

.method private writeData(Ljava/nio/ByteBuffer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 714
    invoke-virtual {p0, p1, v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->writeData(Ljava/nio/ByteBuffer;I)V

    return-void
.end method


# virtual methods
.method public delete()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 381
    invoke-virtual {p0, v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->delete(Z)V

    return-void
.end method

.method delete(Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 394
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->deleted:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const-string v2, "deleted"

    invoke-static {v0, v2}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 395
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v0, p0, p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->delete(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Z)V

    .line 396
    iput-boolean v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->deleted:Z

    .line 397
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->source:Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->close()V

    return-void
.end method

.method public getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;
    .locals 0

    .line 411
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    return-object p0
.end method

.method public getDataDescriptorType()Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;
    .locals 0

    .line 676
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->dataDescriptorType:Lcom/google/common/base/Supplier;

    invoke-interface {p0}, Lcom/google/common/base/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    return-object p0
.end method

.method getInFileSize()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 318
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->deleted:Z

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "deleted"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 319
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCompressionInfoWithWait()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getCompressedSize()J

    move-result-wide v0

    .line 320
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getLocalHeaderSize()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->dataDescriptorType:Lcom/google/common/base/Supplier;

    .line 321
    invoke-interface {p0}, Lcom/google/common/base/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    iget p0, p0, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->size:I

    int-to-long v2, p0

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getLocalExtra()Lcom/android/tools/build/apkzlib/zip/ExtraField;
    .locals 0

    .line 781
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->localExtra:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    return-object p0
.end method

.method public getLocalHeaderSize()I
    .locals 2

    .line 306
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->deleted:Z

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "deleted"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 307
    sget v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->FIXED_LOCAL_FILE_HEADER_SIZE:I

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getEncodedFileName()[B

    move-result-object v1

    array-length v1, v1

    add-int/2addr v0, v1

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->localExtra:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->size()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public getNestedOffset()J
    .locals 2

    .line 772
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->nestedOffset:J

    return-wide v0
.end method

.method getSource()Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;
    .locals 0

    .line 667
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->source:Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    return-object p0
.end method

.method public getType()Lcom/android/tools/build/apkzlib/zip/StoredEntryType;
    .locals 2

    .line 369
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->deleted:Z

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "deleted"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 370
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->type:Lcom/android/tools/build/apkzlib/zip/StoredEntryType;

    return-object p0
.end method

.method public getVerifyLog()Lcom/android/tools/build/apkzlib/zip/VerifyLog;
    .locals 0

    .line 836
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    return-object p0
.end method

.method public isDeleted()Z
    .locals 0

    .line 402
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->deleted:Z

    return p0
.end method

.method public isDummyEntry()Z
    .locals 0

    .line 768
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->dummy:Z

    return p0
.end method

.method public isLinkingEntry()Z
    .locals 0

    .line 764
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->linkedEntry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method loadSourceIntoMemory()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 638
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getOffset()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    return-void

    .line 646
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->storage:Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    invoke-interface {v0}, Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;->makeBuilder()Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;

    move-result-object v0

    .line 647
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->source:Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->getRawByteSource()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->openStream()Ljava/io/InputStream;

    move-result-object v1

    .line 648
    :try_start_0
    invoke-static {v1, v0}, Lcom/google/common/io/ByteStreams;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_1

    .line 649
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 651
    :cond_1
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;->build()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object v0

    .line 652
    invoke-direct {p0, v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->createSourcesFromRawContents(Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;)Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    move-result-object v0

    .line 654
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->source:Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    .line 655
    :try_start_1
    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->source:Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    .line 656
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {p0, v2, v3}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->setOffset(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_2

    .line 657
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->close()V

    :cond_2
    return-void

    :catchall_0
    move-exception p0

    if-eqz v1, :cond_3

    .line 654
    :try_start_2
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    throw p0

    :catchall_2
    move-exception p0

    if-eqz v1, :cond_4

    .line 647
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    throw p0
.end method

.method public open()Ljava/io/InputStream;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 331
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->source:Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->getProcessedByteSource()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;->openStream()Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public read([B)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 354
    array-length v0, p1

    int-to-long v0, v0

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getUncompressedSize()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    .line 358
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->open()Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 359
    :try_start_0
    array-length p0, p1

    const/4 v1, 0x0

    invoke-static {v0, p1, v1, p0}, Lcom/google/common/io/ByteStreams;->read(Ljava/io/InputStream;[BII)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 360
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return p0

    :catchall_0
    move-exception p0

    .line 358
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

    .line 355
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    .line 356
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Buffer to small while reading {}"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public read()[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 341
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->open()Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 342
    :try_start_0
    invoke-static {v0}, Lcom/google/common/io/ByteStreams;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 343
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 341
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method public realign()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 756
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->deleted:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const-string v2, "Entry has been deleted."

    invoke-static {v0, v2}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 758
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->isLinkingEntry()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 760
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v0, p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->realign(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Z

    move-result p0

    return p0
.end method

.method removeDataDescriptor()Z
    .locals 2

    .line 686
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->dataDescriptorType:Lcom/google/common/base/Supplier;

    invoke-interface {v0}, Lcom/google/common/base/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->NO_DATA_DESCRIPTOR:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    if-ne v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 690
    :cond_0
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->NO_DATA_DESCRIPTOR:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    invoke-static {v0}, Lcom/google/common/base/Suppliers;->ofInstance(Ljava/lang/Object;)Lcom/google/common/base/Supplier;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->dataDescriptorType:Lcom/google/common/base/Supplier;

    .line 691
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->resetDeferredCrc()V

    const/4 p0, 0x1

    return p0
.end method

.method replaceSourceFromZip(J)V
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

    .line 620
    :goto_0
    const-string v1, "zipFileOffset < 0"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 622
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->source:Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    .line 623
    invoke-direct {p0, p1, p2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->createSourceFromZip(J)Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    move-result-object v1

    iput-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->source:Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;

    .line 624
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v1, p1, p2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->setOffset(J)V

    .line 625
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->isLinkingEntry()Z

    move-result p0

    if-nez p0, :cond_1

    .line 626
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;->close()V

    :cond_1
    return-void
.end method

.method public setLocalExtra(Lcom/android/tools/build/apkzlib/zip/ExtraField;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 791
    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->setLocalExtraNoNotify(Lcom/android/tools/build/apkzlib/zip/ExtraField;)Z

    move-result p1

    .line 792
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v0, p0, p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->localHeaderChanged(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Z)V

    return-void
.end method

.method setLocalExtraNoNotify(Lcom/android/tools/build/apkzlib/zip/ExtraField;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 818
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->loadSourceIntoMemory()V

    .line 820
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->localExtra:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->size()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->size()I

    move-result v1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 826
    :goto_0
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->localExtra:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    return v0
.end method

.method toHeaderData([B)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 703
    array-length v0, p1

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_EXTRA_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 705
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v1

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getEncodedFileName()[B

    move-result-object v2

    array-length v2, v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->localExtra:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->size()I

    move-result v2

    add-int/2addr v1, v2

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Buffer should be at least the header size"

    .line 703
    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 708
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 709
    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->writeData(Ljava/nio/ByteBuffer;)V

    .line 710
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p0

    return p0
.end method

.method writeData(Ljava/nio/ByteBuffer;I)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 718
    :goto_0
    const-string v1, "extraOffset < 0"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 719
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCompressionInfoWithWait()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    move-result-object v0

    .line 721
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_LOCAL_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v1, p1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;)V

    .line 722
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_VERSION_EXTRACT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getVersionExtract()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 723
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_GP_BIT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getGpBit()Lcom/android/tools/build/apkzlib/zip/GPFlags;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/GPFlags;->getValue()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 724
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_METHOD:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getMethod()Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    move-result-object v2

    iget v2, v2, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->methodCode:I

    int-to-long v2, v2

    invoke-virtual {v1, p1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 726
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->areTimestampsIgnored()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 727
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_LAST_MOD_TIME:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    const-wide/16 v2, 0x0

    invoke-virtual {v1, p1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 728
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_LAST_MOD_DATE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v1, p1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    goto :goto_1

    .line 730
    :cond_1
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_LAST_MOD_TIME:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getLastModTime()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 731
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_LAST_MOD_DATE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getLastModDate()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 734
    :goto_1
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_CRC32:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCrc32()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;J)V

    .line 735
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_COMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getCompressedSize()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;J)V

    .line 736
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_UNCOMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getUncompressedSize()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;J)V

    .line 737
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_FILE_NAME_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getEncodedFileName()[B

    move-result-object v1

    array-length v1, v1

    int-to-long v1, v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 738
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->F_EXTRA_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->localExtra:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->size()I

    move-result v1

    add-int/2addr v1, p2

    int-to-long v1, v1

    iget-wide v3, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->nestedOffset:J

    add-long/2addr v1, v3

    invoke-virtual {v0, p1, v1, v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 740
    iget-object p2, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->cdh:Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    invoke-virtual {p2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getEncodedFileName()[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 741
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->localExtra:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->write(Ljava/nio/ByteBuffer;)V

    return-void
.end method
