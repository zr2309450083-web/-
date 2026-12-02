.class final Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "GitHubSpeedTests.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGitHubSpeedTests.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GitHubSpeedTests.kt\ncom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1\n+ 2 Semaphore.kt\nkotlinx/coroutines/sync/SemaphoreKt\n+ 3 StateFlow.kt\nkotlinx/coroutines/flow/StateFlowKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,166:1\n82#2,7:167\n90#2:183\n230#3,3:174\n233#3,2:181\n1557#4:177\n1628#4,3:178\n*S KotlinDebug\n*F\n+ 1 GitHubSpeedTests.kt\ncom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1\n*L\n95#1:167,7\n95#1:183\n97#1:174,3\n97#1:181,2\n97#1:177\n97#1:178,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;",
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
    c = "com.yefeng.majmax.hookprobe.manager.GitHubSpeedTests$start$2$results$1$1$1"
    f = "GitHubSpeedTests.kt"
    i = {
        0x0
    }
    l = {
        0xab
    }
    m = "invokeSuspend"
    n = {
        "$this$withPermit$iv"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $current:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

.field final synthetic $origin:Ljava/lang/String;

.field final synthetic $semaphore:Lkotlinx/coroutines/sync/Semaphore;

.field final synthetic $source:Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lkotlinx/coroutines/sync/Semaphore;Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/sync/Semaphore;",
            "Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;",
            "Ljava/lang/String;",
            "Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->$semaphore:Lkotlinx/coroutines/sync/Semaphore;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->$source:Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->$origin:Ljava/lang/String;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->$current:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->$semaphore:Lkotlinx/coroutines/sync/Semaphore;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->$source:Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->$origin:Ljava/lang/String;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->$current:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;-><init>(Lkotlinx/coroutines/sync/Semaphore;Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 94
    iget v2, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->L$3:Ljava/lang/Object;

    check-cast v1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->L$2:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->L$1:Ljava/lang/Object;

    check-cast v3, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/sync/Semaphore;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v6, v1

    move-object v5, v2

    move-object v2, v0

    move-object v0, v3

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 95
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->$semaphore:Lkotlinx/coroutines/sync/Semaphore;

    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->$source:Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;

    iget-object v5, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->$origin:Ljava/lang/String;

    iget-object v6, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->$current:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    .line 171
    move-object v7, v0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->L$0:Ljava/lang/Object;

    iput-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->L$1:Ljava/lang/Object;

    iput-object v5, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->L$2:Ljava/lang/Object;

    iput-object v6, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->L$3:Ljava/lang/Object;

    iput v3, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;->label:I

    invoke-interface {v2, v7}, Lkotlinx/coroutines/sync/Semaphore;->acquire(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_2

    return-object v1

    :cond_2
    move-object v0, v4

    .line 96
    :goto_0
    :try_start_0
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;

    const/16 v9, 0x18

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v4, v0

    invoke-static/range {v3 .. v10}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;->measure$MajsoulHookProbe_arm64Release$default(Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;

    move-result-object v1

    .line 97
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;->access$getMutable$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    .line 175
    :cond_3
    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    .line 176
    move-object v5, v4

    check-cast v5, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;

    .line 97
    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;->getResults()Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .line 177
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v6, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .line 178
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 179
    check-cast v8, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;

    .line 98
    invoke-virtual {v8}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;->getSource()Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;

    move-result-object v9

    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;->getPrefix()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;->getPrefix()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    move-object v8, v1

    .line 179
    :cond_4
    invoke-interface {v7, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 180
    :cond_5
    check-cast v7, Ljava/util/List;

    const/16 v15, 0x7d

    const/16 v16, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    .line 97
    invoke-static/range {v5 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;ZLjava/util/List;Ljava/lang/String;ZLjava/lang/String;JJILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;

    move-result-object v5

    .line 181
    invoke-interface {v3, v4, v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_3

    .line 183
    invoke-interface {v2}, Lkotlinx/coroutines/sync/Semaphore;->release()V

    return-object v1

    :catchall_0
    move-exception v0

    invoke-interface {v2}, Lkotlinx/coroutines/sync/Semaphore;->release()V

    throw v0
.end method
