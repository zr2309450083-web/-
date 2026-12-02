.class public final Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$Companion;
.super Ljava/lang/Object;
.source "HostBindingService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHostBindingService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HostBindingService.kt\ncom/yefeng/majmax/hookprobe/manager/HostBindingService$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,111:1\n1#2:112\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u0010\u0006\u001a\u00020\u0007R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$Companion;",
        "",
        "<init>",
        "()V",
        "instance",
        "Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;",
        "manualStop",
        "",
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


# direct methods
.method public static synthetic $r8$lambda$jQP5G2gB_szuleTt5RNXyEZ43Oo(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)V
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$Companion;->manualStop$lambda$3$lambda$2(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$Companion;-><init>()V

    return-void
.end method

.method private static final manualStop$lambda$3$lambda$2(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)V
    .locals 3

    .line 14
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$getClient$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$Companion;

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    new-instance v1, Landroid/os/Messenger;

    invoke-direct {v1, v0}, Landroid/os/Messenger;-><init>(Landroid/os/IBinder;)V

    const/4 v0, 0x0

    const/4 v2, 0x2

    invoke-static {v0, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 15
    :cond_0
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$release(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)V

    return-void
.end method


# virtual methods
.method public final manualStop()V
    .locals 2

    .line 12
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$getInstance$cp()Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 13
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$getMain$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$Companion$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$Companion$$ExternalSyntheticLambda0;-><init>(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
