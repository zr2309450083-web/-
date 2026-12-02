.class public final Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;
.super Ljava/lang/Object;
.source "EmbeddingInstaller.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0017\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0081\u0008\u0018\u00002\u00020\u0001BI\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\u0005\u0012\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0005H\u00c6\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0005H\u00c6\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003JK\u0010\u001c\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\u00052\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u001d\u001a\u00020\u00052\u0008\u0010\u001e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001f\u001a\u00020 H\u00d6\u0001J\t\u0010!\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\t\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0010R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u000e\u00a8\u0006\""
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;",
        "",
        "packageName",
        "",
        "preparing",
        "",
        "waiting",
        "confirmation",
        "Landroid/content/Intent;",
        "installed",
        "error",
        "<init>",
        "(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;)V",
        "getPackageName",
        "()Ljava/lang/String;",
        "getPreparing",
        "()Z",
        "getWaiting",
        "getConfirmation",
        "()Landroid/content/Intent;",
        "getInstalled",
        "getError",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final confirmation:Landroid/content/Intent;

.field private final error:Ljava/lang/String;

.field private final installed:Z

.field private final packageName:Ljava/lang/String;

.field private final preparing:Z

.field private final waiting:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 9

    const/16 v7, 0x3f

    const/4 v8, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;-><init>(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->packageName:Ljava/lang/String;

    .line 23
    iput-boolean p2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->preparing:Z

    .line 24
    iput-boolean p3, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->waiting:Z

    .line 25
    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->confirmation:Landroid/content/Intent;

    .line 26
    iput-boolean p5, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->installed:Z

    .line 27
    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->error:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 2

    and-int/lit8 p8, p7, 0x1

    const/4 v0, 0x0

    if-eqz p8, :cond_0

    move-object p1, v0

    :cond_0
    and-int/lit8 p8, p7, 0x2

    const/4 v1, 0x0

    if-eqz p8, :cond_1

    move p2, v1

    :cond_1
    and-int/lit8 p8, p7, 0x4

    if-eqz p8, :cond_2

    move p3, v1

    :cond_2
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_3

    move-object p4, v0

    :cond_3
    and-int/lit8 p8, p7, 0x10

    if-eqz p8, :cond_4

    move p5, v1

    :cond_4
    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_5

    move-object p6, v0

    .line 21
    :cond_5
    invoke-direct/range {p0 .. p6}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;-><init>(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->packageName:Ljava/lang/String;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-boolean p2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->preparing:Z

    :cond_1
    move p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-boolean p3, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->waiting:Z

    :cond_2
    move v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->confirmation:Landroid/content/Intent;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget-boolean p5, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->installed:Z

    :cond_4
    move v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->error:Ljava/lang/String;

    :cond_5
    move-object v3, p6

    move-object p2, p0

    move-object p3, p1

    move p4, p8

    move p5, v0

    move-object p6, v1

    move p7, v2

    move-object p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->copy(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->preparing:Z

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->waiting:Z

    return p0
.end method

.method public final component4()Landroid/content/Intent;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->confirmation:Landroid/content/Intent;

    return-object p0
.end method

.method public final component5()Z
    .locals 0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->installed:Z

    return p0
.end method

.method public final component6()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->error:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;
    .locals 7

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;-><init>(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->packageName:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->packageName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->preparing:Z

    iget-boolean v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->preparing:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->waiting:Z

    iget-boolean v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->waiting:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->confirmation:Landroid/content/Intent;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->confirmation:Landroid/content/Intent;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->installed:Z

    iget-boolean v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->installed:Z

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->error:Ljava/lang/String;

    iget-object p1, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->error:Ljava/lang/String;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getConfirmation()Landroid/content/Intent;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->confirmation:Landroid/content/Intent;

    return-object p0
.end method

.method public final getError()Ljava/lang/String;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->error:Ljava/lang/String;

    return-object p0
.end method

.method public final getInstalled()Z
    .locals 0

    .line 26
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->installed:Z

    return p0
.end method

.method public final getPackageName()Ljava/lang/String;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public final getPreparing()Z
    .locals 0

    .line 23
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->preparing:Z

    return p0
.end method

.method public final getWaiting()Z
    .locals 0

    .line 24
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->waiting:Z

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->packageName:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->preparing:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->waiting:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->confirmation:Landroid/content/Intent;

    if-nez v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Landroid/content/Intent;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->installed:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->error:Ljava/lang/String;

    if-nez p0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_2
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->packageName:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->preparing:Z

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->waiting:Z

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->confirmation:Landroid/content/Intent;

    iget-boolean v4, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->installed:Z

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->error:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "EmbeddingInstallState(packageName="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", preparing="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", waiting="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", confirmation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", installed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", error="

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
