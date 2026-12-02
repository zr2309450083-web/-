.class final Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AiScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Ljava/lang/Object;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAiScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AiScreen.kt\ncom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,686:1\n1#2:687\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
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
    c = "com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$changeModel$1$1"
    f = "AiScreen.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $action:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $requireConfigure:Z

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lkotlin/jvm/functions/Function0;ZLandroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;Z",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;->$action:Lkotlin/jvm/functions/Function0;

    iput-boolean p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;->$requireConfigure:Z

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;->$context:Landroid/content/Context;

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

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;->$action:Lkotlin/jvm/functions/Function0;

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;->$requireConfigure:Z

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;->$context:Landroid/content/Context;

    invoke-direct {v0, v1, v2, p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;-><init>(Lkotlin/jvm/functions/Function0;ZLandroid/content/Context;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 137
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    .line 138
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;->$action:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 139
    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;->$requireConfigure:Z

    if-eqz p1, :cond_0

    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;->$context:Landroid/content/Context;

    invoke-virtual {p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->enabledMask(Landroid/content/Context;)I

    move-result p0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->configurePolicy(I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_1

    .line 140
    :cond_0
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$changeModel$1$1;->$context:Landroid/content/Context;

    :try_start_0
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    invoke-virtual {p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->enabledMask(Landroid/content/Context;)I

    move-result p0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->configurePolicy(I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_0
    invoke-static {p0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object p0

    :goto_1
    return-object p0

    .line 137
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
