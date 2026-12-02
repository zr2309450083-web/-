.class final Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ApkUpdates.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$install(Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroid/content/Context;)V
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
    value = "SMAP\nApkUpdates.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ApkUpdates.kt\ncom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,287:1\n1#2:288\n*E\n"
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
    c = "com.yefeng.majmax.hookprobe.manager.ApkUpdatesKt$ApkUpdateActions$install$1"
    f = "ApkUpdates.kt"
    i = {
        0x0
    }
    l = {
        0xb7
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
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $file:Ljava/io/File;

.field final synthetic $installError$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $installing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroid/content/Context;Ljava/io/File;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$file:Ljava/io/File;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$installError$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$installing$delegate:Landroidx/compose/runtime/MutableState;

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

    new-instance v7, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$context:Landroid/content/Context;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$file:Ljava/io/File;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$installError$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$installing$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroid/content/Context;Ljava/io/File;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/coroutines/Continuation;

    return-object v7
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 182
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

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

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    .line 183
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$context:Landroid/content/Context;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$file:Ljava/io/File;

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    :try_start_1
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v6

    check-cast v6, Lkotlin/coroutines/CoroutineContext;

    new-instance v7, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1$verified$1$1;

    invoke-direct {v7, v1, v4, v5, v2}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1$verified$1$1;-><init>(Landroid/content/Context;Ljava/io/File;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function2;

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->L$0:Ljava/lang/Object;

    iput v3, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->label:I

    invoke-static {v6, v7, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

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

    .line 185
    :goto_1
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    instance-of v1, v0, Ljava/util/concurrent/CancellationException;

    if-eqz v1, :cond_3

    move-object v2, v0

    check-cast v2, Ljava/util/concurrent/CancellationException;

    :cond_3
    if-nez v2, :cond_9

    .line 186
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 187
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    invoke-virtual {v0, v2}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->discardInvalid(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;)V

    .line 188
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$installError$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_5

    :cond_4
    const-string p1, "\u5b89\u88c5\u5305\u6821\u9a8c\u5931\u8d25\uff0c\u8bf7\u91cd\u65b0\u4e0b\u8f7d"

    :cond_5
    invoke-static {v0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->access$ApkUpdateActions$lambda$7(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 189
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$installing$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->access$ApkUpdateActions$lambda$4(Landroidx/compose/runtime/MutableState;Z)V

    .line 190
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 192
    :cond_6
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$file:Ljava/io/File;

    :try_start_2
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 193
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;

    invoke-virtual {v2, p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->installIntent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 194
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 192
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 194
    :goto_2
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$installError$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_7

    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u7cfb\u7edf\u5b89\u88c5\u754c\u9762"

    :cond_7
    invoke-static {v0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->access$ApkUpdateActions$lambda$7(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 195
    :cond_8
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;->$installing$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->access$ApkUpdateActions$lambda$4(Landroidx/compose/runtime/MutableState;Z)V

    .line 196
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 185
    :cond_9
    throw v2
.end method
