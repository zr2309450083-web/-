.class public final Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;
.super Ljava/lang/Object;
.source "HostClients.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\r\u001a\u00020\u0005H\u00c6\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;",
        "",
        "generation",
        "",
        "token",
        "",
        "<init>",
        "(J[B)V",
        "getGeneration",
        "()J",
        "getToken",
        "()[B",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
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
.field private final generation:J

.field private final token:[B


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(J[B)V
    .locals 1

    const-string v0, "token"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->generation:J

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->token:[B

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;J[BILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-wide p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->generation:J

    :cond_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_1

    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->token:[B

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->copy(J[B)Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->generation:J

    return-wide v0
.end method

.method public final component2()[B
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->token:[B

    return-object p0
.end method

.method public final copy(J[B)Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;
    .locals 0

    const-string p0, "token"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;

    invoke-direct {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;-><init>(J[B)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;

    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->generation:J

    iget-wide v5, p1, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->generation:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->token:[B

    iget-object p1, p1, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->token:[B

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getGeneration()J
    .locals 2

    .line 70
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->generation:J

    return-wide v0
.end method

.method public final getToken()[B
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->token:[B

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->generation:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->token:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->generation:J

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->token:[B

    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Snapshot(generation="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", token="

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
