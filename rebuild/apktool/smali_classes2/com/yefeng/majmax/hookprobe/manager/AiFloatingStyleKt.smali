.class public final Lcom/yefeng/majmax/hookprobe/manager/AiFloatingStyleKt;
.super Ljava/lang/Object;
.source "AiFloatingStyle.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000c\u001a(\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u00012\u0006\u0010\u0006\u001a\u00020\u0001H\u0000\u001a\u0010\u0010\u0007\u001a\u00020\u00012\u0006\u0010\u0008\u001a\u00020\u0001H\u0000\u001a\u0018\u0010\t\u001a\u00020\u00012\u0006\u0010\n\u001a\u00020\u00012\u0006\u0010\u000b\u001a\u00020\u0001H\u0000\u001a\u0018\u0010\u000c\u001a\u00020\u00012\u0006\u0010\n\u001a\u00020\u00012\u0006\u0010\u000b\u001a\u00020\u0001H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0080T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "PARKED_ALPHA_PERCENT",
        "",
        "floatingTextInk",
        "opacity",
        "color",
        "muted",
        "faint",
        "floatingAlphaOfPercent",
        "percent",
        "compositeFloatingAlpha",
        "level",
        "base",
        "compositeFloatingAlphaUnchecked",
        "MajsoulHookProbe_arm64Release"
    }
    k = 0x2
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final PARKED_ALPHA_PERCENT:I = 0x41


# direct methods
.method public static final compositeFloatingAlpha(II)I
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0xff

    .line 286
    invoke-static {p0, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingStyleKt;->compositeFloatingAlphaUnchecked(II)I

    move-result p0

    return p0
.end method

.method public static final compositeFloatingAlphaUnchecked(II)I
    .locals 2

    .line 297
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p0, v0, v1, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static final floatingAlphaOfPercent(I)I
    .locals 1

    const/16 v0, 0x19

    if-ge p0, v0, :cond_0

    :goto_0
    move p0, v0

    goto :goto_1

    :cond_0
    const/16 v0, 0x64

    if-le p0, v0, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    const/high16 v0, 0x437f0000    # 255.0f

    int-to-float p0, p0

    mul-float/2addr p0, v0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    .line 272
    invoke-static {p0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p0

    if-gez p0, :cond_2

    const/4 p0, 0x0

    goto :goto_2

    :cond_2
    const/16 v0, 0xff

    if-le p0, v0, :cond_3

    move p0, v0

    :cond_3
    :goto_2
    return p0
.end method

.method public static final floatingTextInk(IIII)I
    .locals 1

    const/16 v0, 0x3c

    if-ge p0, v0, :cond_1

    if-eq p1, p2, :cond_0

    if-ne p1, p3, :cond_1

    :cond_0
    const p1, -0x2c2a1f

    :cond_1
    return p1
.end method
