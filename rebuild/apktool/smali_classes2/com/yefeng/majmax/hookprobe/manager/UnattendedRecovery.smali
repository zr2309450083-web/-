.class public final Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;
.super Ljava/lang/Object;
.source "UnattendedRecovery.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nUnattendedRecovery.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UnattendedRecovery.kt\ncom/yefeng/majmax/hookprobe/manager/UnattendedRecovery\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,21:1\n1#2:22\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0001\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001e\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\u0005R\u0012\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0006R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;",
        "",
        "<init>",
        "()V",
        "disconnectedAt",
        "",
        "Ljava/lang/Long;",
        "nextAttempt",
        "failures",
        "",
        "shouldLaunch",
        "",
        "enabled",
        "connected",
        "now",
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
.field public static final $stable:I = 0x8


# instance fields
.field private disconnectedAt:Ljava/lang/Long;

.field private failures:I

.field private nextAttempt:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final shouldLaunch(ZZJ)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    if-eqz p2, :cond_0

    goto :goto_2

    .line 14
    :cond_0
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;->disconnectedAt:Ljava/lang/Long;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    goto :goto_0

    :cond_1
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;->disconnectedAt:Ljava/lang/Long;

    move-wide p1, p3

    :goto_0
    sub-long p1, p3, p1

    const-wide/16 v1, 0x2710

    cmp-long p1, p1, v1

    if-ltz p1, :cond_3

    .line 15
    iget-wide p1, p0, Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;->nextAttempt:J

    cmp-long p1, p3, p1

    if-gez p1, :cond_2

    goto :goto_1

    .line 16
    :cond_2
    iget p1, p0, Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;->failures:I

    const/4 p2, 0x2

    invoke-static {p1, p2}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p1

    const-wide/16 v0, 0x7530

    shl-long p1, v0, p1

    add-long/2addr p3, p1

    iput-wide p3, p0, Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;->nextAttempt:J

    .line 17
    iget p1, p0, Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;->failures:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;->failures:I

    return p2

    :cond_3
    :goto_1
    return v0

    :cond_4
    :goto_2
    const/4 p1, 0x0

    .line 11
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;->disconnectedAt:Ljava/lang/Long;

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;->nextAttempt:J

    iput v0, p0, Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;->failures:I

    return v0
.end method
