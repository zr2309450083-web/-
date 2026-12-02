.class public final Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;
.super Ljava/lang/Object;
.source "AutoDiscardController.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u001a\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0017\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00060\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;",
        "",
        "<init>",
        "()V",
        "mutable",
        "Lkotlinx/coroutines/flow/MutableStateFlow;",
        "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;",
        "getMutable$MajsoulHookProbe_arm64Release",
        "()Lkotlinx/coroutines/flow/MutableStateFlow;",
        "state",
        "Lkotlinx/coroutines/flow/StateFlow;",
        "getState",
        "()Lkotlinx/coroutines/flow/StateFlow;",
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

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;

.field private static final mutable:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;",
            ">;"
        }
    .end annotation
.end field

.field private static final state:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;

    .line 13
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;-><init>(ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 14
    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->state:Lkotlinx/coroutines/flow/StateFlow;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 12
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
            "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;",
            ">;"
        }
    .end annotation

    .line 13
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->mutable:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final getState()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;",
            ">;"
        }
    .end annotation

    .line 14
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->state:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method
