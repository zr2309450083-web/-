.class public final Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;
.super Ljava/lang/Object;
.source "AssistantDisplayMode.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0017\u0008\u0087\u0008\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0008\u0010\u0008\u001a\u0004\u0018\u00010\t\u0012\u0006\u0010\n\u001a\u00020\t\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0007H\u00c6\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\tH\u00c6\u0003J\t\u0010\u001a\u001a\u00020\tH\u00c6\u0003J=\u0010\u001b\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\tH\u00c6\u0001J\u0013\u0010\u001c\u001a\u00020\u00072\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001e\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u001f\u001a\u00020\tH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0013\u0010\u0008\u001a\u0004\u0018\u00010\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\n\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0014\u00a8\u0006 "
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;",
        "",
        "mode",
        "Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;",
        "source",
        "",
        "overlayReady",
        "",
        "overlayError",
        "",
        "nonce",
        "<init>",
        "(Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;IZLjava/lang/String;Ljava/lang/String;)V",
        "getMode",
        "()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;",
        "getSource",
        "()I",
        "getOverlayReady",
        "()Z",
        "getOverlayError",
        "()Ljava/lang/String;",
        "getNonce",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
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
.field private final mode:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

.field private final nonce:Ljava/lang/String;

.field private final overlayError:Ljava/lang/String;

.field private final overlayReady:Z

.field private final source:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;IZLjava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "mode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "nonce"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 177
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->mode:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    .line 178
    iput p2, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->source:I

    .line 179
    iput-boolean p3, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->overlayReady:Z

    .line 180
    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->overlayError:Ljava/lang/String;

    .line 181
    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->nonce:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;IZLjava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->mode:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget p2, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->source:I

    :cond_1
    move p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-boolean p3, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->overlayReady:Z

    :cond_2
    move v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->overlayError:Ljava/lang/String;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->nonce:Ljava/lang/String;

    :cond_4
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move p4, p7

    move p5, v0

    move-object p6, v1

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->copy(Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;IZLjava/lang/String;Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->mode:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    return-object p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->source:I

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->overlayReady:Z

    return p0
.end method

.method public final component4()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->overlayError:Ljava/lang/String;

    return-object p0
.end method

.method public final component5()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->nonce:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;IZLjava/lang/String;Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;
    .locals 6

    const-string p0, "mode"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "nonce"

    invoke-static {p5, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;IZLjava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->mode:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->mode:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->source:I

    iget v3, p1, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->source:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->overlayReady:Z

    iget-boolean v3, p1, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->overlayReady:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->overlayError:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->overlayError:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->nonce:Ljava/lang/String;

    iget-object p1, p1, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->nonce:Ljava/lang/String;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getMode()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;
    .locals 0

    .line 177
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->mode:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    return-object p0
.end method

.method public final getNonce()Ljava/lang/String;
    .locals 0

    .line 181
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->nonce:Ljava/lang/String;

    return-object p0
.end method

.method public final getOverlayError()Ljava/lang/String;
    .locals 0

    .line 180
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->overlayError:Ljava/lang/String;

    return-object p0
.end method

.method public final getOverlayReady()Z
    .locals 0

    .line 179
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->overlayReady:Z

    return p0
.end method

.method public final getSource()I
    .locals 0

    .line 178
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->source:I

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->mode:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->source:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->overlayReady:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->overlayError:Ljava/lang/String;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->nonce:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->mode:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->source:I

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->overlayReady:Z

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->overlayError:Ljava/lang/String;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->nonce:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Snapshot(mode="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", source="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", overlayReady="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", overlayError="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", nonce="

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
