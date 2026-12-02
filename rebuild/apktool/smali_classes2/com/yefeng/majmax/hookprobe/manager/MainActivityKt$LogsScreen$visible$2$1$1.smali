.class final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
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
    c = "com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$visible$2$1$1"
    f = "MainActivity.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $level:Ljava/lang/String;

.field final synthetic $lines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $query:Ljava/lang/String;

.field label:I


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;->$lines:Ljava/util/List;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;->$query:Ljava/lang/String;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;->$level:Ljava/lang/String;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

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

    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;->$lines:Ljava/util/List;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;->$query:Ljava/lang/String;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;->$level:Ljava/lang/String;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;-><init>(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 546
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;->label:I

    if-nez v0, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;->$lines:Ljava/util/List;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;->$query:Ljava/lang/String;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;->$level:Ljava/lang/String;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$visible$2$1$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-static {p1, v0, v1, p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLogQueryKt;->filterManagerLogs(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
