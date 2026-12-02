.class public final Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;
.super Ljava/lang/Object;
.source "AiOverlayService.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1",
        "Ljava/lang/Runnable;",
        "run",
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


# instance fields
.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V
    .locals 0

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    .line 312
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 314
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->access$getAlive$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 315
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->access$refreshNotificationLanguage(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V

    .line 316
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->access$applyOverlaySurface(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V

    .line 317
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->access$updateRecommendationPanel(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V

    .line 318
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->access$getOverlay$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->getMutable$MajsoulHookProbe_arm64Release()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;->updateAuto(Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;)V

    .line 321
    :cond_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->access$getOverlay$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    move-result-object v0

    if-eqz v0, :cond_2

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;->access$rematchState(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;)Lcom/yefeng/majmax/hookprobe/manager/RematchState;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;->updateRematch(Lcom/yefeng/majmax/hookprobe/manager/RematchState;)V

    .line 322
    :cond_2
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->snapshot(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object v0

    .line 323
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getPhase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "waiting"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AutoRematchSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoRematchSettings;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v1, v3}, Lcom/yefeng/majmax/hookprobe/manager/AutoRematchSettings;->read(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 324
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AutoRematchSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoRematchSettings;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v1, v3, v2}, Lcom/yefeng/majmax/hookprobe/manager/AutoRematchSettings;->save(Landroid/content/Context;Z)V

    .line 326
    :cond_3
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->access$getOverlay$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;->updateTimedLock(Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;)V

    .line 327
    :cond_4
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->access$getRecovery$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;

    move-result-object v0

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->access$getAuto(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->access$getDemoMode$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->access$getTimedShutdown$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_5

    const/4 v2, 0x1

    :cond_5
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->access$getConnected$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Z

    move-result v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {v0, v2, v1, v3, v4}, Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;->shouldLaunch(ZZJ)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 328
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;

    .line 329
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/HostClients;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/HostClients;

    move-object v2, v0

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/HostClients;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "Required value was null."

    if-eqz v1, :cond_7

    .line 330
    :try_start_1
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_6

    const/high16 v2, 0x10020000

    .line 331
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->startActivity(Landroid/content/Intent;)V

    .line 332
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v3, v0

    check-cast v3, Landroid/content/Context;

    const-string v4, "INFO"

    const-string v5, "assistant.autoplay"

    const-string v6, "GAME_RELAUNCHED"

    const/16 v8, 0x10

    const/4 v9, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V

    .line 333
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 328
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    .line 330
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 329
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 328
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 333
    :goto_0
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 334
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v3, v1

    check-cast v3, Landroid/content/Context;

    const/16 v8, 0x10

    const/4 v9, 0x0

    const-string v4, "WARN"

    const-string v5, "assistant.autoplay"

    const-string v6, "GAME_RELAUNCH_FAILED"

    const/4 v7, 0x0

    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V

    .line 337
    :cond_8
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->access$getMain$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Landroid/os/Handler;

    move-result-object v0

    check-cast p0, Ljava/lang/Runnable;

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
