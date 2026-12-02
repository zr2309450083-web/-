.class public final Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;
.super Ljava/lang/Object;
.source "HostClients.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHostClients.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HostClients.kt\ncom/yefeng/majmax/hookprobe/manager/HostCaptureLease\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,102:1\n1#2:103\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0005\u0008\u0001\u0018\u00002\u00020\u0001:\u0001\u001aB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u0010\n\u001a\u00020\u000bJ\u0006\u0010\u000c\u001a\u00020\rJ\u0006\u0010\u000e\u001a\u00020\u000fJ\u0006\u0010\u0010\u001a\u00020\rJ\u001d\u0010\u0011\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0012\u001a\u00020\u00072\u0006\u0010\u0013\u001a\u00020\t\u00a2\u0006\u0002\u0010\u0014J\u000e\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0005J\u0016\u0010\u0018\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u00052\u0006\u0010\u0013\u001a\u00020\tJ\u0008\u0010\u0019\u001a\u00020\u0007H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;",
        "",
        "<init>",
        "()V",
        "generation",
        "",
        "token",
        "",
        "connection",
        "Ljava/io/Closeable;",
        "geometryRevision",
        "",
        "resyncGeometry",
        "",
        "snapshot",
        "Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;",
        "rotate",
        "attach",
        "candidate",
        "socket",
        "([BLjava/io/Closeable;)Ljava/lang/Long;",
        "current",
        "",
        "stamp",
        "release",
        "freshToken",
        "Snapshot",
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
.field private connection:Ljava/io/Closeable;

.field private generation:J

.field private geometryRevision:Ljava/lang/String;

.field private token:[B


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->freshToken()[B

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->token:[B

    .line 74
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->geometryRevision:Ljava/lang/String;

    return-void
.end method

.method private final freshToken()[B
    .locals 1

    const/16 p0, 0x20

    .line 100
    new-array p0, p0, [B

    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v0, p0}, Ljava/security/SecureRandom;->nextBytes([B)V

    return-object p0
.end method


# virtual methods
.method public final declared-synchronized attach([BLjava/io/Closeable;)Ljava/lang/Long;
    .locals 1

    monitor-enter p0

    :try_start_0
    const-string v0, "candidate"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "socket"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->connection:Ljava/io/Closeable;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->token:[B

    invoke-static {v0, p1}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 91
    :cond_0
    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->connection:Ljava/io/Closeable;

    .line 92
    iget-wide p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->generation:J

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 90
    :cond_1
    :goto_0
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized current(J)Z
    .locals 2

    monitor-enter p0

    .line 94
    :try_start_0
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->generation:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long p1, v0, p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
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

.method public final declared-synchronized geometryRevision()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    .line 77
    :try_start_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->geometryRevision:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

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

.method public final declared-synchronized release(JLjava/io/Closeable;)Z
    .locals 2

    monitor-enter p0

    :try_start_0
    const-string v0, "socket"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->generation:J

    cmp-long p1, v0, p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->connection:Ljava/io/Closeable;

    if-eq p1, p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 97
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->connection:Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    .line 96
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

.method public final declared-synchronized resyncGeometry()V
    .locals 1

    monitor-enter p0

    .line 78
    :try_start_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->geometryRevision:Ljava/lang/String;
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

.method public final declared-synchronized rotate()V
    .locals 4

    monitor-enter p0

    .line 82
    :try_start_0
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->generation:J

    .line 83
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->resyncGeometry()V

    .line 84
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->freshToken()[B

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->token:[B

    .line 85
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->connection:Ljava/io/Closeable;

    const/4 v1, 0x0

    .line 86
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->connection:Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 87
    :try_start_1
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_0
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_2
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 88
    :goto_0
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method public final declared-synchronized snapshot()Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;
    .locals 5

    monitor-enter p0

    .line 80
    :try_start_0
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->generation:J

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->token:[B

    array-length v4, v3

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v3

    const-string v4, "copyOf(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;-><init>(J[B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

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
