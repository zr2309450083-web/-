.class final Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;
.super Ljava/lang/Object;
.source "MainActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B#\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J)\u0010\u0011\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0012\u001a\u00020\u00032\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001J\t\u0010\u0016\u001a\u00020\u0017H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\n\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;",
        "",
        "diagnosticAvailable",
        "",
        "lastEvent",
        "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
        "loading",
        "<init>",
        "(ZLcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;Z)V",
        "getDiagnosticAvailable",
        "()Z",
        "getLastEvent",
        "()Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
        "getLoading",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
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


# instance fields
.field private final diagnosticAvailable:Z

.field private final lastEvent:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

.field private final loading:Z


# direct methods
.method public constructor <init>(ZLcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;Z)V
    .locals 0

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->diagnosticAvailable:Z

    .line 169
    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->lastEvent:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    .line 170
    iput-boolean p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->loading:Z

    return-void
.end method

.method public synthetic constructor <init>(ZLcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 167
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;-><init>(ZLcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;Z)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;ZLcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;ZILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->diagnosticAvailable:Z

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->lastEvent:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-boolean p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->loading:Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->copy(ZLcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;Z)Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->diagnosticAvailable:Z

    return p0
.end method

.method public final component2()Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->lastEvent:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    return-object p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->loading:Z

    return p0
.end method

.method public final copy(ZLcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;Z)Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;
    .locals 0

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;

    invoke-direct {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;-><init>(ZLcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;Z)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->diagnosticAvailable:Z

    iget-boolean v3, p1, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->diagnosticAvailable:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->lastEvent:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->lastEvent:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->loading:Z

    iget-boolean p1, p1, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->loading:Z

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getDiagnosticAvailable()Z
    .locals 0

    .line 168
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->diagnosticAvailable:Z

    return p0
.end method

.method public final getLastEvent()Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;
    .locals 0

    .line 169
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->lastEvent:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    return-object p0
.end method

.method public final getLoading()Z
    .locals 0

    .line 170
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->loading:Z

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->diagnosticAvailable:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->lastEvent:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->loading:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->diagnosticAvailable:Z

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->lastEvent:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->loading:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ModuleStatus(diagnosticAvailable="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", lastEvent="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", loading="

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
