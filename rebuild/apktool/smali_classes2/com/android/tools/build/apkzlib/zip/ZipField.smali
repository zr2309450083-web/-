.class abstract Lcom/android/tools/build/apkzlib/zip/ZipField;
.super Ljava/lang/Object;
.source "ZipField.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/build/apkzlib/zip/ZipField$F8;,
        Lcom/android/tools/build/apkzlib/zip/ZipField$F4;,
        Lcom/android/tools/build/apkzlib/zip/ZipField$F2;
    }
.end annotation


# instance fields
.field private final expected:Ljava/lang/Long;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final invariants:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;",
            ">;"
        }
    .end annotation
.end field

.field private final name:Ljava/lang/String;

.field protected final offset:I

.field private final size:I


# direct methods
.method constructor <init>(IIJLjava/lang/String;)V
    .locals 4

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p1, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 108
    :goto_0
    const-string v3, "offset >= 0"

    invoke-static {v2, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    const/4 v2, 0x2

    if-eq p2, v2, :cond_2

    const/4 v2, 0x4

    if-eq p2, v2, :cond_2

    const/16 v2, 0x8

    if-ne p2, v2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    .line 109
    :cond_2
    :goto_1
    const-string v1, "size != 2 && size != 4 && size != 8"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 113
    iput-object p5, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->name:Ljava/lang/String;

    .line 114
    iput p1, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->offset:I

    .line 115
    iput p2, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->size:I

    .line 116
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->expected:Ljava/lang/Long;

    .line 117
    invoke-static {}, Lcom/google/common/collect/Sets;->newHashSet()Ljava/util/HashSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->invariants:Ljava/util/Set;

    return-void
.end method

.method varargs constructor <init>(IILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V
    .locals 4

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p1, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 87
    :goto_0
    const-string v3, "offset >= 0"

    invoke-static {v2, v3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    const/4 v2, 0x2

    if-eq p2, v2, :cond_2

    const/4 v2, 0x4

    if-eq p2, v2, :cond_2

    const/16 v2, 0x8

    if-ne p2, v2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    .line 88
    :cond_2
    :goto_1
    const-string v1, "size != 2 && size != 4 && size != 8"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 92
    iput-object p3, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->name:Ljava/lang/String;

    .line 93
    iput p1, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->offset:I

    .line 94
    iput p2, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->size:I

    const/4 p1, 0x0

    .line 95
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->expected:Ljava/lang/Long;

    .line 96
    invoke-static {p4}, Lcom/google/common/collect/Sets;->newHashSet([Ljava/lang/Object;)Ljava/util/HashSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->invariants:Ljava/util/Set;

    return-void
.end method

.method private checkVerifiesInvariants(J)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 128
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->invariants:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;

    .line 129
    invoke-interface {v1, p1, p2}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;->isValid(J)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 130
    :cond_0
    new-instance v0, Ljava/io/IOException;

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->name:Ljava/lang/String;

    .line 137
    invoke-interface {v1}, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Value "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " of field "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " is invalid (fails \'"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\')."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    return-void
.end method


# virtual methods
.method endOffset()I
    .locals 1

    .line 317
    iget v0, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->offset:I

    iget p0, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->size:I

    add-int/2addr v0, p0

    return v0
.end method

.method offset()I
    .locals 0

    .line 307
    iget p0, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->offset:I

    return p0
.end method

.method read(Ljava/nio/ByteBuffer;)J
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 172
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    iget v1, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->size:I

    if-lt v0, v1, :cond_2

    .line 181
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 184
    iget v0, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->size:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 185
    invoke-static {p1}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->readUnsigned2Le(Ljava/nio/ByteBuffer;)I

    move-result p1

    int-to-long v0, p1

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    .line 187
    invoke-static {p1}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->readUnsigned4Le(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    goto :goto_0

    .line 189
    :cond_1
    invoke-static {p1}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->readUnsigned8Le(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    .line 192
    :goto_0
    invoke-direct {p0, v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField;->checkVerifiesInvariants(J)V

    return-wide v0

    .line 173
    :cond_2
    new-instance v0, Ljava/io/IOException;

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->name:Ljava/lang/String;

    .line 177
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot skip field "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " because only "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " remain in the buffer."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method skip(Ljava/nio/ByteBuffer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 151
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    iget v1, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->size:I

    if-lt v0, v1, :cond_0

    .line 160
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget p0, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->size:I

    add-int/2addr v0, p0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    return-void

    .line 152
    :cond_0
    new-instance v0, Ljava/io/IOException;

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->name:Ljava/lang/String;

    .line 156
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot skip field "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " because only "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " remain in the buffer."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method verify(Ljava/nio/ByteBuffer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 205
    invoke-virtual {p0, p1, v0}, Lcom/android/tools/build/apkzlib/zip/ZipField;->verify(Ljava/nio/ByteBuffer;Lcom/android/tools/build/apkzlib/zip/VerifyLog;)V

    return-void
.end method

.method verify(Ljava/nio/ByteBuffer;J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 233
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/android/tools/build/apkzlib/zip/ZipField;->verify(Ljava/nio/ByteBuffer;JLcom/android/tools/build/apkzlib/zip/VerifyLog;)V

    return-void
.end method

.method verify(Ljava/nio/ByteBuffer;JLcom/android/tools/build/apkzlib/zip/VerifyLog;)V
    .locals 2
    .param p4    # Lcom/android/tools/build/apkzlib/zip/VerifyLog;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 248
    invoke-direct {p0, p2, p3}, Lcom/android/tools/build/apkzlib/zip/ZipField;->checkVerifiesInvariants(J)V

    .line 249
    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/zip/ZipField;->read(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    cmp-long p1, v0, p2

    if-eqz p1, :cond_1

    .line 251
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->name:Ljava/lang/String;

    .line 253
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 252
    const-string p1, "Incorrect value for field \'%s\': value is %s but %s expected."

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    if-eqz p4, :cond_0

    .line 258
    invoke-interface {p4, p0}, Lcom/android/tools/build/apkzlib/zip/VerifyLog;->log(Ljava/lang/String;)V

    goto :goto_0

    .line 256
    :cond_0
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method verify(Ljava/nio/ByteBuffer;Lcom/android/tools/build/apkzlib/zip/VerifyLog;)V
    .locals 2
    .param p2    # Lcom/android/tools/build/apkzlib/zip/VerifyLog;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 219
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->expected:Ljava/lang/Long;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "expected == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 220
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->expected:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1, p2}, Lcom/android/tools/build/apkzlib/zip/ZipField;->verify(Ljava/nio/ByteBuffer;JLcom/android/tools/build/apkzlib/zip/VerifyLog;)V

    return-void
.end method

.method write(Ljava/nio/ByteBuffer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 297
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->expected:Ljava/lang/Long;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "expected == null"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 298
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->expected:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZipField;->write(Ljava/nio/ByteBuffer;J)V

    return-void
.end method

.method write(Ljava/nio/ByteBuffer;J)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 272
    invoke-direct {p0, p2, p3}, Lcom/android/tools/build/apkzlib/zip/ZipField;->checkVerifiesInvariants(J)V

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 274
    :goto_0
    const-string v3, "value (%s) < 0"

    invoke-static {v0, v3, p2, p3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;J)V

    .line 276
    iget p0, p0, Lcom/android/tools/build/apkzlib/zip/ZipField;->size:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_2

    const-wide/32 v3, 0xffff

    cmp-long p0, p2, v3

    if-gtz p0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    .line 277
    :goto_1
    const-string p0, "value (%s) > 0x0000ffff"

    invoke-static {v1, p0, p2, p3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;J)V

    .line 278
    invoke-static {p2, p3}, Lcom/google/common/primitives/Ints;->checkedCast(J)I

    move-result p0

    invoke-static {p1, p0}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->writeUnsigned2Le(Ljava/nio/ByteBuffer;I)V

    goto :goto_4

    :cond_2
    const/4 v0, 0x4

    if-ne p0, v0, :cond_4

    const-wide v3, 0xffffffffL

    cmp-long p0, p2, v3

    if-gtz p0, :cond_3

    goto :goto_2

    :cond_3
    move v1, v2

    .line 280
    :goto_2
    const-string p0, "value (%s) > 0x00000000ffffffffL"

    invoke-static {v1, p0, p2, p3}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;J)V

    .line 282
    invoke-static {p1, p2, p3}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->writeUnsigned4Le(Ljava/nio/ByteBuffer;J)V

    goto :goto_4

    :cond_4
    const/16 v0, 0x8

    if-ne p0, v0, :cond_5

    goto :goto_3

    :cond_5
    move v1, v2

    .line 284
    :goto_3
    invoke-static {v1}, Lcom/google/common/base/Verify;->verify(Z)V

    .line 285
    invoke-static {p1, p2, p3}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->writeUnsigned8Le(Ljava/nio/ByteBuffer;J)V

    :goto_4
    return-void
.end method
