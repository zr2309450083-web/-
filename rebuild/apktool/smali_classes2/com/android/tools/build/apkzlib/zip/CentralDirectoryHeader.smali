.class public Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;
.super Ljava/lang/Object;
.source "CentralDirectoryHeader.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field private static final DEFAULT_VERSION_MADE_BY:I = 0x18

.field private static final EMPTY_COMMENT:[B


# instance fields
.field private comment:[B

.field private final compressInfo:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;",
            ">;"
        }
    .end annotation
.end field

.field private crc32:J

.field private encodedFileName:[B

.field private externalAttributes:J

.field private extraField:Lcom/android/tools/build/apkzlib/zip/ExtraField;

.field private final file:Lcom/android/tools/build/apkzlib/zip/ZFile;

.field private gpBit:Lcom/android/tools/build/apkzlib/zip/GPFlags;

.field private internalAttributes:J

.field private lastModDate:J

.field private lastModTime:J

.field private madeBy:J

.field private final name:Ljava/lang/String;

.field private offset:J

.field private uncompressedSize:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 43
    new-array v0, v0, [B

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->EMPTY_COMMENT:[B

    return-void
.end method

.method constructor <init>(Ljava/lang/String;[BJLjava/util/concurrent/Future;Lcom/android/tools/build/apkzlib/zip/GPFlags;Lcom/android/tools/build/apkzlib/zip/ZFile;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[BJ",
            "Ljava/util/concurrent/Future<",
            "Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;",
            ">;",
            "Lcom/android/tools/build/apkzlib/zip/GPFlags;",
            "Lcom/android/tools/build/apkzlib/zip/ZFile;",
            ")V"
        }
    .end annotation

    .line 120
    invoke-static {}, Lcom/android/tools/build/apkzlib/zip/utils/MsDosDateTimeUtils;->packCurrentTime()I

    move-result v0

    int-to-long v9, v0

    .line 121
    invoke-static {}, Lcom/android/tools/build/apkzlib/zip/utils/MsDosDateTimeUtils;->packCurrentDate()I

    move-result v0

    int-to-long v11, v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-wide/from16 v4, p3

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    .line 113
    invoke-direct/range {v1 .. v12}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;-><init>(Ljava/lang/String;[BJLjava/util/concurrent/Future;Lcom/android/tools/build/apkzlib/zip/GPFlags;Lcom/android/tools/build/apkzlib/zip/ZFile;JJ)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;[BJLjava/util/concurrent/Future;Lcom/android/tools/build/apkzlib/zip/GPFlags;Lcom/android/tools/build/apkzlib/zip/ZFile;JJ)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[BJ",
            "Ljava/util/concurrent/Future<",
            "Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;",
            ">;",
            "Lcom/android/tools/build/apkzlib/zip/GPFlags;",
            "Lcom/android/tools/build/apkzlib/zip/ZFile;",
            "JJ)V"
        }
    .end annotation

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 133
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->name:Ljava/lang/String;

    .line 134
    iput-wide p3, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->uncompressedSize:J

    const-wide/16 p3, 0x0

    .line 135
    iput-wide p3, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->crc32:J

    const-wide/16 v0, 0x18

    .line 140
    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->madeBy:J

    .line 142
    iput-object p6, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->gpBit:Lcom/android/tools/build/apkzlib/zip/GPFlags;

    .line 143
    iput-wide p8, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->lastModTime:J

    .line 144
    iput-wide p10, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->lastModDate:J

    .line 145
    sget-object p1, Lcom/android/tools/build/apkzlib/zip/ExtraField;->EMPTY:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->extraField:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    .line 146
    sget-object p1, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->EMPTY_COMMENT:[B

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->comment:[B

    .line 147
    iput-wide p3, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->internalAttributes:J

    .line 148
    iput-wide p3, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->externalAttributes:J

    const-wide/16 p3, -0x1

    .line 149
    iput-wide p3, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->offset:J

    .line 150
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->encodedFileName:[B

    .line 151
    iput-object p5, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->compressInfo:Ljava/util/concurrent/Future;

    .line 152
    iput-object p7, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    return-void
.end method


# virtual methods
.method protected clone()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 399
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    .line 400
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->extraField:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    iput-object v1, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->extraField:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    .line 401
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->comment:[B

    array-length v2, v1

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    iput-object v1, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->comment:[B

    .line 402
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->encodedFileName:[B

    array-length v1, p0

    invoke-static {p0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    iput-object p0, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->encodedFileName:[B

    return-object v0
.end method

.method protected bridge synthetic clone()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 35
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->clone()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object p0

    return-object p0
.end method

.method public getComment()[B
    .locals 0

    .line 312
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->comment:[B

    return-object p0
.end method

.method public getCompressionInfo()Ljava/util/concurrent/Future;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/Future<",
            "Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;",
            ">;"
        }
    .end annotation

    .line 412
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->compressInfo:Ljava/util/concurrent/Future;

    return-object p0
.end method

.method public getCompressionInfoWithWait()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 424
    :try_start_0
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCompressionInfo()Ljava/util/concurrent/Future;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;

    .line 425
    const-string v0, "info == null"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/google/common/base/Verify;->verifyNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 430
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Execution of compression failed."

    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p0

    .line 428
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Interrupted while waiting for compression information."

    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public getCrc32()J
    .locals 2

    .line 198
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->crc32:J

    return-wide v0
.end method

.method public getEncodedFileName()[B
    .locals 0

    .line 385
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->encodedFileName:[B

    return-object p0
.end method

.method public getExternalAttributes()J
    .locals 2

    .line 348
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->externalAttributes:J

    return-wide v0
.end method

.method public getExtraField()Lcom/android/tools/build/apkzlib/zip/ExtraField;
    .locals 0

    .line 283
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->extraField:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    return-object p0
.end method

.method public getGpBit()Lcom/android/tools/build/apkzlib/zip/GPFlags;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->gpBit:Lcom/android/tools/build/apkzlib/zip/GPFlags;

    return-object p0
.end method

.method public getInternalAttributes()J
    .locals 2

    .line 330
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->internalAttributes:J

    return-wide v0
.end method

.method public getLastModDate()J
    .locals 2

    .line 264
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->lastModDate:J

    return-wide v0
.end method

.method public getLastModTime()J
    .locals 2

    .line 244
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->lastModTime:J

    return-wide v0
.end method

.method public getMadeBy()J
    .locals 2

    .line 216
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->madeBy:J

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 180
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getOffset()J
    .locals 2

    .line 367
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->offset:J

    return-wide v0
.end method

.method public getUncompressedSize()J
    .locals 2

    .line 189
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->uncompressedSize:J

    return-wide v0
.end method

.method public link(Ljava/lang/String;[BLcom/android/tools/build/apkzlib/zip/GPFlags;Lcom/android/tools/build/apkzlib/zip/ZFile;)Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;
    .locals 14

    move-object v0, p0

    .line 156
    new-instance v13, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    iget-wide v4, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->uncompressedSize:J

    iget-object v6, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->compressInfo:Ljava/util/concurrent/Future;

    iget-wide v9, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->lastModTime:J

    iget-wide v11, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->lastModDate:J

    move-object v1, v13

    move-object v2, p1

    move-object/from16 v3, p2

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    invoke-direct/range {v1 .. v12}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;-><init>(Ljava/lang/String;[BJLjava/util/concurrent/Future;Lcom/android/tools/build/apkzlib/zip/GPFlags;Lcom/android/tools/build/apkzlib/zip/ZFile;JJ)V

    .line 164
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->extraField:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    iput-object v1, v13, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->extraField:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    const-wide/16 v1, -0x1

    .line 165
    iput-wide v1, v13, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->offset:J

    .line 166
    iget-wide v1, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->internalAttributes:J

    iput-wide v1, v13, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->internalAttributes:J

    .line 167
    iget-wide v1, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->externalAttributes:J

    iput-wide v1, v13, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->externalAttributes:J

    .line 168
    iget-object v1, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->comment:[B

    iput-object v1, v13, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->comment:[B

    .line 169
    iget-wide v1, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->madeBy:J

    iput-wide v1, v13, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->madeBy:J

    .line 170
    iget-wide v0, v0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->crc32:J

    iput-wide v0, v13, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->crc32:J

    return-object v13
.end method

.method resetDeferredCrc()V
    .locals 1

    .line 394
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->gpBit:Lcom/android/tools/build/apkzlib/zip/GPFlags;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/GPFlags;->isUtf8FileName()Z

    move-result v0

    invoke-static {v0}, Lcom/android/tools/build/apkzlib/zip/GPFlags;->make(Z)Lcom/android/tools/build/apkzlib/zip/GPFlags;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->gpBit:Lcom/android/tools/build/apkzlib/zip/GPFlags;

    return-void
.end method

.method setComment([B)V
    .locals 0

    .line 321
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->comment:[B

    return-void
.end method

.method setCrc32(J)V
    .locals 0

    .line 207
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->crc32:J

    return-void
.end method

.method setExternalAttributes(J)V
    .locals 0

    .line 357
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->externalAttributes:J

    return-void
.end method

.method public setExtraField(Lcom/android/tools/build/apkzlib/zip/ExtraField;)V
    .locals 0

    .line 292
    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->setExtraFieldNoNotify(Lcom/android/tools/build/apkzlib/zip/ExtraField;)V

    .line 293
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->file:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->centralDirectoryChanged()V

    return-void
.end method

.method setExtraFieldNoNotify(Lcom/android/tools/build/apkzlib/zip/ExtraField;)V
    .locals 0

    .line 303
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->extraField:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    return-void
.end method

.method setInternalAttributes(J)V
    .locals 0

    .line 339
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->internalAttributes:J

    return-void
.end method

.method setLastModDate(J)V
    .locals 0

    .line 274
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->lastModDate:J

    return-void
.end method

.method setLastModTime(J)V
    .locals 0

    .line 254
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->lastModTime:J

    return-void
.end method

.method setMadeBy(J)V
    .locals 0

    .line 225
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->madeBy:J

    return-void
.end method

.method setOffset(J)V
    .locals 0

    .line 376
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->offset:J

    return-void
.end method
