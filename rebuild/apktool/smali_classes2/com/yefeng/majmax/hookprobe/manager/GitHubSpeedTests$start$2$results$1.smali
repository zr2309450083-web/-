.class final Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "GitHubSpeedTests.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Ljava/util/List<",
        "+",
        "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGitHubSpeedTests.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GitHubSpeedTests.kt\ncom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,166:1\n1557#2:167\n1628#2,3:168\n*S KotlinDebug\n*F\n+ 1 GitHubSpeedTests.kt\ncom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1\n*L\n94#1:167\n94#1:168,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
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
    c = "com.yefeng.majmax.hookprobe.manager.GitHubSpeedTests$start$2$results$1"
    f = "GitHubSpeedTests.kt"
    i = {}
    l = {
        0x66
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $current:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

.field final synthetic $origin:Ljava/lang/String;

.field final synthetic $semaphore:Lkotlinx/coroutines/sync/Semaphore;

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
.method constructor <init>(Ljava/util/List;Lkotlinx/coroutines/sync/Semaphore;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;",
            ">;",
            "Lkotlinx/coroutines/sync/Semaphore;",
            "Ljava/lang/String;",
            "Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->$sources:Ljava/util/List;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->$semaphore:Lkotlinx/coroutines/sync/Semaphore;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->$origin:Ljava/lang/String;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->$current:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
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

    new-instance v6, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->$sources:Ljava/util/List;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->$semaphore:Lkotlinx/coroutines/sync/Semaphore;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->$origin:Ljava/lang/String;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->$current:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;-><init>(Ljava/util/List;Lkotlinx/coroutines/sync/Semaphore;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 93
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    .line 94
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->$sources:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    iget-object v9, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->$semaphore:Lkotlinx/coroutines/sync/Semaphore;

    iget-object v10, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->$origin:Ljava/lang/String;

    iget-object v11, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->$current:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    .line 167
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    move-object v12, v3

    check-cast v12, Ljava/util/Collection;

    .line 168
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 169
    move-object v5, v3

    check-cast v5, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;

    .line 94
    new-instance v13, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;

    const/4 v8, 0x0

    move-object v3, v13

    move-object v4, v9

    move-object v6, v10

    move-object v7, v11

    invoke-direct/range {v3 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1$1$1;-><init>(Lkotlinx/coroutines/sync/Semaphore;Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;Lkotlin/coroutines/Continuation;)V

    move-object v6, v13

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v3

    .line 169
    invoke-interface {v12, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 170
    :cond_2
    check-cast v12, Ljava/util/List;

    .line 167
    check-cast v12, Ljava/util/Collection;

    move-object p1, p0

    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 102
    iput v2, p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$start$2$results$1;->label:I

    invoke-static {v12, p1}, Lkotlinx/coroutines/AwaitKt;->awaitAll(Ljava/util/Collection;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    return-object p1
.end method
