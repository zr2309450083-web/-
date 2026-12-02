.class final Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;
.super Landroid/view/View;
.source "GameTopUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/GameTopUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Glyph"
.end annotation


# instance fields
.field private final box:Landroid/graphics/RectF;

.field private final kind:I

.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final sizePx:I

.field private final stroke:F


# direct methods
.method constructor <init>(Landroid/content/Context;IIIF)V
    .locals 1

    .line 242
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 233
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    .line 234
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    .line 235
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->box:Landroid/graphics/RectF;

    .line 243
    iput p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->kind:I

    .line 244
    iput p4, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->sizePx:I

    .line 245
    iput p5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->stroke:F

    .line 246
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 247
    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 248
    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 249
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {p1, p4, p4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 277
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->sizePx:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    .line 278
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->getHeight()I

    move-result v1

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->sizePx:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_7

    cmpg-float v3, v1, v2

    if-gtz v3, :cond_0

    goto/16 :goto_3

    .line 280
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 281
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v0

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->getHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v1

    div-float/2addr v5, v4

    invoke-virtual {p1, v3, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 282
    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->kind:I

    if-eqz v3, :cond_6

    const v2, 0x3f1eb852    # 0.62f

    const/4 v5, 0x1

    const v6, 0x3e4ccccd    # 0.2f

    if-eq v3, v5, :cond_4

    const/4 v7, 0x2

    if-eq v3, v7, :cond_4

    const/4 v5, 0x4

    if-eq v3, v5, :cond_3

    const/4 v2, 0x5

    const/4 v5, 0x6

    if-eq v3, v2, :cond_1

    if-eq v3, v5, :cond_1

    .line 365
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    div-float/2addr v2, v4

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->stroke:F

    sub-float/2addr v2, v3

    div-float v8, v0, v4

    div-float/2addr v1, v4

    .line 368
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 369
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->stroke:F

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 370
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v1, v2, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 371
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 372
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->stroke:F

    const v3, 0x3f666666    # 0.9f

    mul-float/2addr v0, v3

    const v3, 0x3e051eb8    # 0.13f

    mul-float/2addr v3, v2

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v3, v2

    sub-float v3, v1, v3

    .line 373
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v3, v0, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, v2

    sub-float v7, v1, v3

    const v3, 0x3ef5c28f    # 0.48f

    mul-float/2addr v2, v3

    add-float v9, v1, v2

    .line 376
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->stroke:F

    const v3, 0x3fd9999a    # 1.7f

    mul-float/2addr v0, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 377
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 378
    iget-object v10, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    move-object v5, p1

    move v6, v8

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_2

    :cond_1
    div-float v2, v0, v4

    div-float v3, v1, v4

    .line 339
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float/2addr v0, v1

    .line 340
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 341
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->kind:I

    if-ne v1, v5, :cond_2

    .line 342
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    mul-float/2addr v6, v0

    add-float v4, v2, v6

    sub-float v5, v3, v0

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 343
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v4, v0

    sub-float v5, v2, v4

    const v7, 0x3e19999a    # 0.15f

    mul-float/2addr v7, v0

    add-float v8, v3, v7

    invoke-virtual {v1, v5, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 344
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v2, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 345
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    sub-float v5, v2, v6

    add-float/2addr v0, v3

    invoke-virtual {v1, v5, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 346
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    add-float/2addr v4, v2

    sub-float/2addr v3, v7

    invoke-virtual {v0, v4, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 347
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_0

    .line 349
    :cond_2
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    sub-float v4, v3, v0

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 350
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    const v4, 0x3e8f5c29    # 0.28f

    mul-float/2addr v4, v0

    add-float v5, v2, v4

    sub-float v6, v3, v4

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 351
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    add-float v7, v2, v0

    invoke-virtual {v1, v7, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 352
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    add-float v7, v3, v4

    invoke-virtual {v1, v5, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 353
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    add-float v5, v3, v0

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 354
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    sub-float v4, v2, v4

    invoke-virtual {v1, v4, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 355
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    sub-float/2addr v2, v0

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 356
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v4, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 358
    :goto_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 359
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 360
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_2

    .line 324
    :cond_3
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v3, v6

    div-float/2addr v0, v4

    mul-float/2addr v2, v3

    .line 327
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V

    .line 328
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    div-float/2addr v2, v4

    sub-float v6, v0, v2

    div-float/2addr v1, v4

    sub-float v4, v1, v3

    invoke-virtual {v5, v6, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 329
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    add-float/2addr v0, v2

    invoke-virtual {v4, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 330
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    add-float/2addr v1, v3

    invoke-virtual {v0, v6, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 331
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 332
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->stroke:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 333
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_2

    .line 305
    :cond_4
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v3, v6

    div-float/2addr v1, v4

    mul-float/2addr v2, v3

    .line 308
    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v6}, Landroid/graphics/Path;->reset()V

    .line 309
    iget v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->kind:I

    if-ne v6, v5, :cond_5

    .line 310
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    div-float/2addr v0, v4

    sub-float v6, v0, v3

    div-float/2addr v2, v4

    sub-float v4, v1, v2

    invoke-virtual {v5, v6, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 311
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    add-float/2addr v1, v2

    invoke-virtual {v5, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 312
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    add-float/2addr v0, v3

    invoke-virtual {v1, v0, v4}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_1

    .line 314
    :cond_5
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    div-float/2addr v0, v4

    sub-float v6, v0, v3

    div-float/2addr v2, v4

    add-float v4, v1, v2

    invoke-virtual {v5, v6, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 315
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    sub-float/2addr v1, v2

    invoke-virtual {v5, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 316
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    add-float/2addr v0, v3

    invoke-virtual {v1, v0, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 318
    :goto_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 319
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->stroke:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 320
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->path:Landroid/graphics/Path;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_2

    .line 285
    :cond_6
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const v5, 0x3e3851ec    # 0.18f

    mul-float/2addr v5, v3

    sub-float v6, v3, v5

    div-float/2addr v6, v4

    sub-float/2addr v0, v3

    div-float/2addr v0, v4

    sub-float/2addr v1, v3

    div-float/2addr v1, v4

    const v3, 0x3e851eb8    # 0.26f

    mul-float/2addr v3, v6

    .line 291
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 292
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    iget v7, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->stroke:F

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 293
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->box:Landroid/graphics/RectF;

    add-float v7, v0, v6

    add-float v8, v1, v6

    invoke-virtual {v4, v0, v1, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 294
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->box:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 295
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->box:Landroid/graphics/RectF;

    add-float/2addr v6, v5

    invoke-virtual {v0, v6, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 296
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->box:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 297
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->box:Landroid/graphics/RectF;

    invoke-virtual {v0, v2, v6}, Landroid/graphics/RectF;->offset(FF)V

    .line 298
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->box:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 299
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->box:Landroid/graphics/RectF;

    neg-float v1, v6

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 300
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->box:Landroid/graphics/RectF;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v3, p0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 382
    :goto_2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_7
    :goto_3
    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 268
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 269
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v1, :cond_0

    .line 270
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->sizePx:I

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->getSuggestedMinimumWidth()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    :goto_0
    if-eqz v0, :cond_1

    .line 271
    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez v2, :cond_1

    .line 272
    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_1

    :cond_1
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->sizePx:I

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->getSuggestedMinimumHeight()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 273
    :goto_1
    invoke-static {v1, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->resolveSize(II)I

    move-result p1

    invoke-static {v0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->resolveSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->setMeasuredDimension(II)V

    return-void
.end method

.method setColor(I)V
    .locals 1

    .line 253
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    if-ne v0, p1, :cond_0

    return-void

    .line 254
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 255
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->invalidate()V

    return-void
.end method
