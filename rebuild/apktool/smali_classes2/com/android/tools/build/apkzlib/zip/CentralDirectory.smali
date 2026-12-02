.class Lcom/android/tools/build/apkzlib/zip/CentralDirectory;
.super Ljava/lang/Object;
.source "CentralDirectory.java"


# static fields
.field private static final ASCII_BIT:I = 0x1

.field private static final F_COMMENT_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_COMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field private static final F_CRC32:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field private static final F_DISK_NUMBER_START:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_EXTERNAL_ATTRIBUTES:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field private static final F_EXTRA_FIELD_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_FILE_NAME_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_GP_BIT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_INTERNAL_ATTRIBUTES:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_LAST_MOD_DATE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_LAST_MOD_TIME:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_MADE_BY:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_METHOD:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field private static final F_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field private static final F_UNCOMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field static final F_VERSION_EXTRACT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final MAX_VERSION_TO_EXTRACT:I = 0x14


# instance fields
.field private final bytesSupplier:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/build/apkzlib/utils/CachedSupplier<",
            "[B>;"
        }
    .end annotation
.end field

.field private final entries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/tools/build/apkzlib/zip/StoredEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final file:Lcom/android/tools/build/apkzlib/zip/ZFile;

.field private final verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;


# direct methods
.method public static synthetic $r8$lambda$bANEPwkSSKM6e_mT9SwlzbRQ_gY(Lcom/android/tools/build/apkzlib/zip/CentralDirectory;)[B
    .locals 0

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->computeByteRepresentation()[B

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 7

    .line 43
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    const-wide/32 v1, 0x2014b50    # 1.6619997E-316

    const-string v3, "Signature"

    const/4 v4, 0x0

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(IJLjava/lang/String;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 46
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 47
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v0

    const/4 v2, 0x1

    new-array v3, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v3, v4

    const-string v5, "Made by"

    invoke-direct {v1, v0, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_MADE_BY:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 51
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 53
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v1

    new-array v3, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v3, v4

    const-string v5, "Version to extract"

    invoke-direct {v0, v1, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_VERSION_EXTRACT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 56
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 57
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    const-string v3, "GP bit"

    new-array v5, v4, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    invoke-direct {v1, v0, v3, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_GP_BIT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 63
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v1

    const-string v3, "Method"

    new-array v5, v4, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    invoke-direct {v0, v1, v3, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_METHOD:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 69
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 70
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    const-string v3, "Last modification time"

    new-array v5, v4, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    invoke-direct {v1, v0, v3, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_LAST_MOD_TIME:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 76
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 77
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v1

    const-string v3, "Last modification date"

    new-array v5, v4, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    invoke-direct {v0, v1, v3, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_LAST_MOD_DATE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 83
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    const-string v3, "CRC32"

    new-array v5, v4, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    invoke-direct {v1, v0, v3, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_CRC32:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 90
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 91
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v1

    new-array v3, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v3, v4

    const-string v5, "Compressed size"

    invoke-direct {v0, v1, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_COMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 98
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 100
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v0

    new-array v3, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v3, v4

    const-string v5, "Uncompressed size"

    invoke-direct {v1, v0, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_UNCOMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 107
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 109
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v1

    new-array v3, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v3, v4

    const-string v5, "File name length"

    invoke-direct {v0, v1, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_FILE_NAME_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 116
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 118
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    new-array v3, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v3, v4

    const-string v5, "Extra field length"

    invoke-direct {v1, v0, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_EXTRA_FIELD_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 124
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 126
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v1

    new-array v3, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v3, v4

    const-string v5, "Comment length"

    invoke-direct {v0, v1, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_COMMENT_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 132
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 133
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    const-wide/16 v5, 0x0

    const-string v3, "Disk start"

    invoke-direct {v1, v0, v5, v6, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(IJLjava/lang/String;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_DISK_NUMBER_START:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 136
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 137
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v1

    const-string v3, "Int attributes"

    new-array v5, v4, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    invoke-direct {v0, v1, v3, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_INTERNAL_ATTRIBUTES:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 140
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 141
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    const-string v3, "Ext attributes"

    new-array v5, v4, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    invoke-direct {v1, v0, v3, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_EXTERNAL_ATTRIBUTES:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 148
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 150
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v1

    new-array v2, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v3, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v3}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v3, v2, v4

    const-string v3, "Offset"

    invoke-direct {v0, v1, v3, v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    return-void
.end method

.method constructor <init>(Lcom/android/tools/build/apkzlib/zip/ZFile;)V
    .locals 2

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 180
    invoke-static {}, Lcom/google/common/collect/Maps;->newHashMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->entries:Ljava/util/Map;

    .line 181
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    .line 182
    new-instance v0, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    new-instance v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectory$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectory$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/zip/CentralDirectory;)V

    invoke-direct {v0, v1}, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;-><init>(Lcom/google/common/base/Supplier;)V

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->bytesSupplier:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    .line 183
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->getVerifyLog()Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    return-void
.end method

.method private computeByteRepresentation()[B
    .locals 11

    .line 411
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->entries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Lcom/google/common/collect/Lists;->newArrayList(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object v0

    .line 412
    sget-object v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->COMPARE_BY_NAME:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 414
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->entries:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    new-array v1, v1, [Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    .line 415
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->entries:Ljava/util/Map;

    .line 416
    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    new-array v2, v2, [Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    .line 417
    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->entries:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    new-array v3, v3, [[B

    .line 418
    iget-object v4, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->entries:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v4

    new-array v4, v4, [[B

    .line 419
    iget-object v5, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->entries:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v5

    new-array v5, v5, [[B

    .line 427
    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v6, 0x0

    move v7, v6

    move v8, v7

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 428
    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v9

    aput-object v9, v1, v8

    .line 429
    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCompressionInfoWithWait()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    move-result-object v9

    aput-object v9, v2, v8

    .line 430
    aget-object v9, v1, v8

    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getEncodedFileName()[B

    move-result-object v9

    aput-object v9, v3, v8

    .line 431
    aget-object v9, v1, v8

    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getExtraField()Lcom/android/tools/build/apkzlib/zip/ExtraField;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->size()I

    move-result v9

    new-array v9, v9, [B

    aput-object v9, v4, v8

    .line 432
    aget-object v9, v1, v8

    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getExtraField()Lcom/android/tools/build/apkzlib/zip/ExtraField;

    move-result-object v9

    aget-object v10, v4, v8

    invoke-static {v10}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->write(Ljava/nio/ByteBuffer;)V

    .line 433
    aget-object v9, v1, v8

    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getComment()[B

    move-result-object v9

    aput-object v9, v5, v8

    .line 435
    sget-object v9, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 436
    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v9

    aget-object v10, v3, v8

    array-length v10, v10

    add-int/2addr v9, v10

    aget-object v10, v4, v8

    array-length v10, v10

    add-int/2addr v9, v10

    aget-object v10, v5, v8

    array-length v10, v10

    add-int/2addr v9, v10

    add-int/2addr v7, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 443
    :cond_0
    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 445
    :goto_1
    iget-object v7, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->entries:Ljava/util/Map;

    invoke-interface {v7}, Ljava/util/Map;->size()I

    move-result v7

    if-ge v6, v7, :cond_2

    .line 446
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v7, v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;)V

    .line 447
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_MADE_BY:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    aget-object v8, v1, v6

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getMadeBy()J

    move-result-wide v8

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 448
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_VERSION_EXTRACT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    aget-object v8, v2, v6

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getVersionExtract()J

    move-result-wide v8

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 449
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_GP_BIT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    aget-object v8, v1, v6

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getGpBit()Lcom/android/tools/build/apkzlib/zip/GPFlags;

    move-result-object v8

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/GPFlags;->getValue()J

    move-result-wide v8

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 450
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_METHOD:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    aget-object v8, v2, v6

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getMethod()Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    move-result-object v8

    iget v8, v8, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->methodCode:I

    int-to-long v8, v8

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 452
    iget-object v7, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v7}, Lcom/android/tools/build/apkzlib/zip/ZFile;->areTimestampsIgnored()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 453
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_LAST_MOD_TIME:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    const-wide/16 v8, 0x0

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 454
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_LAST_MOD_DATE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    goto :goto_2

    .line 456
    :cond_1
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_LAST_MOD_TIME:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    aget-object v8, v1, v6

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getLastModTime()J

    move-result-wide v8

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 457
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_LAST_MOD_DATE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    aget-object v8, v1, v6

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getLastModDate()J

    move-result-wide v8

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 460
    :goto_2
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_CRC32:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    aget-object v8, v1, v6

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCrc32()J

    move-result-wide v8

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;J)V

    .line 461
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_COMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    aget-object v8, v2, v6

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->getCompressedSize()J

    move-result-wide v8

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;J)V

    .line 462
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_UNCOMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    aget-object v8, v1, v6

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getUncompressedSize()J

    move-result-wide v8

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;J)V

    .line 464
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_FILE_NAME_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    aget-object v8, v1, v6

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getEncodedFileName()[B

    move-result-object v8

    array-length v8, v8

    int-to-long v8, v8

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 465
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_EXTRA_FIELD_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    aget-object v8, v1, v6

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getExtraField()Lcom/android/tools/build/apkzlib/zip/ExtraField;

    move-result-object v8

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->size()I

    move-result v8

    int-to-long v8, v8

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 466
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_COMMENT_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    aget-object v8, v1, v6

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getComment()[B

    move-result-object v8

    array-length v8, v8

    int-to-long v8, v8

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 467
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_DISK_NUMBER_START:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v7, v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;)V

    .line 468
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_INTERNAL_ATTRIBUTES:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    aget-object v8, v1, v6

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getInternalAttributes()J

    move-result-wide v8

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 469
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_EXTERNAL_ATTRIBUTES:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    aget-object v8, v1, v6

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getExternalAttributes()J

    move-result-wide v8

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;J)V

    .line 470
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    aget-object v8, v1, v6

    invoke-virtual {v8}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getOffset()J

    move-result-wide v8

    invoke-virtual {v7, v0, v8, v9}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;J)V

    .line 472
    aget-object v7, v3, v6

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 473
    aget-object v7, v4, v6

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 474
    aget-object v7, v5, v6

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_1

    .line 477
    :cond_2
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 479
    new-instance v0, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method static makeFromData(Ljava/nio/ByteBuffer;JLcom/android/tools/build/apkzlib/zip/ZFile;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)Lcom/android/tools/build/apkzlib/zip/CentralDirectory;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 203
    const-string v0, "bytes == null"

    invoke-static {p0, v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 204
    :goto_0
    const-string v3, "count < 0"

    invoke-static {v2, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 206
    new-instance v2, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;

    invoke-direct {v2, p3}, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;-><init>(Lcom/android/tools/build/apkzlib/zip/ZFile;)V

    :goto_1
    cmp-long p3, v0, p1

    if-gez p3, :cond_1

    .line 210
    :try_start_0
    invoke-direct {v2, p0, p4}, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->readEntry(Ljava/nio/ByteBuffer;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-wide/16 v3, 0x1

    add-long/2addr v0, v3

    goto :goto_1

    :catch_0
    move-exception p1

    .line 212
    new-instance p2, Ljava/io/IOException;

    .line 217
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result p0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Failed to read directory entry index "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, " (total directory bytes read: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, ")."

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :cond_1
    return-object v2
.end method

.method static makeFromEntries(Ljava/util/Set;Lcom/android/tools/build/apkzlib/zip/ZFile;)Lcom/android/tools/build/apkzlib/zip/CentralDirectory;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/android/tools/build/apkzlib/zip/StoredEntry;",
            ">;",
            "Lcom/android/tools/build/apkzlib/zip/ZFile;",
            ")",
            "Lcom/android/tools/build/apkzlib/zip/CentralDirectory;"
        }
    .end annotation

    .line 235
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;

    invoke-direct {v0, p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;-><init>(Lcom/android/tools/build/apkzlib/zip/ZFile;)V

    .line 236
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 237
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v1

    .line 238
    iget-object v2, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->entries:Ljava/util/Map;

    .line 239
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    const-string v3, "Duplicate filename"

    .line 238
    invoke-static {v2, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 240
    iget-object v2, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->entries:Ljava/util/Map;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private readEntry(Ljava/nio/ByteBuffer;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V
    .locals 37
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 257
    const-string v2, "\'."

    sget-object v3, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v3, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->verify(Ljava/nio/ByteBuffer;)V

    .line 258
    sget-object v3, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_MADE_BY:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v3, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v3

    .line 260
    sget-object v5, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_VERSION_EXTRACT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v5, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v10

    .line 261
    iget-object v5, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    const-wide/16 v6, 0x14

    cmp-long v6, v10, v6

    if-gtz v6, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    .line 264
    :goto_0
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    .line 261
    const-string v12, "Ignored unknown version needed to extract in zip directory entry: %s."

    invoke-interface {v5, v6, v12, v9}, Lcom/android/tools/build/apkzlib/zip/VerifyLog;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 266
    sget-object v5, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_GP_BIT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v5, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v5

    .line 267
    invoke-static {v5, v6}, Lcom/android/tools/build/apkzlib/zip/GPFlags;->from(J)Lcom/android/tools/build/apkzlib/zip/GPFlags;

    move-result-object v5

    .line 269
    sget-object v6, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_METHOD:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v6, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v12

    .line 270
    invoke-static {v12, v13}, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->fromCode(J)Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    move-result-object v9

    .line 271
    iget-object v6, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    if-eqz v9, :cond_1

    const/4 v14, 0x1

    goto :goto_1

    :cond_1
    const/4 v14, 0x0

    :goto_1
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v12

    const-string v13, "Unknown method in zip directory entry: %s."

    invoke-interface {v6, v14, v13, v12}, Lcom/android/tools/build/apkzlib/zip/VerifyLog;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 275
    iget-object v6, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v6}, Lcom/android/tools/build/apkzlib/zip/ZFile;->areTimestampsIgnored()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 278
    sget-object v6, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_LAST_MOD_TIME:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v6, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->skip(Ljava/nio/ByteBuffer;)V

    .line 279
    sget-object v6, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_LAST_MOD_DATE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v6, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->skip(Ljava/nio/ByteBuffer;)V

    const-wide/16 v14, 0x0

    const-wide/16 v24, 0x0

    goto :goto_2

    .line 281
    :cond_2
    sget-object v6, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_LAST_MOD_TIME:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v6, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v14

    .line 282
    sget-object v6, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_LAST_MOD_DATE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v6, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v16

    move-wide/from16 v24, v16

    .line 285
    :goto_2
    sget-object v6, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_CRC32:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v6, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v12

    .line 286
    sget-object v6, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_COMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v6, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v18

    .line 287
    sget-object v6, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_UNCOMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v6, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v20

    .line 288
    sget-object v6, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_FILE_NAME_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v6, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v22

    invoke-static/range {v22 .. v23}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v6

    .line 289
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_EXTRA_FIELD_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v7, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v26

    invoke-static/range {v26 .. v27}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v7

    .line 290
    sget-object v8, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_COMMENT_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v8, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v26

    invoke-static/range {v26 .. v27}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v8

    move-wide/from16 v26, v12

    .line 292
    sget-object v12, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_DISK_NUMBER_START:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    iget-object v13, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    invoke-virtual {v12, v1, v13}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->verify(Ljava/nio/ByteBuffer;Lcom/android/tools/build/apkzlib/zip/VerifyLog;)V

    .line 293
    sget-object v12, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_INTERNAL_ATTRIBUTES:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v12, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v12

    move-wide/from16 v28, v14

    .line 294
    iget-object v14, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    const-wide/16 v30, -0x2

    and-long v30, v12, v30

    const-wide/16 v15, 0x0

    cmp-long v15, v30, v15

    if-nez v15, :cond_3

    const/4 v15, 0x1

    goto :goto_3

    :cond_3
    const/4 v15, 0x0

    .line 297
    :goto_3
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    move-wide/from16 v22, v12

    filled-new-array/range {v16 .. v16}, [Ljava/lang/Object;

    move-result-object v12

    .line 294
    const-string v13, "Ignored invalid internal attributes: %s."

    invoke-interface {v14, v15, v13, v12}, Lcom/android/tools/build/apkzlib/zip/VerifyLog;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 299
    sget-object v12, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_EXTERNAL_ATTRIBUTES:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v12, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v14

    .line 300
    sget-object v12, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->F_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v12, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v12

    move-wide/from16 v16, v12

    int-to-long v12, v6

    move-wide/from16 v30, v14

    int-to-long v14, v7

    add-long/2addr v12, v14

    int-to-long v14, v8

    add-long/2addr v12, v14

    .line 304
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v14

    add-int v15, v6, v7

    add-int/2addr v15, v8

    if-lt v14, v15, :cond_5

    .line 319
    new-array v14, v6, [B

    .line 320
    invoke-virtual {v1, v14}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 321
    invoke-static {v14, v5}, Lcom/android/tools/build/apkzlib/zip/EncodeUtils;->decode([BLcom/android/tools/build/apkzlib/zip/GPFlags;)Ljava/lang/String;

    move-result-object v15

    .line 323
    new-array v13, v7, [B

    .line 324
    invoke-virtual {v1, v13}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 326
    new-array v12, v8, [B

    .line 327
    invoke-virtual {v1, v12}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 334
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    move-object v6, v1

    move-object v7, v9

    move-wide/from16 v8, v18

    invoke-direct/range {v6 .. v11}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;-><init>(Lcom/android/tools/build/apkzlib/zip/CompressionMethod;JJ)V

    .line 335
    invoke-static {v1}, Lcom/google/common/util/concurrent/Futures;->immediateFuture(Ljava/lang/Object;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v1

    .line 337
    new-instance v6, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    iget-object v7, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    move-wide/from16 v32, v16

    move-wide/from16 v10, v22

    move-wide/from16 v8, v26

    move-object/from16 v26, v2

    move-object v2, v12

    move-object v12, v6

    move-object v0, v13

    move-object v13, v15

    move-wide/from16 v34, v30

    move-object/from16 v36, v15

    move-wide/from16 v15, v20

    move-object/from16 v17, v1

    move-object/from16 v18, v5

    move-object/from16 v19, v7

    move-wide/from16 v20, v28

    move-wide/from16 v22, v24

    invoke-direct/range {v12 .. v23}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;-><init>(Ljava/lang/String;[BJLjava/util/concurrent/Future;Lcom/android/tools/build/apkzlib/zip/GPFlags;Lcom/android/tools/build/apkzlib/zip/ZFile;JJ)V

    .line 347
    invoke-virtual {v6, v3, v4}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->setMadeBy(J)V

    move-wide/from16 v14, v28

    .line 348
    invoke-virtual {v6, v14, v15}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->setLastModTime(J)V

    move-wide/from16 v12, v24

    .line 349
    invoke-virtual {v6, v12, v13}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->setLastModDate(J)V

    .line 350
    invoke-virtual {v6, v8, v9}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->setCrc32(J)V

    .line 351
    invoke-virtual {v6, v10, v11}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->setInternalAttributes(J)V

    move-wide/from16 v3, v34

    .line 352
    invoke-virtual {v6, v3, v4}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->setExternalAttributes(J)V

    move-wide/from16 v3, v32

    .line 353
    invoke-virtual {v6, v3, v4}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->setOffset(J)V

    .line 354
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ExtraField;

    invoke-direct {v1, v0}, Lcom/android/tools/build/apkzlib/zip/ExtraField;-><init>([B)V

    invoke-virtual {v6, v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->setExtraFieldNoNotify(Lcom/android/tools/build/apkzlib/zip/ExtraField;)V

    .line 355
    invoke-virtual {v6, v2}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->setComment([B)V

    .line 360
    :try_start_0
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    move-object/from16 v1, p0

    iget-object v2, v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    const/4 v3, 0x0

    move-object/from16 v4, p2

    invoke-direct {v0, v6, v2, v3, v4}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;-><init>(Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;Lcom/android/tools/build/apkzlib/zip/ZFile;Lcom/android/tools/build/apkzlib/zip/ProcessedAndRawByteSources;Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 365
    iget-object v2, v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->entries:Ljava/util/Map;

    move-object/from16 v3, v36

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 366
    iget-object v2, v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "File file contains duplicate file \'"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v5, v26

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Lcom/android/tools/build/apkzlib/zip/VerifyLog;->log(Ljava/lang/String;)V

    .line 369
    :cond_4
    iget-object v1, v1, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->entries:Ljava/util/Map;

    invoke-interface {v1, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :catch_0
    move-exception v0

    move-object/from16 v5, v26

    move-object/from16 v3, v36

    .line 362
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Failed to read stored entry \'"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 305
    :cond_5
    new-instance v0, Ljava/io/IOException;

    .line 315
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Directory entry should have "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " bytes remaining (name = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", extra = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", comment = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "), but it has "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method containsZip64Files()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method getEntries()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/tools/build/apkzlib/zip/StoredEntry;",
            ">;"
        }
    .end annotation

    .line 378
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->entries:Ljava/util/Map;

    invoke-static {p0}, Lcom/google/common/collect/ImmutableMap;->copyOf(Ljava/util/Map;)Lcom/google/common/collect/ImmutableMap;

    move-result-object p0

    return-object p0
.end method

.method toBytes()[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 400
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->bytesSupplier:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method
