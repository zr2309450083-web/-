.class Lcom/android/tools/build/apkzlib/zip/Eocd;
.super Ljava/lang/Object;
.source "Eocd.java"


# static fields
.field static final F_CD_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field static final F_CD_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field private static final F_COMMENT_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_DISK_CD_START:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_NUMBER_OF_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_RECORDS_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_RECORDS_TOTAL:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

.field private static final F_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field static final MAX_CD_OFFSET:J = 0xffffffffL

.field static final MAX_CD_SIZE:J = 0xffffffffL

.field static final MAX_TOTAL_RECORDS:J = 0xffffL


# instance fields
.field private final byteSupplier:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/build/apkzlib/utils/CachedSupplier<",
            "[B>;"
        }
    .end annotation
.end field

.field private final comment:[B

.field private final directoryOffset:J

.field private final directorySize:J

.field private final totalRecords:J


# direct methods
.method public static synthetic $r8$lambda$qbY2q3srasxf8bahLv0LVg9OB3E(Lcom/android/tools/build/apkzlib/zip/Eocd;)[B
    .locals 0

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->computeByteRepresentation()[B

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 8

    .line 42
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    const-wide/32 v1, 0x6054b50

    const-string v3, "EOCD signature"

    const/4 v4, 0x0

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(IJLjava/lang/String;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 48
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 49
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v0

    const-string v2, "Number of this disk"

    const-wide/16 v5, 0x0

    invoke-direct {v1, v0, v5, v6, v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(IJLjava/lang/String;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_NUMBER_OF_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 55
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 56
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v1

    const-string v2, "Disk where CD starts"

    invoke-direct {v0, v1, v5, v6, v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(IJLjava/lang/String;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_DISK_CD_START:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 62
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 64
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    const/4 v2, 0x1

    new-array v3, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v3, v4

    const-string v5, "Record on disk count"

    invoke-direct {v1, v0, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_RECORDS_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 71
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 73
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v1

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v3, v4

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantMaxValue;

    const-wide/32 v6, 0x7fffffff

    invoke-direct {v5, v6, v7}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantMaxValue;-><init>(J)V

    aput-object v5, v3, v2

    const-string v5, "Total records"

    invoke-direct {v0, v1, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_RECORDS_TOTAL:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 84
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 86
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    new-array v3, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v3, v4

    const-string v5, "Directory size"

    invoke-direct {v1, v0, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_CD_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 95
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 97
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v1

    new-array v3, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v5, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v5}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v5, v3, v4

    const-string v5, "Directory offset"

    invoke-direct {v0, v1, v5, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_CD_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 103
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    .line 105
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v0

    new-array v2, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v3, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v3}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v3, v2, v4

    const-string v3, "File comment size"

    invoke-direct {v1, v0, v3, v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_COMMENT_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    return-void
.end method

.method constructor <init>(JJJ[B)V
    .locals 6

    .line 181
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ltz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    .line 182
    :goto_0
    const-string v5, "totalRecords < 0"

    invoke-static {v2, v5}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    cmp-long v2, p3, v0

    if-ltz v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v4

    .line 183
    :goto_1
    const-string v5, "directoryOffset < 0"

    invoke-static {v2, v5}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    cmp-long v0, p5, v0

    if-ltz v0, :cond_2

    goto :goto_2

    :cond_2
    move v3, v4

    .line 184
    :goto_2
    const-string v0, "directorySize < 0"

    invoke-static {v3, v0}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 186
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->totalRecords:J

    .line 187
    iput-wide p3, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->directoryOffset:J

    .line 188
    iput-wide p5, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->directorySize:J

    .line 189
    iput-object p7, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->comment:[B

    .line 190
    new-instance p1, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    new-instance p2, Lcom/android/tools/build/apkzlib/zip/Eocd$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/tools/build/apkzlib/zip/Eocd$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/zip/Eocd;)V

    invoke-direct {p1, p2}, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;-><init>(Lcom/google/common/base/Supplier;)V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->byteSupplier:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    return-void
.end method

.method constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v0, p1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->verify(Ljava/nio/ByteBuffer;)V

    .line 136
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_NUMBER_OF_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v0, p1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->verify(Ljava/nio/ByteBuffer;)V

    .line 137
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_DISK_CD_START:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v0, p1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->verify(Ljava/nio/ByteBuffer;)V

    .line 138
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_RECORDS_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v0, p1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    .line 139
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_RECORDS_TOTAL:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v2, p1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    .line 140
    sget-object v4, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_CD_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v4, p1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    .line 141
    sget-object v6, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_CD_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v6, p1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v6

    .line 142
    sget-object v8, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_COMMENT_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v8, p1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v8

    cmp-long v2, v0, v2

    if-nez v2, :cond_2

    const-wide/32 v2, 0x7fffffff

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 152
    :goto_0
    invoke-static {v2}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 154
    invoke-static {v0, v1}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->totalRecords:J

    .line 155
    iput-wide v4, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->directorySize:J

    .line 156
    iput-wide v6, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->directoryOffset:J

    .line 158
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-lt v0, v8, :cond_1

    .line 166
    new-array v0, v8, [B

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->comment:[B

    .line 167
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 168
    new-instance p1, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    new-instance v0, Lcom/android/tools/build/apkzlib/zip/Eocd$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/zip/Eocd$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/zip/Eocd;)V

    invoke-direct {p1, v0}, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;-><init>(Lcom/google/common/base/Supplier;)V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->byteSupplier:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    return-void

    .line 159
    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Corrupt EOCD record: not enough data for comment (comment size is "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 148
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Zip states records split in multiple disks, which is not supported."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private computeByteRepresentation()[B
    .locals 5

    .line 259
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_COMMENT_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v1

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->comment:[B

    array-length v2, v2

    add-int/2addr v1, v2

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 262
    :try_start_0
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v2, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;)V

    .line 263
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_NUMBER_OF_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v2, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;)V

    .line 264
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_DISK_CD_START:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v2, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;)V

    .line 265
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_RECORDS_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    iget-wide v3, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->totalRecords:J

    invoke-virtual {v2, v1, v3, v4}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 266
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_RECORDS_TOTAL:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    iget-wide v3, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->totalRecords:J

    invoke-virtual {v2, v1, v3, v4}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 267
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_CD_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    iget-wide v3, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->directorySize:J

    invoke-virtual {v2, v1, v3, v4}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;J)V

    .line 268
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_CD_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    iget-wide v3, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->directoryOffset:J

    invoke-virtual {v2, v1, v3, v4}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;J)V

    .line 269
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->comment:[B

    array-length v2, v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->write(Ljava/nio/ByteBuffer;J)V

    .line 270
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->comment:[B

    invoke-virtual {v1, p0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 272
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 274
    new-instance v0, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;-><init>(Ljava/io/IOException;)V

    throw v0
.end method


# virtual methods
.method getComment()[B
    .locals 3

    .line 247
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->comment:[B

    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 248
    array-length v2, p0

    invoke-static {p0, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method getDirectoryOffset()J
    .locals 2

    .line 209
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->directoryOffset:J

    return-wide v0
.end method

.method getDirectorySize()J
    .locals 2

    .line 218
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->directorySize:J

    return-wide v0
.end method

.method getEocdSize()J
    .locals 4

    .line 227
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Eocd;->F_COMMENT_SIZE:Lcom/android/tools/build/apkzlib/zip/ZipField$F2;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F2;->endOffset()I

    move-result v0

    int-to-long v0, v0

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->comment:[B

    array-length p0, p0

    int-to-long v2, p0

    add-long/2addr v0, v2

    return-wide v0
.end method

.method getTotalRecords()J
    .locals 2

    .line 199
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->totalRecords:J

    return-wide v0
.end method

.method toBytes()[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 237
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/Eocd;->byteSupplier:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method
