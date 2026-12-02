.class final Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;
.super Landroid/view/View;
.source "GameTopUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/GameTopUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "HandleView"
.end annotation


# static fields
.field static final TOUCH_DP:I = 0x50

.field static final TOUCH_WIDTH_DP:I = 0x30

.field static final VISIBLE_DP:I = 0x40

.field static final WIDTH_DP:I = 0x10


# instance fields
.field private final body:Landroid/graphics/drawable/GradientDrawable;

.field private final chevron:Landroid/graphics/Path;

.field private concealed:Z

.field private left:Z

.field private final paint:Landroid/graphics/Paint;

.field private stateColor:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 404
    invoke-direct {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;-><init>(Landroid/content/Context;Z)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Z)V
    .locals 3

    .line 406
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 400
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->paint:Landroid/graphics/Paint;

    .line 401
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->chevron:Landroid/graphics/Path;

    const v0, -0x1d56c5

    .line 402
    iput v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->stateColor:I

    .line 407
    iput-boolean p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->left:Z

    const p2, -0xcfd5c0

    const v0, -0x899ab1

    const/high16 v2, 0x41200000    # 10.0f

    .line 408
    invoke-static {p1, v2, p2, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->round(Landroid/content/Context;FIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->body:Landroid/graphics/drawable/GradientDrawable;

    .line 410
    invoke-virtual {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->setClickable(Z)V

    .line 411
    invoke-virtual {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->setFocusable(Z)V

    .line 412
    new-instance p2, Landroid/graphics/Rect;

    const/high16 v0, 0x42400000    # 48.0f

    .line 413
    invoke-static {p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x42a00000    # 80.0f

    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->dp(Landroid/content/Context;F)I

    move-result p1

    const/4 v1, 0x0

    invoke-direct {p2, v1, v1, v0, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 412
    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->setSystemGestureExclusionRects(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method isConcealed()Z
    .locals 0

    .line 435
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->concealed:Z

    return p0
.end method

.method isLeft()Z
    .locals 0

    .line 422
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->left:Z

    return p0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 445
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->concealed:Z

    if-eqz v0, :cond_0

    return-void

    .line 446
    :cond_0
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->getHeight()I

    move-result v1

    if-lez v0, :cond_6

    if-gtz v1, :cond_1

    goto/16 :goto_4

    .line 448
    :cond_1
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 449
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x42800000    # 64.0f

    invoke-static {v3, v4}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    sub-int/2addr v1, v3

    .line 450
    div-int/lit8 v1, v1, 0x2

    .line 451
    iget-boolean v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->left:Z

    if-eqz v4, :cond_2

    const/4 v4, 0x0

    goto :goto_0

    :cond_2
    sub-int v4, v0, v2

    .line 452
    :goto_0
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v5, v6}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 453
    iget-object v7, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->body:Landroid/graphics/drawable/GradientDrawable;

    iget-boolean v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->left:Z

    if-eqz v8, :cond_3

    neg-int v9, v5

    goto :goto_1

    :cond_3
    move v9, v4

    :goto_1
    if-eqz v8, :cond_4

    move v0, v2

    goto :goto_2

    :cond_4
    add-int/2addr v0, v5

    :goto_2
    add-int v5, v1, v3

    invoke-virtual {v7, v9, v1, v0, v5}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 455
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->body:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    int-to-float v0, v4

    int-to-float v2, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    add-float/2addr v0, v2

    int-to-float v1, v1

    int-to-float v2, v3

    div-float/2addr v2, v4

    add-float/2addr v1, v2

    .line 458
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 459
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->paint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->stateColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 460
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v6}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v1, v2

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {v3, v5}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 461
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    .line 462
    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->left:Z

    if-eqz v3, :cond_5

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_5
    const/high16 v3, -0x40800000    # -1.0f

    .line 463
    :goto_3
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x41100000    # 9.0f

    invoke-static {v5, v6}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v1, v5

    .line 464
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->chevron:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V

    .line 465
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->chevron:Landroid/graphics/Path;

    mul-float/2addr v3, v2

    div-float/2addr v3, v4

    sub-float v4, v0, v3

    sub-float v6, v1, v2

    invoke-virtual {v5, v4, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 466
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->chevron:Landroid/graphics/Path;

    add-float/2addr v0, v3

    invoke-virtual {v5, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 467
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->chevron:Landroid/graphics/Path;

    add-float/2addr v1, v2

    invoke-virtual {v0, v4, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 468
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 469
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x3fe66666    # 1.8f

    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 470
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 471
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 472
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->paint:Landroid/graphics/Paint;

    const v1, -0x952cb

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 473
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->chevron:Landroid/graphics/Path;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_6
    :goto_4
    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 438
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x42400000    # 48.0f

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->resolveSize(II)I

    move-result p1

    .line 439
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x42a00000    # 80.0f

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->resolveSize(II)I

    move-result p2

    .line 438
    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->setMeasuredDimension(II)V

    return-void
.end method

.method setConcealed(Z)V
    .locals 1

    .line 431
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->concealed:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 432
    :cond_0
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->concealed:Z

    .line 433
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->invalidate()V

    return-void
.end method

.method setLeftEdge(Z)V
    .locals 1

    .line 424
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->left:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 425
    :cond_0
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->left:Z

    .line 426
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->invalidate()V

    return-void
.end method

.method public setPressed(Z)V
    .locals 0

    .line 477
    invoke-super {p0, p1}, Landroid/view/View;->setPressed(Z)V

    if-eqz p1, :cond_0

    const p1, 0x3f333333    # 0.7f

    goto :goto_0

    :cond_0
    const/high16 p1, 0x3f800000    # 1.0f

    .line 478
    :goto_0
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->setAlpha(F)V

    return-void
.end method

.method setStateColor(I)V
    .locals 1

    .line 417
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->stateColor:I

    if-ne v0, p1, :cond_0

    return-void

    .line 418
    :cond_0
    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->stateColor:I

    .line 419
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->invalidate()V

    return-void
.end method

.method stateColor()I
    .locals 0

    .line 421
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->stateColor:I

    return p0
.end method
