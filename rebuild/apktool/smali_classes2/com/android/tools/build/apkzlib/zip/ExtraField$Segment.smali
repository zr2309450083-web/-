.class public interface abstract Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;
.super Ljava/lang/Object;
.source "ExtraField.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/build/apkzlib/zip/ExtraField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Segment"
.end annotation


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
