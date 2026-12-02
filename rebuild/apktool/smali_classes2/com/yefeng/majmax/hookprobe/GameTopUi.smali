.class final Lcom/yefeng/majmax/hookprobe/GameTopUi;
.super Ljava/lang/Object;
.source "GameTopUi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;,
        Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;,
        Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;,
        Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;
    }
.end annotation


# static fields
.field static final BORDER:I = -0x4975b8

.field static final DANGER:I = -0x1fb7b8

.field static final GOLD:I = -0x952cb

.field static final ICON_BOLT:I = 0x6

.field static final ICON_CHEVRON_DOWN:I = 0x1

.field static final ICON_CHEVRON_RIGHT:I = 0x4

.field static final ICON_CHEVRON_UP:I = 0x2

.field static final ICON_GOLD:I = -0x952cb

.field static final ICON_GRID:I = 0x0

.field static final ICON_INFO:I = 0x3

.field static final ICON_SPARK:I = 0x5

.field static final STATE_AMBER:I = -0x1d56c5

.field static final STATE_GREEN:I = -0xbc2f84

.field private static final STROKE:I = 0x1


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static cell(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    const/high16 v0, 0x41400000    # 12.0f

    if-eqz p1, :cond_0

    const p1, -0x132d59

    const v1, -0x19396b

    .line 197
    invoke-static {p0, v0, p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->gradient(Landroid/content/Context;FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    goto :goto_0

    :cond_0
    const p1, -0xc6ccba

    .line 199
    invoke-static {p0, v0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->solid(Landroid/content/Context;FI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static chip(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    const/high16 v0, 0x41400000    # 12.0f

    const v1, -0xc6ccba

    .line 186
    invoke-static {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->solid(Landroid/content/Context;FI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static density(Landroid/content/Context;)F
    .locals 1

    .line 64
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    :cond_0
    return p0
.end method

.method static dp(Landroid/content/Context;F)I
    .locals 0

    .line 69
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->density(Landroid/content/Context;)F

    move-result p0

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method static field(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    const/high16 v0, 0x41000000    # 8.0f

    const v1, -0xc6ccba

    .line 210
    invoke-static {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->solid(Landroid/content/Context;FI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static gradient(Landroid/content/Context;FII)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 107
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 108
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 109
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->pxFloat(Landroid/content/Context;F)F

    move-result p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 110
    sget-object p0, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setOrientation(Landroid/graphics/drawable/GradientDrawable$Orientation;)V

    .line 111
    filled-new-array {p2, p3}, [I

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    return-object v0
.end method

.method static label(Landroid/content/Context;FIZ)Landroid/widget/TextView;
    .locals 0

    .line 143
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->sp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->text(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static medium()Landroid/graphics/Typeface;
    .locals 2

    .line 73
    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0
.end method

.method static panel(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    const v0, -0xcfd5c0

    const v1, -0xe3e4d3

    const/high16 v2, 0x41a00000    # 20.0f

    .line 155
    invoke-static {p0, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->gradient(Landroid/content/Context;FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 157
    invoke-static {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->strokePx(Landroid/content/Context;F)I

    move-result p0

    const v1, -0x899ab1

    invoke-virtual {v0, p0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method static pressable(Landroid/view/View;Landroid/graphics/drawable/GradientDrawable;)V
    .locals 3

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 119
    :cond_0
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    const v1, 0x23e6c695

    .line 120
    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 119
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static primary(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    const v0, -0x132d59

    const v1, -0x19396b

    const/high16 v2, 0x41800000    # 16.0f

    .line 204
    invoke-static {p0, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->gradient(Landroid/content/Context;FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static round(Landroid/content/Context;FIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 79
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 80
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 81
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 82
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-lez p4, :cond_0

    int-to-float p1, p4

    .line 83
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method static row(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 4

    const v0, -0xb5c0ab

    const/high16 v1, 0x3f400000    # 0.75f

    const/high16 v2, 0x41800000    # 16.0f

    const v3, -0xc7cebb

    .line 164
    invoke-static {p0, v2, v3, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->shape(Landroid/content/Context;FIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static shape(Landroid/content/Context;FIIF)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 95
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 96
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 97
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->pxFloat(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 98
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 p1, 0x0

    cmpl-float p1, p4, p1

    if-lez p1, :cond_0

    .line 100
    invoke-static {p0, p4}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->strokePx(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method static solid(Landroid/content/Context;FI)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 89
    invoke-static {p0, p1, p2, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->shape(Landroid/content/Context;FIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static statePill(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    const/high16 v0, 0x43f80000    # 496.0f

    const v1, -0xbec8bd

    .line 191
    invoke-static {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->solid(Landroid/content/Context;FI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static tabActive(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    const v0, -0x132d59

    const v1, -0x19396b

    const/high16 v2, 0x41400000    # 12.0f

    .line 175
    invoke-static {p0, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->gradient(Landroid/content/Context;FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static tabBand(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    const/high16 v0, 0x41800000    # 16.0f

    const v1, -0xdfe2d0

    .line 170
    invoke-static {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->solid(Landroid/content/Context;FI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static tabIdle(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    const/high16 v0, 0x41400000    # 12.0f

    const/4 v1, 0x0

    .line 181
    invoke-static {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->solid(Landroid/content/Context;FI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static text(Landroid/content/Context;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 129
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 130
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 131
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p0, 0x0

    if-nez p3, :cond_0

    .line 135
    const-string p1, "sans-serif"

    invoke-static {p1, p0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_1

    :cond_0
    if-eqz p3, :cond_1

    .line 133
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->medium()Landroid/graphics/Typeface;

    move-result-object p1

    goto :goto_0

    :cond_1
    sget-object p1, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 137
    :goto_1
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method static withAlpha(IF)I
    .locals 2

    .line 147
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    const v0, 0xffffff

    and-int/2addr p0, v0

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method
