.class Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;
.super Ljava/lang/Object;
.source "GameTopUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->slideTo(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

.field final synthetic val$delta:F

.field final synthetic val$duration:J

.field final synthetic val$from:F

.field final synthetic val$start:J

.field final synthetic val$target:F

.field final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;IJJFFF)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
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

    .line 631
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    iput p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->val$token:I

    iput-wide p3, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->val$start:J

    iput-wide p5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->val$duration:J

    iput p7, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->val$target:F

    iput p8, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->val$from:F

    iput p9, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->val$delta:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 633
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->val$token:I

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->-$$Nest$fgetframe(Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;)I

    move-result v1

    if-eq v0, v1, :cond_0

    return-void

    .line 634
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->val$start:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->val$duration:J

    long-to-float v1, v1

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    if-gez v1, :cond_2

    .line 635
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 641
    :cond_1
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->val$from:F

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->val$delta:F

    sget-object v4, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->EASE_STANDARD:[F

    invoke-static {v4, v0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->ease([FF)F

    move-result v0

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->-$$Nest$fputposition(Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;F)V

    .line 642
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->invalidate()V

    .line 643
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    invoke-virtual {v0, p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void

    .line 636
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->-$$Nest$fputsliding(Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;Z)V

    .line 637
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->val$target:F

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->-$$Nest$fputposition(Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;F)V

    .line 638
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->invalidate()V

    return-void
.end method
