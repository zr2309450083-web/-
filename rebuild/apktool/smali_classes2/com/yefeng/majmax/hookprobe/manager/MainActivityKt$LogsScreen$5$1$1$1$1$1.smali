.class final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Lkotlin/Pair<",
        "+",
        "Ljava/util/List<",
        "+",
        "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
        ">;+",
        "Ljava/util/List<",
        "+",
        "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
        ">;>;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u001a\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00030\u0002\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00030\u00020\u0001*\u00020\u0004H\n"
    }
    d2 = {
        "<anonymous>",
        "Lkotlin/Pair;",
        "",
        "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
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
    c = "com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$5$1$1$1$1$1"
    f = "MainActivity.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $kind:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;->$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;->$kind:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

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

    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;->$context:Landroid/content/Context;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;->$kind:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    invoke-direct {p1, v0, p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;-><init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lkotlin/Pair<",
            "+",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;+",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;>;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 741
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;->label:I

    if-nez v0, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 742
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;->$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;->$kind:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    invoke-virtual {p1, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->clear(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)V

    .line 743
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;->$context:Landroid/content/Context;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;->Hook:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    invoke-virtual {p1, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->read(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)Ljava/util/List;

    move-result-object p1

    .line 744
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$5$1$1$1$1$1;->$context:Landroid/content/Context;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;->Assistant:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    invoke-virtual {v0, p0, v1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->read(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)Ljava/util/List;

    move-result-object p0

    .line 743
    invoke-static {p1, p0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    return-object p0

    .line 741
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
