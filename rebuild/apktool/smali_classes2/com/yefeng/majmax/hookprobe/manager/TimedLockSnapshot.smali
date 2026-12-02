.class public final Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;
.super Ljava/lang/Object;
.source "TimedLockClock.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u001f\u0008\u0081\u0008\u0018\u00002\u00020\u0001BW\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\n\u0012\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\u000e\u0010\u000fJ\t\u0010\u001c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001e\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u001f\u001a\u00020\u0008H\u00c6\u0003J\t\u0010 \u001a\u00020\nH\u00c6\u0003J\t\u0010!\u001a\u00020\u0008H\u00c6\u0003J\t\u0010\"\u001a\u00020\u0006H\u00c6\u0003J\t\u0010#\u001a\u00020\u0008H\u00c6\u0003JY\u0010$\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00082\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00062\u0008\u0008\u0002\u0010\r\u001a\u00020\u0008H\u00c6\u0001J\u0013\u0010%\u001a\u00020\u00062\u0008\u0010&\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\'\u001a\u00020\u0003H\u00d6\u0001J\t\u0010(\u001a\u00020\u0008H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0011R\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R\u0011\u0010\u000b\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0016R\u0011\u0010\u000c\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0014R\u0011\u0010\r\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0016\u00a8\u0006)"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;",
        "",
        "hours",
        "",
        "minutes",
        "enabled",
        "",
        "phase",
        "",
        "remainingMs",
        "",
        "message",
        "available",
        "access",
        "<init>",
        "(IIZLjava/lang/String;JLjava/lang/String;ZLjava/lang/String;)V",
        "getHours",
        "()I",
        "getMinutes",
        "getEnabled",
        "()Z",
        "getPhase",
        "()Ljava/lang/String;",
        "getRemainingMs",
        "()J",
        "getMessage",
        "getAvailable",
        "getAccess",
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


# static fields
.field public static final $stable:I


# instance fields
.field private final access:Ljava/lang/String;

.field private final available:Z

.field private final enabled:Z

.field private final hours:I

.field private final message:Ljava/lang/String;

.field private final minutes:I

.field private final phase:Ljava/lang/String;

.field private final remainingMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 12

    const/16 v10, 0xff

    const/4 v11, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;-><init>(IIZLjava/lang/String;JLjava/lang/String;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(IIZLjava/lang/String;JLjava/lang/String;ZLjava/lang/String;)V
    .locals 1

    const-string v0, "phase"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "message"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "access"

    invoke-static {p9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    iput p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->hours:I

    .line 6
    iput p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->minutes:I

    .line 7
    iput-boolean p3, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->enabled:Z

    .line 8
    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->phase:Ljava/lang/String;

    .line 9
    iput-wide p5, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->remainingMs:J

    .line 10
    iput-object p7, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->message:Ljava/lang/String;

    .line 11
    iput-boolean p8, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->available:Z

    .line 12
    iput-object p9, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->access:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(IIZLjava/lang/String;JLjava/lang/String;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 11

    move/from16 v0, p10

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, p1

    :goto_0
    and-int/lit8 v2, v0, 0x2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, p2

    :goto_1
    and-int/lit8 v4, v0, 0x4

    if-eqz v4, :cond_2

    move v4, v3

    goto :goto_2

    :cond_2
    move v4, p3

    :goto_2
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_3

    .line 8
    const-string v5, "off"

    goto :goto_3

    :cond_3
    move-object v5, p4

    :goto_3
    and-int/lit8 v6, v0, 0x10

    if-eqz v6, :cond_4

    const-wide/16 v6, 0x0

    goto :goto_4

    :cond_4
    move-wide/from16 v6, p5

    :goto_4
    and-int/lit8 v8, v0, 0x20

    .line 4
    const-string v9, ""

    if-eqz v8, :cond_5

    move-object v8, v9

    goto :goto_5

    :cond_5
    move-object/from16 v8, p7

    :goto_5
    and-int/lit8 v10, v0, 0x40

    if-eqz v10, :cond_6

    goto :goto_6

    :cond_6
    move/from16 v3, p8

    :goto_6
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_7

    goto :goto_7

    :cond_7
    move-object/from16 v9, p9

    :goto_7
    move p1, v1

    move p2, v2

    move p3, v4

    move-object p4, v5

    move-wide/from16 p5, v6

    move-object/from16 p7, v8

    move/from16 p8, v3

    move-object/from16 p9, v9

    invoke-direct/range {p0 .. p9}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;-><init>(IIZLjava/lang/String;JLjava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;IIZLjava/lang/String;JLjava/lang/String;ZLjava/lang/String;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;
    .locals 10

    move-object v0, p0

    move/from16 v1, p10

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget v2, v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->hours:I

    goto :goto_0

    :cond_0
    move v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget v3, v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->minutes:I

    goto :goto_1

    :cond_1
    move v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-boolean v4, v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->enabled:Z

    goto :goto_2

    :cond_2
    move v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->phase:Ljava/lang/String;

    goto :goto_3

    :cond_3
    move-object v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-wide v6, v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->remainingMs:J

    goto :goto_4

    :cond_4
    move-wide v6, p5

    :goto_4
    and-int/lit8 v8, v1, 0x20

    if-eqz v8, :cond_5

    iget-object v8, v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->message:Ljava/lang/String;

    goto :goto_5

    :cond_5
    move-object/from16 v8, p7

    :goto_5
    and-int/lit8 v9, v1, 0x40

    if-eqz v9, :cond_6

    iget-boolean v9, v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->available:Z

    goto :goto_6

    :cond_6
    move/from16 v9, p8

    :goto_6
    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_7

    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->access:Ljava/lang/String;

    goto :goto_7

    :cond_7
    move-object/from16 v1, p9

    :goto_7
    move p1, v2

    move p2, v3

    move p3, v4

    move-object p4, v5

    move-wide p5, v6

    move-object/from16 p7, v8

    move/from16 p8, v9

    move-object/from16 p9, v1

    invoke-virtual/range {p0 .. p9}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->copy(IIZLjava/lang/String;JLjava/lang/String;ZLjava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->hours:I

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->minutes:I

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->enabled:Z

    return p0
.end method

.method public final component4()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->phase:Ljava/lang/String;

    return-object p0
.end method

.method public final component5()J
    .locals 2

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->remainingMs:J

    return-wide v0
.end method

.method public final component6()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->message:Ljava/lang/String;

    return-object p0
.end method

.method public final component7()Z
    .locals 0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->available:Z

    return p0
.end method

.method public final component8()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->access:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(IIZLjava/lang/String;JLjava/lang/String;ZLjava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;
    .locals 11

    const-string v0, "phase"

    move-object v5, p4

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "message"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "access"

    move-object/from16 v10, p9

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-object v1, v0

    move v2, p1

    move v3, p2

    move v4, p3

    move-wide/from16 v6, p5

    move/from16 v9, p8

    invoke-direct/range {v1 .. v10}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;-><init>(IIZLjava/lang/String;JLjava/lang/String;ZLjava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->hours:I

    iget v3, p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->hours:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->minutes:I

    iget v3, p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->minutes:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->enabled:Z

    iget-boolean v3, p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->enabled:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->phase:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->phase:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->remainingMs:J

    iget-wide v5, p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->remainingMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->message:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->message:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->available:Z

    iget-boolean v3, p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->available:Z

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->access:Ljava/lang/String;

    iget-object p1, p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->access:Ljava/lang/String;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    return v2

    :cond_9
    return v0
.end method

.method public final getAccess()Ljava/lang/String;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->access:Ljava/lang/String;

    return-object p0
.end method

.method public final getAvailable()Z
    .locals 0

    .line 11
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->available:Z

    return p0
.end method

.method public final getEnabled()Z
    .locals 0

    .line 7
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->enabled:Z

    return p0
.end method

.method public final getHours()I
    .locals 0

    .line 5
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->hours:I

    return p0
.end method

.method public final getMessage()Ljava/lang/String;
    .locals 0

    .line 10
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->message:Ljava/lang/String;

    return-object p0
.end method

.method public final getMinutes()I
    .locals 0

    .line 6
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->minutes:I

    return p0
.end method

.method public final getPhase()Ljava/lang/String;
    .locals 0

    .line 8
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->phase:Ljava/lang/String;

    return-object p0
.end method

.method public final getRemainingMs()J
    .locals 2

    .line 9
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->remainingMs:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->hours:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->minutes:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->enabled:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->phase:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->remainingMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->message:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->available:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->access:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 10

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->hours:I

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->minutes:I

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->enabled:Z

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->phase:Ljava/lang/String;

    iget-wide v4, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->remainingMs:J

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->message:Ljava/lang/String;

    iget-boolean v7, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->available:Z

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->access:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "TimedLockSnapshot(hours="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, ", minutes="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", enabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", phase="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", remainingMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", message="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", available="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", access="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
