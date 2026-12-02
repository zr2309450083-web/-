.class final Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ModuleEmbedding.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->export(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Landroid/net/Uri;)V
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
    value = "SMAP\nModuleEmbedding.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ModuleEmbedding.kt\ncom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,488:1\n1#2:489\n*E\n"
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
    c = "com.yefeng.majmax.hookprobe.manager.ModuleEmbedding$export$1"
    f = "ModuleEmbedding.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $app:Landroid/content/Context;

.field final synthetic $artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

.field final synthetic $uri:Landroid/net/Uri;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Landroid/content/Context;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$app:Landroid/content/Context;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$uri:Landroid/net/Uri;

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

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$app:Landroid/content/Context;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$uri:Landroid/net/Uri;

    invoke-direct {v0, v1, v2, p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Landroid/content/Context;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 198
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->label:I

    if-nez v0, :cond_3

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    .line 200
    :try_start_0
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p1

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getBytes()J

    move-result-wide v4

    cmp-long p1, v2, v4

    if-nez p1, :cond_2

    .line 201
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;

    new-instance v2, Ljava/io/FileInputStream;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getFile()Ljava/io/File;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v2, Ljava/io/InputStream;

    invoke-virtual {p1, v2}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->sha256(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getSha256()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 204
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$app:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$uri:Landroid/net/Uri;

    const-string v3, "wt"

    invoke-virtual {p1, v2, v3}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const-string v2, "export"

    if-eqz p1, :cond_1

    .line 206
    :try_start_1
    check-cast p1, Ljava/io/Closeable;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    move-object v4, p1

    check-cast v4, Ljava/io/OutputStream;

    new-instance v5, Ljava/io/FileInputStream;

    .line 207
    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getFile()Ljava/io/File;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v5, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    move-object v6, v5

    check-cast v6, Ljava/io/FileInputStream;

    .line 208
    check-cast v6, Ljava/io/InputStream;

    const/high16 v7, 0x100000

    invoke-static {v6, v4, v7}, Lkotlin/io/ByteStreamsKt;->copyTo(Ljava/io/InputStream;Ljava/io/OutputStream;I)J

    move-result-wide v6

    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getBytes()J

    move-result-wide v3

    cmp-long v3, v6, v3

    if-nez v3, :cond_0

    .line 211
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 207
    :try_start_4
    invoke-static {v5, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 212
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 206
    :try_start_5
    invoke-static {p1, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 213
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->access$getMutable$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    new-instance v10, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 214
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->DONE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    const/16 v8, 0x51

    const/4 v9, 0x0

    const/4 v1, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v0, v10

    .line 213
    invoke-direct/range {v0 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;-><init>(ZLjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Ljava/lang/String;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {p1, v10}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_1

    .line 209
    :cond_0
    :try_start_6
    new-instance v3, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    invoke-direct {v3, v2, v1, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :catchall_0
    move-exception v0

    .line 207
    :try_start_7
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :catchall_1
    move-exception v1

    :try_start_8
    invoke-static {v5, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    move-exception v0

    .line 206
    :try_start_9
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :catchall_3
    move-exception v1

    :try_start_a
    invoke-static {p1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    .line 205
    :cond_1
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    invoke-direct {p1, v2, v1, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw p1

    .line 202
    :cond_2
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const-string v2, "artifact"

    invoke-direct {p1, v2, v1, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 217
    :catchall_4
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$app:Landroid/content/Context;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding$export$1;->$uri:Landroid/net/Uri;

    :try_start_b
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, p0}, Landroid/provider/DocumentsContract;->deleteDocument(Landroid/content/ContentResolver;Landroid/net/Uri;)Z

    move-result p0

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_0

    :catchall_5
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    :goto_0
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->access$getMutable$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->access$getMutable$p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;

    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->IDLE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    const/16 v8, 0x6a

    const/4 v9, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const-string v5, "export"

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v0 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;ZLjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Ljava/lang/String;ZZILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 220
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 198
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
