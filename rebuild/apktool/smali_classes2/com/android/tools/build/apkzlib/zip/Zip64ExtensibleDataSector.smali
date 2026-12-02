.class public Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;
.super Ljava/lang/Object;
.source "Zip64ExtensibleDataSector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$Z64SpecialPurposeData;,
        Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$SpecialPurposeDataFactory;,
        Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$RawSpecialPurposeData;
    }
.end annotation


# instance fields
.field private fields:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$Z64SpecialPurposeData;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final rawData:[B
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 68
    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->rawData:[B

    .line 69
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->fields:Lcom/google/common/collect/ImmutableList;

    return-void
.end method

.method public constructor <init>(Lcom/google/common/collect/ImmutableList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/collect/ImmutableList<",
            "Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$Z64SpecialPurposeData;",
            ">;)V"
        }
    .end annotation

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 78
    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->rawData:[B

    .line 79
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->fields:Lcom/google/common/collect/ImmutableList;

    return-void
.end method

.method public constructor <init>([B)V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->rawData:[B

    const/4 p1, 0x0

    .line 61
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->fields:Lcom/google/common/collect/ImmutableList;

    return-void
.end method

.method private parseData()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->rawData:[B

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->fields:Lcom/google/common/collect/ImmutableList;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 119
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 120
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->rawData:[B

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 122
    :goto_1
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    if-lez v2, :cond_2

    .line 123
    invoke-static {v1}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->readUnsigned2Le(Ljava/nio/ByteBuffer;)I

    move-result v2

    .line 124
    invoke-static {v1}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->readUnsigned4Le(Ljava/nio/ByteBuffer;)J

    move-result-wide v3

    .line 126
    invoke-static {v3, v4}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result v5

    new-array v5, v5, [B

    const-wide/16 v6, 0x0

    cmp-long v6, v3, v6

    if-ltz v6, :cond_1

    .line 134
    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 136
    new-instance v3, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$$ExternalSyntheticLambda0;-><init>()V

    .line 137
    invoke-interface {v3, v2, v5}, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$SpecialPurposeDataFactory;->make(I[B)Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$Z64SpecialPurposeData;

    move-result-object v2

    .line 138
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 128
    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid data size for special purpose data with header ID "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 140
    :cond_2
    invoke-static {v0}, Lcom/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->fields:Lcom/google/common/collect/ImmutableList;

    return-void
.end method


# virtual methods
.method public getFields()Lcom/google/common/collect/ImmutableList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/collect/ImmutableList<",
            "Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$Z64SpecialPurposeData;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->fields:Lcom/google/common/collect/ImmutableList;

    if-nez v0, :cond_0

    .line 108
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->parseData()V

    .line 111
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->fields:Lcom/google/common/collect/ImmutableList;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->fields:Lcom/google/common/collect/ImmutableList;

    return-object p0
.end method

.method size()I
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->rawData:[B

    if-eqz v0, :cond_0

    .line 84
    array-length p0, v0

    return p0

    .line 86
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->fields:Lcom/google/common/collect/ImmutableList;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->fields:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$Z64SpecialPurposeData;

    .line 89
    invoke-interface {v1}, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$Z64SpecialPurposeData;->size()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_1
    return v0
.end method

.method write(Ljava/nio/ByteBuffer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->rawData:[B

    if-eqz v0, :cond_0

    .line 97
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    goto :goto_1

    .line 99
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->fields:Lcom/google/common/collect/ImmutableList;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector;->fields:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$Z64SpecialPurposeData;

    .line 101
    invoke-interface {v0, p1}, Lcom/android/tools/build/apkzlib/zip/Zip64ExtensibleDataSector$Z64SpecialPurposeData;->write(Ljava/nio/ByteBuffer;)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method
