.class final Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "EmbeddingInstaller.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->install(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;)V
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
    value = "SMAP\nEmbeddingInstaller.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EmbeddingInstaller.kt\ncom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,258:1\n1#2:259\n*E\n"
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
    c = "com.yefeng.majmax.hookprobe.manager.EmbeddingInstaller$install$1"
    f = "EmbeddingInstaller.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $app:Landroid/content/Context;

.field final synthetic $artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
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

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$app:Landroid/content/Context;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    invoke-direct {v0, v1, p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;-><init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 26

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 51
    iget v0, v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->label:I

    if-nez v0, :cond_a

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    .line 52
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object v2

    const-string v0, "getPackageInstaller(...)"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    new-instance v3, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    const/4 v0, -0x1

    iput v0, v3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v5, 0x0

    .line 56
    :try_start_0
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result v0

    const/4 v6, 0x2

    if-eqz v0, :cond_3

    .line 57
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;

    iget-object v7, v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$app:Landroid/content/Context;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v8, v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    invoke-virtual {v0, v7, v8}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->validateArtifact$MajsoulHookProbe_arm64Release(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;)V

    .line 58
    new-instance v0, Landroid/content/pm/PackageInstaller$SessionParams;

    const/4 v7, 0x1

    invoke-direct {v0, v7}, Landroid/content/pm/PackageInstaller$SessionParams;-><init>(I)V

    iget-object v8, v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    .line 59
    invoke-virtual {v8}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Landroid/content/pm/PackageInstaller$SessionParams;->setAppPackageName(Ljava/lang/String;)V

    .line 60
    invoke-virtual {v8}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getBytes()J

    move-result-wide v8

    invoke-virtual {v0, v8, v9}, Landroid/content/pm/PackageInstaller$SessionParams;->setSize(J)V

    const/4 v8, 0x4

    .line 61
    invoke-virtual {v0, v8}, Landroid/content/pm/PackageInstaller$SessionParams;->setInstallReason(I)V

    .line 62
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x1f

    if-lt v8, v9, :cond_0

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageInstaller$SessionParams;->setRequireUserAction(I)V

    .line 64
    :cond_0
    invoke-virtual {v2, v0}, Landroid/content/pm/PackageInstaller;->createSession(Landroid/content/pm/PackageInstaller$SessionParams;)I

    move-result v0

    iput v0, v3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 65
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    iget v11, v3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v8, "toString(...)"

    invoke-static {v12, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v13, v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    const/16 v15, 0x8

    const/16 v16, 0x0

    const/4 v14, 0x0

    move-object v10, v0

    invoke-direct/range {v10 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;-><init>(ILjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 66
    sget-object v8, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;

    iget-object v10, v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$app:Landroid/content/Context;

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v8, v10, v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->access$persist(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 68
    :try_start_1
    iget v8, v3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {v2, v8}, Landroid/content/pm/PackageInstaller;->openSession(I)Landroid/content/pm/PackageInstaller$Session;

    move-result-object v8

    check-cast v8, Ljava/io/Closeable;

    iget-object v11, v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    iget-object v10, v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$app:Landroid/content/Context;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    move-object v14, v8

    check-cast v14, Landroid/content/pm/PackageInstaller$Session;

    .line 69
    const-string v13, "base.apk"

    invoke-virtual {v11}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getBytes()J

    move-result-wide v16

    const-wide/16 v18, 0x0

    move-object v12, v14

    move-object v7, v14

    move-wide/from16 v14, v18

    invoke-virtual/range {v12 .. v17}, Landroid/content/pm/PackageInstaller$Session;->openWrite(Ljava/lang/String;JJ)Ljava/io/OutputStream;

    move-result-object v12

    check-cast v12, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :try_start_3
    move-object v13, v12

    check-cast v13, Ljava/io/OutputStream;

    new-instance v14, Ljava/io/FileInputStream;

    .line 70
    invoke-virtual {v11}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getFile()Ljava/io/File;

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v14, Ljava/io/Closeable;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    move-object v15, v14

    check-cast v15, Ljava/io/FileInputStream;

    .line 71
    check-cast v15, Ljava/io/InputStream;

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/high16 v4, 0x100000

    invoke-static {v15, v13, v4}, Lkotlin/io/ByteStreamsKt;->copyTo(Ljava/io/InputStream;Ljava/io/OutputStream;I)J

    move-result-wide v17

    invoke-virtual {v11}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getBytes()J

    move-result-wide v19

    cmp-long v4, v17, v19

    if-nez v4, :cond_2

    .line 72
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 70
    :try_start_5
    invoke-static {v14, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 73
    invoke-virtual {v7, v13}, Landroid/content/pm/PackageInstaller$Session;->fsync(Ljava/io/OutputStream;)V

    .line 74
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 69
    :try_start_6
    invoke-static {v12, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 75
    new-instance v4, Landroid/content/Intent;

    const-class v6, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallReceiver;

    invoke-direct {v4, v10, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v0

    const-string v4, "setData(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v9, :cond_1

    const/high16 v4, 0x2000000

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    const/high16 v6, 0x8000000

    or-int/2addr v4, v6

    .line 78
    iget v6, v3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-static {v10, v6, v0, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v0

    const-string v4, "getIntentSender(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->access$getMutable$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v4

    new-instance v6, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    invoke-virtual {v11}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getPackageName()Ljava/lang/String;

    move-result-object v18

    const/16 v24, 0x3a

    const/16 v25, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v17, v6

    invoke-direct/range {v17 .. v25}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;-><init>(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v4, v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 81
    sget-object v10, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;

    const/4 v14, 0x4

    const/4 v15, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->installationFinished$MajsoulHookProbe_arm64Release$default(Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;ZLjava/lang/String;ILjava/lang/Object;)V

    .line 82
    invoke-virtual {v7, v0}, Landroid/content/pm/PackageInstaller$Session;->commit(Landroid/content/IntentSender;)V

    .line 83
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 68
    :try_start_7
    invoke-static {v8, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    goto/16 :goto_4

    .line 71
    :cond_2
    :try_start_8
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const-string v4, "artifact"

    invoke-direct {v0, v4, v5, v6, v5}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :catchall_0
    move-exception v0

    move-object v4, v0

    .line 70
    :try_start_9
    throw v4
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :catchall_1
    move-exception v0

    move-object v6, v0

    :try_start_a
    invoke-static {v14, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v6
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :catchall_2
    move-exception v0

    move-object v4, v0

    .line 69
    :try_start_b
    throw v4
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    :catchall_3
    move-exception v0

    move-object v6, v0

    :try_start_c
    invoke-static {v12, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v6
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    :catchall_4
    move-exception v0

    move-object v4, v0

    .line 68
    :try_start_d
    throw v4
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    :catchall_5
    move-exception v0

    move-object v6, v0

    :try_start_e
    invoke-static {v8, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v6
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_0

    :catch_0
    move-exception v0

    move-object v4, v0

    const/4 v7, 0x1

    goto :goto_1

    .line 56
    :cond_3
    :try_start_f
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const-string v4, "install_permission"

    invoke-direct {v0, v4, v5, v6, v5}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_1

    :catch_1
    move-exception v0

    move-object v4, v0

    const/4 v7, 0x0

    :goto_1
    if-eqz v7, :cond_5

    .line 85
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;

    iget-object v6, v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$app:Landroid/content/Context;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0, v6}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->access$pending(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getSession()I

    move-result v0

    iget v6, v3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-ne v0, v6, :cond_4

    goto :goto_2

    :cond_4
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 86
    :cond_5
    :goto_2
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;

    iget-object v6, v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$app:Landroid/content/Context;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0, v6}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->access$clear(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;Landroid/content/Context;)V

    .line 87
    iget v0, v3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-ltz v0, :cond_6

    :try_start_10
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    iget v0, v3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {v2, v0}, Landroid/content/pm/PackageInstaller;->abandonSession(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    goto :goto_3

    :catchall_6
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    :cond_6
    :goto_3
    instance-of v0, v4, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    if-eqz v0, :cond_7

    move-object v5, v4

    check-cast v5, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    :cond_7
    if-eqz v5, :cond_8

    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;->getCode()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    :cond_8
    const-string v0, "install"

    .line 89
    :cond_9
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->access$getMutable$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v11

    new-instance v12, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    iget-object v2, v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/16 v9, 0x1e

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, v12

    move-object v8, v0

    invoke-direct/range {v2 .. v10}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;-><init>(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v11, v12}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 90
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;

    iget-object v1, v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v0}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->installationFinished$MajsoulHookProbe_arm64Release(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;ZLjava/lang/String;)V

    .line 92
    :goto_4
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 51
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
