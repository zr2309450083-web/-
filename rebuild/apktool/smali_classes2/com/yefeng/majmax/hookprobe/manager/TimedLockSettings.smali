.class public final Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;
.super Ljava/lang/Object;
.source "TimedLockSettings.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000T\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0012\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0011\u001a\u00020\u000c2\u0006\u0010\u0012\u001a\u00020\u0013H\u0002J\u000e\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u0013J&\u0010\u0016\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0017\u001a\u00020\u000e2\u0006\u0010\u0018\u001a\u00020\u000e2\u0006\u0010\u0019\u001a\u00020\u0010J\u0016\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u001c\u001a\u00020\u001bJ\u000e\u0010\u001d\u001a\u00020\u00102\u0006\u0010\u0012\u001a\u00020\u0013J&\u0010\u001e\u001a\u00020\u00102\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u001f\u001a\u00020\u00052\u0006\u0010 \u001a\u00020\u00052\u0006\u0010!\u001a\u00020\u000eJ&\u0010\"\u001a\u00020\u000c2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u001f\u001a\u00020\u00052\u0006\u0010#\u001a\u00020\u00102\u0006\u0010$\u001a\u00020\u0005J$\u0010%\u001a\u00020\u00102\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u001f\u001a\u00020\u00052\u000c\u0010&\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000bJ\u0016\u0010\'\u001a\u00020\u00052\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010!\u001a\u00020\u000eJ\u001e\u0010(\u001a\u00020\u00102\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010)\u001a\u00020\u00052\u0006\u0010!\u001a\u00020\u000eJ\u000e\u0010*\u001a\u00020\u000c2\u0006\u0010\u0012\u001a\u00020\u0013J\u0006\u0010+\u001a\u00020\u000cJ\u0006\u0010,\u001a\u00020\u0010J \u0010-\u001a\u00020.2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010/\u001a\u00020.2\u0008\u0008\u0002\u00100\u001a\u00020\u0015R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00061"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;",
        "",
        "<init>",
        "()V",
        "PREFS",
        "",
        "clock",
        "Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;",
        "exitTicket",
        "Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;",
        "exitCompleted",
        "Lkotlin/Function0;",
        "",
        "exitOwnerPid",
        "",
        "loaded",
        "",
        "load",
        "context",
        "Landroid/content/Context;",
        "snapshot",
        "Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;",
        "configure",
        "hours",
        "minutes",
        "enabled",
        "heartbeat",
        "Lorg/json/JSONObject;",
        "command",
        "blocksRematch",
        "claimExit",
        "id",
        "reason",
        "callerPid",
        "complete",
        "success",
        "message",
        "prepareExit",
        "onComplete",
        "pendingExitId",
        "acceptExit",
        "ticket",
        "expireExitTicket",
        "serviceStopped",
        "isExecuting",
        "putBundle",
        "Landroid/os/Bundle;",
        "bundle",
        "value",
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

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

.field private static final PREFS:Ljava/lang/String; = "timed-lock"

.field private static final clock:Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;

.field private static exitCompleted:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private static exitOwnerPid:I

.field private static final exitTicket:Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;

.field private static loaded:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    .line 12
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings$clock$1;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings$clock$1;

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-direct {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;-><init>(Lkotlin/jvm/functions/Function0;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->clock:Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;

    .line 13
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings$exitTicket$1;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings$exitTicket$1;

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-direct {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;-><init>(Lkotlin/jvm/functions/Function0;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitTicket:Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final configure$rejected(Landroid/content/Context;Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;
    .locals 13

    .line 37
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    invoke-virtual {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->snapshot(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object v1

    const/16 v11, 0xdf

    const/4 v12, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v8, p1

    invoke-static/range {v1 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;IIZLjava/lang/String;JLjava/lang/String;ZLjava/lang/String;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p0

    return-object p0
.end method

.method private final load(Landroid/content/Context;)V
    .locals 4

    .line 19
    sget-boolean p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->loaded:Z

    if-eqz p0, :cond_0

    return-void

    .line 20
    :cond_0
    const-string p0, "timed-lock"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 21
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->clock:Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;

    const-string v1, "hours"

    const/4 v2, 0x1

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/16 v3, 0x63

    invoke-static {v1, v0, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    .line 22
    const-string v3, "minutes"

    invoke-interface {p0, v3, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v3, 0x3b

    invoke-static {p0, v0, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p0

    .line 21
    invoke-virtual {p1, v1, p0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->setDuration(II)V

    .line 23
    sput-boolean v2, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->loaded:Z

    return-void
.end method

.method public static synthetic putBundle$default(Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;Landroid/content/Context;Landroid/os/Bundle;Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;ILjava/lang/Object;)Landroid/os/Bundle;
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    .line 140
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->snapshot(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p3

    .line 139
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->putBundle(Landroid/content/Context;Landroid/os/Bundle;Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final declared-synchronized acceptExit(Landroid/content/Context;Ljava/lang/String;I)Z
    .locals 2

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ticket"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->load(Landroid/content/Context;)V

    .line 114
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->expireExitTicket(Landroid/content/Context;)V

    .line 115
    sget p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitOwnerPid:I

    const/4 v0, 0x0

    if-ne p3, p1, :cond_3

    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->clock:Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->snapshot()Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p3

    invoke-virtual {p3}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getPhase()Ljava/lang/String;

    move-result-object p3

    const-string v1, "executing"

    invoke-static {p3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_0

    goto :goto_0

    .line 116
    :cond_0
    sget-object p3, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitTicket:Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;

    invoke-virtual {p3, p2}, Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;->consume(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p2, :cond_1

    monitor-exit p0

    return v0

    .line 117
    :cond_1
    :try_start_1
    sput v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitOwnerPid:I

    .line 118
    const-string p3, "\u5df2\u901a\u77e5\u96c0\u9b42\u81ea\u884c\u9000\u51fa\uff0c\u7b49\u5f85\u7cfb\u7edf\u81ea\u52a8\u606f\u5c4f"

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0, p3}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->finish(Ljava/lang/String;ZLjava/lang/String;)Z

    .line 119
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitCompleted:Lkotlin/jvm/functions/Function0;

    const/4 p2, 0x0

    .line 120
    sput-object p2, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitCompleted:Lkotlin/jvm/functions/Function0;

    if-eqz p1, :cond_2

    .line 121
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 122
    :cond_2
    monitor-exit p0

    return v0

    .line 115
    :cond_3
    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final declared-synchronized blocksRematch(Landroid/content/Context;)Z
    .locals 1

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->load(Landroid/content/Context;)V

    .line 72
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->clock:Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->snapshot()Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getPhase()Ljava/lang/String;

    move-result-object p1

    .line 73
    const-string v0, "waiting"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "executing"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized claimExit(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 1

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "id"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reason"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->load(Landroid/content/Context;)V

    .line 79
    const-string p1, "final_result_visible"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const-string p1, "not_in_match"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_0

    monitor-exit p0

    return v0

    :cond_0
    if-lez p4, :cond_2

    .line 80
    :try_start_1
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->clock:Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;

    invoke-virtual {p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->claimSettlement(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 81
    :cond_1
    sput p4, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitOwnerPid:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 82
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    .line 80
    :cond_2
    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final declared-synchronized complete(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "id"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "message"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->load(Landroid/content/Context;)V

    .line 87
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->clock:Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;

    invoke-virtual {p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->finish(Ljava/lang/String;ZLjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 88
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitTicket:Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;->clear()V

    const/4 p1, 0x0

    .line 89
    sput p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitOwnerPid:I

    .line 90
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitCompleted:Lkotlin/jvm/functions/Function0;

    const/4 p2, 0x0

    .line 91
    sput-object p2, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitCompleted:Lkotlin/jvm/functions/Function0;

    if-eqz p1, :cond_0

    .line 92
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 94
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized configure(Landroid/content/Context;IIZ)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;
    .locals 4

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->load(Landroid/content/Context;)V

    .line 36
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->clock:Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->snapshot()Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object v1

    if-ltz p2, :cond_8

    const/16 v2, 0x64

    if-ge p2, v2, :cond_8

    if-ltz p3, :cond_8

    const/16 v2, 0x3c

    if-ge p3, v2, :cond_8

    .line 40
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getPhase()Ljava/lang/String;

    move-result-object v2

    const-string v3, "executing"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string p2, "\u9000\u51fa\u64cd\u4f5c\u5df2\u5f00\u59cb"

    invoke-static {p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->configure$rejected(Landroid/content/Context;Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 41
    :cond_0
    :try_start_1
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getEnabled()Z

    move-result v2

    if-eqz v2, :cond_3

    if-eqz p4, :cond_3

    .line 43
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getHours()I

    move-result p4

    if-ne p2, p4, :cond_2

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getMinutes()I

    move-result p2

    if-eq p3, p2, :cond_1

    goto :goto_0

    .line 45
    :cond_1
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->snapshot(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    .line 44
    :cond_2
    :goto_0
    :try_start_2
    const-string p2, "\u8bf7\u5148\u5173\u95ed\u5b9a\u65f6\uff0c\u518d\u4fee\u6539\u65f6\u95f4"

    invoke-static {p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->configure$rejected(Landroid/content/Context;Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object p1

    :cond_3
    if-eqz p4, :cond_5

    if-nez p2, :cond_4

    if-nez p3, :cond_4

    .line 48
    :try_start_3
    const-string p2, "\u8bf7\u8bbe\u7f6e\u5927\u4e8e 0 \u5206\u949f\u7684\u65f6\u95f4"

    invoke-static {p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->configure$rejected(Landroid/content/Context;Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object p1

    .line 49
    :cond_4
    :try_start_4
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;->timedLockCanArm$MajsoulHookProbe_arm64Release()Z

    move-result v1

    if-nez v1, :cond_5

    const-string p2, "\u8bf7\u5148\u5f00\u542f\u5b9e\u65f6\u52a9\u624b\uff0c\u6a21\u578b\u81ea\u68c0\u4e2d\u4e0d\u53ef\u542f\u7528"

    invoke-static {p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->configure$rejected(Landroid/content/Context;Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-object p1

    .line 51
    :cond_5
    :try_start_5
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->cancel()Z

    .line 52
    invoke-virtual {v0, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->setDuration(II)V

    .line 53
    const-string v1, "timed-lock"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 54
    const-string v2, "hours"

    invoke-interface {v1, v2, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v1, "minutes"

    invoke-interface {p2, v1, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p2

    if-nez p2, :cond_6

    .line 55
    const-string p2, "\u5b9a\u65f6\u65f6\u95f4\u4fdd\u5b58\u5931\u8d25"

    invoke-static {p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->configure$rejected(Landroid/content/Context;Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return-object p1

    :cond_6
    if-eqz p4, :cond_7

    .line 56
    :try_start_6
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "toString(...)"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->arm(Ljava/lang/String;)V

    .line 57
    :cond_7
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->snapshot(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    monitor-exit p0

    return-object p1

    .line 39
    :cond_8
    :try_start_7
    const-string p2, "\u65f6\u95f4\u8303\u56f4\uff1a0\u201399 \u5c0f\u65f6\u30010\u201359 \u5206\u949f"

    invoke-static {p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->configure$rejected(Landroid/content/Context;Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_8
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    throw p1
.end method

.method public final declared-synchronized expireExitTicket(Landroid/content/Context;)V
    .locals 3

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 126
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->load(Landroid/content/Context;)V

    .line 127
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitTicket:Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;->expiredRun()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 128
    :try_start_1
    sput v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitOwnerPid:I

    .line 129
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->clock:Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;

    const-string v2, "\u52a9\u624b\u5df2\u91ca\u653e\uff0c\u96c0\u9b42\u672a\u786e\u8ba4\u9000\u51fa\uff0c\u8bf7\u624b\u52a8\u9000\u51fa\u6e38\u620f"

    invoke-virtual {v1, p1, v0, v2}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->finish(Ljava/lang/String;ZLjava/lang/String;)Z

    .line 130
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitCompleted:Lkotlin/jvm/functions/Function0;

    const/4 v0, 0x0

    .line 131
    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitCompleted:Lkotlin/jvm/functions/Function0;

    if-eqz p1, :cond_1

    .line 132
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 133
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final declared-synchronized heartbeat(Landroid/content/Context;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 5

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "command"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->load(Landroid/content/Context;)V

    .line 62
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->clock:Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->snapshot()Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object v0

    .line 63
    const-string v1, "timedLockId"

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->activeId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 64
    const-string v1, "timedLockRemainingMs"

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getRemainingMs()J

    move-result-wide v2

    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p1

    .line 65
    const-string v1, "timedLockDue"

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getPhase()Ljava/lang/String;

    move-result-object v2

    const-string v3, "waiting"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getPhase()Ljava/lang/String;

    move-result-object v2

    const-string v4, "executing"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v3

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    :goto_1
    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 66
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getPhase()Ljava/lang/String;

    move-result-object p1

    const-string v1, "waiting"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getPhase()Ljava/lang/String;

    move-result-object p1

    const-string v0, "executing"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    const-string p1, "autoRematch"

    invoke-virtual {p2, p1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    :cond_3
    monitor-exit p0

    return-object p2

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized isExecuting()Z
    .locals 2

    monitor-enter p0

    .line 137
    :try_start_0
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->clock:Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->snapshot()Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getPhase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "executing"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final declared-synchronized pendingExitId(Landroid/content/Context;I)Ljava/lang/String;
    .locals 1

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->load(Landroid/content/Context;)V

    .line 107
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->expireExitTicket(Landroid/content/Context;)V

    .line 108
    sget p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitOwnerPid:I

    if-ne p2, p1, :cond_0

    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitTicket:Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;->peek()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized prepareExit(Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)Z"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "id"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onComplete"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 98
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->load(Landroid/content/Context;)V

    .line 99
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->clock:Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->snapshot()Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getPhase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "executing"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->activeId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 100
    :cond_0
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitTicket:Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2, v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;->issue(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    sput-object p3, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->exitCompleted:Lkotlin/jvm/functions/Function0;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    .line 99
    :cond_1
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

.method public final putBundle(Landroid/content/Context;Landroid/os/Bundle;Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;)Landroid/os/Bundle;
    .locals 2

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "bundle"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "value"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 141
    const-string p0, "timedLockHours"

    invoke-virtual {p3}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getHours()I

    move-result p1

    invoke-virtual {p2, p0, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 142
    const-string p0, "timedLockMinutes"

    invoke-virtual {p3}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getMinutes()I

    move-result p1

    invoke-virtual {p2, p0, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 143
    const-string p0, "timedLockEnabled"

    invoke-virtual {p3}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getEnabled()Z

    move-result p1

    invoke-virtual {p2, p0, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 144
    const-string p0, "timedLockPhase"

    invoke-virtual {p3}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getPhase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    const-string p0, "timedLockRemainingMs"

    invoke-virtual {p3}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getRemainingMs()J

    move-result-wide v0

    invoke-virtual {p2, p0, v0, v1}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 146
    const-string p0, "timedLockMessage"

    invoke-virtual {p3}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    const-string p0, "timedLockAvailable"

    invoke-virtual {p3}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getAvailable()Z

    move-result p1

    invoke-virtual {p2, p0, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 148
    const-string p0, "timedLockAccess"

    invoke-virtual {p3}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getAccess()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2
.end method

.method public final declared-synchronized serviceStopped()V
    .locals 1

    monitor-enter p0

    .line 135
    :try_start_0
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->clock:Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->stopWithService()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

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

.method public final declared-synchronized snapshot(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;
    .locals 12

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->load(Landroid/content/Context;)V

    .line 28
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->expireExitTicket(Landroid/content/Context;)V

    .line 29
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->clock:Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;->snapshot()Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object v0

    .line 30
    const-string v9, "\u65e0\u9700\u989d\u5916\u6743\u9650 \u00b7 \u9000\u51fa\u540e\u7b49\u5f85\u7cfb\u7edf\u81ea\u52a8\u606f\u5c4f"

    const/16 v10, 0x3f

    const/4 v11, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    .line 29
    invoke-static/range {v0 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;IIZLjava/lang/String;JLjava/lang/String;ZLjava/lang/String;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
