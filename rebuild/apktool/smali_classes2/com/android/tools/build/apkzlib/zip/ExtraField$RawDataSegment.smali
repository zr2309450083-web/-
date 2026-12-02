.class public Lcom/android/tools/build/apkzlib/zip/ExtraField$RawDataSegment;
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
    name = "RawDataSegment"
.end annotation


# instance fields
.field private final data:[B

.field private final headerId:I


# direct methods
.method constructor <init>(I[B)V
    .locals 0

    .line 292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 293
    iput p1, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$RawDataSegment;->headerId:I

    .line 294
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$RawDataSegment;->data:[B

    return-void
.end method


# virtual methods
.method public getHeaderId()I
    .locals 0

    .line 299
    iget p0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$RawDataSegment;->headerId:I

    return p0
.end method

.method public size()I
    .locals 0

    .line 311
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$RawDataSegment;->data:[B

    array-length p0, p0

    add-int/lit8 p0, p0, 0x4

    return p0
.end method

.method public write(Ljava/nio/ByteBuffer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 304
    iget v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$RawDataSegment;->headerId:I

    invoke-static {p1, v0}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->writeUnsigned2Le(Ljava/nio/ByteBuffer;I)V

    .line 305
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$RawDataSegment;->data:[B

    array-length v0, v0

    invoke-static {p1, v0}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->writeUnsigned2Le(Ljava/nio/ByteBuffer;I)V

    .line 306
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$RawDataSegment;->data:[B

    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    return-void
.end method
