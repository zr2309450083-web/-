.class public final Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;
.super Ljava/lang/Object;
.source "ModuleEmbedding.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0014\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0081\u0008\u0018\u00002\u00020\u0001B9\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\t\u0010\u0018\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\u000bH\u00c6\u0003JE\u0010\u001e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\u00032\u0008\u0008\u0002\u0010\n\u001a\u00020\u000bH\u00c6\u0001J\u0013\u0010\u001f\u001a\u00020 2\u0008\u0010!\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\"\u001a\u00020#H\u00d6\u0001J\t\u0010$\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u000fR\u0011\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u000fR\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017\u00a8\u0006%"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;",
        "",
        "packageName",
        "",
        "file",
        "Ljava/io/File;",
        "bytes",
        "",
        "sha256",
        "moduleVersion",
        "mode",
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;",
        "<init>",
        "(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;)V",
        "getPackageName",
        "()Ljava/lang/String;",
        "getFile",
        "()Ljava/io/File;",
        "getBytes",
        "()J",
        "getSha256",
        "getModuleVersion",
        "getMode",
        "()Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
        "equals",
        "",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final bytes:J

.field private final file:Ljava/io/File;

.field private final mode:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

.field private final moduleVersion:Ljava/lang/String;

.field private final packageName:Ljava/lang/String;

.field private final sha256:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;)V
    .locals 1

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sha256"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "moduleVersion"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mode"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->packageName:Ljava/lang/String;

    .line 73
    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->file:Ljava/io/File;

    .line 74
    iput-wide p3, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->bytes:J

    .line 75
    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->sha256:Ljava/lang/String;

    .line 76
    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->moduleVersion:Ljava/lang/String;

    .line 77
    iput-object p7, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->mode:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 9

    and-int/lit8 v0, p8, 0x20

    if-eqz v0, :cond_0

    .line 77
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;->EMBED:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    move-object v8, v0

    goto :goto_0

    :cond_0
    move-object/from16 v8, p7

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-object v6, p5

    move-object v7, p6

    .line 71
    invoke-direct/range {v1 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;-><init>(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Ljava/lang/String;Ljava/io/File;JLjava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;
    .locals 5

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->packageName:Ljava/lang/String;

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->file:Ljava/io/File;

    :cond_1
    move-object p9, p2

    and-int/lit8 p2, p8, 0x4

    if-eqz p2, :cond_2

    iget-wide p3, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->bytes:J

    :cond_2
    move-wide v0, p3

    and-int/lit8 p2, p8, 0x8

    if-eqz p2, :cond_3

    iget-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->sha256:Ljava/lang/String;

    :cond_3
    move-object v2, p5

    and-int/lit8 p2, p8, 0x10

    if-eqz p2, :cond_4

    iget-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->moduleVersion:Ljava/lang/String;

    :cond_4
    move-object v3, p6

    and-int/lit8 p2, p8, 0x20

    if-eqz p2, :cond_5

    iget-object p7, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->mode:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    :cond_5
    move-object v4, p7

    move-object p2, p0

    move-object p3, p1

    move-object p4, p9

    move-wide p5, v0

    move-object p7, v2

    move-object p8, v3

    move-object p9, v4

    invoke-virtual/range {p2 .. p9}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->copy(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->file:Ljava/io/File;

    return-object p0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->bytes:J

    return-wide v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->sha256:Ljava/lang/String;

    return-object p0
.end method

.method public final component5()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->moduleVersion:Ljava/lang/String;

    return-object p0
.end method

.method public final component6()Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->mode:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;
    .locals 8

    const-string p0, "packageName"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "file"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "sha256"

    invoke-static {p5, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "moduleVersion"

    invoke-static {p6, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "mode"

    invoke-static {p7, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    move-object v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;-><init>(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->packageName:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->packageName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->file:Ljava/io/File;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->file:Ljava/io/File;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->bytes:J

    iget-wide v5, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->bytes:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->sha256:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->sha256:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->moduleVersion:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->moduleVersion:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->mode:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    iget-object p1, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->mode:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    if-eq p0, p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getBytes()J
    .locals 2

    .line 74
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->bytes:J

    return-wide v0
.end method

.method public final getFile()Ljava/io/File;
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->file:Ljava/io/File;

    return-object p0
.end method

.method public final getMode()Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->mode:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    return-object p0
.end method

.method public final getModuleVersion()Ljava/lang/String;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->moduleVersion:Ljava/lang/String;

    return-object p0
.end method

.method public final getPackageName()Ljava/lang/String;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public final getSha256()Ljava/lang/String;
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->sha256:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->packageName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->bytes:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->sha256:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->moduleVersion:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->mode:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->packageName:Ljava/lang/String;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->file:Ljava/io/File;

    iget-wide v2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->bytes:J

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->sha256:Ljava/lang/String;

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->moduleVersion:Ljava/lang/String;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->mode:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "EmbeddedArtifact(packageName="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", file="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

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

    const-string v1, ", moduleVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mode="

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
