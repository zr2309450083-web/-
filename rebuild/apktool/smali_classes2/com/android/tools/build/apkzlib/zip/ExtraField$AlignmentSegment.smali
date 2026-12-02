.class public Lcom/android/tools/build/apkzlib/zip/ExtraField$AlignmentSegment;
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
    name = "AlignmentSegment"
.end annotation


# static fields
.field public static final MINIMUM_SIZE:I = 0x6


# instance fields
.field private alignment:I

.field private padding:I


# direct methods
.method public constructor <init>(II)V
    .locals 4

    .line 339
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-lez p1, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 340
    :goto_0
    const-string v3, "alignment <= 0"

    invoke-static {v2, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    const/4 v2, 0x6

    if-lt p2, v2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    .line 341
    :goto_1
    const-string v1, "totalSize < MINIMUM_SIZE"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 347
    iput p1, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$AlignmentSegment;->alignment:I

    sub-int/2addr p2, v2

    .line 348
    iput p2, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$AlignmentSegment;->padding:I

    return-void
.end method

.method public constructor <init>(I[B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 358
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0xd935

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 359
    :goto_0
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 361
    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 362
    invoke-static {p1}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->readUnsigned2Le(Ljava/nio/ByteBuffer;)I

    move-result p1

    iput p1, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$AlignmentSegment;->alignment:I

    if-lez p1, :cond_1

    .line 367
    array-length p1, p2

    add-int/lit8 p1, p1, -0x2

    iput p1, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$AlignmentSegment;->padding:I

    return-void

    .line 364
    :cond_1
    new-instance p1, Ljava/io/IOException;

    iget p0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$AlignmentSegment;->alignment:I

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Invalid alignment in alignment field: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getHeaderId()I
    .locals 0

    const p0, 0xd935

    return p0
.end method

.method public size()I
    .locals 0

    .line 380
    iget p0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$AlignmentSegment;->padding:I

    add-int/lit8 p0, p0, 0x6

    return p0
.end method

.method public write(Ljava/nio/ByteBuffer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0xd935

    .line 372
    invoke-static {p1, v0}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->writeUnsigned2Le(Ljava/nio/ByteBuffer;I)V

    .line 373
    iget v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$AlignmentSegment;->padding:I

    add-int/lit8 v0, v0, 0x2

    invoke-static {p1, v0}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->writeUnsigned2Le(Ljava/nio/ByteBuffer;I)V

    .line 374
    iget v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$AlignmentSegment;->alignment:I

    invoke-static {p1, v0}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->writeUnsigned2Le(Ljava/nio/ByteBuffer;I)V

    .line 375
    iget p0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$AlignmentSegment;->padding:I

    new-array p0, p0, [B

    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    return-void
.end method
