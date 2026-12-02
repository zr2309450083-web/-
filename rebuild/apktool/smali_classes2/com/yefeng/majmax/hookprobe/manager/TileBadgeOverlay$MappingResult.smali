.class public final Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;
.super Ljava/lang/Object;
.source "TileBadgeOverlay.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "MappingResult"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0081\u0008\u0018\u00002\u00020\u0001B%\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u000b\u0010\u000e\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J-\u0010\u0011\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001J\t\u0010\u0017\u001a\u00020\u0018H\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\n\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;",
        "",
        "mapping",
        "Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;",
        "failure",
        "Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;",
        "attempted",
        "<init>",
        "(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)V",
        "getMapping",
        "()Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;",
        "getFailure",
        "()Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;",
        "getAttempted",
        "component1",
        "component2",
        "component3",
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
.field public static final $stable:I


# instance fields
.field private final attempted:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

.field private final failure:Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;

.field private final mapping:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)V
    .locals 0

    .line 618
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 619
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->mapping:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    .line 620
    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->failure:Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;

    .line 622
    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->attempted:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->mapping:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->failure:Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->attempted:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->copy(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->mapping:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    return-object p0
.end method

.method public final component2()Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->failure:Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;

    return-object p0
.end method

.method public final component3()Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->attempted:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    return-object p0
.end method

.method public final copy(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;
    .locals 0

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;

    invoke-direct {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;-><init>(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->mapping:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->mapping:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->failure:Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->failure:Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->attempted:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    iget-object p1, p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->attempted:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getAttempted()Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;
    .locals 0

    .line 622
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->attempted:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    return-object p0
.end method

.method public final getFailure()Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;
    .locals 0

    .line 620
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->failure:Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;

    return-object p0
.end method

.method public final getMapping()Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;
    .locals 0

    .line 619
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->mapping:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->mapping:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->failure:Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;

    if-nez v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->attempted:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    if-nez p0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->hashCode()I

    move-result v1

    :goto_2
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->mapping:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->failure:Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->attempted:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MappingResult(mapping="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", failure="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", attempted="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
