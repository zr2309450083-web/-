.class public Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;
.super Ljava/lang/Object;
.source "Zip64Eocd.java"


# static fields
.field private static final DEFAULT_VERSION_MADE_BY:I = 0x18

.field private static final F_CD_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

.field private static final F_CD_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

.field private static final F_DISK_CD_START:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field private static final F_EOCD_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

.field private static final F_MADE_BY:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_NUMBER_OF_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field private static final F_RECORDS_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

.field private static final F_RECORDS_TOTAL:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

.field private static final F_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field private static final F_V2_CD_COMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

.field private static final F_V2_CD_COMPRESSION_METHOD:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_V2_CD_ENCRYPTION_FLAGS:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_V2_CD_ENCRYPTION_ID:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_V2_CD_ENCRYPTION_KEY_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_V2_CD_UNCOMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

.field private static final F_V2_HASH_ID:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_V2_HASH_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_VERSION_EXTRACT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final MIN_EOCD_SIZE:I = 0x2c

.field public static final SIZE_OFFSET:I

.field public static final TRUE_SIZE_DIFFERENCE:I


# instance fields
.field private final byteSupplier:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/build/apkzlib/utils/CachedSupplier<",
            "[B>;"
        }
    .end annotation
.end field

.field private final directoryOffset:J

.field private final directorySize:J

.field private final extraFields:Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

.field private final madeBy:J

.field private final totalRecords:J

.field private final versionToExtract:J


# direct methods
.method public static synthetic $r8$lambda$I2vMVAsna39suWJDQLgVzRI-AeU(Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;)[B
    .locals 0

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->computeByteRepresentation()[B

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 9

    .line 42
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    const-wide/32 v1, 0x6064b50

    const-string v3, "Zip64 EOCD signature"

    const/4 v4, 0x0

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(IJLjava/lang/String;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 53
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    .line 55
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v0

    const/4 v2, 0x1

    new-array v3, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantMinValue;

    const-wide/16 v6, 0x2c

    invoke-direct {v5, v6, v7}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantMinValue;-><init>(J)V

    aput-object v5, v3, v4

    const-string v5, "Zip64 EOCD size"

    invoke-direct {v1, v0, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_EOCD_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    .line 60
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 61
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->endOffset()I

    move-result v3

    new-array v5, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v6, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v6}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v6, v5, v4

    const-string v6, "Made by"

    invoke-direct {v0, v3, v6, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_MADE_BY:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 68
    new-instance v3, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 70
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    new-array v5, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v6, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantMinValue;

    const-wide/16 v7, 0x2d

    invoke-direct {v6, v7, v8}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantMinValue;-><init>(J)V

    aput-object v6, v5, v4

    const-string v6, "Version to extract"

    invoke-direct {v3, v0, v6, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v3, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_VERSION_EXTRACT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 79
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 80
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v3

    const-string v5, "Number of this disk"

    const-wide/16 v6, 0x0

    invoke-direct {v0, v3, v6, v7, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(IJLjava/lang/String;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_NUMBER_OF_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 86
    new-instance v3, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 87
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v0

    const-string v5, "Disk where CD starts"

    invoke-direct {v3, v0, v6, v7, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(IJLjava/lang/String;)V

    sput-object v3, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_DISK_CD_START:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 93
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    .line 95
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v3

    new-array v5, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v8, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v8}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v8, v5, v4

    const-string v8, "Record on disk count"

    invoke-direct {v0, v3, v8, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_RECORDS_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    .line 100
    new-instance v3, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    .line 102
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->endOffset()I

    move-result v0

    new-array v5, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v8, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v8}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v8, v5, v4

    const-string v8, "Total records"

    invoke-direct {v3, v0, v8, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v3, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_RECORDS_TOTAL:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    .line 107
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    .line 109
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->endOffset()I

    move-result v3

    new-array v5, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v8, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v8}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v8, v5, v4

    const-string v8, "Directory size"

    invoke-direct {v0, v3, v8, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_CD_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    .line 112
    new-instance v3, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    .line 114
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->endOffset()I

    move-result v0

    new-array v5, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v8, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v8}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v8, v5, v4

    const-string v8, "Directory offset"

    invoke-direct {v3, v0, v8, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v3, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_CD_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    .line 121
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 123
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->endOffset()I

    move-result v3

    const-string v5, "Version 2: Directory Compression method"

    invoke-direct {v0, v3, v6, v7, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(IJLjava/lang/String;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_COMPRESSION_METHOD:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 130
    new-instance v3, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    .line 132
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    new-array v5, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v8, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v8}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v8, v5, v4

    const-string v8, "Version 2: Directory Compressed Size"

    invoke-direct {v3, v0, v8, v5}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v3, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_COMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    .line 137
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    .line 139
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->endOffset()I

    move-result v3

    new-array v2, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v2, v4

    const-string v4, "Version 2: Directory Uncompressed Size"

    invoke-direct {v0, v3, v4, v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_UNCOMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    .line 147
    new-instance v2, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 149
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->endOffset()I

    move-result v0

    const-string v3, "Version 2: Directory Encryption"

    invoke-direct {v2, v0, v6, v7, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(IJLjava/lang/String;)V

    sput-object v2, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_ENCRYPTION_ID:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 158
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 160
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v2

    const-string v3, "Version 2: Directory Encryption key length"

    invoke-direct {v0, v2, v6, v7, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(IJLjava/lang/String;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_ENCRYPTION_KEY_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 168
    new-instance v2, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 170
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    const-string v3, "Version 2: Directory Encryption Flags"

    invoke-direct {v2, v0, v6, v7, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(IJLjava/lang/String;)V

    sput-object v2, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_ENCRYPTION_FLAGS:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 178
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 180
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v2

    const-string v3, "Version 2: Hash algorithm ID"

    invoke-direct {v0, v2, v6, v7, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(IJLjava/lang/String;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_HASH_ID:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 188
    new-instance v2, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 190
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    const-string v3, "Version 2: Hash length"

    invoke-direct {v2, v0, v6, v7, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(IJLjava/lang/String;)V

    sput-object v2, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_HASH_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 195
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->offset()I

    move-result v0

    sput v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->SIZE_OFFSET:I

    .line 202
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->endOffset()I

    move-result v0

    sput v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->TRUE_SIZE_DIFFERENCE:I

    return-void
.end method

.method constructor <init>(JJJZLcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;)V
    .locals 2

    .line 239
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x18

    .line 240
    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->madeBy:J

    .line 241
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->totalRecords:J

    .line 242
    iput-wide p5, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->directorySize:J

    .line 243
    iput-wide p3, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->directoryOffset:J

    if-eqz p7, :cond_0

    const-wide/16 p1, 0x3e

    goto :goto_0

    :cond_0
    const-wide/16 p1, 0x2d

    .line 247
    :goto_0
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->versionToExtract:J

    .line 248
    iput-object p8, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->extraFields:Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

    .line 250
    new-instance p1, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    new-instance p2, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;)V

    invoke-direct {p1, p2}, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;-><init>(Lcom/google/common/base/Supplier;)V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->byteSupplier:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    return-void
.end method

.method constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 260
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 262
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v2, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->verify(Ljava/nio/ByteBuffer;)V

    .line 263
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_EOCD_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    invoke-virtual {v2, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v3

    .line 264
    sget-object v5, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_MADE_BY:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v5, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v5

    .line 265
    sget-object v7, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_VERSION_EXTRACT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v7, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v7

    .line 266
    sget-object v9, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_NUMBER_OF_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v9, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->verify(Ljava/nio/ByteBuffer;)V

    .line 267
    sget-object v9, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_DISK_CD_START:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v9, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->verify(Ljava/nio/ByteBuffer;)V

    .line 268
    sget-object v9, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_RECORDS_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    invoke-virtual {v9, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v9

    .line 269
    sget-object v11, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_RECORDS_TOTAL:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    invoke-virtual {v11, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v11

    .line 270
    sget-object v13, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_CD_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    invoke-virtual {v13, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v13

    .line 271
    sget-object v15, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_CD_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    move-wide/from16 v16, v13

    invoke-virtual {v15, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v13

    .line 272
    invoke-virtual {v15}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->endOffset()I

    move-result v15

    move-wide/from16 v18, v13

    int-to-long v13, v15

    cmp-long v11, v9, v11

    if-nez v11, :cond_4

    const-wide/16 v11, 0x3e

    cmp-long v11, v7, v11

    if-ltz v11, :cond_2

    .line 283
    sget-object v11, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_HASH_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v11}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v12

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->endOffset()I

    move-result v13

    sub-int/2addr v12, v13

    int-to-long v12, v12

    cmp-long v12, v3, v12

    if-ltz v12, :cond_1

    .line 288
    sget-object v12, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_COMPRESSION_METHOD:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v12, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->verify(Ljava/nio/ByteBuffer;)V

    .line 289
    sget-object v12, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_COMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    invoke-virtual {v12, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v12

    .line 290
    sget-object v14, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_UNCOMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    invoke-virtual {v14, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v14

    move-wide/from16 v20, v3

    .line 291
    sget-object v3, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_ENCRYPTION_ID:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v3, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->verify(Ljava/nio/ByteBuffer;)V

    .line 292
    sget-object v3, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_ENCRYPTION_KEY_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v3, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->verify(Ljava/nio/ByteBuffer;)V

    .line 293
    sget-object v3, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_ENCRYPTION_FLAGS:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v3, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->verify(Ljava/nio/ByteBuffer;)V

    .line 294
    sget-object v3, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_HASH_ID:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v3, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->verify(Ljava/nio/ByteBuffer;)V

    .line 295
    invoke-virtual {v11, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->verify(Ljava/nio/ByteBuffer;)V

    .line 296
    invoke-virtual {v11}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v3

    int-to-long v3, v3

    cmp-long v11, v12, v14

    if-nez v11, :cond_0

    move-wide v13, v14

    goto :goto_0

    .line 300
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Zip states Central Directory Compression is used, which is not supported"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 284
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Zip states the size of Zip64 EOCD is too small for version 2 format."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    move-wide/from16 v20, v3

    move-wide v3, v13

    move-wide/from16 v13, v16

    .line 306
    :goto_0
    iput-wide v5, v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->madeBy:J

    .line 307
    iput-wide v7, v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->versionToExtract:J

    .line 308
    iput-wide v9, v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->totalRecords:J

    .line 309
    iput-wide v13, v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->directorySize:J

    move-wide/from16 v5, v18

    .line 310
    iput-wide v5, v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->directoryOffset:J

    .line 312
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->endOffset()I

    move-result v2

    int-to-long v5, v2

    sub-long/2addr v3, v5

    sub-long v3, v20, v3

    const-wide/32 v5, 0x7fffffff

    cmp-long v2, v3, v5

    if-gtz v2, :cond_3

    .line 317
    invoke-static {v3, v4}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v2

    new-array v2, v2, [B

    .line 318
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 319
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

    invoke-direct {v1, v2}, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;-><init>([B)V

    iput-object v1, v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->extraFields:Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

    .line 320
    new-instance v1, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    new-instance v2, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;)V

    invoke-direct {v1, v2}, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;-><init>(Lcom/google/common/base/Supplier;)V

    iput-object v1, v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->byteSupplier:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    return-void

    .line 315
    :cond_3
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Extensible data of size: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "not supported"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 276
    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Zip states records split in multiple disks, which is not supported"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private computeByteRepresentation()[B
    .locals 6

    .line 373
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->size()I

    move-result v0

    .line 374
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 377
    :try_start_0
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v2, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;)V

    .line 378
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_EOCD_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->endOffset()I

    move-result v3

    sub-int/2addr v0, v3

    int-to-long v3, v0

    invoke-virtual {v2, v1, v3, v4}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->write(Ljava/nio/ByteBuffer;J)V

    .line 379
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_MADE_BY:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->madeBy:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 380
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_VERSION_EXTRACT:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->versionToExtract:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 381
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_NUMBER_OF_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;)V

    .line 382
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_DISK_CD_START:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;)V

    .line 383
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_RECORDS_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->totalRecords:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->write(Ljava/nio/ByteBuffer;J)V

    .line 384
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_RECORDS_TOTAL:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->totalRecords:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->write(Ljava/nio/ByteBuffer;J)V

    .line 385
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_CD_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->directorySize:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->write(Ljava/nio/ByteBuffer;J)V

    .line 386
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_CD_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->directoryOffset:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->write(Ljava/nio/ByteBuffer;J)V

    .line 389
    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->versionToExtract:J

    const-wide/16 v4, 0x3e

    cmp-long v0, v2, v4

    if-ltz v0, :cond_0

    .line 391
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_COMPRESSION_METHOD:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;)V

    .line 392
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_COMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->directorySize:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->write(Ljava/nio/ByteBuffer;J)V

    .line 393
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_UNCOMPRESSED_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->directorySize:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->write(Ljava/nio/ByteBuffer;J)V

    .line 394
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_ENCRYPTION_ID:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;)V

    .line 395
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_ENCRYPTION_KEY_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;)V

    .line 396
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_CD_ENCRYPTION_FLAGS:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;)V

    .line 397
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_HASH_ID:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;)V

    .line 398
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_HASH_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;)V

    .line 401
    :cond_0
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->extraFields:Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

    invoke-virtual {p0, v1}, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->write(Ljava/nio/ByteBuffer;)V

    .line 403
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 405
    new-instance v0, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method private sizeOfFixedFields()I
    .locals 4

    .line 331
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->versionToExtract:J

    const-wide/16 v2, 0x3e

    cmp-long p0, v0, v2

    if-ltz p0, :cond_0

    .line 332
    sget-object p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_V2_HASH_LENGTH:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result p0

    goto :goto_0

    .line 333
    :cond_0
    sget-object p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->F_CD_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->endOffset()I

    move-result p0

    :goto_0
    return p0
.end method


# virtual methods
.method public getDirectoryOffset()J
    .locals 2

    .line 354
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->directoryOffset:J

    return-wide v0
.end method

.method public getDirectorySize()J
    .locals 2

    .line 350
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->directorySize:J

    return-wide v0
.end method

.method public getExtraFields()Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;
    .locals 0

    .line 358
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->extraFields:Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

    return-object p0
.end method

.method public getTotalRecords()J
    .locals 2

    .line 346
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->totalRecords:J

    return-wide v0
.end method

.method public getVersionToExtract()J
    .locals 2

    .line 361
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->versionToExtract:J

    return-wide v0
.end method

.method public size()I
    .locals 1

    .line 342
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->sizeOfFixedFields()I

    move-result v0

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->extraFields:Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->size()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .locals 0

    .line 369
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->byteSupplier:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method
