.class final Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ModuleEmbedding.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->build(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;)V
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
    value = "SMAP\nModuleEmbedding.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ModuleEmbedding.kt\ncom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,488:1\n1#2:489\n3829#3:490\n4344#3,2:491\n1863#4,2:493\n*S KotlinDebug\n*F\n+ 1 ModuleEmbedding.kt\ncom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1\n*L\n174#1:490\n174#1:491,2\n176#1:493,2\n*E\n"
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
    c = "com.yefeng.majmax.hookprobe.manager.ModuleEmbedding$build$1"
    f = "ModuleEmbedding.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $app:Landroid/content/Context;

.field final synthetic $mode:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

.field final synthetic $target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

.field label:I


# direct methods
.method public static synthetic $r8$lambda$-CAbz5wS8cw5KDg4MqaHpRtvOZk(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->invokeSuspend$lambda$2(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$sLob43cx3eqv0-jXu51mhq24BsU(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->invokeSuspend$lambda$1(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$mode:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$1(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;)Lkotlin/Unit;
    .locals 1

    .line 152
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;

    invoke-static {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->access$phase(Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final invokeSuspend$lambda$2(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;)Lkotlin/Unit;
    .locals 1

    .line 159
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;

    invoke-static {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->access$phase(Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;)V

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

    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$app:Landroid/content/Context;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$mode:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    invoke-direct {p1, v0, v1, p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;-><init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 31

    move-object/from16 v1, p0

    const-string v0, "-"

    const-string v2, "getName(...)"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 128
    iget v3, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->label:I

    if-nez v3, :cond_16

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 129
    new-instance v3, Ljava/io/File;

    iget-object v4, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$app:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "module-embedding"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 130
    new-instance v4, Ljava/io/File;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v12, "work-"

    invoke-direct {v6, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v5, 0x0

    const/4 v13, 0x2

    const/4 v14, 0x0

    .line 132
    :try_start_0
    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;

    iget-object v7, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$app:Landroid/content/Context;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->root$MajsoulHookProbe_arm64Release(Landroid/content/Context;)Ljava/io/File;

    .line 133
    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;

    iget-object v7, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$app:Landroid/content/Context;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v6, v7, v3}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->access$cleanInterruptedWork(Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;Landroid/content/Context;Ljava/io/File;)V

    .line 134
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v6

    if-eqz v6, :cond_d

    .line 135
    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;

    iget-object v7, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$app:Landroid/content/Context;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->readiness(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingEngineStatus;

    move-result-object v6

    invoke-virtual {v6}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingEngineStatus;->getReady()Z

    move-result v6

    if-eqz v6, :cond_c

    .line 136
    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;

    iget-object v7, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$app:Landroid/content/Context;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v8, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    invoke-virtual {v6, v7, v8}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->inspect(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;

    move-result-object v6

    .line 137
    invoke-virtual {v6}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->getStatus()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;

    move-result-object v7

    sget-object v8, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;->NOT_INSTALLED:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;

    if-eq v7, v8, :cond_b

    .line 138
    invoke-virtual {v6}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->getStatus()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;

    move-result-object v7

    sget-object v8, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;->UNREADABLE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;

    if-eq v7, v8, :cond_a

    .line 139
    invoke-virtual {v6}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->getSplit()Z

    move-result v7

    if-nez v7, :cond_9

    .line 140
    iget-object v7, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$mode:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    sget-object v8, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;->UPDATE_MODULE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    if-ne v7, v8, :cond_1

    invoke-virtual {v6}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->getStatus()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;

    move-result-object v6

    sget-object v7, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;->CURRENT_MODULE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;

    if-ne v6, v7, :cond_0

    goto :goto_0

    .line 141
    :cond_0
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const-string v6, "not_embedded"

    invoke-direct {v0, v6, v14, v13, v14}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0

    .line 144
    :cond_1
    :goto_0
    iget-object v6, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$app:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    iget-object v7, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    invoke-virtual {v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7, v5}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    const-string v7, "getApplicationInfo(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 145
    new-instance v7, Ljava/io/File;

    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 146
    new-instance v8, Ljava/io/File;

    iget-object v6, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$app:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v8, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 147
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v9

    int-to-long v5, v13

    mul-long/2addr v9, v5

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v15

    mul-long/2addr v15, v5

    add-long/2addr v9, v15

    const-wide/32 v5, 0x4000000

    add-long/2addr v9, v5

    .line 148
    invoke-virtual {v3}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v5

    cmp-long v5, v5, v9

    if-ltz v5, :cond_8

    .line 150
    iget-object v5, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$mode:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;->UPDATE_MODULE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    if-ne v5, v6, :cond_2

    .line 151
    sget-object v5, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;

    invoke-virtual {v5, v7, v8}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->checkAbi(Ljava/io/File;Ljava/io/File;)V

    .line 152
    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;

    iget-object v5, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;->getPackageName()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1$$ExternalSyntheticLambda0;

    invoke-direct {v11}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1$$ExternalSyntheticLambda0;-><init>()V

    move-object v9, v4

    invoke-virtual/range {v6 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->update(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Ljava/io/File;

    move-result-object v5

    goto :goto_1

    .line 154
    :cond_2
    sget-object v5, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;

    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->EXTRACTING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    invoke-static {v5, v6}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->access$phase(Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;)V

    .line 155
    sget-object v5, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;

    invoke-virtual {v5, v7, v8, v4}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->prepareInputs(Ljava/io/File;Ljava/io/File;Ljava/io/File;)Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;

    move-result-object v5

    .line 156
    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;

    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->getOriginal()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v6, v7, v8}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->checkAbi(Ljava/io/File;Ljava/io/File;)V

    .line 157
    sget-object v15, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;

    .line 158
    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->getOriginal()Ljava/io/File;

    move-result-object v16

    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->getModules()Ljava/util/List;

    move-result-object v17

    new-instance v5, Ljava/io/File;

    const-string v6, "patched"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v6, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    invoke-virtual {v6}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;->getPackageName()Ljava/lang/String;

    move-result-object v19

    new-instance v20, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1$$ExternalSyntheticLambda1;

    invoke-direct/range {v20 .. v20}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1$$ExternalSyntheticLambda1;-><init>()V

    move-object/from16 v18, v5

    .line 157
    invoke-virtual/range {v15 .. v20}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->patch(Ljava/io/File;Ljava/util/List;Ljava/io/File;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Ljava/io/File;

    move-result-object v5

    .line 161
    :goto_1
    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;

    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v7, Ljava/io/InputStream;

    invoke-virtual {v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->sha256(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v20

    .line 162
    new-instance v6, Ljava/io/File;

    iget-object v7, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    invoke-virtual {v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "-lspatched.apk"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 163
    invoke-virtual {v5, v6}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 164
    new-instance v5, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    iget-object v7, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    invoke-virtual {v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;->getPackageName()Ljava/lang/String;

    move-result-object v16

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v18

    const-string v21, "0.9.8"

    iget-object v7, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$mode:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    move-object v15, v5

    move-object/from16 v17, v6

    move-object/from16 v22, v7

    invoke-direct/range {v15 .. v22}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;-><init>(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    :try_start_1
    sget-object v7, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;

    iget-object v8, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$app:Landroid/content/Context;

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v7, v8, v5}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->saveMetadata$MajsoulHookProbe_arm64Release(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 171
    :try_start_2
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->access$getMutable$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v7

    new-instance v8, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;

    iget-object v9, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;->getPackageName()Ljava/lang/String;

    move-result-object v23

    .line 172
    sget-object v24, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->DONE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    const/16 v29, 0x71

    const/16 v30, 0x0

    const/16 v22, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v21, v8

    move-object/from16 v25, v5

    .line 171
    invoke-direct/range {v21 .. v30}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;-><init>(ZLjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Ljava/lang/String;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v7, v8}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 174
    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_6

    iget-object v7, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    .line 490
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .line 491
    array-length v9, v5

    const/4 v10, 0x0

    :goto_2
    if-ge v10, v9, :cond_5

    aget-object v11, v5, v10

    .line 175
    invoke-static {v11, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_3

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;->getPackageName()Ljava/lang/String;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v18, v5

    move-object/from16 v19, v7

    const/4 v5, 0x2

    const/4 v7, 0x0

    const/4 v14, 0x0

    invoke-static {v15, v13, v14, v5, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_4

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v11}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "apk"

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 491
    invoke-interface {v8, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_3
    move-object/from16 v18, v5

    move-object/from16 v19, v7

    :cond_4
    :goto_3
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v5, v18

    move-object/from16 v7, v19

    const/4 v13, 0x2

    const/4 v14, 0x0

    goto :goto_2

    .line 492
    :cond_5
    check-cast v8, Ljava/util/List;

    .line 174
    check-cast v8, Ljava/lang/Iterable;

    .line 493
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    .line 176
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    .line 186
    :cond_6
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v3}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {v0, v12, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 187
    :goto_5
    invoke-static {v4}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    goto/16 :goto_8

    :catch_0
    move-exception v0

    .line 168
    :try_start_3
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 169
    throw v0

    .line 163
    :cond_7
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const-string v5, "storage"

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-direct {v0, v5, v7, v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0

    .line 148
    :cond_8
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const-string v5, "space"

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-direct {v0, v5, v7, v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0

    .line 139
    :cond_9
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const-string v5, "split"

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-direct {v0, v5, v7, v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0

    .line 138
    :cond_a
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const-string v5, "unreadable"

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-direct {v0, v5, v7, v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0

    .line 137
    :cond_b
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const-string v5, "not_installed"

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-direct {v0, v5, v7, v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0

    .line 135
    :cond_c
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const-string v5, "engine"

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-direct {v0, v5, v7, v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0

    .line 134
    :cond_d
    const-string v0, "Cannot create patch workspace"

    new-instance v5, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception v0

    .line 178
    :try_start_4
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->access$getMutable$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    invoke-interface {v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;

    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;->getPhase()Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    move-result-object v5

    .line 179
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->access$getMutable$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v6

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->access$getMutable$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v7

    invoke-interface {v7}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    move-object/from16 v18, v7

    check-cast v18, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;

    sget-object v21, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->IDLE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    .line 180
    instance-of v7, v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    if-eqz v7, :cond_e

    move-object v7, v0

    check-cast v7, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    goto :goto_6

    :cond_e
    const/4 v7, 0x0

    :goto_6
    if-eqz v7, :cond_f

    invoke-virtual {v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;->getCode()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_10

    :cond_f
    const-string v7, "patch"

    :cond_10
    move-object/from16 v23, v7

    const/16 v26, 0x6a

    const/16 v27, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    .line 179
    invoke-static/range {v18 .. v27}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;ZLjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Ljava/lang/String;ZZILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;

    move-result-object v7

    invoke-interface {v6, v7}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 181
    sget-object v18, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    iget-object v1, v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$build$1;->$app:Landroid/content/Context;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v20, "error"

    const-string v21, "embedding"

    const-string v22, "EMBEDDING_FAILED"

    .line 182
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "reason"

    instance-of v8, v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    if-eqz v8, :cond_11

    move-object v8, v0

    check-cast v8, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    goto :goto_7

    :cond_11
    const/4 v8, 0x0

    :goto_7
    if-eqz v8, :cond_12

    invoke-virtual {v8}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;->getCode()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_13

    :cond_12
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v8

    :cond_13
    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 183
    const-string v6, "stage"

    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 182
    const-string v5, "put(...)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v19, v1

    move-object/from16 v23, v0

    .line 181
    invoke-virtual/range {v18 .. v23}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 186
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v3}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {v0, v12, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto/16 :goto_5

    .line 190
    :cond_14
    :goto_8
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :catchall_1
    move-exception v0

    .line 186
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v3}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v5, 0x0

    invoke-static {v1, v12, v2, v3, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 187
    invoke-static {v4}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    :cond_15
    throw v0

    .line 128
    :cond_16
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
