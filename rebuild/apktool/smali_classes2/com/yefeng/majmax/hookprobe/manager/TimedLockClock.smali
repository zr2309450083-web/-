.class public final Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;
.super Ljava/lang/Object;
.source "TimedLockClock.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTimedLockClock.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TimedLockClock.kt\ncom/yefeng/majmax/hookprobe/manager/TimedLockClock\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,82:1\n1#2:83\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u0001\u0018\u0000 \u001d2\u00020\u0001:\u0001\u001dB\u0015\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0016\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0008J\u000e\u0010\u0011\u001a\u00020\u00102\u0006\u0010\u0012\u001a\u00020\u000bJ\u0006\u0010\u0013\u001a\u00020\u0014J\u0006\u0010\u0015\u001a\u00020\u0016J\u0006\u0010\u0017\u001a\u00020\u000bJ\u000e\u0010\u0018\u001a\u00020\u00142\u0006\u0010\u0012\u001a\u00020\u000bJ\u001e\u0010\u0019\u001a\u00020\u00142\u0006\u0010\u0012\u001a\u00020\u000b2\u0006\u0010\u001a\u001a\u00020\u00142\u0006\u0010\u001b\u001a\u00020\u000bJ\u0006\u0010\u001c\u001a\u00020\u0010R\u0014\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;",
        "",
        "now",
        "Lkotlin/Function0;",
        "",
        "<init>",
        "(Lkotlin/jvm/functions/Function0;)V",
        "hours",
        "",
        "minutes",
        "phase",
        "",
        "deadline",
        "nonce",
        "message",
        "setDuration",
        "",
        "arm",
        "id",
        "cancel",
        "",
        "snapshot",
        "Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;",
        "activeId",
        "claimSettlement",
        "finish",
        "success",
        "detail",
        "stopWithService",
        "Companion",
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

.field private static final ACTIVE:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final Companion:Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock$Companion;


# instance fields
.field private deadline:J

.field private hours:I

.field private message:Ljava/lang/String;

.field private minutes:I

.field private nonce:Ljava/lang/String;

.field private final now:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private phase:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->$stable:I

    const/4 v0, 0x3

    .line 80
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "countdown"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "waiting"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "executing"

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->ACTIVE:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    const-string v0, "now"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->now:Lkotlin/jvm/functions/Function0;

    const/4 p1, 0x1

    .line 16
    iput p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->hours:I

    .line 18
    const-string p1, "off"

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    .line 20
    const-string p1, ""

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->nonce:Ljava/lang/String;

    .line 21
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->message:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final declared-synchronized activeId()Ljava/lang/String;
    .locals 2

    monitor-enter p0

    .line 56
    :try_start_0
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->ACTIVE:Ljava/util/Set;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->nonce:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final declared-synchronized arm(Ljava/lang/String;)V
    .locals 4

    monitor-enter p0

    :try_start_0
    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->ACTIVE:Ljava/util/Set;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 32
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 33
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->hours:I

    int-to-long v0, v0

    const-wide/16 v2, 0x3c

    mul-long/2addr v0, v2

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->minutes:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    mul-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_0

    .line 35
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->nonce:Ljava/lang/String;

    .line 36
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->now:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->deadline:J

    .line 37
    const-string p1, "countdown"

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    .line 38
    const-string p1, ""

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->message:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    monitor-exit p0

    return-void

    .line 34
    :cond_0
    :try_start_1
    const-string p1, "Failed requirement."

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 32
    :cond_1
    const-string p1, "Failed requirement."

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 31
    :cond_2
    const-string p1, "Check failed."

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized cancel()Z
    .locals 2

    monitor-enter p0

    .line 42
    :try_start_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    const-string v1, "executing"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    const/4 p0, 0x0

    return p0

    .line 43
    :cond_0
    :try_start_1
    const-string v0, "off"

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 44
    iput-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->deadline:J

    .line 45
    const-string v0, ""

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->nonce:Ljava/lang/String;

    .line 46
    const-string v0, ""

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->message:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 47
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public final declared-synchronized claimSettlement(Ljava/lang/String;)Z
    .locals 1

    monitor-enter p0

    :try_start_0
    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->nonce:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->snapshot()Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getPhase()Ljava/lang/String;

    move-result-object p1

    const-string v0, "waiting"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 61
    :cond_1
    const-string p1, "executing"

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    .line 62
    const-string p1, "\u6b63\u5728\u91ca\u653e\u52a9\u624b\u5e76\u9000\u51fa\u96c0\u9b42\uff0c\u968f\u540e\u7b49\u5f85\u7cfb\u7edf\u81ea\u52a8\u606f\u5c4f"

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->message:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    .line 60
    :cond_2
    :goto_0
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized finish(Ljava/lang/String;ZLjava/lang/String;)Z
    .locals 1

    monitor-enter p0

    :try_start_0
    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "detail"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->nonce:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    const-string v0, "executing"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_1

    .line 68
    const-string p1, "done"

    goto :goto_0

    :cond_1
    const-string p1, "error"

    :goto_0
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    .line 69
    const-string p1, ""

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->nonce:Ljava/lang/String;

    const-wide/16 p1, 0x0

    .line 70
    iput-wide p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->deadline:J

    .line 71
    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->message:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    .line 67
    :cond_2
    :goto_1
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized setDuration(II)V
    .locals 2

    monitor-enter p0

    if-ltz p1, :cond_1

    const/16 v0, 0x64

    if-ge p1, v0, :cond_1

    if-ltz p2, :cond_1

    const/16 v0, 0x3c

    if-ge p2, v0, :cond_1

    .line 25
    :try_start_0
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->ACTIVE:Ljava/util/Set;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 26
    iput p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->hours:I

    .line 27
    iput p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->minutes:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    monitor-exit p0

    return-void

    .line 25
    :cond_0
    :try_start_1
    const-string p1, "Disable the timer before changing its duration"

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :catchall_0
    move-exception p1

    goto :goto_0

    .line 24
    :cond_1
    const-string p1, "Failed requirement."

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :goto_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized snapshot()Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;
    .locals 14

    monitor-enter p0

    .line 51
    :try_start_0
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->ACTIVE:Ljava/util/Set;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_0

    iget-wide v4, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->deadline:J

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->now:Lkotlin/jvm/functions/Function0;

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-static {v4, v5, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v4

    move-wide v6, v4

    goto :goto_0

    :cond_0
    move-wide v6, v2

    .line 52
    :goto_0
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    const-string v4, "countdown"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    cmp-long v1, v6, v2

    if-nez v1, :cond_1

    const-string v1, "waiting"

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    .line 53
    :cond_1
    new-instance v13, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->hours:I

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->minutes:I

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    iget-object v8, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->message:Ljava/lang/String;

    const/16 v11, 0xc0

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, v13

    invoke-direct/range {v1 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;-><init>(IIZLjava/lang/String;JLjava/lang/String;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v13

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final declared-synchronized stopWithService()V
    .locals 2

    monitor-enter p0

    .line 77
    :try_start_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    const-string v1, "countdown"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->phase:Ljava/lang/String;

    const-string v1, "waiting"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->cancel()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 78
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
