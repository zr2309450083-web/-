.class public final Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;
.super Ljava/lang/Object;
.source "ModuleEmbedding.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0018\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0081\u0008\u0018\u00002\u00020\u0001BK\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u000e\u0008\u0002\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u0012\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\t\u0010\u0018\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0005H\u00c6\u0003J\u000f\u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0007H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\tH\u00c6\u0003J\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003JO\u0010\u001e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u000e\u0008\u0002\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0005H\u00c6\u0001J\u0013\u0010\u001f\u001a\u00020\t2\u0008\u0010 \u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010!\u001a\u00020\"H\u00d6\u0001J\t\u0010#\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0017\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0011R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0011\u00a8\u0006$"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;",
        "",
        "status",
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;",
        "version",
        "",
        "modules",
        "",
        "split",
        "",
        "error",
        "moduleVersion",
        "<init>",
        "(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;Ljava/lang/String;)V",
        "getStatus",
        "()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;",
        "getVersion",
        "()Ljava/lang/String;",
        "getModules",
        "()Ljava/util/List;",
        "getSplit",
        "()Z",
        "getError",
        "getModuleVersion",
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
.field private final error:Ljava/lang/String;

.field private final moduleVersion:Ljava/lang/String;

.field private final modules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final split:Z

.field private final status:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;

.field private final version:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const-string v0, "status"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "version"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "modules"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->status:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;

    .line 56
    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->version:Ljava/lang/String;

    .line 57
    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->modules:Ljava/util/List;

    .line 58
    iput-boolean p4, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->split:Z

    .line 59
    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->error:Ljava/lang/String;

    .line 60
    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->moduleVersion:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 7

    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_0

    .line 56
    const-string p2, ""

    :cond_0
    move-object v2, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_1

    .line 57
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p3

    :cond_1
    move-object v3, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_2

    const/4 p4, 0x0

    :cond_2
    move v4, p4

    and-int/lit8 p2, p7, 0x10

    const/4 p3, 0x0

    if-eqz p2, :cond_3

    move-object v5, p3

    goto :goto_0

    :cond_3
    move-object v5, p5

    :goto_0
    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_4

    move-object v6, p3

    goto :goto_1

    :cond_4
    move-object v6, p6

    :goto_1
    move-object v0, p0

    move-object v1, p1

    .line 54
    invoke-direct/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;-><init>(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->status:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->version:Ljava/lang/String;

    :cond_1
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->modules:Ljava/util/List;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-boolean p4, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->split:Z

    :cond_3
    move v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->error:Ljava/lang/String;

    :cond_4
    move-object v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->moduleVersion:Ljava/lang/String;

    :cond_5
    move-object v3, p6

    move-object p2, p0

    move-object p3, p1

    move-object p4, p8

    move-object p5, v0

    move p6, v1

    move-object p7, v2

    move-object p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->copy(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->status:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;

    return-object p0
.end method

.method public final component2()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->version:Ljava/lang/String;

    return-object p0
.end method

.method public final component3()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->modules:Ljava/util/List;

    return-object p0
.end method

.method public final component4()Z
    .locals 0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->split:Z

    return p0
.end method

.method public final component5()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->error:Ljava/lang/String;

    return-object p0
.end method

.method public final component6()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->moduleVersion:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;"
        }
    .end annotation

    const-string p0, "status"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "version"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "modules"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;-><init>(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->status:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->status:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->version:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->version:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->modules:Ljava/util/List;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->modules:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->split:Z

    iget-boolean v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->split:Z

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->error:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->error:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->moduleVersion:Ljava/lang/String;

    iget-object p1, p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->moduleVersion:Ljava/lang/String;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getError()Ljava/lang/String;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->error:Ljava/lang/String;

    return-object p0
.end method

.method public final getModuleVersion()Ljava/lang/String;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->moduleVersion:Ljava/lang/String;

    return-object p0
.end method

.method public final getModules()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 57
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->modules:Ljava/util/List;

    return-object p0
.end method

.method public final getSplit()Z
    .locals 0

    .line 58
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->split:Z

    return p0
.end method

.method public final getStatus()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->status:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;

    return-object p0
.end method

.method public final getVersion()Ljava/lang/String;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->version:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->status:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->version:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->modules:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->split:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->error:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->moduleVersion:Ljava/lang/String;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->status:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->version:Ljava/lang/String;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->modules:Ljava/util/List;

    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->split:Z

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->error:Ljava/lang/String;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->moduleVersion:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "EmbeddingInspection(status="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", version="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", modules="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", split="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", moduleVersion="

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
