.class public final Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;
.super Ljava/lang/Object;
.source "TileBadgeOverlay.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "HookedTile"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0010\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0081\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0008H\u00c6\u0003J1\u0010\u0015\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008H\u00c6\u0001J\u0013\u0010\u0016\u001a\u00020\u00082\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0019H\u00d6\u0001J\t\u0010\u001a\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0010\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;",
        "",
        "tile",
        "",
        "normX",
        "",
        "normY",
        "isLast",
        "",
        "<init>",
        "(Ljava/lang/String;DDZ)V",
        "getTile",
        "()Ljava/lang/String;",
        "getNormX",
        "()D",
        "getNormY",
        "()Z",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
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
.field private final isLast:Z

.field private final normX:D

.field private final normY:D

.field private final tile:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;DDZ)V
    .locals 1

    const-string v0, "tile"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 631
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 632
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->tile:Ljava/lang/String;

    .line 633
    iput-wide p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->normX:D

    .line 634
    iput-wide p4, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->normY:D

    .line 635
    iput-boolean p6, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->isLast:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;Ljava/lang/String;DDZILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->tile:Ljava/lang/String;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-wide p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->normX:D

    :cond_1
    move-wide v0, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-wide p4, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->normY:D

    :cond_2
    move-wide v2, p4

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-boolean p6, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->isLast:Z

    :cond_3
    move p8, p6

    move-object p2, p0

    move-object p3, p1

    move-wide p4, v0

    move-wide p6, v2

    invoke-virtual/range {p2 .. p8}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->copy(Ljava/lang/String;DDZ)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->tile:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()D
    .locals 2

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->normX:D

    return-wide v0
.end method

.method public final component3()D
    .locals 2

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->normY:D

    return-wide v0
.end method

.method public final component4()Z
    .locals 0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->isLast:Z

    return p0
.end method

.method public final copy(Ljava/lang/String;DDZ)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;
    .locals 7

    const-string p0, "tile"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;-><init>(Ljava/lang/String;DDZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->tile:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->tile:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->normX:D

    iget-wide v5, p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->normX:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->normY:D

    iget-wide v5, p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->normY:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->isLast:Z

    iget-boolean p1, p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->isLast:Z

    if-eq p0, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getNormX()D
    .locals 2

    .line 633
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->normX:D

    return-wide v0
.end method

.method public final getNormY()D
    .locals 2

    .line 634
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->normY:D

    return-wide v0
.end method

.method public final getTile()Ljava/lang/String;
    .locals 0

    .line 632
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->tile:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->tile:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->normX:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->normY:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->isLast:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public final isLast()Z
    .locals 0

    .line 635
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->isLast:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->tile:Ljava/lang/String;

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->normX:D

    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->normY:D

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->isLast:Z

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "HookedTile(tile="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", normX="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", normY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isLast="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
