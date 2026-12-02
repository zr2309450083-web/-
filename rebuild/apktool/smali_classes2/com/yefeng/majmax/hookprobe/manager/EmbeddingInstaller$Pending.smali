.class final Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;
.super Ljava/lang/Object;
.source "EmbeddingInstaller.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Pending"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u000c\u0008\u0082\u0008\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0018\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\tH\u00c6\u0003J1\u0010\u001c\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\tH\u00c6\u0001J\u0013\u0010\u001d\u001a\u00020\t2\u0008\u0010\u001e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001f\u001a\u00020\u0003H\u00d6\u0001J\t\u0010 \u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0014\u001a\u00020\u00158F\u00a2\u0006\u0006\u001a\u0004\u0008\u0016\u0010\u0017\u00a8\u0006!"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;",
        "",
        "session",
        "",
        "token",
        "",
        "artifact",
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;",
        "success",
        "",
        "<init>",
        "(ILjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Z)V",
        "getSession",
        "()I",
        "getToken",
        "()Ljava/lang/String;",
        "getArtifact",
        "()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;",
        "getSuccess",
        "()Z",
        "uri",
        "Landroid/net/Uri;",
        "getUri",
        "()Landroid/net/Uri;",
        "component1",
        "component2",
        "component3",
        "component4",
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


# instance fields
.field private final artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

.field private final session:I

.field private final success:Z

.field private final token:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Z)V
    .locals 1

    const-string v0, "token"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "artifact"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->session:I

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->token:Ljava/lang/String;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    iput-boolean p4, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->success:Z

    return-void
.end method

.method public synthetic constructor <init>(ILjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    .line 40
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;-><init>(ILjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Z)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;ILjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;ZILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget p1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->session:I

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->token:Ljava/lang/String;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-boolean p4, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->success:Z

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->copy(ILjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Z)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->session:I

    return p0
.end method

.method public final component2()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->token:Ljava/lang/String;

    return-object p0
.end method

.method public final component3()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    return-object p0
.end method

.method public final component4()Z
    .locals 0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->success:Z

    return p0
.end method

.method public final copy(ILjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Z)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;
    .locals 0

    const-string p0, "token"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "artifact"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;-><init>(ILjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Z)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->session:I

    iget v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->session:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->token:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->token:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->success:Z

    iget-boolean p1, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->success:Z

    if-eq p0, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getArtifact()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    return-object p0
.end method

.method public final getSession()I
    .locals 0

    .line 40
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->session:I

    return p0
.end method

.method public final getSuccess()Z
    .locals 0

    .line 40
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->success:Z

    return p0
.end method

.method public final getToken()Ljava/lang/String;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->token:Ljava/lang/String;

    return-object p0
.end method

.method public final getUri()Landroid/net/Uri;
    .locals 3

    .line 41
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->session:I

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->token:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "majsoul-max://embedding-install/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    const-string v0, "parse(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->session:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->token:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->success:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->session:I

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->token:Ljava/lang/String;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->success:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Pending(session="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", token="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", artifact="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", success="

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
