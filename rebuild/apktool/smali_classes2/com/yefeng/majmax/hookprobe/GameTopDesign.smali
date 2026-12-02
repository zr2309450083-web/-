.class final Lcom/yefeng/majmax/hookprobe/GameTopDesign;
.super Ljava/lang/Object;
.source "GameTopDesign.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;
    }
.end annotation


# static fields
.field static final AMBER_DARK:I = -0x19396b

.field static final AMBER_LIGHT:I = -0x132d59

.field static final AMBER_PILL_BG:I = -0xbec8bd

.field static final AMBER_TEXT:I = -0x173867

.field static final ANCHOR_TOP:I = 0x8

.field static final CELL_H:I = 0x30

.field static final CHEVRON:I = 0x18

.field static final CHEVRON_GAP:I = 0x4

.field static final CHIP_BG:I = -0xc6ccba

.field static final CHIP_PAD_H:I = 0x8

.field static final CHIP_PAD_V:I = 0x4

.field static final CHIP_RADIUS:I = 0xc

.field static final COLLAPSED_H:I = 0x48

.field static final DANGER:I = -0x1fb7b8

.field static final DOT:I = 0x8

.field static final DOT_HALO:I = 0x12

.field static final EASE_COLLAPSE:[F

.field static final EASE_EXPAND:[F

.field static final EASE_STANDARD:[F

.field static final EDGE_MARGIN:I = 0x8

.field static final FIELD_H:I = 0x38

.field static final GRIP_CORNER_FALLBACK:I = 0x20

.field static final GRIP_CORNER_GAP:I = 0x8

.field static final HEADER_GAP:I = 0x8

.field static final HEADER_H:I = 0x38

.field static final HEADER_INSET:I = 0x0

.field static final HOST_SCALE:F = 1.0f

.field static final INFO:I = 0x14

.field static final INK:I = -0xc1108

.field static final INK_KEY:I = -0x323a26

.field static final INK_OFF:I = -0x616c55

.field static final INK_SECONDARY:I = -0x505b44

.field static final INK_TAB_OFF:I = -0x495543

.field static final LETTER_SPACING:F = 0.02f

.field static final MINT:I = -0x87274e

.field static final MS_COLLAPSE:J = 0xdcL

.field static final MS_CONTENT_IN:J = 0xc8L

.field static final MS_CONTENT_IN_DELAY:J = 0x50L

.field static final MS_CONTENT_OUT:J = 0x78L

.field static final MS_EXPAND:J = 0x118L

.field static final MS_ROW_STAGGER:J = 0x1eL

.field static final MS_TAB:J = 0xdcL

.field static final MS_TAB_CONTENT:J = 0xa0L

.field static final MS_TOGGLE:J = 0xb4L

.field static final ON_AMBER:I = -0xcbd3d0

.field static final PANEL_BG_BOTTOM:I = -0xe3e4d3

.field static final PANEL_BG_TOP:I = -0xcfd5c0

.field static final PANEL_PAD_BOTTOM:I = 0xc

.field static final PANEL_PAD_COLLAPSED_H:I = 0xc

.field static final PANEL_PAD_COLLAPSED_V:I = 0x8

.field static final PANEL_PAD_H:I = 0xc

.field static final PANEL_PAD_TOP:I = 0x8

.field static final PANEL_RADIUS:I = 0x14

.field static final PANEL_STROKE:F = 1.0f

.field static final PANEL_STROKE_COLOR:I = -0x899ab1

.field static final PANEL_W:I = 0x168

.field static final PILL_PAD_H:I = 0x8

.field static final PILL_PAD_V:I = 0x4

.field static final RIPPLE:I = 0x23e6c695

.field static final ROW_BG:I = -0xc7cebb

.field static final ROW_GAP:I = 0x8

.field static final ROW_H:I = 0x40

.field static final ROW_H_STATUS:I = 0x38

.field static final ROW_INNER_GAP:I = 0x8

.field static final ROW_PAD_END:I = 0xc

.field static final ROW_PAD_START:I = 0xc

.field static final ROW_RADIUS:I = 0x10

.field static final ROW_STROKE:I = -0xb5c0ab

.field static final ROW_TRANSLATE:I = 0x6

.field static final TABS_H:I = 0x38

.field static final TABS_MARGIN_BOTTOM:I = 0x8

.field static final TABS_MARGIN_TOP:I = 0x4

.field static final TABS_PAD:I = 0x4

.field static final TABS_RADIUS:I = 0x10

.field static final TAB_CONTAINER_BG:I = -0xdfe2d0

.field static final TAB_GAP:I = 0x4

.field static final TAB_RADIUS:I = 0xc

.field static final TEXT_CHIP:F = 14.0f

.field static final TEXT_INFO:F = 12.0f

.field static final TEXT_PILL:F = 12.0f

.field static final TEXT_ROW_DESC:F = 13.0f

.field static final TEXT_ROW_TITLE:F = 16.0f

.field static final TEXT_STATUS_KEY:F = 14.0f

.field static final TEXT_STATUS_VALUE:F = 14.0f

.field static final TEXT_TAB:F = 14.0f

.field static final TEXT_TITLE:F = 18.0f

.field static final THUMB:I = -0x714

.field static final TOGGLE_H:I = 0x20

.field static final TOGGLE_MARGIN:I = 0x4

.field static final TOGGLE_THUMB:I = 0x18

.field static final TOGGLE_TOUCH_PAD:I = 0x8

.field static final TOGGLE_W:I = 0x34

.field static final TOUCH_MIN:I = 0x30

.field static final TRACK_OFF:I = -0xb5bcac


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x4

    .line 110
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    sput-object v1, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->EASE_EXPAND:[F

    .line 112
    new-array v1, v0, [F

    fill-array-data v1, :array_1

    sput-object v1, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->EASE_COLLAPSE:[F

    .line 114
    new-array v0, v0, [F

    fill-array-data v0, :array_2

    sput-object v0, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->EASE_STANDARD:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3e4ccccd    # 0.2f
        0x3f4ccccd    # 0.8f
        0x3e4ccccd    # 0.2f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3e99999a    # 0.3f
        0x0
        0x3f4ccccd    # 0.8f
        0x3e19999a    # 0.15f
    .end array-data

    :array_2
    .array-data 4
        0x3e4ccccd    # 0.2f
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static animatorScale(Landroid/content/Context;)F
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    .line 157
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "animator_duration_scale"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return v0
.end method

.method private static bezierAxis(FFF)F
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p0

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, v0

    mul-float/2addr v0, v1

    mul-float/2addr v0, p0

    mul-float/2addr v0, p1

    mul-float/2addr v1, p0

    mul-float/2addr v1, p0

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    mul-float p1, p0, p0

    mul-float/2addr p1, p0

    add-float/2addr v0, p1

    return v0
.end method

.method static canAnimate(Landroid/view/View;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 174
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 175
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->animatorScale(Landroid/content/Context;)F

    move-result p0

    const/4 v1, 0x0

    cmpl-float p0, p0, v1

    if-lez p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    :goto_0
    return v0
.end method

.method static clamp(F)F
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_0

    :goto_0
    move p0, v0

    goto :goto_1

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    return p0
.end method

.method static ease([FF)F
    .locals 8

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_0

    return v0

    :cond_0
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, p1, v1

    if-ltz v2, :cond_1

    return v1

    :cond_1
    const/4 v2, 0x0

    .line 127
    aget v3, p0, v2

    const/4 v4, 0x1

    aget v4, p0, v4

    const/4 v5, 0x2

    aget v5, p0, v5

    const/4 v6, 0x3

    aget p0, p0, v6

    move v6, p1

    :goto_0
    const/16 v7, 0x18

    if-ge v2, v7, :cond_3

    add-float v6, v0, v1

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    .line 131
    invoke-static {v6, v3, v5}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->bezierAxis(FFF)F

    move-result v7

    cmpg-float v7, v7, p1

    if-gez v7, :cond_2

    move v0, v6

    goto :goto_1

    :cond_2
    move v1, v6

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 135
    :cond_3
    invoke-static {v6, v4, p0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->bezierAxis(FFF)F

    move-result p0

    return p0
.end method

.method static panelWidth(Landroid/content/Context;I)I
    .locals 1

    const/high16 v0, 0x43b40000    # 360.0f

    .line 93
    invoke-static {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result p0

    if-lez p1, :cond_0

    .line 94
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    :cond_0
    return p0
.end method

.method static px(Landroid/content/Context;F)I
    .locals 0

    .line 26
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->scale(Landroid/content/Context;)F

    move-result p0

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static pxFloat(Landroid/content/Context;F)F
    .locals 0

    .line 27
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->scale(Landroid/content/Context;)F

    move-result p0

    mul-float/2addr p1, p0

    return p1
.end method

.method static scale(Landroid/content/Context;)F
    .locals 2

    .line 21
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 22
    iget v0, p0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_1

    :cond_1
    :goto_0
    const/high16 p0, 0x3f800000    # 1.0f

    :goto_1
    return p0
.end method

.method static sp(Landroid/content/Context;F)F
    .locals 0

    return p1
.end method

.method static strokePx(Landroid/content/Context;F)I
    .locals 1

    const/4 v0, 0x1

    .line 30
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static visiblePx(Landroid/content/Context;F)I
    .locals 0

    .line 25
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static windowReserve(Landroid/content/Context;I)I
    .locals 1

    const/high16 v0, 0x41000000    # 8.0f

    .line 212
    invoke-static {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result p0

    mul-int/lit8 p0, p0, 0x2

    sub-int/2addr p1, p0

    const/4 p0, 0x0

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method
