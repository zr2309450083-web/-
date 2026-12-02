.class final Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AiScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->AiScreen(Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nAiScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AiScreen.kt\ncom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,686:1\n1#2:687\n*E\n"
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
    c = "com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$modelPicker$1$1$1"
    f = "AiScreen.kt"
    i = {}
    l = {
        0xab
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $modelBusy$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $modelMessage$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $modelRefresh$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $uri:Landroid/net/Uri;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Landroid/net/Uri;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$modelBusy$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$modelMessage$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$context:Landroid/content/Context;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$uri:Landroid/net/Uri;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$modelRefresh$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v7, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$modelBusy$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$modelMessage$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$context:Landroid/content/Context;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$uri:Landroid/net/Uri;

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$modelRefresh$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;-><init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Landroid/net/Uri;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/coroutines/Continuation;

    return-object v7
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 168
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->label:I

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

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    .line 169
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$modelBusy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->access$AiScreen$lambda$46(Landroidx/compose/runtime/MutableState;Z)V

    .line 170
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$modelMessage$delegate:Landroidx/compose/runtime/MutableState;

    const-string v1, "\u6b63\u5728\u590d\u5236\u5e76\u68c0\u67e5\u6a21\u578b\u2026"

    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->access$AiScreen$lambda$54(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 171
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$uri:Landroid/net/Uri;

    :try_start_1
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1$1$1;

    const/4 v5, 0x0

    invoke-direct {v4, p1, v1, v5}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1$1$1;-><init>(Landroid/content/Context;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    iput v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->label:I

    invoke-static {v3, v4, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 168
    :cond_2
    :goto_0
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;

    .line 171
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

    .line 176
    :goto_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$modelRefresh$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$modelMessage$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    move-object v3, p1

    check-cast v3, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;

    .line 177
    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->access$AiScreen$lambda$39(Landroidx/compose/runtime/MutableIntState;)I

    move-result v4

    add-int/2addr v4, v2

    invoke-static {v0, v4}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->access$AiScreen$lambda$40(Landroidx/compose/runtime/MutableIntState;I)V

    .line 178
    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;->getPlayers()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4eba\u6a21\u578b\u5df2\u6821\u9a8c\u5e76\u6682\u5b58\uff1b\u4e0b\u4e00\u6b21\u5b8c\u6574\u724c\u5c40\u540c\u6b65\u65f6\u751f\u6548\u3002"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->access$AiScreen$lambda$54(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 180
    :cond_3
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$modelMessage$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    const/16 v1, 0xa0

    invoke-static {p1, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_5

    :cond_4
    const-string p1, "\u672a\u77e5\u9519\u8bef"

    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6a21\u578b\u5bfc\u5165\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->access$AiScreen$lambda$54(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 181
    :cond_6
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$modelPicker$1$1$1;->$modelBusy$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->access$AiScreen$lambda$46(Landroidx/compose/runtime/MutableState;Z)V

    .line 182
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
