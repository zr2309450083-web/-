.class public final Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;
.super Landroid/app/Service;
.source "AiOverlayService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;,
        Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAiOverlayService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AiOverlayService.kt\ncom/yefeng/majmax/hookprobe/manager/AiOverlayService\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1177:1\n1#2:1178\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00cb\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u0003\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0014\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u00018\u0008\u0007\u0018\u0000 m2\u00020\u0001:\u0002mnB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u00102\u001a\u000203H\u0002J\u0008\u00104\u001a\u000203H\u0002J\u0008\u00105\u001a\u000203H\u0002J\u0008\u0010:\u001a\u000203H\u0016J\u0010\u0010=\u001a\u00020>2\u0006\u0010?\u001a\u00020<H\u0002J\u0008\u0010@\u001a\u000203H\u0002J\u0008\u0010A\u001a\u00020%H\u0002J\u0008\u0010B\u001a\u000203H\u0002J\u0008\u0010C\u001a\u000203H\u0002J(\u0010D\u001a\u0002032\u0006\u0010E\u001a\u0002002\n\u0008\u0002\u0010F\u001a\u0004\u0018\u0001002\n\u0008\u0002\u0010G\u001a\u0004\u0018\u00010HH\u0002J\u0008\u0010I\u001a\u000203H\u0002J\u0010\u0010J\u001a\u0002032\u0006\u0010E\u001a\u000200H\u0002J\u0008\u0010K\u001a\u000203H\u0002J\"\u0010L\u001a\u00020M2\u0008\u0010N\u001a\u0004\u0018\u00010O2\u0006\u0010P\u001a\u00020M2\u0006\u0010Q\u001a\u00020MH\u0016J\u0012\u0010R\u001a\u0002002\u0008\u0010S\u001a\u0004\u0018\u000100H\u0002J\u0012\u0010T\u001a\u0002032\u0008\u0010S\u001a\u0004\u0018\u000100H\u0002J\u0010\u0010U\u001a\u0002032\u0006\u0010V\u001a\u000200H\u0002J\u0008\u0010W\u001a\u00020%H\u0002J\u0010\u0010X\u001a\u0002032\u0006\u0010S\u001a\u000200H\u0002J\u0010\u0010Y\u001a\u0002032\u0006\u0010S\u001a\u000200H\u0002J\u0010\u0010Z\u001a\u0002032\u0006\u0010S\u001a\u000200H\u0002J\u0010\u0010[\u001a\u0002032\u0006\u0010S\u001a\u000200H\u0002J\u0008\u0010\\\u001a\u000203H\u0002J\u0010\u0010]\u001a\u0002032\u0006\u0010^\u001a\u000200H\u0002J\u0010\u0010_\u001a\u0002032\u0006\u0010`\u001a\u00020\u0016H\u0002J\u0010\u0010a\u001a\u0002032\u0006\u0010`\u001a\u00020\u0016H\u0002J \u0010b\u001a\u0002032\u0006\u0010c\u001a\u00020d2\u0006\u0010`\u001a\u00020\u00162\u0006\u0010e\u001a\u00020\u0016H\u0002J\u0010\u0010f\u001a\u0002032\u0006\u0010g\u001a\u00020hH\u0016J\u0008\u0010i\u001a\u000203H\u0002J\u0008\u0010j\u001a\u000203H\u0016J\u0012\u0010k\u001a\u00020l2\u0008\u0010N\u001a\u0004\u0018\u00010OH\u0016R\u001b\u0010\u0004\u001a\u00020\u00058BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0008\u0010\t\u001a\u0004\u0008\u0006\u0010\u0007R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00190\u0018X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u001bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u001dX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010 \u001a\u0004\u0018\u00010!X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\"\u001a\u0004\u0018\u00010#X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020%X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010&\u001a\u0004\u0018\u00010\'X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010(\u001a\u0004\u0018\u00010\'X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u0004\u0018\u00010*X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010+\u001a\u0004\u0018\u00010,X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010-\u001a\u0004\u0018\u00010.X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010/\u001a\u0004\u0018\u000100X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020%X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00106\u001a\u00020%X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00107\u001a\u000208X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u00109R\u0010\u0010;\u001a\u0004\u0018\u00010<X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006o"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;",
        "Landroid/app/Service;",
        "<init>",
        "()V",
        "auto",
        "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;",
        "getAuto",
        "()Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;",
        "auto$delegate",
        "Lkotlin/Lazy;",
        "recovery",
        "Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;",
        "alive",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "foregroundReady",
        "demoMode",
        "timedShutdown",
        "epoch",
        "Ljava/util/concurrent/atomic/AtomicLong;",
        "revision",
        "runNonce",
        "runStartedAt",
        "",
        "queue",
        "Ljava/util/concurrent/ArrayBlockingQueue;",
        "Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;",
        "main",
        "Landroid/os/Handler;",
        "transportLock",
        "",
        "captureLease",
        "Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;",
        "server",
        "Ljava/net/ServerSocket;",
        "client",
        "Ljava/net/Socket;",
        "connected",
        "",
        "reader",
        "Ljava/lang/Thread;",
        "worker",
        "overlay",
        "Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;",
        "badges",
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;",
        "recommendationPanel",
        "Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;",
        "previousPanelResult",
        "",
        "previousPanelEnabled",
        "updateRecommendationPanel",
        "",
        "renderRecommendationPanel",
        "refreshLanguage",
        "fallbackLogged",
        "autoUiTick",
        "com/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1",
        "Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;",
        "onCreate",
        "notificationLanguage",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        "assistantNotification",
        "Landroid/app/Notification;",
        "language",
        "refreshNotificationLanguage",
        "promoteForeground",
        "startCore",
        "applyOverlaySurface",
        "failOverlayWindows",
        "reason",
        "diagnostic",
        "cause",
        "",
        "releaseOverlayWindows",
        "recordOverlayError",
        "replayHintSurface",
        "onStartCommand",
        "",
        "intent",
        "Landroid/content/Intent;",
        "flags",
        "startId",
        "pollAuto",
        "acks",
        "noteTimedLockSettlement",
        "performTimedShutdown",
        "id",
        "autoRematchWanted",
        "noteRematchAcks",
        "parseHandCoords",
        "parseHandGeometry",
        "parseButtonCoords",
        "switchHost",
        "reset",
        "message",
        "listen",
        "generation",
        "consume",
        "post",
        "result",
        "Lorg/json/JSONObject;",
        "ticket",
        "onConfigurationChanged",
        "newConfig",
        "Landroid/content/res/Configuration;",
        "shutdownCore",
        "onDestroy",
        "onBind",
        "Landroid/os/IBinder;",
        "Companion",
        "Packet",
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

.field public static final Companion:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

.field private static final DEMO:Ljava/lang/String; = "local-ai.DEMO"

.field private static final ENDPOINT_URI:Landroid/net/Uri;

.field private static final LIVE:Ljava/lang/String; = "local-ai.LIVE"

.field private static final MODE_ENABLED:Ljava/lang/String; = "enabled"

.field private static final MODE_PREFS:Ljava/lang/String; = "unattended"

.field private static final STOP:Ljava/lang/String; = "local-ai.STOP"

.field private static final TIMED_FINISH:Ljava/lang/String; = "local-ai.TIMED_FINISH"

.field private static volatile advertisedEndpoint:Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;

.field private static final engineLock:Ljava/lang/Object;

.field private static volatile fullResult:Ljava/lang/String;

.field private static volatile hintButtonSourceH:I

.field private static volatile hintButtonSourceW:I

.field private static volatile hintButtons:Ljava/lang/String;

.field private static volatile hintCoords:Ljava/lang/String;

.field private static volatile hintResult:Ljava/lang/String;

.field private static volatile hintSourceH:I

.field private static volatile hintSourceW:I

.field private static volatile instance:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;


# instance fields
.field private final alive:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final auto$delegate:Lkotlin/Lazy;

.field private final autoUiTick:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;

.field private badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

.field private final captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

.field private volatile client:Ljava/net/Socket;

.field private volatile connected:Z

.field private final demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final epoch:Ljava/util/concurrent/atomic/AtomicLong;

.field private volatile fallbackLogged:Z

.field private final foregroundReady:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final main:Landroid/os/Handler;

.field private notificationLanguage:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field private overlay:Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

.field private previousPanelEnabled:Z

.field private previousPanelResult:Ljava/lang/String;

.field private final queue:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;",
            ">;"
        }
    .end annotation
.end field

.field private reader:Ljava/lang/Thread;

.field private recommendationPanel:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

.field private final recovery:Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;

.field private final revision:Ljava/util/concurrent/atomic/AtomicLong;

.field private final runNonce:Ljava/util/concurrent/atomic/AtomicLong;

.field private volatile runStartedAt:J

.field private volatile server:Ljava/net/ServerSocket;

.field private final timedShutdown:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final transportLock:Ljava/lang/Object;

.field private worker:Ljava/lang/Thread;


# direct methods
.method public static synthetic $r8$lambda$-ynLiaOzAecEVSVJPWLIdbdPHjU(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->auto_delegate$lambda$5$lambda$2(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$0tkwsVWw1XxSyJe0lYqa5ZvnTvY(Landroid/content/Context;Lkotlin/jvm/functions/Function0;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->performTimedShutdown$lambda$50$lambda$49$lambda$48(Landroid/content/Context;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public static synthetic $r8$lambda$1H0icKkEYsi8jBkJHRgavh4T5hM(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroid/os/Handler;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->performTimedShutdown$lambda$50(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroid/os/Handler;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$1mAhis1eP3oDa2_kutN9y_WLZ_Y(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)I
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->auto_delegate$lambda$5$lambda$4(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$B_mCnjM32h5eCdZehyXx0uqsXM0(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)J
    .locals 2

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->auto_delegate$lambda$5$lambda$1(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static synthetic $r8$lambda$CL8rscct8kc1IC_J-BKduy2xTf4(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/os/Handler;Landroid/content/Context;Lkotlin/jvm/functions/Function0;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->performTimedShutdown$lambda$50$lambda$49(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/os/Handler;Landroid/content/Context;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Fz8XfUPEaE8EwSWKNNnSGNL4OYI(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;J)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->switchHost$lambda$66$lambda$65(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$GEvD9c9SfjOak8ltBl1Dwa8F7pw(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;JJLorg/json/JSONObject;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->post$lambda$82(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;JJLorg/json/JSONObject;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GUx5X0y7_m5fZyAyXTP4bd6op2c(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->auto_delegate$lambda$5$lambda$3(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$GjMFFueQN4dE8NdL4gzZBqyuiqE(Landroid/os/Handler;Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Landroid/content/Context;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->performTimedShutdown$lambda$46(Landroid/os/Handler;Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Landroid/content/Context;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$K1GdMPC7_CBQqW8O3WNS-SjIbe8(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->noteTimedLockSettlement$lambda$39$lambda$38(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PdZ36NYNPFYRb5GlmDCLUn3BbFc()Lcom/yefeng/majmax/hookprobe/manager/RematchState;
    .locals 1

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->applyOverlaySurface$lambda$24$lambda$23()Lcom/yefeng/majmax/hookprobe/manager/RematchState;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$SB2TVxezP2wAEDRQKcbSLe8trCo(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->auto_delegate$lambda$5$lambda$0(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ZPUiTATYho2SHBnSCyu0KTmYQKI(Z)Ljava/lang/Boolean;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->applyOverlaySurface$lambda$24$lambda$22(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_XrbWOT_DgB2hpS71KW8p1owG3U(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->applyOverlaySurface$lambda$24$lambda$20(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_ojPusZiZ-9Bs6tJLzYVBOrCVNM(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;J)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->startCore$lambda$15(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$e1L4dvreuanQX_kAZPmIn7cDr3U(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->auto_delegate$lambda$5(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kq7mRFhfWIoklrwKEQ0X5yEodQY(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/os/Handler;Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Landroid/content/Context;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->performTimedShutdown$lambda$46$lambda$45(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/os/Handler;Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ld4rzEWG1Kfsh-TOoiqjWTD0mWo(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->applyOverlaySurface$lambda$24$lambda$21(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rKlG7-WjzE7SnaZfu9czRzhVeMc(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;J)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->startCore$lambda$17(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$vzFekIOBnOhW_9YaEVSpWbl4Zz4(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;JLorg/json/JSONArray;II)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->parseHandCoords$lambda$56(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;JLorg/json/JSONArray;II)V

    return-void
.end method

.method public static synthetic $r8$lambda$y4iZHKHy-6Eab1_uUYbW71Qb7uc(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;JLorg/json/JSONArray;II)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->parseButtonCoords$lambda$63(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;JLorg/json/JSONArray;II)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->$stable:I

    .line 57
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->engineLock:Ljava/lang/Object;

    .line 60
    const-string v0, "content://com.yefeng.majmax.hookprobe.ai/capture"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->ENDPOINT_URI:Landroid/net/Uri;

    .line 70
    const-string v0, ""

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintResult:Ljava/lang/String;

    .line 71
    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->fullResult:Ljava/lang/String;

    .line 72
    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintCoords:Ljava/lang/String;

    .line 75
    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtons:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 51
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 224
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda6;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->auto$delegate:Lkotlin/Lazy;

    .line 241
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;-><init>()V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->recovery:Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;

    .line 242
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 243
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->foregroundReady:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 244
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 245
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->timedShutdown:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 246
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->epoch:Ljava/util/concurrent/atomic/AtomicLong;

    .line 247
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->revision:Ljava/util/concurrent/atomic/AtomicLong;

    .line 249
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    .line 252
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 253
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->main:Landroid/os/Handler;

    .line 254
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->transportLock:Ljava/lang/Object;

    .line 255
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;-><init>()V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    const/4 v0, 0x1

    .line 265
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->previousPanelEnabled:Z

    .line 312
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->autoUiTick:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;

    return-void
.end method

.method public static final synthetic access$applyOverlaySurface(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->applyOverlaySurface()V

    return-void
.end method

.method public static final synthetic access$getAdvertisedEndpoint$cp()Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;
    .locals 1

    .line 51
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->advertisedEndpoint:Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;

    return-object v0
.end method

.method public static final synthetic access$getAlive$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method public static final synthetic access$getAuto(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getAuto()Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getConnected$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Z
    .locals 0

    .line 51
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->connected:Z

    return p0
.end method

.method public static final synthetic access$getDemoMode$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method public static final synthetic access$getHintButtonSourceH$cp()I
    .locals 1

    .line 51
    sget v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtonSourceH:I

    return v0
.end method

.method public static final synthetic access$getHintButtonSourceW$cp()I
    .locals 1

    .line 51
    sget v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtonSourceW:I

    return v0
.end method

.method public static final synthetic access$getHintButtons$cp()Ljava/lang/String;
    .locals 1

    .line 51
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtons:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getHintCoords$cp()Ljava/lang/String;
    .locals 1

    .line 51
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintCoords:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getHintResult$cp()Ljava/lang/String;
    .locals 1

    .line 51
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintResult:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getHintSourceH$cp()I
    .locals 1

    .line 51
    sget v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintSourceH:I

    return v0
.end method

.method public static final synthetic access$getHintSourceW$cp()I
    .locals 1

    .line 51
    sget v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintSourceW:I

    return v0
.end method

.method public static final synthetic access$getInstance$cp()Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;
    .locals 1

    .line 51
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->instance:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    return-object v0
.end method

.method public static final synthetic access$getMain$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Landroid/os/Handler;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->main:Landroid/os/Handler;

    return-object p0
.end method

.method public static final synthetic access$getOverlay$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->overlay:Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    return-object p0
.end method

.method public static final synthetic access$getRecovery$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->recovery:Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;

    return-object p0
.end method

.method public static final synthetic access$getTimedShutdown$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->timedShutdown:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method public static final synthetic access$getTransportLock$p(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Ljava/lang/Object;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->transportLock:Ljava/lang/Object;

    return-object p0
.end method

.method public static final synthetic access$pollAuto(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->pollAuto(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$refreshNotificationLanguage(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->refreshNotificationLanguage()V

    return-void
.end method

.method public static final synthetic access$shutdownCore(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->shutdownCore()V

    return-void
.end method

.method public static final synthetic access$switchHost(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->switchHost()V

    return-void
.end method

.method public static final synthetic access$updateRecommendationPanel(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->updateRecommendationPanel()V

    return-void
.end method

.method private final applyOverlaySurface()V
    .locals 21

    move-object/from16 v1, p0

    .line 460
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->getCurrent()Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    .line 461
    :cond_0
    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getMode()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    move-result-object v0

    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->OVERLAY:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    if-eq v0, v3, :cond_1

    return-void

    .line 462
    :cond_1
    move-object v3, v1

    check-cast v3, Landroid/content/Context;

    invoke-static {v3}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    const-string v4, "overlay_permission_missing"

    if-nez v0, :cond_2

    .line 465
    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->releaseOverlayWindows()V

    .line 466
    invoke-direct {v1, v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->recordOverlayError(Ljava/lang/String;)V

    return-void

    .line 469
    :cond_2
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->overlay:Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz v0, :cond_3

    move v12, v11

    goto :goto_0

    :cond_3
    move v12, v10

    .line 470
    :goto_0
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    if-eqz v0, :cond_4

    move v13, v11

    goto :goto_1

    :cond_4
    move v13, v10

    .line 471
    :goto_1
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->recommendationPanel:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    if-eqz v0, :cond_5

    move v14, v11

    goto :goto_2

    :cond_5
    move v14, v10

    :goto_2
    const/4 v5, 0x2

    const/4 v6, 0x0

    if-nez v0, :cond_8

    .line 476
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    move-object v7, v1

    check-cast v7, Landroid/content/Context;

    invoke-direct {v0, v7, v6, v5, v6}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_3
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    move-object v0, v6

    :cond_6
    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    if-nez v0, :cond_7

    const/4 v5, 0x6

    const/4 v6, 0x0

    .line 478
    const-string v2, "recommendation_panel_failed"

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->failOverlayWindows$default(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ILjava/lang/Object;)V

    return-void

    .line 481
    :cond_7
    iput-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->recommendationPanel:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    .line 482
    iput-object v6, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->previousPanelResult:Ljava/lang/String;

    .line 483
    iput-boolean v11, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->previousPanelEnabled:Z

    .line 485
    :cond_8
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->overlay:Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    if-nez v0, :cond_b

    .line 486
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    .line 487
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    move-object/from16 v16, v1

    check-cast v16, Landroid/content/Context;

    new-instance v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda20;

    invoke-direct {v7, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda20;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V

    new-instance v8, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda21;

    invoke-direct {v8, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda21;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V

    new-instance v19, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda1;

    invoke-direct/range {v19 .. v19}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda1;-><init>()V

    new-instance v20, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda2;

    invoke-direct/range {v20 .. v20}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda2;-><init>()V

    move-object v15, v0

    move-object/from16 v17, v7

    move-object/from16 v18, v8

    invoke-direct/range {v15 .. v20}, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;-><init>(Landroid/content/Context;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)V

    .line 486
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 489
    :goto_4
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    move-object v0, v6

    :cond_9
    move-object v7, v0

    check-cast v7, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    if-nez v7, :cond_a

    const/4 v5, 0x4

    const/4 v6, 0x0

    .line 491
    const-string v2, "floating_window_failed"

    const-string v3, "LEGACY_OVERLAY_UNAVAILABLE"

    const/4 v4, 0x0

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->failOverlayWindows$default(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ILjava/lang/Object;)V

    return-void

    .line 495
    :cond_a
    :try_start_2
    invoke-virtual {v7}, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;->show()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 501
    iput-object v7, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->overlay:Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    goto :goto_6

    :catchall_2
    move-exception v0

    move-object v2, v0

    .line 497
    :try_start_3
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v7}, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 498
    :goto_5
    const-string v0, "floating_window_failed"

    const-string v3, "LEGACY_OVERLAY_UNAVAILABLE"

    invoke-direct {v1, v0, v3, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->failOverlayWindows(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 503
    :cond_b
    :goto_6
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    const-string v7, "badge_overlay_failed"

    if-nez v0, :cond_e

    .line 504
    :try_start_4
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    move-object v8, v1

    check-cast v8, Landroid/content/Context;

    invoke-direct {v0, v8, v6, v5, v6}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_7

    :catchall_4
    move-exception v0

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_7
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    move-object v0, v6

    :cond_c
    move-object v5, v0

    check-cast v5, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    if-nez v5, :cond_d

    const/4 v5, 0x4

    const/4 v6, 0x0

    .line 506
    const-string v2, "badge_overlay_failed"

    const-string v3, "BADGE_OVERLAY_UNAVAILABLE"

    const/4 v4, 0x0

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->failOverlayWindows$default(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ILjava/lang/Object;)V

    return-void

    .line 510
    :cond_d
    :try_start_5
    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->show()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 516
    iput-object v5, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    goto :goto_9

    :catchall_5
    move-exception v0

    move-object v2, v0

    .line 512
    :try_start_6
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_8

    :catchall_6
    move-exception v0

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 513
    :goto_8
    const-string v0, "BADGE_OVERLAY_UNAVAILABLE"

    invoke-direct {v1, v7, v0, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->failOverlayWindows(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 521
    :cond_e
    :goto_9
    invoke-static {v3}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 522
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->overlay:Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    if-eqz v0, :cond_1a

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    if-eqz v0, :cond_1a

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->recommendationPanel:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    if-nez v0, :cond_f

    goto/16 :goto_d

    .line 530
    :cond_f
    :try_start_7
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->renderRecommendationPanel()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    goto :goto_a

    :catchall_7
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_a
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 532
    const-string v2, "recommendation_panel_failed"

    .line 533
    const-string v3, "RECOMMENDATION_PANEL_UNAVAILABLE"

    .line 532
    invoke-direct {v1, v2, v3, v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->failOverlayWindows(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 537
    :cond_10
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->getCurrent()Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getOverlayError()Ljava/lang/String;

    move-result-object v6

    :cond_11
    const-string v0, "put(...)"

    const-string v15, "mode"

    if-eqz v6, :cond_12

    .line 538
    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->clearOverlayError()Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    .line 539
    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    .line 540
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getMode()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    move-result-object v6

    invoke-virtual {v6}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->getWire()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v15, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 539
    const-string v6, "INFO"

    const-string v7, "assistant.display"

    const-string v8, "OVERLAY_RECOVERED"

    move-object v5, v3

    invoke-virtual/range {v4 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_12
    if-eqz v12, :cond_13

    if-eqz v13, :cond_13

    if-nez v14, :cond_17

    .line 543
    :cond_13
    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    .line 544
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getMode()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    move-result-object v6

    invoke-virtual {v6}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->getWire()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v15, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    iget-object v6, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->overlay:Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    if-eqz v6, :cond_14

    move v6, v11

    goto :goto_b

    :cond_14
    move v6, v10

    :goto_b
    const-string v7, "floating"

    invoke-virtual {v5, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v5

    .line 545
    iget-object v6, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    if-eqz v6, :cond_15

    move v6, v11

    goto :goto_c

    :cond_15
    move v6, v10

    :goto_c
    const-string v7, "badge"

    invoke-virtual {v5, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v5

    iget-object v6, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->recommendationPanel:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    if-eqz v6, :cond_16

    move v10, v11

    :cond_16
    const-string v6, "panel"

    invoke-virtual {v5, v6, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v5

    .line 546
    const-string v6, "nonce"

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getNonce()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 543
    const-string v6, "INFO"

    const-string v7, "assistant.display"

    const-string v8, "OVERLAY_SHOWN"

    move-object v5, v3

    invoke-virtual/range {v4 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_17
    if-eqz v12, :cond_18

    if-nez v13, :cond_19

    .line 550
    :cond_18
    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->replayHintSurface()V

    :cond_19
    return-void

    .line 523
    :cond_1a
    :goto_d
    invoke-static {v3}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1b

    move-object v2, v4

    goto :goto_e

    :cond_1b
    move-object v2, v7

    :goto_e
    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->failOverlayWindows$default(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ILjava/lang/Object;)V

    return-void
.end method

.method private static final applyOverlaySurface$lambda$24$lambda$20(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lkotlin/Unit;
    .locals 1

    .line 487
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

    check-cast p0, Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;->stop(Landroid/content/Context;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final applyOverlaySurface$lambda$24$lambda$21(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lkotlin/Unit;
    .locals 0

    .line 487
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getAuto()Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->toggle()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final applyOverlaySurface$lambda$24$lambda$22(Z)Ljava/lang/Boolean;
    .locals 1

    .line 488
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

    invoke-virtual {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;->setRematchEnabled$MajsoulHookProbe_arm64Release(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static final applyOverlaySurface$lambda$24$lambda$23()Lcom/yefeng/majmax/hookprobe/manager/RematchState;
    .locals 1

    .line 488
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;->access$rematchState(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;)Lcom/yefeng/majmax/hookprobe/manager/RematchState;

    move-result-object v0

    return-object v0
.end method

.method private final assistantNotification(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Landroid/app/Notification;
    .locals 7

    .line 350
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 351
    new-instance v1, Landroid/app/NotificationChannel;

    .line 352
    const-string v2, "Local game assistant"

    const-string v3, "\u30ed\u30fc\u30ab\u30eb\u5bfe\u5c40\u30a2\u30b7\u30b9\u30c8"

    const-string v4, "\u672c\u5730\u724c\u5c40\u52a9\u624b"

    invoke-static {p1, v4, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x2

    .line 351
    const-string v4, "local-ai"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 354
    check-cast p0, Landroid/content/Context;

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yefeng/majmax/hookprobe/manager/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 356
    new-instance v3, Landroid/content/Intent;

    const-class v5, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-direct {v3, p0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v5, "local-ai.STOP"

    invoke-virtual {v3, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    const/4 v5, 0x1

    invoke-static {p0, v5, v3, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 358
    new-instance v3, Landroidx/core/app/NotificationCompat$Builder;

    invoke-direct {v3, p0, v4}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const p0, 0x108009b

    .line 359
    invoke-virtual {v3, p0}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 360
    const-string v3, "Majsoul local assistant is running"

    const-string v4, "\u96c0\u9b42\u30ed\u30fc\u30ab\u30eb\u30a2\u30b7\u30b9\u30c8\u5b9f\u884c\u4e2d"

    const-string v6, "\u96c0\u9b42\u672c\u5730\u52a9\u624b\u5df2\u5f00\u542f"

    invoke-static {p1, v6, v3, v4}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {p0, v3}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 362
    const-string v3, "On-device analysis \u00b7 Tap to manage \u00b7 Stop anytime"

    const-string v4, "\u7aef\u672b\u5185\u3067\u5206\u6790 \u00b7 \u30bf\u30c3\u30d7\u3057\u3066\u7ba1\u7406 \u00b7 \u3044\u3064\u3067\u3082\u505c\u6b62\u53ef\u80fd"

    .line 361
    const-string v6, "\u624b\u673a\u672c\u5730\u5206\u6790 \u00b7 \u70b9\u51fb\u8fd4\u56de\u7ba1\u7406 \u00b7 \u53ef\u968f\u65f6\u505c\u6b62"

    invoke-static {p1, v6, v3, v4}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {p0, v3}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 363
    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    invoke-virtual {p0, v5}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 364
    const-string v0, "Stop assistant"

    const-string v3, "\u30a2\u30b7\u30b9\u30c8\u3092\u505c\u6b62"

    const-string v4, "\u505c\u6b62\u52a9\u624b"

    invoke-static {p1, v4, v0, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, v1, p1, v2}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    const-string p1, "build(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final autoRematchWanted()Z
    .locals 2

    .line 749
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->timedShutdown:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 750
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->blocksRematch(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AutoRematchSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoRematchSettings;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    invoke-virtual {v0, v1, p0}, Lcom/yefeng/majmax/hookprobe/manager/AutoRematchSettings;->active(Landroid/content/Context;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static final auto_delegate$lambda$5(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;
    .locals 14

    .line 230
    const-string v0, "unattended"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "enabled"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 224
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda14;

    invoke-direct {v4, p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda14;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V

    .line 228
    new-instance v6, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda15;

    invoke-direct {v6, p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda15;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V

    .line 231
    new-instance v8, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda16;

    invoke-direct {v8, p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda16;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V

    .line 238
    new-instance v9, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda17;

    invoke-direct {v9, p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda17;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V

    .line 229
    new-instance v10, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda18;

    invoke-direct {v10, p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda18;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)V

    const/16 v12, 0x82

    const/4 v13, 0x0

    const/4 v5, 0x0

    const/4 v11, 0x0

    move-object v3, v0

    .line 224
    invoke-direct/range {v3 .. v13}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method private static final auto_delegate$lambda$5$lambda$0(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Ljava/lang/String;)Lkotlin/Unit;
    .locals 8

    const-string v0, "message"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 225
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 p1, 0x1

    new-array v2, p1, [C

    const/4 v0, 0x0

    const/16 v3, 0x20

    aput-char v3, v2, v0

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 226
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v3, p0

    check-cast v3, Landroid/content/Context;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    const-string v0, ":"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0}, Lkotlin/text/StringsKt;->removeSuffix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    .line 227
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v1, p1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const-string v0, "reason"

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string p0, "put(...)"

    invoke-static {v7, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 226
    const-string v4, "INFO"

    const-string v5, "assistant.autoplay"

    invoke-virtual/range {v2 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 228
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final auto_delegate$lambda$5$lambda$1(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)J
    .locals 2

    .line 228
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelaySettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoDelaySettings;

    check-cast p0, Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelaySettings;->read(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;

    move-result-object p0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->randomDelayMs()J

    move-result-wide v0

    return-wide v0
.end method

.method private static final auto_delegate$lambda$5$lambda$2(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Z)Lkotlin/Unit;
    .locals 2

    .line 232
    const-string v0, "unattended"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "enabled"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 233
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final auto_delegate$lambda$5$lambda$3(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;)Lkotlin/Unit;
    .locals 13

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 239
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;->getCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;->getStage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;->getDetail()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;->getAckId()Ljava/lang/String;

    move-result-object v6

    const/16 v11, 0x1e0

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v1 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAutoplay$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;IILjava/lang/Object;)V

    .line 240
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final auto_delegate$lambda$5$lambda$4(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;)I
    .locals 1

    .line 229
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/RandomnessSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/RandomnessSettings;

    check-cast p0, Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/RandomnessSettings;->read(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method private final consume(J)V
    .locals 17

    move-object/from16 v7, p0

    .line 1030
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "status"

    const-string v2, "waiting"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "message"

    const-string v2, "\u7b49\u5f85\u724c\u5c40"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1031
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 1032
    const-string v1, ""

    const/16 v2, 0xa

    const/4 v10, 0x3

    .line 1035
    :try_start_0
    invoke-static {v2}, Landroid/os/Process;->setThreadPriority(I)V

    .line 1036
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->reset()V

    .line 1037
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    move-object v3, v7

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->prepareSelected(Landroid/content/Context;)V

    .line 1038
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    move-object v3, v7

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->enabledMask(Landroid/content/Context;)I

    move-result v2

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->configurePolicy(I)V

    const-wide/16 v2, 0x0

    .line 1039
    :goto_0
    iget-object v4, v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-eqz v4, :cond_16

    iget-object v4, v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v4, v4, p1

    if-nez v4, :cond_16

    .line 1040
    iget-object v4, v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v4}, Ljava/util/concurrent/ArrayBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;

    .line 1041
    iget-object v5, v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v5

    if-eqz v5, :cond_15

    iget-object v5, v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v5, v5, p1

    if-nez v5, :cond_15

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->getEpoch()J

    move-result-wide v5

    iget-object v12, v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->epoch:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v12}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v12

    cmp-long v5, v5, v12

    if-eqz v5, :cond_0

    goto/16 :goto_a

    .line 1042
    :cond_0
    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->getKind()I

    move-result v5

    if-ne v5, v10, :cond_1

    invoke-virtual {v8}, Ljava/util/HashMap;->clear()V

    goto :goto_1

    .line 1043
    :cond_1
    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->getKind()I

    move-result v5

    if-ltz v5, :cond_2

    if-ge v5, v10, :cond_2

    move-object v5, v8

    check-cast v5, Ljava/util/Map;

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->getConnection()J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->getSource()J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->getSequence()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-static {v12, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    invoke-interface {v5, v6, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1044
    :cond_2
    :goto_1
    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->getKind()I

    move-result v5

    if-eq v5, v10, :cond_4

    const/4 v6, 0x5

    if-eq v5, v6, :cond_3

    .line 1047
    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->getConnection()J

    move-result-wide v5

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->getKind()I

    move-result v12

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->getBytes()[B

    move-result-object v13

    invoke-static {v5, v6, v12, v13}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->frame(JI[B)Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    .line 1046
    :cond_3
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->selfTest()Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    .line 1045
    :cond_4
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->reset()V

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "status"

    const-string v12, "waiting"

    invoke-virtual {v5, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "message"

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->getMessage()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1049
    :goto_2
    iget-object v6, v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v6

    if-eqz v6, :cond_15

    iget-object v6, v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v12

    cmp-long v6, v12, p1

    if-nez v6, :cond_15

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->getEpoch()J

    move-result-wide v12

    iget-object v6, v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->epoch:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v14

    cmp-long v6, v12, v14

    if-eqz v6, :cond_5

    goto/16 :goto_a

    :cond_5
    if-eqz v5, :cond_12

    .line 1051
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1052
    const-string v5, "connection"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "optString(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v5

    .line 1053
    move-object v6, v8

    check-cast v6, Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlin/Pair;

    if-eqz v5, :cond_6

    invoke-virtual {v5}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    invoke-virtual {v5}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    .line 1054
    const-string v14, "sourceGeneration"

    invoke-virtual {v0, v14, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v12

    const-string v13, "sourceSequence"

    invoke-virtual {v12, v13, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1057
    :cond_6
    const-string v5, "syncDiagnostic"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 1058
    const-string v6, "status"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v12, "modelFallback"

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v12

    .line 1059
    const-string v13, "message"

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "optString(...)"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v14, 0x60

    invoke-static {v13, v14}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v13

    if-eqz v5, :cond_7

    const-string v14, "stage"

    invoke-virtual {v5, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_8

    :cond_7
    const-string v14, "none"

    :cond_8
    if-eqz v5, :cond_9

    .line 1060
    const-string v15, "category"

    invoke-virtual {v5, v15}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    goto :goto_3

    :cond_9
    const/4 v15, 0x0

    :goto_3
    if-eqz v5, :cond_a

    const-string v9, "mode"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    goto :goto_4

    :cond_a
    const/4 v9, 0x0

    :goto_4
    if-eqz v5, :cond_b

    const-string v10, "seats"

    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    goto :goto_5

    :cond_b
    const/4 v10, 0x0

    :goto_5
    if-eqz v5, :cond_c

    const-string v11, "error"

    invoke-virtual {v5, v11}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    goto :goto_6

    :cond_c
    const/4 v5, 0x0

    :goto_6
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v8

    const-string v8, "status="

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " fallback="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " message="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " stage="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " category="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " mode="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " seats="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " error="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1061
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 1062
    const-string v6, "status"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v10, "live"

    invoke-static {v6, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    const-string v6, "modelFallback"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_d

    goto :goto_7

    .line 1068
    :cond_d
    move-object v5, v1

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-lez v5, :cond_10

    .line 1069
    sget-object v8, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v9, v7

    check-cast v9, Landroid/content/Context;

    const-string v10, "INFO"

    const-string v11, "assistant.engine"

    const-string v12, "SYNC_READY"

    const/16 v14, 0x10

    const/4 v15, 0x0

    const/4 v13, 0x0

    invoke-static/range {v8 .. v15}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V

    .line 1070
    const-string v1, ""

    goto :goto_8

    .line 1063
    :cond_e
    :goto_7
    invoke-static {v5, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_f

    sub-long v10, v8, v2

    const-wide/16 v12, 0x2710

    cmp-long v6, v10, v12

    if-ltz v6, :cond_10

    .line 1064
    :cond_f
    sget-object v10, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v11, v7

    check-cast v11, Landroid/content/Context;

    const-string v12, "INFO"

    const-string v13, "assistant.engine"

    const-string v14, "SYNC_STATE"

    .line 1065
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "reason"

    invoke-virtual {v1, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v15

    const-string v1, "put(...)"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1064
    invoke-virtual/range {v10 .. v15}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    move-object v1, v5

    move-wide v2, v8

    .line 1072
    :cond_10
    :goto_8
    iget-object v5, v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->transportLock:Ljava/lang/Object;

    monitor-enter v5
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 1073
    :try_start_1
    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->getEpoch()J

    move-result-wide v8

    iget-object v6, v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->epoch:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v10

    cmp-long v6, v8, v10

    if-nez v6, :cond_11

    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getAuto()Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    move-result-object v6

    invoke-virtual {v6, v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->observe(Lorg/json/JSONObject;)V

    .line 1074
    :cond_11
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1072
    :try_start_2
    monitor-exit v5

    .line 1075
    const-string v5, "modelFallback"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_13

    iget-boolean v5, v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->fallbackLogged:Z

    if-nez v5, :cond_13

    const/4 v5, 0x1

    .line 1076
    iput-boolean v5, v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->fallbackLogged:Z

    .line 1077
    sget-object v8, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v9, v7

    check-cast v9, Landroid/content/Context;

    const-string v10, "ERROR"

    const-string v11, "assistant.model"

    const-string v12, "MODEL_RUNTIME_FALLBACK"

    const/16 v14, 0x10

    const/4 v15, 0x0

    const/4 v13, 0x0

    invoke-static/range {v8 .. v15}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V

    goto :goto_9

    :catchall_0
    move-exception v0

    .line 1072
    monitor-exit v5

    throw v0

    :cond_12
    move-object/from16 v16, v8

    :cond_13
    :goto_9
    move-object v8, v1

    move-wide v9, v2

    .line 1082
    iget-object v1, v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/ArrayBlockingQueue;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_14

    const-string v1, "element"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->getEpoch()J

    move-result-wide v5

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;->getRevision()J

    move-result-wide v11

    move-object/from16 v1, p0

    move-object v2, v0

    move-wide v3, v5

    move-wide v5, v11

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->post(Lorg/json/JSONObject;JJ)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    :cond_14
    move-object v1, v8

    move-wide v2, v9

    goto :goto_b

    :cond_15
    :goto_a
    move-object/from16 v16, v8

    :goto_b
    move-object/from16 v8, v16

    const/4 v10, 0x3

    goto/16 :goto_0

    .line 1093
    :cond_16
    :try_start_3
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v7

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->reset()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_c

    :catchall_1
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1094
    :goto_c
    :try_start_4
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v7

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->configurePolicy(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_d

    :catchall_2
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1095
    :goto_d
    :try_start_5
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v7

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-static {v1, v2, v2, v2, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->configureCustomContract(IIIII)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_e

    :catchall_3
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1096
    :goto_e
    :try_start_6
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v7

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-static {v1, v2, v2, v2, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->configureCustomContract(IIIII)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_f

    :catchall_4
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1097
    :goto_f
    :try_start_7
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v7

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->closeAll()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto/16 :goto_1d

    :catchall_5
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1d

    .line 1087
    :catchall_6
    :try_start_8
    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getAuto()Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    move-result-object v0

    const-string v1, "\u672c\u5730\u5f15\u64ce\u5f02\u5e38\uff0c\u7b49\u5f85\u6062\u590d"

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->invalidate(Ljava/lang/String;)V

    .line 1088
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "status"

    const-string v2, "error"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "message"

    const-string v2, "\u672c\u5730\u5f15\u64ce\u52a0\u8f7d\u5931\u8d25\uff0c\u8bf7\u505c\u6b62\u52a9\u624b\u5e76\u91cd\u542f\u7ba1\u7406\u5e94\u7528"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    .line 1089
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->epoch:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    iget-object v0, v7, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->revision:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->post(Lorg/json/JSONObject;JJ)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_b

    .line 1093
    :try_start_9
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->reset()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    goto :goto_10

    :catchall_7
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1094
    :goto_10
    :try_start_a
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->configurePolicy(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    goto :goto_11

    :catchall_8
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1095
    :goto_11
    :try_start_b
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-static {v1, v2, v2, v2, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->configureCustomContract(IIIII)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    goto :goto_12

    :catchall_9
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1096
    :goto_12
    :try_start_c
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-static {v1, v2, v2, v2, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->configureCustomContract(IIIII)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_a

    goto :goto_13

    :catchall_a
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1097
    :goto_13
    :try_start_d
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->closeAll()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto/16 :goto_1d

    :catchall_b
    move-exception v0

    move-object v1, v0

    .line 1093
    :try_start_e
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->reset()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_c

    goto :goto_14

    :catchall_c
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1094
    :goto_14
    :try_start_f
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->configurePolicy(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_d

    goto :goto_15

    :catchall_d
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1095
    :goto_15
    :try_start_10
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v3, v3}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->configureCustomContract(IIIII)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_e

    goto :goto_16

    :catchall_e
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1096
    :goto_16
    :try_start_11
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v3, v3}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->configureCustomContract(IIIII)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_f

    goto :goto_17

    :catchall_f
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1097
    :goto_17
    :try_start_12
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->closeAll()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_10

    goto :goto_18

    :catchall_10
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_18
    throw v1

    .line 1093
    :catch_0
    :try_start_13
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->reset()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_11

    goto :goto_19

    :catchall_11
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1094
    :goto_19
    :try_start_14
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->configurePolicy(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_12

    goto :goto_1a

    :catchall_12
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1095
    :goto_1a
    :try_start_15
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-static {v1, v2, v2, v2, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->configureCustomContract(IIIII)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_13

    goto :goto_1b

    :catchall_13
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1096
    :goto_1b
    :try_start_16
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-static {v1, v2, v2, v2, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiNative;->configureCustomContract(IIIII)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_14

    goto :goto_1c

    :catchall_14
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1097
    :goto_1c
    :try_start_17
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->closeAll()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_5

    :goto_1d
    return-void
.end method

.method private final failOverlayWindows(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 6

    .line 559
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->releaseOverlayWindows()V

    .line 560
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->recordOverlayError(Ljava/lang/String;)V

    if-eqz p2, :cond_2

    .line 562
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    .line 563
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "reason"

    invoke-virtual {p0, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p3, :cond_0

    .line 564
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    :cond_0
    const-string p1, ""

    :cond_1
    const-string p3, "error"

    invoke-virtual {p0, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    const-string p0, "put(...)"

    invoke-static {v5, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 562
    const-string v2, "WARN"

    const-string v3, "assistant.service"

    move-object v4, p2

    invoke-virtual/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_2
    return-void
.end method

.method static synthetic failOverlayWindows$default(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p5, p4, 0x2

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    move-object p2, v0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    move-object p3, v0

    .line 558
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->failOverlayWindows(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private final getAuto()Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;
    .locals 0

    .line 224
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->auto$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    return-object p0
.end method

.method public static final hostChanged()V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;->hostChanged()V

    return-void
.end method

.method private final listen(J)V
    .locals 46

    move-object/from16 v1, p0

    .line 937
    new-instance v2, Ljava/net/ServerSocket;

    invoke-direct {v2}, Ljava/net/ServerSocket;-><init>()V

    .line 939
    :try_start_0
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v0, v4, p1

    if-eqz v0, :cond_0

    goto/16 :goto_17

    :cond_0
    const/4 v4, 0x0

    .line 940
    invoke-virtual {v2, v4}, Ljava/net/ServerSocket;->setReuseAddress(Z)V

    .line 941
    new-instance v0, Ljava/net/InetSocketAddress;

    const-string v5, "127.0.0.1"

    invoke-static {v5}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v5

    invoke-direct {v0, v5, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    check-cast v0, Ljava/net/SocketAddress;

    const/16 v5, 0x8

    invoke-virtual {v2, v0, v5}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;I)V

    .line 942
    iput-object v2, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->server:Ljava/net/ServerSocket;

    .line 943
    iget-object v5, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->transportLock:Ljava/lang/Object;

    monitor-enter v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_13

    .line 944
    :try_start_1
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    cmp-long v0, v6, p1

    if-eqz v0, :cond_1

    goto/16 :goto_16

    .line 945
    :cond_1
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;

    invoke-virtual {v2}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v6

    iget-object v7, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {v7}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->snapshot()Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;

    move-result-object v7

    invoke-virtual {v7}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->getToken()[B

    move-result-object v7

    invoke-direct {v0, v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;-><init>(I[B)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->advertisedEndpoint:Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;

    .line 946
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_11

    .line 943
    :try_start_2
    monitor-exit v5

    .line 947
    :goto_0
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v5, p1

    if-nez v0, :cond_19

    .line 948
    invoke-virtual {v2}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v5
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_13

    const/16 v0, 0x7d0

    .line 951
    :try_start_3
    invoke-virtual {v5, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 952
    new-instance v0, Ljava/io/DataInputStream;

    invoke-virtual {v5}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    const/16 v6, 0x20

    .line 953
    new-array v6, v6, [B

    .line 954
    invoke-virtual {v0, v6}, Ljava/io/DataInputStream;->readFully([B)V

    .line 955
    invoke-virtual {v5}, Ljava/net/Socket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v7

    invoke-virtual {v7}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v7
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_b

    if-nez v7, :cond_2

    .line 1009
    :try_start_4
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-virtual {v5}, Ljava/net/Socket;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_5
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1010
    :goto_1
    iget-object v5, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->transportLock:Ljava/lang/Object;

    monitor-enter v5
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_13

    .line 1018
    :try_start_6
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 1010
    :try_start_7
    monitor-exit v5

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v4, v0

    monitor-exit v5

    throw v4
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_13

    .line 956
    :cond_2
    :try_start_8
    iget-object v7, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->transportLock:Ljava/lang/Object;

    monitor-enter v7
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_b

    .line 957
    :try_start_9
    iget-object v8, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_4

    iget-object v8, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v10

    cmp-long v8, v10, p1

    if-eqz v8, :cond_3

    goto :goto_2

    .line 958
    :cond_3
    iget-object v8, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v10, v5

    check-cast v10, Ljava/io/Closeable;

    invoke-virtual {v8, v6, v10}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->attach([BLjava/io/Closeable;)Ljava/lang/Long;

    move-result-object v6

    if-eqz v6, :cond_4

    move-object v8, v6

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->longValue()J

    move-result-wide v10

    .line 959
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    .line 960
    :try_start_a
    iput-object v5, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->client:Ljava/net/Socket;

    .line 961
    iput-boolean v9, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->connected:Z

    .line 962
    sget-object v10, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v11, v1

    check-cast v11, Landroid/content/Context;

    const-string v12, "INFO"

    const-string v13, "assistant.service"

    const-string v14, "GAME_HOOK_CONNECTED"

    const/16 v16, 0x10

    const/16 v17, 0x0

    const/4 v15, 0x0

    invoke-static/range {v10 .. v17}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V

    .line 963
    iget-object v10, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v10}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v10

    if-nez v10, :cond_5

    const-string v10, "Hook \u5df2\u8fde\u63a5\uff0c\u7b49\u5f85\u8fdb\u5165\u724c\u5c40\u6216\u6062\u590d\u5b8c\u6574\u724c\u5c40\u540c\u6b65"

    invoke-direct {v1, v10}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->reset(Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object/from16 v36, v2

    goto/16 :goto_d

    :cond_4
    :goto_2
    const/4 v6, 0x0

    const/4 v8, 0x0

    .line 956
    :cond_5
    :goto_3
    :try_start_b
    monitor-exit v7

    if-eqz v6, :cond_14

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    const/16 v10, 0x1f40

    .line 966
    invoke-virtual {v5, v10}, Ljava/net/Socket;->setSoTimeout(I)V

    const-wide/16 v10, 0x0

    move-wide v12, v10

    move-wide v14, v12

    move-wide/from16 v16, v14

    const/16 v18, 0x0

    .line 970
    :goto_4
    iget-object v3, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_12

    iget-object v3, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v19

    cmp-long v3, v19, p1

    if-nez v3, :cond_12

    iget-object v3, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {v3, v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->current(J)Z

    move-result v3

    if-eqz v3, :cond_12

    .line 971
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    if-ltz v3, :cond_11

    const v9, 0x100001

    if-ge v3, v9, :cond_11

    .line 973
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v30

    .line 974
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v25

    .line 975
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v32

    .line 976
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v9
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    const/4 v4, 0x4

    move-object/from16 v36, v2

    .line 977
    :try_start_c
    new-array v2, v4, [Ljava/lang/Integer;

    const/16 v20, 0x0

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v2, v20

    const/16 v19, 0x1

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    aput-object v20, v2, v19

    const/16 v20, 0x2

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v2, v20

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const/16 v21, 0x3

    aput-object v20, v2, v21

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 978
    new-array v2, v3, [B

    .line 979
    invoke-virtual {v0, v2}, Ljava/io/DataInputStream;->readFully([B)V

    .line 980
    iget-object v3, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->transportLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2
    .catchall {:try_start_c .. :try_end_c} :catchall_a

    .line 981
    :try_start_d
    iget-object v4, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {v4, v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->current(J)Z

    move-result v4

    if-nez v4, :cond_6

    move-object/from16 v43, v0

    move-wide/from16 v44, v6

    const/4 v0, 0x0

    goto/16 :goto_8

    .line 982
    :cond_6
    iget-object v4, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-eqz v4, :cond_7

    move-object/from16 v43, v0

    move-wide/from16 v44, v6

    :goto_5
    const/4 v0, 0x1

    goto/16 :goto_8

    :cond_7
    if-eqz v18, :cond_8

    .line 984
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Long;->longValue()J

    move-result-wide v21

    cmp-long v4, v21, v30

    if-eqz v4, :cond_8

    .line 985
    const-string v4, "\u68c0\u6d4b\u5230\u6d88\u606f\u4e22\u5931\uff0c\u7b49\u5f85\u6062\u590d\u5b8c\u6574\u724c\u5c40\u540c\u6b65"

    invoke-direct {v1, v4}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->reset(Ljava/lang/String;)V

    .line 987
    :cond_8
    invoke-static/range {v30 .. v31}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    const-wide/16 v21, 0x1

    if-eqz v9, :cond_b

    const/4 v4, 0x1

    if-eq v9, v4, :cond_a

    const/4 v4, 0x4

    if-eq v9, v4, :cond_9

    goto :goto_6

    :cond_9
    add-long v14, v14, v21

    goto :goto_6

    :cond_a
    add-long v10, v10, v21

    goto :goto_6

    :cond_b
    add-long v12, v12, v21

    .line 989
    :goto_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v21

    sub-long v23, v21, v16

    const-wide/16 v27, 0x2710

    cmp-long v4, v23, v27

    if-ltz v4, :cond_c

    .line 992
    sget-object v37, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object/from16 v38, v1

    check-cast v38, Landroid/content/Context;

    const-string v39, "INFO"

    const-string v40, "assistant.engine"

    const-string v41, "CAPTURE_COUNTS"

    .line 993
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v43, v0

    const-string v0, "reason"

    move-wide/from16 v44, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "up="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " down="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " heartbeat="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "put(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v42, v0

    .line 992
    invoke-virtual/range {v37 .. v42}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    move-wide/from16 v16, v21

    goto :goto_7

    :cond_c
    move-object/from16 v43, v0

    move-wide/from16 v44, v6

    :goto_7
    const/4 v0, 0x4

    if-ne v9, v0, :cond_d

    goto/16 :goto_5

    .line 996
    :cond_d
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;

    iget-object v4, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->epoch:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v21

    iget-object v4, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->revision:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v23

    const/16 v34, 0x20

    const/16 v35, 0x0

    const/16 v29, 0x0

    move-object/from16 v20, v0

    move/from16 v27, v9

    move-object/from16 v28, v2

    invoke-direct/range {v20 .. v35}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;-><init>(JJJI[BLjava/lang/String;JJILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 998
    iget-object v2, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 999
    const-string v2, "\u5206\u6790\u672a\u8ddf\u4e0a\u724c\u5c40\uff0c\u7b49\u5f85\u6062\u590d\u5b8c\u6574\u724c\u5c40\u540c\u6b65"

    invoke-direct {v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->reset(Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    .line 980
    :cond_e
    :goto_8
    :try_start_e
    monitor-exit v3

    if-nez v0, :cond_f

    goto :goto_9

    :cond_f
    move-object/from16 v2, v36

    move-object/from16 v0, v43

    move-wide/from16 v6, v44

    const/4 v4, 0x0

    const/4 v9, 0x1

    goto/16 :goto_4

    :catchall_3
    move-exception v0

    monitor-exit v3

    throw v0

    .line 977
    :cond_10
    const-string v0, "Failed requirement."

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_11
    move-object/from16 v36, v2

    .line 972
    const-string v0, "Failed requirement."

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_2
    .catchall {:try_start_e .. :try_end_e} :catchall_a

    :cond_12
    move-object/from16 v36, v2

    .line 1009
    :goto_9
    :try_start_f
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-virtual {v5}, Ljava/net/Socket;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    goto :goto_a

    :catchall_4
    move-exception v0

    :try_start_10
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1010
    :goto_a
    iget-object v2, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->transportLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_4
    .catchall {:try_start_10 .. :try_end_10} :catchall_15

    if-eqz v8, :cond_13

    .line 1012
    :try_start_11
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v5, Ljava/io/Closeable;

    invoke-virtual {v0, v3, v4, v5}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->release(JLjava/io/Closeable;)Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 v3, 0x0

    .line 1013
    iput-object v3, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->client:Ljava/net/Socket;

    const/4 v3, 0x0

    .line 1014
    iput-boolean v3, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->connected:Z

    .line 1015
    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v5, v1

    check-cast v5, Landroid/content/Context;

    const-string v6, "WARN"

    const-string v7, "assistant.service"

    const-string v8, "GAME_HOOK_DISCONNECTED"

    const/16 v10, 0x10

    const/4 v11, 0x0

    const/4 v9, 0x0

    invoke-static/range {v4 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V

    .line 1016
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "\u6e38\u620f\u8fde\u63a5\u5df2\u65ad\u5f00\uff0c\u7b49\u5f85\u91cd\u65b0\u540c\u6b65"

    invoke-direct {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->reset(Ljava/lang/String;)V

    .line 1018
    :cond_13
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    goto :goto_c

    :catchall_5
    move-exception v0

    .line 1010
    :try_start_12
    monitor-exit v2

    throw v0
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_4
    .catchall {:try_start_12 .. :try_end_12} :catchall_15

    :cond_14
    move-object/from16 v36, v2

    .line 1009
    :try_start_13
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-virtual {v5}, Ljava/net/Socket;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_6

    goto :goto_b

    :catchall_6
    move-exception v0

    :try_start_14
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1010
    :goto_b
    iget-object v2, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->transportLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_4
    .catchall {:try_start_14 .. :try_end_14} :catchall_15

    if-eqz v8, :cond_15

    .line 1012
    :try_start_15
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v5, Ljava/io/Closeable;

    invoke-virtual {v0, v3, v4, v5}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->release(JLjava/io/Closeable;)Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 v3, 0x0

    .line 1013
    iput-object v3, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->client:Ljava/net/Socket;

    const/4 v3, 0x0

    .line 1014
    iput-boolean v3, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->connected:Z

    .line 1015
    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v5, v1

    check-cast v5, Landroid/content/Context;

    const-string v6, "WARN"

    const-string v7, "assistant.service"

    const-string v8, "GAME_HOOK_DISCONNECTED"

    const/16 v10, 0x10

    const/4 v11, 0x0

    const/4 v9, 0x0

    invoke-static/range {v4 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V

    .line 1016
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "\u6e38\u620f\u8fde\u63a5\u5df2\u65ad\u5f00\uff0c\u7b49\u5f85\u91cd\u65b0\u540c\u6b65"

    invoke-direct {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->reset(Ljava/lang/String;)V

    .line 1018
    :cond_15
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_7

    .line 1010
    :goto_c
    :try_start_16
    monitor-exit v2

    move-object/from16 v2, v36

    const/4 v4, 0x0

    goto/16 :goto_0

    :catchall_7
    move-exception v0

    monitor-exit v2

    throw v0
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_4
    .catchall {:try_start_16 .. :try_end_16} :catchall_15

    :catchall_8
    move-exception v0

    move-object/from16 v36, v2

    goto :goto_e

    :catch_0
    move-object/from16 v36, v2

    goto/16 :goto_11

    :catchall_9
    move-exception v0

    move-object/from16 v36, v2

    const/4 v8, 0x0

    .line 956
    :goto_d
    :try_start_17
    monitor-exit v7

    throw v0
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_2
    .catchall {:try_start_17 .. :try_end_17} :catchall_a

    :catchall_a
    move-exception v0

    :goto_e
    move-object v2, v0

    goto :goto_f

    :catchall_b
    move-exception v0

    move-object/from16 v36, v2

    move-object v2, v0

    const/4 v8, 0x0

    .line 1009
    :goto_f
    :try_start_18
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v5}, Ljava/net/Socket;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_c

    goto :goto_10

    :catchall_c
    move-exception v0

    :try_start_19
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1010
    :goto_10
    iget-object v3, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->transportLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_4
    .catchall {:try_start_19 .. :try_end_19} :catchall_15

    .line 1011
    :try_start_1a
    move-object v0, v8

    check-cast v0, Ljava/lang/Long;

    if-eqz v8, :cond_16

    .line 1012
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v5, Ljava/io/Closeable;

    invoke-virtual {v0, v6, v7, v5}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->release(JLjava/io/Closeable;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v4, 0x0

    .line 1013
    iput-object v4, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->client:Ljava/net/Socket;

    const/4 v4, 0x0

    .line 1014
    iput-boolean v4, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->connected:Z

    .line 1015
    sget-object v5, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v6, v1

    check-cast v6, Landroid/content/Context;

    const-string v7, "WARN"

    const-string v8, "assistant.service"

    const-string v9, "GAME_HOOK_DISCONNECTED"

    const/16 v11, 0x10

    const/4 v12, 0x0

    const/4 v10, 0x0

    invoke-static/range {v5 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V

    .line 1016
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_16

    const-string v0, "\u6e38\u620f\u8fde\u63a5\u5df2\u65ad\u5f00\uff0c\u7b49\u5f85\u91cd\u65b0\u540c\u6b65"

    invoke-direct {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->reset(Ljava/lang/String;)V

    .line 1018
    :cond_16
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_d

    .line 1010
    :try_start_1b
    monitor-exit v3

    throw v2

    :catchall_d
    move-exception v0

    monitor-exit v3

    throw v0
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_4
    .catchall {:try_start_1b .. :try_end_1b} :catchall_15

    :catch_1
    move-object/from16 v36, v2

    const/4 v8, 0x0

    .line 1009
    :catch_2
    :goto_11
    :try_start_1c
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v5}, Ljava/net/Socket;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_e

    goto :goto_12

    :catchall_e
    move-exception v0

    :try_start_1d
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1010
    :goto_12
    iget-object v2, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->transportLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_4
    .catchall {:try_start_1d .. :try_end_1d} :catchall_15

    .line 1011
    :try_start_1e
    move-object v0, v8

    check-cast v0, Ljava/lang/Long;

    if-eqz v8, :cond_17

    .line 1012
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v5, Ljava/io/Closeable;

    invoke-virtual {v0, v3, v4, v5}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->release(JLjava/io/Closeable;)Z

    move-result v0

    if-eqz v0, :cond_17

    const/4 v3, 0x0

    .line 1013
    iput-object v3, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->client:Ljava/net/Socket;

    const/4 v3, 0x0

    .line 1014
    iput-boolean v3, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->connected:Z

    .line 1015
    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v5, v1

    check-cast v5, Landroid/content/Context;

    const-string v6, "WARN"

    const-string v7, "assistant.service"

    const-string v8, "GAME_HOOK_DISCONNECTED"

    const/16 v10, 0x10

    const/4 v11, 0x0

    const/4 v9, 0x0

    invoke-static/range {v4 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V

    .line 1016
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "\u6e38\u620f\u8fde\u63a5\u5df2\u65ad\u5f00\uff0c\u7b49\u5f85\u91cd\u65b0\u540c\u6b65"

    invoke-direct {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->reset(Ljava/lang/String;)V

    goto :goto_13

    :cond_17
    const/4 v3, 0x0

    .line 1018
    :cond_18
    :goto_13
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_f

    .line 1010
    :try_start_1f
    monitor-exit v2

    move v4, v3

    move-object/from16 v2, v36

    goto/16 :goto_0

    :catchall_f
    move-exception v0

    monitor-exit v2

    throw v0
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_4
    .catchall {:try_start_1f .. :try_end_1f} :catchall_15

    :cond_19
    move-object/from16 v36, v2

    .line 1024
    :try_start_20
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-virtual/range {v36 .. v36}, Ljava/net/ServerSocket;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_10

    goto :goto_14

    :catchall_10
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1025
    :goto_14
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->instance:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    if-ne v0, v1, :cond_1f

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-nez v0, :cond_1f

    :goto_15
    const/4 v1, 0x0

    sput-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->advertisedEndpoint:Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;

    goto/16 :goto_1b

    :cond_1a
    :goto_16
    move-object/from16 v36, v2

    .line 944
    :try_start_21
    monitor-exit v5
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_21} :catch_4
    .catchall {:try_start_21 .. :try_end_21} :catchall_15

    .line 1024
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-virtual/range {v36 .. v36}, Ljava/net/ServerSocket;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1025
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->instance:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    if-ne v0, v1, :cond_1b

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-nez v0, :cond_1b

    const/4 v1, 0x0

    sput-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->advertisedEndpoint:Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;

    :cond_1b
    return-void

    :catchall_11
    move-exception v0

    move-object/from16 v36, v2

    .line 943
    :try_start_22
    monitor-exit v5

    throw v0
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_22} :catch_4
    .catchall {:try_start_22 .. :try_end_22} :catchall_15

    :cond_1c
    :goto_17
    move-object/from16 v36, v2

    .line 1024
    :try_start_23
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-virtual/range {v36 .. v36}, Ljava/net/ServerSocket;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_12

    goto :goto_18

    :catchall_12
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1025
    :goto_18
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->instance:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    if-ne v0, v1, :cond_1d

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-nez v0, :cond_1d

    const/4 v1, 0x0

    sput-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->advertisedEndpoint:Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;

    :cond_1d
    return-void

    :catchall_13
    move-exception v0

    move-object/from16 v36, v2

    :goto_19
    move-object v2, v0

    goto :goto_1c

    :catch_3
    move-object/from16 v36, v2

    .line 1022
    :catch_4
    :try_start_24
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string v0, "\u91c7\u96c6\u670d\u52a1\u672a\u542f\u52a8\uff0c\u8bf7\u786e\u8ba4\u6e38\u620f\u5df2\u5b89\u88c5\u5e76\u91cd\u65b0\u5f00\u542f\u52a9\u624b"

    invoke-direct {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->reset(Ljava/lang/String;)V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_15

    .line 1024
    :cond_1e
    :try_start_25
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual/range {v36 .. v36}, Ljava/net/ServerSocket;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_14

    goto :goto_1a

    :catchall_14
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1025
    :goto_1a
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->instance:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    if-ne v0, v1, :cond_1f

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-nez v0, :cond_1f

    goto/16 :goto_15

    :cond_1f
    :goto_1b
    return-void

    :catchall_15
    move-exception v0

    goto :goto_19

    .line 1024
    :goto_1c
    :try_start_26
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual/range {v36 .. v36}, Ljava/net/ServerSocket;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_16

    goto :goto_1d

    :catchall_16
    move-exception v0

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1025
    :goto_1d
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->instance:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    if-ne v0, v1, :cond_20

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-nez v0, :cond_20

    const/4 v1, 0x0

    sput-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->advertisedEndpoint:Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;

    :cond_20
    throw v2
.end method

.method private final noteRematchAcks(Ljava/lang/String;)V
    .locals 11

    .line 757
    const-string v0, "reason"

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    .line 758
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 759
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_b

    .line 760
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 761
    const-string v4, "state"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_a

    .line 762
    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    const-string v5, "result_confirmation_invoked"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_2

    .line 765
    :cond_0
    const-string v4, "RESULT_CONFIRMATION_INVOKED"

    goto/16 :goto_1

    .line 762
    :sswitch_1
    const-string v5, "result_next_invoked"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto/16 :goto_2

    .line 763
    :cond_1
    const-string v4, "RESULT_NEXT_INVOKED"

    goto/16 :goto_1

    .line 762
    :sswitch_2
    const-string v5, "result_again_invoked"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    goto/16 :goto_2

    .line 764
    :cond_2
    const-string v4, "RESULT_AGAIN_INVOKED"

    goto :goto_1

    .line 762
    :sswitch_3
    const-string v5, "result_paused"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    goto/16 :goto_2

    .line 768
    :cond_3
    const-string v4, "RESULT_PAUSED"

    goto :goto_1

    .line 762
    :sswitch_4
    const-string v5, "result_failed"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    goto/16 :goto_2

    .line 769
    :cond_4
    const-string v4, "RESULT_FAILED"

    goto :goto_1

    .line 762
    :sswitch_5
    const-string v5, "result_step_timeout"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_2

    .line 771
    :cond_5
    const-string v4, "RESULT_STEP_TIMEOUT"

    goto :goto_1

    .line 762
    :sswitch_6
    const-string v5, "result_confirmation_timeout"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    goto :goto_2

    .line 772
    :cond_6
    const-string v4, "RESULT_CONFIRMATION_TIMEOUT"

    goto :goto_1

    .line 762
    :sswitch_7
    const-string v5, "result_manual_confirm"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    goto :goto_2

    .line 767
    :cond_7
    const-string v4, "RESULT_MANUAL_CONFIRM"

    goto :goto_1

    .line 762
    :sswitch_8
    const-string v5, "result_manual_cancel"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    goto :goto_2

    .line 766
    :cond_8
    const-string v4, "RESULT_MANUAL_CANCEL"

    goto :goto_1

    .line 762
    :sswitch_9
    const-string v5, "result_confirmed"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    goto :goto_2

    .line 770
    :cond_9
    const-string v4, "RESULT_CONFIRMED"

    :goto_1
    move-object v9, v4

    .line 775
    sget-object v5, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v6, p0

    check-cast v6, Landroid/content/Context;

    const-string v7, "INFO"

    const-string v8, "assistant.rematch"

    .line 776
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v10, "optString(...)"

    invoke-static {v3, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v10, 0x78

    invoke-static {v3, v10}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v10

    const-string v3, "put(...)"

    invoke-static {v10, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 775
    invoke-virtual/range {v5 .. v10}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_a
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 778
    :cond_b
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 757
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 778
    :goto_3
    invoke-static {p0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_c

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    const-string p1, "REMATCH_ACK"

    const-string v0, "reason=decode_failed"

    invoke-virtual {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x7310ba43 -> :sswitch_9
        -0x6f81438f -> :sswitch_8
        -0x68c1e857 -> :sswitch_7
        -0x663b0dc7 -> :sswitch_6
        -0x5b521830 -> :sswitch_5
        -0x44562161 -> :sswitch_4
        -0x33401c70 -> :sswitch_3
        -0xc939795 -> :sswitch_2
        -0x584ad7e -> :sswitch_1
        0x5cebefc4 -> :sswitch_0
    .end sparse-switch
.end method

.method private final noteTimedLockSettlement(Ljava/lang/String;)V
    .locals 8

    if-eqz p1, :cond_4

    .line 667
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "timed_lock_settlement"

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v0, v2, v5, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 668
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    .line 669
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 670
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p1

    :goto_0
    if-ge v5, p1, :cond_3

    .line 671
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 672
    :cond_1
    const-string v3, "state"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 673
    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 674
    const-string v4, "reason"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 675
    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    move-object v6, p0

    check-cast v6, Landroid/content/Context;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v7

    invoke-virtual {v4, v6, v3, v2, v7}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->claimExit(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 676
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->timedShutdown:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 679
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, v3}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda9;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    :cond_2
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 683
    :cond_3
    :goto_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 668
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 683
    :goto_3
    invoke-static {p0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_4

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    const-string p1, "TIMED_LOCK_ACK"

    const-string v0, "reason=decode_failed"

    invoke-virtual {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_4
    return-void
.end method

.method private static final noteTimedLockSettlement$lambda$39$lambda$38(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Ljava/lang/String;)V
    .locals 0

    .line 679
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->performTimedShutdown(Ljava/lang/String;)V

    return-void
.end method

.method private final parseButtonCoords(Ljava/lang/String;)V
    .locals 12

    .line 861
    const-string v0, "buttons"

    .line 864
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 866
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v9, v2

    move v4, v3

    move v10, v4

    move v11, v10

    :goto_0
    if-ge v4, p1, :cond_6

    .line 867
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 868
    const-string v6, "state"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "button_coords"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 869
    const-string v6, "reason"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 870
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v6, :cond_5

    .line 871
    :try_start_1
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v6, p0

    check-cast v6, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v5

    :try_start_2
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v5}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    :goto_1
    invoke-static {v5}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move-object v5, v2

    :cond_0
    check-cast v5, Lorg/json/JSONObject;

    if-nez v5, :cond_1

    goto :goto_3

    .line 872
    :cond_1
    const-string v6, "screenW"

    invoke-virtual {v5, v6, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    .line 873
    const-string v6, "screenH"

    invoke-virtual {v5, v6, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    .line 874
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-nez v6, :cond_4

    .line 875
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Lorg/json/JSONObject;->length()I

    move-result v6

    if-nez v6, :cond_2

    goto :goto_2

    :cond_2
    move-object v5, v2

    :goto_2
    if-eqz v5, :cond_3

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v9, v5

    goto :goto_3

    :cond_3
    move-object v9, v2

    goto :goto_3

    :cond_4
    move-object v9, v6

    :cond_5
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_6
    if-nez v9, :cond_7

    return-void

    .line 883
    :cond_7
    invoke-virtual {v9}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "toString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x4000

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtons:Ljava/lang/String;

    .line 884
    sput v10, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtonSourceW:I

    .line 885
    sput v11, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtonSourceH:I

    .line 889
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->snapshot()Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->getGeneration()J

    move-result-wide v7

    .line 890
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->main:Landroid/os/Handler;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda0;

    move-object v5, v0

    move-object v6, p0

    invoke-direct/range {v5 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda0;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;JLorg/json/JSONArray;II)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 879
    :catchall_1
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    const-string p1, "BUTTON_COORDS"

    const-string v0, "reason=decode_failed"

    invoke-virtual {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static final parseButtonCoords$lambda$63(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;JLorg/json/JSONArray;II)V
    .locals 1

    .line 891
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {v0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->current(J)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_2

    .line 892
    :cond_0
    :try_start_0
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p3, p4, p5}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->updateHookedButtons(Lorg/json/JSONArray;II)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 893
    :goto_1
    invoke-static {p0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    const-string p1, "BUTTON_COORDS"

    const-string p2, "reason=apply_failed"

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_2
    return-void
.end method

.method private final parseHandCoords(Ljava/lang/String;)V
    .locals 11

    .line 785
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 787
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v8, v1

    move v3, v2

    move v9, v3

    move v10, v9

    :goto_0
    if-ge v3, p1, :cond_3

    .line 788
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 789
    const-string v5, "state"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "hand_coords"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 790
    const-string v5, "reason"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 791
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v5, :cond_2

    .line 793
    :try_start_1
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v5, p0

    check-cast v5, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v5

    :try_start_2
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v5}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    :goto_1
    invoke-static {v5}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move-object v5, v1

    :cond_0
    check-cast v5, Lorg/json/JSONObject;

    if-eqz v5, :cond_1

    .line 795
    const-string v4, "screenW"

    invoke-virtual {v5, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    .line 796
    const-string v4, "screenH"

    invoke-virtual {v5, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    .line 797
    const-string v4, "coords"

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    goto :goto_2

    .line 799
    :cond_1
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    if-nez v8, :cond_4

    return-void

    .line 808
    :cond_4
    invoke-virtual {v8}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "toString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x4000

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintCoords:Ljava/lang/String;

    .line 809
    sput v9, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintSourceW:I

    .line 810
    sput v10, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintSourceH:I

    .line 814
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->snapshot()Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->getGeneration()J

    move-result-wide v6

    .line 815
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->main:Landroid/os/Handler;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda3;

    move-object v4, v0

    move-object v5, p0

    invoke-direct/range {v4 .. v10}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda3;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;JLorg/json/JSONArray;II)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 804
    :catchall_1
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    const-string p1, "HOOK_COORDS"

    const-string v0, "reason=decode_failed"

    invoke-virtual {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static final parseHandCoords$lambda$56(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;JLorg/json/JSONArray;II)V
    .locals 1

    .line 816
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {v0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->current(J)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_2

    .line 817
    :cond_0
    :try_start_0
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p3, p4, p5}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->updateHookedCoords(Lorg/json/JSONArray;II)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 818
    :goto_1
    invoke-static {p0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    const-string p1, "HOOK_COORDS"

    const-string p2, "reason=apply_failed"

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_2
    return-void
.end method

.method private final parseHandGeometry(Ljava/lang/String;)V
    .locals 26

    .line 824
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    move-object/from16 v1, p1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 825
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 826
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 827
    const-string v4, "state"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "hand_geometry"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 828
    const-string v4, "reason"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 829
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 830
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object/from16 v3, p0

    .line 836
    iget-object v5, v3, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->describeGeometry()Lkotlin/Pair;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    invoke-virtual {v5}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 837
    const-string v7, "cams"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 838
    sget-object v8, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    .line 839
    const-string v9, "GAME_GEOMETRY"

    .line 840
    const-string v10, "screenW"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    const-string v11, "screenH"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    .line 842
    const-string v12, "handpai"

    invoke-virtual {v4, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v12

    const-string v13, "concealed"

    invoke-virtual {v4, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    .line 843
    const-string v14, "open"

    invoke-virtual {v4, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    const-string v15, "baida"

    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v15

    move-object/from16 v16, v0

    .line 844
    const-string v0, "behind"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    move/from16 p1, v1

    .line 845
    const-string v1, "minNx"

    move/from16 v17, v2

    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v18, v8

    move-object/from16 v19, v9

    invoke-virtual {v4, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    .line 846
    const-string v1, "maxNx"

    move-wide/from16 v20, v8

    invoke-virtual {v4, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    .line 847
    const-string v1, "minNy"

    move-wide/from16 v22, v8

    invoke-virtual {v4, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    .line 848
    const-string v1, "maxNy"

    invoke-virtual {v4, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    .line 849
    const-string v3, "ortho"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    move/from16 v24, v3

    .line 850
    const-string v3, "cam"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 851
    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v4, v7

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v25, v3

    const-string v3, ";cams="

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_0
    move-object/from16 v25, v3

    const-string v3, ""

    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "screenW="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ";screenH="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ";overlayW="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ";overlayH="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ";hand="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ";views="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ";open="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ";baida="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ";behind="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ";minNx="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v4, v20

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ";maxNx="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v4, v22

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ";minNy="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ";maxNy="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";ortho="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v24

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";cam="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v25

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, v18

    move-object/from16 v2, v19

    .line 838
    invoke-virtual {v1, v2, v0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_1
    move-object/from16 v16, v0

    move/from16 p1, v1

    move/from16 v17, v2

    :goto_2
    add-int/lit8 v2, v17, 0x1

    move/from16 v1, p1

    move-object/from16 v0, v16

    goto/16 :goto_0

    :catchall_0
    :cond_2
    return-void
.end method

.method private final performTimedShutdown(Ljava/lang/String;)V
    .locals 10

    .line 687
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    .line 688
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AutoRematchSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoRematchSettings;

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v9, 0x0

    invoke-virtual {v0, v8, v9}, Lcom/yefeng/majmax/hookprobe/manager/AutoRematchSettings;->save(Landroid/content/Context;Z)V

    .line 689
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getAuto()Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    move-result-object v0

    const-string v1, "\u5b9a\u65f6\u65f6\u95f4\u5df2\u5230\uff0c\u6b63\u5728\u9000\u51fa\u96c0\u9b42\uff0c\u968f\u540e\u7b49\u5f85\u7cfb\u7edf\u81ea\u52a8\u606f\u5c4f"

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pause(Ljava/lang/String;)V

    .line 690
    const-string v0, "unattended"

    invoke-virtual {p0, v0, v9}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "enabled"

    invoke-interface {v0, v1, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 691
    const-string v0, "host_binding"

    invoke-virtual {p0, v0, v9}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 692
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "active_session"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "stopped_session"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 695
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    .line 696
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    const-class v3, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 697
    const-string v2, "local-ai.TIMED_FINISH"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 696
    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)V

    .line 698
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 695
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

    .line 699
    :goto_0
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$Companion;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$Companion;->manualStop()V

    .line 700
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    const/16 v6, 0x10

    const/4 v7, 0x0

    const-string v2, "INFO"

    const-string v3, "assistant.service"

    const-string v4, "TIMED_LOCK_SETTLEMENT"

    const/4 v5, 0x0

    move-object v1, v8

    invoke-static/range {v0 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V

    .line 701
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->shutdownCore()V

    .line 702
    new-instance v6, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v6, v9}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 703
    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v5, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 704
    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda7;

    invoke-direct {v4, v5, v6, p0, v8}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda7;-><init>(Landroid/os/Handler;Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Landroid/content/Context;)V

    .line 722
    new-instance v7, Ljava/lang/Thread;

    .line 745
    new-instance v9, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda8;

    move-object v0, v9

    move-object v1, p0

    move-object v2, v8

    move-object v3, p1

    invoke-direct/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda8;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroid/os/Handler;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    const-string p0, "majmax-timed-exit"

    .line 722
    invoke-direct {v7, v9, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 745
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static final performTimedShutdown$lambda$46(Landroid/os/Handler;Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Landroid/content/Context;)Lkotlin/Unit;
    .locals 1

    .line 705
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda13;

    invoke-direct {v0, p1, p0, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda13;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/os/Handler;Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Landroid/content/Context;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 719
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final performTimedShutdown$lambda$46$lambda$45(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/os/Handler;Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Landroid/content/Context;)V
    .locals 9

    .line 706
    const-string v0, "done"

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x0

    .line 707
    invoke-virtual {p1, p0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 708
    :try_start_0
    sget-object p0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 709
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p3}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->snapshot(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p0

    .line 710
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getPhase()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "INFO"

    goto :goto_0

    :cond_0
    const-string p1, "WARN"

    :goto_0
    move-object v5, p1

    .line 711
    const-string v6, "assistant.service"

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getPhase()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "TIMED_EXIT_ACCEPTED"

    goto :goto_1

    :cond_1
    const-string p1, "TIMED_EXIT_FAILED"

    :goto_1
    move-object v7, p1

    .line 712
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "reason"

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getMessage()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x78

    invoke-static {p0, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v8

    const-string p0, "put(...)"

    invoke-static {v8, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v4, p3

    .line 710
    invoke-virtual/range {v3 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 713
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 708
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 714
    :goto_2
    :try_start_1
    sget-object p0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->releaseForTimedLock$MajsoulHookProbe_arm64Release()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 715
    :goto_3
    :try_start_2
    sget-object p0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {p2, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->stopForeground(I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 716
    :goto_4
    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->stopSelf()V

    :cond_2
    return-void
.end method

.method private static final performTimedShutdown$lambda$50(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroid/os/Handler;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 9

    const/4 v0, 0x0

    .line 724
    :try_start_0
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->worker:Ljava/lang/Thread;

    if-eqz p0, :cond_0

    const-wide/16 v1, 0x3a98

    .line 725
    invoke-virtual {p0, v1, v2}, Ljava/lang/Thread;->join(J)V

    :cond_0
    if-eqz p0, :cond_1

    .line 726
    invoke-virtual {p0}, Ljava/lang/Thread;->isAlive()Z

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_1

    .line 727
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string p4, "\u63a8\u7406\u7ebf\u7a0b\u672a\u80fd\u91ca\u653e\uff0c\u5df2\u505c\u6b62\u52a9\u624b\uff1b\u8bf7\u624b\u52a8\u9000\u51fa\u96c0\u9b42"

    invoke-virtual {p0, p1, p2, v0, p4}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->complete(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;)V

    .line 728
    invoke-interface {p3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    goto :goto_1

    .line 729
    :cond_1
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->prepareExit(Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_2

    .line 730
    :try_start_1
    sget-object p0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    const-string v3, "INFO"

    const-string v4, "assistant.service"

    const-string v5, "TIMED_EXIT_READY"

    const/16 v7, 0x10

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v2, p1

    invoke-static/range {v1 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :try_start_2
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 731
    :goto_0
    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda11;

    invoke-direct {p0, p5, p4, p1, p3}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda11;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/os/Handler;Landroid/content/Context;Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {p4, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    .line 738
    :cond_2
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    const-string p4, "\u9000\u51fa\u8bf7\u6c42\u5df2\u5931\u6548\uff0c\u8bf7\u624b\u52a8\u9000\u51fa\u96c0\u9b42"

    invoke-virtual {p0, p1, p2, v0, p4}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->complete(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;)V

    .line 739
    invoke-interface {p3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .line 742
    :catch_0
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string p4, "\u9000\u51fa\u6267\u884c\u4e2d\u65ad\uff0c\u8bf7\u624b\u52a8\u9000\u51fa\u96c0\u9b42"

    invoke-virtual {p0, p1, p2, v0, p4}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->complete(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;)V

    .line 743
    invoke-interface {p3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :goto_1
    return-void
.end method

.method private static final performTimedShutdown$lambda$50$lambda$49(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/os/Handler;Landroid/content/Context;Lkotlin/jvm/functions/Function0;)V
    .locals 0

    .line 732
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-nez p0, :cond_0

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda10;

    invoke-direct {p0, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda10;-><init>(Landroid/content/Context;Lkotlin/jvm/functions/Function0;)V

    const-wide/16 p2, 0x7594

    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method private static final performTimedShutdown$lambda$50$lambda$49$lambda$48(Landroid/content/Context;Lkotlin/jvm/functions/Function0;)V
    .locals 1

    .line 733
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->expireExitTicket(Landroid/content/Context;)V

    .line 734
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final pollAuto(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    .line 645
    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, "\"hand_coords\""

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v2, v1, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->parseHandCoords(Ljava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 646
    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, "\"hand_geometry\""

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v2, v1, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->parseHandGeometry(Ljava/lang/String;)V

    :cond_1
    if-eqz p1, :cond_2

    .line 647
    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, "\"button_coords\""

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v2, v1, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->parseButtonCoords(Ljava/lang/String;)V

    :cond_2
    if-eqz p1, :cond_3

    .line 648
    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, "rematch_"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v2, v1, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->noteRematchAcks(Ljava/lang/String;)V

    .line 649
    :cond_3
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->timedShutdown:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->noteTimedLockSettlement(Ljava/lang/String;)V

    .line 650
    :cond_4
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getAuto()Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->poll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 651
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelaySettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoDelaySettings;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelaySettings;->read(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;

    move-result-object v0

    const/4 v3, 0x1

    if-eqz p1, :cond_5

    .line 652
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-nez v4, :cond_5

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "unattended"

    invoke-virtual {v2, p1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_0

    .line 653
    :cond_5
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "control"

    const-string v5, "mode"

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getAuto()Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    move-result-object v4

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->isEnabled()Z

    move-result v4

    if-eqz v4, :cond_6

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-nez v4, :cond_6

    move v2, v3

    :cond_6
    const-string v3, "enabled"

    invoke-virtual {p1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    .line 654
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getAuto()Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->needsSync()Z

    move-result v2

    const-string v3, "resync"

    invoke-virtual {p1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    const-string v2, "nonce"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {p1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p1

    .line 659
    :goto_0
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->autoRematchWanted()Z

    move-result v2

    .line 660
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->getMinTenths()I

    move-result v3

    mul-int/lit8 v3, v3, 0x64

    const-string v4, "delayMinMs"

    invoke-virtual {p1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->getMaxTenths()I

    move-result v0

    mul-int/lit8 v0, v0, 0x64

    const-string v4, "delayMaxMs"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 661
    const-string v3, "autoRematch"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    .line 662
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->geometryRevision()Ljava/lang/String;

    move-result-object p0

    const-string v2, "geometryRevision"

    invoke-virtual {v0, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 663
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, v1, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->heartbeat(Landroid/content/Context;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "toString(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final post(Lorg/json/JSONObject;JJ)V
    .locals 9

    .line 1102
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->main:Landroid/os/Handler;

    new-instance v8, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda19;

    move-object v1, v8

    move-object v2, p0

    move-wide v3, p2

    move-wide v5, p4

    move-object v7, p1

    invoke-direct/range {v1 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda19;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;JJLorg/json/JSONObject;)V

    invoke-virtual {v0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final post$lambda$82(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;JJLorg/json/JSONObject;)V
    .locals 2

    .line 1103
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->epoch:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long p1, v0, p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->revision:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide p1

    cmp-long p1, p1, p3

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1107
    :cond_0
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

    invoke-virtual {p1, p5}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;->trimHint$MajsoulHookProbe_arm64Release(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintResult:Ljava/lang/String;

    .line 1108
    invoke-virtual {p5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->fullResult:Ljava/lang/String;

    .line 1109
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->overlay:Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    if-eqz p1, :cond_1

    invoke-virtual {p1, p5}, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;->update(Lorg/json/JSONObject;)V

    .line 1110
    :cond_1
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    if-eqz p1, :cond_2

    invoke-virtual {p1, p5}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->update(Lorg/json/JSONObject;)V

    .line 1111
    :cond_2
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->updateRecommendationPanel()V

    .line 1112
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AiStatus;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;->getMutable$MajsoulHookProbe_arm64Release()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    new-instance p2, Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->connected:Z

    const-string p3, "message"

    invoke-virtual {p5, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string p4, "optString(...)"

    invoke-static {p3, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p4, 0x1

    invoke-direct {p2, p4, p0, p3}, Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;-><init>(ZZLjava/lang/String;)V

    invoke-interface {p1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private final promoteForeground()Z
    .locals 10

    .line 379
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->refreshLanguage()V

    .line 380
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->getCurrent()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v0

    .line 382
    :try_start_0
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->assistantNotification(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Landroid/app/Notification;

    move-result-object v1

    const/16 v2, 0x69

    invoke-virtual {p0, v2, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->startForeground(ILandroid/app/Notification;)V

    .line 383
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->notificationLanguage:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 398
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AiStatus;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;->setStartBlocked$MajsoulHookProbe_arm64Release(Ljava/lang/String;)V

    .line 399
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->foregroundReady:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v0

    :catch_0
    move-exception v0

    .line 391
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->foregroundReady:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 392
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AiStatus;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;->setStartBlocked$MajsoulHookProbe_arm64Release(Ljava/lang/String;)V

    .line 393
    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v5, p0

    check-cast v5, Landroid/content/Context;

    .line 394
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "reason"

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    const-string v0, "put(...)"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 393
    const-string v6, "WARN"

    const-string v7, "assistant.service"

    const-string v8, "FOREGROUND_START_REFUSED"

    invoke-virtual/range {v4 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 395
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->stopSelf()V

    return v2
.end method

.method private final recordOverlayError(Ljava/lang/String;)V
    .locals 8

    .line 583
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->getCurrent()Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 584
    :cond_0
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getOverlayError()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 585
    :cond_1
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;

    invoke-virtual {v1, p1}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->noteOverlayError(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    .line 586
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v3, p0

    check-cast v3, Landroid/content/Context;

    .line 587
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getMode()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->getWire()Ljava/lang/String;

    move-result-object v1

    const-string v4, "mode"

    invoke-virtual {p0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v1, "reason"

    invoke-virtual {p0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "nonce"

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getNonce()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string p0, "put(...)"

    invoke-static {v7, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 586
    const-string v4, "WARN"

    const-string v5, "assistant.display"

    const-string v6, "OVERLAY_UNAVAILABLE"

    invoke-virtual/range {v2 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method private final refreshLanguage()V
    .locals 7

    .line 305
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;->refresh(Landroid/content/Context;)V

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

    .line 306
    :goto_0
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    .line 307
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "error"

    invoke-virtual {p0, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    const-string p0, "put(...)"

    invoke-static {v6, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 306
    const-string v3, "WARN"

    const-string v4, "assistant.service"

    const-string v5, "UI_LANGUAGE_REFRESH_FAILED"

    invoke-virtual/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method private final refreshNotificationLanguage()V
    .locals 4

    .line 369
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->foregroundReady:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 370
    :cond_0
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->getCurrent()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v0

    .line 371
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->notificationLanguage:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    if-ne v0, v1, :cond_1

    return-void

    .line 372
    :cond_1
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    .line 373
    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {p0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->assistantNotification(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Landroid/app/Notification;

    move-result-object v2

    const/16 v3, 0x69

    invoke-virtual {v1, v3, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 374
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->notificationLanguage:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 375
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 372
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

.method private final releaseOverlayWindows()V
    .locals 2

    .line 570
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->recommendationPanel:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->close()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->recommendationPanel:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    .line 571
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->previousPanelResult:Ljava/lang/String;

    const/4 v1, 0x1

    .line 572
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->previousPanelEnabled:Z

    .line 573
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->overlay:Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;->close()V

    :cond_1
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->overlay:Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    .line 574
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->close()V

    :cond_2
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    return-void
.end method

.method private final renderRecommendationPanel()V
    .locals 7

    .line 280
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->recommendationPanel:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    if-nez v0, :cond_0

    return-void

    .line 281
    :cond_0
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintResult:Ljava/lang/String;

    .line 282
    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelSettings;->read(Landroid/content/Context;)Z

    move-result v3

    .line 289
    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->currentTag(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-static {v0, v2, v5, v6, v4}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->setLanguageTag$default(Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;Ljava/lang/String;ZILjava/lang/Object;)V

    .line 290
    :cond_1
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->previousPanelResult:Ljava/lang/String;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->previousPanelEnabled:Z

    if-ne v3, v2, :cond_2

    return-void

    .line 291
    :cond_2
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    move-object v2, v1

    goto :goto_0

    :cond_3
    move-object v2, v4

    :goto_0
    if-eqz v2, :cond_4

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    :cond_4
    invoke-virtual {v0, v4, v3}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->update(Lorg/json/JSONObject;Z)V

    .line 292
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->previousPanelResult:Ljava/lang/String;

    .line 293
    iput-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->previousPanelEnabled:Z

    return-void
.end method

.method private final replayHintSurface()V
    .locals 9

    .line 601
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->updateRecommendationPanel()V

    .line 602
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->overlay:Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    if-eqz v0, :cond_0

    .line 603
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->fullResult:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 604
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    new-instance v1, Lorg/json/JSONObject;

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->fullResult:Ljava/lang/String;

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;->update(Lorg/json/JSONObject;)V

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

    .line 605
    :goto_0
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    const/16 v7, 0x10

    const/4 v8, 0x0

    const-string v3, "WARN"

    const-string v4, "assistant.service"

    const-string v5, "REPLAY_FLOATING_FAILED"

    const/4 v6, 0x0

    invoke-static/range {v1 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V

    .line 607
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    if-eqz v0, :cond_3

    .line 609
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintCoords:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "reason=apply_failed"

    if-nez v1, :cond_1

    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    .line 610
    new-instance v1, Lorg/json/JSONArray;

    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintCoords:Ljava/lang/String;

    invoke-direct {v1, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    sget v3, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintSourceW:I

    sget v4, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintSourceH:I

    invoke-virtual {v0, v1, v3, v4}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->updateHookedCoords(Lorg/json/JSONArray;II)V

    .line 611
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 609
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 611
    :goto_1
    invoke-static {v1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    const-string v3, "REPLAY_COORDS"

    invoke-virtual {v1, v3, v2}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    .line 614
    :cond_1
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtons:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    :try_start_2
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    .line 615
    new-instance v1, Lorg/json/JSONArray;

    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtons:Ljava/lang/String;

    invoke-direct {v1, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    sget v3, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtonSourceW:I

    sget v4, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtonSourceH:I

    invoke-virtual {v0, v1, v3, v4}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->updateHookedButtons(Lorg/json/JSONArray;II)V

    .line 616
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 614
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v1

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 616
    :goto_2
    invoke-static {v1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_2

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    const-string v3, "REPLAY_BUTTONS"

    invoke-virtual {v1, v3, v2}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    .line 617
    :cond_2
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintResult:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    :try_start_3
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    .line 618
    new-instance p0, Lorg/json/JSONObject;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintResult:Ljava/lang/String;

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->update(Lorg/json/JSONObject;)V

    .line 619
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 617
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 619
    :goto_3
    invoke-static {p0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_3

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    const-string v0, "REPLAY_RESULT"

    invoke-virtual {p0, v0, v2}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method private final reset(Ljava/lang/String;)V
    .locals 25

    move-object/from16 v0, p0

    .line 927
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->resyncGeometry()V

    .line 928
    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getAuto()Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    move-result-object v1

    const-string v2, "\u8fde\u63a5\u6216\u540c\u6b65\u5df2\u53d8\u5316\uff0c\u7b49\u5f85\u6062\u590d \u00b7 \u65e0\u4eba\u503c\u5b88\u6a21\u5f0f\u4fdd\u6301\u539f\u5f00\u5173\u72b6\u6001"

    invoke-virtual {v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->invalidate(Ljava/lang/String;)V

    .line 929
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->epoch:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v18

    .line 930
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 931
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->revision:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v20

    .line 932
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    new-instance v14, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;

    const/16 v16, 0xd4

    const/16 v17, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x3

    const/4 v10, 0x0

    const-wide/16 v12, 0x0

    const-wide/16 v22, 0x0

    move-object v2, v14

    move-wide/from16 v3, v18

    move-wide/from16 v5, v20

    move-object/from16 v11, p1

    move-object/from16 v24, v14

    move-wide/from16 v14, v22

    invoke-direct/range {v2 .. v17}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;-><init>(JJJI[BLjava/lang/String;JJILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v2, v24

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 933
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "status"

    const-string v3, "waiting"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "message"

    move-object/from16 v3, p1

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "put(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-wide/from16 v2, v18

    move-wide/from16 v4, v20

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->post(Lorg/json/JSONObject;JJ)V

    return-void
.end method

.method private final shutdownCore()V
    .locals 17

    move-object/from16 v1, p0

    .line 1134
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1135
    :cond_0
    iget-object v3, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->transportLock:Ljava/lang/Object;

    monitor-enter v3

    :try_start_0
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->rotate()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    monitor-exit v3

    .line 1136
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->serviceStopped()V

    .line 1137
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 1138
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->foregroundReady:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1139
    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getAuto()Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    move-result-object v0

    const-string v3, "\u52a9\u624b\u670d\u52a1\u4e2d\u65ad\uff0c\u7b49\u5f85\u6062\u590d"

    invoke-virtual {v0, v3}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->invalidate(Ljava/lang/String;)V

    .line 1140
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->epoch:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 v3, 0x0

    .line 1141
    sput-object v3, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->advertisedEndpoint:Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;

    .line 1142
    const-string v0, ""

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintResult:Ljava/lang/String;

    .line 1143
    const-string v0, ""

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->fullResult:Ljava/lang/String;

    .line 1144
    const-string v0, ""

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintCoords:Ljava/lang/String;

    .line 1145
    sput v2, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintSourceW:I

    .line 1146
    sput v2, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintSourceH:I

    .line 1147
    const-string v0, ""

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtons:Ljava/lang/String;

    .line 1148
    sput v2, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtonSourceW:I

    .line 1149
    sput v2, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtonSourceH:I

    .line 1150
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->client:Ljava/net/Socket;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_0

    :cond_1
    move-object v0, v3

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1151
    :goto_1
    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->server:Ljava/net/ServerSocket;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_2

    :cond_2
    move-object v0, v3

    :goto_2
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1152
    :goto_3
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->reader:Ljava/lang/Thread;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 1153
    :cond_3
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->worker:Ljava/lang/Thread;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 1154
    :cond_4
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 1155
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->main:Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1160
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;

    iget-wide v4, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runStartedAt:J

    invoke-virtual {v0, v4, v5}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->finish(J)V

    .line 1161
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->close()V

    .line 1162
    :cond_5
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->recommendationPanel:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->close()V

    :cond_6
    iput-object v3, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->recommendationPanel:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    .line 1163
    iget-object v0, v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->overlay:Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;->close()V

    .line 1164
    :cond_7
    :try_start_3
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->ENDPOINT_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->revokeUriPermission(Landroid/net/Uri;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1165
    :goto_4
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AiStatus;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/AiStatus;->getMutable$MajsoulHookProbe_arm64Release()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    new-instance v8, Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;

    const/4 v6, 0x7

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;-><init>(ZZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v0, v8}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 1166
    sget-object v9, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v10, v1

    check-cast v10, Landroid/content/Context;

    const-string v11, "INFO"

    const-string v12, "assistant.service"

    const-string v13, "SERVICE_STOPPED"

    const/16 v15, 0x10

    const/16 v16, 0x0

    const/4 v14, 0x0

    invoke-static/range {v9 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V

    return-void

    :catchall_3
    move-exception v0

    .line 1135
    monitor-exit v3

    throw v0
.end method

.method private final startCore()V
    .locals 10

    .line 404
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->isExecuting()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->timedShutdown:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 405
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 406
    :cond_1
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getAuto()Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->isEnabled()Z

    .line 409
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AutoRematchSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoRematchSettings;

    move-object v9, p0

    check-cast v9, Landroid/content/Context;

    invoke-virtual {v0, v9}, Lcom/yefeng/majmax/hookprobe/manager/AutoRematchSettings;->publish(Landroid/content/Context;)Z

    .line 410
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;

    invoke-virtual {v0, v9}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->initialize(Landroid/content/Context;)V

    .line 411
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    const/16 v7, 0x10

    const/4 v8, 0x0

    const-string v3, "INFO"

    const-string v4, "assistant.service"

    const-string v5, "SERVICE_STARTED"

    const/4 v6, 0x0

    move-object v2, v9

    invoke-static/range {v1 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V

    .line 418
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    invoke-virtual {v0, v9}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->bind(Landroid/content/Context;)V

    .line 422
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;

    invoke-virtual {v0, v9}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;->read(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    move-result-object v0

    .line 423
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 424
    iput-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runStartedAt:J

    .line 425
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v0, v1, v2, v4}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->start(Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;JLjava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    move-result-object v1

    .line 426
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    .line 427
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getMode()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->getWire()Ljava/lang/String;

    move-result-object v1

    const-string v4, "mode"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 428
    const-string v3, "overlayPermission"

    invoke-static {v9}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    .line 429
    const-string v3, "selected"

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->getWire()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v0, "put(...)"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 426
    const-string v3, "INFO"

    const-string v4, "assistant.display"

    const-string v5, "RUN_MODE"

    move-object v1, v2

    move-object v2, v9

    invoke-virtual/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 430
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->applyOverlaySurface()V

    .line 431
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->autoUiTick:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 432
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    .line 433
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda4;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;J)V

    const-string v4, "majmax-ai-engine"

    invoke-direct {v2, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->worker:Ljava/lang/Thread;

    .line 434
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda5;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;J)V

    const-string v0, "majmax-ai-reader"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->reader:Ljava/lang/Thread;

    :cond_2
    :goto_0
    return-void
.end method

.method private static final startCore$lambda$15(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;J)V
    .locals 3

    .line 433
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->engineLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->runNonce:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    cmp-long v1, v1, p1

    if-nez v1, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->consume(J)V

    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static final startCore$lambda$17(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;J)V
    .locals 0

    .line 434
    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->listen(J)V

    return-void
.end method

.method private final switchHost()V
    .locals 5

    .line 898
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->transportLock:Ljava/lang/Object;

    monitor-enter v0

    .line 899
    :try_start_0
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->alive:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 900
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->rotate()V

    const/4 v1, 0x0

    .line 901
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->client:Ljava/net/Socket;

    const/4 v2, 0x0

    .line 902
    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->connected:Z

    .line 903
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->advertisedEndpoint:Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;

    if-eqz v3, :cond_0

    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;

    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;->getPort()I

    move-result v3

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->snapshot()Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;

    move-result-object v4

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->getToken()[B

    move-result-object v4

    invoke-direct {v1, v3, v4}, Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;-><init>(I[B)V

    :cond_0
    sput-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->advertisedEndpoint:Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;

    .line 904
    const-string v1, ""

    sput-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintResult:Ljava/lang/String;

    .line 905
    const-string v1, ""

    sput-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->fullResult:Ljava/lang/String;

    .line 906
    const-string v1, ""

    sput-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintCoords:Ljava/lang/String;

    .line 907
    sput v2, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintSourceW:I

    .line 908
    sput v2, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintSourceH:I

    .line 909
    const-string v1, ""

    sput-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtons:Ljava/lang/String;

    .line 910
    sput v2, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtonSourceW:I

    .line 911
    sput v2, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->hintButtonSourceH:I

    .line 912
    const-string v1, "\u5bbf\u4e3b\u5df2\u5207\u6362\uff0c\u7b49\u5f85\u5f53\u524d\u5ba2\u6237\u7aef\u91cd\u65b0\u540c\u6b65"

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->reset(Ljava/lang/String;)V

    .line 913
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->snapshot()Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;->getGeneration()J

    move-result-wide v1

    .line 914
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->main:Landroid/os/Handler;

    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda12;

    invoke-direct {v4, p0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda12;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;J)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 922
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 898
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static final switchHost$lambda$66$lambda$65(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;J)V
    .locals 2

    .line 915
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->captureLease:Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;

    invoke-virtual {v0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;->current(J)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 916
    :cond_0
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->recovery:Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;->shouldLaunch(ZZJ)Z

    .line 917
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    if-eqz p1, :cond_1

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1, v0, p2, p2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->updateHookedCoords(Lorg/json/JSONArray;II)V

    .line 918
    :cond_1
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    if-eqz p1, :cond_2

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1, v0, p2, p2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->updateHookedButtons(Lorg/json/JSONArray;II)V

    :cond_2
    const/4 p1, 0x0

    .line 919
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->previousPanelResult:Ljava/lang/String;

    .line 920
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->updateRecommendationPanel()V

    return-void
.end method

.method private final updateRecommendationPanel()V
    .locals 7

    .line 268
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->renderRecommendationPanel()V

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

    .line 269
    :goto_0
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    .line 271
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "error"

    invoke-virtual {p0, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    const-string p0, "put(...)"

    invoke-static {v6, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 269
    const-string v3, "WARN"

    const-string v4, "assistant.service"

    const-string v5, "RECOMMENDATION_PANEL_UPDATE_FAILED"

    invoke-virtual/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 1175
    new-instance p0, Landroid/os/Binder;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    check-cast p0, Landroid/os/IBinder;

    return-object p0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1117
    invoke-super {p0, p1}, Landroid/app/Service;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 1121
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->refreshLanguage()V

    .line 1122
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->refreshNotificationLanguage()V

    .line 1123
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->overlay:Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;->configurationChanged()V

    .line 1124
    :cond_0
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->badges:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->configurationChanged()V

    .line 1125
    :cond_1
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->recommendationPanel:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->close()V

    :cond_2
    const/4 p1, 0x0

    .line 1126
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->previousPanelResult:Ljava/lang/String;

    .line 1130
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->replayHintSurface()V

    return-void
.end method

.method public onCreate()V
    .locals 0

    .line 342
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 343
    sput-object p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->instance:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    .line 344
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->startCore()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 1170
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->shutdownCore()V

    .line 1171
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->instance:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->instance:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    .line 1172
    :cond_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 21

    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 624
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    const-string v3, "local-ai.STOP"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x2

    if-eqz v2, :cond_1

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;->stop(Landroid/content/Context;)V

    return v3

    .line 625
    :cond_1
    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->promoteForeground()Z

    move-result v2

    if-nez v2, :cond_2

    return v3

    :cond_2
    if-eqz p1, :cond_3

    .line 626
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_3
    move-object v2, v1

    :goto_1
    const-string v4, "local-ai.TIMED_FINISH"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->timedShutdown:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_4

    goto/16 :goto_6

    .line 627
    :cond_4
    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->startCore()V

    .line 628
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    if-eqz p1, :cond_5

    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_5
    move-object v4, v1

    :goto_2
    const-string v5, "local-ai.DEMO"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v2, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 629
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 630
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->serviceStopped()V

    .line 631
    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->getAuto()Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    move-result-object v2

    const-string v4, "\u6a21\u578b\u81ea\u68c0\u4e2d\uff0c\u65e0\u4eba\u503c\u5b88\u6a21\u5f0f\u5df2\u5173\u95ed"

    invoke-virtual {v2, v4}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pause(Ljava/lang/String;)V

    .line 633
    :cond_6
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsAccess;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsAccess;

    move-object v4, v0

    check-cast v4, Landroid/content/Context;

    invoke-static {v2, v4, v1, v3, v1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsAccess;->grantToGame$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsAccess;Landroid/content/Context;Ljava/lang/String;ILjava/lang/Object;)V

    .line 636
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_7

    const-string v2, "\u6b63\u5728\u52a0\u8f7d\u672c\u5730\u6a21\u578b\u81ea\u68c0\u2026"

    goto :goto_3

    :cond_7
    const-string v2, "\u7b49\u5f85\u6e38\u620f\u8fde\u63a5\uff0c\u8bf7\u5148\u5f00\u542f\u52a9\u624b\u518d\u8fdb\u5165\u724c\u5c40"

    :goto_3
    invoke-direct {v0, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->reset(Ljava/lang/String;)V

    .line 637
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->demoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 638
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    new-instance v15, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;

    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->epoch:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->revision:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v6

    const/16 v17, 0xf4

    const/16 v18, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x5

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const-wide/16 v19, 0x0

    move-object v3, v15

    move-object v1, v15

    move-wide/from16 v15, v19

    invoke-direct/range {v3 .. v18}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;-><init>(JJJI[BLjava/lang/String;JJILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 640
    :cond_8
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, v0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->client:Ljava/net/Socket;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_4

    :cond_9
    const/4 v1, 0x0

    :goto_4
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_5
    const/4 v0, 0x1

    return v0

    :cond_a
    :goto_6
    return v3
.end method
