.class public final Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;
.super Ljava/lang/Object;
.source "UnlockCatalogStore.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u001d\u0008\u0081\u0008\u0018\u00002\u00020\u0001BM\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\r\u0010\u000eJ\t\u0010\u001a\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\tH\u00c6\u0003J\t\u0010\u001e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001f\u001a\u00020\u0005H\u00c6\u0003J\t\u0010 \u001a\u00020\u0003H\u00c6\u0003JO\u0010!\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\"\u001a\u00020\u00032\u0008\u0010#\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010$\u001a\u00020\u0007H\u00d6\u0001J\t\u0010%\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u0011\u0010\n\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0010R\u0011\u0010\u000b\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0012R\u0011\u0010\u000c\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0010\u00a8\u0006&"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;",
        "",
        "checking",
        "",
        "version",
        "",
        "skins",
        "",
        "checkedAt",
        "",
        "restartRequired",
        "message",
        "error",
        "<init>",
        "(ZLjava/lang/String;IJZLjava/lang/String;Z)V",
        "getChecking",
        "()Z",
        "getVersion",
        "()Ljava/lang/String;",
        "getSkins",
        "()I",
        "getCheckedAt",
        "()J",
        "getRestartRequired",
        "getMessage",
        "getError",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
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
.field private final checkedAt:J

.field private final checking:Z

.field private final error:Z

.field private final message:Ljava/lang/String;

.field private final restartRequired:Z

.field private final skins:I

.field private final version:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 11

    const/16 v9, 0x7f

    const/4 v10, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v10}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;-><init>(ZLjava/lang/String;IJZLjava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(ZLjava/lang/String;IJZLjava/lang/String;Z)V
    .locals 1

    const-string v0, "version"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "message"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->checking:Z

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->version:Ljava/lang/String;

    iput p3, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->skins:I

    .line 85
    iput-wide p4, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->checkedAt:J

    iput-boolean p6, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->restartRequired:Z

    .line 86
    iput-object p7, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->message:Ljava/lang/String;

    iput-boolean p8, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->error:Z

    return-void
.end method

.method public synthetic constructor <init>(ZLjava/lang/String;IJZLjava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p10, p9, 0x1

    const/4 v0, 0x0

    if-eqz p10, :cond_0

    move p1, v0

    :cond_0
    and-int/lit8 p10, p9, 0x2

    if-eqz p10, :cond_1

    .line 84
    const-string p2, "\u8bfb\u53d6\u4e2d\u2026"

    :cond_1
    and-int/lit8 p10, p9, 0x4

    if-eqz p10, :cond_2

    move p3, v0

    :cond_2
    and-int/lit8 p10, p9, 0x8

    if-eqz p10, :cond_3

    const-wide/16 p4, 0x0

    :cond_3
    and-int/lit8 p10, p9, 0x10

    if-eqz p10, :cond_4

    const/4 p6, 0x1

    :cond_4
    and-int/lit8 p10, p9, 0x20

    if-eqz p10, :cond_5

    .line 86
    const-string p7, "\u542f\u52a8\u65f6\u4f1a\u81ea\u52a8\u68c0\u67e5\u89e3\u9501\u6e05\u5355"

    :cond_5
    and-int/lit8 p9, p9, 0x40

    if-eqz p9, :cond_6

    move p8, v0

    .line 83
    :cond_6
    invoke-direct/range {p0 .. p8}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;-><init>(ZLjava/lang/String;IJZLjava/lang/String;Z)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;ZLjava/lang/String;IJZLjava/lang/String;ZILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;
    .locals 9

    move-object v0, p0

    and-int/lit8 v1, p9, 0x1

    if-eqz v1, :cond_0

    iget-boolean v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->checking:Z

    goto :goto_0

    :cond_0
    move v1, p1

    :goto_0
    and-int/lit8 v2, p9, 0x2

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->version:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v2, p2

    :goto_1
    and-int/lit8 v3, p9, 0x4

    if-eqz v3, :cond_2

    iget v3, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->skins:I

    goto :goto_2

    :cond_2
    move v3, p3

    :goto_2
    and-int/lit8 v4, p9, 0x8

    if-eqz v4, :cond_3

    iget-wide v4, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->checkedAt:J

    goto :goto_3

    :cond_3
    move-wide v4, p4

    :goto_3
    and-int/lit8 v6, p9, 0x10

    if-eqz v6, :cond_4

    iget-boolean v6, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->restartRequired:Z

    goto :goto_4

    :cond_4
    move v6, p6

    :goto_4
    and-int/lit8 v7, p9, 0x20

    if-eqz v7, :cond_5

    iget-object v7, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->message:Ljava/lang/String;

    goto :goto_5

    :cond_5
    move-object/from16 v7, p7

    :goto_5
    and-int/lit8 v8, p9, 0x40

    if-eqz v8, :cond_6

    iget-boolean v8, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->error:Z

    goto :goto_6

    :cond_6
    move/from16 v8, p8

    :goto_6
    move p1, v1

    move-object p2, v2

    move p3, v3

    move-wide p4, v4

    move p6, v6

    move-object/from16 p7, v7

    move/from16 p8, v8

    invoke-virtual/range {p0 .. p8}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->copy(ZLjava/lang/String;IJZLjava/lang/String;Z)Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->checking:Z

    return p0
.end method

.method public final component2()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->version:Ljava/lang/String;

    return-object p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->skins:I

    return p0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->checkedAt:J

    return-wide v0
.end method

.method public final component5()Z
    .locals 0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->restartRequired:Z

    return p0
.end method

.method public final component6()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->message:Ljava/lang/String;

    return-object p0
.end method

.method public final component7()Z
    .locals 0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->error:Z

    return p0
.end method

.method public final copy(ZLjava/lang/String;IJZLjava/lang/String;Z)Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;
    .locals 10

    const-string v0, "version"

    move-object v3, p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "message"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;

    move-object v1, v0

    move v2, p1

    move v4, p3

    move-wide v5, p4

    move/from16 v7, p6

    move/from16 v9, p8

    invoke-direct/range {v1 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;-><init>(ZLjava/lang/String;IJZLjava/lang/String;Z)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->checking:Z

    iget-boolean v3, p1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->checking:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->version:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->version:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->skins:I

    iget v3, p1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->skins:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->checkedAt:J

    iget-wide v5, p1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->checkedAt:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->restartRequired:Z

    iget-boolean v3, p1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->restartRequired:Z

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->message:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->message:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->error:Z

    iget-boolean p1, p1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->error:Z

    if-eq p0, p1, :cond_8

    return v2

    :cond_8
    return v0
.end method

.method public final getCheckedAt()J
    .locals 2

    .line 85
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->checkedAt:J

    return-wide v0
.end method

.method public final getChecking()Z
    .locals 0

    .line 84
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->checking:Z

    return p0
.end method

.method public final getError()Z
    .locals 0

    .line 86
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->error:Z

    return p0
.end method

.method public final getMessage()Ljava/lang/String;
    .locals 0

    .line 86
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->message:Ljava/lang/String;

    return-object p0
.end method

.method public final getRestartRequired()Z
    .locals 0

    .line 85
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->restartRequired:Z

    return p0
.end method

.method public final getSkins()I
    .locals 0

    .line 84
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->skins:I

    return p0
.end method

.method public final getVersion()Ljava/lang/String;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->version:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->checking:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->version:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->skins:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->checkedAt:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->restartRequired:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->message:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->error:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->checking:Z

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->version:Ljava/lang/String;

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->skins:I

    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->checkedAt:J

    iget-boolean v5, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->restartRequired:Z

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->message:Ljava/lang/String;

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->error:Z

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "CatalogUpdateStatus(checking="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ", version="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", skins="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", checkedAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", restartRequired="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", message="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", error="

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
