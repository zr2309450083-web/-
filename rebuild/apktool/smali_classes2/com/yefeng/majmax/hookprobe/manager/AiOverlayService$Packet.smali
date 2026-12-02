.class final Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;
.super Ljava/lang/Object;
.source "AiOverlayService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Packet"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u001a\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001BQ\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u000e\u0010\u000fJ\t\u0010\u001c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001f\u001a\u00020\u0007H\u00c6\u0003J\t\u0010 \u001a\u00020\tH\u00c6\u0003J\t\u0010!\u001a\u00020\u000bH\u00c6\u0003J\t\u0010\"\u001a\u00020\u0003H\u00c6\u0003J\t\u0010#\u001a\u00020\u0003H\u00c6\u0003JY\u0010$\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00032\u0008\u0008\u0002\u0010\r\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010%\u001a\u00020&2\u0008\u0010\'\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010(\u001a\u00020\u0007H\u00d6\u0001J\t\u0010)\u001a\u00020\u000bH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0011R\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0011R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019R\u0011\u0010\u000c\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0011R\u0011\u0010\r\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0011\u00a8\u0006*"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;",
        "",
        "epoch",
        "",
        "revision",
        "connection",
        "kind",
        "",
        "bytes",
        "",
        "message",
        "",
        "source",
        "sequence",
        "<init>",
        "(JJJI[BLjava/lang/String;JJ)V",
        "getEpoch",
        "()J",
        "getRevision",
        "getConnection",
        "getKind",
        "()I",
        "getBytes",
        "()[B",
        "getMessage",
        "()Ljava/lang/String;",
        "getSource",
        "getSequence",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "MajsoulHookProbe_arm64Release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final bytes:[B

.field private final connection:J

.field private final epoch:J

.field private final kind:I

.field private final message:Ljava/lang/String;

.field private final revision:J

.field private final sequence:J

.field private final source:J


# direct methods
.method public constructor <init>(JJJI[BLjava/lang/String;JJ)V
    .locals 1

    const-string v0, "bytes"

    invoke-static {p8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "message"

    invoke-static {p9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 221
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->epoch:J

    iput-wide p3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->revision:J

    iput-wide p5, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->connection:J

    .line 222
    iput p7, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->kind:I

    iput-object p8, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->bytes:[B

    iput-object p9, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->message:Ljava/lang/String;

    .line 223
    iput-wide p10, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->source:J

    iput-wide p12, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->sequence:J

    return-void
.end method

.method public synthetic constructor <init>(JJJI[BLjava/lang/String;JJILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 18

    move/from16 v0, p14

    and-int/lit8 v1, v0, 0x4

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_0

    move-wide v9, v2

    goto :goto_0

    :cond_0
    move-wide/from16 v9, p5

    :goto_0
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 221
    new-array v1, v1, [B

    move-object v12, v1

    goto :goto_1

    :cond_1
    move-object/from16 v12, p8

    :goto_1
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_2

    .line 222
    const-string v1, ""

    move-object v13, v1

    goto :goto_2

    :cond_2
    move-object/from16 v13, p9

    :goto_2
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_3

    move-wide v14, v2

    goto :goto_3

    :cond_3
    move-wide/from16 v14, p10

    :goto_3
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_4

    move-wide/from16 v16, v2

    goto :goto_4

    :cond_4
    move-wide/from16 v16, p12

    :goto_4
    move-object/from16 v4, p0

    move-wide/from16 v5, p1

    move-wide/from16 v7, p3

    move/from16 v11, p7

    .line 221
    invoke-direct/range {v4 .. v17}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;-><init>(JJJI[BLjava/lang/String;JJ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;JJJI[BLjava/lang/String;JJILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;
    .locals 15

    move-object v0, p0

    move/from16 v1, p14

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-wide v2, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->epoch:J

    goto :goto_0

    :cond_0
    move-wide/from16 v2, p1

    :goto_0
    and-int/lit8 v4, v1, 0x2

    if-eqz v4, :cond_1

    iget-wide v4, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->revision:J

    goto :goto_1

    :cond_1
    move-wide/from16 v4, p3

    :goto_1
    and-int/lit8 v6, v1, 0x4

    if-eqz v6, :cond_2

    iget-wide v6, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->connection:J

    goto :goto_2

    :cond_2
    move-wide/from16 v6, p5

    :goto_2
    and-int/lit8 v8, v1, 0x8

    if-eqz v8, :cond_3

    iget v8, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->kind:I

    goto :goto_3

    :cond_3
    move/from16 v8, p7

    :goto_3
    and-int/lit8 v9, v1, 0x10

    if-eqz v9, :cond_4

    iget-object v9, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->bytes:[B

    goto :goto_4

    :cond_4
    move-object/from16 v9, p8

    :goto_4
    and-int/lit8 v10, v1, 0x20

    if-eqz v10, :cond_5

    iget-object v10, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->message:Ljava/lang/String;

    goto :goto_5

    :cond_5
    move-object/from16 v10, p9

    :goto_5
    and-int/lit8 v11, v1, 0x40

    if-eqz v11, :cond_6

    iget-wide v11, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->source:J

    goto :goto_6

    :cond_6
    move-wide/from16 v11, p10

    :goto_6
    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_7

    iget-wide v13, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->sequence:J

    goto :goto_7

    :cond_7
    move-wide/from16 v13, p12

    :goto_7
    move-wide/from16 p1, v2

    move-wide/from16 p3, v4

    move-wide/from16 p5, v6

    move/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move-wide/from16 p10, v11

    move-wide/from16 p12, v13

    invoke-virtual/range {p0 .. p13}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->copy(JJJI[BLjava/lang/String;JJ)Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->epoch:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->revision:J

    return-wide v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->connection:J

    return-wide v0
.end method

.method public final component4()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->kind:I

    return p0
.end method

.method public final component5()[B
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->bytes:[B

    return-object p0
.end method

.method public final component6()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->message:Ljava/lang/String;

    return-object p0
.end method

.method public final component7()J
    .locals 2

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->source:J

    return-wide v0
.end method

.method public final component8()J
    .locals 2

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->sequence:J

    return-wide v0
.end method

.method public final copy(JJJI[BLjava/lang/String;JJ)Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;
    .locals 15

    const-string v0, "bytes"

    move-object/from16 v9, p8

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "message"

    move-object/from16 v10, p9

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;

    move-object v1, v0

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    move/from16 v8, p7

    move-wide/from16 v11, p10

    move-wide/from16 v13, p12

    invoke-direct/range {v1 .. v14}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;-><init>(JJJI[BLjava/lang/String;JJ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;

    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->epoch:J

    iget-wide v5, p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->epoch:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->revision:J

    iget-wide v5, p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->revision:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->connection:J

    iget-wide v5, p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->connection:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->kind:I

    iget v3, p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->kind:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->bytes:[B

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->bytes:[B

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->message:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->message:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->source:J

    iget-wide v5, p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->source:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_8

    return v2

    :cond_8
    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->sequence:J

    iget-wide p0, p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->sequence:J

    cmp-long p0, v3, p0

    if-eqz p0, :cond_9

    return v2

    :cond_9
    return v0
.end method

.method public final getBytes()[B
    .locals 0

    .line 222
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->bytes:[B

    return-object p0
.end method

.method public final getConnection()J
    .locals 2

    .line 221
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->connection:J

    return-wide v0
.end method

.method public final getEpoch()J
    .locals 2

    .line 221
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->epoch:J

    return-wide v0
.end method

.method public final getKind()I
    .locals 0

    .line 222
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->kind:I

    return p0
.end method

.method public final getMessage()Ljava/lang/String;
    .locals 0

    .line 222
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->message:Ljava/lang/String;

    return-object p0
.end method

.method public final getRevision()J
    .locals 2

    .line 221
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->revision:J

    return-wide v0
.end method

.method public final getSequence()J
    .locals 2

    .line 223
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->sequence:J

    return-wide v0
.end method

.method public final getSource()J
    .locals 2

    .line 223
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->source:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->epoch:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->revision:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->connection:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->kind:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->bytes:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->message:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->source:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->sequence:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 14

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->epoch:J

    iget-wide v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->revision:J

    iget-wide v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->connection:J

    iget v6, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->kind:I

    iget-object v7, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->bytes:[B

    invoke-static {v7}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->message:Ljava/lang/String;

    iget-wide v9, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->source:J

    iget-wide v11, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->sequence:J

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v13, "Packet(epoch="

    invoke-direct {p0, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", revision="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", connection="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", kind="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", bytes="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", message="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", source="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", sequence="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
