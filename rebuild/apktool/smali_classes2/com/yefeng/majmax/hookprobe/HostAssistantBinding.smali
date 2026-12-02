.class final Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;
.super Ljava/lang/Object;
.source "HostAssistantBinding.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# static fields
.field private static final MANAGER:Ljava/lang/String; = "com.yefeng.majmax.hookprobe"

.field private static volatile instance:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

.field private static volatile timedExitStopped:Z


# instance fields
.field private final app:Landroid/app/Application;

.field private backgroundReleased:Z

.field private final bridge:Ljava/lang/Runnable;

.field private bridgeAttempted:Z

.field private connection:Landroid/content/ServiceConnection;

.field private failures:I

.field private final main:Landroid/os/Handler;

.field private final release:Ljava/lang/Runnable;

.field private remote:Landroid/os/Messenger;

.field private replies:Landroid/os/Messenger;

.field private resumed:Landroid/app/Activity;

.field private final retry:Ljava/lang/Runnable;

.field private final session:Ljava/lang/String;

.field private stopped:Z

.field private final timeout:Ljava/lang/Runnable;

.field private final visible:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$84l0n_BqHkV8k-25N7unjlgRk4Q(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->lambda$new$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$8cf-mXfD1-VKgd0pbH1QZWWVM6c(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->bind()V

    return-void
.end method

.method public static synthetic $r8$lambda$9BaOOSRIthdq6KDmlpg503y92JE(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->stopOnMain()V

    return-void
.end method

.method public static synthetic $r8$lambda$K3FDeuGmUrGuUB_6n2K8GDDhVA8(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->lambda$new$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$NwcggX9C8cieR6v8Vak1CH-Y6zs(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failed()V

    return-void
.end method

.method public static synthetic $r8$lambda$sd98sqjWmvIb4jc1hP0NYPKnSKM(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;Landroid/content/ServiceConnection;Landroid/os/Message;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->lambda$bind$3(Landroid/content/ServiceConnection;Landroid/os/Message;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetconnection(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)Landroid/content/ServiceConnection;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->connection:Landroid/content/ServiceConnection;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetremote(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)Landroid/os/Messenger;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->remote:Landroid/os/Messenger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetreplies(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)Landroid/os/Messenger;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->replies:Landroid/os/Messenger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsession(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->session:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstopped(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->stopped:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputremote(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;Landroid/os/Messenger;)V
    .locals 0

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->remote:Landroid/os/Messenger;

    return-void
.end method

.method static bridge synthetic -$$Nest$mfailed(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failed()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtrace(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->trace(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgettimedExitStopped()Z
    .locals 1

    sget-boolean v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->timedExitStopped:Z

    return v0
.end method

.method constructor <init>(Landroid/app/Application;)V
    .locals 2

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->main:Landroid/os/Handler;

    .line 57
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->session:Ljava/lang/String;

    .line 58
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->visible:Ljava/util/Set;

    .line 63
    new-instance v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda0;-><init>(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->retry:Ljava/lang/Runnable;

    .line 64
    new-instance v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda1;-><init>(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->timeout:Ljava/lang/Runnable;

    .line 65
    new-instance v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda2;-><init>(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->release:Ljava/lang/Runnable;

    .line 75
    new-instance v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda3;-><init>(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->bridge:Ljava/lang/Runnable;

    .line 87
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->app:Landroid/app/Application;

    .line 88
    sput-object p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->instance:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    return-void
.end method

.method private bind()V
    .locals 7

    .line 94
    sget-boolean v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->timedExitStopped:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->stopped:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->visible:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->connection:Landroid/content/ServiceConnection;

    if-nez v0, :cond_2

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failures:I

    const/4 v1, 0x5

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 95
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "attempt="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failures:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HOST_BIND_ATTEMPT"

    invoke-direct {p0, v1, v0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->trace(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    new-instance v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;-><init>(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V

    .line 110
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->connection:Landroid/content/ServiceConnection;

    .line 111
    new-instance v1, Landroid/os/Messenger;

    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    new-instance v5, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda6;

    invoke-direct {v5, p0, v0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda6;-><init>(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;Landroid/content/ServiceConnection;)V

    invoke-direct {v3, v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    invoke-direct {v1, v3}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    .line 120
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->replies:Landroid/os/Messenger;

    .line 122
    :try_start_0
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->app:Landroid/app/Application;

    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    new-instance v4, Landroid/content/ComponentName;

    const-string v5, "com.yefeng.majmax.hookprobe"

    const-string v6, "com.yefeng.majmax.hookprobe.manager.HostBindingService"

    invoke-direct {v4, v5, v6}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v1, v3, v0, v2}, Landroid/app/Application;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    .line 124
    const-string v1, "HOST_BIND_ACCEPTED"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->trace(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_1

    .line 125
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failed()V

    return-void

    .line 126
    :cond_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->timeout:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 127
    const-string v1, "HOST_BIND_FAILED"

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->trace(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failed()V

    :cond_2
    :goto_0
    return-void
.end method

.method private failed()V
    .locals 6

    .line 130
    sget-boolean v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->timedExitStopped:Z

    if-eqz v0, :cond_0

    return-void

    .line 131
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "timeout_or_disconnect attempt="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failures:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HOST_BIND_FAILED"

    invoke-direct {p0, v1, v0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->trace(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->unbind()V

    .line 133
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failures:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failures:I

    .line 134
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->stopped:Z

    if-nez v1, :cond_1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->bridgeAttempted:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->bridge:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 135
    :cond_1
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->stopped:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->visible:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failures:I

    const/4 v1, 0x5

    if-ge v0, v1, :cond_2

    .line 136
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->retry:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    add-int/lit8 v0, v0, -0x1

    shl-long/2addr v2, v0

    const-wide/16 v4, 0x1f40

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method

.method private synthetic lambda$bind$3(Landroid/content/ServiceConnection;Landroid/os/Message;)Z
    .locals 4

    .line 112
    sget-boolean v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->timedExitStopped:Z

    const/4 v1, 0x1

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->stopped:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->connection:Landroid/content/ServiceConnection;

    if-eq v0, p1, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    :try_start_0
    iget p1, p2, Landroid/os/Message;->sendingUid:I

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->app:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v2, "com.yefeng.majmax.hookprobe"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    if-eq p1, v0, :cond_1

    return v1

    .line 115
    :cond_1
    iget p1, p2, Landroid/os/Message;->what:I

    if-ne p1, v1, :cond_2

    const-string p1, "HOST_BIND_ACK"

    const-string p2, "ready"

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->trace(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->timeout:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput v3, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failures:I

    goto :goto_0

    .line 116
    :cond_2
    iget p1, p2, Landroid/os/Message;->what:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->stopped:Z

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->unbind()V

    goto :goto_0

    .line 117
    :cond_3
    iget p1, p2, Landroid/os/Message;->what:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_4

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failed()V

    :catch_0
    :cond_4
    :goto_0
    return v1
.end method

.method static synthetic lambda$managerAvailable$0(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V
    .locals 2

    .line 47
    sget-boolean v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->timedExitStopped:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->stopped:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failures:I

    const/4 v1, 0x5

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failures:I

    .line 49
    const-string v0, "HOST_BIND_RECOVERED"

    const-string v1, "provider_became_available"

    invoke-direct {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->trace(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->bind()V

    :cond_0
    return-void
.end method

.method private synthetic lambda$new$1()V
    .locals 1

    const/4 v0, 0x1

    .line 66
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->backgroundReleased:Z

    .line 67
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->unbind()V

    return-void
.end method

.method private synthetic lambda$new$2()V
    .locals 5

    .line 76
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->resumed:Landroid/app/Activity;

    .line 77
    sget-boolean v1, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->timedExitStopped:Z

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->stopped:Z

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->bridgeAttempted:Z

    if-nez v1, :cond_1

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failures:I

    const/4 v2, 0x2

    if-lt v1, v2, :cond_1

    if-eqz v0, :cond_1

    .line 78
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 79
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->bridgeAttempted:Z

    .line 81
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.yefeng.majmax.hookprobe"

    const-string v4, "com.yefeng.majmax.hookprobe.manager.HostWakeActivity"

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v1

    const/16 v2, 0x4d48

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 83
    const-string v0, "HOST_WAKE_REQUESTED"

    const-string v1, "foreground_bind_failed"

    invoke-direct {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->trace(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 84
    const-string v1, "HOST_WAKE_FAILED"

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->trace(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static managerAvailable()V
    .locals 3

    .line 44
    sget-object v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->instance:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    if-nez v0, :cond_0

    return-void

    .line 46
    :cond_0
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->main:Landroid/os/Handler;

    new-instance v2, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda5;-><init>(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static register(Landroid/app/Application;)V
    .locals 1

    .line 19
    sget-boolean v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->timedExitStopped:Z

    if-nez v0, :cond_1

    sget-object v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->instance:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;-><init>(Landroid/app/Application;)V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static stopForTimedExit()V
    .locals 3

    const/4 v0, 0x1

    .line 25
    sput-boolean v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->timedExitStopped:Z

    .line 26
    sget-object v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->instance:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    if-nez v0, :cond_0

    return-void

    .line 28
    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_1

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->stopOnMain()V

    goto :goto_0

    .line 29
    :cond_1
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->main:Landroid/os/Handler;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda4;-><init>(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method private stopOnMain()V
    .locals 2

    const/4 v0, 0x1

    .line 33
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->stopped:Z

    .line 34
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->release:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 35
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->unbind()V

    .line 36
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->visible:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->resumed:Landroid/app/Activity;

    .line 38
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->app:Landroid/app/Application;

    invoke-virtual {v1, p0}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 39
    sget-object v1, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->instance:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    if-ne v1, p0, :cond_0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->instance:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    :cond_0
    return-void
.end method

.method private trace(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 91
    const-string p0, "reason"

    filled-new-array {p0, p2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->fields([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p2, "INFO"

    const-string v0, "hook.binding"

    invoke-static {p2, v0, p1, p0}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method private unbind()V
    .locals 3

    .line 139
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->retry:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->bridge:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 140
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->remote:Landroid/os/Messenger;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    .line 141
    invoke-static {v1, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->replies:Landroid/os/Messenger;

    iput-object v2, v0, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    .line 142
    :try_start_0
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->remote:Landroid/os/Messenger;

    invoke-virtual {v2, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 143
    :catch_0
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->remote:Landroid/os/Messenger;

    .line 145
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->connection:Landroid/content/ServiceConnection;

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->connection:Landroid/content/ServiceConnection;

    if-eqz v0, :cond_1

    .line 146
    :try_start_1
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->app:Landroid/app/Application;

    invoke-virtual {p0, v0}, Landroid/app/Application;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    .line 161
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->onActivityStopped(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->resumed:Landroid/app/Activity;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->resumed:Landroid/app/Activity;

    .line 166
    :cond_0
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->bridge:Ljava/lang/Runnable;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 2

    .line 149
    sget-boolean v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->timedExitStopped:Z

    if-eqz v0, :cond_0

    return-void

    .line 150
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->backgroundReleased:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failures:I

    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->backgroundReleased:Z

    .line 151
    :cond_1
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->resumed:Landroid/app/Activity;

    .line 152
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->visible:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->release:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->bind()V

    .line 153
    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->stopped:Z

    if-nez p1, :cond_2

    iget p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->failures:I

    const/4 v0, 0x2

    if-lt p1, v0, :cond_2

    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->bridgeAttempted:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->bridge:Ljava/lang/Runnable;

    const-wide/16 v0, 0xfa

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 2

    .line 156
    sget-boolean v0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->timedExitStopped:Z

    if-eqz v0, :cond_0

    return-void

    .line 157
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->resumed:Landroid/app/Activity;

    if-ne v0, p1, :cond_1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->resumed:Landroid/app/Activity;

    .line 158
    :cond_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->visible:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 159
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->visible:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->retry:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->release:Ljava/lang/Runnable;

    const-wide/16 v0, 0x1388

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method
