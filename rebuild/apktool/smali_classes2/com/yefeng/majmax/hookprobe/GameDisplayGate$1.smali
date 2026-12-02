.class Lcom/yefeng/majmax/hookprobe/GameDisplayGate$1;
.super Ljava/lang/Object;
.source "GameDisplayGate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/GameDisplayGate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/GameDisplayGate;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/GameDisplayGate;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 79
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 81
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->-$$Nest$fgetlock(Lcom/yefeng/majmax/hookprobe/GameDisplayGate;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->-$$Nest$fputretryArmed(Lcom/yefeng/majmax/hookprobe/GameDisplayGate;Z)V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->-$$Nest$fgetlastContext(Lcom/yefeng/majmax/hookprobe/GameDisplayGate;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 83
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

    invoke-virtual {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->requestMode(Landroid/content/Context;)V

    :cond_0
    return-void

    :catchall_0
    move-exception p0

    .line 81
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
