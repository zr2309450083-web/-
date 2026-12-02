.class public Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$RawSpecialPurposeData;
.super Ljava/lang/Object;
.source "Zip64ExtensibleDataSector.java"

# interfaces
.implements Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$Z64SpecialPurposeData;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RawSpecialPurposeData"
.end annotation


# instance fields
.field private final data:[B

.field private final headerId:I


# direct methods
.method constructor <init>(I[B)V
    .locals 0

    .line 197
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 198
    iput p1, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$RawSpecialPurposeData;->headerId:I

    .line 199
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$RawSpecialPurposeData;->data:[B

    return-void
.end method


# virtual methods
.method public getHeaderId()I
    .locals 0

    .line 204
    iget p0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$RawSpecialPurposeData;->headerId:I

    return p0
.end method

.method public size()I
    .locals 0

    .line 209
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$RawSpecialPurposeData;->data:[B

    array-length p0, p0

    add-int/lit8 p0, p0, 0x6

    return p0
.end method

.method public write(Ljava/nio/ByteBuffer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 214
    iget v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$RawSpecialPurposeData;->headerId:I

    invoke-static {p1, v0}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->writeUnsigned2Le(Ljava/nio/ByteBuffer;I)V

    .line 215
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$RawSpecialPurposeData;->data:[B

    array-length v0, v0

    int-to-long v0, v0

    invoke-static {p1, v0, v1}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->writeUnsigned4Le(Ljava/nio/ByteBuffer;J)V

    .line 216
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$RawSpecialPurposeData;->data:[B

    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    return-void
.end method
