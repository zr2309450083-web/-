.class public final Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;
.super Ljava/lang/Object;
.source "AiFloatingStyle.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine$Companion;,
        Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u0001\u0018\u0000 \u001d2\u00020\u0001:\u0001\u001dB\u0011\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u0016\u001a\u00020\u00032\u0006\u0010\u0017\u001a\u00020\u0018J\u0010\u0010\u0019\u001a\u00020\u00032\u0006\u0010\u001a\u001a\u00020\u0003H\u0002J\u0010\u0010\u001b\u001a\u00020\u00032\u0006\u0010\u001a\u001a\u00020\u0003H\u0002J\u0010\u0010\u001c\u001a\u00020\u00032\u0006\u0010\u001a\u001a\u00020\u0003H\u0002R\u001e\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0006\u001a\u00020\u0003@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u001e\u0010\u000b\u001a\u00020\n2\u0006\u0010\u0006\u001a\u00020\n@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0013\u0010\u000e\u001a\u0004\u0018\u00010\u000f8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0012\u001a\u00020\n8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0013\u0010\rR\u0011\u0010\u0014\u001a\u00020\n8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0015\u0010\r\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;",
        "",
        "initial",
        "Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;",
        "<init>",
        "(Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;)V",
        "value",
        "shape",
        "getShape",
        "()Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;",
        "",
        "tapArmed",
        "getTapArmed",
        "()Z",
        "idleDelay",
        "",
        "getIdleDelay",
        "()Ljava/lang/Long;",
        "tucksIntoEdge",
        "getTucksIntoEdge",
        "wantsIdleTimer",
        "getWantsIdleTimer",
        "apply",
        "action",
        "Lcom/yefeng/majmax/hookprobe/manager/FloatingAction;",
        "onTap",
        "current",
        "onDrag",
        "onIdle",
        "Companion",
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

.field public static final Companion:Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine$Companion;

.field public static final IDLE_STEP_MS:J = 0xbb8L


# instance fields
.field private shape:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

.field private tapArmed:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;->Companion:Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;-><init>(Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;)V
    .locals 1

    const-string v0, "initial"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 339
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 341
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;->shape:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 339
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;->CAPSULE:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    :cond_0
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;-><init>(Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;)V

    return-void
.end method

.method private final onDrag(Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;)Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;
    .locals 0

    .line 387
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;->PARKED:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    if-ne p1, p0, :cond_0

    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;->BUBBLE:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    :cond_0
    return-object p1
.end method

.method private final onIdle(Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;)Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;
    .locals 1

    .line 389
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;->ordinal()I

    move-result v0

    aget p0, p0, v0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_3

    const/4 v0, 0x4

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 391
    :cond_1
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;->PARKED:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    goto :goto_0

    .line 390
    :cond_2
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;->BUBBLE:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    :cond_3
    :goto_0
    return-object p1
.end method

.method private final onTap(Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;)Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;
    .locals 1

    .line 378
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    .line 381
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;->tapArmed:Z

    if-eqz p0, :cond_0

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;->PANEL:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;->CAPSULE:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    goto :goto_0

    .line 378
    :cond_1
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 383
    :cond_2
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;->PANEL:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    goto :goto_0

    .line 382
    :cond_3
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;->PANEL:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    :goto_0
    return-object p0
.end method


# virtual methods
.method public final apply(Lcom/yefeng/majmax/hookprobe/manager/FloatingAction;)Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;
    .locals 4

    const-string v0, "action"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 363
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;->shape:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    .line 364
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/FloatingAction;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_4

    const/4 v3, 0x2

    if-eq v1, v3, :cond_3

    const/4 v3, 0x3

    if-eq v1, v3, :cond_2

    const/4 v3, 0x4

    if-eq v1, v3, :cond_1

    const/4 v3, 0x5

    if-ne v1, v3, :cond_0

    .line 369
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;->onIdle(Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;)Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    move-result-object v1

    goto :goto_0

    .line 364
    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    :cond_1
    move-object v1, v0

    goto :goto_0

    .line 367
    :cond_2
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;->CAPSULE:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    goto :goto_0

    .line 366
    :cond_3
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;->onDrag(Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;)Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    move-result-object v1

    goto :goto_0

    .line 365
    :cond_4
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;->onTap(Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;)Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    move-result-object v1

    .line 372
    :goto_0
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/FloatingAction;->TAP:Lcom/yefeng/majmax/hookprobe/manager/FloatingAction;

    if-ne p1, v3, :cond_5

    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;->PARKED:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    if-ne v0, p1, :cond_5

    .line 373
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;->CAPSULE:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    if-ne v1, p1, :cond_5

    goto :goto_1

    :cond_5
    const/4 v2, 0x0

    .line 372
    :goto_1
    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;->tapArmed:Z

    .line 374
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;->shape:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    return-object v1
.end method

.method public final getIdleDelay()Ljava/lang/Long;
    .locals 2

    .line 350
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;->shape:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    const-wide/16 v0, 0xbb8

    .line 351
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    :goto_1
    return-object p0
.end method

.method public final getShape()Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;
    .locals 0

    .line 341
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;->shape:Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;

    return-object p0
.end method

.method public final getTapArmed()Z
    .locals 0

    .line 345
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;->tapArmed:Z

    return p0
.end method

.method public final getTucksIntoEdge()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final getWantsIdleTimer()Z
    .locals 0

    .line 359
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;->getIdleDelay()Ljava/lang/Long;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
