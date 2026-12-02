.class public final Lcom/yefeng/majmax/hookprobe/manager/CatHintView;
.super Landroid/view/View;
.source "CatHintView.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/CatHintView$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0001\u0018\u0000 \u00192\u00020\u0001:\u0001\u0019B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J&\u0010\u000e\u001a\u00020\u00002\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\u0011J\u0018\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\rH\u0014J\u0010\u0010\u0016\u001a\u00020\u00132\u0006\u0010\u0017\u001a\u00020\u0018H\u0014R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/CatHintView;",
        "Landroid/view/View;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "paint",
        "Landroid/graphics/Paint;",
        "textPaint",
        "action",
        "",
        "percent",
        "palette",
        "",
        "bind",
        "rank",
        "hasWeight",
        "",
        "onMeasure",
        "",
        "widthMeasureSpec",
        "heightMeasureSpec",
        "onDraw",
        "canvas",
        "Landroid/graphics/Canvas;",
        "Companion",
        "MajsoulHookProbe_arm64Release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final Companion:Lcom/yefeng/majmax/hookprobe/manager/CatHintView$Companion;

.field private static final face:Landroid/graphics/Path;


# instance fields
.field private action:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private palette:I

.field private percent:Ljava/lang/String;

.field private final textPaint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->Companion:Lcom/yefeng/majmax/hookprobe/manager/CatHintView$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->$stable:I

    .line 21
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    const/high16 v1, 0x422c0000    # 43.0f

    const/high16 v8, 0x40e00000    # 7.0f

    .line 22
    invoke-virtual {v0, v8, v1}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v6, 0x40c00000    # 6.0f

    const/high16 v7, 0x41c80000    # 25.0f

    const/high16 v2, 0x40400000    # 3.0f

    const/high16 v3, 0x421c0000    # 39.0f

    const/high16 v4, 0x40400000    # 3.0f

    const/high16 v5, 0x42000000    # 32.0f

    move-object v1, v0

    .line 23
    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const/high16 v1, 0x41100000    # 9.0f

    const/high16 v9, 0x41900000    # 18.0f

    .line 24
    invoke-virtual {v0, v1, v9}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v1, 0x41400000    # 12.0f

    const/high16 v10, 0x41000000    # 8.0f

    invoke-virtual {v0, v1, v10}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v1, 0x41600000    # 14.0f

    const/high16 v11, 0x40400000    # 3.0f

    .line 25
    invoke-virtual {v0, v1, v11, v9, v8}, Landroid/graphics/Path;->quadTo(FFFF)V

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v6, 0x423c0000    # 47.0f

    const/high16 v7, 0x41600000    # 14.0f

    const/high16 v2, 0x41f80000    # 31.0f

    const/high16 v3, 0x41300000    # 11.0f

    const/high16 v4, 0x42200000    # 40.0f

    const/high16 v5, 0x41300000    # 11.0f

    move-object v1, v0

    .line 26
    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const/high16 v1, 0x42580000    # 54.0f

    .line 27
    invoke-virtual {v0, v1, v8}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v1, 0x42680000    # 58.0f

    const/high16 v2, 0x42740000    # 61.0f

    invoke-virtual {v0, v1, v11, v2, v10}, Landroid/graphics/Path;->quadTo(FFFF)V

    const/high16 v1, 0x42820000    # 65.0f

    invoke-virtual {v0, v1, v9}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v6, 0x42880000    # 68.0f

    const/high16 v7, 0x421c0000    # 39.0f

    const/high16 v2, 0x428a0000    # 69.0f

    const/high16 v3, 0x41c00000    # 24.0f

    const/high16 v4, 0x428e0000    # 71.0f

    const/high16 v5, 0x42000000    # 32.0f

    move-object v1, v0

    .line 28
    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const/high16 v6, 0x42440000    # 49.0f

    const/high16 v7, 0x42480000    # 50.0f

    const/high16 v2, 0x42820000    # 65.0f

    const/high16 v3, 0x42380000    # 46.0f

    const/high16 v4, 0x42680000    # 58.0f

    const/high16 v5, 0x42440000    # 49.0f

    .line 29
    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const/high16 v1, 0x41b00000    # 22.0f

    const/high16 v2, 0x42480000    # 50.0f

    .line 30
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v6, 0x40e00000    # 7.0f

    const/high16 v7, 0x422c0000    # 43.0f

    const/high16 v2, 0x41700000    # 15.0f

    const/high16 v3, 0x42480000    # 50.0f

    const/high16 v4, 0x41200000    # 10.0f

    const/high16 v5, 0x42400000    # 48.0f

    move-object v1, v0

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 21
    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->face:Landroid/graphics/Path;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 36
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    .line 37
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 38
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 39
    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 37
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->textPaint:Landroid/graphics/Paint;

    .line 41
    const-string p1, ""

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->action:Ljava/lang/String;

    .line 42
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->percent:Ljava/lang/String;

    const/4 p1, 0x2

    .line 43
    iput p1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->palette:I

    .line 45
    invoke-virtual {p0, v1}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->setClickable(Z)V

    invoke-virtual {p0, v1}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->setFocusable(Z)V

    return-void
.end method


# virtual methods
.method public final bind(Ljava/lang/String;Ljava/lang/String;IZ)Lcom/yefeng/majmax/hookprobe/manager/CatHintView;
    .locals 1

    const-string v0, "action"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "percent"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->action:Ljava/lang/String;

    .line 49
    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->percent:Ljava/lang/String;

    .line 50
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->Companion:Lcom/yefeng/majmax/hookprobe/manager/CatHintView$Companion;

    invoke-virtual {v0, p3, p4}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView$Companion;->paletteIndex$MajsoulHookProbe_arm64Release(IZ)I

    move-result p3

    iput p3, p0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->palette:I

    .line 51
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 52
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->invalidate()V

    return-object p0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 34

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    const-string v1, "canvas"

    invoke-static {v7, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 66
    invoke-virtual/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getWidth()I

    move-result v1

    int-to-float v8, v1

    .line 68
    invoke-virtual/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, v2

    .line 69
    invoke-virtual/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float v17, v2, v1

    const/4 v6, 0x0

    cmpg-float v2, v8, v6

    if-lez v2, :cond_15

    cmpg-float v2, v17, v6

    if-gtz v2, :cond_0

    goto/16 :goto_f

    .line 71
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 72
    invoke-virtual {v7, v6, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 73
    iget v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->palette:I

    if-nez v1, :cond_1

    const/16 v18, 0x1

    goto :goto_0

    :cond_1
    const/16 v18, 0x0

    :goto_0
    if-eqz v18, :cond_2

    const/16 v1, -0x1b86

    goto :goto_1

    :cond_2
    const v1, -0xa75112

    :goto_1
    if-eqz v18, :cond_3

    const/16 v2, -0x2da8

    goto :goto_2

    :cond_3
    const v2, -0xd08643    # -2.33247E38f

    :goto_2
    if-eqz v18, :cond_4

    const/16 v3, -0x41c

    goto :goto_3

    :cond_4
    const v3, -0x652701

    :goto_3
    const v9, 0x3f28f5c3    # 0.66f

    mul-float v19, v8, v9

    const/high16 v9, 0x42980000    # 76.0f

    div-float v15, v19, v9

    const/high16 v9, 0x42600000    # 56.0f

    mul-float v20, v15, v9

    const v9, 0x3ec28f5c    # 0.38f

    mul-float v14, v17, v9

    sub-float v9, v14, v20

    const/high16 v13, 0x40000000    # 2.0f

    add-float v12, v9, v13

    .line 87
    new-instance v11, Landroid/graphics/RectF;

    const/high16 v10, 0x3f800000    # 1.0f

    sub-float v9, v8, v10

    sub-float v4, v17, v10

    invoke-direct {v11, v10, v14, v9, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 88
    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 90
    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 91
    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    const v5, 0x500b1726    # 9.3342E9f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 92
    new-instance v4, Landroid/graphics/RectF;

    const v5, 0x3d3851ec    # 0.045f

    mul-float v5, v5, v17

    add-float v6, v14, v5

    sub-float v9, v8, v13

    const/high16 v21, 0x3f000000    # 0.5f

    sub-float v10, v17, v21

    invoke-direct {v4, v13, v6, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v6, 0x3dcccccd    # 0.1f

    mul-float v6, v6, v17

    iget-object v9, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v4, v6, v6, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 93
    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    if-eqz v18, :cond_5

    const v9, -0x558bdb

    goto :goto_4

    :cond_5
    const v9, -0xdfae83

    :goto_4
    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 94
    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v6, v6, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 95
    new-instance v4, Landroid/graphics/RectF;

    iget v9, v11, Landroid/graphics/RectF;->left:F

    iget v10, v11, Landroid/graphics/RectF;->top:F

    iget v13, v11, Landroid/graphics/RectF;->right:F

    move/from16 v23, v12

    iget v12, v11, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v12, v5

    invoke-direct {v4, v9, v10, v13, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 96
    iget-object v5, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    new-instance v24, Landroid/graphics/LinearGradient;

    if-eqz v18, :cond_6

    const/16 v9, -0x2697

    goto :goto_5

    :cond_6
    const v9, -0xba672a

    .line 97
    :goto_5
    filled-new-array {v1, v9, v2}, [I

    move-result-object v1

    const/4 v2, 0x3

    .line 98
    new-array v13, v2, [F

    fill-array-data v13, :array_0

    sget-object v25, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object/from16 v9, v24

    move-object v2, v11

    move v11, v14

    move/from16 v26, v23

    move-object/from16 v16, v13

    const/high16 v22, 0x40000000    # 2.0f

    move/from16 v13, v17

    move/from16 v23, v14

    move-object v14, v1

    move v1, v15

    move-object/from16 v15, v16

    move-object/from16 v16, v25

    .line 96
    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v9, v24

    check-cast v9, Landroid/graphics/Shader;

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 99
    iget-object v5, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v4, v6, v6, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 100
    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 101
    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 102
    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 103
    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 104
    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v6, v6, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 108
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 109
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    const v3, 0x3c9374bc    # 0.018f

    mul-float v3, v3, v17

    invoke-static {v3, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 110
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    if-eqz v18, :cond_7

    const v3, -0x40000010    # -1.9999981f

    goto :goto_6

    :cond_7
    const v3, -0x66270d01

    :goto_6
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3de147ae    # 0.11f

    mul-float/2addr v2, v8

    add-float v5, v23, v22

    const v3, 0x3f266666    # 0.65f

    mul-float v4, v8, v3

    .line 111
    iget-object v6, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    move v11, v1

    move-object/from16 v1, p1

    const/4 v12, 0x3

    move v3, v5

    const/4 v13, 0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 112
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 114
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    sub-float v1, v8, v19

    const v2, 0x3ccccccd    # 0.025f

    mul-float/2addr v2, v8

    sub-float/2addr v1, v2

    const v2, 0x3f4ccccd    # 0.8f

    if-eqz v18, :cond_8

    .line 117
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    long-to-double v3, v3

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v3, v5

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    mul-double/2addr v3, v5

    const-wide v5, 0x40a0680000000000L    # 2100.0

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v3, v5

    add-double/2addr v3, v5

    double-to-float v3, v3

    div-float v4, v19, v22

    add-float/2addr v4, v1

    const v5, 0x3f19999a    # 0.6f

    mul-float v20, v20, v5

    move/from16 v5, v26

    add-float v6, v5, v20

    mul-float v10, v19, v2

    .line 121
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    sget-object v15, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 122
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    new-instance v15, Landroid/graphics/RadialGradient;

    const/16 v13, 0x96

    int-to-float v13, v13

    const/16 v9, 0x46

    int-to-float v9, v9

    mul-float/2addr v9, v3

    add-float/2addr v13, v9

    float-to-int v9, v13

    const/16 v13, 0xe0

    const/16 v12, 0xff

    .line 123
    invoke-static {v9, v12, v12, v13}, Landroid/graphics/Color;->argb(IIII)I

    move-result v9

    const/16 v13, 0x50

    int-to-float v13, v13

    const/16 v14, 0x41

    int-to-float v14, v14

    mul-float/2addr v14, v3

    add-float/2addr v13, v14

    float-to-int v3, v13

    const/16 v13, 0xc0

    const/16 v14, 0x36

    .line 124
    invoke-static {v3, v12, v13, v14}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    const/4 v12, 0x0

    filled-new-array {v9, v3, v12}, [I

    move-result-object v31

    const/4 v3, 0x3

    .line 125
    new-array v9, v3, [F

    fill-array-data v9, :array_1

    sget-object v33, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v27, v15

    move/from16 v28, v4

    move/from16 v29, v6

    move/from16 v30, v10

    move-object/from16 v32, v9

    .line 122
    invoke-direct/range {v27 .. v33}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    check-cast v15, Landroid/graphics/Shader;

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 126
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v4, v6, v10, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 127
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_7

    :cond_8
    move/from16 v5, v26

    .line 129
    :goto_7
    invoke-virtual {v7, v1, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 131
    invoke-virtual {v7, v11, v11}, Landroid/graphics/Canvas;->scale(FF)V

    const/high16 v1, 0x40400000    # 3.0f

    .line 132
    invoke-virtual {v7, v1, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 133
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 134
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->palette:I

    if-eqz v2, :cond_a

    const/4 v3, 0x1

    if-eq v2, v3, :cond_9

    const v2, -0xac491e

    goto :goto_8

    :cond_9
    const v2, -0xc1a975

    goto :goto_8

    :cond_a
    const v2, -0xd5ad3

    :goto_8
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 139
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getColor()I

    move-result v1

    .line 140
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    const v2, 0x40333333    # 2.8f

    const/4 v3, 0x0

    .line 141
    invoke-virtual {v7, v3, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 142
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    if-eqz v18, :cond_b

    const v3, -0x649ae1

    goto :goto_9

    :cond_b
    const v3, -0xdfc4a0

    :goto_9
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 143
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->face:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 144
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 145
    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    if-eqz v18, :cond_c

    const/16 v5, -0x268a

    const/4 v6, 0x1

    goto :goto_a

    .line 146
    :cond_c
    iget v5, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->palette:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_d

    const v5, -0x8e6a3d

    goto :goto_a

    :cond_d
    const v5, -0x6c1d06

    :goto_a
    if-eqz v18, :cond_e

    const v9, -0x307ad9

    goto :goto_b

    .line 147
    :cond_e
    iget v9, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->palette:I

    if-ne v9, v6, :cond_f

    const v9, -0xd2be91

    goto :goto_b

    :cond_f
    const v9, -0xc76a3c

    :goto_b
    filled-new-array {v5, v1, v9}, [I

    move-result-object v31

    const/4 v1, 0x3

    .line 148
    new-array v1, v1, [F

    fill-array-data v1, :array_2

    sget-object v33, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v27, 0x0

    const/high16 v28, 0x40c00000    # 6.0f

    const/16 v29, 0x0

    const/high16 v30, 0x42480000    # 50.0f

    move-object/from16 v26, v4

    move-object/from16 v32, v1

    .line 145
    invoke-direct/range {v26 .. v33}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    check-cast v4, Landroid/graphics/Shader;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 149
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 150
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 151
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 152
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 153
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 154
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    if-eqz v18, :cond_10

    const/high16 v3, 0x40a00000    # 5.0f

    goto :goto_c

    :cond_10
    const/high16 v3, 0x40200000    # 2.5f

    :goto_c
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 155
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    iget v3, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->palette:I

    if-eqz v3, :cond_12

    const/4 v4, 0x1

    if-eq v3, v4, :cond_11

    const v3, -0x712306

    goto :goto_d

    :cond_11
    const v3, -0x8a532b

    goto :goto_d

    :cond_12
    const/16 v3, -0x20d

    :goto_d
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 160
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 161
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 162
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x41d00000    # 26.0f

    .line 163
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41f00000    # 30.0f

    const/high16 v4, 0x40b00000    # 5.5f

    invoke-virtual {v7, v1, v3, v4, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 v1, 0x42440000    # 49.0f

    .line 164
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v3, v4, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 165
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 167
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->textPaint:Landroid/graphics/Paint;

    if-eqz v18, :cond_13

    const v2, -0xd4d3d2

    goto :goto_e

    :cond_13
    const v2, -0xb0401

    :goto_e
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 169
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->action:Ljava/lang/String;

    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->percent:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sub-float v17, v17, v23

    sub-float v2, v17, v22

    const/high16 v3, 0x3f800000    # 1.0f

    .line 170
    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v2

    .line 171
    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->textPaint:Landroid/graphics/Paint;

    const v5, 0x3f4ccccd    # 0.8f

    mul-float/2addr v5, v2

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 172
    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    sub-float v5, v8, v5

    .line 173
    invoke-static {v5, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v3

    cmpl-float v5, v4, v3

    if-lez v5, :cond_14

    .line 174
    iget-object v5, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getTextSize()F

    move-result v6

    div-float/2addr v3, v4

    mul-float/2addr v6, v3

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 175
    :cond_14
    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->ascent()F

    move-result v3

    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->descent()F

    move-result v4

    add-float/2addr v3, v4

    neg-float v3, v3

    div-float v3, v3, v22

    div-float v8, v8, v22

    mul-float v2, v2, v21

    add-float v14, v23, v2

    add-float/2addr v14, v3

    .line 176
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v8, v14, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 177
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    if-eqz v18, :cond_15

    .line 178
    invoke-virtual/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-virtual/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getWindowVisibility()I

    move-result v1

    if-nez v1, :cond_15

    const-wide/16 v1, 0x28

    invoke-virtual {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->postInvalidateDelayed(J)V

    :cond_15
    :goto_f
    return-void

    :array_0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3f051eb8    # 0.52f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 57
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 58
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v1, 0x42280000    # 42.0f

    mul-float/2addr v1, v0

    .line 59
    invoke-static {v1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v1

    .line 60
    invoke-static {v1, p1}, Landroid/view/View;->resolveSize(II)I

    move-result p1

    const/high16 v1, 0x420c0000    # 35.0f

    mul-float/2addr v0, v1

    .line 61
    invoke-static {v0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v0

    invoke-static {v0, p2}, Landroid/view/View;->resolveSize(II)I

    move-result p2

    .line 60
    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->setMeasuredDimension(II)V

    return-void
.end method
