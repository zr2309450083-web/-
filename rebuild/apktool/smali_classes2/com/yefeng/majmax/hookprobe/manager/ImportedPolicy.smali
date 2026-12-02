.class public final Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;
.super Ljava/lang/Object;
.source "OnnxModelStore.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0013\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0081\u0008\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0005H\u00c6\u0003J;\u0010\u0019\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00052\u0008\u0008\u0002\u0010\t\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001d\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001e\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u000fR\u0011\u0010\t\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u000f\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;",
        "",
        "players",
        "",
        "name",
        "",
        "bytes",
        "",
        "sha256",
        "format",
        "<init>",
        "(ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)V",
        "getPlayers",
        "()I",
        "getName",
        "()Ljava/lang/String;",
        "getBytes",
        "()J",
        "getSha256",
        "getFormat",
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
.field private final bytes:J

.field private final format:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final players:I

.field private final sha256:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sha256"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "format"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->players:I

    .line 20
    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->name:Ljava/lang/String;

    .line 21
    iput-wide p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->bytes:J

    .line 22
    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->sha256:Ljava/lang/String;

    .line 23
    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->format:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 7

    and-int/lit8 p7, p7, 0x10

    if-eqz p7, :cond_0

    .line 23
    const-string p6, "akagi-onnx"

    :cond_0
    move-object v6, p6

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    .line 18
    invoke-direct/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;-><init>(ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->players:I

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->name:Ljava/lang/String;

    :cond_1
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-wide p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->bytes:J

    :cond_2
    move-wide v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->sha256:Ljava/lang/String;

    :cond_3
    move-object v2, p5

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->format:Ljava/lang/String;

    :cond_4
    move-object v3, p6

    move-object p2, p0

    move p3, p1

    move-object p4, p8

    move-wide p5, v0

    move-object p7, v2

    move-object p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->copy(ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->players:I

    return p0
.end method

.method public final component2()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->bytes:J

    return-wide v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->sha256:Ljava/lang/String;

    return-object p0
.end method

.method public final component5()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->format:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;
    .locals 7

    const-string p0, "name"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "sha256"

    invoke-static {p5, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "format"

    invoke-static {p6, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;-><init>(ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->players:I

    iget v3, p1, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->players:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->bytes:J

    iget-wide v5, p1, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->bytes:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->sha256:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->sha256:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->format:Ljava/lang/String;

    iget-object p1, p1, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->format:Ljava/lang/String;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getBytes()J
    .locals 2

    .line 21
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->bytes:J

    return-wide v0
.end method

.method public final getFormat()Ljava/lang/String;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->format:Ljava/lang/String;

    return-object p0
.end method

.method public final getName()Ljava/lang/String;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final getPlayers()I
    .locals 0

    .line 19
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->players:I

    return p0
.end method

.method public final getSha256()Ljava/lang/String;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->sha256:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->players:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->bytes:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->sha256:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->format:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->players:I

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->name:Ljava/lang/String;

    iget-wide v2, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->bytes:J

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->sha256:Ljava/lang/String;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->format:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "ImportedPolicy(players="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", name="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sha256="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", format="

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
