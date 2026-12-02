.class public Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;
.super Ljava/lang/Object;
.source "ExtraField.java"

# interfaces
.implements Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/build/apkzlib/zip/ExtraField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LinkingEntrySegment"
.end annotation


# instance fields
.field private dataOffset:I

.field private final linkingEntry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

.field private zipOffset:J


# direct methods
.method public constructor <init>(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 395
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 392
    iput v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->dataOffset:I

    const-wide/16 v0, -0x1

    .line 393
    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->zipOffset:J

    .line 396
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->isLinkingEntry()Z

    move-result v0

    const-string v1, "linkingEntry is not a linking entry"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 397
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->linkingEntry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    return-void
.end method


# virtual methods
.method public getHeaderId()I
    .locals 0

    const/16 p0, 0x2333

    return p0
.end method

.method public setOffset(IJ)V
    .locals 0

    .line 411
    iput p1, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->dataOffset:I

    .line 412
    iput-wide p2, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->zipOffset:J

    return-void
.end method

.method public size()I
    .locals 1

    .line 407
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->linkingEntry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->isDummyEntry()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->linkingEntry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getLocalHeaderSize()I

    move-result p0

    add-int/lit8 p0, p0, 0x4

    :goto_0
    return p0
.end method

.method public write(Ljava/nio/ByteBuffer;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 417
    iget v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->dataOffset:I

    if-ltz v0, :cond_1

    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->zipOffset:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    .line 420
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->linkingEntry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->isDummyEntry()Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x2333

    .line 421
    invoke-static {p1, v0}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->writeUnsigned2Le(Ljava/nio/ByteBuffer;I)V

    .line 422
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->linkingEntry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getLocalHeaderSize()I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->writeUnsigned2Le(Ljava/nio/ByteBuffer;I)V

    .line 423
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 424
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->linkingEntry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    iget v2, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->dataOffset:I

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getLocalHeaderSize()I

    move-result v3

    sub-int/2addr v2, v3

    sub-int/2addr v2, v0

    invoke-virtual {v1, p1, v2}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->writeData(Ljava/nio/ByteBuffer;I)V

    .line 425
    iget-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->linkingEntry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    int-to-long v0, v0

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->zipOffset:J

    add-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->replaceSourceFromZip(J)V

    goto :goto_0

    .line 427
    :cond_0
    iget-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->linkingEntry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->zipOffset:J

    iget p0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;->dataOffset:I

    int-to-long v2, p0

    add-long/2addr v0, v2

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getNestedOffset()J

    move-result-wide v2

    add-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->replaceSourceFromZip(J)V

    :goto_0
    return-void

    .line 418
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "linking entry has wrong offset"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
