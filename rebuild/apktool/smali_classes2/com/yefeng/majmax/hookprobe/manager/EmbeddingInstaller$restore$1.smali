.class final Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "EmbeddingInstaller.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->restore(Landroid/content/Context;)V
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
    c = "com.yefeng.majmax.hookprobe.manager.EmbeddingInstaller$restore$1"
    f = "EmbeddingInstaller.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $app:Landroid/content/Context;

.field final synthetic $pending:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->$pending:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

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

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->$app:Landroid/content/Context;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->$pending:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    invoke-direct {v0, v1, p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;-><init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 167
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->label:I

    if-nez v0, :cond_5

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    .line 168
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->$app:Landroid/content/Context;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->$pending:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 170
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getArtifact()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    const-string v2, "getApplicationInfo(...)"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 171
    new-instance v2, Ljava/io/File;

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 172
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getArtifact()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getBytes()J

    move-result-wide v5

    cmp-long p1, v3, v5

    if-nez p1, :cond_0

    .line 173
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v3, Ljava/io/InputStream;

    invoke-virtual {p1, v3}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->sha256(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getArtifact()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getSha256()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 168
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 174
    :goto_1
    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object p1, v0

    :cond_1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 176
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->$app:Landroid/content/Context;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->access$pending(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getToken()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->$pending:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getToken()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    :cond_3
    if-eqz p1, :cond_4

    .line 177
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->$app:Landroid/content/Context;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->$pending:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    invoke-static {p1, v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->access$complete(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;)V

    goto :goto_3

    :cond_4
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->$app:Landroid/content/Context;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;->$pending:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    const-string v1, "install"

    invoke-static {p1, v0, p0, v1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->access$terminalFailure(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;Ljava/lang/String;)V

    .line 178
    :goto_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 167
    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
