.class final Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;
.super Ljava/lang/Object;
.source "GameTopControl.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/GameTopControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SizeWatcher"
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private armed:Z

.field private lastDensity:F

.field private lastFontScale:F

.field private lastHeight:I

.field private lastWidth:I

.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/app/Activity;)V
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

    .line 1515
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1516
    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->activity:Landroid/app/Activity;

    .line 1517
    invoke-static {p2}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->scale(Landroid/content/Context;)F

    move-result p1

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->lastDensity:F

    .line 1518
    invoke-virtual {p2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->scaledDensity:F

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->lastFontScale:F

    return-void
.end method


# virtual methods
.method configurationChanged()Z
    .locals 3

    .line 1522
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->scale(Landroid/content/Context;)F

    move-result v0

    .line 1523
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    .line 1524
    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->lastDensity:F

    cmpl-float v2, v0, v2

    if-nez v2, :cond_1

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->lastFontScale:F

    cmpl-float v2, v1, v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    .line 1525
    :goto_1
    iput v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->lastDensity:F

    .line 1526
    iput v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->lastFontScale:F

    return v2
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 1532
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$fgetactive(Lcom/yefeng/majmax/hookprobe/GameTopControl;)Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    iget-object p6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->activity:Landroid/app/Activity;

    if-eq p1, p6, :cond_0

    return-void

    :cond_0
    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    .line 1535
    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->armed:Z

    if-nez p1, :cond_1

    const/4 p1, 0x1

    .line 1536
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->armed:Z

    .line 1537
    iput p4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->lastWidth:I

    .line 1538
    iput p5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->lastHeight:I

    .line 1539
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mpositionDock(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    return-void

    .line 1542
    :cond_1
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->configurationChanged()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1543
    iput p4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->lastWidth:I

    .line 1544
    iput p5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->lastHeight:I

    .line 1545
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mrebuildStage(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    return-void

    .line 1548
    :cond_2
    iget p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->lastWidth:I

    if-ne p4, p1, :cond_3

    iget p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->lastHeight:I

    if-ne p5, p1, :cond_3

    return-void

    .line 1549
    :cond_3
    iput p4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->lastWidth:I

    .line 1550
    iput p5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->lastHeight:I

    .line 1551
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$monWindowResized(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    return-void
.end method
