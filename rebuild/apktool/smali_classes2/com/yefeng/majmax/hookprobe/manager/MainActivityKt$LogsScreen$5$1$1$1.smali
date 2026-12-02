.class final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5;->invoke(Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\ncom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1180:1\n1#2:1181\n*E\n"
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
    c = "com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$5$1$1$1"
    f = "MainActivity.kt"
    i = {}
    l = {
        0x2e5
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $assistantLines$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $clearBusy$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $clearError$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $hookLines$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $kind:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

.field final synthetic $showClear$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$kind:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$hookLines$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$assistantLines$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$showClear$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$clearError$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$clearBusy$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10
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

    new-instance v9, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$context:Landroid/content/Context;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$kind:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$hookLines$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$assistantLines$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$showClear$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$clearError$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$clearBusy$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v9

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;-><init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v9, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->L$0:Ljava/lang/Object;

    check-cast v9, Lkotlin/coroutines/Continuation;

    return-object v9
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 739
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    .line 740
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$kind:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    :try_start_1
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 741
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;

    const/4 v5, 0x0

    invoke-direct {v4, p1, v1, v5}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;-><init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    iput v2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->label:I

    invoke-static {v3, v4, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 739
    :cond_2
    :goto_0
    check-cast p1, Lkotlin/Pair;

    .line 740
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 746
    :goto_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$hookLines$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$assistantLines$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$showClear$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_3

    move-object v4, p1

    check-cast v4, Lkotlin/Pair;

    invoke-virtual {v4}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    invoke-virtual {v4}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 747
    invoke-static {v0, v6}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$LogsScreen$lambda$60(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V

    .line 748
    invoke-static {v1, v4}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$LogsScreen$lambda$63(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V

    .line 749
    invoke-static {v3, v5}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$LogsScreen$lambda$96(Landroidx/compose/runtime/MutableState;Z)V

    .line 750
    :cond_3
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$clearError$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 751
    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$LogsScreen$lambda$105(Landroidx/compose/runtime/MutableState;Z)V

    .line 753
    :cond_4
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->$clearBusy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p0, v5}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$LogsScreen$lambda$102(Landroidx/compose/runtime/MutableState;Z)V

    .line 754
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
