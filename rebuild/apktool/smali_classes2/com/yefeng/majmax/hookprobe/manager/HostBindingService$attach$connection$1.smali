.class public final Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;
.super Ljava/lang/Object;
.source "HostBindingService.kt"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->attach(Landroid/os/Messenger;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHostBindingService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HostBindingService.kt\ncom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,111:1\n1#2:112\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0008\u0010\u0008\u001a\u00020\u0003H\u0002J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\n\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "com/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1",
        "Landroid/content/ServiceConnection;",
        "onServiceConnected",
        "",
        "name",
        "Landroid/content/ComponentName;",
        "binder",
        "Landroid/os/IBinder;",
        "lost",
        "onServiceDisconnected",
        "onBindingDied",
        "onNullBinding",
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


# instance fields
.field final synthetic $generation:J

.field final synthetic $owner:Landroid/os/IBinder;

.field final synthetic $reply:Landroid/os/Messenger;

.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Landroid/os/IBinder;JLandroid/os/Messenger;)V
    .locals 0

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->$owner:Landroid/os/IBinder;

    iput-wide p3, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->$generation:J

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->$reply:Landroid/os/Messenger;

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final lost()V
    .locals 4

    .line 49
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$getLease$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;

    move-result-object v0

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->$owner:Landroid/os/IBinder;

    iget-wide v2, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->$generation:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;->matches(Ljava/lang/Object;J)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$getCore$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Landroid/content/ServiceConnection;

    move-result-object v0

    if-ne v0, p0, :cond_0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$lostCore(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onBindingDied(Landroid/content/ComponentName;)V
    .locals 1

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->lost()V

    return-void
.end method

.method public onNullBinding(Landroid/content/ComponentName;)V
    .locals 1

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->lost()V

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 2

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "binder"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$getLease$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;

    move-result-object p1

    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->$owner:Landroid/os/IBinder;

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->$generation:J

    invoke-virtual {p1, p2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;->matches(Ljava/lang/Object;J)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$getCore$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Landroid/content/ServiceConnection;

    move-result-object p1

    if-eq p1, p0, :cond_0

    goto :goto_1

    .line 45
    :cond_0
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$setCoreReady$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Z)V

    .line 46
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->$reply:Landroid/os/Messenger;

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;

    const/4 v0, 0x0

    invoke-static {v0, p2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_0
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$release(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)V

    :cond_1
    :goto_1
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$attach$connection$1;->lost()V

    return-void
.end method
