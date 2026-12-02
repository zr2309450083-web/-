.class final Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;
.super Landroid/view/View;
.source "GameTopUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/GameTopUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Switch"
.end annotation


# instance fields
.field private busy:Z

.field private frame:I

.field private final margin:I

.field private on:Z

.field private final padH:I

.field private final paint:Landroid/graphics/Paint;

.field private position:F

.field private sliding:Z

.field private final thumbSize:I

.field private final track:Landroid/graphics/RectF;

.field private final trackHeight:I

.field private final trackOff:Landroid/graphics/drawable/GradientDrawable;

.field private final trackOn:Landroid/graphics/drawable/GradientDrawable;

.field private final trackWidth:I


# direct methods
.method static bridge synthetic -$$Nest$fgetframe(Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;)I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->frame:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputposition(Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;F)V
    .locals 0

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->position:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsliding(Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->sliding:Z

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 568
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 550
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->paint:Landroid/graphics/Paint;

    .line 551
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->track:Landroid/graphics/RectF;

    const/high16 v0, 0x42500000    # 52.0f

    .line 569
    invoke-static {p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->trackWidth:I

    const/high16 v1, 0x42000000    # 32.0f

    .line 570
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v1

    iput v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->trackHeight:I

    const/high16 v1, 0x41c00000    # 24.0f

    .line 571
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v1

    iput v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->thumbSize:I

    const/high16 v1, 0x40800000    # 4.0f

    .line 572
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v1

    iput v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->margin:I

    const/high16 v1, 0x41000000    # 8.0f

    .line 573
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v1

    iput v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->padH:I

    const v2, -0x132d59

    const v3, -0x19396b

    const/high16 v4, 0x41800000    # 16.0f

    .line 574
    invoke-static {p1, v4, v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->gradient(Landroid/content/Context;FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->trackOn:Landroid/graphics/drawable/GradientDrawable;

    const v2, -0xb5bcac

    .line 576
    invoke-static {p1, v4, v2}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->solid(Landroid/content/Context;FI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->trackOff:Landroid/graphics/drawable/GradientDrawable;

    .line 577
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    const/high16 v1, 0x42400000    # 48.0f

    .line 578
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result p1

    invoke-direct {v2, v0, p1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 577
    invoke-virtual {p0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 579
    const-string p1, "\u5f00\u5173"

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private slideTo(F)V
    .locals 12

    .line 625
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->frame:I

    const/4 v1, 0x1

    add-int/lit8 v4, v0, 0x1

    iput v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->frame:I

    .line 626
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->sliding:Z

    .line 627
    iget v10, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->position:F

    sub-float v11, p1, v10

    .line 629
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    const-wide/16 v0, 0x1

    const-wide/16 v2, 0xb4

    .line 630
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    .line 631
    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;

    move-object v2, v0

    move-object v3, p0

    move v9, p1

    invoke-direct/range {v2 .. v11}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch$1;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;IJJFFF)V

    invoke-virtual {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method isOn()Z
    .locals 0

    .line 614
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->on:Z

    return p0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 649
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 650
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 651
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_2

    cmpg-float v3, v1, v2

    if-gtz v3, :cond_0

    goto/16 :goto_1

    .line 653
    :cond_0
    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->trackWidth:I

    int-to-float v4, v3

    sub-float/2addr v0, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v0, v4

    .line 654
    iget v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->trackHeight:I

    int-to-float v6, v5

    sub-float/2addr v1, v6

    div-float/2addr v1, v4

    .line 655
    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->track:Landroid/graphics/RectF;

    int-to-float v3, v3

    add-float/2addr v3, v0

    int-to-float v5, v5

    add-float/2addr v5, v1

    invoke-virtual {v6, v0, v1, v3, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 656
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->on:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->trackOn:Landroid/graphics/drawable/GradientDrawable;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->trackOff:Landroid/graphics/drawable/GradientDrawable;

    .line 657
    :goto_0
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->track:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    float-to-int v1, v1

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->track:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    float-to-int v3, v3

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->track:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    float-to-int v5, v5

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->track:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    float-to-int v6, v6

    invoke-virtual {v0, v1, v3, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 659
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 661
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->thumbSize:I

    int-to-float v1, v0

    div-float/2addr v1, v4

    .line 662
    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->trackWidth:I

    iget v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->margin:I

    mul-int/lit8 v5, v5, 0x2

    sub-int/2addr v3, v5

    sub-int/2addr v3, v0

    int-to-float v0, v3

    .line 663
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->track:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->margin:I

    int-to-float v5, v5

    add-float/2addr v3, v5

    add-float/2addr v3, v1

    iget v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->position:F

    mul-float/2addr v0, v5

    add-float/2addr v3, v0

    .line 664
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->track:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    .line 665
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 666
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->paint:Landroid/graphics/Paint;

    const/16 v6, -0x714

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 667
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v4}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    .line 668
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->getContext()Landroid/content/Context;

    move-result-object v7

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v7, v8}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    const/high16 v9, 0x59000000

    .line 667
    invoke-virtual {v5, v6, v2, v7, v9}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 669
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 670
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 671
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->busy:Z

    if-eqz v0, :cond_2

    .line 672
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 673
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->pxFloat(Landroid/content/Context;F)F

    move-result v1

    invoke-static {v8, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 674
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->paint:Landroid/graphics/Paint;

    const v1, -0x173867

    const v2, 0x3f0ccccd    # 0.55f

    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->withAlpha(IF)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 675
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->track:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v1, v4

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->track:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v2, v4

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 676
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->paint:Landroid/graphics/Paint;

    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :cond_2
    :goto_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 6

    .line 583
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 584
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->trackWidth:I

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->padH:I

    mul-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 585
    iget v3, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v3, :cond_0

    iget v3, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_0

    :cond_0
    move v3, v2

    .line 584
    :goto_0
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 586
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x42400000    # 48.0f

    invoke-static {v3, v4}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v3

    iget v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->trackHeight:I

    if-eqz v0, :cond_1

    .line 587
    iget v5, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez v5, :cond_1

    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_1
    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 586
    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 588
    invoke-static {v1, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->resolveSize(II)I

    move-result p1

    invoke-static {v0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->resolveSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setMeasuredDimension(II)V

    return-void
.end method

.method position()F
    .locals 0

    .line 617
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->position:F

    return p0
.end method

.method setBusy(Z)V
    .locals 1

    .line 609
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->busy:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 610
    :cond_0
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->busy:Z

    if-eqz p1, :cond_1

    const p1, 0x3f0ccccd    # 0.55f

    goto :goto_0

    :cond_1
    const/high16 p1, 0x3f800000    # 1.0f

    .line 611
    :goto_0
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setAlpha(F)V

    return-void
.end method

.method setOn(ZZ)V
    .locals 4

    .line 592
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->on:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, p1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 593
    :goto_0
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->on:Z

    if-eqz p1, :cond_1

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-eqz v0, :cond_4

    .line 596
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->sliding:Z

    if-nez v0, :cond_2

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->position:F

    cmpl-float v3, v3, p1

    if-eqz v3, :cond_3

    :cond_2
    if-eqz p2, :cond_4

    if-eqz v0, :cond_4

    .line 597
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    return-void

    :cond_4
    if-eqz p2, :cond_6

    .line 598
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->canAnimate(Landroid/view/View;)Z

    move-result p2

    if-nez p2, :cond_5

    goto :goto_2

    .line 605
    :cond_5
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->slideTo(F)V

    return-void

    .line 599
    :cond_6
    :goto_2
    iget p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->frame:I

    add-int/2addr p2, v1

    iput p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->frame:I

    .line 600
    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->sliding:Z

    .line 601
    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->position:F

    .line 602
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->invalidate()V

    return-void
.end method
