.class final Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;
.super Ljava/lang/Object;
.source "GameTopControl.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/GameTopControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "EdgeGesture"
.end annotation


# instance fields
.field private cancelled:Z

.field private downX:F

.field private downY:F

.field private dragStartAnchor:F

.field private final grip:Z

.field private moved:Z

.field private originalAnchor:F

.field private originalSide:I

.field private originalX:I

.field private final slop:I

.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/content/Context;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 1205
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1206
    iput-boolean p3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->grip:Z

    .line 1207
    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->slop:I

    return-void
.end method

.method private cancel()V
    .locals 2

    const/4 v0, 0x1

    .line 1228
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->cancelled:Z

    .line 1229
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fputgripDragging(Lcom/yefeng/majmax/hookprobe/GameTopControl;Z)V

    .line 1230
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->originalAnchor:F

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fputedgeAnchor(Lcom/yefeng/majmax/hookprobe/GameTopControl;F)V

    .line 1231
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->originalSide:I

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fputedgeSide(Lcom/yefeng/majmax/hookprobe/GameTopControl;I)V

    .line 1232
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mpositionDock(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    return-void
.end method

.method private move(Landroid/view/MotionEvent;)V
    .locals 6

    .line 1211
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->downX:F

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->downY:F

    sub-float/2addr p1, v1

    .line 1212
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->moved:Z

    if-nez v1, :cond_0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->slop:I

    int-to-float v2, v2

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 1213
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->moved:Z

    .line 1214
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fgetpanel(Lcom/yefeng/majmax/hookprobe/GameTopControl;)Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    move-result-object v2

    if-nez v2, :cond_1

    return-void

    .line 1215
    :cond_1
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$medgeBounds(Lcom/yefeng/majmax/hookprobe/GameTopControl;)Landroid/graphics/Rect;

    move-result-object v2

    .line 1216
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v3

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fgetpanel(Lcom/yefeng/majmax/hookprobe/GameTopControl;)Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    move-result-object v4

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getContext()Landroid/content/Context;

    move-result-object v4

    const/16 v5, 0x50

    invoke-static {v4, v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$smdp(Landroid/content/Context;I)I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1217
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    iget v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->dragStartAnchor:F

    int-to-float v3, v3

    div-float/2addr p1, v3

    add-float/2addr v5, p1

    invoke-static {v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$smanchor(F)F

    move-result p1

    invoke-static {v4, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fputedgeAnchor(Lcom/yefeng/majmax/hookprobe/GameTopControl;F)V

    .line 1218
    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->grip:Z

    if-eqz p1, :cond_3

    .line 1219
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fputgripDragging(Lcom/yefeng/majmax/hookprobe/GameTopControl;Z)V

    .line 1220
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fgetpanel(Lcom/yefeng/majmax/hookprobe/GameTopControl;)Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getContext()Landroid/content/Context;

    move-result-object p1

    const/16 v1, 0x30

    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$smdp(Landroid/content/Context;I)I

    move-result p1

    .line 1221
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->originalX:I

    int-to-float v3, v3

    add-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v3, v2, Landroid/graphics/Rect;->left:I

    iget v4, v2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v4, p1

    invoke-static {v0, v3, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$smbounded(III)I

    move-result v0

    invoke-static {v1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fputgripDragX(Lcom/yefeng/majmax/hookprobe/GameTopControl;I)V

    .line 1222
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fgetgripDragX(Lcom/yefeng/majmax/hookprobe/GameTopControl;)I

    move-result v1

    int-to-float v1, v1

    int-to-float p1, p1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr p1, v3

    add-float/2addr v1, p1

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result p1

    int-to-float p1, p1

    cmpg-float p1, v1, p1

    if-gez p1, :cond_2

    const/4 p1, 0x3

    goto :goto_0

    :cond_2
    const/4 p1, 0x5

    :goto_0
    invoke-static {v0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fputedgeSide(Lcom/yefeng/majmax/hookprobe/GameTopControl;I)V

    .line 1224
    :cond_3
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mpositionDock(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 1236
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 1238
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->downX:F

    .line 1239
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iput p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->downY:F

    .line 1240
    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fgetedgeAnchor(Lcom/yefeng/majmax/hookprobe/GameTopControl;)F

    move-result p2

    iput p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->originalAnchor:F

    .line 1241
    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fgetedgeSide(Lcom/yefeng/majmax/hookprobe/GameTopControl;)I

    move-result p2

    iput p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->originalSide:I

    .line 1242
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p2

    iput p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->originalX:I

    .line 1243
    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$medgeBounds(Lcom/yefeng/majmax/hookprobe/GameTopControl;)Landroid/graphics/Rect;

    move-result-object p2

    .line 1244
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1247
    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->grip:Z

    if-eqz v3, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    iget p2, p2, Landroid/graphics/Rect;->top:I

    sub-int/2addr p1, p2

    int-to-float p1, p1

    int-to-float p2, v0

    div-float/2addr p1, p2

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$smanchor(F)F

    move-result p1

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->originalAnchor:F

    :goto_0
    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->dragStartAnchor:F

    .line 1248
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->moved:Z

    .line 1249
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->cancelled:Z

    .line 1250
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fputtouching(Lcom/yefeng/majmax/hookprobe/GameTopControl;Z)V

    .line 1251
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mstopIdleTimer(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    return v2

    .line 1254
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v3

    if-gt v3, v2, :cond_a

    const/4 v3, 0x5

    if-eq v0, v3, :cond_a

    const/4 v3, 0x3

    if-ne v0, v3, :cond_2

    goto/16 :goto_3

    .line 1261
    :cond_2
    iget-boolean v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->cancelled:Z

    if-eqz v4, :cond_4

    if-ne v0, v2, :cond_3

    .line 1262
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fputtouching(Lcom/yefeng/majmax/hookprobe/GameTopControl;Z)V

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mrestartIdleTimer(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    :cond_3
    return v2

    :cond_4
    const/4 v4, 0x2

    if-ne v0, v4, :cond_5

    .line 1266
    invoke-direct {p0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->move(Landroid/view/MotionEvent;)V

    return v2

    :cond_5
    if-ne v0, v2, :cond_9

    .line 1270
    invoke-direct {p0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->move(Landroid/view/MotionEvent;)V

    .line 1271
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fputtouching(Lcom/yefeng/majmax/hookprobe/GameTopControl;Z)V

    .line 1272
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fputgripDragging(Lcom/yefeng/majmax/hookprobe/GameTopControl;Z)V

    .line 1273
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->moved:Z

    if-nez v0, :cond_6

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    goto :goto_2

    .line 1274
    :cond_6
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->grip:Z

    if-nez v0, :cond_8

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->downX:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iget v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->downY:F

    sub-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_8

    .line 1275
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p2

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->downX:F

    sub-float/2addr p2, v0

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->originalSide:I

    if-ne v0, v3, :cond_7

    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_1

    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1
    mul-float/2addr p2, v0

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->slop:I

    mul-int/2addr v0, v4

    .line 1276
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const/16 v1, 0x18

    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$smdp(Landroid/content/Context;I)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_8

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mcollapse(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    goto :goto_2

    .line 1277
    :cond_8
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$msaveDockPosition(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    .line 1278
    :goto_2
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mpositionDock(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    .line 1279
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mrestartIdleTimer(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    :cond_9
    return v2

    .line 1256
    :cond_a
    :goto_3
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->cancel()V

    .line 1257
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fputtouching(Lcom/yefeng/majmax/hookprobe/GameTopControl;Z)V

    .line 1258
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mrestartIdleTimer(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    return v2
.end method
