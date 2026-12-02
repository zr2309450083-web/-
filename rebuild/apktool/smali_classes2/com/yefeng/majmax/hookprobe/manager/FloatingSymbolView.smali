.class public final Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;
.super Landroid/view/View;
.source "FloatingSymbolView.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFloatingSymbolView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FloatingSymbolView.kt\ncom/yefeng/majmax/hookprobe/manager/FloatingSymbolView\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,46:1\n1#2:47\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0001\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u0010\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0014R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;",
        "Landroid/view/View;",
        "context",
        "Landroid/content/Context;",
        "kind",
        "",
        "color",
        "<init>",
        "(Landroid/content/Context;II)V",
        "paint",
        "Landroid/graphics/Paint;",
        "path",
        "Landroid/graphics/Path;",
        "onDraw",
        "",
        "canvas",
        "Landroid/graphics/Canvas;",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final color:I

.field private final kind:I

.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;II)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 10
    iput p2, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->kind:I

    .line 11
    iput p3, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->color:I

    .line 12
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->paint:Landroid/graphics/Paint;

    .line 13
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 17
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 18
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    .line 19
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->getHeight()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const v3, 0x3e6b851f    # 0.23f

    mul-float/2addr v1, v3

    .line 20
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 21
    iget v3, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->kind:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    .line 22
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    const v4, 0x3e4ccccd    # 0.2f

    mul-float/2addr v4, v1

    add-float v5, v0, v4

    sub-float v6, v2, v1

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 23
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v5, v1

    sub-float v6, v0, v5

    const v7, 0x3e19999a    # 0.15f

    mul-float/2addr v7, v1

    add-float v8, v2, v7

    invoke-virtual {v3, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 24
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    invoke-virtual {v3, v0, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 25
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    sub-float v4, v0, v4

    add-float/2addr v1, v2

    invoke-virtual {v3, v4, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 26
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    add-float/2addr v5, v0

    sub-float/2addr v2, v7

    invoke-virtual {v1, v5, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 27
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    if-ne v3, v4, :cond_1

    .line 29
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, v1

    sub-float v4, v0, v4

    sub-float v5, v2, v1

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 30
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    const v5, 0x3f4ccccd    # 0.8f

    mul-float/2addr v5, v1

    add-float/2addr v0, v5

    invoke-virtual {v3, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 31
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    add-float/2addr v2, v1

    invoke-virtual {v0, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_0

    .line 33
    :cond_1
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    sub-float v4, v2, v1

    invoke-virtual {v3, v0, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 34
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    const v4, 0x3e8f5c29    # 0.28f

    mul-float/2addr v4, v1

    add-float v5, v0, v4

    sub-float v6, v2, v4

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 35
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    add-float v7, v0, v1

    invoke-virtual {v3, v7, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 36
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    add-float v7, v2, v4

    invoke-virtual {v3, v5, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 37
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    add-float v5, v2, v1

    invoke-virtual {v3, v0, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 38
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    sub-float v4, v0, v4

    invoke-virtual {v3, v4, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 39
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    sub-float/2addr v0, v1

    invoke-virtual {v3, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 40
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v4, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 42
    :goto_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 43
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->path:Landroid/graphics/Path;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method
