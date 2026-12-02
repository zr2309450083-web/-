.class public final Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;
.super Landroid/os/Handler;
.source "HostBindingService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHostBindingService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HostBindingService.kt\ncom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,111:1\n1#2:112\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "com/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1",
        "Landroid/os/Handler;",
        "handleMessage",
        "",
        "msg",
        "Landroid/os/Message;",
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
.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    .line 60
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 7

    const-string v0, "msg"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    iget v0, p1, Landroid/os/Message;->sendingUid:I

    .line 65
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    check-cast v1, Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/yefeng/majmax/hookprobe/GameClients;->packageForUid(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 66
    :cond_0
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-ne v1, v2, :cond_3

    .line 67
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$getClientPackage$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p1, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object v3

    :cond_1
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$getClient$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Landroid/os/IBinder;

    move-result-object p1

    invoke-static {v3, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$release(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)V

    :cond_2
    return-void

    .line 70
    :cond_3
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_4

    return-void

    .line 71
    :cond_4
    iget-object v1, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    if-nez v1, :cond_5

    return-void

    .line 72
    :cond_5
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v4, "session"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_6

    return-void

    .line 73
    :cond_6
    move-object v4, p1

    check-cast v4, Ljava/lang/CharSequence;

    new-instance v5, Lkotlin/text/Regex;

    const-string v6, "[a-f0-9-]{36}"

    invoke-direct {v5, v6}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    return-void

    .line 74
    :cond_7
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    const-string v5, "host_binding"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 75
    const-string v5, "stopped_session"

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 76
    :try_start_0
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;

    const/4 p0, 0x2

    invoke-static {v3, p0}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void

    .line 79
    :cond_8
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "active_session"

    invoke-interface {v4, v5, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 80
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-static {v4}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$getClient$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Landroid/os/IBinder;

    move-result-object v4

    invoke-virtual {v1}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-static {v4}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$getClientPackage$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    goto :goto_1

    .line 87
    :cond_9
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$getCoreReady$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 88
    :try_start_1
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;

    invoke-static {v3, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 81
    :cond_a
    :goto_1
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$release(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;)V

    .line 82
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-static {v2, p1}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$setSession$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Ljava/lang/String;)V

    .line 83
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-static {p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$setClientPackage$p(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Ljava/lang/String;)V

    .line 84
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/HostClients;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/HostClients;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    check-cast v2, Landroid/content/Context;

    invoke-virtual {p1, v2, v0}, Lcom/yefeng/majmax/hookprobe/manager/HostClients;->bind(Landroid/content/Context;Ljava/lang/String;)V

    .line 85
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsAccess;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsAccess;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    check-cast v2, Landroid/content/Context;

    invoke-virtual {p1, v2, v0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsAccess;->grantToGame(Landroid/content/Context;Ljava/lang/String;)V

    .line 86
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$messenger$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    invoke-static {p0, v1}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->access$attach(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Landroid/os/Messenger;)V

    :cond_b
    :goto_2
    return-void
.end method
