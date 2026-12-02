.class final Lcom/yefeng/majmax/hookprobe/TimedGameExit;
.super Ljava/lang/Object;
.source "TimedGameExit.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketGate;,
        Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketVerifier;
    }
.end annotation


# static fields
.field private static final ENDPOINT_URI:Landroid/net/Uri;

.field private static final FINISH_GRACE_MS:J = 0x15eL

.field private static final GATE:Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketGate;

.field private static final MAIN:Landroid/os/Handler;

.field private static exitStarted:Z

.field private static tracker:Lcom/yefeng/majmax/hookprobe/TimedGameExit;


# instance fields
.field private final activities:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private final app:Landroid/app/Application;

.field private final finishing:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 25
    const-string v0, "content://com.yefeng.majmax.hookprobe.ai/capture"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->ENDPOINT_URI:Landroid/net/Uri;

    .line 27
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->MAIN:Landroid/os/Handler;

    .line 28
    new-instance v0, Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketGate;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketGate;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->GATE:Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketGate;

    return-void
.end method

.method private constructor <init>(Landroid/app/Application;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->activities:Ljava/util/Set;

    .line 35
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->finishing:Ljava/util/Set;

    .line 37
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->app:Landroid/app/Application;

    return-void
.end method

.method private static exitOnMain(Landroid/app/Application;)V
    .locals 3

    .line 104
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->registerOnMain(Landroid/app/Application;)V

    .line 105
    sget-boolean p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->exitStarted:Z

    if-eqz p0, :cond_0

    return-void

    :cond_0
    const/4 p0, 0x1

    .line 106
    sput-boolean p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->exitStarted:Z

    .line 108
    sget-object p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda3;-><init>()V

    const-wide/16 v1, 0x15e

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 109
    sget-object p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->tracker:Lcom/yefeng/majmax/hookprobe/TimedGameExit;

    if-eqz p0, :cond_2

    .line 110
    new-instance p0, Ljava/util/ArrayList;

    sget-object v0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->tracker:Lcom/yefeng/majmax/hookprobe/TimedGameExit;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->activities:Ljava/util/Set;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->tracker:Lcom/yefeng/majmax/hookprobe/TimedGameExit;

    invoke-direct {v1, v0}, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->finishActivity(Landroid/app/Activity;)V

    goto :goto_0

    .line 111
    :cond_1
    sget-object p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->tracker:Lcom/yefeng/majmax/hookprobe/TimedGameExit;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->finishOwnTasks()V

    :cond_2
    return-void
.end method

.method private finishActivity(Landroid/app/Activity;)V
    .locals 2

    .line 123
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v1, 0x80

    .line 124
    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 127
    :catch_0
    :cond_0
    :try_start_1
    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->finishing:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 129
    invoke-virtual {p1}, Landroid/app/Activity;->isTaskRoot()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Landroid/app/Activity;->finishAndRemoveTask()V

    goto :goto_0

    .line 130
    :cond_1
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_2
    :goto_0
    return-void
.end method

.method private finishOwnTasks()V
    .locals 5

    .line 138
    :try_start_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->app:Landroid/app/Application;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 139
    instance-of v1, v0, Landroid/app/ActivityManager;

    if-nez v1, :cond_0

    return-void

    .line 140
    :cond_0
    check-cast v0, Landroid/app/ActivityManager;

    invoke-virtual {v0}, Landroid/app/ActivityManager;->getAppTasks()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    if-nez v0, :cond_1

    return-void

    .line 143
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$AppTask;

    .line 145
    :try_start_1
    invoke-virtual {v1}, Landroid/app/ActivityManager$AppTask;->getTaskInfo()Landroid/app/ActivityManager$RecentTaskInfo;

    move-result-object v2

    if-nez v2, :cond_3

    const/4 v3, 0x0

    goto :goto_1

    .line 146
    :cond_3
    iget-object v3, v2, Landroid/app/ActivityManager$RecentTaskInfo;->baseActivity:Landroid/content/ComponentName;

    :goto_1
    if-nez v3, :cond_4

    if-eqz v2, :cond_4

    .line 147
    iget-object v4, v2, Landroid/app/ActivityManager$RecentTaskInfo;->baseIntent:Landroid/content/Intent;

    if-eqz v4, :cond_4

    iget-object v2, v2, Landroid/app/ActivityManager$RecentTaskInfo;->baseIntent:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    :cond_4
    if-eqz v3, :cond_2

    .line 150
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->app:Landroid/app/Application;

    invoke-virtual {v2}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Landroid/app/ActivityManager$AppTask;->finishAndRemoveTask()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_1
    :cond_5
    return-void
.end method

.method static synthetic lambda$exitOnMain$4()V
    .locals 1

    .line 108
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method static synthetic lambda$register$0(Landroid/app/Application;)V
    .locals 0

    .line 42
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->registerOnMain(Landroid/app/Application;)V

    return-void
.end method

.method static synthetic lambda$request$1(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    .line 61
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 62
    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object p1, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->ENDPOINT_URI:Landroid/net/Uri;

    const-string v1, "timedExitAck"

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v1, v2, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 65
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v0, "exit"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$request$2(Landroid/app/Application;)V
    .locals 0

    .line 73
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->exitOnMain(Landroid/app/Application;)V

    return-void
.end method

.method static synthetic lambda$request$3(Ljava/lang/Runnable;Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    .line 68
    :try_start_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 70
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->stopForTimedExit()V

    .line 71
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 72
    instance-of p1, p0, Landroid/app/Application;

    if-eqz p1, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/app/Application;

    .line 73
    :cond_0
    sget-object p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->MAIN:Landroid/os/Handler;

    new-instance p1, Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda4;

    invoke-direct {p1, v0}, Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda4;-><init>(Landroid/app/Application;)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_0
    move-exception p0

    .line 70
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->stopForTimedExit()V

    .line 71
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 72
    instance-of v1, p1, Landroid/app/Application;

    if-eqz v1, :cond_1

    move-object v0, p1

    check-cast v0, Landroid/app/Application;

    .line 73
    :cond_1
    sget-object p1, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda4;-><init>(Landroid/app/Application;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 74
    throw p0
.end method

.method static register(Landroid/app/Application;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 41
    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_1

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->registerOnMain(Landroid/app/Application;)V

    goto :goto_0

    .line 42
    :cond_1
    sget-object v0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda2;-><init>(Landroid/app/Application;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method private static registerOnMain(Landroid/app/Application;)V
    .locals 1

    if-eqz p0, :cond_1

    .line 46
    sget-object v0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->tracker:Lcom/yefeng/majmax/hookprobe/TimedGameExit;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 47
    :cond_0
    new-instance v0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/TimedGameExit;-><init>(Landroid/app/Application;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->tracker:Lcom/yefeng/majmax/hookprobe/TimedGameExit;

    .line 48
    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 50
    sget-boolean p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->exitStarted:Z

    if-eqz p0, :cond_1

    sget-object p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->tracker:Lcom/yefeng/majmax/hookprobe/TimedGameExit;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->finishOwnTasks()V

    :cond_1
    :goto_0
    return-void
.end method

.method static request(Landroid/content/Context;Landroid/os/Bundle;Ljava/lang/Runnable;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move-object p1, v0

    goto :goto_0

    .line 57
    :cond_0
    :try_start_0
    const-string v1, "timedExitId"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 58
    :goto_0
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_1

    check-cast p1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p1

    .line 60
    :catch_0
    :cond_1
    sget-object p1, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->GATE:Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketGate;

    new-instance v1, Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    new-instance v2, Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda1;

    invoke-direct {v2, p2, p0}, Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;Landroid/content/Context;)V

    invoke-virtual {p1, v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketGate;->request(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketVerifier;Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method

.method private track(Landroid/app/Activity;)V
    .locals 2

    .line 116
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->app:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 117
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->activities:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 118
    sget-boolean v0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->exitStarted:Z

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->finishActivity(Landroid/app/Activity;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    .line 155
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->track(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1

    .line 159
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->activities:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 160
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->finishing:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    .line 157
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->track(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    .line 156
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->track(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method
