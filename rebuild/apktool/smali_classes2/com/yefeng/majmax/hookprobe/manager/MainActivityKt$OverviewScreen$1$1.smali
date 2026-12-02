.class final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->OverviewScreen(Landroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
    c = "com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$1$1"
    f = "MainActivity.kt"
    i = {}
    l = {
        0x19c
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $status$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;",
            ">;"
        }
    .end annotation
.end field

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableState;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;",
            ">;",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;->$status$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;->$context:Landroid/content/Context;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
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

    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;->$status$delegate:Landroidx/compose/runtime/MutableState;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;->$context:Landroid/content/Context;

    invoke-direct {p1, v0, p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;-><init>(Landroidx/compose/runtime/MutableState;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 410
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;->L$0:Ljava/lang/Object;

    check-cast p0, Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 411
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;->$status$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$OverviewScreen$lambda$43(Landroidx/compose/runtime/MutableState;)Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;

    move-result-object v3

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-static/range {v3 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;ZLcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;ZILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$OverviewScreen$lambda$44(Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;)V

    .line 412
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;->$status$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1$1;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;->$context:Landroid/content/Context;

    invoke-direct {v3, v4, v5}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1$1;-><init>(Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$1$1;->label:I

    invoke-static {v1, v3, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    move-object v9, p1

    move-object p1, p0

    move-object p0, v9

    :goto_0
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$OverviewScreen$lambda$44(Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;)V

    .line 413
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
