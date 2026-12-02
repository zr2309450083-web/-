.class public final Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;
.super Ljava/lang/Object;
.source "TileBadgeOverlay.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ButtonHint"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0081\u0008\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\tH\u00c6\u0003J;\u0010\u0019\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\tH\u00c6\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001d\u001a\u00020\tH\u00d6\u0001J\t\u0010\u001e\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\rR\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;",
        "",
        "kind",
        "",
        "key",
        "weight",
        "",
        "displayName",
        "rank",
        "",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;I)V",
        "getKind",
        "()Ljava/lang/String;",
        "getKey",
        "getWeight",
        "()D",
        "getDisplayName",
        "getRank",
        "()I",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "",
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
.field private final displayName:Ljava/lang/String;

.field private final key:Ljava/lang/String;

.field private final kind:Ljava/lang/String;

.field private final rank:I

.field private final weight:D


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;I)V
    .locals 1

    const-string v0, "kind"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayName"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 653
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 654
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->kind:Ljava/lang/String;

    .line 655
    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->key:Ljava/lang/String;

    .line 656
    iput-wide p3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->weight:D

    .line 657
    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->displayName:Ljava/lang/String;

    .line 658
    iput p6, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->rank:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 7

    and-int/lit8 p7, p7, 0x10

    if-eqz p7, :cond_0

    const/4 p6, 0x0

    :cond_0
    move v6, p6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    .line 653
    invoke-direct/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;-><init>(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;I)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;IILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->kind:Ljava/lang/String;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->key:Ljava/lang/String;

    :cond_1
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-wide p3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->weight:D

    :cond_2
    move-wide v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->displayName:Ljava/lang/String;

    :cond_3
    move-object v2, p5

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget p6, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->rank:I

    :cond_4
    move v3, p6

    move-object p2, p0

    move-object p3, p1

    move-object p4, p8

    move-wide p5, v0

    move-object p7, v2

    move p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->copy(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;I)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->kind:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->key:Ljava/lang/String;

    return-object p0
.end method

.method public final component3()D
    .locals 2

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->weight:D

    return-wide v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->displayName:Ljava/lang/String;

    return-object p0
.end method

.method public final component5()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->rank:I

    return p0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;I)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;
    .locals 7

    const-string p0, "kind"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "key"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "displayName"

    invoke-static {p5, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;-><init>(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;I)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->kind:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->kind:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->key:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->key:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->weight:D

    iget-wide v5, p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->weight:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->displayName:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->displayName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->rank:I

    iget p1, p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->rank:I

    if-eq p0, p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getDisplayName()Ljava/lang/String;
    .locals 0

    .line 657
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->displayName:Ljava/lang/String;

    return-object p0
.end method

.method public final getKey()Ljava/lang/String;
    .locals 0

    .line 655
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->key:Ljava/lang/String;

    return-object p0
.end method

.method public final getKind()Ljava/lang/String;
    .locals 0

    .line 654
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->kind:Ljava/lang/String;

    return-object p0
.end method

.method public final getRank()I
    .locals 0

    .line 658
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->rank:I

    return p0
.end method

.method public final getWeight()D
    .locals 2

    .line 656
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->weight:D

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->kind:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->key:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->weight:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->displayName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->rank:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->kind:Ljava/lang/String;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->key:Ljava/lang/String;

    iget-wide v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->weight:D

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->displayName:Ljava/lang/String;

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->rank:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "ButtonHint(kind="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", key="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", weight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", displayName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", rank="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
