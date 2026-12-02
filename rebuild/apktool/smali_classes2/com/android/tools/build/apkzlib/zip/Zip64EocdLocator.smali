.class Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;
.super Ljava/lang/Object;
.source "Zip64EocdLocator.java"


# static fields
.field private static final F_NUMBER_OF_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field private static final F_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field private static final F_TOTAL_NUMBER_OF_DISKS:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

.field private static final F_Z64_EOCD_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

.field public static final LOCATOR_SIZE:I


# instance fields
.field private final byteSupplier:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/build/apkzlib/utils/CachedSupplier<",
            "[B>;"
        }
    .end annotation
.end field

.field private final z64EocdOffset:J


# direct methods
.method public static synthetic $r8$lambda$F45WDHUPO_wy7FNcfJvmI21mrzE(Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;)[B
    .locals 0

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->computeByteRepresentation()[B

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 7

    .line 33
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    const-wide/32 v1, 0x7064b50

    const-string v3, "Zip64 EOCD Locator signature"

    const/4 v4, 0x0

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(IJLjava/lang/String;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->F_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 40
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 41
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v0

    const-string v2, "Number of disk with Zip64 EOCD"

    const-wide/16 v5, 0x0

    invoke-direct {v1, v0, v5, v6, v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(IJLjava/lang/String;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->F_NUMBER_OF_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 47
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    .line 49
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v1

    const/4 v2, 0x1

    new-array v2, v2, [Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    new-instance v3, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;

    invoke-direct {v3}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;-><init>()V

    aput-object v3, v2, v4

    const-string v3, "Offset of Zip64 EOCD"

    invoke-direct {v0, v1, v3, v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;-><init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->F_Z64_EOCD_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    .line 57
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 59
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->endOffset()I

    move-result v0

    const-string v2, "Total number of disks"

    invoke-direct {v1, v0, v5, v6, v2}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;-><init>(IJLjava/lang/String;)V

    sput-object v1, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->F_TOTAL_NUMBER_OF_DISKS:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    .line 62
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v0

    sput v0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->LOCATOR_SIZE:I

    return-void
.end method

.method constructor <init>(J)V
    .locals 2

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 100
    :goto_0
    const-string v1, "z64EocdOffset < 0"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 102
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->z64EocdOffset:J

    .line 103
    new-instance p1, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    new-instance p2, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;)V

    invoke-direct {p1, p2}, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;-><init>(Lcom/google/common/base/Supplier;)V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->byteSupplier:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    return-void
.end method

.method constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->F_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v0, p1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->verify(Ljava/nio/ByteBuffer;)V

    .line 84
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->F_NUMBER_OF_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v0, p1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->verify(Ljava/nio/ByteBuffer;)V

    .line 85
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->F_Z64_EOCD_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    invoke-virtual {v0, p1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    .line 86
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->F_TOTAL_NUMBER_OF_DISKS:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v2, p1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->verify(Ljava/nio/ByteBuffer;)V

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 88
    :goto_0
    invoke-static {p1}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 89
    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->z64EocdOffset:J

    .line 90
    new-instance p1, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    new-instance v0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;)V

    invoke-direct {p1, v0}, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;-><init>(Lcom/google/common/base/Supplier;)V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->byteSupplier:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    return-void
.end method

.method private computeByteRepresentation()[B
    .locals 5

    .line 142
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->F_TOTAL_NUMBER_OF_DISKS:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result v1

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 145
    :try_start_0
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->F_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v2, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;)V

    .line 146
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->F_NUMBER_OF_DISK:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {v2, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;)V

    .line 147
    sget-object v2, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->F_Z64_EOCD_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZipField$F8;

    iget-wide v3, p0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->z64EocdOffset:J

    invoke-virtual {v2, v1, v3, v4}, Lcom/android/tools/build/apkzlib/zip/ZipField$F8;->write(Ljava/nio/ByteBuffer;J)V

    .line 148
    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->write(Ljava/nio/ByteBuffer;)V

    .line 150
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 152
    new-instance v0, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;-><init>(Ljava/io/IOException;)V

    throw v0
.end method


# virtual methods
.method getSize()J
    .locals 2

    .line 121
    sget-object p0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->F_TOTAL_NUMBER_OF_DISKS:Lcom/android/tools/build/apkzlib/zip/ZipField$F4;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ZipField$F4;->endOffset()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method getZ64EocdOffset()J
    .locals 2

    .line 112
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->z64EocdOffset:J

    return-wide v0
.end method

.method toBytes()[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->byteSupplier:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method
