.class final Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ApkUpdates.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->download(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;)V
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
    value = "SMAP\nApkUpdates.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ApkUpdates.kt\ncom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,287:1\n1#2:288\n3829#3:289\n4344#3,2:290\n1863#4,2:292\n*S KotlinDebug\n*F\n+ 1 ApkUpdates.kt\ncom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1\n*L\n81#1:289\n81#1:290,2\n82#1:292,2\n*E\n"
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
    c = "com.yefeng.majmax.hookprobe.manager.ApkUpdates$download$1"
    f = "ApkUpdates.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $app:Landroid/content/Context;

.field final synthetic $release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method public static synthetic $r8$lambda$-uMbS1swC0Gxi_A15wha0hYGdCg(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Ljava/io/File;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->invokeSuspend$lambda$5(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Ljava/io/File;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$LhVsePuTaX_muoEskhzMYwwbadQ(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/internal/Ref$LongRef;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;JJ)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->invokeSuspend$lambda$4(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/internal/Ref$LongRef;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;JJ)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$4(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/internal/Ref$LongRef;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;JJ)Lkotlin/Unit;
    .locals 16

    move-object/from16 v0, p1

    .line 68
    invoke-interface/range {p0 .. p0}, Lkotlinx/coroutines/CoroutineScope;->getCoroutineContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/JobKt;->ensureActive(Lkotlin/coroutines/CoroutineContext;)V

    .line 69
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    const-wide/16 v1, 0x0

    cmp-long v3, p3, v1

    if-eqz v3, :cond_0

    .line 70
    iget-wide v3, v0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    sub-long v3, v12, v3

    const-wide/16 v5, 0xc8

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    cmp-long v3, p3, p5

    if-nez v3, :cond_3

    .line 71
    :cond_0
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->access$getMutableState$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v14

    invoke-static/range {p5 .. p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    cmp-long v1, v4, v1

    if-lez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    goto :goto_1

    :cond_2
    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;->getBytes()J

    move-result-wide v1

    :goto_1
    move-wide v6, v1

    new-instance v15, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;

    const/4 v3, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x30

    const/4 v11, 0x0

    move-object v1, v15

    move-object/from16 v2, p2

    move-wide/from16 v4, p3

    invoke-direct/range {v1 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;ZJJLjava/io/File;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v14, v15}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 72
    iput-wide v12, v0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 74
    :cond_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final invokeSuspend$lambda$5(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Ljava/io/File;)Lkotlin/Unit;
    .locals 1

    .line 74
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, p0, p2, p1}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->verify$MajsoulHookProbe_arm64Release(Landroid/content/Context;Ljava/io/File;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$app:Landroid/content/Context;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    invoke-direct {v0, v1, p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;-><init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 57
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->label:I

    if-nez v0, :cond_f

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    .line 58
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "updates"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 59
    new-instance v1, Ljava/io/File;

    const-string v2, "update.part"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 60
    new-instance v10, Ljava/io/File;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;->getVersionCode()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v9, "update-"

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".apk"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v10, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 62
    :try_start_0
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;->getUrl()Ljava/lang/String;

    move-result-object v2

    const-string v3, "https://github.com/YeFeng233/lsp-majsoul-unlock/releases/download/"

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v13, 0x0

    invoke-static {v2, v3, v13, v12, v11}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 63
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;->isOrigin(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 64
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "\u65e0\u6cd5\u521b\u5efa\u66f4\u65b0\u76ee\u5f55"

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 65
    :cond_1
    :goto_0
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$app:Landroid/content/Context;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4, v2, v10, v3}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->verify$MajsoulHookProbe_arm64Release(Landroid/content/Context;Ljava/io/File;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    :try_start_2
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    :goto_1
    invoke-static {v2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 66
    :cond_2
    new-instance v2, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    .line 67
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$app:Landroid/content/Context;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;->getUrl()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    new-instance v7, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1$$ExternalSyntheticLambda0;

    invoke-direct {v7, p1, v2, v6}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1$$ExternalSyntheticLambda0;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/internal/Ref$LongRef;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;)V

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$app:Landroid/content/Context;

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    new-instance v8, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1$$ExternalSyntheticLambda1;

    invoke-direct {v8, v2, v6}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;)V

    move-object v6, v1

    invoke-virtual/range {v3 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;->downloadApk(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;)V

    .line 75
    invoke-interface {p1}, Lkotlinx/coroutines/CoroutineScope;->getCoroutineContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object v2

    invoke-static {v2}, Lkotlinx/coroutines/JobKt;->ensureActive(Lkotlin/coroutines/CoroutineContext;)V

    .line 76
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    const-string p1, "\u65e0\u6cd5\u66ff\u6362\u5b89\u88c5\u5305"

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 77
    :cond_4
    :goto_2
    invoke-virtual {v1, v10}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 79
    :cond_5
    invoke-interface {p1}, Lkotlinx/coroutines/CoroutineScope;->getCoroutineContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/JobKt;->ensureActive(Lkotlin/coroutines/CoroutineContext;)V

    .line 81
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 289
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 290
    array-length v2, p1

    move v3, v13

    :goto_3
    if-ge v3, v2, :cond_7

    aget-object v4, p1, v3

    .line 81
    invoke-static {v4, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "getName(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v9, v13, v12, v11}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v4}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "apk"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 290
    invoke-interface {v0, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 291
    :cond_7
    check-cast v0, Ljava/util/List;

    .line 81
    check-cast v0, Ljava/lang/Iterable;

    .line 292
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 82
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_4

    .line 83
    :cond_8
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->access$getMutableState$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v8

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    const/16 v12, 0x22

    const/4 v13, 0x0

    const/4 v5, 0x0

    const/4 v11, 0x0

    move-object v3, v0

    invoke-direct/range {v3 .. v13}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;ZJJLjava/io/File;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {p1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_5

    .line 77
    :cond_9
    const-string p1, "\u65e0\u6cd5\u4fdd\u5b58\u5b89\u88c5\u5305"

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 63
    :cond_a
    const-string p1, "\u5b89\u88c5\u5305\u5fc5\u987b\u6765\u81ea\u5f53\u524d\u4ed3\u5e93\u7684\u53d1\u5e03\u9644\u4ef6"

    .line 62
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p0

    goto :goto_6

    :catch_0
    move-exception p1

    .line 88
    :try_start_3
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->access$getMutableState$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    new-instance v13, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    invoke-virtual {p1}, Ljava/lang/Exception;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_b

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_c

    :cond_b
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    :cond_c
    if-eqz p0, :cond_d

    const/16 p1, 0xb4

    invoke-static {p0, p1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_e

    :cond_d
    const-string p0, "\u4e0b\u8f7d\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5"

    :cond_e
    move-object v10, p0

    const/16 v11, 0x1e

    const/4 v12, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    move-object v2, v13

    invoke-direct/range {v2 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;ZJJLjava/io/File;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v0, v13}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 90
    :goto_5
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 92
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    :catch_1
    move-exception p1

    .line 85
    :try_start_4
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->access$getMutableState$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    new-instance v13, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$release:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    const/16 v11, 0x3e

    const/4 v12, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v2, v13

    invoke-direct/range {v2 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;ZJJLjava/io/File;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v0, v13}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 86
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 90
    :goto_6
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    throw p0

    .line 57
    :cond_f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
