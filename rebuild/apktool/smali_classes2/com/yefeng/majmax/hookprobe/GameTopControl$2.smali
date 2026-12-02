.class Lcom/yefeng/majmax/hookprobe/GameTopControl$2;
.super Ljava/lang/Object;
.source "GameTopControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/GameTopControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 277
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$2;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 279
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$2;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fputtimedLockTickScheduled(Lcom/yefeng/majmax/hookprobe/GameTopControl;Z)V

    .line 280
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$2;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mshouldTickTimedLock(Lcom/yefeng/majmax/hookprobe/GameTopControl;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 281
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$2;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mpaintTimedLockStatus(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    .line 282
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$2;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mupdateTimedLockTicker(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    return-void
.end method
