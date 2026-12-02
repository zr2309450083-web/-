.class final Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "UnlockCatalogStore.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->check(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nUnlockCatalogStore.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UnlockCatalogStore.kt\ncom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,194:1\n1#2:195\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.yefeng.majmax.hookprobe.manager.CatalogUpdates$check$1"
    f = "UnlockCatalogStore.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $app:Landroid/content/Context;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method public static synthetic $r8$lambda$hOrDyWvw4sivuvqHYoi4rB-0G-c(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->invokeSuspend$lambda$0(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->$app:Landroid/content/Context;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .locals 7

    .line 108
    const-string v0, "manifest.json"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "?check="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 109
    :cond_0
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->baseUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    move v4, p2

    invoke-static/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;->requestJson$default(Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->$app:Landroid/content/Context;

    invoke-direct {v0, p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;-><init>(Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v1, p0

    const-string v2, "\u68c0\u67e5\u5931\u8d25\uff0c\u7ee7\u7eed\u4f7f\u7528\u672c\u5730\u6e05\u5355\uff1a"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 100
    iget v0, v1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->label:I

    if-nez v0, :cond_6

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    const/4 v3, 0x0

    .line 102
    :try_start_0
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->$app:Landroid/content/Context;

    const-string v4, "unlock-catalog"

    invoke-virtual {v0, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 103
    const-string v4, "checkedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-interface {v0, v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 104
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;

    iget-object v4, v1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->$app:Landroid/content/Context;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->repo(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;

    move-result-object v0

    .line 105
    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;

    iget-object v5, v1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->$app:Landroid/content/Context;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->current()Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-result-object v6

    const-string v8, "\u6b63\u5728\u68c0\u67e5\u4ed3\u5e93\u89e3\u9501\u6e05\u5355\u2026"

    const/16 v10, 0x10

    const/4 v11, 0x0

    const/4 v7, 0x1

    const/4 v9, 0x0

    invoke-static/range {v4 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->publish$default(Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;ZLjava/lang/String;ZILjava/lang/Object;)V

    .line 106
    iget-object v4, v1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->$app:Landroid/content/Context;

    new-instance v5, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1$$ExternalSyntheticLambda0;

    invoke-direct {v5, v4}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v5}, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->update(Lkotlin/jvm/functions/Function2;)Z

    move-result v4

    .line 111
    iget-object v5, v1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->$app:Landroid/content/Context;

    const-string v6, "unlock-catalog"

    invoke-virtual {v5, v6, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    .line 112
    const-string v6, "checkedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-interface {v5, v6, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 113
    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;

    iget-object v7, v1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->$app:Landroid/content/Context;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->current()Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-result-object v8

    if-eqz v4, :cond_0

    const-string v0, "\u89e3\u9501\u6e05\u5355\u5df2\u66f4\u65b0\uff0c\u5b8c\u5168\u91cd\u542f\u6e38\u620f\u540e\u751f\u6548"

    goto :goto_0

    :cond_0
    const-string v0, "\u5df2\u68c0\u67e5\uff0c\u5f53\u524d\u6e05\u5355\u65e0\u9700\u66f4\u65b0"

    :goto_0
    move-object v10, v0

    const/16 v12, 0x10

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    invoke-static/range {v6 .. v13}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->publish$default(Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;ZLjava/lang/String;ZILjava/lang/Object;)V

    .line 114
    sget-object v14, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    iget-object v15, v1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->$app:Landroid/content/Context;

    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v16, "INFO"

    const-string v17, "catalog.update"

    if-eqz v4, :cond_1

    const-string v0, "CATALOG_UPDATED"

    goto :goto_1

    :cond_1
    const-string v0, "CATALOG_CURRENT"

    :goto_1
    move-object/from16 v18, v0

    const/16 v20, 0x10

    const/16 v21, 0x0

    const/16 v19, 0x0

    invoke-static/range {v14 .. v21}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 120
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;

    monitor-enter v1

    :try_start_1
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;

    invoke-static {v3}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->access$setRunning$p(Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_2
    monitor-exit v1

    goto/16 :goto_5

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    :catchall_1
    move-exception v0

    goto/16 :goto_6

    :catch_0
    move-exception v0

    move-object v4, v0

    .line 116
    :try_start_2
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->$app:Landroid/content/Context;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v5, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v5, v0}, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->repo(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->current()Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    :try_start_4
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_3
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/4 v0, 0x0

    :cond_2
    move-object v7, v0

    check-cast v7, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    if-eqz v7, :cond_5

    .line 117
    sget-object v5, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;

    iget-object v6, v1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->$app:Landroid/content/Context;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    const/16 v4, 0x64

    invoke-static {v0, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4

    :cond_3
    const-string v0, "\u7f51\u7edc\u4e0d\u53ef\u7528"

    :cond_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->access$publish(Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;ZLjava/lang/String;Z)V

    goto :goto_4

    .line 118
    :cond_5
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->access$getMutable$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->access$getMutable$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;

    const-string v11, "\u65e0\u6cd5\u8bfb\u53d6\u89e3\u9501\u6e05\u5355"

    const/16 v13, 0x1e

    const/4 v14, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x1

    invoke-static/range {v4 .. v14}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;ZLjava/lang/String;IJZLjava/lang/String;ZILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;

    move-result-object v2

    invoke-interface {v0, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 119
    :goto_4
    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    iget-object v5, v1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates$check$1;->$app:Landroid/content/Context;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v6, "WARN"

    const-string v7, "catalog.update"

    const-string v8, "CATALOG_UPDATE_FAILED"

    const/16 v10, 0x10

    const/4 v11, 0x0

    const/4 v9, 0x0

    invoke-static/range {v4 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 120
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;

    monitor-enter v1

    :try_start_5
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;

    invoke-static {v3}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->access$setRunning$p(Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto/16 :goto_2

    .line 121
    :goto_5
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :catchall_3
    move-exception v0

    .line 120
    monitor-exit v1

    throw v0

    :goto_6
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;

    monitor-enter v1

    :try_start_6
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;

    invoke-static {v3}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->access$setRunning$p(Z)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    monitor-exit v1

    throw v0

    :catchall_4
    move-exception v0

    monitor-exit v1

    throw v0

    .line 100
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
