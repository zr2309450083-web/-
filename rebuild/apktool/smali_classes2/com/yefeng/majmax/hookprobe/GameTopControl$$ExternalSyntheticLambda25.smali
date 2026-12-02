.class public final synthetic Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/util/function/Consumer;

.field public final synthetic f$4:Landroid/os/Bundle;


# direct methods
.method public synthetic constructor <init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Ljava/util/concurrent/atomic/AtomicBoolean;ILjava/util/function/Consumer;Landroid/os/Bundle;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda25;->f$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda25;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput p3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda25;->f$2:I

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda25;->f$3:Ljava/util/function/Consumer;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda25;->f$4:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda25;->f$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda25;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda25;->f$2:I

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda25;->f$3:Ljava/util/function/Consumer;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda25;->f$4:Landroid/os/Bundle;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->$r8$lambda$jK1j2CaYM37_stT5qOoHmavlSgw(Lcom/yefeng/majmax/hookprobe/GameTopControl;Ljava/util/concurrent/atomic/AtomicBoolean;ILjava/util/function/Consumer;Landroid/os/Bundle;)V

    return-void
.end method
