.class final Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;
.super Landroid/view/View;
.source "GameTopUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/GameTopUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "StatusDot"
.end annotation


# instance fields
.field private final box:I

.field private final core:Landroid/graphics/Paint;

.field private final halo:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 499
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 494
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->halo:Landroid/graphics/Paint;

    .line 495
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->core:Landroid/graphics/Paint;

    const/high16 v0, 0x41900000    # 18.0f

    .line 500
    invoke-static {p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->box:I

    const v0, -0x1d56c5

    .line 501
    invoke-virtual {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->setColor(I)V

    .line 502
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, p1, p1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method color()I
    .locals 0

    .line 514
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->core:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/graphics/Paint;->getColor()I

    move-result p0

    return p0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 521
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 522
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_1

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v2, 0x40000000    # 2.0f

    div-float v3, v0, v2

    div-float v4, v1, v2

    .line 526
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    div-float/2addr v0, v2

    const v1, 0x3ee38e39

    mul-float/2addr v1, v0

    .line 528
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->halo:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 529
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->core:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v1, p0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 517
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->box:I

    invoke-static {v0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->resolveSize(II)I

    move-result p1

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->box:I

    invoke-static {v0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->resolveSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->setMeasuredDimension(II)V

    return-void
.end method

.method setColor(I)V
    .locals 2

    .line 506
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->core:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    if-ne v0, p1, :cond_0

    return-void

    .line 507
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->core:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 510
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->halo:Landroid/graphics/Paint;

    const v1, 0x3e3851ec    # 0.18f

    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->withAlpha(IF)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 511
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->invalidate()V

    return-void
.end method
