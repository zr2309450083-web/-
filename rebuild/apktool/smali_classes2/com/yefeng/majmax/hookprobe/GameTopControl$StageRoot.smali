.class final Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;
.super Landroid/widget/FrameLayout;
.source "GameTopControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/GameTopControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "StageRoot"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1557
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 1559
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {v0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mnoteMenuTouch(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/view/MotionEvent;)V

    .line 1560
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public gatherTransparentRegion(Landroid/graphics/Region;)Z
    .locals 7

    .line 1564
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->gatherTransparentRegion(Landroid/graphics/Region;)Z

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 1565
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getVisibility()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x2

    .line 1568
    new-array v1, v1, [I

    .line 1569
    invoke-virtual {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getLocationInWindow([I)V

    .line 1570
    new-instance v2, Landroid/graphics/Rect;

    aget v3, v1, v0

    const/4 v4, 0x1

    aget v5, v1, v4

    .line 1571
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getWidth()I

    move-result v6

    add-int/2addr v6, v3

    aget v1, v1, v4

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getHeight()I

    move-result p0

    add-int/2addr v1, p0

    invoke-direct {v2, v3, v5, v6, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    sget-object p0, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    .line 1570
    invoke-virtual {p1, v2, p0}, Landroid/graphics/Region;->op(Landroid/graphics/Rect;Landroid/graphics/Region$Op;)Z

    :cond_0
    return v0
.end method
