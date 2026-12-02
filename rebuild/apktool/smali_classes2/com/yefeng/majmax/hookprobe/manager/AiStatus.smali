.class public final Lcom/yefeng/majmax/hookprobe/manager/AiStatus;
.super Ljava/lang/Object;
.source "AiOverlayService.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u001a\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0017\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00060\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u001c\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/AiStatus;",
        "",
        "<init>",
        "()V",
        "mutable",
        "Lkotlinx/coroutines/flow/MutableStateFlow;",
        "Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;",
        "getMutable$MajsoulHookProbe_arm64Release",
        "()Lkotlinx/coroutines/flow/MutableStateFlow;",
        "state",
        "Lkotlinx/coroutines/flow/StateFlow;",
        "getState",
        "()Lkotlinx/coroutines/flow/StateFlow;",
        "startBlocked",
        "",
        "getStartBlocked$MajsoulHookProbe_arm64Release",
        "()Ljava/lang/String;",
        "setStartBlocked$MajsoulHookProbe_arm64Release",
        "(Ljava/lang/String;)V",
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

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AiStatus;

.field private static final mutable:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile startBlocked:Ljava/lang/String;

.field private static final state:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AiStatus;

    .line 37
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;

    const/4 v5, 0x7

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;-><init>(ZZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 38
    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;->state:Lkotlinx/coroutines/flow/StateFlow;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getMutable$MajsoulHookProbe_arm64Release()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;",
            ">;"
        }
    .end annotation

    .line 37
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final getStartBlocked$MajsoulHookProbe_arm64Release()Ljava/lang/String;
    .locals 0

    .line 48
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;->startBlocked:Ljava/lang/String;

    return-object p0
.end method

.method public final getState()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;",
            ">;"
        }
    .end annotation

    .line 38
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;->state:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final setStartBlocked$MajsoulHookProbe_arm64Release(Ljava/lang/String;)V
    .locals 0

    .line 48
    sput-object p1, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;->startBlocked:Ljava/lang/String;

    return-void
.end method
