.class public Lcom/android/tools/build/apkzlib/zip/EocdGroup;
.super Ljava/lang/Object;
.source "EocdGroup.java"


# static fields
.field private static final EOCD_SIGNATURE:J = 0x6054b50L

.field private static final LAST_BYTES_TO_READ:I = 0x10015

.field private static final MAX_EOCD_COMMENT_SIZE:I = 0xffff

.field private static final MIN_EOCD_SIZE:I = 0x16

.field private static final ZIP64_EOCD_LOCATOR_SIGNATURE:I = 0x7064b50


# instance fields
.field private eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private eocd64Locator:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private eocdComment:[B
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private eocdDataSector:Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;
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

.field private final file:Lcom/android/tools/build/apkzlib/zip/ZFile;

.field private final map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

.field private useVersion2Header:Z

.field private final verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;


# direct methods
.method constructor <init>(Lcom/android/tools/build/apkzlib/zip/ZFile;Lcom/android/tools/build/apkzlib/zip/FileUseMap;)V
    .locals 2

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 134
    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 135
    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Locator:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 136
    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const/4 v0, 0x0

    .line 137
    new-array v1, v0, [B

    iput-object v1, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdComment:[B

    .line 138
    new-instance v1, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

    invoke-direct {v1}, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;-><init>()V

    iput-object v1, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdDataSector:Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

    .line 139
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    .line 140
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    .line 141
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->getVerifyLog()Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    .line 142
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->useVersion2Header:Z

    return-void
.end method


# virtual methods
.method appendToFile()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 381
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const-string v1, "eocdEntry == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 383
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v0, :cond_0

    .line 384
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;

    .line 385
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Locator:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;

    .line 387
    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 389
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v3

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->toBytes()[B

    move-result-object v0

    invoke-virtual {v2, v3, v4, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directWrite(J[B)V

    .line 390
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Locator:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v2

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->toBytes()[B

    move-result-object v1

    invoke-virtual {v0, v2, v3, v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directWrite(J[B)V

    .line 393
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/Eocd;

    .line 394
    const-string v1, "eocd == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 396
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->toBytes()[B

    move-result-object v0

    .line 397
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v1

    .line 399
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directWrite(J[B)V

    return-void
.end method

.method computeRecord(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;J)V
    .locals 24
    .param p1    # Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry<",
            "Lcom/android/tools/build/apkzlib/zip/CentralDirectory;",
            ">;J)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    if-eqz p1, :cond_0

    .line 317
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v1

    .line 318
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v3

    .line 319
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;

    invoke-virtual {v5}, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->getEntries()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v5

    int-to-long v5, v5

    move-wide v14, v5

    goto :goto_0

    :cond_0
    const-wide/16 v3, 0x0

    move-wide/from16 v1, p2

    move-wide v14, v3

    :goto_0
    const-wide v12, 0xffffffffL

    cmp-long v5, v1, v12

    const/4 v10, 0x0

    const/16 v16, 0x1

    const/16 v17, 0x0

    const-wide/32 v8, 0xffff

    if-gtz v5, :cond_2

    cmp-long v5, v3, v12

    if-gtz v5, :cond_2

    cmp-long v5, v14, v8

    if-gtz v5, :cond_2

    if-eqz p1, :cond_1

    .line 336
    invoke-virtual/range {p1 .. p1}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;

    invoke-virtual {v5}, Lcom/android/tools/build/apkzlib/zip/CentralDirectory;->containsZip64Files()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    move-wide/from16 p2, v1

    move-object v1, v10

    goto/16 :goto_3

    .line 340
    :cond_2
    :goto_1
    iget-object v5, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdDataSector:Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

    if-eqz v5, :cond_3

    move/from16 v5, v16

    goto :goto_2

    :cond_3
    move/from16 v5, v17

    :goto_2
    invoke-static {v5}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 341
    new-instance v23, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;

    iget-boolean v11, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->useVersion2Header:Z

    iget-object v6, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdDataSector:Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

    move-object/from16 v5, v23

    move-object/from16 v18, v6

    move-wide v6, v14

    move-wide v8, v1

    move-wide/from16 p2, v1

    move-object v1, v10

    move/from16 v19, v11

    move-wide v10, v3

    move/from16 v12, v19

    move-object/from16 v13, v18

    invoke-direct/range {v5 .. v13}, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;-><init>(JJJZLcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;)V

    .line 343
    iput-object v1, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdDataSector:Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

    .line 344
    invoke-virtual/range {v23 .. v23}, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->toBytes()[B

    move-result-object v2

    .line 345
    iget-object v5, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v5}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size()J

    move-result-wide v19

    .line 346
    iget-object v5, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    array-length v6, v2

    int-to-long v6, v6

    add-long v6, v19, v6

    invoke-virtual {v5, v6, v7}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->extend(J)V

    .line 347
    iget-object v5, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    array-length v2, v2

    int-to-long v6, v2

    add-long v21, v19, v6

    move-object/from16 v18, v5

    invoke-virtual/range {v18 .. v23}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->add(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v2

    iput-object v2, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 349
    new-instance v10, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;

    iget-object v2, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v5

    invoke-direct {v10, v5, v6}, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;-><init>(J)V

    .line 350
    invoke-virtual {v10}, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->toBytes()[B

    move-result-object v2

    .line 351
    iget-object v5, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v5}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size()J

    move-result-wide v6

    .line 352
    iget-object v5, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    array-length v8, v2

    int-to-long v8, v8

    add-long/2addr v8, v6

    invoke-virtual {v5, v8, v9}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->extend(J)V

    .line 353
    iget-object v5, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    array-length v2, v2

    int-to-long v8, v2

    add-long/2addr v8, v6

    invoke-virtual/range {v5 .. v10}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->add(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v2

    iput-object v2, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Locator:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 358
    :goto_3
    iget-object v2, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdComment:[B

    if-eqz v2, :cond_4

    goto :goto_4

    :cond_4
    move/from16 v16, v17

    :goto_4
    invoke-static/range {v16 .. v16}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 359
    new-instance v2, Lcom/android/tools/build/apkzlib/zip/Eocd;

    const-wide/32 v5, 0xffff

    .line 360
    invoke-static {v14, v15, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    move-wide/from16 v8, p2

    const-wide v10, 0xffffffffL

    .line 361
    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    .line 362
    invoke-static {v3, v4, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    iget-object v12, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdComment:[B

    move-object v5, v2

    invoke-direct/range {v5 .. v12}, Lcom/android/tools/build/apkzlib/zip/Eocd;-><init>(JJJ[B)V

    .line 364
    iput-object v1, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdComment:[B

    .line 365
    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zip/Eocd;->toBytes()[B

    move-result-object v1

    .line 366
    iget-object v3, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->size()J

    move-result-wide v6

    .line 367
    iget-object v3, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    array-length v4, v1

    int-to-long v4, v4

    add-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->extend(J)V

    .line 368
    iget-object v5, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    array-length v1, v1

    int-to-long v3, v1

    add-long v8, v6, v3

    move-object v10, v2

    invoke-virtual/range {v5 .. v10}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->add(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v1

    iput-object v1, v0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    return-void
.end method

.method deleteRecord()V
    .locals 5

    .line 497
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 498
    iget-object v4, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual {v4, v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->remove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    .line 500
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/Eocd;

    if-eqz v0, :cond_0

    move v4, v1

    goto :goto_0

    :cond_0
    move v4, v2

    .line 501
    :goto_0
    invoke-static {v4}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 502
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getComment()[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdComment:[B

    .line 503
    iput-object v3, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 506
    :cond_1
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Locator:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v0, :cond_3

    .line 507
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    invoke-static {v1}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 508
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->getExtraFields()Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdDataSector:Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

    .line 509
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Locator:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->remove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    .line 510
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->remove(Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;)V

    .line 511
    iput-object v3, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Locator:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 512
    iput-object v3, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    goto :goto_2

    .line 514
    :cond_3
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;-><init>()V

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdDataSector:Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

    :goto_2
    return-void
.end method

.method getDirectoryOffset()J
    .locals 5

    .line 619
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const-string v1, "eocdEntry == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 621
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/Eocd;

    .line 623
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getDirectoryOffset()J

    move-result-wide v1

    const-wide v3, 0xffffffffL

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    .line 624
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->getDirectoryOffset()J

    move-result-wide v0

    return-wide v0

    .line 626
    :cond_0
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getDirectoryOffset()J

    move-result-wide v0

    return-wide v0
.end method

.method getDirectorySize()J
    .locals 5

    .line 601
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const-string v1, "eocdEntry == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 603
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/Eocd;

    .line 605
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getDirectorySize()J

    move-result-wide v1

    const-wide v3, 0xffffffffL

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    .line 606
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->getDirectorySize()J

    move-result-wide v0

    return-wide v0

    .line 608
    :cond_0
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getDirectorySize()J

    move-result-wide v0

    return-wide v0
.end method

.method getEocdBytes()[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 410
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const-string v1, "eocdEntry == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 412
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/Eocd;

    .line 413
    const-string v0, "eocd == null"

    invoke-static {p0, v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 415
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->toBytes()[B

    move-result-object p0

    return-object p0
.end method

.method getEocdComment()[B
    .locals 3

    .line 583
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 584
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdComment:[B

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-static {v1}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 585
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdComment:[B

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0

    .line 589
    :cond_1
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/Eocd;

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    .line 590
    :goto_1
    invoke-static {v1}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 591
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getComment()[B

    move-result-object p0

    return-object p0
.end method

.method getEocdLocatorBytes()[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 429
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 431
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Locator:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 435
    :cond_0
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->toBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public getExtensibleData()Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 689
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 690
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz p0, :cond_1

    .line 691
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->getExtraFields()Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method getOffset()J
    .locals 2

    .line 571
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-nez v0, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 574
    :cond_0
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->getRecordStart()J

    move-result-wide v0

    return-wide v0
.end method

.method public getRecordSize()J
    .locals 4

    .line 670
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v0, :cond_1

    .line 671
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 672
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getEnd()J

    move-result-wide v0

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v2

    sub-long/2addr v0, v2

    return-wide v0

    .line 674
    :cond_1
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-nez p0, :cond_2

    const-wide/16 v0, -0x1

    return-wide v0

    .line 678
    :cond_2
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getSize()J

    move-result-wide v0

    return-wide v0
.end method

.method getRecordStart()J
    .locals 3

    .line 655
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    const-string v2, "eocdEntry == null"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v1}, Lcom/google/common/base/Verify;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 656
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v0, :cond_1

    .line 657
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v0

    return-wide v0

    .line 659
    :cond_1
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStart()J

    move-result-wide v0

    return-wide v0
.end method

.method getTotalDirectoryRecords()J
    .locals 5

    .line 637
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const-string v1, "eocdEntry == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 639
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/Eocd;

    .line 640
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getTotalRecords()J

    move-result-wide v1

    const-wide/32 v3, 0xffff

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    .line 641
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->getTotalRecords()J

    move-result-wide v0

    return-wide v0

    .line 644
    :cond_0
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getTotalRecords()J

    move-result-wide v0

    return-wide v0
.end method

.method getZ64EocdBytes()[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 449
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 455
    :cond_0
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;->getStore()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->toBytes()[B

    move-result-object p0

    return-object p0
.end method

.method isEmpty()Z
    .locals 0

    .line 465
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method readRecord(J)V
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    const v0, 0x10015

    int-to-long v4, v0

    cmp-long v4, v4, v2

    if-lez v4, :cond_0

    .line 160
    invoke-static/range {p1 .. p2}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v0

    :cond_0
    move v4, v0

    .line 163
    new-array v5, v4, [B

    .line 164
    iget-object v0, v1, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    int-to-long v6, v4

    sub-long v6, v2, v6

    invoke-virtual {v0, v6, v7, v5}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directFullyRead(J[B)V

    add-int/lit8 v0, v4, -0x16

    const/4 v9, -0x1

    const-wide/16 v10, -0x1

    move-wide/from16 v17, v10

    const/4 v11, 0x0

    const/16 v16, 0x0

    move v10, v0

    move v0, v9

    .line 181
    :goto_0
    const-string v14, "."

    if-ltz v10, :cond_4

    if-ne v0, v9, :cond_4

    const/4 v12, 0x4

    .line 184
    invoke-static {v5, v10, v12}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v12

    .line 185
    invoke-static {v12}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->readUnsigned4Le(Ljava/nio/ByteBuffer;)J

    move-result-wide v12

    const-wide/32 v19, 0x6054b50

    cmp-long v12, v12, v19

    if-nez v12, :cond_3

    sub-int v0, v4, v10

    .line 193
    invoke-static {v5, v10, v0}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 196
    :try_start_0
    new-instance v12, Lcom/android/tools/build/apkzlib/zip/Eocd;

    invoke-direct {v12, v0}, Lcom/android/tools/build/apkzlib/zip/Eocd;-><init>(Ljava/nio/ByteBuffer;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    int-to-long v8, v10

    add-long/2addr v8, v6

    .line 204
    :try_start_1
    invoke-virtual {v12}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getEocdSize()J

    move-result-wide v16

    add-long v16, v8, v16

    cmp-long v0, v16, v2

    if-eqz v0, :cond_1

    .line 205
    iget-object v0, v1, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    move-object/from16 v19, v14

    .line 209
    invoke-virtual {v12}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getEocdSize()J

    move-result-wide v13

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    move-object/from16 v21, v5

    :try_start_2
    const-string v5, "EOCD starts at "

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v15, " and has "

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v13, " bytes, but file ends at "

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v14, v19

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 205
    invoke-interface {v0, v5}, Lcom/android/tools/build/apkzlib/zip/VerifyLog;->log(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_2

    :cond_1
    move-object/from16 v21, v5

    :goto_1
    move-wide/from16 v17, v8

    move v0, v10

    move-object/from16 v16, v12

    goto :goto_4

    :catch_1
    move-exception v0

    move-object/from16 v21, v5

    :goto_2
    move-wide/from16 v17, v8

    goto :goto_3

    :catch_2
    move-exception v0

    move-object/from16 v21, v5

    :goto_3
    if-eqz v11, :cond_2

    .line 216
    invoke-virtual {v0, v11}, Ljava/io/IOException;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    move-object v11, v0

    const/4 v0, -0x1

    const/16 v16, 0x0

    goto :goto_4

    :cond_3
    move-object/from16 v21, v5

    :goto_4
    add-int/lit8 v10, v10, -0x1

    move-object/from16 v5, v21

    const/4 v9, -0x1

    goto/16 :goto_0

    :cond_4
    move v2, v9

    if-eq v0, v2, :cond_a

    const-wide/16 v2, 0x0

    cmp-long v0, v17, v2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ltz v0, :cond_5

    move v0, v4

    goto :goto_5

    :cond_5
    move v0, v5

    .line 232
    :goto_5
    invoke-static {v0}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 233
    iget-object v11, v1, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    invoke-virtual/range {v16 .. v16}, Lcom/android/tools/build/apkzlib/zip/Eocd;->getEocdSize()J

    move-result-wide v6

    add-long v6, v17, v6

    move-wide/from16 v12, v17

    move-object v0, v14

    move-wide v14, v6

    invoke-virtual/range {v11 .. v16}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->add(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v6

    iput-object v6, v1, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    .line 239
    sget v6, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->LOCATOR_SIZE:I

    int-to-long v6, v6

    sub-long v6, v17, v6

    cmp-long v2, v6, v2

    if-ltz v2, :cond_9

    .line 241
    sget v2, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->LOCATOR_SIZE:I

    new-array v2, v2, [B

    .line 242
    iget-object v3, v1, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v3, v6, v7, v2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directFullyRead(J[B)V

    .line 243
    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {v3}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->readUnsigned4Le(Ljava/nio/ByteBuffer;)J

    move-result-wide v8

    const-wide/32 v10, 0x7064b50

    cmp-long v3, v8, v10

    if-nez v3, :cond_9

    .line 248
    new-instance v3, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-direct {v3, v2}, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;-><init>(Ljava/nio/ByteBuffer;)V

    .line 249
    iget-object v8, v1, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    .line 250
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->getSize()J

    move-result-wide v9

    add-long v11, v6, v9

    move-wide v9, v6

    move-object v13, v3

    .line 249
    invoke-virtual/range {v8 .. v13}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->add(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v2

    iput-object v2, v1, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Locator:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const/16 v2, 0x8

    .line 253
    new-array v2, v2, [B

    .line 254
    iget-object v8, v1, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    .line 255
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->getZ64EocdOffset()J

    move-result-wide v9

    sget v11, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->SIZE_OFFSET:I

    int-to-long v11, v11

    add-long/2addr v9, v11

    .line 254
    invoke-virtual {v8, v9, v10, v2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directFullyRead(J[B)V

    .line 257
    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {v2}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->readUnsigned8Le(Ljava/nio/ByteBuffer;)J

    move-result-wide v8

    sget v2, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->TRUE_SIZE_DIFFERENCE:I

    int-to-long v10, v2

    add-long/2addr v8, v10

    .line 262
    invoke-static {v8, v9}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v2

    new-array v2, v2, [B

    .line 263
    iget-object v10, v1, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->getZ64EocdOffset()J

    move-result-wide v11

    invoke-virtual {v10, v11, v12, v2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->directFullyRead(J[B)V

    .line 264
    new-instance v10, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-direct {v10, v2}, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;-><init>(Ljava/nio/ByteBuffer;)V

    .line 266
    invoke-virtual {v10}, Lcom/android/tools/build/apkzlib/zip/Zip64Eocd;->getVersionToExtract()J

    move-result-wide v11

    const-wide/16 v13, 0x3e

    cmp-long v2, v11, v13

    if-ltz v2, :cond_6

    goto :goto_6

    :cond_6
    move v4, v5

    :goto_6
    iput-boolean v4, v1, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->useVersion2Header:Z

    .line 269
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->getZ64EocdOffset()J

    move-result-wide v4

    add-long/2addr v4, v8

    cmp-long v2, v4, v6

    if-eqz v2, :cond_8

    .line 273
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->getZ64EocdOffset()J

    move-result-wide v8

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Zip64 EOCD record is stored in ["

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " - "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "] and EOCD starts at "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-gtz v2, :cond_7

    .line 288
    iget-object v2, v1, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    invoke-interface {v2, v0}, Lcom/android/tools/build/apkzlib/zip/VerifyLog;->log(Ljava/lang/String;)V

    goto :goto_7

    .line 286
    :cond_7
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 292
    :cond_8
    :goto_7
    iget-object v13, v1, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->map:Lcom/android/tools/build/apkzlib/zip/FileUseMap;

    .line 293
    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/Zip64EocdLocator;->getZ64EocdOffset()J

    move-result-wide v14

    move-wide/from16 v16, v4

    move-object/from16 v18, v10

    .line 292
    invoke-virtual/range {v13 .. v18}, Lcom/android/tools/build/apkzlib/zip/FileUseMap;->add(JJLjava/lang/Object;)Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    move-result-object v0

    iput-object v0, v1, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocd64Entry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    :cond_9
    return-void

    .line 227
    :cond_a
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "EOCD signature not found in the last "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " bytes of the file."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method setEocdComment([B)V
    .locals 6

    .line 527
    array-length v0, p1

    const v1, 0xffff

    if-gt v0, v1, :cond_2

    const/4 v0, 0x0

    move v1, v0

    .line 538
    :goto_0
    array-length v2, p1

    add-int/lit8 v2, v2, -0x16

    if-ge v1, v2, :cond_1

    const/4 v2, 0x4

    .line 540
    invoke-static {p1, v1, v2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 542
    :try_start_0
    invoke-static {v2}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->readUnsigned4Le(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    const-wide/32 v4, 0x6054b50

    cmp-long v2, v2, v4

    if-eqz v2, :cond_0

    goto :goto_1

    .line 544
    :cond_0
    array-length v2, p1

    sub-int/2addr v2, v1

    invoke-static {p1, v1, v2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 546
    :try_start_1
    new-instance v3, Lcom/android/tools/build/apkzlib/zip/Eocd;

    invoke-direct {v3, v2}, Lcom/android/tools/build/apkzlib/zip/Eocd;-><init>(Ljava/nio/ByteBuffer;)V

    .line 549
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
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_1
    move-exception p0

    .line 556
    new-instance p1, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;

    invoke-direct {p1, p0}, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;-><init>(Ljava/io/IOException;)V

    throw p1

    .line 560
    :cond_1
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->deleteRecord()V

    .line 561
    array-length v1, p1

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdComment:[B

    .line 562
    array-length p0, p1

    invoke-static {p1, v0, v1, v0, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    .line 528
    :cond_2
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

.method setUseVersion2Header(Z)V
    .locals 4

    .line 477
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->verifyLog:Lcom/android/tools/build/apkzlib/zip/VerifyLog;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->eocdEntry:Lcom/android/tools/build/apkzlib/zip/FileUseMapEntry;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    const-string v3, "eocdEntry != null"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-interface {v0, v1, v3, v2}, Lcom/android/tools/build/apkzlib/zip/VerifyLog;->verify(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 479
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->useVersion2Header:Z

    return-void
.end method

.method usingVersion2Header()Z
    .locals 0

    .line 490
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zip/EocdGroup;->useVersion2Header:Z

    return p0
.end method
