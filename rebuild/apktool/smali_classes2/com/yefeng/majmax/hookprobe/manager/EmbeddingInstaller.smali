.class public final Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;
.super Ljava/lang/Object;
.source "EmbeddingInstaller.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEmbeddingInstaller.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EmbeddingInstaller.kt\ncom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,258:1\n1#2:259\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000V\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\n\u0008\u00c1\u0002\u0018\u00002\u00020\u0001:\u0001+B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013J\u0016\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u0017J\u0016\u0010\u0018\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0019\u001a\u00020\u001aJ\u0006\u0010\u001b\u001a\u00020\u0015J\u0006\u0010\u001c\u001a\u00020\u0015J\u000e\u0010\u001d\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u0013J\u0016\u0010\u001e\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u0017J\u000e\u0010\u001f\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u0013J\u0018\u0010 \u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010!\u001a\u00020\"H\u0002J \u0010#\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010!\u001a\u00020\"2\u0006\u0010$\u001a\u00020\u000eH\u0002J\u001d\u0010%\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u0017H\u0000\u00a2\u0006\u0002\u0008&J\u001d\u0010\'\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u0017H\u0000\u00a2\u0006\u0002\u0008(J\u0018\u0010)\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010!\u001a\u00020\"H\u0002J\u0012\u0010!\u001a\u0004\u0018\u00010\"2\u0006\u0010\u0012\u001a\u00020\u0013H\u0002J\u0010\u0010*\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u0013H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00080\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u000e\u0010\r\u001a\u00020\u000eX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000eX\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006,"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;",
        "",
        "<init>",
        "()V",
        "scope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "mutable",
        "Lkotlinx/coroutines/flow/MutableStateFlow;",
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;",
        "state",
        "Lkotlinx/coroutines/flow/StateFlow;",
        "getState",
        "()Lkotlinx/coroutines/flow/StateFlow;",
        "PREFS",
        "",
        "RECORD",
        "hasPending",
        "",
        "context",
        "Landroid/content/Context;",
        "install",
        "",
        "artifact",
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;",
        "result",
        "intent",
        "Landroid/content/Intent;",
        "confirmationLaunched",
        "confirmationFailed",
        "cancel",
        "retry",
        "restore",
        "complete",
        "pending",
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;",
        "terminalFailure",
        "code",
        "validateArtifact",
        "validateArtifact$MajsoulHookProbe_arm64Release",
        "cleanupInstalledArtifact",
        "cleanupInstalledArtifact$MajsoulHookProbe_arm64Release",
        "persist",
        "clear",
        "Pending",
        "MajsoulHookProbe_arm64Release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;

.field private static final PREFS:Ljava/lang/String; = "embedding-install-session"

.field private static final RECORD:Ljava/lang/String; = "pending"

.field private static final mutable:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;",
            ">;"
        }
    .end annotation
.end field

.field private static final scope:Lkotlinx/coroutines/CoroutineScope;

.field private static final state:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 10

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 35
    invoke-static {v0, v1, v0}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/CompletableJob;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->scope:Lkotlinx/coroutines/CoroutineScope;

    .line 36
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    const/16 v8, 0x3f

    const/4 v9, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;-><init>(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 37
    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->state:Lkotlinx/coroutines/flow/StateFlow;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$clear(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;Landroid/content/Context;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->clear(Landroid/content/Context;)V

    return-void
.end method

.method public static final synthetic access$complete(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->complete(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;)V

    return-void
.end method

.method public static final synthetic access$getMutable$p()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 1

    .line 34
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object v0
.end method

.method public static final synthetic access$pending(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->pending(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$persist(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->persist(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;)V

    return-void
.end method

.method public static final synthetic access$terminalFailure(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->terminalFailure(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;Ljava/lang/String;)V

    return-void
.end method

.method private final declared-synchronized clear(Landroid/content/Context;)V
    .locals 2

    monitor-enter p0

    .line 248
    :try_start_0
    const-string v0, "embedding-install-session"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "pending"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 249
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private final declared-synchronized complete(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;)V
    .locals 13

    monitor-enter p0

    .line 183
    :try_start_0
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->pending(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getToken()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getToken()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    monitor-exit p0

    return-void

    .line 184
    :cond_1
    :try_start_1
    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getSuccess()Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v7, 0x7

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v2, p2

    invoke-static/range {v2 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;ILjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;ZILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->persist(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;)V

    .line 185
    :cond_2
    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getArtifact()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->cleanupInstalledArtifact$MajsoulHookProbe_arm64Release(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;)Z

    move-result v0

    .line 186
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v12, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getArtifact()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    move-result-object v3

    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getPackageName()Ljava/lang/String;

    move-result-object v4

    if-eqz v0, :cond_3

    move-object v9, v1

    goto :goto_1

    .line 187
    :cond_3
    const-string v3, "cleanup"

    move-object v9, v3

    :goto_1
    const/16 v10, 0xe

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, v12

    .line 186
    invoke-direct/range {v3 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;-><init>(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v2, v12}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 188
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getArtifact()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    move-result-object p2

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    const-string v1, "cleanup"

    :goto_2
    invoke-virtual {v2, p2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->installationFinished$MajsoulHookProbe_arm64Release(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;ZLjava/lang/String;)V

    if-eqz v0, :cond_5

    .line 189
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->clear(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 190
    :cond_5
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private final pending(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;
    .locals 13

    .line 234
    const-string v0, "getString(...)"

    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;

    .line 235
    new-instance p0, Lorg/json/JSONObject;

    const-string v2, "embedding-install-session"

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "pending"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    return-object v1

    :cond_0
    invoke-direct {p0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 236
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;

    invoke-virtual {v2, p1}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->root$MajsoulHookProbe_arm64Release(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    .line 237
    new-instance v2, Ljava/io/File;

    const-string v3, "file"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v6

    .line 238
    const-string v2, "package"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 239
    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-static {v2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "Failed requirement."

    if-eqz p1, :cond_2

    :try_start_1
    new-instance p1, Lkotlin/text/Regex;

    const-string v3, "[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z0-9_]+)+"

    invoke-direct {p1, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v3, v5

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {p1, v3}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 240
    new-instance p1, Lkotlin/text/Regex;

    sget-object v3, Lkotlin/text/Regex;->Companion:Lkotlin/text/Regex$Companion;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3, v5}, Lkotlin/text/Regex$Companion;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-[0-9a-f-]{36}-lspatched\\.apk"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p1, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "getName(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {p1, v3}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 241
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    const-string v2, "session"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "token"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 242
    new-instance v12, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v4, "bytes"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v7

    const-string v4, "sha256"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "moduleVersion"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 243
    const-string v0, "mode"

    const-string v4, "EMBED"

    invoke-virtual {p0, v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "optString(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;->valueOf(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    move-result-object v11

    move-object v4, v12

    .line 242
    invoke-direct/range {v4 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;-><init>(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;)V

    .line 243
    const-string v0, "success"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    .line 241
    invoke-direct {p1, v2, v3, v12, p0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;-><init>(ILjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Z)V

    .line 234
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    .line 240
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 239
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    .line 234
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 244
    :goto_0
    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    move-object v1, p0

    :goto_1
    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    return-object v1
.end method

.method private final declared-synchronized persist(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;)V
    .locals 4

    monitor-enter p0

    .line 227
    :try_start_0
    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getArtifact()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    move-result-object v0

    .line 228
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "session"

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getSession()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "token"

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getToken()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "success"

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getSuccess()Z

    move-result p2

    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p2

    .line 229
    const-string v1, "package"

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v1, "file"

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v1, "bytes"

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getBytes()J

    move-result-wide v2

    invoke-virtual {p2, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p2

    .line 230
    const-string v1, "sha256"

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getSha256()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v1, "moduleVersion"

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getModuleVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v1, "mode"

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getMode()Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    .line 231
    const-string v0, "embedding-install-session"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "pending"

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    .line 232
    monitor-exit p0

    return-void

    .line 231
    :cond_0
    :try_start_1
    const-string p1, "Check failed."

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private final declared-synchronized terminalFailure(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;Ljava/lang/String;)V
    .locals 11

    monitor-enter p0

    .line 194
    :try_start_0
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->pending(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getToken()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getToken()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    monitor-exit p0

    return-void

    .line 195
    :cond_1
    :try_start_1
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v10, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getArtifact()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/16 v8, 0x1e

    const/4 v9, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v10

    move-object v7, p3

    invoke-direct/range {v1 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;-><init>(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v0, v10}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 196
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getArtifact()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    move-result-object p2

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1, p3}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->installationFinished$MajsoulHookProbe_arm64Release(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;ZLjava/lang/String;)V

    .line 197
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->clear(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 198
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method


# virtual methods
.method public final declared-synchronized cancel(Landroid/content/Context;)V
    .locals 12

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 140
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->pending(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    .line 141
    :cond_0
    :try_start_1
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getSuccess()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->complete(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p0

    return-void

    .line 142
    :cond_1
    :try_start_2
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object v1

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getSession()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageInstaller;->abandonSession(I)V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_3
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    :goto_0
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v11, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getArtifact()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v8, "install_cancelled"

    const/16 v9, 0x1e

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, v11

    invoke-direct/range {v2 .. v10}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;-><init>(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v1, v11}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 144
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getArtifact()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    move-result-object v0

    const-string v2, "install_cancelled"

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3, v2}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->installationFinished$MajsoulHookProbe_arm64Release(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;ZLjava/lang/String;)V

    .line 145
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->clear(Landroid/content/Context;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 146
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p1
.end method

.method public final cleanupInstalledArtifact$MajsoulHookProbe_arm64Release(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;)Z
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "artifact"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 214
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;

    invoke-virtual {v0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->root$MajsoulHookProbe_arm64Release(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    .line 215
    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    .line 216
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    .line 217
    new-instance v1, Lkotlin/text/Regex;

    sget-object v3, Lkotlin/text/Regex;->Companion:Lkotlin/text/Regex$Companion;

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lkotlin/text/Regex$Companion;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-[0-9a-f-]{36}-lspatched\\.apk"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "getName(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 218
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 219
    :cond_1
    new-instance v1, Landroid/util/AtomicFile;

    new-instance v2, Ljava/io/File;

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getPackageName()Ljava/lang/String;

    move-result-object p2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, ".json"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v2, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    const/4 p1, 0x0

    .line 220
    :try_start_0
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;

    invoke-virtual {v1}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object p0

    const-string p2, "openRead(...)"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/io/InputStream;

    sget-object p2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, p0, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v2, Ljava/io/Reader;

    instance-of p0, v2, Ljava/io/BufferedReader;

    if-eqz p0, :cond_2

    check-cast v2, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/io/BufferedReader;

    const/16 p2, 0x2000

    invoke-direct {p0, v2, p2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v2, p0

    :goto_0
    check-cast v2, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object p0, v2

    check-cast p0, Ljava/io/BufferedReader;

    new-instance p2, Lorg/json/JSONObject;

    check-cast p0, Ljava/io/Reader;

    invoke-static {p0}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "file"

    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {v2, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p0

    :try_start_3
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-static {v2, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_1
    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_2

    :cond_3
    move-object p1, p0

    :goto_2
    check-cast p1, Ljava/lang/String;

    .line 221
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {v1}, Landroid/util/AtomicFile;->delete()V

    :cond_4
    const/4 p0, 0x1

    return p0

    :cond_5
    :goto_3
    return v2
.end method

.method public final confirmationFailed()V
    .locals 10

    .line 135
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    const/16 v8, 0x17

    const/4 v9, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "install"

    invoke-static/range {v1 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    move-result-object v0

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final confirmationLaunched()V
    .locals 10

    .line 131
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    const/16 v8, 0x37

    const/4 v9, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v1 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    move-result-object v0

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final getState()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;",
            ">;"
        }
    .end annotation

    .line 37
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->state:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final hasPending(Landroid/content/Context;)Z
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    const-string p0, "embedding-install-session"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string p1, "pending"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public final declared-synchronized install(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;)V
    .locals 19

    move-object/from16 v0, p2

    monitor-enter p0

    :try_start_0
    const-string v1, "context"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "artifact"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    invoke-virtual/range {p0 .. p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->hasPending(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;

    invoke-virtual {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->beginInstallation$MajsoulHookProbe_arm64Release(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 49
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 50
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v12, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const/16 v10, 0x3c

    const/4 v11, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v3, v12

    invoke-direct/range {v3 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;-><init>(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v2, v12}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 51
    sget-object v13, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v2, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v0, v3}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$install$1;-><init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v16, v2

    check-cast v16, Lkotlin/jvm/functions/Function2;

    const/16 v17, 0x3

    const/16 v18, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v13 .. v18}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    monitor-exit p0

    return-void

    .line 48
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final restore(Landroid/content/Context;)V
    .locals 19

    move-object/from16 v0, p0

    const-string v1, "context"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 155
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->getPreparing()Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    .line 156
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 157
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v0, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->pending(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    move-result-object v3

    if-nez v3, :cond_2

    move-object v1, v0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;

    .line 159
    invoke-virtual {v0, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->hasPending(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {v0, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->clear(Landroid/content/Context;)V

    :cond_1
    return-void

    .line 162
    :cond_2
    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getSuccess()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-direct {v0, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->complete(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;)V

    return-void

    .line 163
    :cond_3
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object v0

    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getSession()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/content/pm/PackageInstaller;->getSessionInfo(I)Landroid/content/pm/PackageInstaller$SessionInfo;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 164
    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;->getWaiting()Z

    move-result v0

    if-nez v0, :cond_4

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getArtifact()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/16 v11, 0x3a

    const/4 v12, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v4, v0

    invoke-direct/range {v4 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;-><init>(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_4
    return-void

    .line 167
    :cond_5
    sget-object v13, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;

    const/4 v1, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$restore$1;-><init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v16, v0

    check-cast v16, Lkotlin/jvm/functions/Function2;

    const/16 v17, 0x3

    const/16 v18, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v13 .. v18}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final declared-synchronized result(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 11

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "intent"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 98
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->pending(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    .line 99
    :cond_0
    :try_start_1
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getUri()Landroid/net/Uri;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 100
    const-string v1, "android.content.pm.extra.SESSION_ID"

    const/4 v2, -0x1

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getSession()I

    move-result v3

    if-eq v1, v3, :cond_1

    goto/16 :goto_2

    .line 101
    :cond_1
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->getArtifact()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    move-result-object v1

    .line 102
    const-string v3, "android.content.pm.extra.STATUS"

    const/4 v4, 0x1

    invoke-virtual {p2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    if-eq v3, v2, :cond_7

    if-eqz v3, :cond_5

    .line 119
    const-string v1, "android.content.pm.extra.STATUS"

    invoke-virtual {p2, v1, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    const/4 v1, 0x3

    if-eq p2, v1, :cond_4

    const/4 v1, 0x5

    if-eq p2, v1, :cond_3

    const/4 v1, 0x6

    if-eq p2, v1, :cond_2

    .line 124
    const-string p2, "install"

    goto :goto_0

    .line 123
    :cond_2
    const-string p2, "space"

    goto :goto_0

    .line 122
    :cond_3
    const-string p2, "install_conflict"

    goto :goto_0

    .line 121
    :cond_4
    const-string p2, "install_cancelled"

    .line 120
    :goto_0
    invoke-direct {p0, p1, v0, p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->terminalFailure(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;Ljava/lang/String;)V

    goto :goto_1

    .line 113
    :cond_5
    const-string v2, "android.content.pm.extra.PACKAGE_NAME"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_6

    .line 114
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p2, :cond_6

    monitor-exit p0

    return-void

    :cond_6
    const/4 v6, 0x7

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v1, v0

    .line 115
    :try_start_2
    invoke-static/range {v1 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;ILjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;ZILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->persist(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;)V

    .line 116
    invoke-direct {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->complete(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;)V

    goto :goto_1

    .line 105
    :cond_7
    const-string v2, "android.intent.extra.INTENT"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    move-object v6, p2

    check-cast v6, Landroid/content/Intent;

    if-nez v6, :cond_8

    .line 107
    const-string p2, "install"

    invoke-direct {p0, p1, v0, p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->terminalFailure(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;Ljava/lang/String;)V

    goto :goto_1

    .line 109
    :cond_8
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance p2, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/16 v9, 0x32

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, p2

    invoke-direct/range {v2 .. v10}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;-><init>(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {p1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 128
    :goto_1
    monitor-exit p0

    return-void

    .line 100
    :cond_9
    :goto_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public final retry(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "artifact"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 149
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->cancel(Landroid/content/Context;)V

    .line 150
    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;->install(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;)V

    return-void
.end method

.method public final validateArtifact$MajsoulHookProbe_arm64Release(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;)V
    .locals 7

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "artifact"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 201
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;

    invoke-virtual {v0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;->root$MajsoulHookProbe_arm64Release(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    .line 202
    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 203
    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getBytes()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_2

    .line 204
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getFile()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v3, Ljava/io/InputStream;

    invoke-virtual {v0, v3}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->sha256(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getSha256()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 208
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 209
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object p1, v2

    :goto_0
    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    :cond_1
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    invoke-direct {p1, p0, v2, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw p1

    .line 205
    :cond_2
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    invoke-direct {p1, p0, v2, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw p1
.end method
