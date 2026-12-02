.class public final Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;
.super Ljava/lang/Object;
.source "OnnxModelStore.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$AuxInput;,
        Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;,
        Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nOnnxModelStore.kt\nKotlin\n*S Kotlin\n*F\n+ 1 OnnxModelStore.kt\ncom/yefeng/majmax/hookprobe/manager/OnnxModelStore\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 5 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,513:1\n1#2:514\n2632#3,3:515\n1279#3,2:520\n1293#3,4:522\n774#3:526\n865#3,2:527\n1557#3:529\n1628#3,3:530\n774#3:533\n865#3,2:534\n1246#3,4:545\n1863#3,2:553\n1863#3,2:555\n13409#4,2:518\n12441#4,2:549\n12644#4,2:551\n487#5,7:536\n462#5:543\n412#5:544\n*S KotlinDebug\n*F\n+ 1 OnnxModelStore.kt\ncom/yefeng/majmax/hookprobe/manager/OnnxModelStore\n*L\n135#1:515,3\n395#1:520,2\n395#1:522,4\n396#1:526\n396#1:527,2\n401#1:529\n401#1:530,3\n402#1:533\n402#1:534,2\n424#1:545,4\n474#1:553,2\n503#1:555,2\n286#1:518,2\n441#1:549,2\n447#1:551,2\n424#1:536,7\n424#1:543\n424#1:544\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u009c\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010#\n\u0000\n\u0002\u0010\"\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0014\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u00c1\u0002\u0018\u00002\u00020\u0001:\u0003KLMB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u001dJ\u0018\u0010!\u001a\u0004\u0018\u00010\"2\u0006\u0010 \u001a\u00020\u001d2\u0006\u0010#\u001a\u00020\u0005J\u0016\u0010$\u001a\u00020%2\u0006\u0010 \u001a\u00020\u001d2\u0006\u0010#\u001a\u00020\u0005J\u000e\u0010&\u001a\u00020\u00052\u0006\u0010 \u001a\u00020\u001dJ\u000e\u0010\'\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u001dJ\u0016\u0010(\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u001d2\u0006\u0010#\u001a\u00020\u0005J\u0016\u0010)\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u001d2\u0006\u0010#\u001a\u00020\u0005J\u0016\u0010*\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u001d2\u0006\u0010#\u001a\u00020\u0005J\u0016\u0010+\u001a\u00020\"2\u0006\u0010 \u001a\u00020\u001d2\u0006\u0010,\u001a\u00020-J\u0010\u0010.\u001a\u00020%2\u0006\u0010/\u001a\u000200H\u0002J\u001a\u00101\u001a\u0004\u0018\u0001022\u0006\u0010#\u001a\u00020\u00052\u0006\u00103\u001a\u000202H\u0007J\u0010\u00104\u001a\u00020\u00052\u0006\u0010#\u001a\u00020\u0005H\u0007J\u0016\u00105\u001a\u00020\t2\u0006\u0010 \u001a\u00020\u001d2\u0006\u0010#\u001a\u00020\u0005J!\u00106\u001a\u0002072\u0006\u00108\u001a\u0002092\n\u0008\u0002\u0010:\u001a\u0004\u0018\u00010\u0005H\u0002\u00a2\u0006\u0002\u0010;J\u0018\u0010<\u001a\u00020\u00162\u0006\u00108\u001a\u0002092\u0006\u0010#\u001a\u00020\u0005H\u0002J\u001f\u0010=\u001a\u0002072\u0006\u0010>\u001a\u00020?2\u0008\u0010:\u001a\u0004\u0018\u00010\u0005H\u0002\u00a2\u0006\u0002\u0010@J*\u0010A\u001a\u0002022\u0006\u0010>\u001a\u00020?2\u0006\u0010B\u001a\u0002072\u0006\u00103\u001a\u0002022\u0008\u0008\u0002\u0010C\u001a\u00020%H\u0002J\u0010\u0010D\u001a\u00020E2\u0006\u0010!\u001a\u00020FH\u0002J\u0010\u0010G\u001a\u00020\u001f2\u0006\u00108\u001a\u000209H\u0002J\u0010\u0010H\u001a\u00020?2\u0006\u00108\u001a\u000209H\u0002J\u0006\u0010I\u001a\u00020\u001fJ\u0018\u0010J\u001a\u0002092\u0006\u0010 \u001a\u00020\u001d2\u0006\u0010#\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000R#\u0010\n\u001a\n \u000c*\u0004\u0018\u00010\u000b0\u000b8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000f\u0010\u0010\u001a\u0004\u0008\r\u0010\u000eR\u0018\u0010\u0011\u001a\n \u000c*\u0004\u0018\u00010\u00120\u0012X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0013R\u001a\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00160\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0017\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00160\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0018\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u001bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006N"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;",
        "",
        "<init>",
        "()V",
        "MAX_MODEL_MIB",
        "",
        "MAX_BYTES",
        "",
        "PREFS",
        "",
        "environment",
        "Lai/onnxruntime/OrtEnvironment;",
        "kotlin.jvm.PlatformType",
        "getEnvironment",
        "()Lai/onnxruntime/OrtEnvironment;",
        "environment$delegate",
        "Lkotlin/Lazy;",
        "timeoutScheduler",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "sessions",
        "",
        "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;",
        "activeSessions",
        "failedPlayers",
        "",
        "KNOWN_ACTION_SPACES",
        "",
        "appContext",
        "Landroid/content/Context;",
        "initialize",
        "",
        "context",
        "info",
        "Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;",
        "players",
        "selectedCustom",
        "",
        "enabledMask",
        "prepareSelected",
        "selectBuiltIn",
        "selectCustom",
        "delete",
        "import",
        "uri",
        "Landroid/net/Uri;",
        "isZipArchive",
        "signature",
        "",
        "infer",
        "",
        "observation",
        "activate",
        "selfTest",
        "validateOnnx",
        "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;",
        "file",
        "Ljava/io/File;",
        "expectedPlayers",
        "(Ljava/io/File;Ljava/lang/Integer;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;",
        "createValidatedCached",
        "inspectAndVerifyOnnx",
        "session",
        "Lai/onnxruntime/OrtSession;",
        "(Lai/onnxruntime/OrtSession;Ljava/lang/Integer;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;",
        "run",
        "spec",
        "validation",
        "tensorInfo",
        "Lai/onnxruntime/TensorInfo;",
        "Lai/onnxruntime/NodeInfo;",
        "rejectExternalWeights",
        "createSession",
        "closeAll",
        "selectedFile",
        "OnnxSpec",
        "AuxInput",
        "Cached",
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

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

.field private static final KNOWN_ACTION_SPACES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_BYTES:J = 0x12c00000L

.field public static final MAX_MODEL_MIB:I = 0x12c

.field private static final PREFS:Ljava/lang/String; = "onnx-policy-models"

.field private static final activeSessions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile appContext:Landroid/content/Context;

.field private static final environment$delegate:Lkotlin/Lazy;

.field private static final failedPlayers:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final sessions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;",
            ">;"
        }
    .end annotation
.end field

.field private static final timeoutScheduler:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method public static synthetic $r8$lambda$3HRFhW1bNlI9hX3XqhYhbtatAa4(Lai/onnxruntime/OrtSession$RunOptions;)V
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->run$lambda$65(Lai/onnxruntime/OrtSession$RunOptions;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PPVGQhyzQkrT9XAKgFHjUU0Pztw(B)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->import$lambda$19(B)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fEBxHhjFvoRsSTYmjDLsKRHsJHg()Lai/onnxruntime/OrtEnvironment;
    .locals 1

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->environment_delegate$lambda$0()Lai/onnxruntime/OrtEnvironment;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$sflnn1dS_saF6x8sBbR3VzFUDCI(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->timeoutScheduler$lambda$2(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    .line 34
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->environment$delegate:Lkotlin/Lazy;

    .line 35
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->timeoutScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    .line 59
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->sessions:Ljava/util/Map;

    .line 60
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->activeSessions:Ljava/util/Map;

    .line 61
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v0, Ljava/util/Set;

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->failedPlayers:Ljava/util/Set;

    const/4 v0, 0x4

    .line 64
    new-array v0, v0, [Ljava/lang/Integer;

    const/16 v1, 0x52

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/16 v1, 0x3c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/16 v1, 0x2e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/16 v1, 0x2c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->KNOWN_ACTION_SPACES:Ljava/util/Set;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final activate(I)I
    .locals 9
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "\u65e0\u6cd5\u52a0\u8f7d Mortal .pth \u6a21\u578b (\u72b6\u6001\u7801: "

    const-string v1, "format_"

    .line 320
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->appContext:Landroid/content/Context;

    const/4 v8, -0x1

    if-nez v3, :cond_0

    return v8

    :cond_0
    const/4 v2, 0x3

    if-eq p0, v2, :cond_1

    const/4 v2, 0x4

    if-ne p0, v2, :cond_2

    .line 321
    :cond_1
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    invoke-virtual {v2, v3, p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->selectedCustom(Landroid/content/Context;I)Z

    move-result v4

    if-nez v4, :cond_3

    :cond_2
    return v8

    .line 323
    :cond_3
    :try_start_0
    invoke-direct {v2, v3, p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->selectedFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v4

    .line 324
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_9

    .line 325
    const-string v5, "onnx-policy-models"

    const/4 v6, 0x0

    invoke-virtual {v3, v5, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 326
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v7, ""

    invoke-interface {v5, v1, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_4

    const-string v1, ""

    .line 327
    :cond_4
    const-string v5, "mortal-pth"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v5, 0x1

    if-nez v1, :cond_7

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v7, "getName(...)"

    invoke-static {v1, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, ".pth"

    invoke-static {v1, v7, v5}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_7

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v7, "getName(...)"

    invoke-static {v1, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, ".pt"

    invoke-static {v1, v7, v5}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_0

    .line 336
    :cond_5
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->sessions:Ljava/util/Map;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 337
    :try_start_1
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;

    if-nez v1, :cond_6

    invoke-direct {v2, v4, p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->createValidatedCached(Ljava/io/File;I)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;

    move-result-object v1

    .line 338
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    :cond_6
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->getSpec()Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getContractKind()I

    move-result v2

    .line 342
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->getSpec()Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    move-result-object v4

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getObsVersion()I

    move-result v4

    .line 343
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->getSpec()Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    move-result-object v5

    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getObsChannels()I

    move-result v5

    .line 344
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->getSpec()Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    move-result-object v7

    invoke-virtual {v7}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getActionDim()I

    move-result v7

    .line 339
    invoke-static {p0, v2, v4, v5, v7}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->configureCustomContract(IIIII)V

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 346
    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->activeSessions:Ljava/util/Map;

    invoke-interface {v4, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->failedPlayers:Ljava/util/Set;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 336
    :try_start_2
    monitor-exit v0

    move v8, v6

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    .line 328
    :cond_7
    :goto_0
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "getAbsolutePath(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v1, v5}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->loadMortalPth(ILjava/lang/String;Z)I

    move-result v1

    if-ne v1, p0, :cond_8

    .line 330
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->sessions:Ljava/util/Map;

    monitor-enter v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 331
    :try_start_3
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->activeSessions:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 332
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->failedPlayers:Ljava/util/Set;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 330
    :try_start_4
    monitor-exit v0

    return v6

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1

    .line 329
    :cond_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 324
    :cond_9
    const-string v0, "\u6a21\u578b\u6587\u4ef6\u4e0d\u5b58\u5728"

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 351
    :catchall_2
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    const-string v4, "ERROR"

    const-string v5, "assistant.model"

    const-string v6, "MODEL_ACTIVATION_FAILED"

    .line 352
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "count"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v7

    const-string p0, "put(...)"

    invoke-static {v7, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 351
    invoke-virtual/range {v2 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    :goto_1
    return v8
.end method

.method private final createSession(Ljava/io/File;)Lai/onnxruntime/OrtSession;
    .locals 1

    .line 497
    new-instance v0, Lai/onnxruntime/OrtSession$SessionOptions;

    invoke-direct {v0}, Lai/onnxruntime/OrtSession$SessionOptions;-><init>()V

    .line 498
    :try_start_0
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->getEnvironment()Lai/onnxruntime/OrtEnvironment;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lai/onnxruntime/OrtEnvironment;->createSession(Ljava/lang/String;Lai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 499
    invoke-virtual {v0}, Lai/onnxruntime/OrtSession$SessionOptions;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Lai/onnxruntime/OrtSession$SessionOptions;->close()V

    throw p0
.end method

.method private final createValidatedCached(Ljava/io/File;I)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;
    .locals 1

    .line 384
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->createSession(Ljava/io/File;)Lai/onnxruntime/OrtSession;

    move-result-object v0

    .line 386
    :try_start_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-direct {p0, v0, p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->inspectAndVerifyOnnx(Lai/onnxruntime/OrtSession;Ljava/lang/Integer;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    move-result-object p0

    .line 387
    new-instance p2, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;

    invoke-direct {p2, p1, v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;-><init>(Ljava/io/File;Lai/onnxruntime/OrtSession;Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p2

    :catchall_0
    move-exception p0

    .line 389
    invoke-virtual {v0}, Lai/onnxruntime/OrtSession;->close()V

    .line 390
    throw p0
.end method

.method private static final environment_delegate$lambda$0()Lai/onnxruntime/OrtEnvironment;
    .locals 1

    .line 34
    invoke-static {}, Lai/onnxruntime/OrtEnvironment;->getEnvironment()Lai/onnxruntime/OrtEnvironment;

    move-result-object v0

    return-object v0
.end method

.method private final getEnvironment()Lai/onnxruntime/OrtEnvironment;
    .locals 0

    .line 34
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->environment$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lai/onnxruntime/OrtEnvironment;

    return-object p0
.end method

.method private static final import$lambda$19(B)Ljava/lang/CharSequence;
    .locals 1

    .line 210
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%02x"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "format(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method private static final import$log(Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/Integer;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$LongRef;",
            "J",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/Integer;",
            ">;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/net/Uri;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Throwable;",
            "Ljava/lang/Integer;",
            ")V"
        }
    .end annotation

    .line 152
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "importId"

    move-object v2, p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "stage"

    move-object v2, p1

    iget-object v2, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 153
    const-string v1, "format"

    move-object v2, p2

    iget-object v2, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "bytes"

    move-object v2, p3

    iget-wide v2, v2, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    .line 154
    sget-object v1, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, p4

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v1

    const-string v3, "elapsedMs"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    move-object v1, p6

    .line 155
    iget-object v1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v2, "nativeStatus"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_0
    if-eqz p13, :cond_1

    .line 156
    move-object/from16 v1, p13

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v2, "count"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_1
    if-eqz p12, :cond_3

    .line 158
    const-string v1, "reason"

    move-object v2, p7

    iget-object v2, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual/range {p12 .. p12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "errorClass"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 160
    invoke-virtual/range {p12 .. p12}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    const-string v1, ""

    :cond_2
    invoke-virtual {p8}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x4

    const/4 v4, 0x0

    const-string v5, "[source]"

    const/4 v6, 0x0

    move-object p0, v1

    move-object p1, v2

    move-object p2, v5

    move p3, v6

    move p4, v3

    move-object p5, v4

    invoke-static/range {p0 .. p5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 161
    new-instance v2, Lkotlin/text/Regex;

    const-string v3, "(?:[A-Za-z]:[\\\\/]|/)[^\\s()]+"

    invoke-direct {v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v3, "[path]"

    invoke-virtual {v2, v1, v3}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 162
    const-string v2, "errorMessage"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 165
    :cond_3
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    const-string v2, "assistant.model"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object p0, v1

    move-object/from16 p1, p9

    move-object/from16 p2, p11

    move-object p3, v2

    move-object/from16 p4, p10

    move-object p5, v0

    invoke-virtual/range {p0 .. p5}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method static synthetic import$log$default(Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/Integer;ILjava/lang/Object;)V
    .locals 16

    move/from16 v0, p14

    and-int/lit16 v1, v0, 0x400

    if-eqz v1, :cond_0

    .line 151
    const-string v1, "INFO"

    move-object v13, v1

    goto :goto_0

    :cond_0
    move-object/from16 v13, p11

    :goto_0
    and-int/lit16 v1, v0, 0x800

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v14, v2

    goto :goto_1

    :cond_1
    move-object/from16 v14, p12

    :goto_1
    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_2

    move-object v15, v2

    goto :goto_2

    :cond_2
    move-object/from16 v15, p13

    :goto_2
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-wide/from16 v6, p4

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    move-object/from16 v12, p10

    invoke-static/range {v2 .. v15}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->import$log(Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/Integer;)V

    return-void
.end method

.method public static final infer(I[F)[F
    .locals 11
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "observation"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 301
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->appContext:Landroid/content/Context;

    const/4 v0, 0x0

    if-nez v2, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x3

    if-eq p0, v1, :cond_1

    const/4 v1, 0x4

    if-eq p0, v1, :cond_1

    return-object v0

    .line 304
    :cond_1
    :try_start_0
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->sessions:Ljava/util/Map;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 305
    :try_start_1
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->failedPlayers:Ljava/util/Set;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_2

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object v0

    .line 306
    :cond_2
    :try_start_3
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->activeSessions:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v3, :cond_3

    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    return-object v0

    .line 307
    :cond_3
    :try_start_5
    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->getSession()Lai/onnxruntime/OrtSession;

    move-result-object v5

    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->getSpec()Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    move-result-object v6

    const/16 v9, 0x8

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v7, p1

    invoke-static/range {v4 .. v10}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->run$default(Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;Lai/onnxruntime/OrtSession;Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;[FZILjava/lang/Object;)[F

    move-result-object p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 304
    :try_start_6
    monitor-exit v1

    move-object v0, p1

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v1

    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 310
    :catchall_1
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    const-string v3, "ERROR"

    const-string v4, "assistant.model"

    const-string v5, "MODEL_INFERENCE_FAILED"

    .line 311
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "count"

    invoke-virtual {p1, v6, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v6

    const-string p1, "put(...)"

    invoke-static {v6, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 310
    invoke-virtual/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 312
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->sessions:Ljava/util/Map;

    monitor-enter p1

    .line 514
    :try_start_7
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 312
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->failedPlayers:Ljava/util/Set;

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->activeSessions:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    monitor-exit p1

    :goto_0
    return-object v0

    :catchall_2
    move-exception p0

    monitor-exit p1

    throw p0
.end method

.method private final inspectAndVerifyOnnx(Lai/onnxruntime/OrtSession;Ljava/lang/Integer;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;
    .locals 32

    .line 395
    invoke-virtual/range {p1 .. p1}, Lai/onnxruntime/OrtSession;->getInputNames()Ljava/util/Set;

    move-result-object v0

    const-string v1, "getInputNames(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 520
    new-instance v1, Ljava/util/LinkedHashMap;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-static {v3}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 522
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "getValue(...)"

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 523
    move-object v5, v1

    check-cast v5, Ljava/util/Map;

    move-object v6, v3

    check-cast v6, Ljava/lang/String;

    .line 395
    sget-object v7, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    invoke-virtual/range {p1 .. p1}, Lai/onnxruntime/OrtSession;->getInputInfo()Ljava/util/Map;

    move-result-object v8

    const-string v9, "getInputInfo(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v8, v6}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lai/onnxruntime/NodeInfo;

    invoke-direct {v7, v6}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->tensorInfo(Lai/onnxruntime/NodeInfo;)Lai/onnxruntime/TensorInfo;

    move-result-object v4

    .line 523
    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 525
    :cond_0
    check-cast v1, Ljava/util/Map;

    .line 396
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 526
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 527
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x3

    if-eqz v5, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Ljava/util/Map$Entry;

    .line 396
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lai/onnxruntime/TensorInfo;

    invoke-virtual {v7}, Lai/onnxruntime/TensorInfo;->getShape()[J

    move-result-object v7

    array-length v7, v7

    if-ne v7, v6, :cond_1

    .line 527
    invoke-interface {v3, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 528
    :cond_2
    check-cast v3, Ljava/util/List;

    .line 396
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->singleOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    if-eqz v0, :cond_2b

    .line 398
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lai/onnxruntime/TensorInfo;

    iget-object v3, v3, Lai/onnxruntime/TensorInfo;->type:Lai/onnxruntime/OnnxJavaType;

    sget-object v5, Lai/onnxruntime/OnnxJavaType;->FLOAT:Lai/onnxruntime/OnnxJavaType;

    const-string v7, "Failed requirement."

    if-ne v3, v5, :cond_2a

    .line 399
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lai/onnxruntime/TensorInfo;

    invoke-virtual {v3}, Lai/onnxruntime/TensorInfo;->getShape()[J

    move-result-object v3

    const/4 v5, 0x0

    .line 400
    aget-wide v8, v3, v5

    const-wide/16 v10, 0x1

    cmp-long v12, v8, v10

    const-wide/16 v13, -0x1

    if-eqz v12, :cond_4

    cmp-long v8, v8, v13

    if-nez v8, :cond_3

    goto :goto_2

    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 401
    :cond_4
    :goto_2
    invoke-virtual/range {p1 .. p1}, Lai/onnxruntime/OrtSession;->getOutputNames()Ljava/util/Set;

    move-result-object v8

    const-string v9, "getOutputNames(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Ljava/lang/Iterable;

    .line 529
    new-instance v9, Ljava/util/ArrayList;

    invoke-static {v8, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v9, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v9, Ljava/util/Collection;

    .line 530
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 531
    check-cast v8, Ljava/lang/String;

    .line 401
    sget-object v12, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    invoke-virtual/range {p1 .. p1}, Lai/onnxruntime/OrtSession;->getOutputInfo()Ljava/util/Map;

    move-result-object v15

    const-string v6, "getOutputInfo(...)"

    invoke-static {v15, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v15, v8}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lai/onnxruntime/NodeInfo;

    invoke-direct {v12, v6}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->tensorInfo(Lai/onnxruntime/NodeInfo;)Lai/onnxruntime/TensorInfo;

    move-result-object v6

    invoke-static {v8, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    .line 531
    invoke-interface {v9, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v6, 0x3

    goto :goto_3

    .line 532
    :cond_5
    check-cast v9, Ljava/util/List;

    .line 401
    check-cast v9, Ljava/lang/Iterable;

    .line 533
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 534
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v6, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v12, v6

    check-cast v12, Lkotlin/Pair;

    .line 402
    invoke-virtual {v12}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lai/onnxruntime/TensorInfo;

    iget-object v15, v12, Lai/onnxruntime/TensorInfo;->type:Lai/onnxruntime/OnnxJavaType;

    sget-object v13, Lai/onnxruntime/OnnxJavaType;->FLOAT:Lai/onnxruntime/OnnxJavaType;

    if-ne v15, v13, :cond_6

    invoke-virtual {v12}, Lai/onnxruntime/TensorInfo;->getShape()[J

    move-result-object v13

    array-length v13, v13

    if-ne v13, v8, :cond_6

    sget-object v8, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->KNOWN_ACTION_SPACES:Ljava/util/Set;

    invoke-virtual {v12}, Lai/onnxruntime/TensorInfo;->getShape()[J

    move-result-object v12

    aget-wide v12, v12, v9

    long-to-int v9, v12

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 534
    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_6
    const-wide/16 v13, -0x1

    goto :goto_4

    .line 535
    :cond_7
    check-cast v2, Ljava/util/List;

    .line 403
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->singleOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlin/Pair;

    if-eqz v2, :cond_29

    .line 404
    invoke-virtual {v2}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lai/onnxruntime/TensorInfo;

    invoke-virtual {v4}, Lai/onnxruntime/TensorInfo;->getShape()[J

    move-result-object v4

    aget-wide v12, v4, v5

    cmp-long v4, v12, v10

    if-eqz v4, :cond_9

    invoke-virtual {v2}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lai/onnxruntime/TensorInfo;

    invoke-virtual {v4}, Lai/onnxruntime/TensorInfo;->getShape()[J

    move-result-object v4

    aget-wide v12, v4, v5

    const-wide/16 v14, -0x1

    cmp-long v4, v12, v14

    if-nez v4, :cond_8

    goto :goto_5

    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 405
    :cond_9
    :goto_5
    aget-wide v6, v3, v9

    long-to-int v4, v6

    aget-wide v6, v3, v8

    long-to-int v3, v6

    invoke-virtual {v2}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lai/onnxruntime/TensorInfo;

    invoke-virtual {v6}, Lai/onnxruntime/TensorInfo;->getShape()[J

    move-result-object v6

    aget-wide v6, v6, v9

    long-to-int v6, v6

    .line 406
    invoke-virtual/range {p1 .. p1}, Lai/onnxruntime/OrtSession;->getMetadata()Lai/onnxruntime/OnnxModelMetadata;

    move-result-object v7

    const/16 v12, 0x27

    .line 409
    const-string v13, "<get-first>(...)"

    const-string v14, "<get-key>(...)"

    const-string v15, "getDescription(...)"

    const-string v10, "majmax.players"

    const-string v11, "majmax.contract"

    const/16 v5, 0x52

    const/16 v8, 0x22

    const/16 v23, 0x4

    if-ne v4, v12, :cond_a

    if-ne v3, v8, :cond_a

    if-eq v6, v5, :cond_b

    :cond_a
    const/16 v12, 0x25

    if-ne v4, v12, :cond_12

    const/16 v12, 0x1b

    if-ne v3, v12, :cond_12

    const/16 v12, 0x3c

    if-ne v6, v12, :cond_12

    :cond_b
    if-ne v6, v5, :cond_c

    move/from16 v20, v23

    goto :goto_6

    :cond_c
    const/16 v20, 0x3

    .line 411
    :goto_6
    invoke-static {v7, v11}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->inspectAndVerifyOnnx$value(Lai/onnxruntime/OnnxModelMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v8, "akagi-policy-v1"

    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_11

    .line 412
    invoke-static {v7, v10}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->inspectAndVerifyOnnx$value(Lai/onnxruntime/OnnxModelMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static/range {v20 .. v20}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_10

    .line 413
    const-string v5, "majmax.obs_schema"

    invoke-static {v7, v5}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->inspectAndVerifyOnnx$value(Lai/onnxruntime/OnnxModelMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v8, "1"

    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    .line 414
    const-string v5, "majmax.action_codec"

    invoke-static {v7, v5}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->inspectAndVerifyOnnx$value(Lai/onnxruntime/OnnxModelMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v8, "riichienv-core-0.4.8"

    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e

    .line 415
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    if-ne v1, v9, :cond_d

    invoke-virtual/range {p1 .. p1}, Lai/onnxruntime/OrtSession;->getOutputNames()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    if-ne v1, v9, :cond_d

    .line 416
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    invoke-virtual {v7}, Lai/onnxruntime/OnnxModelMetadata;->getDescription()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v27, v0

    check-cast v27, Ljava/lang/String;

    invoke-virtual {v2}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v28, v0

    check-cast v28, Ljava/lang/String;

    const/16 v30, 0x200

    const/16 v31, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x1

    const/16 v29, 0x0

    move-object/from16 v19, v1

    move-object/from16 v21, v5

    move/from16 v24, v4

    move/from16 v25, v3

    move/from16 v26, v6

    invoke-direct/range {v19 .. v31}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;-><init>(ILjava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/util/Map;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move/from16 v30, v3

    goto/16 :goto_f

    .line 415
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Akagi \u6a21\u578b\u4e0d\u652f\u6301\u989d\u5916\u8f93\u5165\u8f93\u51fa"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 414
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u52a8\u4f5c\u7f16\u53f7\u534f\u8bae\u4e0d\u5339\u914d"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 413
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u7279\u5f81\u534f\u8bae\u7248\u672c\u4e0d\u5339\u914d"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 412
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u6a21\u578b\u4eba\u6570\u58f0\u660e\u4e0d\u5339\u914d"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 411
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Akagi \u6a21\u578b\u9700\u8981\u58f0\u660e akagi-policy-v1 \u534f\u8bae"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_12
    if-ne v3, v8, :cond_28

    const/16 v5, 0x2e

    const/16 v8, 0x3a6

    if-eq v4, v8, :cond_13

    const/16 v12, 0x3f4

    if-ne v4, v12, :cond_14

    :cond_13
    if-eq v6, v5, :cond_15

    :cond_14
    const/16 v12, 0x307

    if-ne v4, v12, :cond_28

    const/16 v12, 0x2c

    if-ne v6, v12, :cond_28

    :cond_15
    if-ne v6, v5, :cond_16

    move/from16 v5, v23

    goto :goto_7

    :cond_16
    const/4 v5, 0x3

    :goto_7
    if-ne v4, v8, :cond_17

    const/16 v23, 0x3

    .line 421
    :cond_17
    invoke-static {v7, v11}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->inspectAndVerifyOnnx$value(Lai/onnxruntime/OnnxModelMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v8

    check-cast v11, Ljava/lang/CharSequence;

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-nez v11, :cond_18

    move/from16 v30, v3

    goto :goto_8

    :cond_18
    const-string v11, "mortal"

    const/4 v12, 0x0

    move/from16 v30, v3

    const/4 v3, 0x0

    const/4 v9, 0x2

    invoke-static {v8, v11, v3, v9, v12}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_27

    .line 422
    :goto_8
    const-string v3, "majmax.obs_version"

    invoke-static {v7, v3}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->inspectAndVerifyOnnx$value(Lai/onnxruntime/OnnxModelMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v8, v3

    check-cast v8, Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-nez v8, :cond_19

    goto :goto_9

    :cond_19
    invoke-static/range {v23 .. v23}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    .line 423
    :goto_9
    invoke-static {v7, v10}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->inspectAndVerifyOnnx$value(Lai/onnxruntime/OnnxModelMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v8, v3

    check-cast v8, Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-nez v8, :cond_1a

    goto :goto_a

    :cond_1a
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_25

    .line 536
    :goto_a
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 537
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1b
    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 538
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 424
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1b

    .line 539
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v3, v9, v8}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b

    .line 542
    :cond_1c
    check-cast v3, Ljava/util/Map;

    .line 543
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v8

    invoke-static {v8}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v8

    invoke-direct {v1, v8}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v1, Ljava/util/Map;

    .line 544
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 545
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_21

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 546
    check-cast v8, Ljava/util/Map$Entry;

    .line 544
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    .line 424
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lai/onnxruntime/TensorInfo;

    .line 425
    invoke-virtual {v8}, Lai/onnxruntime/TensorInfo;->getShape()[J

    move-result-object v10

    array-length v10, v10

    const/4 v11, 0x2

    if-ne v10, v11, :cond_20

    invoke-virtual {v8}, Lai/onnxruntime/TensorInfo;->getShape()[J

    move-result-object v10

    const/4 v12, 0x0

    aget-wide v21, v10, v12

    const-wide/16 v19, 0x1

    cmp-long v10, v21, v19

    if-eqz v10, :cond_1d

    invoke-virtual {v8}, Lai/onnxruntime/TensorInfo;->getShape()[J

    move-result-object v10

    aget-wide v21, v10, v12

    const-wide/16 v17, -0x1

    cmp-long v10, v21, v17

    if-nez v10, :cond_20

    goto :goto_d

    :cond_1d
    const-wide/16 v17, -0x1

    :goto_d
    invoke-virtual {v8}, Lai/onnxruntime/TensorInfo;->getShape()[J

    move-result-object v10

    const/16 v16, 0x1

    aget-wide v21, v10, v16

    int-to-long v11, v6

    cmp-long v11, v21, v11

    if-nez v11, :cond_20

    .line 426
    iget-object v11, v8, Lai/onnxruntime/TensorInfo;->type:Lai/onnxruntime/OnnxJavaType;

    sget-object v12, Lai/onnxruntime/OnnxJavaType;->BOOL:Lai/onnxruntime/OnnxJavaType;

    if-eq v11, v12, :cond_1f

    iget-object v11, v8, Lai/onnxruntime/TensorInfo;->type:Lai/onnxruntime/OnnxJavaType;

    sget-object v12, Lai/onnxruntime/OnnxJavaType;->FLOAT:Lai/onnxruntime/OnnxJavaType;

    if-ne v11, v12, :cond_1e

    goto :goto_e

    :cond_1e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "mask \u4ec5\u652f\u6301 bool \u6216 float32"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 427
    :cond_1f
    :goto_e
    new-instance v11, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$AuxInput;

    iget-object v12, v8, Lai/onnxruntime/TensorInfo;->type:Lai/onnxruntime/OnnxJavaType;

    const-string v10, "type"

    invoke-static {v12, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8}, Lai/onnxruntime/TensorInfo;->getShape()[J

    move-result-object v8

    const-string v10, "getShape(...)"

    invoke-static {v8, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v11, v12, v8}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$AuxInput;-><init>(Lai/onnxruntime/OnnxJavaType;[J)V

    .line 546
    invoke-interface {v1, v9, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c

    .line 425
    :cond_20
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Mortal \u9644\u52a0\u8f93\u5165\u4ec5\u652f\u6301 [1,"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] \u5408\u6cd5\u52a8\u4f5c mask"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 429
    :cond_21
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v3

    const/4 v8, 0x1

    if-gt v3, v8, :cond_24

    .line 430
    new-instance v3, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    invoke-virtual {v7}, Lai/onnxruntime/OnnxModelMetadata;->getDescription()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v27, v0

    check-cast v27, Ljava/lang/String;

    invoke-virtual {v2}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v28, v0

    check-cast v28, Ljava/lang/String;

    const/16 v22, 0x1

    move-object/from16 v19, v3

    move/from16 v20, v5

    move-object/from16 v21, v7

    move/from16 v24, v4

    move/from16 v25, v30

    move/from16 v26, v6

    move-object/from16 v29, v1

    invoke-direct/range {v19 .. v29}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;-><init>(ILjava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    move-object v1, v3

    :goto_f
    if-eqz p2, :cond_23

    .line 434
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getPlayers()I

    move-result v0

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v0, v2, :cond_22

    goto :goto_10

    :cond_22
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u6a21\u578b\u9002\u7528\u4eba\u6570\u4e0d\u5339\u914d"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_23
    :goto_10
    mul-int v4, v4, v30

    .line 435
    new-array v0, v4, [F

    const/4 v4, 0x1

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct {v2, v3, v1, v0, v4}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->run(Lai/onnxruntime/OrtSession;Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;[FZ)[F

    return-object v1

    .line 429
    :cond_24
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Mortal \u6700\u591a\u652f\u6301\u4e00\u4e2a mask \u8f93\u5165"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 423
    :cond_25
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Mortal \u6a21\u578b\u4eba\u6570\u58f0\u660e\u4e0d\u5339\u914d"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 422
    :cond_26
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Mortal \u7279\u5f81\u7248\u672c\u58f0\u660e\u4e0d\u5339\u914d"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 421
    :cond_27
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u6a21\u578b\u534f\u8bae\u4e0e Mortal \u4e0d\u5339\u914d"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 432
    :cond_28
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u652f\u6301 Akagi \u53ca\u5b9e\u9a8c\u6027 Mortal\uff1a\u56db\u9ebb v3 934\u00d734 / v4 1012\u00d734 \u2192 46\u3001\u4e09\u9ebb 775\u00d734 \u2192 44\uff1b\u5176\u4ed6\u7ed3\u6784\u6682\u4e0d\u652f\u6301"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 403
    :cond_29
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u9700\u8981\u552f\u4e00\u7684\u52a8\u4f5c\u8f93\u51fa [1, A]"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 398
    :cond_2a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 397
    :cond_2b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u9700\u8981\u552f\u4e00\u7684 float32 \u89c2\u5bdf\u8f93\u5165 [1, C, T]"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static final inspectAndVerifyOnnx$value(Lai/onnxruntime/OnnxModelMetadata;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 407
    invoke-virtual {p0, p1}, Lai/onnxruntime/OnnxModelMetadata;->getCustomMetadataValue(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    const-string p1, ""

    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private final isZipArchive([I)Z
    .locals 5

    const/4 p0, 0x0

    .line 293
    aget v0, p1, p0

    const/16 v1, 0x50

    if-ne v0, v1, :cond_3

    const/4 v0, 0x1

    aget v1, p1, v0

    const/16 v2, 0x4b

    if-ne v1, v2, :cond_3

    const/4 v1, 0x2

    .line 294
    aget v1, p1, v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    aget v3, p1, v2

    const/4 v4, 0x4

    if-eq v3, v4, :cond_2

    :cond_0
    const/4 v3, 0x5

    if-ne v1, v3, :cond_1

    .line 295
    aget v3, p1, v2

    const/4 v4, 0x6

    if-eq v3, v4, :cond_2

    :cond_1
    const/4 v3, 0x7

    if-ne v1, v3, :cond_3

    .line 296
    aget p1, p1, v2

    const/16 v1, 0x8

    if-ne p1, v1, :cond_3

    :cond_2
    move p0, v0

    :cond_3
    return p0
.end method

.method private final rejectExternalWeights(Ljava/io/File;)V
    .locals 6

    .line 484
    invoke-static {p1}, Lkotlin/io/FilesKt;->readBytes(Ljava/io/File;)[B

    move-result-object p0

    .line 485
    const-string p1, "location"

    sget-object v0, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-string v0, "getBytes(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 486
    array-length v0, p0

    array-length v1, p1

    sub-int/2addr v0, v1

    const/4 v1, 0x4

    if-gt v1, v0, :cond_4

    .line 488
    :goto_0
    array-length v2, p1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_1

    add-int v4, v1, v3

    aget-byte v4, p0, v4

    aget-byte v5, p1, v3

    if-eq v4, v5, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v1, -0x2

    .line 489
    aget-byte v2, p0, v2

    const/16 v3, 0xa

    if-ne v2, v3, :cond_3

    add-int/lit8 v2, v1, -0x1

    aget-byte v2, p0, v2

    array-length v3, p1

    int-to-byte v3, v3

    if-ne v2, v3, :cond_3

    add-int/lit8 v2, v1, -0x4

    .line 490
    aget-byte v2, p0, v2

    const/16 v3, 0x6a

    if-eq v2, v3, :cond_2

    goto :goto_2

    .line 491
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u4e0d\u652f\u6301\u5f15\u7528\u5916\u7f6e\u6743\u91cd\u6587\u4ef6\u7684 ONNX \u6a21\u578b"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_2
    if-eq v1, v0, :cond_4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private final run(Lai/onnxruntime/OrtSession;Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;[FZ)[F
    .locals 18

    move-object/from16 v0, p3

    .line 440
    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getObsChannels()I

    move-result v1

    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getTileDim()I

    move-result v2

    mul-int/2addr v1, v2

    .line 549
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget v5, v0, v4

    .line 441
    invoke-static {v5}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v6

    if-nez v6, :cond_0

    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u89c2\u5bdf\u7279\u5f81\u65e0\u6548"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 442
    :cond_1
    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getContractKind()I

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const-string v6, "Failed requirement."

    const/4 v7, 0x1

    if-ne v2, v7, :cond_a

    if-eqz p4, :cond_2

    .line 443
    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getActionDim()I

    move-result v2

    new-array v8, v2, [Z

    move v9, v3

    :goto_1
    if-ge v9, v2, :cond_b

    aput-boolean v7, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 444
    :cond_2
    array-length v2, v0

    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getActionDim()I

    move-result v8

    add-int/2addr v8, v1

    if-ne v2, v8, :cond_9

    .line 445
    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getActionDim()I

    move-result v2

    new-array v8, v2, [Z

    move v9, v3

    :goto_2
    if-ge v9, v2, :cond_6

    add-int v10, v1, v9

    .line 446
    aget v10, v0, v10

    cmpg-float v11, v10, v5

    if-nez v11, :cond_3

    goto :goto_3

    :cond_3
    cmpg-float v11, v10, v4

    if-nez v11, :cond_5

    :goto_3
    cmpg-float v10, v10, v4

    if-nez v10, :cond_4

    move v10, v7

    goto :goto_4

    :cond_4
    move v10, v3

    :goto_4
    aput-boolean v10, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    move v9, v3

    :goto_5
    if-ge v9, v2, :cond_8

    .line 551
    aget-boolean v10, v8, v9

    if-eqz v10, :cond_7

    goto :goto_7

    :cond_7
    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    .line 447
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 444
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u7f3a\u5c11\u5f53\u524d\u5408\u6cd5\u52a8\u4f5c mask"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 449
    :cond_a
    array-length v2, v0

    if-ne v2, v1, :cond_18

    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getActionDim()I

    move-result v2

    new-array v8, v2, [Z

    move v9, v3

    :goto_6
    if-ge v9, v2, :cond_b

    aput-boolean v7, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_6

    .line 450
    :cond_b
    :goto_7
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 451
    new-instance v9, Lai/onnxruntime/OrtSession$RunOptions;

    invoke-direct {v9}, Lai/onnxruntime/OrtSession$RunOptions;-><init>()V

    .line 452
    sget-object v10, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->timeoutScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v11, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$$ExternalSyntheticLambda2;

    invoke-direct {v11, v9}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$$ExternalSyntheticLambda2;-><init>(Lai/onnxruntime/OrtSession$RunOptions;)V

    const-wide/16 v12, 0x1f4

    sget-object v14, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v10, v11, v12, v13, v14}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v10

    .line 454
    :try_start_0
    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    .line 455
    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->getEnvironment()Lai/onnxruntime/OrtEnvironment;

    move-result-object v12

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v0

    const-string v1, "copyOf(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getObsChannels()I

    move-result v1

    int-to-long v13, v1

    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getTileDim()I

    move-result v1

    int-to-long v4, v1

    const/4 v1, 0x3

    new-array v1, v1, [J

    const-wide/16 v15, 0x1

    aput-wide v15, v1, v3

    aput-wide v13, v1, v7

    const/4 v13, 0x2

    aput-wide v4, v1, v13

    invoke-static {v12, v0, v1}, Lai/onnxruntime/OnnxTensor;->createTensor(Lai/onnxruntime/OrtEnvironment;Ljava/nio/FloatBuffer;[J)Lai/onnxruntime/OnnxTensor;

    move-result-object v0

    .line 456
    move-object v1, v2

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object v1, v11

    check-cast v1, Ljava/util/Map;

    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getObsInputName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 457
    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getAuxInputs()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$AuxInput;

    .line 458
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$AuxInput;->getType()Lai/onnxruntime/OnnxJavaType;

    move-result-object v1

    sget-object v5, Lai/onnxruntime/OnnxJavaType;->BOOL:Lai/onnxruntime/OnnxJavaType;

    if-ne v1, v5, :cond_c

    .line 459
    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->getEnvironment()Lai/onnxruntime/OrtEnvironment;

    move-result-object v1

    filled-new-array {v8}, [[Z

    move-result-object v5

    invoke-static {v1, v5}, Lai/onnxruntime/OnnxTensor;->createTensor(Lai/onnxruntime/OrtEnvironment;Ljava/lang/Object;)Lai/onnxruntime/OnnxTensor;

    move-result-object v1

    move v14, v7

    move-object/from16 p4, v8

    goto :goto_b

    .line 460
    :cond_c
    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->getEnvironment()Lai/onnxruntime/OrtEnvironment;

    move-result-object v1

    array-length v5, v8

    new-array v12, v5, [F

    move v14, v3

    :goto_9
    if-ge v14, v5, :cond_e

    aget-boolean v17, v8, v14

    if-eqz v17, :cond_d

    const/high16 v17, 0x3f800000    # 1.0f

    goto :goto_a

    :cond_d
    const/16 v17, 0x0

    :goto_a
    aput v17, v12, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_9

    :cond_e
    invoke-static {v12}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v5

    array-length v12, v8

    move-object/from16 p4, v8

    int-to-long v7, v12

    new-array v12, v13, [J

    aput-wide v15, v12, v3

    const/4 v14, 0x1

    aput-wide v7, v12, v14

    invoke-static {v1, v5, v12}, Lai/onnxruntime/OnnxTensor;->createTensor(Lai/onnxruntime/OrtEnvironment;Ljava/nio/FloatBuffer;[J)Lai/onnxruntime/OnnxTensor;

    move-result-object v1

    .line 461
    :goto_b
    move-object v5, v2

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object v5, v11

    check-cast v5, Ljava/util/Map;

    invoke-interface {v5, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v8, p4

    move v7, v14

    goto :goto_8

    :cond_f
    move-object/from16 p4, v8

    .line 463
    check-cast v11, Ljava/util/Map;

    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getActionOutputName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    move-object/from16 v1, p1

    invoke-virtual {v1, v11, v0, v9}, Lai/onnxruntime/OrtSession;->run(Ljava/util/Map;Ljava/util/Set;Lai/onnxruntime/OrtSession$RunOptions;)Lai/onnxruntime/OrtSession$Result;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/AutoCloseable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v0, v1

    check-cast v0, Lai/onnxruntime/OrtSession$Result;

    .line 464
    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getActionOutputName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lai/onnxruntime/OrtSession$Result;->get(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    const-string v4, "null cannot be cast to non-null type ai.onnxruntime.OnnxTensor"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lai/onnxruntime/OnnxTensor;

    invoke-virtual {v0}, Lai/onnxruntime/OnnxTensor;->getFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 465
    invoke-virtual {v0}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v4

    new-array v5, v4, [F

    invoke-virtual {v0, v5}, Ljava/nio/FloatBuffer;->get([F)Ljava/nio/FloatBuffer;

    .line 466
    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getActionDim()I

    move-result v0

    if-ne v4, v0, :cond_16

    move v0, v3

    :goto_c
    if-ge v0, v4, :cond_14

    .line 468
    aget-boolean v7, p4, v0

    if-eqz v7, :cond_12

    aget v7, v5, v0

    invoke-static {v7}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v8

    if-nez v8, :cond_11

    invoke-static {v7}, Ljava/lang/Float;->isNaN(F)Z

    move-result v7

    if-nez v7, :cond_11

    invoke-virtual/range {p2 .. p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getContractKind()I

    move-result v7

    if-eqz v7, :cond_10

    aget v7, v5, v0

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const v8, 0x461c4000    # 10000.0f

    cmpg-float v7, v7, v8

    if-gtz v7, :cond_11

    :cond_10
    const/4 v7, 0x0

    goto :goto_d

    :cond_11
    const-string v0, "\u6a21\u578b\u5408\u6cd5\u52a8\u4f5c\u8f93\u51fa\u65e0\u6548"

    new-instance v4, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 469
    :cond_12
    aget v7, v5, v0

    invoke-static {v7}, Ljava/lang/Float;->isNaN(F)Z

    move-result v7

    if-nez v7, :cond_13

    const/4 v7, 0x0

    aput v7, v5, v0

    :goto_d
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_14
    const/4 v0, 0x0

    .line 471
    :try_start_2
    invoke-static {v1, v0}, Lkotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 474
    check-cast v2, Ljava/lang/Iterable;

    .line 553
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lai/onnxruntime/OnnxTensor;

    .line 474
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v1}, Lai/onnxruntime/OnnxTensor;->close()V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    .line 475
    :cond_15
    invoke-interface {v10, v3}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    invoke-virtual {v9}, Lai/onnxruntime/OrtSession$RunOptions;->close()V

    return-object v5

    .line 466
    :cond_16
    :try_start_3
    const-string v0, "\u6a21\u578b\u8f93\u51fa\u957f\u5ea6\u65e0\u6548"

    new-instance v4, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception v0

    move-object v4, v0

    .line 475
    :try_start_4
    throw v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    move-object v5, v0

    :try_start_5
    invoke-static {v1, v4}, Lkotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v0

    move-object v1, v0

    .line 474
    check-cast v2, Ljava/lang/Iterable;

    .line 553
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lai/onnxruntime/OnnxTensor;

    .line 474
    :try_start_6
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v0}, Lai/onnxruntime/OnnxTensor;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_f

    :catchall_3
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    .line 475
    :cond_17
    invoke-interface {v10, v3}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    invoke-virtual {v9}, Lai/onnxruntime/OrtSession$RunOptions;->close()V

    throw v1

    .line 449
    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic run$default(Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;Lai/onnxruntime/OrtSession;Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;[FZILjava/lang/Object;)[F
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    .line 439
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->run(Lai/onnxruntime/OrtSession;Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;[FZ)[F

    move-result-object p0

    return-object p0
.end method

.method private static final run$lambda$65(Lai/onnxruntime/OrtSession$RunOptions;)V
    .locals 1

    .line 452
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lai/onnxruntime/OrtSession$RunOptions;->setTerminate(Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method private final selectedFile(Landroid/content/Context;I)Ljava/io/File;
    .locals 2

    .line 508
    const-string p0, "onnx-policy-models"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "file_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 509
    new-instance p2, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_0

    .line 510
    :cond_0
    new-instance p0, Ljava/io/File;

    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v1, "models"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "policy-"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ".onnx"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object p2, p0

    :goto_0
    return-object p2
.end method

.method private final tensorInfo(Lai/onnxruntime/NodeInfo;)Lai/onnxruntime/TensorInfo;
    .locals 0

    .line 479
    invoke-virtual {p1}, Lai/onnxruntime/NodeInfo;->getInfo()Lai/onnxruntime/ValueInfo;

    move-result-object p0

    instance-of p1, p0, Lai/onnxruntime/TensorInfo;

    if-eqz p1, :cond_0

    check-cast p0, Lai/onnxruntime/TensorInfo;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    return-object p0

    .line 480
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u53ea\u652f\u6301\u7a20\u5bc6\u5f20\u91cf\u6a21\u578b"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static final timeoutScheduler$lambda$2(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 36
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "majmax-onnx-timeout"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method private final validateOnnx(Ljava/io/File;Ljava/lang/Integer;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;
    .locals 1

    .line 378
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->createSession(Ljava/io/File;)Lai/onnxruntime/OrtSession;

    move-result-object p0

    move-object p1, p0

    check-cast p1, Ljava/lang/AutoCloseable;

    :try_start_0
    move-object v0, p1

    check-cast v0, Lai/onnxruntime/OrtSession;

    .line 379
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    invoke-direct {v0, p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->inspectAndVerifyOnnx(Lai/onnxruntime/OrtSession;Ljava/lang/Integer;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lkotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p2

    invoke-static {p1, p0}, Lkotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw p2
.end method

.method static synthetic validateOnnx$default(Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;Ljava/io/File;Ljava/lang/Integer;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 376
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->validateOnnx(Ljava/io/File;Ljava/lang/Integer;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final closeAll()V
    .locals 3

    .line 502
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->sessions:Ljava/util/Map;

    monitor-enter p0

    .line 503
    :try_start_0
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 555
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 503
    :try_start_1
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->getSession()Lai/onnxruntime/OrtSession;

    move-result-object v1

    invoke-virtual {v1}, Lai/onnxruntime/OrtSession;->close()V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_2
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 504
    :cond_0
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->sessions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->activeSessions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->failedPlayers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 505
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 502
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final delete(Landroid/content/Context;I)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 126
    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->selectedFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object p0

    .line 127
    const-string v0, "onnx-policy-models"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 128
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "enabled_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 129
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "name_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 130
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sha_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 131
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "file_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 132
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "format_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 133
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 134
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->sessions:Ljava/util/Map;

    monitor-enter v0

    .line 135
    :try_start_0
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 515
    instance-of v2, v1, Ljava/util/Collection;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 516
    :cond_0
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;

    .line 135
    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->getFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_2
    :goto_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 136
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 134
    monitor-exit v0

    .line 137
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    const-string v3, "INFO"

    const-string v4, "assistant.model"

    const-string v5, "MODEL_DELETED"

    .line 138
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "count"

    invoke-virtual {p0, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v6

    const-string p0, "put(...)"

    invoke-static {v6, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, p1

    .line 137
    invoke-virtual/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void

    :catchall_0
    move-exception p0

    .line 134
    monitor-exit v0

    throw p0
.end method

.method public final enabledMask(Landroid/content/Context;)I
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x4

    .line 93
    invoke-virtual {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->selectedCustom(Landroid/content/Context;I)Z

    move-result v0

    const/4 v1, 0x3

    invoke-virtual {p0, p1, v1}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->selectedCustom(Landroid/content/Context;I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    or-int/2addr p0, v0

    return p0
.end method

.method public final import(Landroid/content/Context;Landroid/net/Uri;)Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;
    .locals 52

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    move-object/from16 v14, p2

    const-string v13, "models/incoming/"

    const-string v1, "context"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "uri"

    invoke-static {v14, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 142
    invoke-virtual/range {p0 .. p1}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->initialize(Landroid/content/Context;)V

    .line 143
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v1, "toString(...)"

    invoke-static {v12, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 144
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v17

    .line 145
    new-instance v11, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v11}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    const-string v1, "metadata"

    iput-object v1, v11, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 146
    new-instance v10, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v10}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    .line 147
    new-instance v9, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v9}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    const-string v1, "unknown"

    iput-object v1, v9, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 148
    new-instance v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v8}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 149
    new-instance v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v7}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    const-string v1, "import_failed"

    iput-object v1, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 167
    const-string v16, "MODEL_IMPORT_STARTED"

    const/16 v19, 0x1c00

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object v1, v12

    move-object v2, v11

    move-object v3, v9

    move-object v4, v10

    move-wide/from16 v5, v17

    move-object/from16 v24, v7

    move-object v7, v8

    move-object/from16 v25, v8

    move-object/from16 v8, v24

    move-object/from16 v26, v9

    move-object/from16 v9, p2

    move-object/from16 v27, v10

    move-object/from16 v10, p1

    move-object/from16 v28, v11

    move-object/from16 v11, v16

    move-object/from16 v29, v12

    move-object/from16 v12, v21

    move-object/from16 v30, v13

    move-object/from16 v13, v22

    move-object/from16 v14, v23

    move/from16 v15, v19

    move-object/from16 v16, v20

    invoke-static/range {v1 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->import$log$default(Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/Integer;ILjava/lang/Object;)V

    const/4 v15, 0x0

    const/4 v14, 0x0

    .line 169
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v13, 0x1

    new-array v3, v13, [Ljava/lang/String;

    const-string v2, "_display_name"

    aput-object v2, v3, v15

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object/from16 v2, p2

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_36

    if-eqz v1, :cond_1

    :try_start_1
    check-cast v1, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 170
    :try_start_2
    move-object v2, v1

    check-cast v2, Landroid/database/Cursor;

    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :cond_0
    move-object v2, v14

    :goto_0
    :try_start_3
    invoke-static {v1, v14}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v2, :cond_1

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_5
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v0

    move-object/from16 v16, v0

    move-object/from16 v40, v14

    move-object/from16 v7, v24

    move-object/from16 v21, v25

    move-object/from16 v34, v26

    move-object/from16 v9, v27

    move-object/from16 v51, v28

    :goto_1
    move-object/from16 v39, v29

    move/from16 v26, v15

    goto/16 :goto_2f

    .line 171
    :cond_1
    :try_start_6
    invoke-virtual/range {p2 .. p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v2, "file"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_36

    if-eqz v1, :cond_2

    move-object/from16 v1, p2

    goto :goto_2

    :cond_2
    move-object v1, v14

    :goto_2
    if-eqz v1, :cond_3

    :try_start_7
    invoke-virtual {v1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    goto :goto_3

    :cond_3
    move-object v2, v14

    :goto_3
    if-nez v2, :cond_4

    const-string v2, "policy.onnx"
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :cond_4
    :goto_4
    move-object v12, v2

    .line 172
    :try_start_8
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v12, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "toLowerCase(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 173
    const-string v2, ".pth"

    const/4 v11, 0x2

    invoke-static {v1, v2, v15, v11, v14}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_36

    if-nez v2, :cond_6

    :try_start_9
    const-string v2, ".pt"

    invoke-static {v1, v2, v15, v11, v14}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    if-eqz v2, :cond_5

    goto :goto_5

    :cond_5
    move v2, v15

    goto :goto_6

    :cond_6
    :goto_5
    move v2, v13

    .line 174
    :goto_6
    :try_start_a
    const-string v3, ".onnx"

    invoke-static {v1, v3, v15, v11, v14}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    .line 175
    const-string v3, "extension"
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_36

    move-object/from16 v10, v28

    :try_start_b
    iput-object v3, v10, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_35

    if-eqz v2, :cond_7

    .line 176
    :try_start_c
    const-string v3, "pth"

    goto :goto_7

    :catchall_3
    move-exception v0

    move-object/from16 v16, v0

    move-object/from16 v51, v10

    move-object/from16 v40, v14

    move-object/from16 v7, v24

    move-object/from16 v21, v25

    move-object/from16 v34, v26

    move-object/from16 v9, v27

    goto :goto_1

    :cond_7
    if-eqz v1, :cond_8

    const-string v3, "onnx"
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    goto :goto_7

    :cond_8
    :try_start_d
    const-string v3, "unknown"
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_35

    :goto_7
    move-object/from16 v9, v26

    :try_start_e
    iput-object v3, v9, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_34

    if-nez v2, :cond_a

    if-eqz v1, :cond_9

    goto :goto_8

    .line 177
    :cond_9
    :try_start_f
    const-string v0, "\u8bf7\u9009\u62e9 .onnx\u3001.pth \u6216 .pt \u6a21\u578b\u6587\u4ef6"

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    :catchall_4
    move-exception v0

    move-object/from16 v16, v0

    move-object/from16 v34, v9

    move-object/from16 v51, v10

    move-object/from16 v40, v14

    move/from16 v26, v15

    move-object/from16 v7, v24

    move-object/from16 v21, v25

    move-object/from16 v9, v27

    move-object/from16 v39, v29

    goto/16 :goto_2f

    .line 179
    :cond_a
    :goto_8
    :try_start_10
    new-instance v8, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    move-object/from16 v4, v30

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_34

    move-object/from16 v7, v29

    :try_start_11
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v8, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_33

    .line 181
    :try_start_12
    new-instance v5, Ljava/io/File;
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_32

    if-eqz v2, :cond_b

    :try_start_13
    const-string v1, "policy.pth"
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_5

    goto :goto_9

    :catchall_5
    move-exception v0

    move-object/from16 v16, v0

    move-object/from16 v39, v7

    move-object/from16 v40, v8

    move-object/from16 v34, v9

    move-object/from16 v51, v10

    move/from16 v26, v15

    move-object/from16 v7, v24

    move-object/from16 v21, v25

    move-object/from16 v9, v27

    goto/16 :goto_2f

    :cond_b
    :try_start_14
    const-string v1, "policy.onnx"

    :goto_9
    invoke-direct {v5, v8, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 182
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v6

    .line 183
    new-instance v4, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v4}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    iput-boolean v2, v4, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 184
    const-string v1, "read_source"

    iput-object v1, v10, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 185
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    move-object/from16 v3, p2

    invoke-virtual {v1, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1

    if-eqz v1, :cond_24

    .line 186
    instance-of v2, v1, Ljava/io/BufferedInputStream;
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_32

    const/16 v15, 0x2000

    if-eqz v2, :cond_c

    :try_start_15
    check-cast v1, Ljava/io/BufferedInputStream;
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_6

    goto :goto_c

    :catchall_6
    move-exception v0

    move-object/from16 v16, v0

    move-object/from16 v39, v7

    move-object/from16 v40, v8

    move-object/from16 v34, v9

    move-object/from16 v51, v10

    move-object/from16 v7, v24

    move-object/from16 v21, v25

    :goto_a
    move-object/from16 v9, v27

    :goto_b
    const/16 v26, 0x0

    goto/16 :goto_2f

    :cond_c
    :try_start_16
    new-instance v2, Ljava/io/BufferedInputStream;

    invoke-direct {v2, v1, v15}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    move-object v1, v2

    :goto_c
    move-object v2, v1

    check-cast v2, Ljava/io/Closeable;
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_30

    :try_start_17
    move-object v1, v2

    check-cast v1, Ljava/io/BufferedInputStream;

    const/4 v15, 0x4

    .line 187
    invoke-virtual {v1, v15}, Ljava/io/BufferedInputStream;->mark(I)V

    .line 188
    new-array v11, v15, [I
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_2e

    const/4 v14, 0x0

    :goto_d
    if-ge v14, v15, :cond_d

    :try_start_18
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->read()I

    move-result v22

    aput v22, v11, v14
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_7

    add-int/lit8 v14, v14, 0x1

    goto :goto_d

    :catchall_7
    move-exception v0

    move-object v1, v0

    move-object/from16 v39, v7

    move-object/from16 v40, v8

    move-object/from16 v34, v9

    move-object/from16 v51, v10

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v9, v27

    :goto_e
    const/16 v26, 0x0

    goto/16 :goto_27

    .line 189
    :cond_d
    :try_start_19
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->reset()V

    .line 190
    sget-object v14, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    invoke-direct {v14, v11}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->isZipArchive([I)Z

    move-result v11
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_2e

    if-eqz v11, :cond_e

    .line 192
    :try_start_1a
    iput-boolean v13, v4, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_7

    .line 194
    :cond_e
    :try_start_1b
    iget-boolean v11, v4, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_2e

    if-eqz v11, :cond_f

    :try_start_1c
    const-string v11, "pth"
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_7

    goto :goto_f

    :cond_f
    :try_start_1d
    const-string v11, "onnx"

    :goto_f
    iput-object v11, v9, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 195
    const-string v11, "MODEL_IMPORT_FORMAT_DETECTED"
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_2e

    const/16 v22, 0x1c00

    const/16 v23, 0x0

    const/4 v14, 0x0

    const/16 v26, 0x0

    const/16 v28, 0x0

    move-object/from16 v34, v1

    move-object v1, v7

    move-object/from16 v35, v2

    move-object v2, v10

    move-object v3, v9

    move-object/from16 v36, v4

    move-object/from16 v4, v27

    move-object/from16 v37, v5

    move-object/from16 v38, v6

    move-wide/from16 v5, v17

    move-object/from16 v39, v7

    move-object/from16 v7, v25

    move-object/from16 v40, v8

    move-object/from16 v8, v24

    move-object/from16 v41, v9

    move-object/from16 v9, p2

    move-object/from16 v42, v10

    move-object/from16 v10, p1

    move-object/from16 v43, v12

    move-object v12, v14

    move v14, v13

    move-object/from16 v13, v26

    move-object/from16 v14, v28

    move/from16 v15, v22

    move-object/from16 v16, v23

    :try_start_1e
    invoke-static/range {v1 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->import$log$default(Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/Integer;ILjava/lang/Object;)V

    .line 196
    const-string v1, "copy_source"
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_2d

    move-object/from16 v15, v42

    :try_start_1f
    iput-object v1, v15, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    new-instance v1, Ljava/io/FileOutputStream;

    move-object/from16 v14, v37

    .line 197
    invoke-direct {v1, v14}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v1, Ljava/io/OutputStream;

    instance-of v2, v1, Ljava/io/BufferedOutputStream;
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_2c

    if-eqz v2, :cond_10

    :try_start_20
    check-cast v1, Ljava/io/BufferedOutputStream;
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_8

    goto :goto_10

    :catchall_8
    move-exception v0

    move-object v1, v0

    move-object/from16 v51, v15

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v9, v27

    move-object/from16 v2, v35

    move-object/from16 v34, v41

    goto :goto_e

    :cond_10
    :try_start_21
    new-instance v2, Ljava/io/BufferedOutputStream;

    const/16 v3, 0x2000

    invoke-direct {v2, v1, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    move-object v1, v2

    :goto_10
    check-cast v1, Ljava/io/Closeable;
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_2c

    :try_start_22
    move-object v2, v1

    check-cast v2, Ljava/io/BufferedOutputStream;

    const/high16 v3, 0x10000

    .line 198
    new-array v3, v3, [B

    move-object/from16 v4, v34

    .line 200
    :goto_11
    invoke-virtual {v4, v3}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v5
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_29

    if-ltz v5, :cond_12

    move-object/from16 v13, v27

    .line 202
    :try_start_23
    iget-wide v6, v13, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    int-to-long v8, v5

    add-long/2addr v6, v8

    iput-wide v6, v13, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 203
    iget-wide v6, v13, Lkotlin/jvm/internal/Ref$LongRef;->element:J
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_a

    const-wide/32 v8, 0x12c00000

    cmp-long v6, v6, v8

    if-gtz v6, :cond_11

    move-object/from16 v6, v38

    const/4 v12, 0x0

    .line 204
    :try_start_24
    invoke-virtual {v6, v3, v12, v5}, Ljava/security/MessageDigest;->update([BII)V

    .line 205
    invoke-virtual {v2, v3, v12, v5}, Ljava/io/BufferedOutputStream;->write([BII)V

    move-object/from16 v38, v6

    move-object/from16 v27, v13

    goto :goto_11

    :catchall_9
    move-exception v0

    goto :goto_12

    :cond_11
    const/4 v12, 0x0

    .line 203
    const-string v0, "\u6a21\u578b\u6587\u4ef6\u8d85\u8fc7 300 MiB \u9650\u5236"

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_9

    :catchall_a
    move-exception v0

    const/4 v12, 0x0

    :goto_12
    move-object v3, v0

    move/from16 v26, v12

    move-object v9, v13

    move-object/from16 v51, v15

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v2, v35

    move-object/from16 v34, v41

    goto/16 :goto_24

    :cond_12
    move-object/from16 v13, v27

    move-object/from16 v6, v38

    const/4 v12, 0x0

    .line 207
    :try_start_25
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_28

    const/4 v11, 0x0

    .line 197
    :try_start_26
    invoke-static {v1, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 208
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_27

    move-object/from16 v2, v35

    .line 186
    :try_start_27
    invoke-static {v2, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 209
    iget-wide v1, v13, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_23

    .line 210
    invoke-virtual {v6}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    const-string v2, "digest(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, ""

    move-object/from16 v27, v2

    check-cast v27, Ljava/lang/CharSequence;

    new-instance v32, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$$ExternalSyntheticLambda3;

    invoke-direct/range {v32 .. v32}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$$ExternalSyntheticLambda3;-><init>()V

    const/16 v33, 0x1e

    const/16 v34, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-object/from16 v26, v1

    invoke-static/range {v26 .. v34}, Lkotlin/collections/ArraysKt;->joinToString$default([BLjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 211
    const-string v16, "MODEL_IMPORT_FILE_COPIED"
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_26

    const/16 v19, 0x1c00

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v1, v39

    move-object v2, v15

    move-object/from16 v3, v41

    move-object v4, v13

    move-wide/from16 v5, v17

    move-object/from16 v7, v25

    move-object/from16 v8, v24

    move-object/from16 v9, p2

    move-object/from16 v44, v10

    move-object/from16 v10, p1

    move-object/from16 v11, v16

    move-object/from16 v12, v21

    move-object/from16 v27, v13

    move-object/from16 v13, v22

    move-object/from16 v37, v14

    move-object/from16 v14, v23

    move-object/from16 v45, v15

    move/from16 v15, v19

    move-object/from16 v16, v20

    :try_start_28
    invoke-static/range {v1 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->import$log$default(Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/Integer;ILjava/lang/Object;)V

    move-object/from16 v1, v36

    .line 213
    iget-boolean v1, v1, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_25

    const/16 v15, 0x40

    if-eqz v1, :cond_1a

    .line 216
    :try_start_29
    const-string v0, "pth_archive_load_selftest"
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_18

    move-object/from16 v14, v45

    :try_start_2a
    iput-object v0, v14, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 217
    const-string v10, "MODEL_IMPORT_VALIDATION_STARTED"
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_17

    const/16 v16, 0x1c00

    const/16 v19, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v0, v39

    move-object v1, v14

    move-object/from16 v2, v41

    move-object/from16 v3, v27

    move-wide/from16 v4, v17

    move-object/from16 v6, v25

    move-object/from16 v7, v24

    move-object/from16 v8, p2

    move-object/from16 v9, p1

    move-object/from16 v42, v14

    move/from16 v14, v16

    move-object/from16 v15, v19

    :try_start_2b
    invoke-static/range {v0 .. v15}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->import$log$default(Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/Integer;ILjava/lang/Object;)V

    .line 218
    invoke-virtual/range {v37 .. v37}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getAbsolutePath(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v15, 0x0

    invoke-static {v15, v0, v15}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->loadMortalPth(ILjava/lang/String;Z)I

    move-result v14

    .line 219
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_16

    move-object/from16 v13, v25

    :try_start_2c
    iput-object v0, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_15

    const/4 v0, -0x7

    if-eq v14, v0, :cond_19

    const/4 v0, 0x4

    if-eq v14, v0, :cond_14

    const/4 v0, 0x3

    if-ne v14, v0, :cond_13

    goto :goto_14

    .line 225
    :cond_13
    :try_start_2d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "invalid_mortal_pth_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2d
    .catchall {:try_start_2d .. :try_end_2d} :catchall_c

    move-object/from16 v12, v24

    :try_start_2e
    iput-object v0, v12, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 226
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u652f\u6301\u5b9e\u9a8c\u6027 Mortal \u56db\u9ebb v3/v4 \u4e0e\u4e09\u9ebb v4\uff1b\u6743\u91cd\u6587\u4ef6\u65e0\u6548\u6216\u7ed3\u6784\u4e0d\u53d7\u652f\u6301 (\u72b6\u6001\u7801: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2e
    .catchall {:try_start_2e .. :try_end_2e} :catchall_b

    :catchall_b
    move-exception v0

    goto :goto_13

    :catchall_c
    move-exception v0

    move-object/from16 v12, v24

    :goto_13
    move-object/from16 v16, v0

    move-object v7, v12

    move-object/from16 v21, v13

    move/from16 v26, v15

    move-object/from16 v9, v27

    move-object/from16 v34, v41

    move-object/from16 v51, v42

    goto/16 :goto_2f

    :cond_14
    :goto_14
    move-object/from16 v12, v24

    .line 229
    :try_start_2f
    const-string v10, "MODEL_IMPORT_VALIDATED"

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16
    :try_end_2f
    .catchall {:try_start_2f .. :try_end_2f} :catchall_12

    const/16 v19, 0xc00

    const/16 v20, 0x0

    const/4 v11, 0x0

    const/16 v21, 0x0

    move-object/from16 v0, v39

    move-object/from16 v1, v42

    move-object/from16 v2, v41

    move-object/from16 v3, v27

    move-wide/from16 v4, v17

    move-object v6, v13

    move-object v7, v12

    move-object/from16 v8, p2

    move-object/from16 v9, p1

    move-object/from16 v24, v12

    move-object/from16 v12, v21

    move-object/from16 v21, v13

    move-object/from16 v13, v16

    move/from16 v46, v14

    move/from16 v14, v19

    move-object/from16 v15, v20

    :try_start_30
    invoke-static/range {v0 .. v15}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->import$log$default(Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/Integer;ILjava/lang/Object;)V

    .line 230
    const-string v0, "save_model"
    :try_end_30
    .catchall {:try_start_30 .. :try_end_30} :catchall_11

    move-object/from16 v15, v42

    :try_start_31
    iput-object v0, v15, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 231
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "models"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v14, v46

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v13, v44

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 232
    new-instance v1, Ljava/io/File;

    const-string v2, "policy.pth"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 233
    new-instance v2, Ljava/io/File;

    const-string v3, "policy.tmp"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v32, 0x4

    const/16 v33, 0x0

    const/16 v30, 0x1

    const/16 v31, 0x0

    move-object/from16 v28, v37

    move-object/from16 v29, v2

    .line 234
    invoke-static/range {v28 .. v33}, Lkotlin/io/FilesKt;->copyTo$default(Ljava/io/File;Ljava/io/File;ZIILjava/lang/Object;)Ljava/io/File;

    .line 235
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_31
    .catchall {:try_start_31 .. :try_end_31} :catchall_10

    if-eqz v0, :cond_15

    :try_start_32
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    :try_end_32
    .catchall {:try_start_32 .. :try_end_32} :catchall_d

    goto :goto_15

    :catchall_d
    move-exception v0

    move-object/from16 v16, v0

    move-object/from16 v51, v15

    move-object/from16 v7, v24

    goto/16 :goto_1d

    :cond_15
    :try_start_33
    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_18

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_15
    move-object/from16 v12, v43

    const/16 v11, 0x40

    .line 236
    invoke-static {v12, v11}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v12

    .line 237
    const-string v0, "onnx-policy-models"

    move-object/from16 v11, p1

    const/4 v10, 0x0

    invoke-virtual {v11, v0, v10}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 238
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "name_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v12}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 239
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sha_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v13}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 240
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "file_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "getFilesDir(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v3}, Lkotlin/io/FilesKt;->relativeTo(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 241
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "format_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "mortal-pth"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 242
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enabled_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v9, 0x1

    invoke-interface {v0, v1, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 243
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 244
    const-string v0, "complete"

    iput-object v0, v15, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 245
    const-string v16, "MODEL_IMPORTED"

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19
    :try_end_33
    .catchall {:try_start_33 .. :try_end_33} :catchall_10

    const/16 v20, 0xc00

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v25, 0x0

    move-object/from16 v0, v39

    move-object v1, v15

    move-object/from16 v2, v41

    move-object/from16 v3, v27

    move-wide/from16 v4, v17

    move-object/from16 v6, v21

    move-object/from16 v7, v24

    move-object/from16 v8, p2

    move-object/from16 v9, p1

    move-object/from16 v10, v16

    move-object/from16 v11, v23

    move-object/from16 v16, v12

    move-object/from16 v12, v25

    move-object/from16 v44, v13

    move-object/from16 v13, v19

    move/from16 v19, v14

    move/from16 v14, v20

    move-object/from16 v47, v15

    move-object/from16 v15, v22

    :try_start_34
    invoke-static/range {v0 .. v15}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->import$log$default(Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/Integer;ILjava/lang/Object;)V

    .line 246
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;
    :try_end_34
    .catchall {:try_start_34 .. :try_end_34} :catchall_e

    move-object/from16 v15, v27

    :try_start_35
    iget-wide v5, v15, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    const-string v8, "mortal-pth"

    move-object v2, v0

    move/from16 v3, v19

    move-object/from16 v4, v16

    move-object/from16 v7, v44

    invoke-direct/range {v2 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;-><init>(ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)V
    :try_end_35
    .catchall {:try_start_35 .. :try_end_35} :catchall_f

    .line 286
    invoke-virtual/range {v40 .. v40}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_17

    .line 518
    array-length v2, v1

    const/4 v15, 0x0

    :goto_16
    if-ge v15, v2, :cond_16

    aget-object v3, v1, v15

    .line 286
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v15, v15, 0x1

    goto :goto_16

    .line 519
    :cond_16
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 287
    :cond_17
    invoke-virtual/range {v40 .. v40}, Ljava/io/File;->delete()Z

    return-object v0

    :catchall_e
    move-exception v0

    goto :goto_17

    :cond_18
    move-object/from16 v47, v15

    move-object/from16 v15, v27

    .line 235
    :try_start_36
    const-string v0, "\u65e0\u6cd5\u4fdd\u5b58\u6a21\u578b\u6587\u4ef6"

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_36
    .catchall {:try_start_36 .. :try_end_36} :catchall_f

    :catchall_f
    move-exception v0

    goto :goto_19

    :catchall_10
    move-exception v0

    move-object/from16 v47, v15

    :goto_17
    move-object/from16 v15, v27

    goto :goto_19

    :catchall_11
    move-exception v0

    goto :goto_18

    :catchall_12
    move-exception v0

    move-object/from16 v24, v12

    move-object/from16 v21, v13

    :goto_18
    move-object/from16 v15, v27

    move-object/from16 v47, v42

    :goto_19
    move-object/from16 v16, v0

    move-object v9, v15

    move-object/from16 v7, v24

    goto :goto_1c

    :cond_19
    move-object/from16 v21, v13

    move-object/from16 v15, v27

    move-object/from16 v47, v42

    .line 221
    :try_start_37
    const-string v0, "invalid_pth_archive"
    :try_end_37
    .catchall {:try_start_37 .. :try_end_37} :catchall_14

    move-object/from16 v14, v24

    :try_start_38
    iput-object v0, v14, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 222
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "PyTorch \u6743\u91cd ZIP \u65e0\u6548\u6216\u8d85\u51fa\u9650\u5236\uff08\u6587\u4ef6 300 MiB\u3001\u89e3\u538b 600 MiB\u3001\u5143\u6570\u636e 4 MiB\u3001\u6761\u76ee 5000\uff09"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_38
    .catchall {:try_start_38 .. :try_end_38} :catchall_13

    :catchall_13
    move-exception v0

    goto :goto_1b

    :catchall_14
    move-exception v0

    move-object/from16 v14, v24

    goto :goto_1b

    :catchall_15
    move-exception v0

    move-object/from16 v21, v13

    move-object/from16 v14, v24

    goto :goto_1a

    :catchall_16
    move-exception v0

    move-object/from16 v14, v24

    move-object/from16 v21, v25

    :goto_1a
    move-object/from16 v15, v27

    move-object/from16 v47, v42

    goto :goto_1b

    :catchall_17
    move-exception v0

    move-object/from16 v47, v14

    move-object/from16 v14, v24

    move-object/from16 v21, v25

    move-object/from16 v15, v27

    goto :goto_1b

    :catchall_18
    move-exception v0

    move-object/from16 v14, v24

    move-object/from16 v21, v25

    move-object/from16 v15, v27

    move-object/from16 v47, v45

    :goto_1b
    move-object/from16 v16, v0

    move-object v7, v14

    move-object v9, v15

    :goto_1c
    move-object/from16 v34, v41

    move-object/from16 v51, v47

    goto/16 :goto_b

    :cond_1a
    move v11, v15

    move-object/from16 v14, v24

    move-object/from16 v21, v25

    move-object/from16 v15, v27

    move-object/from16 v12, v43

    move-object/from16 v47, v45

    const/4 v9, 0x1

    .line 249
    :try_start_39
    const-string v1, "onnx_external_weights"
    :try_end_39
    .catchall {:try_start_39 .. :try_end_39} :catchall_24

    move-object/from16 v13, v47

    :try_start_3a
    iput-object v1, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 250
    const-string v16, "MODEL_IMPORT_VALIDATION_STARTED"
    :try_end_3a
    .catchall {:try_start_3a .. :try_end_3a} :catchall_23

    const/16 v19, 0x1c00

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v1, v39

    move-object v2, v13

    move-object/from16 v3, v41

    move-object v4, v15

    move-wide/from16 v5, v17

    move-object/from16 v7, v21

    move-object v8, v14

    move v10, v9

    move-object/from16 v9, p2

    move-object/from16 v10, p1

    move-object/from16 v11, v16

    move-object/from16 v25, v12

    move-object/from16 v12, v22

    move-object/from16 v48, v13

    move-object/from16 v13, v23

    move-object/from16 v22, v14

    move-object/from16 v14, v24

    move-object/from16 v27, v15

    move/from16 v15, v19

    move-object/from16 v16, v20

    :try_start_3b
    invoke-static/range {v1 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->import$log$default(Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/Integer;ILjava/lang/Object;)V

    move-object/from16 v15, v37

    .line 251
    invoke-direct {v0, v15}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->rejectExternalWeights(Ljava/io/File;)V

    .line 252
    const-string v1, "onnx_load_selftest"
    :try_end_3b
    .catchall {:try_start_3b .. :try_end_3b} :catchall_22

    move-object/from16 v14, v48

    :try_start_3c
    iput-object v1, v14, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 253
    invoke-static {v0, v15, v2, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->validateOnnx$default(Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;Ljava/io/File;Ljava/lang/Integer;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    move-result-object v16

    .line 254
    invoke-virtual/range {v16 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getPlayers()I

    move-result v13

    .line 255
    invoke-virtual/range {v16 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getContractKind()I

    move-result v0
    :try_end_3c
    .catchall {:try_start_3c .. :try_end_3c} :catchall_21

    const/4 v12, 0x1

    if-ne v0, v12, :cond_1b

    :try_start_3d
    const-string v0, "mortal-onnx"
    :try_end_3d
    .catchall {:try_start_3d .. :try_end_3d} :catchall_19

    goto :goto_1e

    :catchall_19
    move-exception v0

    move-object/from16 v16, v0

    move-object/from16 v51, v14

    move-object/from16 v7, v22

    :goto_1d
    move-object/from16 v9, v27

    move-object/from16 v34, v41

    goto/16 :goto_b

    :cond_1b
    :try_start_3e
    const-string v0, "akagi-onnx"
    :try_end_3e
    .catchall {:try_start_3e .. :try_end_3e} :catchall_21

    :goto_1e
    move-object/from16 v11, v41

    :try_start_3f
    iput-object v0, v11, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 256
    const-string v10, "MODEL_IMPORT_VALIDATED"

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19
    :try_end_3f
    .catchall {:try_start_3f .. :try_end_3f} :catchall_20

    const/16 v20, 0xc00

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    move-object/from16 v0, v39

    move-object v1, v14

    move-object v2, v11

    move-object/from16 v3, v27

    move-wide/from16 v4, v17

    move-object/from16 v6, v21

    move-object/from16 v7, v22

    move-object/from16 v8, p2

    move-object/from16 v9, p1

    move-object/from16 v34, v11

    move-object/from16 v11, v24

    move-object/from16 v12, v26

    move/from16 v49, v13

    move-object/from16 v13, v19

    move-object/from16 v50, v14

    move/from16 v14, v20

    move-object/from16 v19, v15

    move-object/from16 v15, v23

    :try_start_40
    invoke-static/range {v0 .. v15}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->import$log$default(Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/Integer;ILjava/lang/Object;)V

    .line 257
    const-string v0, "save_model"
    :try_end_40
    .catchall {:try_start_40 .. :try_end_40} :catchall_1f

    move-object/from16 v15, v50

    :try_start_41
    iput-object v0, v15, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 258
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "models"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v14, v49

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v13, v44

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 259
    new-instance v1, Ljava/io/File;

    const-string v2, "policy.onnx"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 260
    new-instance v2, Ljava/io/File;

    const-string v3, "policy.tmp"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v32, 0x4

    const/16 v33, 0x0

    const/16 v30, 0x1

    const/16 v31, 0x0

    move-object/from16 v28, v19

    move-object/from16 v29, v2

    .line 261
    invoke-static/range {v28 .. v33}, Lkotlin/io/FilesKt;->copyTo$default(Ljava/io/File;Ljava/io/File;ZIILjava/lang/Object;)Ljava/io/File;

    .line 262
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_41
    .catchall {:try_start_41 .. :try_end_41} :catchall_1e

    if-eqz v0, :cond_1c

    :try_start_42
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    :try_end_42
    .catchall {:try_start_42 .. :try_end_42} :catchall_1a

    goto :goto_1f

    :catchall_1a
    move-exception v0

    move-object/from16 v16, v0

    move-object/from16 v51, v15

    move-object/from16 v7, v22

    goto/16 :goto_a

    :cond_1c
    :try_start_43
    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_22

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 263
    :goto_1f
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->sessions:Ljava/util/Map;

    monitor-enter v2
    :try_end_43
    .catchall {:try_start_43 .. :try_end_43} :catchall_1e

    .line 264
    :try_start_44
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 265
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    invoke-direct {v3, v1, v14}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->createValidatedCached(Ljava/io/File;I)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;

    move-result-object v3

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    :cond_1d
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_44
    .catchall {:try_start_44 .. :try_end_44} :catchall_1d

    .line 263
    :try_start_45
    monitor-exit v2

    .line 268
    invoke-virtual/range {v16 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getContractKind()I

    move-result v0
    :try_end_45
    .catchall {:try_start_45 .. :try_end_45} :catchall_1e

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1e

    :try_start_46
    const-string v0, "mortal-onnx"
    :try_end_46
    .catchall {:try_start_46 .. :try_end_46} :catchall_1a

    goto :goto_20

    :cond_1e
    :try_start_47
    const-string v0, "akagi-onnx"

    :goto_20
    move-object v12, v0

    .line 269
    invoke-virtual/range {v16 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getDescription()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1f

    move-object/from16 v0, v25

    :cond_1f
    check-cast v0, Ljava/lang/String;

    const/16 v3, 0x40

    invoke-static {v0, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    .line 270
    const-string v0, "onnx-policy-models"
    :try_end_47
    .catchall {:try_start_47 .. :try_end_47} :catchall_1e

    move-object/from16 v10, p1

    const/4 v9, 0x0

    :try_start_48
    invoke-virtual {v10, v0, v9}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 271
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "name_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v11}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 272
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sha_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v13}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 273
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "file_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "getFilesDir(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v4}, Lkotlin/io/FilesKt;->relativeTo(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 274
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "format_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v12}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 275
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "enabled_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 276
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 277
    const-string v0, "complete"

    iput-object v0, v15, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 278
    const-string v16, "MODEL_IMPORTED"

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19
    :try_end_48
    .catchall {:try_start_48 .. :try_end_48} :catchall_1c

    const/16 v20, 0xc00

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v0, v39

    move-object v1, v15

    move-object/from16 v2, v34

    move-object/from16 v3, v27

    move-wide/from16 v4, v17

    move-object/from16 v6, v21

    move-object/from16 v7, v22

    move-object/from16 v8, p2

    move/from16 v26, v9

    move-object/from16 v9, p1

    move-object/from16 v10, v16

    move-object/from16 v16, v11

    move-object/from16 v11, v24

    move-object/from16 v24, v12

    move-object/from16 v12, v25

    move-object/from16 v25, v13

    move-object/from16 v13, v19

    move/from16 v19, v14

    move/from16 v14, v20

    move-object/from16 v51, v15

    move-object/from16 v15, v23

    :try_start_49
    invoke-static/range {v0 .. v15}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->import$log$default(Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/Integer;ILjava/lang/Object;)V

    .line 279
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;
    :try_end_49
    .catchall {:try_start_49 .. :try_end_49} :catchall_1b

    move-object/from16 v9, v27

    :try_start_4a
    iget-wide v5, v9, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    move-object v2, v0

    move/from16 v3, v19

    move-object/from16 v4, v16

    move-object/from16 v7, v25

    move-object/from16 v8, v24

    invoke-direct/range {v2 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;-><init>(ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)V
    :try_end_4a
    .catchall {:try_start_4a .. :try_end_4a} :catchall_31

    .line 286
    invoke-virtual/range {v40 .. v40}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_21

    .line 518
    array-length v2, v1

    move/from16 v15, v26

    :goto_21
    if-ge v15, v2, :cond_20

    aget-object v3, v1, v15

    .line 286
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v15, v15, 0x1

    goto :goto_21

    .line 519
    :cond_20
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 287
    :cond_21
    invoke-virtual/range {v40 .. v40}, Ljava/io/File;->delete()Z

    return-object v0

    :catchall_1b
    move-exception v0

    goto/16 :goto_2a

    :catchall_1c
    move-exception v0

    move/from16 v26, v9

    move-object/from16 v51, v15

    goto/16 :goto_2a

    :catchall_1d
    move-exception v0

    move-object/from16 v51, v15

    move-object/from16 v9, v27

    const/16 v26, 0x0

    .line 263
    :try_start_4b
    monitor-exit v2

    throw v0

    :cond_22
    move-object/from16 v51, v15

    move-object/from16 v9, v27

    const/16 v26, 0x0

    .line 262
    const-string v0, "\u65e0\u6cd5\u4fdd\u5b58\u6a21\u578b\u6587\u4ef6"

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :catchall_1e
    move-exception v0

    move-object/from16 v51, v15

    goto/16 :goto_28

    :catchall_1f
    move-exception v0

    move-object/from16 v9, v27

    move-object/from16 v51, v50

    goto/16 :goto_29

    :catchall_20
    move-exception v0

    move-object/from16 v34, v11

    move-object/from16 v51, v14

    goto/16 :goto_28

    :catchall_21
    move-exception v0

    move-object/from16 v51, v14

    move-object/from16 v9, v27

    goto :goto_22

    :catchall_22
    move-exception v0

    move-object/from16 v9, v27

    move-object/from16 v34, v41

    move-object/from16 v51, v48

    goto/16 :goto_29

    :catchall_23
    move-exception v0

    move-object/from16 v51, v13

    move-object/from16 v22, v14

    move-object v9, v15

    :goto_22
    move-object/from16 v34, v41

    goto/16 :goto_29

    :catchall_24
    move-exception v0

    move-object/from16 v22, v14

    move-object v9, v15

    move-object/from16 v34, v41

    move-object/from16 v51, v47

    goto/16 :goto_29

    :catchall_25
    move-exception v0

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v9, v27

    move-object/from16 v34, v41

    move-object/from16 v51, v45

    goto/16 :goto_29

    :cond_23
    move/from16 v26, v12

    move-object v9, v13

    move-object/from16 v51, v15

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v34, v41

    .line 209
    const-string v0, "\u6a21\u578b\u6587\u4ef6\u4e3a\u7a7a"

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_4b
    .catchall {:try_start_4b .. :try_end_4b} :catchall_31

    :catchall_26
    move-exception v0

    move/from16 v26, v12

    move-object v9, v13

    move-object/from16 v51, v15

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v34, v41

    goto/16 :goto_2b

    :catchall_27
    move-exception v0

    move/from16 v26, v12

    move-object v9, v13

    move-object/from16 v51, v15

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v2, v35

    move-object/from16 v34, v41

    goto/16 :goto_26

    :catchall_28
    move-exception v0

    move/from16 v26, v12

    move-object v9, v13

    move-object/from16 v51, v15

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v2, v35

    move-object/from16 v34, v41

    goto :goto_23

    :catchall_29
    move-exception v0

    move-object/from16 v51, v15

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v9, v27

    move-object/from16 v2, v35

    move-object/from16 v34, v41

    const/16 v26, 0x0

    :goto_23
    move-object v3, v0

    .line 197
    :goto_24
    :try_start_4c
    throw v3
    :try_end_4c
    .catchall {:try_start_4c .. :try_end_4c} :catchall_2a

    :catchall_2a
    move-exception v0

    move-object v4, v0

    :try_start_4d
    invoke-static {v1, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4
    :try_end_4d
    .catchall {:try_start_4d .. :try_end_4d} :catchall_2b

    :catchall_2b
    move-exception v0

    goto :goto_26

    :catchall_2c
    move-exception v0

    move-object/from16 v51, v15

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v9, v27

    move-object/from16 v2, v35

    move-object/from16 v34, v41

    goto :goto_25

    :catchall_2d
    move-exception v0

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v9, v27

    move-object/from16 v2, v35

    move-object/from16 v34, v41

    move-object/from16 v51, v42

    goto :goto_25

    :catchall_2e
    move-exception v0

    move-object/from16 v39, v7

    move-object/from16 v40, v8

    move-object/from16 v34, v9

    move-object/from16 v51, v10

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v9, v27

    :goto_25
    const/16 v26, 0x0

    :goto_26
    move-object v1, v0

    .line 186
    :goto_27
    :try_start_4e
    throw v1
    :try_end_4e
    .catchall {:try_start_4e .. :try_end_4e} :catchall_2f

    :catchall_2f
    move-exception v0

    move-object v3, v0

    :try_start_4f
    invoke-static {v2, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3

    :catchall_30
    move-exception v0

    move-object/from16 v39, v7

    move-object/from16 v40, v8

    move-object/from16 v34, v9

    move-object/from16 v51, v10

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    :goto_28
    move-object/from16 v9, v27

    :goto_29
    const/16 v26, 0x0

    goto :goto_2b

    :cond_24
    move-object/from16 v39, v7

    move-object/from16 v40, v8

    move-object/from16 v34, v9

    move-object/from16 v51, v10

    move/from16 v26, v15

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v9, v27

    .line 185
    const-string v0, "\u65e0\u6cd5\u8bfb\u53d6\u6240\u9009\u6587\u4ef6"

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_4f
    .catchall {:try_start_4f .. :try_end_4f} :catchall_31

    :catchall_31
    move-exception v0

    goto :goto_2b

    :catchall_32
    move-exception v0

    move-object/from16 v39, v7

    move-object/from16 v40, v8

    move-object/from16 v34, v9

    move-object/from16 v51, v10

    move/from16 v26, v15

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    :goto_2a
    move-object/from16 v9, v27

    :goto_2b
    move-object/from16 v16, v0

    goto :goto_2e

    :catchall_33
    move-exception v0

    move-object/from16 v39, v7

    move-object/from16 v34, v9

    move-object/from16 v51, v10

    move-object v2, v14

    move/from16 v26, v15

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v9, v27

    goto :goto_2d

    :catchall_34
    move-exception v0

    move-object/from16 v34, v9

    move-object/from16 v51, v10

    move-object v2, v14

    move/from16 v26, v15

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v9, v27

    move-object/from16 v39, v29

    goto :goto_2d

    :catchall_35
    move-exception v0

    move-object/from16 v51, v10

    move-object v2, v14

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v34, v26

    move-object/from16 v9, v27

    goto :goto_2c

    :catchall_36
    move-exception v0

    move-object v2, v14

    move-object/from16 v22, v24

    move-object/from16 v21, v25

    move-object/from16 v34, v26

    move-object/from16 v9, v27

    move-object/from16 v51, v28

    :goto_2c
    move-object/from16 v39, v29

    move/from16 v26, v15

    :goto_2d
    move-object/from16 v16, v0

    move-object/from16 v40, v2

    :goto_2e
    move-object/from16 v7, v22

    .line 281
    :goto_2f
    :try_start_50
    iget-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    const-string v1, "import_failed"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    move-object/from16 v1, v51

    iget-object v0, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "_failed"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    goto :goto_30

    :cond_25
    move-object/from16 v1, v51

    .line 282
    :goto_30
    const-string v10, "MODEL_IMPORT_REJECTED"

    const-string v11, "ERROR"

    const/16 v14, 0x1000

    const/4 v15, 0x0

    const/4 v13, 0x0

    move-object/from16 v0, v39

    move-object/from16 v2, v34

    move-object v3, v9

    move-wide/from16 v4, v17

    move-object/from16 v6, v21

    move-object/from16 v8, p2

    move-object/from16 v9, p1

    move-object/from16 v12, v16

    invoke-static/range {v0 .. v15}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->import$log$default(Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$LongRef;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/Integer;ILjava/lang/Object;)V

    .line 283
    throw v16
    :try_end_50
    .catchall {:try_start_50 .. :try_end_50} :catchall_37

    :catchall_37
    move-exception v0

    if-eqz v40, :cond_28

    .line 286
    invoke-virtual/range {v40 .. v40}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_27

    .line 518
    array-length v2, v1

    move/from16 v15, v26

    :goto_31
    if-ge v15, v2, :cond_26

    aget-object v3, v1, v15

    move-object v4, v3

    check-cast v4, Ljava/io/File;

    .line 286
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v15, v15, 0x1

    goto :goto_31

    .line 519
    :cond_26
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 287
    :cond_27
    invoke-virtual/range {v40 .. v40}, Ljava/io/File;->delete()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 285
    :cond_28
    throw v0
.end method

.method public final info(Landroid/content/Context;I)Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;
    .locals 9

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x3

    if-eq p2, v0, :cond_1

    const/4 v0, 0x4

    if-ne p2, v0, :cond_0

    goto :goto_0

    .line 70
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Failed requirement."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 71
    :cond_1
    :goto_0
    const-string v0, "onnx-policy-models"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 72
    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->selectedFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object p0

    .line 73
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_2

    const/4 p0, 0x0

    return-object p0

    .line 74
    :cond_2
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "getName(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, ".pth"

    const/4 v3, 0x1

    invoke-static {p1, v2, v3}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, ".pt"

    invoke-static {p1, v1, v3}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    .line 77
    :cond_3
    const-string p1, "akagi-onnx"

    goto :goto_2

    .line 75
    :cond_4
    :goto_1
    const-string p1, "mortal-pth"

    .line 79
    :goto_2
    new-instance v8, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;

    .line 81
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "name_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    :cond_5
    move-object v3, v1

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 82
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v4

    .line 83
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "sha_"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, ""

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_6

    move-object v6, v1

    goto :goto_3

    :cond_6
    move-object v6, p0

    .line 84
    :goto_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "format_"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_7

    move-object v7, p1

    goto :goto_4

    :cond_7
    move-object v7, p0

    :goto_4
    move-object v1, v8

    move v2, p2

    .line 79
    invoke-direct/range {v1 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;-><init>(ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    return-object v8
.end method

.method public final initialize(Landroid/content/Context;)V
    .locals 0

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->appContext:Landroid/content/Context;

    return-void
.end method

.method public final prepareSelected(Landroid/content/Context;)V
    .locals 10

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->initialize(Landroid/content/Context;)V

    const/4 v0, 0x2

    .line 97
    new-array v0, v0, [Ljava/lang/Integer;

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 98
    invoke-virtual {p0, p1, v1}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->selectedCustom(Landroid/content/Context;I)Z

    move-result v3

    if-nez v3, :cond_1

    .line 99
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->sessions:Ljava/util/Map;

    monitor-enter v3

    :try_start_0
    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->activeSessions:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v3

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v3

    throw p0

    .line 102
    :cond_1
    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->activate(I)I

    move-result v3

    if-eqz v3, :cond_0

    .line 104
    const-string v3, "onnx-policy-models"

    invoke-virtual {p1, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 105
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "enabled_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 106
    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    const-string v6, "ERROR"

    const-string v7, "assistant.model"

    const-string v8, "MODEL_STARTUP_FALLBACK"

    .line 107
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "count"

    invoke-virtual {v3, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v9

    const-string v1, "put(...)"

    invoke-static {v9, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, p1

    .line 106
    invoke-virtual/range {v4 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final selectBuiltIn(Landroid/content/Context;I)V
    .locals 6

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    const-string p0, "onnx-policy-models"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "enabled_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 114
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    .line 115
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "count"

    invoke-virtual {p0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v5

    const-string p0, "put(...)"

    invoke-static {v5, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    const-string v2, "INFO"

    const-string v3, "assistant.model"

    const-string v4, "MODEL_BUILTIN"

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public final selectCustom(Landroid/content/Context;I)V
    .locals 6

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 119
    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->info(Landroid/content/Context;I)Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 120
    const-string p0, "onnx-policy-models"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enabled_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 121
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    .line 122
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "count"

    invoke-virtual {p0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v5

    const-string p0, "put(...)"

    invoke-static {v5, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    const-string v2, "INFO"

    const-string v3, "assistant.model"

    const-string v4, "MODEL_CUSTOM_SELECTED"

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void

    .line 119
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8bf7\u5148\u5bfc\u5165\u6709\u6548\u7684 .onnx \u6216 .pth \u6a21\u578b"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final selectedCustom(Landroid/content/Context;I)Z
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 89
    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->info(Landroid/content/Context;I)Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    const-string p0, "onnx-policy-models"

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 90
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "enabled_"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public final selfTest(Landroid/content/Context;I)Ljava/lang/String;
    .locals 9

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 358
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 359
    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->selectedFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v2

    .line 360
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 361
    const-string v3, "onnx-policy-models"

    const/4 v4, 0x0

    invoke-virtual {p1, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 362
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "format_"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, ""

    invoke-interface {p1, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    move-object v5, p1

    .line 363
    :goto_0
    const-string p1, "mortal-pth"

    invoke-static {v5, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const-string v3, " ms"

    if-nez p1, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v5, "getName(...)"

    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, ".pth"

    const/4 v7, 0x1

    invoke-static {p1, v6, v7}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, ".pt"

    invoke-static {p1, v5, v7}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_2

    .line 368
    :cond_1
    invoke-direct {p0, v2, p2}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->createValidatedCached(Ljava/io/File;I)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;

    move-result-object p0

    .line 369
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->getSession()Lai/onnxruntime/OrtSession;

    move-result-object p1

    check-cast p1, Ljava/lang/AutoCloseable;

    :try_start_0
    move-object v2, p1

    check-cast v2, Lai/onnxruntime/OrtSession;

    .line 370
    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->getSpec()Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    move-result-object v5

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->getSpec()Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    move-result-object v6

    invoke-virtual {v6}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getObsChannels()I

    move-result v6

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->getSpec()Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    move-result-object v8

    invoke-virtual {v8}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getTileDim()I

    move-result v8

    mul-int/2addr v6, v8

    new-array v6, v6, [F

    invoke-direct {v4, v2, v5, v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->run(Lai/onnxruntime/OrtSession;Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;[FZ)[F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    .line 369
    invoke-static {p1, v2}, Lkotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 372
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->getSpec()Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    move-result-object p0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->getContractKind()I

    move-result p0

    if-ne p0, v7, :cond_2

    const-string p0, "Mortal (.onnx)"

    goto :goto_1

    :cond_2
    const-string p0, "Akagi (.onnx)"

    .line 373
    :goto_1
    sget-object p1, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-virtual {p1, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u4eba "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u6a21\u578b\u53ef\u7528 \u00b7 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    .line 369
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p2

    invoke-static {p1, p0}, Lkotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw p2

    .line 364
    :cond_3
    :goto_2
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const-string p1, "getAbsolutePath(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, p0, v4}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->loadMortalPth(ILjava/lang/String;Z)I

    move-result p0

    if-ne p0, p2, :cond_4

    .line 366
    sget-object p0, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-virtual {p0, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\u4eba Mortal (.pth) \u52a0\u8f7d\u4e0e\u63a8\u7406\u81ea\u68c0\u901a\u8fc7\uff08\u5b9e\u9a8c\u6027\uff09\u00b7 "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 365
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Mortal .pth \u6a21\u578b\u81ea\u68c0\u5931\u8d25 (\u72b6\u6001\u7801: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 360
    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u5c1a\u672a\u5bfc\u5165"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\u4eba\u6a21\u578b"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
