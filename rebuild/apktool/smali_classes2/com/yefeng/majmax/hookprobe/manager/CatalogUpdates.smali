.class public final Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;
.super Ljava/lang/Object;
.source "UnlockCatalogStore.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000P\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0002\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J2\u0010\u0013\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u000e2\u0006\u0010\u0017\u001a\u00020\u00182\u0008\u0008\u0002\u0010\u0019\u001a\u00020\u000eH\u0002J\u001e\u0010\u001a\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u0018R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00080\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;",
        "",
        "<init>",
        "()V",
        "scope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "mutable",
        "Lkotlinx/coroutines/flow/MutableStateFlow;",
        "Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;",
        "state",
        "Lkotlinx/coroutines/flow/StateFlow;",
        "getState",
        "()Lkotlinx/coroutines/flow/StateFlow;",
        "running",
        "",
        "check",
        "",
        "context",
        "Landroid/content/Context;",
        "publish",
        "snapshot",
        "Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;",
        "checking",
        "message",
        "",
        "error",
        "applied",
        "version",
        "",
        "hash",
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

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;

.field private static final mutable:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;",
            ">;"
        }
    .end annotation
.end field

.field private static running:Z

.field private static final scope:Lkotlinx/coroutines/CoroutineScope;

.field private static final state:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 90
    invoke-static {v0, v1, v0}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/CompletableJob;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->scope:Lkotlinx/coroutines/CoroutineScope;

    .line 91
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;

    const/16 v10, 0x7f

    const/4 v11, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;-><init>(ZLjava/lang/String;IJZLjava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 92
    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->state:Lkotlinx/coroutines/flow/StateFlow;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$getMutable$p()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 1

    .line 89
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object v0
.end method

.method public static final synthetic access$publish(Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;ZLjava/lang/String;Z)V
    .locals 0

    .line 89
    invoke-direct/range {p0 .. p5}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->publish(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;ZLjava/lang/String;Z)V

    return-void
.end method

.method public static final synthetic access$setRunning$p(Z)V
    .locals 0

    .line 89
    sput-boolean p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->running:Z

    return-void
.end method

.method private final publish(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;ZLjava/lang/String;Z)V
    .locals 14

    move-object/from16 v0, p2

    .line 125
    const-string v1, "unlock-catalog"

    const/4 v2, 0x0

    move-object v3, p1

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 126
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v13, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;

    iget-object v6, v0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->versionName:Ljava/lang/String;

    const-string v4, "versionName"

    invoke-static {v6, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget v7, v0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->skinCount:I

    const-string v4, "checkedAt"

    const-wide/16 v8, 0x0

    invoke-interface {v1, v4, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 127
    const-string v4, "appliedVersion"

    invoke-interface {v1, v4, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    iget-wide v8, v0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    cmp-long v4, v4, v8

    if-nez v4, :cond_0

    const-string v4, "appliedHash"

    const-string v5, ""

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->yamlSha256:Ljava/lang/String;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v2, 0x1

    :cond_1
    move-object v4, v13

    move/from16 v5, p3

    move-wide v8, v10

    move v10, v2

    move-object/from16 v11, p4

    move/from16 v12, p5

    .line 126
    invoke-direct/range {v4 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;-><init>(ZLjava/lang/String;IJZLjava/lang/String;Z)V

    invoke-interface {v3, v13}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic publish$default(Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;ZLjava/lang/String;ZILjava/lang/Object;)V
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    .line 124
    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->publish(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;ZLjava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public final applied(Landroid/content/Context;JLjava/lang/String;)V
    .locals 11

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "hash"

    invoke-static {p4, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->repo(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;

    move-result-object p0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->current()Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-result-object p0

    .line 133
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    cmp-long v0, p2, v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->yamlSha256:Ljava/lang/String;

    invoke-static {p4, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 134
    :cond_0
    const-string p0, "unlock-catalog"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 135
    const-string p1, "appliedVersion"

    invoke-interface {p0, p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "appliedHash"

    invoke-interface {p0, p1, p4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 136
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;

    const/16 v9, 0x6f

    const/4 v10, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v0 .. v10}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;ZLjava/lang/String;IJZLjava/lang/String;ZILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final declared-synchronized check(Landroid/content/Context;)V
    .locals 13

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    sget-boolean v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 97
    :try_start_1
    sput-boolean v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->running:Z

    .line 98
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 99
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;

    const-string v9, "\u6b63\u5728\u68c0\u67e5\u4ed3\u5e93\u89e3\u9501\u6e05\u5355\u2026"

    const/16 v11, 0x1e

    const/4 v12, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-static/range {v2 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;ZLjava/lang/String;IJZLjava/lang/String;ZILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 100
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;-><init>(Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 122
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final getState()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;",
            ">;"
        }
    .end annotation

    .line 92
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->state:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method
