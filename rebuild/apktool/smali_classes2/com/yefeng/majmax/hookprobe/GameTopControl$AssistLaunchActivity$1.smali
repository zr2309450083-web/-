.class Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity$1;
.super Ljava/lang/Object;
.source "GameTopControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;

.field final synthetic val$deadline:J

.field final synthetic val$handler:Landroid/os/Handler;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;JLandroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4039
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;

    iput-wide p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity$1;->val$deadline:J

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity$1;->val$handler:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 4041
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->isForegroundReady()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->isStartBlocked()Z

    move-result v0

    if-nez v0, :cond_1

    .line 4042
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity$1;->val$deadline:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    goto :goto_0

    .line 4045
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity$1;->val$handler:Landroid/os/Handler;

    const-wide/16 v1, 0x64

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 4043
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;->finish()V

    :goto_1
    return-void
.end method
