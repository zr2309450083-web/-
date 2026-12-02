.class public Lcom/android/tools/build/apkzlib/zip/ExtraField;
.super Ljava/lang/Object;
.source "ExtraField.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;,
        Lcom/android/tools/build/apkzlib/zip/ExtraField$SegmentFactory;,
        Lcom/android/tools/build/apkzlib/zip/ExtraField$LinkingEntrySegment;,
        Lcom/android/tools/build/apkzlib/zip/ExtraField$AlignmentSegment;,
        Lcom/android/tools/build/apkzlib/zip/ExtraField$RawDataSegment;
    }
.end annotation


# static fields
.field static final ALIGNMENT_ZIP_EXTRA_DATA_FIELD_HEADER_ID:I = 0xd935

.field public static final EMPTY:Lcom/android/tools/build/apkzlib/zip/ExtraField;

.field static final LINKING_ENTRY_EXTRA_DATA_FIELD_HEADER_ID:I = 0x2333


# instance fields
.field private final rawData:[B
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private segments:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 49
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ExtraField;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/ExtraField;-><init>()V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->EMPTY:Lcom/android/tools/build/apkzlib/zip/ExtraField;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 82
    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->rawData:[B

    .line 83
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->segments:Lcom/google/common/collect/ImmutableList;

    return-void
.end method

.method public constructor <init>(Lcom/google/common/collect/ImmutableList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/collect/ImmutableList<",
            "Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;",
            ">;)V"
        }
    .end annotation

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 92
    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->rawData:[B

    .line 93
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->segments:Lcom/google/common/collect/ImmutableList;

    return-void
.end method

.method public constructor <init>([B)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->rawData:[B

    const/4 p1, 0x0

    .line 77
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->segments:Lcom/google/common/collect/ImmutableList;

    return-void
.end method

.method private static identifySegmentFactory(I)Lcom/android/tools/build/apkzlib/zip/ExtraField$SegmentFactory;
    .locals 1

    const v0, 0xd935

    if-ne p0, v0, :cond_0

    .line 224
    new-instance p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ExtraField$$ExternalSyntheticLambda0;-><init>()V

    return-object p0

    .line 227
    :cond_0
    new-instance p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ExtraField$$ExternalSyntheticLambda1;-><init>()V

    return-object p0
.end method

.method private parseSegments()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 142
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->rawData:[B

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->segments:Lcom/google/common/collect/ImmutableList;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 145
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 146
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->rawData:[B

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 148
    :goto_1
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    if-lez v2, :cond_3

    .line 149
    invoke-static {v1}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->readUnsigned2Le(Ljava/nio/ByteBuffer;)I

    move-result v2

    .line 150
    invoke-static {v1}, Lcom/android/tools/build/apkzlib/zip/utils/LittleEndianUtils;->readUnsigned2Le(Ljava/nio/ByteBuffer;)I

    move-result v3

    .line 151
    const-string v4, ": "

    const-string v5, "Invalid data size for extra field segment with header ID "

    if-ltz v3, :cond_2

    .line 159
    new-array v6, v3, [B

    .line 160
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v7

    if-lt v7, v3, :cond_1

    .line 170
    invoke-virtual {v1, v6}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 172
    invoke-static {v2}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->identifySegmentFactory(I)Lcom/android/tools/build/apkzlib/zip/ExtraField$SegmentFactory;

    move-result-object v3

    .line 173
    invoke-interface {v3, v2, v6}, Lcom/android/tools/build/apkzlib/zip/ExtraField$SegmentFactory;->make(I[B)Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;

    move-result-object v2

    .line 174
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 161
    :cond_1
    new-instance p0, Ljava/io/IOException;

    .line 167
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " (only "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bytes are available)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 152
    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 177
    :cond_3
    invoke-static {v0}, Lcom/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->segments:Lcom/google/common/collect/ImmutableList;

    return-void
.end method


# virtual methods
.method public getSegments()Lcom/google/common/collect/ImmutableList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/collect/ImmutableList<",
            "Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->segments:Lcom/google/common/collect/ImmutableList;

    if-nez v0, :cond_0

    .line 104
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->parseSegments()V

    .line 107
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->segments:Lcom/google/common/collect/ImmutableList;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->segments:Lcom/google/common/collect/ImmutableList;

    return-object p0
.end method

.method public getSingleSegment(I)Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 120
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 121
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ExtraField;->getSegments()Lcom/google/common/collect/ImmutableList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;

    .line 122
    invoke-interface {v1}, Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;->getHeaderId()I

    move-result v2

    if-ne v2, p1, :cond_0

    .line 123
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 127
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x0

    return-object p0

    .line 129
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_3

    const/4 p0, 0x0

    .line 130
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;

    return-object p0

    .line 132
    :cond_3
    new-instance p0, Ljava/io/IOException;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " segments with header ID "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "found"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public size()I
    .locals 2

    .line 186
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->rawData:[B

    if-eqz v0, :cond_0

    .line 187
    array-length p0, v0

    return p0

    .line 189
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->segments:Lcom/google/common/collect/ImmutableList;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->segments:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;

    .line 192
    invoke-interface {v1}, Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;->size()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public write(Ljava/nio/ByteBuffer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 206
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->rawData:[B

    if-eqz v0, :cond_0

    .line 207
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    goto :goto_1

    .line 209
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->segments:Lcom/google/common/collect/ImmutableList;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ExtraField;->segments:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;

    .line 211
    invoke-interface {v0, p1}, Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;->write(Ljava/nio/ByteBuffer;)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method
