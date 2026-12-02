.class public final Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;
.super Landroid/app/Service;
.source "HostBindingService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHostBindingService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HostBindingService.kt\ncom/yefeng/majmax/hookprobe/manager/HostBindingService\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,111:1\n1#2:112\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0007\u0018\u0000 !2\u00020\u0001:\u0001!B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0004\u001a\u00020\u0005H\u0016J\u0008\u0010\u0006\u001a\u00020\u0005H\u0002J\u0010\u0010\u0017\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\u0019H\u0002J\u0008\u0010\u001b\u001a\u00020\u0005H\u0002J\u0012\u0010\u001c\u001a\u00020\u000c2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016J\u0012\u0010\u001f\u001a\u00020\n2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016J\u0008\u0010 \u001a\u00020\u0005H\u0016R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;",
        "Landroid/app/Service;",
        "<init>",
        "()V",
        "onCreate",
        "",
        "lostCore",
        "main",
        "Landroid/os/Handler;",
        "bound",
        "",
        "client",
        "Landroid/os/IBinder;",
        "session",
        "",
        "clientPackage",
        "lease",
        "Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;",
        "death",
        "Landroid/os/IBinder$DeathRecipient;",
        "core",
        "Landroid/content/ServiceConnection;",
        "coreReady",
        "attach",
        "reply",
        "Landroid/os/Messenger;",
        "messenger",
        "release",
        "onBind",
        "intent",
        "Landroid/content/Intent;",
        "onUnbind",
        "onDestroy",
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

.field public static final Companion:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$Companion;

.field private static instance:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;


# instance fields
.field private bound:Z

.field private client:Landroid/os/IBinder;

.field private clientPackage:Ljava/lang/String;

.field private core:Landroid/content/ServiceConnection;

.field private coreReady:Z

.field private death:Landroid/os/IBinder$DeathRecipient;

.field private final lease:Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;

.field private final main:Landroid/os/Handler;

.field private final messenger:Landroid/os/Messenger;

.field private session:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$cQyqgYb_hlrLi-kzfWcKYzB3XKE(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Landroid/os/IBinder;J)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->attach$lambda$3(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Landroid/os/IBinder;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$nMpUrEDNmRI0jguvxWHqhDi48lk(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Landroid/os/IBinder;J)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->attach$lambda$3$lambda$2(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Landroid/os/IBinder;J)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 9
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->main:Landroid/os/Handler;

    .line 29
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;-><init>()V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->lease:Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;

    .line 60
    new-instance v0, Landroid/os/Messenger;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;

    invoke-direct {v2, p0, v1}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Landroid/os/Looper;)V

    check-cast v2, Landroid/os/Handler;

    invoke-direct {v0, v2}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->messenger:Landroid/os/Messenger;

    return-void
.end method

.method public static final synthetic access$attach(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Landroid/os/Messenger;)V
    .locals 0

    .line 9
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->attach(Landroid/os/Messenger;)V

    return-void
.end method

.method public static final synthetic access$getClient$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Landroid/os/IBinder;
    .locals 0

    .line 9
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->client:Landroid/os/IBinder;

    return-object p0
.end method

.method public static final synthetic access$getClientPackage$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Ljava/lang/String;
    .locals 0

    .line 9
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->clientPackage:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getCore$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Landroid/content/ServiceConnection;
    .locals 0

    .line 9
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->core:Landroid/content/ServiceConnection;

    return-object p0
.end method

.method public static final synthetic access$getCoreReady$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Z
    .locals 0

    .line 9
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->coreReady:Z

    return p0
.end method

.method public static final synthetic access$getInstance$cp()Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;
    .locals 1

    .line 9
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->instance:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    return-object v0
.end method

.method public static final synthetic access$getLease$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;
    .locals 0

    .line 9
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->lease:Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;

    return-object p0
.end method

.method public static final synthetic access$getMain$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Landroid/os/Handler;
    .locals 0

    .line 9
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->main:Landroid/os/Handler;

    return-object p0
.end method

.method public static final synthetic access$lostCore(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->lostCore()V

    return-void
.end method

.method public static final synthetic access$release(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->release()V

    return-void
.end method

.method public static final synthetic access$setClientPackage$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Ljava/lang/String;)V
    .locals 0

    .line 9
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->clientPackage:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setCoreReady$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Z)V
    .locals 0

    .line 9
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->coreReady:Z

    return-void
.end method

.method public static final synthetic access$setSession$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Ljava/lang/String;)V
    .locals 0

    .line 9
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->session:Ljava/lang/String;

    return-void
.end method

.method private final attach(Landroid/os/Messenger;)V
    .locals 8

    .line 34
    invoke-virtual {p1}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object v2

    .line 35
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->lease:Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;

    invoke-virtual {v0, v2}, Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;->replace(Ljava/lang/Object;)J

    move-result-wide v3

    .line 36
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->client:Landroid/os/IBinder;

    .line 37
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, v2, v3, v4}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$$ExternalSyntheticLambda0;-><init>(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Landroid/os/IBinder;J)V

    .line 40
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->death:Landroid/os/IBinder$DeathRecipient;

    const/4 v6, 0x0

    .line 41
    :try_start_0
    invoke-interface {v2, v0, v6}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 42
    new-instance v7, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;

    move-object v0, v7

    move-object v1, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Landroid/os/IBinder;JLandroid/os/Messenger;)V

    .line 55
    move-object p1, v7

    check-cast p1, Landroid/content/ServiceConnection;

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->core:Landroid/content/ServiceConnection;

    .line 56
    :try_start_1
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object p1, p0

    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    new-instance p1, Landroid/content/Intent;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const-class v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 57
    check-cast v7, Landroid/content/ServiceConnection;

    const/4 v0, 0x1

    .line 56
    invoke-virtual {p0, p1, v7, v0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p1

    .line 57
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 56
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 57
    :goto_0
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object p1, v0

    :cond_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 56
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->bound:Z

    if-nez p1, :cond_1

    .line 58
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->lostCore()V

    :cond_1
    return-void

    .line 41
    :catch_0
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->release()V

    return-void
.end method

.method private static final attach$lambda$3(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Landroid/os/IBinder;J)V
    .locals 2

    .line 38
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$$ExternalSyntheticLambda1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Landroid/os/IBinder;J)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final attach$lambda$3$lambda$2(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Landroid/os/IBinder;J)V
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->lease:Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;

    invoke-virtual {v0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;->matches(Ljava/lang/Object;J)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->release()V

    :cond_0
    return-void
.end method

.method private final lostCore()V
    .locals 3

    .line 21
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->client:Landroid/os/IBinder;

    if-eqz v0, :cond_0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    new-instance v1, Landroid/os/Messenger;

    invoke-direct {v1, v0}, Landroid/os/Messenger;-><init>(Landroid/os/IBinder;)V

    const/4 v0, 0x0

    const/4 v2, 0x3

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

    .line 22
    :cond_0
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->release()V

    return-void
.end method

.method private final release()V
    .locals 5

    .line 94
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/HostClients;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/HostClients;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->clientPackage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/HostClients;->release(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 95
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->clientPackage:Ljava/lang/String;

    .line 96
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->lease:Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;->clear()V

    .line 97
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->death:Landroid/os/IBinder$DeathRecipient;

    .line 98
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->client:Landroid/os/IBinder;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    if-eqz v1, :cond_0

    :try_start_0
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v4, p0

    check-cast v4, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-interface {v2, v1, v3}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    :cond_0
    :goto_0
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->death:Landroid/os/IBinder$DeathRecipient;

    .line 100
    iput-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->coreReady:Z

    .line 101
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->client:Landroid/os/IBinder;

    .line 102
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->session:Ljava/lang/String;

    .line 103
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->core:Landroid/content/ServiceConnection;

    .line 104
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->core:Landroid/content/ServiceConnection;

    .line 105
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->bound:Z

    if-eqz v0, :cond_1

    iput-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->bound:Z

    if-eqz v1, :cond_1

    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-virtual {p0, v1}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->unbindService(Landroid/content/ServiceConnection;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 107
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->messenger:Landroid/os/Messenger;

    invoke-virtual {p0}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object p0

    const-string p1, "getBinder(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public onCreate()V
    .locals 0

    .line 19
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    sput-object p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->instance:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 109
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->instance:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    const/4 v1, 0x0

    if-ne v0, p0, :cond_0

    sput-object v1, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->instance:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    :cond_0
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->release()V

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->main:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 0

    .line 108
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->release()V

    const/4 p0, 0x0

    return p0
.end method
