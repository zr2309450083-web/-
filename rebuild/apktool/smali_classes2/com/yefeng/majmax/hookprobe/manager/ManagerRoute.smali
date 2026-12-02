.class public final Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;
.super Ljava/lang/Object;
.source "ManagerNavigation.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0010\u000e\n\u0002\u0008\u0008\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0081\u0008\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0005H\u00c6\u0003J\u001d\u0010\u0012\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0013\u001a\u00020\u00052\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001J\t\u0010\u0017\u001a\u00020\rH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u000c\u001a\u00020\r8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;",
        "",
        "destination",
        "Lcom/yefeng/majmax/hookprobe/manager/Destination;",
        "embed",
        "",
        "<init>",
        "(Lcom/yefeng/majmax/hookprobe/manager/Destination;Z)V",
        "getDestination",
        "()Lcom/yefeng/majmax/hookprobe/manager/Destination;",
        "getEmbed",
        "()Z",
        "stateKey",
        "",
        "getStateKey",
        "()Ljava/lang/String;",
        "component1",
        "component2",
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
.field private final destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

.field private final embed:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/Destination;Z)V
    .locals 1

    const-string v0, "destination"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    iput-boolean p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->embed:Z

    return-void
.end method

.method public synthetic constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/Destination;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 12
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;-><init>(Lcom/yefeng/majmax/hookprobe/manager/Destination;Z)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;Lcom/yefeng/majmax/hookprobe/manager/Destination;ZILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-boolean p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->embed:Z

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->copy(Lcom/yefeng/majmax/hookprobe/manager/Destination;Z)Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/yefeng/majmax/hookprobe/manager/Destination;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    return-object p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->embed:Z

    return p0
.end method

.method public final copy(Lcom/yefeng/majmax/hookprobe/manager/Destination;Z)Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;
    .locals 0

    const-string p0, "destination"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;-><init>(Lcom/yefeng/majmax/hookprobe/manager/Destination;Z)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->embed:Z

    iget-boolean p1, p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->embed:Z

    if-eq p0, p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getDestination()Lcom/yefeng/majmax/hookprobe/manager/Destination;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    return-object p0
.end method

.method public final getEmbed()Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->embed:Z

    return p0
.end method

.method public final getStateKey()Ljava/lang/String;
    .locals 2

    .line 13
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/Destination;->Settings:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->embed:Z

    if-eqz v0, :cond_0

    const-string p0, "Settings/Embed"

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/Destination;->name()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/Destination;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->embed:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;->embed:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ManagerRoute(destination="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", embed="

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
