.class public final Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;
.super Landroid/app/Activity;
.source "GameTopControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/GameTopControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AssistLaunchActivity"
.end annotation


# instance fields
.field private authorized:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 4013
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private fromGame()Z
    .locals 1

    const/4 v0, 0x1

    .line 4055
    :try_start_0
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;->getReferrer()Landroid/net/Uri;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 4056
    invoke-virtual {p0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameClients;->supports(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :catch_0
    :cond_1
    :goto_0
    return v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 4016
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 4017
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 4018
    :cond_0
    const-string v0, "majmax.assist.token"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 4019
    :goto_0
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->consumeToken(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;->fromGame()Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 p1, 0x1

    .line 4024
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;->authorized:Z

    return-void

    .line 4021
    :cond_2
    :goto_1
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;->finish()V

    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 4028
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 4029
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;->authorized:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 4030
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;->authorized:Z

    .line 4036
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->startFromForeground(Landroid/content/Context;)Ljava/lang/String;

    .line 4037
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x1388

    add-long/2addr v0, v2

    .line 4038
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 4039
    new-instance v3, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity$1;

    invoke-direct {v3, p0, v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity$1;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;JLandroid/os/Handler;)V

    .line 4049
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
