.class Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;
.super Lcom/android/tools/build/apkzlib/bytestorage/AbstractCloseableByteSourceFromOutputStreamBuilder;
.source "ChunkBasedByteStorage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;->makeBuilder()Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private currentBuilder:Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final sources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;

.field private written:J


# direct methods
.method constructor <init>(Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 67
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/AbstractCloseableByteSourceFromOutputStreamBuilder;-><init>()V

    .line 68
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->sources:Ljava/util/List;

    const/4 p1, 0x0

    .line 69
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->currentBuilder:Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;

    const-wide/16 v0, 0x0

    .line 70
    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->written:J

    return-void
.end method


# virtual methods
.method protected doBuild()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->currentBuilder:Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;

    if-eqz v0, :cond_0

    .line 105
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->sources:Ljava/util/List;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;->build()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x0

    .line 106
    iput-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->currentBuilder:Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;

    .line 109
    :cond_0
    new-instance v0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedCloseableByteSource;

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->sources:Ljava/util/List;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedCloseableByteSource;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method protected doWrite([BII)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :cond_0
    :goto_0
    if-lez p3, :cond_2

    .line 79
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->currentBuilder:Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;

    if-nez v0, :cond_1

    .line 80
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;

    invoke-static {v0}, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;->-$$Nest$fgetdelegate(Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;)Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;->makeBuilder()Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->currentBuilder:Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;

    const-wide/16 v0, 0x0

    .line 81
    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->written:J

    .line 85
    :cond_1
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;

    invoke-static {v0}, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;->-$$Nest$fgetmaxChunkSize(Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->written:J

    sub-long/2addr v0, v2

    int-to-long v2, p3

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 86
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->currentBuilder:Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;

    invoke-virtual {v1, p1, p2, v0}, Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;->write([BII)V

    .line 87
    iget-wide v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->written:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->written:J

    sub-int/2addr p3, v0

    add-int/2addr p2, v0

    .line 94
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;

    invoke-static {v0}, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;->-$$Nest$fgetmaxChunkSize(Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage;)J

    move-result-wide v3

    cmp-long v0, v1, v3

    if-nez v0, :cond_0

    .line 95
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->sources:Ljava/util/List;

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->currentBuilder:Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;->build()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x0

    .line 96
    iput-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/ChunkBasedByteStorage$1;->currentBuilder:Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;

    goto :goto_0

    :cond_2
    return-void
.end method
