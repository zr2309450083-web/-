.class final Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ModuleEmbeddingScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt;->ModuleEmbeddingScreen(Landroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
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
    c = "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1"
    f = "ModuleEmbeddingScreen.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

.field final synthetic $currentInstallation:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

.field final synthetic $currentWork:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;

.field final synthetic $installedNow:Z

.field final synthetic $onMessage:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $reportedSuccess$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

.field final synthetic $work$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;",
            ">;"
        }
    .end annotation
.end field

.field label:I


# direct methods
.method constructor <init>(ZLcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$installedNow:Z

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$currentInstallation:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$currentWork:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$onMessage:Lkotlin/jvm/functions/Function1;

    iput-object p7, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$work$delegate:Landroidx/compose/runtime/State;

    iput-object p8, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$reportedSuccess$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$installedNow:Z

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$currentInstallation:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$currentWork:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$onMessage:Lkotlin/jvm/functions/Function1;

    iget-object v7, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$work$delegate:Landroidx/compose/runtime/State;

    iget-object v8, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$reportedSuccess$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, p1

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;-><init>(ZLcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 89
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->label:I

    if-nez v0, :cond_7

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 91
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$work$delegate:Landroidx/compose/runtime/State;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt;->access$ModuleEmbeddingScreen$lambda$2(Landroidx/compose/runtime/State;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;->getBusy()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    :cond_0
    move-object p1, v0

    goto :goto_2

    .line 92
    :cond_1
    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$installedNow:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$currentInstallation:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->getError()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    move-object p1, v0

    :goto_0
    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;->getPackageName()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "installed:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 93
    :cond_3
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$currentWork:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;->getSaved()Z

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getSha256()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_4
    move-object p1, v0

    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "saved:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_2
    if-eqz p1, :cond_6

    .line 96
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$reportedSuccess$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt;->access$ModuleEmbeddingScreen$lambda$54(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 98
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$onMessage:Lkotlin/jvm/functions/Function1;

    const/4 v2, 0x0

    const/4 v3, 0x2

    const-string v4, "installed"

    invoke-static {p1, v4, v2, v3, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "\u5b89\u88c5\u6210\u529f\uff0c\u751f\u6210\u7684\u5b89\u88c5\u5305\u5df2\u81ea\u52a8\u6e05\u7406\u3002"

    goto :goto_3

    .line 99
    :cond_5
    const-string v0, "APK \u5df2\u5bfc\u51fa\u5230\u6240\u9009\u4f4d\u7f6e\u3002"

    .line 98
    :goto_3
    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    :cond_6
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1;->$reportedSuccess$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt;->access$ModuleEmbeddingScreen$lambda$55(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 102
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 89
    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
