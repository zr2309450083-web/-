.class public final Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;
.super Ljava/lang/Object;
.source "HostLeaseGuard.java"


# instance fields
.field private generation:J

.field private owner:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 4

    const/4 v0, 0x0

    .line 11
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;->owner:Ljava/lang/Object;

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;->generation:J

    return-void
.end method

.method public matches(Ljava/lang/Object;J)Z
    .locals 1

    .line 9
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;->owner:Ljava/lang/Object;

    if-eqz v0, :cond_0

    if-ne v0, p1, :cond_0

    iget-wide p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;->generation:J

    cmp-long p0, p0, p2

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public replace(Ljava/lang/Object;)J
    .locals 4

    .line 7
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;->owner:Ljava/lang/Object;

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;->generation:J

    return-wide v0
.end method
