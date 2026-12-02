.class public interface abstract Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$Z64SpecialPurposeData;
.super Ljava/lang/Object;
.source "Zip64ExtensibleDataSector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Z64SpecialPurposeData"
.end annotation


# static fields
.field public static final PREFIX_LENGTH:I = 0x6


# virtual methods
.method public abstract getHeaderId()I
.end method

.method public abstract size()I
.end method

.method public abstract write(Ljava/nio/ByteBuffer;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
