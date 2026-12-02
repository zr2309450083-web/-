.class final Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics;
.super Ljava/lang/Object;
.source "MainActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\u0008\u00c2\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J2\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000b2\n\u0008\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000bJ\u0014\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u00102\u0006\u0010\u0008\u001a\u00020\tR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics;",
        "",
        "<init>",
        "()V",
        "scope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "append",
        "Lkotlinx/coroutines/Job;",
        "context",
        "Landroid/content/Context;",
        "level",
        "",
        "source",
        "message",
        "code",
        "read",
        "",
        "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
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
.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics;

.field private static final scope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics;

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 184
    invoke-static {v0, v1, v0}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/CompletableJob;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic append$default(Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 185
    invoke-virtual/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics;->append(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final append(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/Job;
    .locals 6

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "level"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "source"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "message"

    invoke-static {p4, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p5, :cond_4

    .line 187
    const-string p0, "diagnostics"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p5, "EXPORT_FAILED"

    goto :goto_0

    .line 188
    :cond_0
    check-cast p4, Ljava/lang/CharSequence;

    const-string p0, "\u542f\u52a8\u76ee\u6807\u6e38\u620f"

    check-cast p0, Ljava/lang/CharSequence;

    const/4 p5, 0x0

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p4, p0, p5, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p5, "GAME_LAUNCH_REQUESTED"

    goto :goto_0

    .line 189
    :cond_1
    const-string p0, "\u5237\u65b0\u8bca\u65ad\u72b6\u6001"

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p4, p0, p5, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p5, "DIAGNOSTICS_REFRESH"

    goto :goto_0

    .line 190
    :cond_2
    const-string p0, "\u8bbe\u7f6e\u4ecd\u7531\u6e38\u620f\u5185\u9875\u9762\u7ba1\u7406"

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p4, p0, p5, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p5, "GAME_SETTINGS_OPENED"

    goto :goto_0

    .line 191
    :cond_3
    const-string p5, "MANAGER_ACTION"

    :cond_4
    :goto_0
    move-object v3, p5

    .line 193
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 194
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics$append$1;

    const/4 v5, 0x0

    move-object v0, p1

    move-object v2, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics$append$1;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object p3, p1

    check-cast p3, Lkotlin/jvm/functions/Function2;

    const/4 p4, 0x3

    const/4 p5, 0x0

    const/4 p1, 0x0

    const/4 p2, 0x0

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method public final read(Landroid/content/Context;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;"
        }
    .end annotation

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 200
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;->Assistant:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    invoke-virtual {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->read(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
