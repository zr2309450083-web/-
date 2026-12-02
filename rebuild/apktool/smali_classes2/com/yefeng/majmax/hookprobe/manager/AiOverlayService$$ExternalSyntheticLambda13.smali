.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$1:Landroid/os/Handler;

.field public final synthetic f$2:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

.field public final synthetic f$3:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/os/Handler;Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda13;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda13;->f$1:Landroid/os/Handler;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda13;->f$2:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda13;->f$3:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda13;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda13;->f$1:Landroid/os/Handler;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda13;->f$2:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda13;->f$3:Landroid/content/Context;

    invoke-static {v0, v1, v2, p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->$r8$lambda$kq7mRFhfWIoklrwKEQ0X5yEodQY(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/os/Handler;Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;Landroid/content/Context;)V

    return-void
.end method
