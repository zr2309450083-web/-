.class final Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "GitHubSpeedTests.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;->start(Landroid/content/Context;Ljava/lang/String;)V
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
    value = "SMAP\nGitHubSpeedTests.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GitHubSpeedTests.kt\ncom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 StateFlow.kt\nkotlinx/coroutines/flow/StateFlowKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,166:1\n1#2:167\n230#3,5:168\n230#3,3:173\n233#3,2:180\n1557#4:176\n1628#4,3:177\n*S KotlinDebug\n*F\n+ 1 GitHubSpeedTests.kt\ncom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2\n*L\n107#1:168,5\n112#1:173,3\n112#1:180,2\n113#1:176\n113#1:177,3\n*E\n"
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
    c = "com.yefeng.majmax.hookprobe.manager.GitHubSpeedTests$start$2"
    f = "GitHubSpeedTests.kt"
    i = {
        0x0
    }
    l = {
        0x5d
    }
    m = "invokeSuspend"
    n = {
        "$this$launch"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $app:Landroid/content/Context;

.field final synthetic $custom:Ljava/lang/String;

.field final synthetic $sources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;",
            ">;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->$custom:Ljava/lang/String;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->$sources:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->$app:Landroid/content/Context;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->$custom:Ljava/lang/String;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->$sources:Ljava/util/List;

    invoke-direct {v0, v1, v2, p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 88
    iget v2, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v5, :cond_0

    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->L$0:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v2, p1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    .line 90
    :try_start_1
    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;

    iget-object v7, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->$app:Landroid/content/Context;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->repo(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;

    move-result-object v6

    invoke-virtual {v6}, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->current()Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-result-object v11

    .line 91
    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;

    invoke-virtual {v6}, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->baseUrl()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, "manifest.json?probe="

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v6, 0x3

    const/4 v7, 0x2

    .line 92
    invoke-static {v6, v4, v7, v3}, Lkotlinx/coroutines/sync/SemaphoreKt;->Semaphore$default(IIILjava/lang/Object;)Lkotlinx/coroutines/sync/Semaphore;

    move-result-object v9

    .line 93
    new-instance v6, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;

    iget-object v8, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->$sources:Ljava/util/List;

    const/4 v12, 0x0

    move-object v7, v6

    invoke-direct/range {v7 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;-><init>(Ljava/util/List;Lkotlinx/coroutines/sync/Semaphore;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/jvm/functions/Function2;

    move-object v7, v0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->L$0:Ljava/lang/Object;

    iput v5, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->label:I

    invoke-static {v6, v7}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_2

    return-object v1

    .line 88
    :cond_2
    :goto_0
    check-cast v2, Ljava/util/List;

    .line 104
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;

    iget-object v6, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->$app:Landroid/content/Context;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v7, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->$custom:Ljava/lang/String;

    invoke-virtual {v1, v6, v2, v7}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;->selectFastest$MajsoulHookProbe_arm64Release(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;

    move-result-object v1

    .line 105
    iget-object v6, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->$custom:Ljava/lang/String;

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->$custom:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/GitHubRoute;->Companion:Lcom/yefeng/majmax/hookprobe/manager/GitHubRoute$Companion;

    invoke-virtual {v6, v0}, Lcom/yefeng/majmax/hookprobe/manager/GitHubRoute$Companion;->validatePrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 106
    const-string v0, "\uff1b\u65e0\u6548\u81ea\u5b9a\u4e49\u5730\u5740\u5df2\u8df3\u8fc7"

    goto :goto_2

    :cond_3
    const-string v0, ""

    .line 107
    :goto_2
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;->access$getMutable$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v14

    .line 169
    :goto_3
    invoke-interface {v14}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v15

    .line 170
    move-object v6, v15

    check-cast v6, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;

    if-eqz v1, :cond_4

    .line 107
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;->getSource()Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;

    move-result-object v7

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;->getPrefix()Ljava/lang/String;

    move-result-object v7

    move-object v11, v7

    goto :goto_4

    :cond_4
    move-object v11, v3

    .line 108
    :goto_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    if-nez v1, :cond_5

    move v10, v5

    goto :goto_5

    :cond_5
    move v10, v4

    :goto_5
    if-nez v1, :cond_6

    .line 109
    const-string v7, "\u5168\u90e8\u7ebf\u8def\u6d4b\u8bd5\u5931\u8d25\uff0c\u5df2\u4fdd\u7559\u539f\u8fde\u63a5\u8bbe\u7f6e"

    goto :goto_6

    .line 110
    :cond_6
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;->getSource()Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;

    move-result-object v7

    invoke-virtual {v7}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;->getLatencyMs()Ljava/lang/Long;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u81ea\u52a8\u542f\u7528\u5e76\u4fdd\u5b58\uff1a"

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "\uff08"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, " ms\uff09"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/16 v16, 0x40

    const/16 v17, 0x0

    const/4 v7, 0x0

    const-wide/16 v18, 0x0

    move-object v8, v2

    move-object v3, v14

    move-object v4, v15

    move-wide/from16 v14, v18

    .line 107
    invoke-static/range {v6 .. v17}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;ZLjava/util/List;Ljava/lang/String;ZLjava/lang/String;JJILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;

    move-result-object v6

    .line 171
    invoke-interface {v3, v4, v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    if-eqz v4, :cond_7

    goto :goto_8

    :cond_7
    move-object v14, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto :goto_3

    .line 112
    :catch_0
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;->access$getMutable$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    .line 174
    :cond_8
    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 175
    move-object v2, v1

    check-cast v2, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;

    .line 112
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 113
    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;->getResults()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 176
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 177
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 178
    move-object v10, v5

    check-cast v10, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;

    .line 113
    invoke-virtual {v10}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;->getLatencyMs()Ljava/lang/Long;

    move-result-object v5

    if-nez v5, :cond_9

    invoke-virtual {v10}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;->getError()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_9

    const/4 v14, 0x3

    const/4 v15, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 114
    const-string v13, "\u6d4b\u8bd5\u4e2d\u65ad"

    invoke-static/range {v10 .. v15}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;Ljava/lang/Long;Ljava/lang/String;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;

    move-result-object v10

    .line 178
    :cond_9
    invoke-interface {v4, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 179
    :cond_a
    check-cast v4, Ljava/util/List;

    const/16 v12, 0x50

    const/4 v13, 0x0

    const/4 v3, 0x0

    .line 112
    const-string v5, "\u6d4b\u901f\u672a\u5b8c\u6210\uff0c\u5df2\u4fdd\u7559\u539f\u8fde\u63a5\u8bbe\u7f6e"

    const/4 v6, 0x1

    const/4 v7, 0x0

    const-wide/16 v10, 0x0

    invoke-static/range {v2 .. v13}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;ZLjava/util/List;Ljava/lang/String;ZLjava/lang/String;JJILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;

    move-result-object v2

    .line 180
    invoke-interface {v0, v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 117
    :goto_8
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
